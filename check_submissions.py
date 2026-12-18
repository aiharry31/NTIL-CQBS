"""Check published contributions with Python 3.10+. Read proposed files as data only."""
import argparse
from collections import defaultdict
from hashlib import sha256
import json
from math import gcd
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from atlas import read as atlas
from verify import images, require

FIELDS = {'idea', 'implementation', 'execution', 'ai', 'review', 'source', 'method'}
PAIR = re.compile(rb'[0-9]{1,9}[ \t]+[0-9]{1,9}')


def parse(data):
    rows = data.splitlines()
    require(rows and all(PAIR.fullmatch(row) for row in rows), 'expected two integers per line')
    (n,k), *points = [tuple(map(int, row.split())) for row in rows]
    require(n >= 1 and 1 <= k <= 2*n and k == len(points), 'check n and point count')
    require(len(set(points)) == k, 'duplicate point')
    require(all(0 <= x < n and 0 <= y < n for x,y in points), 'coordinate out of bounds')
    return n, points


def geometry(points):
    # At the first point of a forbidden triple the two later directions coincide.
    ordered = sorted(points)
    for i,(x,y) in enumerate(ordered):
        seen = {}
        for u,v in ordered[i+1:]:
            a,b = u-x,v-y
            g = gcd(a,b)
            key = a//g,b//g
            if key in seen:
                raise ValueError(f'collinear: {(x,y)}, {seen[key]}, {(u,v)}')
            seen[key] = (u,v)


def canonical(n, points):
    return min(tuple(sorted(x*n+y for x,y in image)) for image in images(n, set(points)))


def credit(data):
    def unique(pairs):
        require(len(dict(pairs)) == len(pairs), 'duplicate role')
        return dict(pairs)
    row = json.loads(data.decode('utf-8'), object_pairs_hook=unique)
    require(isinstance(row, dict) and set(row) == FIELDS, 'missing or extra credit fields')
    for key,value in row.items():
        require(isinstance(value,str) and value.strip(), f'missing {key}')
        require(not re.search(r'[\w.+-]+@[\w.-]+\.\w+|/(?:Users|home|root|private)/|[A-Za-z]:\\', value),
                f'remove email or local path from {key}')


def archive_check(groups):
    recipes = {(int(row['n']),int(row['k'])) for row in atlas.table('selected.csv')
               if row['mode'] == 'recipe'}
    for (n,k),keys in groups.items():
        for i,record in enumerate(atlas.records(n,k), 1):
            match = keys.get(tuple(record[-1]))
            require(not match, f'{match} duplicates atlas {n} {k} index {i}')
        if (n,k) in recipes:
            size,points = parse(next(atlas.selected(n)))
            match = keys.get(canonical(size,points))
            require(not match, f'{match} duplicates selected board {n}')


def check(folder, compare=archive_check):
    require(not folder.is_symlink() and folder.is_dir(), 'missing submissions directory')
    names = set()
    for p in folder.iterdir():
        require(not p.is_symlink() and p.is_file() and p.stat().st_size < 550000,
                'only regular files below 550000 bytes are supported')
        if p.name == 'README.md':
            continue
        require(re.fullmatch(r'[a-z0-9][a-z0-9_-]{0,79}\.(txt|json)',p.name),
                'use a lowercase submission id with .txt and .json files')
        names.add(p.stem)
    groups = defaultdict(dict)
    for name in sorted(names):
        try:
            credit((folder / (name+'.json')).read_bytes())
            n,points = parse((folder / (name+'.txt')).read_bytes())
            key = canonical(n,points)
            group = groups[n,len(points)]
            require(key not in group, f'D4 duplicate of {group.get(key)}')
            group[key] = name
            geometry(points)
        except (ValueError,OSError) as exc:
            raise ValueError(f'{name}: {exc}') from exc
    compare(groups)
    print(f'Checked {len(names)} submission pairs')


def manifest(root, update):
    files = subprocess.check_output(['git','ls-files','-z'],cwd=root).decode().split('\0')
    rows = []
    for name in sorted(set(files) - {'','SHA256SUMS'}):
        p = root / name
        require(re.fullmatch(r'[.a-zA-Z0-9_/-]+',name) and p.is_file()
                and not p.is_symlink() and p.resolve().is_relative_to(root), 'invalid tracked file')
        rows.append(f'{sha256(p.read_bytes()).hexdigest()}  {name}\n')
    path = root / 'SHA256SUMS'
    require(not path.is_symlink(), 'invalid manifest')
    data = ''.join(rows).encode()
    if update:
        path.write_bytes(data)
    else:
        require(path.read_bytes() == data, 'SHA256SUMS differs. See CONTRIBUTING.md')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('proposal', type=Path, nargs='?', default=ROOT)
    parser.add_argument('--update-manifest',action='store_true')
    args = parser.parse_args()
    root = args.proposal.resolve()
    try:
        check(root / 'submissions')
        require(not args.update_manifest or root == ROOT, 'only update the local checkout')
        manifest(root, args.update_manifest)
    except (ValueError,OSError) as e:
        sys.exit(f'Check failed: {e}')
