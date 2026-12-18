"""Offline certificate for D(n) > 9n/5 for every integer n from 2 to 201."""
from pathlib import Path
from math import gcd, comb
from hashlib import sha256
import csv

ROOT = Path(__file__).resolve().parent


def require(ok, what):
    if not ok:
        raise ValueError(what)


def check_points(n, k, points):
    require(0 < k <= 2*n and len(points) == len(set(points)) == k, 'count or duplicate')
    require(all(0 <= x < n and 0 <= y < n for x,y in points), 'outside grid')
    # Any collinear triple has a first point. At this point two later
    # directions agree up to sign, after dividing by the gcd.
    for i, (x, y) in enumerate(points):
        seen = set()
        for a, b in points[i+1:]:
            dx, dy = a-x, b-y
            g = gcd(dx, dy)
            if dx < 0 or (dx == 0 and dy < 0):
                g = -g
            direction = dx//g, dy//g
            require(direction not in seen, f'collinear through {(x,y)}')
            seen.add(direction)


def verify():
    start = 2
    count = public = triples = 0
    with (ROOT/'cover.csv').open(encoding='utf8') as stream:
        for row in csv.DictReader(stream):
            a, b, m, k, margin = (int(row[s]) for s in ('first','last','order','size','margin'))
            require(start == a and m <= a <= b <= 201, 'gap, overlap or grid size')
            require(5*k - 9*b == margin > 0, 'strict bound or margin')
            require(row['board'] == f'points/{m}_{k}.txt' and row['credit'], 'file or credit')
            raw = (ROOT/row['board']).read_bytes()
            require(sha256(raw).hexdigest() == row['sha256'], 'digest')
            header, *lines = raw.decode('ascii').splitlines()
            require(header == f'{m} {k}', 'header')
            check_points(m, k, [tuple(map(int, line.split())) for line in lines])
            triples += comb(k, 3)
            start = b + 1
            count += 1
            public += bool(row['ref'])
    require((start,count,public,triples) == (202,71,27,205825024), 'coverage totals')
    require((m,k,margin) == (200,362,1), 'endpoint witness')
    print('PASS 2..201: 71 boards (27 catalogue + 44 project), 205825024 triples covered')
    print('200 x 200: 362 points. At n = 201, 5*362 - 9*201 = 1.')


if __name__ == '__main__':
    verify()
