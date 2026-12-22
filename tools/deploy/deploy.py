"""Builds Darkest Hour and uploads it to Steam.

Runs inside the deploy container; start it with deploy.sh or deploy.bat. Steam reads the
files straight from the repository through the depot scripts in depots/, so nothing is
copied except the few files listed in RENAMED_FILES.
"""

import argparse
import os
import shutil
import subprocess
import sys
from pathlib import Path

DEPLOY_DIR = Path(__file__).resolve().parent
ROOT = DEPLOY_DIR.parents[1]
DEPOTS_DIR = DEPLOY_DIR / 'depots'
BUILD_DIR = DEPLOY_DIR / 'build'
STAGING_DIR = BUILD_DIR / 'staging'

MOD = 'DarkestHourDev'
SHIPPED_MOD = 'DarkestHour'

# Steam apps and the depots each one uploads.
APPS = {1280: [1281, 1282], 1290: [1291]}

# Files that name the mod's folder inside them, relative to the mod folder. They ship from
# STAGING_DIR with MOD replaced by SHIPPED_MOD, and the depot scripts exclude the originals.
RENAMED_FILES = ['System/Default.ini', 'System/DefUser.ini']


def fail(message: str):
    """Print an error and exit with a failure code."""
    print(f'ERROR: {message}', file=sys.stderr)
    sys.exit(1)


def run(args: list, cwd: Path = ROOT):
    """Run a command, exiting if it fails."""
    print(f'> {" ".join(str(x) for x in args)}', flush=True)
    if subprocess.run(args, cwd=cwd, check=False).returncode != 0:
        fail(f'Command failed: {args[0]}')


def git(*args: str) -> str:
    """Run a git command in the repository and return its output."""
    result = subprocess.run(['git', '-C', ROOT, *args], capture_output=True, text=True, check=False)
    if result.returncode != 0:
        fail(f'git {" ".join(args)} failed:\n{result.stderr}')
    return result.stdout.strip()


def check_clean(allow_dirty: bool):
    """Refuse to deploy uncommitted changes (unless allowed) or files with the wrong line endings."""
    status = git('status', '--porcelain')
    if status:
        print(status)
        if not allow_dirty:
            fail('The repository has uncommitted changes. Deploy cancelled.')
        print('WARNING: Deploying with uncommitted changes.')

    # Steam ships files exactly as they are on disk, and git doesn't rewrite existing files when
    # .gitattributes changes, so check that pinned line endings are really there.
    wrong = []
    for line in git('ls-files', '--eol').splitlines():
        info, _, path = line.partition('\t')
        if 'eol=crlf' in info and info.split()[1] in ('w/lf', 'w/mixed'):
            wrong.append(path)
    if wrong:
        print('\n'.join(wrong))
        fail(f'{len(wrong)} files need CRLF line endings on disk. Delete them and run: git checkout -- <files>')


def get_build_description() -> str:
    """Describe the commit being deployed, such as 'v12.1-3-g1a2b3c4 (master)'."""
    description = git('describe', '--tags', '--always', '--dirty')
    branch = git('rev-parse', '--abbrev-ref', 'HEAD')
    if branch != 'HEAD':
        description += f' ({branch})'
    return description


def steamcmd(username: str, commands: list, interactive: bool) -> bool:
    """Log in to Steam, run the steamcmd commands and return whether it succeeded.

    When not interactive, steamcmd fails instead of asking for a password, so it only
    succeeds with a login saved by an earlier interactive run.
    """
    args = ['steamcmd']
    if not interactive:
        args += ['+@NoPromptForPassword', '1']
    args += ['+login', username, *commands, '+quit']
    return subprocess.run(args, check=False).returncode == 0


def build():
    """Build the game and its localization."""
    localization = ROOT / 'tools' / 'localization' / 'localization.sh'
    run([localization, 'clean', '-y'])
    run(['usagi', 'build', '--clean'])
    run([localization, 'sync', '--pinned'])


def stage_renamed_files():
    """Write the files in RENAMED_FILES to STAGING_DIR with the mod folder renamed."""
    shutil.rmtree(STAGING_DIR, ignore_errors=True)
    for path in RENAMED_FILES:
        source = ROOT / MOD / path
        if not source.is_file():
            fail(f'Missing {source}')
        target = STAGING_DIR / SHIPPED_MOD / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(source.read_bytes().replace(MOD.encode(), SHIPPED_MOD.encode()))


def write_app_build(app_id: int, depot_ids: list, description: str, preview: bool, branch: str) -> Path:
    """Write the app build script for steamcmd and return its path.

    A non-empty branch is a beta branch that the build is set live on once it is uploaded.
    """
    depots = ''.join(f'\t\t"{depot_id}" "{DEPOTS_DIR / f"depot_build_{depot_id}.vdf"}"\n' for depot_id in depot_ids)
    description = description.replace('"', '\\"')
    path = BUILD_DIR / f'app_build_{app_id}.vdf'
    path.write_text(
        '"AppBuild"\n{\n'
        f'\t"AppID" "{app_id}"\n'
        f'\t"Desc" "{description}"\n'
        f'\t"ContentRoot" "{ROOT}"\n'
        f'\t"BuildOutput" "{BUILD_DIR / "output"}"\n'
        f'\t"Preview" "{int(preview)}"\n'
        f'\t"SetLive" "{branch}"\n'
        f'\t"Depots"\n\t{{\n{depots}\t}}\n'
        '}\n'
    )
    return path


def write_file_lists() -> list:
    """Write the files in each depot's preview manifest to a plain list and return their paths."""
    paths = []
    for depot_ids in APPS.values():
        for depot_id in depot_ids:
            manifest = BUILD_DIR / 'output' / f'{depot_id}_preview.manifest.txt'
            if not manifest.is_file():
                fail(f'Missing {manifest}')
            files = []
            for line in manifest.read_text().splitlines():
                # Lines are: size, chunks, SHA, flags (hex) and the name, which can contain spaces.
                fields = line.split(maxsplit=4)
                if len(fields) < 5 or not fields[0].isdigit():
                    continue
                if int(fields[3], 16) & 0x40:  # A folder.
                    continue
                files.append(fields[4].replace('\\', '/'))
            path = BUILD_DIR / 'output' / f'depot_{depot_id}_files.txt'
            path.write_text(''.join(f'{name}\n' for name in sorted(files)))
            paths.append(path)
    return paths


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--username', default=os.environ.get('STEAM_USERNAME'), help='Steam username (default: $STEAM_USERNAME)')
    parser.add_argument('--non-interactive', action='store_true', help='Never prompt; fail unless a Steam login is already saved')
    parser.add_argument('--preview', action='store_true', help='Write each depot\'s file list to build/output without uploading')
    parser.add_argument('--branch', default='', help='Beta branch to set the build live on (it must already exist on Steam)')
    parser.add_argument('--skip-build', action='store_true', help='Upload what is already built')
    parser.add_argument('--allow-dirty', action='store_true', help='Deploy even if the repository has uncommitted changes')
    args = parser.parse_args()

    interactive = not args.non_interactive and sys.stdin.isatty()

    # Steam refuses to set the default branch live from a build script; fail before building.
    if args.branch.lower() == 'default':
        fail('The default branch can only be set live in the Steamworks web UI.')

    check_clean(args.allow_dirty)
    description = get_build_description()
    print(f'Build description: {description}')

    # Log in before building, so a wrong password fails now rather than after the build.
    username = args.username
    if not username:
        if not interactive:
            fail('No Steam username. Pass --username or set STEAM_USERNAME.')
        username = input('Steam username: ')
    if not steamcmd(username, [], interactive):
        fail('Steam login failed.' if interactive else 'Steam login failed. Log in once interactively to save the login.')

    if not args.skip_build:
        build()

    stage_renamed_files()
    commands = []
    for app_id, depot_ids in APPS.items():
        commands += ['+run_app_build', write_app_build(app_id, depot_ids, description, args.preview, args.branch)]

    # The login is saved by now, so this never prompts.
    if not steamcmd(username, commands, interactive=False):
        fail('Upload failed.')
    if not args.preview:
        print(f'Upload complete and live on the {args.branch} branch.' if args.branch else 'Upload complete.')
        return
    print('Preview complete. Files in each depot:')
    for path in write_file_lists():
        print(f'  {path.relative_to(ROOT)} ({len(path.read_text().splitlines())} files)')


if __name__ == '__main__':
    main()
