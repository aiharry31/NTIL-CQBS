"""Replay legal C4 exchanges. All output goes into a temporary directory."""
import argparse
import csv
import hashlib
import math
import os
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
from verify import images, read_board, rotate, validate


def table(path):
    with path.open() as stream:
        return list(csv.DictReader(stream, delimiter='\t'))


def build(tmp, src):
    exe = tmp / src.stem
    subprocess.run([os.environ.get('CXX', 'c++'), '-O3', '-std=c++20', src, '-o', exe], check=True)
    return exe


def orbits(points):
    assert points == rotate(100, points)
    return sorted(50*x+y for x, y in points if x < 50 and y < 50)


def compare_pair(tmp, cores, depth):
    def get(label):
        n, points = read_board(ROOT / 'data/featured' / (label + '.txt'))
        assert n == 100
        return points

    e = get('E')
    h = e & rotate(100, e)
    corners = {(x, y) for x in (30, 69) for y in (30, 69)}
    assert e - h == {(30, 30), (69, 69)} and e | rotate(100, e) == h | corners
    j = (h - {(30, 24), (75, 30), (69, 75), (24, 69)}) | corners
    for points, index in [(h, 2715), (j, 2716)]:
        validate(100, points)
        assert len(points) == 188 and min(map(orbits, images(100, points))) == cores[index-1]

    with (HERE / 'shells.csv').open() as stream:
        rows = list(csv.DictReader(stream))
    assert len(rows) == 20
    exe = build(tmp, ROOT / 'search/shell.cpp')
    for name, start, end, expected in [('H', h, j, rows[:10]), ('J', j, h, rows[10:])]:
        work = tmp / name
        work.mkdir()
        with (work / 'core.txt').open('w') as output:
            print(100, 188, file=output)
            for point in sorted(start):
                print(*point, file=output)
        subprocess.run([exe, '100', 'core.txt', '1', str(depth), '0', '0'], cwd=work, check=True)
        actual = table(work / 'shell.tsv')
        assert len(actual) == depth
        assert sum(int(r['subsets']) for r in expected) == 6930532110
        for d, row in enumerate(expected, 1):
            assert row['core'] == name and int(row['d']) == d
            hist = dict(tuple(map(int, pair.split(':'))) for pair in row['histogram'].split())
            assert sum(hist.values()) == math.comb(47, d) == int(row['subsets'])
            assert sum(k*v for k, v in hist.items()) == int(row['offers'])
            assert sum(v for k, v in hist.items() if k >= d) == int(row['eligible'])
            assert int(row['solutions']) == int(d == 1)
            if d <= depth:
                a = actual[d-1]
                assert int(a['d']) == int(a['need']) == d
                assert a['counted'] == a['all'] == row['subsets']
                assert a['offers'] == row['offers'] and a['useful'] == row['eligible']
                assert a['fullsets'] == row['solutions'] and a['hist'].strip() == row['histogram']
        win, = table(work / 'wins.tsv')
        assert int(win['d']) == 1 and sorted(map(int, win['selected_orbits'].split())) == orbits(end)
    boards = {label: get(label) for label in ('S01', 'S02', 'A', 'B')}
    check_refills(tmp, dict(boards, H=h, J=j))
    print('H and J: 20 rows checked, both directions replayed through', depth)


def check_refills(tmp, boards):
    with (HERE / 'refill.csv').open() as stream:
        records = list(csv.DictReader(stream))
    assert len(records) == 72
    inputs, expected, groups = [], [], {}
    for row in records:
        name, d, kind = row['core'], int(row['d']), row['objective']
        old = boards[name]
        removed = set(map(int, row['removed'].split()))
        assert len(removed) == d and removed <= set(orbits(old))
        left = {divmod(a, 50) for a in set(orbits(old)) - removed}
        left |= rotate(100, left)
        left |= rotate(100, rotate(100, left))
        assert len(left) == len(old) - 4*d and left <= old
        order, nodes, total = (int(row[k]) for k in ('order', 'candidates', 'total'))
        added = {divmod(int(c), 100) for c in row['added'].split()}
        assert not old & added and len(left | added) == total
        assert order in (2, 4) and len(added) % order == 0
        turned = rotate(100, added)
        assert added == (turned if order == 4 else rotate(100, turned))
        validate(100, left | added, exhaustive=False)
        key = (name, d, kind, tuple(sorted(removed)))
        trial = groups.setdefault(key, {})
        assert order not in trial
        trial[order] = total
        points = [100*x+y for p in (old, left) for x, y in sorted(p)]
        inputs.append(' '.join(map(str, [len(old), len(left), order, nodes, total, *points])))
        expected.append([nodes, order, len(left), len(added)//order])
    assert len(groups) == 36 and all(set(g) == {2, 4} for g in groups.values())
    assert Counter(g[2]-g[4] for g in groups.values()) == {0: 25, 2: 10, 4: 1}
    unique = {}
    for (name, d, kind, removed), result in groups.items():
        assert kind in ('square', 'pairs') and d in (6, 10, 13)
        assert unique.setdefault((name, removed), result) == result
    assert len(unique) == 27
    assert Counter(g[2]-g[4] for g in unique.values()) == {0: 17, 2: 9, 4: 1}
    assert unique['B', (97, 188, 862, 1035, 1064, 1357, 1506, 1725, 1837, 2216)] == {4: 168, 2: 172}
    exe = build(tmp, HERE / 'refill.cpp')
    out = subprocess.check_output([exe], input='\n'.join(inputs)+'\n', text=True)
    assert [list(map(int, line.split()))[:4] for line in out.splitlines()] == expected
    print('36 trials, 27 distinct deletions. Gains of 0, 2, 4 in 17, 9, 1 cases.')


def numbers(file):
    return [tuple(map(int, t.split())) for t in file.read_text().splitlines()[1:]]


def digest(rows):
    data = ''.join(' '.join(map(str, row)) + '\n' for row in sorted(rows))
    return hashlib.sha256(data.encode()).hexdigest()


def neighbourhood(tmp, cores, deep):
    with (tmp / 'vertices.tsv').open('w') as output:
        print('id first depth orbits', file=output)
        for i, row in enumerate(cores, 1):
            print(i, 0, 0, *row, file=output)
    exe = build(tmp, HERE / 'orbitdrop.cpp')
    lo, hi = (1, len(cores)) if deep else (2715, 2716)
    subprocess.run([exe, '100', '47', '6', 'vertices.tsv', str(lo), str(hi)], cwd=tmp, check=True)
    assert not numbers(tmp / 'outside.tsv')
    counts = table(tmp / 'counts.tsv')
    assert [(int(r['id']), int(r['d']), int(r['all_masks'])) for r in counts] == [
        (i, d, math.comb(47, d)) for i in range(lo, hi+1) for d in range(7)]
    edges = numbers(tmp / 'edges.tsv')
    higher = numbers(tmp / 'higher.tsv')
    if not deep:
        assert sorted(edges) == [(2715, 2716, 1, 0), (2716, 2715, 1, 0)] and not higher
        return
    assert sum(int(r['all_masks']) for r in counts) == 40356394377
    assert len(edges) == len(set(edges)) == 15116
    assert digest(edges) == 'f7a28f6c86f56dc2a732ae167cce8c4b56106471d41436c70152919706a1cf8a'
    assert digest(higher) == '7d25e6b4bdc7ba9f49a6a57c21aa4f1ae6d1571f985a553ef4daf2b3766da84a'
    assert Counter(row[1] for row in higher) == {0: 96, 1: 21, 2: 8}
    known = set()
    for name in ('S01', 'S02'):
        _, points = read_board(ROOT / 'data/featured' / (name + '.txt'))
        known.add(tuple(min(map(orbits, images(100, points)))))
    lifted = set()
    for _, _, *row in higher:
        mirror = sorted(50*(p % 50)+p//50 for p in row)
        lifted.add(tuple(min(row, mirror)))
    assert lifted == known
    print('All 3237 cores checked. No missing neighbours. The 125 extensions give S01 and S02.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--deep', action='store_true', help='enumerate all radius-six neighbourhoods')
    parser.add_argument('--depth', type=int, default=6, choices=range(1, 11), help='replay H and J only to this depth')
    args = parser.parse_args()
    cores = [list(map(int, line.split())) for file in sorted(HERE.glob('core-*.txt'))
             for line in file.read_text().splitlines()]
    assert len(cores) == 3237 and all(len(row) == 47 for row in cores)
    with tempfile.TemporaryDirectory() as folder:
        compare_pair(Path(folder), cores, args.depth)
        neighbourhood(Path(folder), cores, args.deep)
