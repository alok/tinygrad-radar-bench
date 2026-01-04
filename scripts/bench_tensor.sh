#!/usr/bin/env bash
set -euo pipefail

SUITE="${SUITE:-tensor}" exec "$(dirname "$0")/bench.sh" "$@"
