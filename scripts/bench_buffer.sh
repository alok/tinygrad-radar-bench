#!/usr/bin/env bash
set -euo pipefail

SUITE="${SUITE:-buffer}" exec "$(dirname "$0")/bench.sh" "$@"
