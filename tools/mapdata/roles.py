"""Role entries for DH_MapData classes: the role settings, weapon slots and given items that a map's
placed role actors change from their role class's defaults.

Used by generate.py and verify.py. Role actors are found by class, so every DHRoleInfo subclass in the
repository counts. A role class placed more than once gets an Instance per actor: 0 for the one with
the lowest number in its name, as DHRoleInfo.GetInstanceIndex counts at runtime.

A weapon slot's Amount is not generated, because the game doesn't read it yet (see the proposal's
"Settings that do nothing today"). Slots are compared by item and attachment only.

Each role's entries are written together under a comment naming the role, numbered in steps of
BLOCK_SIZE so that an entry can be added to a role without renumbering. Unused indices are empty
entries with no role, which match nothing.
"""
import json
import re
import subprocess
from functools import cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SYSTEM_DIR = ROOT / 'DarkestHourDev' / 'System'

HAND_TYPES = ['HAND_Automatic', 'HAND_Bare', 'HAND_Gloved', 'HAND_Custom']
WEAPON_TYPES = ['WT_Rifle', 'WT_SMG', 'WT_LMG', 'WT_Sniper', 'WT_SemiAuto', 'WT_Assault', 'WT_PTRD']

# The role settings DHMapData.ERoleSetting covers: (setting, role property, kind).
ROLE_SETTINGS = [
    ('ROLE_Limit', 'Limit', 'int'),
    ('ROLE_Limit33to44', 'Limit33to44', 'int'),
    ('ROLE_LimitOver44', 'LimitOver44', 'int'),
    ('ROLE_HandType', 'HandType', 'hand'),
    ('ROLE_CustomHandTexture', 'CustomHandTexture', 'object'),
    ('ROLE_PrimaryWeaponType', 'PrimaryWeaponType', 'weapon'),
    ('ROLE_StartsLocked', 'bStartsLocked', 'bool'),
]

# The weapon slot arrays DHMapData.ERoleItemSlot covers.
ROLE_SLOTS = [('SLOT_Primary', 'PrimaryWeapons'), ('SLOT_Secondary', 'SecondaryWeapons'), ('SLOT_Grenade', 'Grenades')]
SLOT_COUNT = 3

# The index step between roles' entries.
BLOCK_SIZE = 10

# A role limit that means no limit.
UNLIMITED = 255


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


def parse_struct(text: str) -> dict[str, str]:
    """Parses (A=1,B=2) into a dictionary with lowercase keys."""
    fields = {}
    for part in split_top_level(text[1:-1]):
        key, _, value = part.partition('=')
        fields[key.lower()] = value
    return fields


def class_name(text: str | None) -> str | None:
    """Class'DH_Weapons.DH_M1CarbineWeapon' -> DH_M1CarbineWeapon."""
    if text in (None, 'None', ''):
        return None
    match = re.fullmatch(r"Class'(?:[\w-]+\.)?(\w+)'", text)
    if not match:
        raise ValueError(f'Expected a class: {text}')
    return match.group(1)


@cache
def role_classes() -> dict[str, tuple[str, str]]:
    """Returns every DHRoleInfo subclass in the repository, by lowercase name, as (name, package)."""
    parents, names = {}, {}
    for path in ROOT.glob('DH_*/Classes/*.uc'):
        match = re.search(r'^class\s+(\w+)\s+extends\s+(\w+)', path.read_text(encoding='cp1252', errors='replace'),
                          re.MULTILINE | re.IGNORECASE)
        if match:
            parents[match.group(1).lower()] = match.group(2).lower()
            names[match.group(1).lower()] = (match.group(1), path.parent.parent.name)
    result = {}
    for name in names:
        ancestor = name
        while ancestor in parents and ancestor != 'dhroleinfo':
            ancestor = parents[ancestor]
        if ancestor == 'dhroleinfo' and name != 'dhroleinfo':
            result[name] = names[name]
    return result


def empty_values() -> dict:
    """Returns role values that are all zero, as a class's defaults are where usagi leaves a value out."""
    return {
        'Limit': 0,
        'Limit33to44': 0,
        'LimitOver44': 0,
        'HandType': HAND_TYPES[0],
        'CustomHandTexture': None,
        'PrimaryWeaponType': WEAPON_TYPES[0],
        'bStartsLocked': False,
        'PrimaryWeapons': [[None, 0, None] for _ in range(SLOT_COUNT)],
        'SecondaryWeapons': [[None, 0, None] for _ in range(SLOT_COUNT)],
        'Grenades': [[None, 0, None] for _ in range(SLOT_COUNT)],
        'GivenItems': [],
        'RolePawns': [],
    }


def parse_item(text: str, known_class) -> list:
    """Parses an ItemData struct into [item class, amount, attachment class]."""
    fields = parse_struct(text)
    return [known_class(fields.get('item')), int(fields.get('amount', 0)), known_class(fields.get('associatedattachment'))]


def parse_pawn(text: str, known_class) -> list:
    """Parses a RolePawn struct into [pawn class, weight]."""
    fields = parse_struct(text)
    return [known_class(fields.get('pawnclass')), round(float(fields.get('weight', 0)), 6)]


def apply_properties(values: dict, props: dict[str, str], known_class, enums_as_numbers: bool):
    """Overlays role properties, keyed by lowercase name with any (index) suffix, onto values.
    Map exports write enums as numbers; class defaults write them as names."""
    def enum_value(text, names):
        return names[int(text)] if enums_as_numbers else text

    for name, kind in (('Limit', 'int'), ('Limit33to44', 'int'), ('LimitOver44', 'int')):
        if props.get(name.lower()) is not None:
            values[name] = int(props[name.lower()])
    if props.get('handtype') is not None:
        values['HandType'] = enum_value(props['handtype'], HAND_TYPES)
    if props.get('primaryweapontype') is not None:
        values['PrimaryWeaponType'] = enum_value(props['primaryweapontype'], WEAPON_TYPES)
    if props.get('customhandtexture') is not None:
        values['CustomHandTexture'] = None if props['customhandtexture'] == 'None' else props['customhandtexture']
    if props.get('bstartslocked') is not None:
        values['bStartsLocked'] = props['bstartslocked'] == 'True'
    for _, array in ROLE_SLOTS:
        for index in range(SLOT_COUNT):
            key = array.lower() if index == 0 and array.lower() in props else f'{array.lower()}({index})'
            if props.get(key) is not None:
                values[array][index] = parse_item(props[key], known_class)
    if props.get('rolepawns') is not None:
        values['RolePawns'] = [parse_pawn(p, known_class) for p in split_top_level(props['rolepawns'][1:-1])]
    elif any(key.startswith('rolepawns(') for key in props):
        pawns = sorted((int(key[10:-1]), value) for key, value in props.items() if key.startswith('rolepawns('))
        values['RolePawns'] = [parse_pawn(value, known_class) for _, value in pawns]
    if props.get('givenitems') is not None:
        values['GivenItems'] = [item.strip('"') for item in split_top_level(props['givenitems'][1:-1])]
    elif any(key.startswith('givenitems(') for key in props):
        items = sorted((int(key[11:-1]), value.strip('"')) for key, value in props.items()
                       if key.startswith('givenitems('))
        values['GivenItems'] = [value for _, value in items]


@cache
def compiled_role_classes() -> dict[str, dict[str, str]]:
    """Returns each role class's compiled default properties, by lowercase class name."""
    packages = sorted({package for _, package in role_classes().values()})
    classes = {}
    for package in packages:
        result = subprocess.run(['usagi', 'pkg', 'defaults', str(SYSTEM_DIR / f'{package}.u'), '--all', '--format',
                                 'json'], capture_output=True, check=True)
        for entry in json.loads(result.stdout.decode('utf-8')):
            name = re.fullmatch(r"Class'[\w-]+\.(\w+)'", entry['class']).group(1)
            if name.lower() in role_classes():
                classes[name.lower()] = {p['name'].lower(): p['value'] for p in entry['properties']}
    return classes


@cache
def class_defaults() -> dict[str, dict]:
    """Returns each role class's compiled defaults, by lowercase class name."""
    defaults = {}
    for name, props in compiled_role_classes().items():
        values = empty_values()
        apply_properties(values, props, class_name, enums_as_numbers=False)
        defaults[name] = values
    return defaults


def display_name(role: str) -> str:
    """Returns a role class's in-game name, such as Machine-Gunner."""
    return compiled_role_classes().get(role.lower(), {}).get('myname', '""').strip('"')


def slot_key(item: list) -> list:
    """Returns the parts of a weapon slot the game reads: the item and its attachment."""
    return [item[0], item[2]]


def name_number(object_name: str) -> int:
    match = re.search(r'(\d+)$', object_name)
    return int(match.group(1)) if match else 0


def export_roles(map_path: Path) -> list[tuple[str, str, dict[str, str]]]:
    """Returns the map's role actors as (class name, object name, properties)."""
    result = subprocess.run(['usagi', 'pkg', 'obj', str(map_path), '--format', 'concise'], capture_output=True,
                            check=True)
    actors: dict[tuple[str, str], dict[str, str]] = {}
    for line in result.stdout.decode('utf-8', errors='replace').splitlines():
        match = re.match(r"^(\w+)'[^']*\.(\w+)' (\w+(?:\(\d+\))?)=(.*)$", line)
        if match and match.group(1).lower() in role_classes():
            actors.setdefault((match.group(1), match.group(2)), {})[match.group(3).lower()] = match.group(4)
    return [(cls, obj, props) for (cls, obj), props in actors.items()]


def role_entries(map_name: str, roles: list, known_class, warn) -> tuple[list, list, list, list]:
    """Returns the RoleSettings, RoleItems, RoleGivenItems and RolePawns entries for a map's role actors: what each
    actor changes from its class's defaults. known_class maps a class reference to its name, or None if
    the class is gone; warn records a message for the map."""
    settings, items, given_items, pawns = [], [], [], []
    by_class: dict[str, list] = {}
    for cls, obj, props in roles:
        by_class.setdefault(cls, []).append((obj, props))
    for cls in sorted(by_class, key=str.lower):
        defaults = class_defaults().get(cls.lower())
        if defaults is None:
            warn(f'role class {cls} has no compiled defaults; its actors were left out')
            continue
        actors = sorted(by_class[cls], key=lambda actor: name_number(actor[0]))
        for instance, (obj, props) in enumerate(actors):
            values = json.loads(json.dumps(defaults))
            apply_properties(values, props, known_class, enums_as_numbers=True)
            role = {'Role': role_classes()[cls.lower()][0], 'Instance': instance}
            for setting, prop, kind in ROLE_SETTINGS:
                if values[prop] != defaults[prop]:
                    settings.append({**role, 'Setting': setting, 'Value': values[prop]})
            for slot, array in ROLE_SLOTS:
                for index in range(SLOT_COUNT):
                    if slot_key(values[array][index]) != slot_key(defaults[array][index]):
                        item, _, attachment = values[array][index]
                        items.append({**role, 'Slot': slot, 'Index': index, 'Item': item, 'Attachment': attachment})
            if values['GivenItems'] != defaults['GivenItems']:
                for item in values['GivenItems'] or ['']:
                    given_items.append({**role, 'Item': item})
            if None in (pawn for pawn, _ in values['RolePawns']):
                warn(f'{cls} {obj}: a RolePawns entry has no pawn class and was left out')
            if pawn_choices(values['RolePawns']) != pawn_choices(defaults['RolePawns']):
                for pawn_class, weight in pawn_choices(values['RolePawns']):
                    pawns.append({**role, 'PawnClass': pawn_class, 'Weight': weight})
    return settings, items, given_items, pawns


def pawn_choices(pawns: list) -> list:
    """Returns the pawns that DHRoleInfo.GetRolePawnClass can pick, each class once with its weights added up.
    A pawn with no weight is never picked while another has some."""
    weights: dict[str, float] = {}
    for pawn_class, weight in pawns:
        if pawn_class is not None:
            weights[pawn_class] = round(weights.get(pawn_class, 0) + max(0.0, weight), 6)
    if any(weights.values()):
        weights = {pawn_class: weight for pawn_class, weight in weights.items() if weight > 0}
    return [[pawn_class, weight] for pawn_class, weight in weights.items()]


def setting_kind(setting: str) -> str:
    return next(kind for name, _, kind in ROLE_SETTINGS if name == setting)


def format_role(entry: dict) -> str:
    text = f"Role=Class'{entry['Role']}'"
    return text + (f",Instance={entry['Instance']}" if entry['Instance'] else '')


def format_setting(entry: dict) -> str:
    kind = setting_kind(entry['Setting'])
    value = entry['Value']
    if kind == 'hand':
        field = f'HandType={value}'
    elif kind == 'weapon':
        field = f'WeaponType={value}'
    elif kind == 'object':
        field = f'Texture={value or "None"}'
    elif kind == 'bool':
        field = f'Value={int(value)}'
    else:
        field = f'Value={value}'
    return f"({format_role(entry)},Setting={entry['Setting']},{field})"


def format_item(entry: dict) -> str:
    text = f"({format_role(entry)},Slot={entry['Slot']},Index={entry['Index']},"
    text += f"Item=Class'{entry['Item']}'" if entry['Item'] else 'Item=None'
    if entry['Attachment']:
        text += f",Attachment=Class'{entry['Attachment']}'"
    return text + ')'


def format_given_item(entry: dict) -> str:
    return f'({format_role(entry)},Item="{entry["Item"]}")'


def format_pawn(entry: dict) -> str:
    weight = f"{entry['Weight']:.6f}".rstrip('0')
    return f"({format_role(entry)},PawnClass=Class'{entry['PawnClass']}',Weight={weight}{'0' if weight.endswith('.') else ''})"


def role_block_lines(settings: list, items: list, given_items: list, pawns: list) -> list[str]:
    """Returns the default property lines for all role entries, each role's together under a comment."""
    formats = {'RoleSettings': format_setting, 'RoleItems': format_item, 'RoleGivenItems': format_given_item,
               'RolePawns': format_pawn}
    blocks: dict[tuple, dict[str, list]] = {}
    for name, entries in zip(formats, (settings, items, given_items, pawns)):
        for entry in entries:
            key = (entry['Role'], entry['Instance'])
            blocks.setdefault(key, {name: [] for name in formats})[name].append(entry)
    lines = []
    # Roles are in alphabetical order, then by instance.
    ordered = sorted(blocks.items(), key=lambda item: (item[0][0].lower(), item[0][1]))
    for number, ((role, instance), block) in enumerate(ordered):
        if lines:
            lines.append('')
        title = f'{role} (instance {instance})' if instance else role
        lines.append(f'// {title}: {display_name(role)}' if display_name(role) else f'// {title}')
        for name, entries in block.items():
            if len(entries) > BLOCK_SIZE:
                raise ValueError(f'{role} has more than {BLOCK_SIZE} {name} entries')
            for offset, entry in enumerate(entries):
                line = f'{name}({number * BLOCK_SIZE + offset})={formats[name](entry)}'
                if name == 'RoleSettings' and entry['Value'] == UNLIMITED and setting_kind(entry['Setting']) == 'int':
                    line += ' // Unlimited.'
                lines.append(line)
    return lines
