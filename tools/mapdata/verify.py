"""Checks that the compiled DH_MapData package reproduces the settings saved in the official maps.

    python tools/mapdata/verify.py [--maps <name> ...]

Build first with `usagi build`. For each official map, this compares the values its data class
compiles to, inherited and included values resolved, with the values saved in the map. It also
checks that the registry lists every official map exactly once and nothing else.

Size is only stored in the data classes, so it isn't compared. A difference is expected once a
data class has been changed on purpose; before that, any difference is a generator bug.
"""
import argparse
import json
import re
import subprocess
import sys

import layout
import roles

from generate import (DEFAULTS, MOD_DIR, POOL_FIELDS, class_name, data_class_name, effective_settings, export_map,
                      official_map_paths, parse_struct, split_top_level, unwrap)

PACKAGE_PATH = MOD_DIR / 'System' / 'DH_MapData.u'

# The value an enum has when usagi leaves it out for being zero.
FIRST_ENUM_VALUES = {
    'Size': 'SIZE_Any',
    'AxisNation': 'NATION_Germany',
    'AlliedNation': 'NATION_USA',
    'Season': 'SEASON_Spring',
    'Weather': 'WEATHER_Clear',
}


def compiled_defaults() -> dict[str, dict[str, str]]:
    """Returns every class's resolved default properties, keyed by class and lowercase property name."""
    result = subprocess.run(['usagi', 'pkg', 'defaults', str(PACKAGE_PATH), '--all', '--format', 'json'],
                            capture_output=True, check=True)
    classes = {}
    for entry in json.loads(result.stdout.decode('utf-8')):
        name = re.fullmatch(r"Class'[\w-]+\.(\w+)'", entry['class']).group(1)
        classes[name] = {p['name'].lower(): p['value'] for p in entry['properties']}
    return classes


def string_value(text: str | None) -> str:
    return '' if text is None else text[1:-1]


def class_value(text: str | None) -> str | None:
    return None if text is None else class_name(text)


def compiled_settings(classes: dict[str, dict[str, str]], name: str) -> dict:
    """Returns the settings a data class applies, in the form effective_settings uses."""
    props = classes[name]

    def get(key):
        return props.get(key.lower())

    s = {}
    for key, default in DEFAULTS.items():
        value = get(key)
        if key in FIRST_ENUM_VALUES:
            s[key] = value if value is not None else FIRST_ENUM_VALUES[key]
        elif isinstance(default, bool):
            s[key] = value == 'True'
        elif isinstance(default, int):
            s[key] = int(value) if value is not None else 0
        elif isinstance(default, float):
            s[key] = float(value) if value is not None else 0.0
        elif isinstance(default, str):
            s[key] = class_value(value) if key == 'GameTypeClass' else string_value(value)

    s['BaseMunitionPercentages'] = [float(get(f'BaseMunitionPercentages({i})') or 0) for i in range(2)]
    s['TeamConstructionLoadoutClasses'] = [class_value(get(f'TeamConstructionLoadoutClasses({i})'))
                                           for i in range(2)]
    s['AttritionRateCurve'] = []
    if get('AttritionRateCurve') is not None:
        points = unwrap(parse_struct(get('AttritionRateCurve')).get('points', '()'))
        # usagi prints a point that is all zeros as an empty element.
        for point in points.split(',(') if points else []:
            fields = parse_struct('(' + point.lstrip('(')) if point else {}
            s['AttritionRateCurve'].append([float(fields.get('inval', 0)), float(fields.get('outval', 0))])

    # Included classes' entries come first, as DHMapData.GetConstructions adds them.
    s['Constructions'], s['RestrictedConstructions'] = [], []
    for source in included_classes(classes, name):
        source_props = classes[source]
        for i in range(len(source_props)):
            entry = source_props.get(f'constructions({i})')
            if entry is None:
                continue
            fields = parse_struct(entry)
            s['Constructions'].append({
                'TeamIndex': int(fields.get('teamindex', '0')),
                'ConstructionClass': class_value(fields.get('constructionclass')),
                'Limit': int(fields.get('limit', '0')),
                'MaxActive': int(fields.get('maxactive', '0')),
            })
        for i in range(len(source_props)):
            restricted = class_value(source_props.get(f'restrictedconstructions({i})'))
            if restricted is not None and restricted not in s['RestrictedConstructions']:
                s['RestrictedConstructions'].append(restricted)

    s['TeamAddSpawningEnabledTime'] = [int(get(f'TeamAddSpawningEnabledTime({i})') or 0) for i in range(2)]
    s['MaxTeamVehicles'] = [int(get(f'MaxTeamVehicles({i})') or 0) for i in range(2)]
    reinforcements = parse_struct(get('PhaseEndReinforcements') or '()')
    s['PhaseEndReinforcements'] = [int(reinforcements.get('axisreinforcements', 0)),
                                   int(reinforcements.get('alliesreinforcements', 0))]

    # Included classes' pools come first, as DHMapData.GetVehiclePools adds them.
    s['VehiclePools'] = []
    for source in included_classes(classes, name):
        source_props = classes[source]
        for i in range(len(source_props)):
            entry = source_props.get(f'vehiclepools({i})')
            if entry is not None:
                s['VehiclePools'].append(compiled_pool(entry))

    # Role entries are numbered with gaps, and the unused indices are empty entries with no role.
    parsers = {'RoleSettings': compiled_role_setting, 'RoleItems': compiled_role_item,
               'RoleGivenItems': compiled_role_given_item, 'RolePawns': compiled_role_pawn}
    for setting, parse in parsers.items():
        s[setting] = []
        for source in included_classes(classes, name):
            source_props = classes[source]
            indices = sorted(int(m.group(1)) for key in source_props
                             if (m := re.fullmatch(rf'{setting.lower()}\((\d+)\)', key)))
            for i in indices:
                fields = parse_struct(source_props[f'{setting.lower()}({i})'])
                if class_value(fields.get('role')) is not None:
                    s[setting].append(parse(source_props[f'{setting.lower()}({i})']))
    return s


def compiled_role(fields: dict[str, str]) -> dict:
    """Returns the Role and Instance of a compiled role entry."""
    role = class_value(fields.get('role'))
    return {'Role': roles.role_classes()[role.lower()][0], 'Instance': int(fields.get('instance', 0))}


def compiled_role_setting(text: str) -> dict:
    fields = parse_struct(text)
    setting = fields.get('setting', roles.ROLE_SETTINGS[0][0])
    kind = roles.setting_kind(setting)
    if kind == 'hand':
        value = fields.get('handtype', roles.HAND_TYPES[0])
    elif kind == 'weapon':
        value = fields.get('weapontype', roles.WEAPON_TYPES[0])
    elif kind == 'object':
        value = None if fields.get('texture') in (None, 'None') else fields['texture']
    elif kind == 'bool':
        value = int(fields.get('value', 0)) != 0
    else:
        value = int(fields.get('value', 0))
    return {**compiled_role(fields), 'Setting': setting, 'Value': value}


def compiled_role_item(text: str) -> dict:
    fields = parse_struct(text)
    return {**compiled_role(fields), 'Slot': fields.get('slot', roles.ROLE_SLOTS[0][0]),
            'Index': int(fields.get('index', 0)), 'Item': class_value(fields.get('item')),
            'Attachment': class_value(fields.get('attachment'))}


def compiled_role_given_item(text: str) -> dict:
    fields = parse_struct(text)
    return {**compiled_role(fields), 'Item': fields.get('item', '""').strip('"')}


def compiled_role_pawn(text: str) -> dict:
    fields = parse_struct(text)
    return {**compiled_role(fields), 'PawnClass': class_value(fields.get('pawnclass')),
            'Weight': round(float(fields.get('weight', 0)), 6)}


def compiled_pool(text: str) -> dict:
    """Returns a compiled vehicle pool's fields, in the form effective_settings uses."""
    fields = parse_struct(text)
    pool = {}
    for name, kind in POOL_FIELDS:
        value = fields.get(name.lower())
        if kind == 'name':
            # usagi quotes names in compiled defaults but not in map exports. Names ignore case, and a
            # package keeps the first spelling it saw of each, so they are compared in lowercase.
            value = value.strip('"').lower() if value is not None else None
            pool[name] = None if value in (None, 'none', '') else value
        elif kind == 'class':
            pool[name] = class_value(value)
        elif kind == 'bool':
            pool[name] = value == 'True'
        elif kind == 'int':
            pool[name] = int(value or 0)
        else:
            pool[name] = float(value or 0)
    return pool


def included_classes(classes: dict[str, dict[str, str]], name: str, visited: set | None = None) -> list[str]:
    """Returns a class's includes, recursively, followed by the class itself."""
    visited = set() if visited is None else visited
    if name in visited:
        return []
    visited.add(name)
    props = classes[name]
    result = []
    for i in range(len(props)):
        include = class_value(props.get(f'includes({i})'))
        if include is not None:
            result += included_classes(classes, include, visited)
    return result + [name]


def is_same(a, b) -> bool:
    """Compares two values, allowing for float rounding."""
    if isinstance(a, float) and isinstance(b, (int, float)):
        return abs(a - b) < 1e-5
    if isinstance(a, list) and isinstance(b, list):
        return len(a) == len(b) and all(is_same(x, y) for x, y in zip(a, b))
    if isinstance(a, dict) and isinstance(b, dict):
        return a.keys() == b.keys() and all(is_same(a[k], b[k]) for k in a)
    return a == b


def by_team(key: str, entries: list[dict]) -> list[dict]:
    """Returns constructions or vehicle pools grouped by team, keeping each team's order, as layout.py
    writes them. The game finds constructions by class and team, and lists each team's vehicles in pool
    order, so this order works the same as the map's."""
    if key == 'Constructions':
        return sorted(entries, key=lambda c: c['TeamIndex'])
    return sorted(entries, key=lambda p: layout.vehicle_teams()[p['VehicleClass'].lower()])


def differences(expected: dict, actual: dict) -> list[str]:
    result = []
    for key in DEFAULTS:
        e, a = expected[key], actual[key]
        if key in ('Constructions', 'VehiclePools'):
            e, a = by_team(key, e), by_team(key, a)
        if key == 'AttritionRateCurve':
            # usagi prints a single all-zero point as no points; both evaluate to 0 everywhere.
            e, a = ([] if all(p == [0.0, 0.0] for p in c) else c for c in (e, a))
        if key != 'Size' and not is_same(e, a):
            result.append(f'{key}: map {e!r}, data class {a!r}')
    return result


def check_registry(classes: dict[str, dict[str, str]], map_names: list[str]) -> list[str]:
    problems = []
    registry = classes.get('DHMapDataRegistry_Official', {})
    entries = []
    for i in range(len(registry)):
        entry = registry.get(f'entries({i})')
        if entry is not None:
            fields = parse_struct(entry)
            entries.append((string_value(fields.get('mapname')), class_value(fields.get('mapdataclass'))))
    names = [n.lower() for n, _ in entries]
    for name in sorted({n for n in names if names.count(n) > 1}):
        problems.append(f'Registry: {name} is listed more than once')
    for name, data_class in entries:
        if name.lower() not in {m.lower() for m in map_names}:
            problems.append(f'Registry: {name} has no map file')
        if data_class not in classes:
            problems.append(f'Registry: {name} points to a missing class {data_class}')
    for name in map_names:
        if name.lower() not in names:
            problems.append(f'Registry: official map {name} has no data class')
    return problems


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--maps', nargs='*', help='Only these maps (names without .rom)')
    args = parser.parse_args()

    classes = compiled_defaults()
    map_paths = official_map_paths()
    problems = check_registry(classes, [p.stem for p in map_paths])

    for path in map_paths:
        if args.maps and path.stem not in args.maps:
            continue
        name = data_class_name(path.stem)
        if name not in classes:
            continue
        expected = effective_settings(path.stem, export_map(path), 'SIZE_Any')
        for pool in expected['VehiclePools']:
            for field, kind in POOL_FIELDS:
                if kind == 'name' and pool[field] is not None:
                    pool[field] = pool[field].lower()
        problems += [f'{path.stem}: {d}' for d in differences(expected, compiled_settings(classes, name))]

    print('\n'.join(problems) if problems else f'All {len(map_paths)} maps match their data classes.')
    sys.exit(1 if problems else 0)


if __name__ == '__main__':
    main()
