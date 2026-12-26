"""Verify published witnesses, classification and receipt coverage."""
from collections import Counter
import csv
from itertools import combinations, permutations
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from check_submissions import canonical, geometry


def orbit(a, b):
    return {(s*x, s*y) for x, y, _ in permutations((a, b, -a-b)) for s in (-1, 1)}


def rows(name):
    return [line.split() for line in (HERE / name).read_text().splitlines()]


def receipt(name):
    with (HERE / name).open() as f:
        return list(csv.DictReader(f))


def main():
    points = [tuple(map(int, row)) for row in rows('points.txt')]
    assert len(points) == len(set(points)) == 162
    assert all(0 <= x < 100 and 0 <= y < 100 for x, y in points)
    centered = {(x-49, y-49) for x, y in points}
    assert centered == set().union(*(orbit(x, y) for x, y in centered))
    for (x,y), (u,v), (w,z) in combinations(points, 3):
        assert (u-x)*(z-y) != (v-y)*(w-x)
    circles = ET.parse(HERE / 'witness.svg').findall('.//{http://www.w3.org/2000/svg}circle')
    assert [(int(c.attrib['cx']),int(c.attrib['cy'])) for c in circles] == points
    cores = []
    for i, row in enumerate(rows('cores.txt')):
        index, *params = map(int, row)
        assert index == i and len(params) == 26
        pairs = list(zip(params[::2], params[1::2]))
        assert all(0 < u < v and u+v <= 49 for u,v in pairs)
        core = set().union(*(orbit(u,v) for u,v in pairs))
        assert len(core) == 156
        cores.append(core)
    assert len({frozenset(c) for c in cores}) == len(cores) == 255
    fixed = set()
    normal = set()
    types = Counter()
    radii = Counter()
    for i, tag, t, radius in rows('extremizers.txt'):
        i, t, radius = map(int, (i,t,radius))
        assert tag in ('I','II')
        assert 1 <= t <= (49 if tag == 'I' else 24)
        special = orbit(0,t) if tag == 'I' else orbit(t,t)
        board = cores[i] | special
        assert len(board) == 162 and max(max(abs(x),abs(y)) for x,y in board) == radius
        geometry(board)
        normal.add(frozenset(board))
        types[tag] += 1
        radii[radius] += 1
        for orientation in (-1,1):
            for a in range(radius,100-radius):
                for b in range(radius,100-radius):
                    positioned = frozenset((a+x,b+orientation*y) for x,y in board)
                    assert positioned not in fixed
                    fixed.add(positioned)
    assert len(normal) == 53 and types == {'I':47,'II':6} and radii == {48:1,49:52}
    assert frozenset(points) in fixed and len(fixed) == 448
    assert len({canonical(100, board) for board in fixed}) == 110
    for name, goal, total, state in [('main-no14.csv',176,2365508911,'NO'),
                                     ('main-cores13.csv',22974,8144394252,'DONE')]:
        last = nodes = 0
        for r in receipt(name):
            assert int(r['first_inclusive']) == last and r['result'] == state
            last = int(r['last_exclusive'])
            nodes += int(r['nodes'])
        assert (last,nodes) == (goal,total)
    h14 = receipt('independent-no14.csv')
    assert {(r['omitted_prefix'],int(r['slot'])) for r in h14} == {
        *(('', i) for i in range(1,25)), *(('48', i) for i in range(24))}
    assert len(h14) == 48 and sum(int(r['nodes']) for r in h14) == 992199388
    h13 = receipt('independent-no168.csv')
    assert [int(r['II']) for r in h13] == list(range(1,25))
    assert all(r['result'] == 'NO' for r in h13)
    assert sum(int(r['compatible_I']) for r in h13) == 1100
    assert sum(int(r['nodes']) for r in h13) == 313595478
    print('Affine 162: valid witness and 53 / 448 / 110 classifications; receipt summaries checked')


if __name__ == '__main__':
    main()
