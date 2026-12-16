#!/bin/sh
# Compile and write search traces in an isolated temporary directory.
set -eu
base=$(cd "$(dirname "$0")/.." && pwd)
tag=${1:-N112}
case "$tag" in
  S01) engine=sweep2; set -- 100 4 1790002 192 188 4 5 empty 43417435 0 3 2 0 ;;
  S02) engine=rescue2; set -- 100 4 2042003 192 188 4 5 empty 25017744 0 3 2 1 188 4 ;;
  N112) engine=axle; set -- 112 4 3120505 210 204 4 10 empty 614692 0 3 2 0 204 4 ;;
  T01) engine=split; set -- 100 4 1893051 194 192 1 15 empty 7662413 0 5 2 0 2 ;;
  T02) engine=rescue2; set -- 100 4 1880009 192 188 2 50 empty 53919063 0 3 2 0 188 3 ;;
  T03) engine=rescue2; set -- 100 4 1960017 192 188 4 2 empty 41462200 0 3 2 0 188 3 ;;
  T04) engine=rescue2; set -- 100 4 2191023 196 188 4 10 empty 48153866 0 3 2 0 188 4 ;;
  T05) engine=axle; set -- 100 4 3162020 194 188 4 5 empty 4500000 0 3 2 0 188 4 ;;
  *) echo "Use S01, S02, N112 or T01 through T05" >&2; exit 2 ;;
esac
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
cd "$out"
"${CXX:-clang++}" -O3 -std=c++20 "$base/search/$engine.cpp" -o search
./search "$@" >trace
python3 -I -B - "$base/data/featured/$tag.txt" <<'PY'
from pathlib import Path
import sys,csv
def points(file):
    header,*rows=Path(file).read_text().splitlines()
    n,k=map(int,header.split())
    vals={n*int(x)+int(y) for x,y in (s.split() for s in rows)}
    if len(rows)!=k or len(vals)!=k:raise ValueError('invalid output')
    return vals
target=points(sys.argv[1])
if points('out.txt')!=target:
    with open('augment.tsv') as f:
        if not any(set(map(int,r['all_sites'].split()))==target for r in csv.DictReader(f,delimiter='\t')):
            raise ValueError('replay did not produce this witness')
print('Reproduced',Path(sys.argv[1]).stem,len(target))
PY
