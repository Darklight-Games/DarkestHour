"""Generates DH_MapData classes from the settings saved in the official maps.

Each map's DH_LevelInfo is read with `usagi pkg obj`, which reads the local .rom files and
uses no Git LFS bandwidth. Settings that equal the DHMapData defaults are left out.

    python tools/mapdata/generate.py --map-database <old DHMapDatabase.uc> [--maps <name> ...]

Without --map-database every map gets the default size (SIZE_Any). Existing data classes are
hand-edited after generation, so they are only replaced with --force. Run verify.py after
building to check that every class reproduces its map's values.
"""
import argparse
import codecs
import fnmatch
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MOD_DIR = ROOT / 'DarkestHourDev'
PACKAGE_DIR = ROOT / 'DH_MapData'
CLASSES_DIR = PACKAGE_DIR / 'Classes'
# Maps without a data class, as fnmatch patterns. Engine maps, and templates and test maps, which keep
# the settings saved in them so that changes made in UnrealEd still take effect.
SKIPPED_MAPS = ['Entry', 'DHIntro', 'DH-TEMPLATE_*', 'DH-Target_Range*', 'DH-Clean_Room', 'DH-StaticTestPlayground',
                'DH-Map_Vote_Hub']

AXIS_NATIONS = ['NATION_Germany', 'NATION_Italy']
ALLIED_NATIONS = ['NATION_USA', 'NATION_Britain', 'NATION_Canada', 'NATION_USSR', 'NATION_Poland',
                  'NATION_Czechoslovakia']
SEASONS = ['SEASON_Spring', 'SEASON_Summer', 'SEASON_Autumn', 'SEASON_Winter']
WEATHERS = ['WEATHER_Clear', 'WEATHER_Rainy', 'WEATHER_Snowy']

# Each nation's default construction loadout. A map that sets its team's loadout to this
# class gets the same result as leaving it unset.
NATION_LOADOUTS = {
    'NATION_Germany': 'DHConstructionLoadout_Germany',
    'NATION_Italy': 'DHConstructionLoadout_Italy',
    'NATION_USA': 'DHConstructionLoadout_USA',
    'NATION_Britain': 'DHConstructionLoadout_Britain',
    'NATION_Canada': 'DHConstructionLoadout_Canada',
    'NATION_USSR': 'DHConstructionLoadout_USSR',
    'NATION_Poland': 'DHConstructionLoadout_Poland',
    'NATION_Czechoslovakia': 'DHConstructionLoadout_USSR',
}

# The DHMapData defaults, which match the DH_LevelInfo defaults.
DEFAULTS = {
    'Size': 'SIZE_Any',
    'GameTypeClass': 'DHGameType_Push',
    'AxisNation': 'NATION_Germany',
    'AlliedNation': 'NATION_USA',
    'AxisUnitName': 'Axis',
    'AlliesUnitName': 'Allies',
    'AxisUnitDescription': 'Set the Axis unit description for this map here.',
    'AlliesUnitDescription': 'Set the Allies unit description for this map here.',
    'AxisReinforcementInterval': 30,
    'AlliesReinforcementInterval': 30,
    'RoundDuration': 10,
    'AlliesToAxisRatio': 0.5,
    'bHardTeamRatio': False,
    'BaseMunitionPercentages': [60.0, 60.0],
    'AttritionRateCurve': [],
    'bIsDangerZoneInitiallyEnabled': True,
    'DangerZoneNeutral': 128,
    'DangerZoneBalance': 0,
    'TempFahrenheit': 65,
    'Season': 'SEASON_Summer',
    'Weather': 'WEATHER_Clear',
    'TeamConstructionLoadoutClasses': [None, None],
    'Constructions': [],
    'RestrictedConstructions': [],
}

# The order settings are written in.
ORDER = list(DEFAULTS)

HEADER = """//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
"""


def split_top_level(text: str) -> list[str]:
    """Splits a comma-separated list, ignoring commas inside parentheses and strings."""
    parts, depth, quoted, start = [], 0, False, 0
    for i, c in enumerate(text):
        if c == '"':
            quoted = not quoted
        elif quoted:
            continue
        elif c == '(':
            depth += 1
        elif c == ')':
            depth -= 1
        elif c == ',' and depth == 0:
            parts.append(text[start:i])
            start = i + 1
    parts.append(text[start:])
    return [p for p in parts if p != '']


def unwrap(text: str) -> str:
    if not (text.startswith('(') and text.endswith(')')):
        raise ValueError(f'Expected parentheses: {text[:80]}')
    return text[1:-1]


def parse_struct(text: str) -> dict[str, str]:
    """Parses (A=1,B=2) into a dictionary with lowercase keys."""
    fields = {}
    for part in split_top_level(unwrap(text)):
        key, _, value = part.partition('=')
        fields[key.lower()] = value
    return fields


def parse_string(text: str) -> str:
    if not (text.startswith('"') and text.endswith('"')):
        raise ValueError(f'Expected a string: {text[:80]}')
    return text[1:-1]


def class_name(text: str) -> str | None:
    """Class'DH_Engine.DHGameType_Clash' -> DHGameType_Clash."""
    if text == 'None':
        return None
    match = re.fullmatch(r"Class'(?:[\w-]+\.)?(\w+)'", text)
    if not match:
        raise ValueError(f'Expected a class: {text}')
    return match.group(1)


def find_known_classes() -> set[str]:
    """Returns the lowercase names of this repository's classes, leaving out deprecated stubs."""
    names = set()
    for path in ROOT.glob('DH_*/Classes/*.uc'):
        if not re.search(r'^class\s+\w+\s+extends\s+DHDeprecated\b', path.read_text(encoding='cp1252'), re.MULTILINE):
            names.add(path.stem.lower())
    return names


# Classes a map can still refer to, by lowercase name.
KNOWN_CLASSES = find_known_classes()

# Map values that can't be carried over, by map name.
WARNINGS: dict[str, list[str]] = {}


def existing_class_name(map_name: str, setting: str, text: str) -> str | None:
    """Like class_name, but returns None for a class that is gone or deprecated, which the map's value can't match."""
    name = class_name(text)
    if name is not None and name.lower() not in KNOWN_CLASSES:
        WARNINGS.setdefault(map_name, []).append(f'{setting}: {name} is gone or deprecated and was left out')
        return None
    return name


def export_level_info(map_path: Path) -> dict[str, str]:
    """Returns the map's DH_LevelInfo properties, keyed by name with any (index) suffix."""
    result = subprocess.run(['usagi', 'pkg', 'obj', str(map_path), '--class', 'DH_LevelInfo', '--format', 'concise'],
                            capture_output=True, check=True)
    text = result.stdout.decode('utf-8')
    # String values may contain line breaks, so properties are split on the object prefix.
    prefix = re.compile(r"^DH_LevelInfo'[^\n]*?\.\w+' ", re.MULTILINE)
    objects = set(re.findall(r"^DH_LevelInfo'([^\n]*?\.\w+)' ", text, re.MULTILINE))
    if len(objects) != 1:
        raise ValueError(f'{map_path.name}: expected one DH_LevelInfo, found {sorted(objects)}')
    properties = {}
    for chunk in prefix.split(text)[1:]:
        key, _, value = chunk.rstrip('\r\n').partition('=')
        properties[key.lower()] = value
    return properties


def read_map_database(path: Path) -> dict[str, str]:
    sizes = {}
    for line in path.read_text(encoding='cp1252').splitlines():
        match = re.search(r'MapInfos\(\d+\)=\((.*)\)\s*$', line)
        if match:
            fields = parse_struct('(' + match.group(1) + ')')
            sizes[parse_string(fields['name']).lower()] = fields.get('size', 'SIZE_Any')
    return sizes


def effective_settings(map_name: str, properties: dict[str, str], size: str) -> dict:
    """Returns every covered setting's value as the map uses it today."""
    s = json.loads(json.dumps(DEFAULTS))
    s['Size'] = size

    def get(name):
        return properties.get(name.lower())

    if get('GameTypeClass') is not None:
        s['GameTypeClass'] = class_name(get('GameTypeClass'))
    if get('AxisNation') is not None:
        s['AxisNation'] = AXIS_NATIONS[int(get('AxisNation'))]
    if get('AlliedNation') is not None:
        s['AlliedNation'] = ALLIED_NATIONS[int(get('AlliedNation'))]

    for side, prefix in (('Axis', 'Axis'), ('Allies', 'Allies')):
        if get(side) is None:
            continue
        # usagi doesn't escape quotes inside strings, and some unit names contain them,
        # so the name is cut out by the fields around it before the struct is split.
        match = re.fullmatch(r'(.*,UnitName=)"(.*)"(,UnitInsignia=.*)', get(side))
        if not match:
            raise ValueError(f'{side} struct has no unit name: {get(side)}')
        fields = parse_struct(match.group(1) + '""' + match.group(3))
        if 'reinforcementinterval' not in fields:
            raise ValueError(f'{side} struct has no reinforcement interval: {get(side)}')
        s[prefix + 'UnitName'] = normalise_text(map_name, prefix + 'UnitName', match.group(2))
        s[prefix + 'ReinforcementInterval'] = int(fields['reinforcementinterval'])

    for name in ('AxisUnitDescription', 'AlliesUnitDescription'):
        if get(name) is not None:
            s[name] = normalise_text(map_name, name, parse_string(get(name)))

    for name in ('RoundDuration', 'DangerZoneNeutral', 'DangerZoneBalance', 'TempFahrenheit'):
        if get(name) is not None:
            s[name] = int(get(name))
    if get('AlliesToAxisRatio') is not None:
        s['AlliesToAxisRatio'] = float(get('AlliesToAxisRatio'))
    for name in ('bHardTeamRatio', 'bIsDangerZoneInitiallyEnabled'):
        if get(name) is not None:
            s[name] = get(name) == 'True'
    if get('Season') is not None:
        s['Season'] = SEASONS[int(get('Season'))]
    if get('Weather') is not None:
        s['Weather'] = WEATHERS[int(get('Weather'))]

    for index in range(2):
        value = get('BaseMunitionPercentages' + ('' if index == 0 else f'({index})'))
        if value is not None:
            s['BaseMunitionPercentages'][index] = float(value)

    if get('AttritionRateCurve') is not None:
        points = parse_struct(get('AttritionRateCurve')).get('points', '()')
        s['AttritionRateCurve'] = [[float(p['inval']), float(p['outval'])]
                                   for p in map(parse_struct, split_top_level(unwrap(points)))]

    nations = (s['AxisNation'], s['AlliedNation'])
    for index in range(2):
        value = get('TeamConstructionLoadoutClasses' + ('' if index == 0 else f'({index})'))
        loadout = existing_class_name(map_name, 'TeamConstructionLoadoutClasses', value) if value is not None else None
        # The nation's own default loadout behaves exactly like no loadout.
        if loadout != NATION_LOADOUTS[nations[index]]:
            s['TeamConstructionLoadoutClasses'][index] = loadout

    if get('Constructions') is not None:
        for entry in map(parse_struct, split_top_level(unwrap(get('Constructions')))):
            construction_class = existing_class_name(map_name, 'Constructions', entry['constructionclass'])
            # An entry without a class matches no construction, so it has no effect.
            if construction_class is None:
                continue
            s['Constructions'].append({
                'TeamIndex': int(entry.get('teamindex', '0')),
                'ConstructionClass': construction_class,
                'Limit': int(entry.get('limit', '0')),
                'MaxActive': int(entry.get('maxactive', '0')),
            })
    if get('RestrictedConstructions') is not None:
        # Empty entries restrict nothing, so they are left out.
        restricted = [existing_class_name(map_name, 'RestrictedConstructions', c)
                      for c in split_top_level(unwrap(get('RestrictedConstructions')))]
        s['RestrictedConstructions'] = [c for c in restricted if c is not None]

    return s


def official_map_paths() -> list[Path]:
    """Returns the official maps, checking that no two would share a data class name."""
    paths = sorted((MOD_DIR / 'Maps').glob('*.rom'), key=lambda p: p.stem.lower())
    paths = [p for p in paths if not any(fnmatch.fnmatch(p.stem, pattern) for pattern in SKIPPED_MAPS)]
    class_names = {}
    for path in paths:
        key = data_class_name(path.stem).lower()
        if key in class_names:
            sys.exit(f'{path.stem} and {class_names[key]} would share the class name {data_class_name(path.stem)}')
        class_names[key] = path.stem
    return paths


def data_class_name(map_name: str) -> str:
    """DH-Champs_d'Agonie_Advance -> DHMapData_Champs_dAgonie_Advance."""
    name = re.sub(r'^DH-', '', map_name)
    name = re.sub(r'[^A-Za-z0-9_]', lambda m: '_' if m.group(0) == '-' else '', name)
    return 'DHMapData_' + name


def format_float(value: float) -> str:
    text = f'{value:.6f}'.rstrip('0')
    return text + '0' if text.endswith('.') else text


# Text that is changed before it is written. The game font has no spade glyph and shows it as "~".
SUBSTITUTIONS = {' (♠)': ''}


def normalise_text(map_name: str, setting: str, value: str) -> str:
    """Returns the text as it can be written in a default property string."""
    original = value
    # Line breaks can't be written in a string literal; "|" is the briefing text's line break.
    value = value.replace('\r\n', '|').replace('\n', '|')
    for old, new in SUBSTITUTIONS.items():
        value = value.replace(old, new)
    # A default property string can't contain '"', so straight quotes become curly quotes, alternating open
    # and close. The game font draws curly quotes the same as straight ones.
    parts = value.split('"')
    value = parts[0] + ''.join(('“' if i % 2 == 0 else '”') + part for i, part in enumerate(parts[1:]))
    if value != original:
        WARNINGS.setdefault(map_name, []).append(f'{setting}: line breaks, quotes or symbols were replaced')
    return value


def format_string(value: str) -> str:
    return '"' + value + '"'


def format_value(value) -> str:
    if isinstance(value, bool):
        return 'true' if value else 'false'
    if isinstance(value, float):
        return format_float(value)
    if isinstance(value, int):
        return str(value)
    return value


def setting_lines(name: str, value) -> list[str]:
    """Returns the defaultproperties lines for one setting."""
    if name in ('AxisUnitName', 'AlliesUnitName', 'AxisUnitDescription', 'AlliesUnitDescription'):
        return [f'{name}={format_string(value)}']
    if name in ('GameTypeClass',):
        return [f"{name}=Class'{value}'"]
    if name == 'BaseMunitionPercentages':
        return [f'{name}({i})={format_float(v)}' for i, v in enumerate(value) if v != DEFAULTS[name][i]]
    if name == 'TeamConstructionLoadoutClasses':
        return [f"{name}({i})=Class'{v}'" for i, v in enumerate(value) if v is not None]
    if name == 'AttritionRateCurve':
        points = ','.join(f'(InVal={format_float(i)},OutVal={format_float(o)})' for i, o in value)
        return [f'{name}=(Points=({points}))']
    if name == 'Constructions':
        return [f"{name}({i})=(TeamIndex={c['TeamIndex']},ConstructionClass=Class'{c['ConstructionClass']}',"
                f"Limit={c['Limit']},MaxActive={c['MaxActive']})" for i, c in enumerate(value)]
    if name == 'RestrictedConstructions':
        return [f"{name}({i})=Class'{c}'" for i, c in enumerate(value)]
    return [f'{name}={format_value(value)}']


def write_text(path: Path, text: str):
    """Writes a .uc file as UTF-16 with a byte order mark.

    The compiler maps each byte of a Windows-1252 file to the character with the same code, so only Latin-1
    text would survive. UTF-16 keeps curly quotes and dashes. Git stores these files as UTF-8 (see .gitattributes).
    """
    path.write_bytes(codecs.BOM_UTF16_LE + text.replace('\n', '\r\n').encode('utf-16-le'))


def write_data_class(map_name: str, settings: dict):
    lines = []
    for name in ORDER:
        if settings[name] != DEFAULTS[name]:
            lines += setting_lines(name, settings[name])
    body = ''.join(f'    {line}\n' for line in lines)
    text = (f'{HEADER}// Settings for {map_name}.\n'
            f'//==============================================================================\n\n'
            f'class {data_class_name(map_name)} extends DHMapData;\n\n'
            f'defaultproperties\n{{\n{body}}}\n')
    write_text(CLASSES_DIR / f'{data_class_name(map_name)}.uc', text)


def write_registry(map_names: list[str]):
    entries = ''.join(f'    Entries({i})=(MapName="{name}",MapDataClass=Class\'{data_class_name(name)}\')\n'
                      for i, name in enumerate(map_names))
    text = (f'{HEADER}// The data classes of the official maps.\n'
            f'//==============================================================================\n\n'
            f'class DHMapDataRegistry_Official extends DHMapDataRegistry;\n\n'
            f'defaultproperties\n{{\n{entries}}}\n')
    write_text(CLASSES_DIR / 'DHMapDataRegistry_Official.uc', text)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--map-database', type=Path, help='The DHMapDatabase.uc that still lists MapInfos')
    parser.add_argument('--maps', nargs='*', help='Only these maps (names without .rom)')
    parser.add_argument('--force', action='store_true', help='Replace data classes that already exist')
    args = parser.parse_args()

    sizes = read_map_database(args.map_database) if args.map_database else {}
    map_paths = official_map_paths()
    selected = [p for p in map_paths if not args.maps or p.stem in args.maps]

    CLASSES_DIR.mkdir(parents=True, exist_ok=True)
    for path in selected:
        class_path = CLASSES_DIR / f'{data_class_name(path.stem)}.uc'
        if class_path.exists() and not args.force:
            print(f'{path.stem}: {class_path.name} already exists, use --force to replace it')
            continue
        settings = effective_settings(path.stem, export_level_info(path), sizes.get(path.stem.lower(), 'SIZE_Any'))
        write_data_class(path.stem, settings)
        print(f'{path.stem} -> {class_path.name}')

    # The registry always lists every official map.
    write_registry([p.stem for p in map_paths])

    if args.map_database:
        missing = sorted(set(sizes) - {p.stem.lower() for p in map_paths})
        if missing:
            print(f'Maps in the map database with no map file: {", ".join(missing)}')

    for map_name, warnings in sorted(WARNINGS.items()):
        for warning in warnings:
            print(f'{map_name}: {warning}')


if __name__ == '__main__':
    main()
