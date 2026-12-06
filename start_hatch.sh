#!/bin/bash
# Start the devbox and run `hatch start` in it (extra args go to start.sh).
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

exec ./start.sh --run "hatch start" "$@"
