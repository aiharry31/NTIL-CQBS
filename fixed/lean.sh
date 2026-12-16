#!/bin/sh
set -eu
cd "$(dirname "$0")"
lean=${LEAN:-lean}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for base in E T02; do
    export LEAN_PATH="$tmp/$base"
    mkdir "$LEAN_PATH"
    if [ "$base" = E ]; then
        set -- Core188 LinkE Blockage Upper Bound Triangles Full195 Extrema Transfer
    else
        set -- Basis VCore UCore VLabels ULabels VRows URows UBound VBound UAchieve VAchieve Conclusion
    fi
    for name in "$@"; do
        echo "$base / $name"
        "$lean" -j1 -o "$LEAN_PATH/$name.olean" "$base/lean/$name.lean"
    done
done
