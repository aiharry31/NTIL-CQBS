#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
export LEAN_PATH="$out"
for name in Line PairOnce SquareStep Switch; do
    "${LEAN:-lean}" -j1 -o "$out/$name.olean" "$name.lean"
done
