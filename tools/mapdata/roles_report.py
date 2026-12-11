"""Prints the roles of official maps as the game sets them up: each placed role's limits and loadout,
with the map's data class applied to the role class's defaults.

    python tools/mapdata/roles_report.py <map name> [<map name> ...]

Build first with `usagi build`, because this reads the compiled DH_MapData package. Map names are
given without .rom, such as DH-Carentan_Push.
"""
import argparse
import json
import sys

import roles
from generate import MOD_DIR, data_class_name
from verify import compiled_defaults, compiled_settings


def effective_roles(map_name: str, classes: dict) -> list[tuple[str, int, dict]]:
    """Returns each placed role as (class, instance, values), as DHRoleInfo.ApplyMapData sets it up."""
    entries = compiled_settings(classes, data_class_name(map_name))
    placed: dict[str, list[str]] = {}
    for cls, obj, _ in roles.export_roles(MOD_DIR / 'Maps' / f'{map_name}.rom'):
        placed.setdefault(roles.role_classes()[cls.lower()][0], []).append(obj)
    result = []
    for cls in sorted(placed, key=str.lower):
        for instance, _ in enumerate(sorted(placed[cls], key=roles.name_number)):
            values = json.loads(json.dumps(roles.class_defaults()[cls.lower()]))
            given_items = None
            pawns = None
            for entry in entries['RoleSettings']:
                if (entry['Role'], entry['Instance']) == (cls, instance):
                    prop = next(p for s, p, _ in roles.ROLE_SETTINGS if s == entry['Setting'])
                    values[prop] = entry['Value']
            for entry in entries['RoleItems']:
                if (entry['Role'], entry['Instance']) == (cls, instance):
                    array = dict(roles.ROLE_SLOTS)[entry['Slot']]
                    values[array][entry['Index']] = [entry['Item'], 0, entry['Attachment']]
            for entry in entries['RoleGivenItems']:
                if (entry['Role'], entry['Instance']) == (cls, instance):
                    given_items = (given_items or []) + ([entry['Item']] if entry['Item'] else [])
            for entry in entries['RolePawns']:
                if (entry['Role'], entry['Instance']) == (cls, instance):
                    pawns = (pawns or []) + [[entry['PawnClass'], entry['Weight']]]
            if given_items is not None:
                values['GivenItems'] = given_items
            if pawns is not None:
                values['RolePawns'] = pawns
            result.append((cls, instance, values))
    return result


def short(name: str | None) -> str:
    """DH_Weapons.DH_Kar98Weapon -> Kar98."""
    if not name:
        return '-'
    name = name.split('.')[-1]
    for prefix in ('DH_', 'DH'):
        if name.startswith(prefix):
            name = name[len(prefix):]
            break
    for suffix in ('Weapon', 'Item'):
        if name.endswith(suffix) and len(name) > len(suffix):
            name = name[:-len(suffix)]
    return name


def slots(items: list) -> str:
    names = [short(item[0]) for item in items]
    while len(names) > 1 and names[-1] == '-':
        names.pop()
    return ', '.join(names)


def pawn_chances(pawns: list) -> str:
    """Returns each pawn class with its chance of being picked, as DHRoleInfo.GetRolePawnClass picks it."""
    if not pawns:
        return '-'
    weights = [max(0.0, weight) for _, weight in pawns]
    total = sum(weights)
    # With no weight at all, the random pick always falls through to the last pawn.
    chances = [w / total for w in weights] if total else [0.0] * (len(pawns) - 1) + [1.0]
    return ', '.join(f'{short(pawn)} {chance:.0%}' for (pawn, _), chance in zip(pawns, chances))


def limit(value: int) -> str:
    return 'unlimited' if value == roles.UNLIMITED else str(value)


def report(map_name: str, classes: dict):
    print(f'{map_name}')
    for cls, instance, values in effective_roles(map_name, classes):
        title = f'{cls} ({instance})' if instance else cls
        limits = limit(values['Limit'])
        if values['Limit33to44'] or values['LimitOver44']:
            limits += f" / {limit(values['Limit33to44'])} at 33-44 / {limit(values['LimitOver44'])} over 44"
        print(f"  {title}: {roles.display_name(cls)}")
        print(f"    Limit {limits} | Hands {values['HandType'][5:]} | Type {values['PrimaryWeaponType'][3:]}"
              + (' | Starts locked' if values['bStartsLocked'] else ''))
        print(f"    Primary: {slots(values['PrimaryWeapons'])} | Secondary: {slots(values['SecondaryWeapons'])}"
              f" | Grenades: {slots(values['Grenades'])}")
        if values['GivenItems']:
            print(f"    Given: {', '.join(short(item) for item in values['GivenItems'])}")
        print(f"    Pawns: {pawn_chances(values['RolePawns'])}")
    print()


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('maps', nargs='+', help='Map names without .rom')
    args = parser.parse_args()
    classes = compiled_defaults()
    for map_name in args.maps:
        if not (MOD_DIR / 'Maps' / f'{map_name}.rom').exists():
            sys.exit(f'No map file for {map_name}')
        report(map_name, classes)


if __name__ == '__main__':
    main()
