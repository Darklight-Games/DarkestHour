"""Lays out a DH_MapData class's default properties so that mappers can read and edit them.

    python tools/mapdata/layout.py [--maps <name> ...]

Settings are put into sections under headings, constructions and vehicle pools are grouped by team,
and comments explain team indices and special values, such as -1 or 255 for no limit. Only the order
of lines, the array indices of constructions and vehicle pools, and these comments change, so every
class keeps its values. Comments written by hand are kept with the line they are on or above. Role
blocks are kept as they are (see roles.role_block_lines).

generate.py lays out the classes it writes in the same way. Build and run verify.py afterwards.
"""
import argparse
import json
import re
import subprocess
import sys
from functools import cache

from generate import CLASSES_DIR, MOD_DIR, data_class_name, official_map_paths, parse_struct, read_text, write_text

# Each section's heading and settings, in the order they are written.
SECTIONS = [
    ('Map', ['Includes', 'Size', 'GameTypeClass', 'Year', 'Month', 'AxisNation', 'AlliedNation']),
    ('Briefing', ['AxisUnitName', 'AlliesUnitName', 'AxisUnitDescription', 'AlliesUnitDescription']),
    ('Round', ['RoundDuration', 'NumObjectiveWin', 'AxisReinforcementInterval', 'AlliesReinforcementInterval',
               'AlliesToAxisRatio', 'bHardTeamRatio', 'BaseMunitionPercentages', 'AttritionRateCurve',
               'bIsDangerZoneInitiallyEnabled', 'DangerZoneNeutral', 'DangerZoneBalance']),
    ('Environment', ['TempFahrenheit', 'Season', 'Weather']),
    ('Constructions', ['TeamConstructionLoadoutClasses', 'RestrictedConstructions', 'Constructions']),
    ('Setup phase', ['SetupPhaseDuration', 'SpawningEnabledTime', 'TeamAddSpawningEnabledTime',
                     'bScaleUpPhaseEndReinforcements', 'bResetRoundTimer', 'PhaseEndReinforcements']),
    ('Vehicles', ['MaxTeamVehicles', 'VehiclePools']),
]
ROLE_SETTINGS = ['RoleSettings', 'RoleItems', 'RoleGivenItems', 'RolePawns']
SECTION_ORDER = {name: (index, position) for index, (_, names) in enumerate(SECTIONS)
                 for position, name in enumerate(names)}

# Settings indexed by team, which get the team's name as a comment.
TEAM_INDEXED = {'BaseMunitionPercentages', 'TeamConstructionLoadoutClasses', 'TeamAddSpawningEnabledTime',
                'MaxTeamVehicles'}
TEAMS = ['Axis', 'Allies']
# Settings listed by team, under the team's name.
TEAM_LISTS = {'Constructions': 'constructions', 'VehiclePools': 'vehicles'}

HEADING = '// --- {} ---'
UNLIMITED_BYTE = 255

# Comments this script writes, which it replaces each time it runs.
GENERATED_LINE_COMMENTS = re.compile(
    r'// (Axis|Allies|No time limit|Unlimited|Unlimited total|Unlimited at once|'
    r'((Respawn [\d:]+( seconds)?|[Uu]nlimited spawns|[Uu]nlimited active)(, )?)+)\.')
GENERATED_HEADINGS = ({HEADING.format(title) for title, _ in SECTIONS} | {HEADING.format('Roles')}
                      | {f'// {team} {kind}' for team in TEAMS for kind in TEAM_LISTS.values()})


@cache
def vehicle_teams() -> dict[str, int]:
    """Returns each vehicle class's team, by lowercase class name."""
    result = subprocess.run(['usagi', 'pkg', 'defaults', str(MOD_DIR / 'System' / 'DH_Vehicles.u'), '--all',
                             '--format', 'json'], capture_output=True, check=True)
    teams = {}
    for entry in json.loads(result.stdout.decode('utf-8')):
        name = re.fullmatch(r"Class'[\w-]+\.(\w+)'", entry['class']).group(1)
        props = {p['name'].lower(): p['value'] for p in entry['properties']}
        teams[name.lower()] = int(props.get('vehicleteam') or 0)
    return teams


def split_comment(line: str) -> tuple[str, str]:
    """Splits a line into its code and its trailing comment, ignoring // inside strings."""
    in_string = False
    for i, char in enumerate(line):
        if char == '"':
            in_string = not in_string
        elif not in_string and line.startswith('//', i):
            return line[:i].rstrip(), line[i:]
    return line.rstrip(), ''


def class_of(value: str, field: str) -> str | None:
    match = re.fullmatch(r"Class'(?:[\w-]+\.)?(\w+)'", parse_struct(value).get(field.lower(), 'None'))
    return match.group(1) if match else None


def team_of(key: str, value: str) -> int:
    if key == 'Constructions':
        return int(parse_struct(value).get('teamindex', 0))
    vehicle = class_of(value, 'VehicleClass')
    if vehicle is None or vehicle.lower() not in vehicle_teams():
        raise ValueError(f'Vehicle pool has an unknown vehicle class: {value}')
    return vehicle_teams()[vehicle.lower()]


def format_time(seconds: float) -> str:
    seconds = round(seconds)
    return f'{seconds // 60}:{seconds % 60:02}' if seconds >= 60 else f'{seconds} seconds'


def line_comment(key: str, index: int | None, value: str) -> str:
    """Returns the comment that explains a setting's value, or an empty string."""
    if key in TEAM_INDEXED and index in (0, 1):
        return f'// {TEAMS[index]}.'
    if key == 'RoundDuration' and value == '0':
        return '// No time limit.'
    if key == 'Constructions':
        fields = parse_struct(value)
        unlimited = [fields.get('limit') == '-1', fields.get('maxactive') == '-1']
        if all(unlimited):
            return '// Unlimited.'
        if unlimited[0]:
            return '// Unlimited total.'
        if unlimited[1]:
            return '// Unlimited at once.'
    if key == 'VehiclePools':
        fields = parse_struct(value)
        parts = []
        if float(fields.get('respawntime', 0)):
            parts.append(f"Respawn {format_time(float(fields['respawntime']))}")
        if int(fields.get('maxspawns', 0)) == UNLIMITED_BYTE:
            parts.append('unlimited spawns')
        if int(fields.get('maxactive', 0)) == UNLIMITED_BYTE:
            parts.append('unlimited active')
        if parts:
            text = ', '.join(parts)
            return f'// {text[0].upper()}{text[1:]}.'
    return ''


def parse_body(lines: list[str]) -> tuple[list[dict], list[str]]:
    """Returns the settings in a defaultproperties body, each with the comments above it, and the role
    block lines, which are kept as they are."""
    settings, comments = [], []
    for number, line in enumerate(lines):
        text = line.strip()
        if not text or text in GENERATED_HEADINGS:
            continue
        if text.startswith('//'):
            comments.append(text)
            continue
        match = re.fullmatch(r'(\w+)(?:\((\d+)\))?=(.*)', split_comment(text)[0])
        if not match:
            raise ValueError(f'Unexpected line: {line}')
        key = match.group(1)
        if key in ROLE_SETTINGS:
            # The role blocks run to the end, starting with the comments above the first entry.
            role_lines = [f'    {c}' for c in comments] + lines[number:]
            while role_lines and not role_lines[-1].strip():
                role_lines.pop()
            for role_line in role_lines:
                role_key = re.match(r'\s*(\w+)', role_line)
                if role_key and role_line.strip() and not role_line.strip().startswith('//') \
                        and role_key.group(1) not in ROLE_SETTINGS:
                    raise ValueError(f'{role_key.group(1)} comes after the role blocks')
            return settings, role_lines
        if key not in SECTION_ORDER:
            raise ValueError(f'Unknown setting: {key}')
        comment = split_comment(text)[1]
        if GENERATED_LINE_COMMENTS.fullmatch(comment):
            comment = ''
        settings.append({'key': key, 'index': None if match.group(2) is None else int(match.group(2)),
                         'value': match.group(3), 'comments': comments, 'comment': comment})
        comments = []
    if comments:
        raise ValueError(f'Comments with no setting after them: {comments}')
    return settings, []


def setting_lines(setting: dict, index: int | None = None) -> list[str]:
    index = setting['index'] if index is None else index
    code = setting['key'] + ('' if index is None else f'({index})') + '=' + setting['value']
    comment = setting['comment'] or line_comment(setting['key'], index, setting['value'])
    return setting['comments'] + [f'{code} {comment}' if comment else code]


def section_lines(settings: list[dict]) -> list[str]:
    lines = []
    for key in TEAM_LISTS:
        entries = [s for s in settings if s['key'] == key]
        if [s['index'] for s in entries] != list(range(len(entries))):
            raise ValueError(f'{key} must be numbered from 0 with no gaps')
    for setting in settings:
        if setting['key'] not in TEAM_LISTS:
            lines += setting_lines(setting)
    for key, kind in TEAM_LISTS.items():
        entries = [s for s in settings if s['key'] == key]
        # Each team keeps the order its entries had, which is the order of its deploy menu's vehicles.
        ordered = [(team, s) for team in range(len(TEAMS)) for s in entries if team_of(key, s['value']) == team]
        for number, (team, setting) in enumerate(ordered):
            if number == 0 or ordered[number - 1][0] != team:
                lines += ([''] if lines else []) + [f'// {TEAMS[team]} {kind}']
            lines += setting_lines(setting, number)
    return lines


def lay_out(text: str) -> str:
    """Returns a data class's text with its default properties laid out."""
    lines = text.split('\n')
    start = lines.index('{', lines.index('defaultproperties'))
    end = max(i for i, line in enumerate(lines) if line == '}')
    settings, role_lines = parse_body(lines[start + 1:end])
    settings.sort(key=lambda s: SECTION_ORDER[s['key']])
    body = []
    for section, (title, _) in enumerate(SECTIONS):
        in_section = [s for s in settings if SECTION_ORDER[s['key']][0] == section]
        if in_section:
            body += ([''] if body else []) + [HEADING.format(title)] + section_lines(in_section)
    body = [f'    {line}' if line else '' for line in body]
    if role_lines:
        body += ([''] if body else []) + [f'    {HEADING.format("Roles")}'] + role_lines
    return '\n'.join(lines[:start + 1] + body + lines[end:])


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--maps', nargs='*', help='Only these maps (names without .rom)')
    parser.add_argument('--check', action='store_true',
                        help='Only list the classes whose layout or comments are out of date, such as after a hand edit')
    args = parser.parse_args()
    outdated = []
    for path in official_map_paths():
        if args.maps and path.stem not in args.maps:
            continue
        class_path = CLASSES_DIR / f'{data_class_name(path.stem)}.uc'
        text = read_text(class_path)
        new_text = lay_out(text)
        if new_text == text:
            continue
        outdated.append(path.stem)
        if not args.check:
            write_text(class_path, new_text)
        print(f'{path.stem}: ' + ('out of date' if args.check else 'laid out'))
    sys.exit(1 if args.check and outdated else 0)


if __name__ == '__main__':
    main()
