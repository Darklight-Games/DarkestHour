"""
Reads class defaults and skeletal mesh bones from compiled packages, using `usagi pkg`.

Packages are looked for in the mod's folders first (DarkestHourDev), then the game's.
"""

from __future__ import annotations

import functools
import math
import json
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SEARCH_DIRS = [ROOT / 'DarkestHourDev', ROOT]
EXTENSIONS = {'System': '.u', 'Animations': '.ukx'}


def find_package(name: str, folder: str = 'System') -> Path:
    for base in SEARCH_DIRS:
        path = base / folder / (name + EXTENSIONS[folder])
        if path.exists():
            return path
    sys.exit(f'Package {name} not found in {folder}.')


def usagi(*args: str) -> str:
    return subprocess.run(['usagi', 'pkg', *args, '--color', 'never'], check=True, capture_output=True,
                          text=True, encoding='latin-1').stdout


# --- T3D values -------------------------------------------------------------

VALUE = r'"[^"]*"|\w+\'[^\']*\'|\([^()]*\)|[^,()]+'


def parse_value(text: str):
    """Converts a T3D value to a Python value: a dict for a struct, a float for a number, otherwise a string."""
    text = text.strip()

    if text.startswith('('):
        return {k: parse_value(v) for k, v in re.findall(rf'(\w+)=({VALUE})', text[1:-1])}
    if text.startswith('"'):
        return text[1:-1]
    if text.lower() in ('true', 'false'):
        return text.lower() == 'true'

    try:
        return float(text)
    except ValueError:
        return text


def object_path(reference: str) -> str:
    """Class'DH_Vehicles.DH_WespeTank' -> DH_Vehicles.DH_WespeTank"""
    match = re.fullmatch(r"\w+'(.*)'", reference)
    return match.group(1) if match else reference


def to_dict(properties: list[tuple[str, str]]) -> dict:
    """Puts array elements, such as RangeTable(3), into lists."""
    result: dict = {}

    for name, value in properties:
        match = re.fullmatch(r'(\w+)\((\d+)\)', name)

        if match:
            array = result.setdefault(match.group(1), [])
            index = int(match.group(2))
            array.extend([None] * (index + 1 - len(array)))
            array[index] = parse_value(value)
        else:
            result[name] = parse_value(value)

    return result


@functools.cache
def class_defaults(path: str) -> dict:
    """All default properties of a class (DH_Vehicles.DH_WespeTank), inherited ones included."""
    path = object_path(path)
    output = usagi('defaults', '--all', '--format', 'json', str(find_package(path.split('.')[0])), path)
    classes = json.loads(output)

    if not classes:
        sys.exit(f'Class {path} not found.')

    return to_dict([(p['name'], p['value']) for p in classes[0]['properties']])


@functools.cache
def object_properties(path: str) -> dict:
    """The properties of an object, such as a vehicle's wheel subobject."""
    path = object_path(path)
    output = usagi('obj', str(find_package(path.split('.')[0])), path)

    return to_dict(re.findall(r'^\s+(\w+(?:\(\d+\))?)=(.*)$', output, re.MULTILINE))


# --- Skeletal meshes --------------------------------------------------------

def read_compact(b: bytes, o: int) -> tuple[int, int]:
    """Reads a compact index (FCompactIndex): returns the value and the next offset."""
    x = b[o]
    o += 1
    negative = x & 0x80
    value, shift = x & 0x3F, 6

    if x & 0x40:
        while True:
            x = b[o]
            o += 1
            value |= (x & 0x7F) << shift
            shift += 7
            if not x & 0x80:
                break

    return (-value if negative else value), o


def read_names(package: Path) -> list[str]:
    b = package.read_bytes()
    count, offset = struct.unpack_from('<II', b, 12)
    names = []

    for _ in range(count):
        length, offset = read_compact(b, offset)
        names.append(b[offset:offset + length - 1].decode('latin-1'))
        offset += length + 4  # string, then flags

    return names


def try_skeleton(b: bytes, o: int, names: list[str]) -> list[dict] | None:
    """Reads a TArray<FMeshBone> at the offset, or returns None if the data there isn't one."""
    count, o = read_compact(b, o)

    if not 1 <= count <= 256:
        return None

    bones = []

    for i in range(count):
        if o + 60 > len(b):
            return None

        name, o = read_compact(b, o)
        if not 0 <= name < len(names):
            return None

        # Flags, VJointPos (Orientation, Position, Length, XSize, XSize, ZSize), NumChildren, ParentIndex
        _, qx, qy, qz, qw, px, py, pz, _, _, _, _, children, parent = struct.unpack_from('<I11fii', b, o)
        o += 56

        if not (abs(qx * qx + qy * qy + qz * qz + qw * qw - 1.0) < 1e-3 and 0 <= parent < count
                and (i > 0 or parent == 0) and 0 <= children < count and max(map(abs, (px, py, pz))) < 1e5):
            return None

        bones.append({'name': names[name], 'parent': parent, 'position': (px, py, pz), 'rotation': (qx, qy, qz, qw)})

    return bones


@functools.cache
def skeletal_mesh(path: str) -> dict:
    """
    The reference skeleton and bounding box of a SkeletalMesh (DH_Wespe_anm.WESPE_TURRET_EXT).

    The mesh's native data starts with its bounding box. The reference skeleton comes
    after a run of variable-length mesh data, so it's found by scanning for the first
    place that reads as a valid bone array.
    """
    path = object_path(path)
    package = find_package(path.split('.')[0], 'Animations')

    with tempfile.TemporaryDirectory() as folder:
        usagi('export', str(package), '--object', path, '--class', 'SkeletalMesh', '--layout', 'flat', '-o', folder)
        files = list(Path(folder).glob('*.bin'))
        if not files:
            sys.exit(f'Skeletal mesh {path} not found.')
        b = files[0].read_bytes()

    names = read_names(package)
    bones = next((s for o in range(len(b) - 60) if (s := try_skeleton(b, o, names))), None)

    if bones is None:
        sys.exit(f'No skeleton found in {path}.')

    return {'bones': bones, 'min': struct.unpack_from('<3f', b, 0), 'max': struct.unpack_from('<3f', b, 12)}


def bone_location(mesh: dict, bone: str, relative_to: str | None = None) -> tuple[float, float, float]:
    """
    A bone's reference-pose location in mesh space (or relative to an ancestor bone).

    Bone rotations aren't applied, so every bone on the way must be unrotated (the case
    for the gun meshes checked so far); otherwise this exits.
    """
    bones = mesh['bones']
    index = next((i for i, b in enumerate(bones) if b['name'].lower() == bone.lower()), None)

    if index is None:
        sys.exit(f'Bone {bone} not found.')

    x = y = z = 0.0

    while True:
        b = bones[index]

        if relative_to is not None and b['name'].lower() == relative_to.lower():
            return x, y, z

        x, y, z = x + b['position'][0], y + b['position'][1], z + b['position'][2]

        if index == 0:
            if relative_to is not None:
                sys.exit(f'Bone {relative_to} is not an ancestor of {bone}.')
            return x, y, z

        index = b['parent']

        if abs(abs(bones[index]['rotation'][3]) - 1.0) > 1e-4:
            sys.exit(f'Bone {bones[index]["name"]} is rotated, which is not supported.')


def bone_pitch(mesh: dict, bone: str) -> float:
    """
    A bone's reference-pose pitch relative to its parent, in Unreal rotation units (up is positive).

    Only a rotation about the Y axis is supported; otherwise this exits.
    """
    b = next((b for b in mesh['bones'] if b['name'].lower() == bone.lower()), None)

    if b is None:
        sys.exit(f'Bone {bone} not found.')

    qx, qy, qz, qw = b['rotation']

    if max(abs(qx), abs(qz)) > 1e-4:
        sys.exit(f'Bone {bone} is rotated about an axis other than Y, which is not supported.')

    pitch = math.degrees(2.0 * math.atan2(qy, qw)) % 360.0

    return (pitch - 360.0 if pitch > 180.0 else pitch) * 65536.0 / 360.0
