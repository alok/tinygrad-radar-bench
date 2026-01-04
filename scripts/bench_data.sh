#!/usr/bin/env bash
set -euo pipefail

SUITE="${SUITE:-data}" exec "$(dirname "$0")/bench.sh" "$@"
