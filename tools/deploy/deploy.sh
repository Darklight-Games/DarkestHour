#!/usr/bin/env bash
# Builds the deploy container and runs deploy.py in it. Arguments are passed on to deploy.py
# (try --help). The Steam login is kept in a named volume, so it is only entered once.

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if command -v podman &> /dev/null; then
    CONTAINER_CLI=podman
elif command -v docker &> /dev/null; then
    CONTAINER_CLI=docker
else
    echo "Error: Neither Podman nor Docker was found. Please install one of them to proceed."
    exit 1
fi

echo "Using container CLI: $CONTAINER_CLI"
IMAGE_ID=$($CONTAINER_CLI build -q .)

# Only attach a terminal when there is one, so the script also runs unattended.
TTY_ARGS=()
if [ -t 0 ]; then
    TTY_ARGS=(-it)
fi

exec "$CONTAINER_CLI" run --rm "${TTY_ARGS[@]}" \
    --env STEAM_USERNAME \
    --volume dh-deploy-steam:/root/.local/share/Steam/config \
    --volume "$(realpath ../..)":/RedOrchestra:z \
    "$IMAGE_ID" "$@"
