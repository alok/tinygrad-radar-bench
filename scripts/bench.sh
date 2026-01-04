#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "usage: $0 <repo> <output-jsonl>" >&2
  exit 2
fi

SUITE="${SUITE:-}"
REPO="$1"
OUT="$2"

if [ ! -d "$REPO/lean4" ]; then
  echo "expected lean4/ under repo: $REPO" >&2
  exit 1
fi

pushd "$REPO/lean4" >/dev/null
lake build tg4_leanbench

args=(--format radar --radar-out "$OUT")
if [ -n "$SUITE" ]; then
  args+=(--suite "$SUITE")
fi

lake exe tg4_leanbench -- "${args[@]}"
popd >/dev/null
