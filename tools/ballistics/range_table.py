"""
Generates artillery range tables by simulating RO's native projectile ballistics.

Everything is read from the compiled packages (DarkestHourDev/System), so build first if
the classes have changed.

With --vehicle, the gun's launch geometry comes from its meshes. The shell spawns where
the game spawns it: at the fire bone, which swings around the pitch bone as the gun
elevates, plus WeaponFireOffset along the barrel. It's fired at the gun's pitch (CurrentAim,
which is the scope's pitch minus GunPitchOffset), plus the fire bone's own pitch if the gun
uses PRM_MuzzleBone, plus AddedPitch. Range is measured on flat ground from the weapon's
location (as the spotting scope measures it), and the projectile and RangeTable come from
the gun's classes. Only cannons (DHVehicleCannon) are supported; for DHMortarVehicleWeapon
mortars, use --projectile.

Without --vehicle, the shell starts at ground level (or --height metres up) from the
weapon's location, at the table pitch.

Assumptions:
  * Flat, level ground; the vehicle is level.
  * No random spread (as with bDebugNoSpread).
  * The engine runs one physics step per frame, so results depend on the frame rate.
    Each rate passed to --fps is simulated. The first one is used for the generated table.

Tables have a row every --range-step metres, with the pitch and height correction rounded
to --pitch-step and --correction-step, so a gunner can interpolate between rows and apply
the correction in their head. With --write, the table replaces the one in the scope class,
headed by the command that made it: rerun that command to regenerate it.

Examples:
  python3 range_table.py --vehicle DH_WespeTank --range-step 100 --pitch-step 1 --correction-step 1
  python3 range_table.py --vehicle DH_Model35Mortar --high-angle --range-step 50 --pitch-step 0.5 --correction-step 0.1
  python3 range_table.py --projectile DH_Kz8cmGrW42ProjectileHE --scope DHArtillerySpottingScope_AxisMortar \
      --high-angle --min-pitch 45 --max-pitch 88 --range-step 25 --pitch-step 0.5 --fps 32 60 120
"""

from __future__ import annotations

import argparse
import math
import re
import shlex
import sys
from decimal import Decimal

from ro_ballistics import BallisticProjectile
from unreal import ROOT, bone_location, bone_pitch, class_defaults, object_path, object_properties, skeletal_mesh

METERS_PER_UU = 0.01656945917285259809119830328738  # DHUnits
UU_PER_ROTATION = 65536
ANGLE_SHIFT = 2  # FGlobalMath: the sine table has 65536 >> 2 entries
MIN_MILS_PITCH_STEP = 5
ANGLE_UNITS = ['AU_Unreal', 'AU_Degrees', 'AU_Milliradians', 'AU_Radians']  # UUnits.EAngleUnit


def qualify(class_name: str) -> str:
    """Adds the package to a class name: DH_WespeTank -> DH_Vehicles.DH_WespeTank."""
    if '.' in class_name:
        return class_name

    matches = list(ROOT.glob(f'*/Classes/{class_name}.uc'))
    if not matches:
        sys.exit(f'Class {class_name} not found.')

    return f'{matches[0].parent.parent.name}.{class_name}'


# --- Angles -----------------------------------------------------------------

def to_radians(pitch: float, unit: str) -> float:
    return pitch * {'AU_Unreal': 2.0 * math.pi / UU_PER_ROTATION, 'AU_Degrees': math.pi / 180.0,
                    'AU_Milliradians': 0.001, 'AU_Radians': 1.0}[unit]


def to_unreal(radians: float) -> float:
    return radians * UU_PER_ROTATION / (2.0 * math.pi)


def launch_direction(pitch: int) -> tuple[float, float]:
    """FRotator::Vector() uses the engine's sine table, so only every 4th pitch unit is distinct."""
    angle = (pitch >> ANGLE_SHIFT) * 2.0 * math.pi / (UU_PER_ROTATION >> ANGLE_SHIFT)

    return math.cos(angle), math.sin(angle)


# --- Launch geometry --------------------------------------------------------

class Geometry:
    """Where, and in which direction, a gun fires at a given pitch. Lengths in uu, in the vertical plane of fire."""

    def __init__(self, height: float = 0.0):
        self.pivot = (0.0, height)  # pitch bone, forward of the weapon's location and above the ground
        self.fire_bone = (0.0, 0.0)  # fire bone, relative to the pitch bone at zero pitch
        self.fire_offset = 0.0  # WeaponFireOffset
        self.fire_bone_pitch = 0.0  # added to the launch pitch (PRM_MuzzleBone: the fire bone's own pitch)
        self.added_pitch = 0
        self.gun_pitch_offset = 0  # GunPitchOffset: what the scope adds to the gun's pitch
        self.min_pitch, self.max_pitch = -16384, 16384  # elevation limits, as the scope shows them
        self.details = [('Gun geometry', f"none: the shell starts {height * METERS_PER_UU:g} m up, at the weapon's location")]

    @classmethod
    def from_vehicle(cls, vehicle: dict, pawn: dict, cannon: dict) -> 'Geometry':
        weapon = vehicle['PassengerWeapons'][0]
        body = skeletal_mesh(vehicle['Mesh'])
        turret = skeletal_mesh(cannon['Mesh'])
        mount = bone_location(body, weapon['WeaponBone'])

        # The vehicle rests on its wheels if it has any (as tanks do), otherwise on the bottom of its mesh.
        wheels = [object_properties(w) for w in vehicle.get('Wheels', [])]
        if wheels:
            ground = min(bone_location(body, w['BoneName'])[2] + w.get('BoneOffset', {}).get('Z', 0.0)
                         - w['WheelRadius'] for w in wheels)
            ground_source = f'bottom of {len(wheels)} wheels'
        else:
            ground = body['min'][2]
            ground_source = 'bottom of body mesh'

        pitch_bone, fire_bone = cannon['PitchBone'], cannon['WeaponFireAttachmentBone']
        pivot = bone_location(turret, pitch_bone)
        fire = bone_location(turret, fire_bone, relative_to=pitch_bone)

        geometry = cls()
        geometry.pivot = (pivot[0], mount[2] + pivot[2] - ground)
        geometry.fire_bone = (fire[0], fire[2])
        geometry.fire_offset = cannon.get('WeaponFireOffset', 0.0)
        geometry.added_pitch = int(cannon.get('AddedPitch', 0))
        geometry.gun_pitch_offset = int(pawn.get('GunPitchOffset', 0))

        # As DHVehicleWeaponPawn.GetGunPitchMin and GetGunPitchMax.
        down = int(cannon.get('CustomPitchDownLimit', 0))
        geometry.min_pitch = (down - 65535 if down >= 32768 else down) + geometry.gun_pitch_offset
        geometry.max_pitch = int(cannon.get('CustomPitchUpLimit', 0)) + geometry.gun_pitch_offset
        rotation_mode = cannon.get('ProjectileRotationMode', 'PRM_CurrentAim')
        if rotation_mode == 'PRM_MuzzleBone':
            geometry.fire_bone_pitch = bone_pitch(turret, fire_bone)
        def meters(uu: float) -> str:
            return f'{uu * METERS_PER_UU:.2f} m'

        def degrees(uu: float) -> str:
            return f'{uu * 360.0 / UU_PER_ROTATION:.2f} deg'

        geometry.details = [
            ('Weapon mount', f'{weapon["WeaponBone"]}, {meters(mount[2] - ground)} above the ground ({ground_source})'),
            ('Pitch bone', f'{pitch_bone}, {meters(geometry.pivot[1])} up, {meters(pivot[0])} forward of the mount'),
            ('Fire bone', f'{fire_bone}, {meters(fire[0])} along, {meters(fire[2])} above the pitch bone'),
            ('WeaponFireOffset', meters(geometry.fire_offset)),
            ('Rotation mode', f'{rotation_mode}, fire bone pitch {degrees(geometry.fire_bone_pitch)}'),
            ('GunPitchOffset', degrees(geometry.gun_pitch_offset)),
            ('AddedPitch', degrees(geometry.added_pitch)),
        ]
        return geometry

    def launch(self, pitch: int) -> tuple[float, float, int]:
        """Returns the spawn location (forward, up) and the launch pitch for a pitch as the scope shows it."""
        aim = pitch - self.gun_pitch_offset  # CurrentAim: the pitch bone's rotation
        cos_a, sin_a = math.cos(to_radians(aim, 'AU_Unreal')), math.sin(to_radians(aim, 'AU_Unreal'))
        launch_pitch = round(aim + self.fire_bone_pitch) + self.added_pitch
        cos_b, sin_b = math.cos(to_radians(launch_pitch, 'AU_Unreal')), math.sin(to_radians(launch_pitch, 'AU_Unreal'))
        fx, fz = self.fire_bone

        x = self.pivot[0] + fx * cos_a - fz * sin_a + self.fire_offset * cos_b
        z = self.pivot[1] + fx * sin_a + fz * cos_a + self.fire_offset * sin_b
        return x, z, launch_pitch


# --- Simulation -------------------------------------------------------------

def simulate_range(props: dict, launch_pitch: int, x0: float, z0: float, fps: float,
                   target_z: float = 0.0) -> tuple[float, float]:
    """
    Returns the horizontal distance (m) at which a shell launched from (x0, z0) uu comes down to the target's height
    (uu above the ground), and its time of flight (s), or NaNs if it never gets that high.
    """
    cos_pitch, sin_pitch = launch_direction(launch_pitch)
    speed = props['Speed']

    shell = BallisticProjectile(
        velocity=[speed * cos_pitch, 0.0, speed * sin_pitch],
        location=[x0, 0.0, z0],
        ballistic_coefficient=props['BallisticCoefficient'],
        b_true_ballistics=props.get('bTrueBallistics', False),
        b_initial_acceleration=props.get('bInitialAcceleration', False),
        speed_fudge_scale=props.get('SpeedFudgeScale', 0.0),
        min_fudge_scale=props.get('MinFudgeScale', 0.0),
        initial_acceleration_time=props.get('InitialAccelerationTime', 0.0),
        max_speed=props.get('MaxSpeed', 0.0),
    )

    apex = z0

    while shell.flight_time < 300.0:
        x, z = shell.location[0], shell.location[2]
        shell.step(1.0 / fps)
        apex = max(apex, shell.location[2])

        if shell.velocity[2] < 0.0 and shell.location[2] <= target_z:
            if apex < target_z:
                return math.nan, math.nan

            fraction = (z - target_z) / (z - shell.location[2]) if z > shell.location[2] else 0.0
            return ((x + fraction * (shell.location[0] - x)) * METERS_PER_UU,
                    shell.flight_time - (1.0 - fraction) / fps)

    return math.nan, math.nan


class Weapon:
    def __init__(self, props: dict, geometry: Geometry, fps: float):
        self.props, self.geometry, self.fps = props, geometry, fps
        self.cache: dict[tuple[int, float], tuple[float, float]] = {}

    def simulate(self, pitch: int, height: float = 0.0) -> tuple[float, float]:
        """The range (m) and time of flight (s) of a shell fired at the pitch (uu) at a target the height (m) up."""
        if (pitch, height) not in self.cache:
            x, z, launch_pitch = self.geometry.launch(pitch)
            self.cache[pitch, height] = simulate_range(self.props, launch_pitch, x, z, self.fps, height / METERS_PER_UU)
        return self.cache[pitch, height]

    def range_at(self, pitch: int, height: float = 0.0) -> float:
        return self.simulate(pitch, height)[0]

    def max_range_pitch(self, height: float = 0.0) -> int:
        """Ternary search over pitch for maximum range. Pitches that can't reach the height count as no range."""
        def reach(pitch):
            r = self.range_at(pitch, height)
            return -1.0 if math.isnan(r) else r

        lo, hi = 0, 16383
        while hi - lo > 8:
            a, b = lo + (hi - lo) // 3, hi - (hi - lo) // 3
            if reach(a) <= reach(b):
                lo = a
            else:
                hi = b
        return max(range(lo, hi + 1), key=reach)

    def pitch_for_range(self, target: float, high_angle: bool, height: float = 0.0) -> float:
        """
        Returns the pitch (uu) that hits the range and height (m), or NaN if out of reach.

        Only every 4th pitch unit fires in a different direction (see launch_direction), so range is a step function
        of pitch. The search runs on that grid and interpolates between its points, to give a smooth result.
        """
        peak = self.max_range_pitch(height)

        if not self.range_at(peak, height) >= target:
            return math.nan

        # Range increases with pitch on the low-angle branch and decreases on the high-angle branch.
        step = 1 << ANGLE_SHIFT
        lo, hi = (peak // step, 16383 // step) if high_angle else (-2048 // step, peak // step)

        while hi - lo > 1:
            mid = (lo + hi) // 2
            if (self.range_at(mid * step, height) >= target) == high_angle:
                lo = mid
            else:
                hi = mid

        r_lo, r_hi = self.range_at(lo * step, height), self.range_at(hi * step, height)
        if math.isnan(r_lo) or math.isnan(r_hi) or r_hi == r_lo:
            return float(hi * step)
        return (lo + (target - r_lo) / (r_hi - r_lo)) * step


# --- Main -------------------------------------------------------------------

def decimals(step: float) -> int:
    """The number of decimal places a step needs (0.05 -> 2)."""
    return max(0, -Decimal(str(step)).normalize().as_tuple().exponent)


def round_to(value: float, step: float) -> float:
    return round(value / step) * step


def interpolate_table(rows: list[dict], rng: float) -> float | None:
    """The existing table's pitch at a range, interpolated between its rows, or None if outside the table."""
    rows = sorted(rows, key=lambda r: r['Range'])

    for a, b in zip(rows, rows[1:]):
        if a['Range'] <= rng <= b['Range'] and b['Range'] > a['Range']:
            return a['Pitch'] + (b['Pitch'] - a['Pitch']) * (rng - a['Range']) / (b['Range'] - a['Range'])

    return None


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument('--vehicle', help='gun or vehicle class (e.g. DH_WespeTank): uses its first weapon')
    source.add_argument('--projectile', help='projectile class (e.g. DH_Kz8cmGrW42ProjectileHE)')
    parser.add_argument('--scope', help="spotting scope class (default: the vehicle's)")
    parser.add_argument('--high-angle', action='store_true', help='fire above the angle of maximum range (mortars)')
    parser.add_argument('--range-step', type=float, default=100.0, help='range between rows (m)')
    parser.add_argument('--min-range', type=float, help='first row (default: one step, or as close as the gun can fire)')
    parser.add_argument('--max-range', type=float, help='last row (default: as far as the gun can fire)')
    parser.add_argument('--min-pitch', type=float, help="lowest elevation, in the scope's unit (default: the gun's)")
    parser.add_argument('--max-pitch', type=float, help="highest elevation, in the scope's unit (default: the gun's)")
    parser.add_argument('--pitch-step', type=float, default=1.0, help="what pitches are rounded to, in the scope's unit")
    parser.add_argument('--correction-step', type=float, help='what height corrections are rounded to (default: --pitch-step)')
    parser.add_argument('--interval', type=float, help="contour interval (m) for HeightCorrection (default: scope's)")
    parser.add_argument('--fps', type=float, nargs='+', default=[32.0],
                        help='frame rates to simulate; the first is used for the table (default: NetServerMaxTickRate)')
    parser.add_argument('--height', type=float, default=0.0, help='launch height in metres (without --vehicle)')
    parser.add_argument('--write', action='store_true', help="replace the scope's RangeTable with the generated one")
    args = parser.parse_args()

    if args.vehicle:
        vehicle = class_defaults(qualify(args.vehicle))
        pawn = class_defaults(vehicle['PassengerWeapons'][0]['WeaponPawnClass'])
        cannon = class_defaults(pawn['GunClass'])
        projectile_name = cannon['PrimaryProjectileClass']
        scope_name = args.scope or pawn.get('ArtillerySpottingScopeClass')
        geometry = Geometry.from_vehicle(vehicle, pawn, cannon)
    else:
        projectile_name = qualify(args.projectile)
        scope_name = args.scope and qualify(args.scope)
        geometry = Geometry(args.height / METERS_PER_UU)

    if not scope_name:
        sys.exit('No spotting scope: give --scope.')

    props = class_defaults(projectile_name)
    scope = class_defaults(scope_name)
    existing = [{'Pitch': r.get('Pitch', 0.0), 'Range': r.get('Range', 0.0)} for r in scope.get('RangeTable', [])]
    unit = scope.get('PitchAngleUnit', ANGLE_UNITS[0])
    interval = args.interval or scope.get('ContourInterval', 10.0)
    pitch_step = args.pitch_step
    correction_step = args.correction_step or pitch_step

    # Gunners interpolate between rows in their heads, which is easiest with round numbers.
    if unit == 'AU_Milliradians' and pitch_step < MIN_MILS_PITCH_STEP:
        sys.exit(f'--pitch-step must be at least {MIN_MILS_PITCH_STEP} for a table in mils.')
    weapons = [Weapon(props, geometry, fps) for fps in args.fps]
    weapon = weapons[0]

    def to_unit(pitch: float) -> float:
        return to_radians(pitch, 'AU_Unreal') / to_radians(1, unit)

    if args.min_pitch is not None:
        geometry.min_pitch = to_unreal(to_radians(args.min_pitch, unit))
    if args.max_pitch is not None:
        geometry.max_pitch = to_unreal(to_radians(args.max_pitch, unit))

    symbol = {'AU_Unreal': 'uu', 'AU_Degrees': 'deg', 'AU_Milliradians': 'mils', 'AU_Radians': 'rad'}[unit]
    peak = weapon.max_range_pitch()
    details = [
        ('Shell', object_path(projectile_name)),
        ('Muzzle velocity', f'{props["Speed"] * METERS_PER_UU:.1f} m/s'),
        ('Ballistic coef.', f'{props["BallisticCoefficient"]:g}'),
        *geometry.details,
        ('Elevation limits', f'{to_unit(geometry.min_pitch):.1f} to {to_unit(geometry.max_pitch):.1f} {symbol}'),
        ('Maximum range', f'{weapon.range_at(peak):.0f} m at {to_unit(peak):.1f} {symbol} (level ground, ignoring limits)'),
        ('Frame rate', f'{weapon.fps:g} fps'),
    ]
    label_width = max(len(label) for label, _ in details)

    for label, value in details:
        print(f'{label:<{label_width}}  {value}')
    for w in weapons[1:]:
        print(f'{"":<{label_width}}  at {w.fps:g} fps: maximum range {w.range_at(w.max_range_pitch()):.0f} m')
    print()

    # Rows every range step, as far as the gun can fire within its pitch limits.
    step = args.range_step
    last = args.max_range or weapon.range_at(peak)
    ranges = [step * i for i in range(math.ceil((args.min_range or step) / step), math.floor(last / step) + 1)]
    rows = []

    print(f'{"Range":>6}{"Current":>9}' + ''.join(f'{f"{w.fps:g} fps":>9}' for w in weapons)
          + f'{"Diff":>8}{f"+{interval:g} m":>9}')

    for rng in ranges:
        pitches = [w.pitch_for_range(rng, args.high_angle) for w in weapons]

        if math.isnan(pitches[0]) or not geometry.min_pitch <= pitches[0] <= geometry.max_pitch:
            print(f'{rng:6g}  out of reach within the pitch limits')
            continue

        correction = weapon.pitch_for_range(rng, args.high_angle, interval) - pitches[0]
        x, z, _ = geometry.launch(round(pitches[0]))
        flight_time = weapon.simulate(round(pitches[0]))[1]
        rows.append((rng, to_unit(pitches[0]), to_unit(correction), flight_time, x * METERS_PER_UU, z * METERS_PER_UU))

        current = interpolate_table(existing, rng)
        print(f'{rng:6g}' + (f'{current:9.1f}' if current is not None else ' ' * 9)
              + ''.join(f'{to_unit(p):9.2f}' for p in pitches)
              + (f'{to_unit(pitches[0]) - current:+8.2f}' if current is not None else ' ' * 8)
              + f'{to_unit(correction):+9.2f}')

    print('\nCurrent is the existing table interpolated to the range. Diff is the first frame rate minus current.\n')

    # The table, rounded to the steps, headed by the command that made it and the details to validate it with.
    pitch_decimals, correction_decimals = decimals(pitch_step), decimals(correction_step)
    command = 'python3 range_table.py ' + shlex.join(sys.argv[1:] + ([] if args.write else ['--write']))
    columns = ['Range', f'Pitch ({symbol})', f'+{interval:g} m ({symbol})', 'Flight', 'Spawn', 'Spawn']
    debug_rows = [columns, ['', 'unrounded', 'unrounded', 'time', 'up', 'forward']]
    debug_rows += [[f'{rng:g} m', f'{pitch:.2f}', '-' if math.isnan(correction) else f'{correction:+.2f}',
                    f'{flight_time:.1f} s', f'{z:.2f} m', f'{x:.2f} m']
                   for rng, pitch, correction, flight_time, x, z in rows]
    widths = [max(len(r[i]) for r in debug_rows) for i in range(len(columns))]

    lines = [
        '// Generated by tools/ballistics/range_table.py. To regenerate, run in tools/ballistics:',
        f'// {command}',
        '//',
        *(f'// {label:<{label_width}}  {value}' for label, value in details),
        '//',
        *('// ' + '  '.join(cell.rjust(width) for cell, width in zip(r, widths)).rstrip() for r in debug_rows),
        f'PitchDecimalsTable={pitch_decimals}',
        f'HeightCorrectionDecimals={correction_decimals}',
    ]

    for i, (rng, pitch, correction, _, _, _) in enumerate(rows):
        line = f'RangeTable({i})=(Range={rng:g},Pitch={round_to(pitch, pitch_step):.{pitch_decimals}f}'
        if math.isnan(correction):
            line += ',bIsHigherTargetOutOfReach=true)'
        else:
            line += f',HeightCorrection={round_to(correction, correction_step):.{correction_decimals}f})'
        lines.append(line)

    print('\n'.join(lines))

    if args.write:
        write_range_table(qualify(object_path(scope_name)), lines)


def write_range_table(scope_name: str, lines: list[str]):
    """Replaces the generated block (or the RangeTable and decimals lines) in the scope class's defaultproperties."""
    package, name = scope_name.split('.')
    path = ROOT / package / 'Classes' / f'{name}.uc'
    text = path.read_bytes().decode('cp1252')
    newline = '\r\n' if '\r\n' in text else '\n'
    old = text.split(newline)
    generated = re.compile(r'\s*(RangeTable\(\d+\)\s*=|PitchDecimalsTable\s*=|HeightCorrectionDecimals\s*=)')
    marker = '// Generated by tools/ballistics/range_table.py'
    indices = [i for i, line in enumerate(old) if generated.match(line)]

    for i, line in enumerate(old):
        if line.strip().startswith(marker):
            j = i
            while j < len(old) and old[j].strip().startswith('//'):
                indices.append(j)
                j += 1

    indices.sort()

    if not indices:
        sys.exit(f'{path} has no RangeTable to replace.')

    indent = re.match(r'\s*', old[indices[0]]).group(0)
    new = old[:indices[0]] + [indent + line for line in lines]

    for i in range(indices[0], len(old)):
        # Drop the old lines, and a blank line left behind by one that was elsewhere.
        if i in indices or (old[i].strip() == '' and new[-1].strip() == '' and i - 1 in indices):
            continue
        new.append(old[i])

    path.write_bytes(newline.join(new).encode('cp1252'))
    print(f'Wrote {path.relative_to(ROOT)}.')


if __name__ == '__main__':
    main()
