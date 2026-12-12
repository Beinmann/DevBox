#!/bin/bash
# Start the devbox and run `hatch start` in it (extra args go to start.sh).
# start.sh does all the setup (container, Tailscale sidecar incl. waiting until
# the node is on the tailnet, HTTPS port restore), so this alone is enough: no
# separate ./start.sh first. Re-running it is safe (everything is idempotent;
# `hatch start` says "already running").
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

exec ./start.sh --run "hatch start" "$@"
