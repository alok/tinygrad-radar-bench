#!/usr/bin/env bash
set -euo pipefail

SUITE="${SUITE:-gpu}" exec "$(dirname "$0")/bench.sh" "$@"
