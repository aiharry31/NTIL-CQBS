"""Offline NTIL witness checks, using only the Python standard library."""
import csv
import hashlib
import json
import math
import re
from fractions import Fraction
from itertools import combinations
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DATA = ROOT / 'data'


def require(condition, label):
    if not condition:
        raise ValueError(label)


def read_board(path):
    n, k, *pairs = map(int, path.read_text().split())
    require(len(pairs) == 2*k, path)
    pts = set(zip(pairs[::2], pairs[1::2]))
    require(len(pts) == k, path)
    return n, pts


def rotate(n, points):
    return {(n-1-y, x) for x,y in points}


def images(n, points):
    for q in [points, {(y,x) for x,y in points}]:
        for _ in range(4):
            yield q
            q = rotate(n, q)


def validate(n, points, exhaustive=True):
    k = len(points)
    require(1 <= k <= 2*n and len(set(points)) == k, 'invalid cardinality')
    require(all(0 <= x < n and 0 <= y < n for x,y in points), 'range')
    lines = set()
    for (a,b),(x,y) in combinations(sorted(points),2):
        u,v = y-b, a-x
        g = math.gcd(u,v)
        u,v = u//g, v//g
        line = u, v, u*a+v*b
        require(line not in lines, ('repeated line', line))
        lines.add(line)
    require(len(lines) == math.comb(k,2), 'line count')
    if exhaustive:
        for (a,b),(x,y),(u,v) in combinations(points,3):
            if (x-a)*(v-b) == (y-b)*(u-a):
                raise ValueError(('collinear', (a,b), (x,y), (u,v)))
    return len(lines)


def read_rle(path):
    header,*body = path.read_text().splitlines()
    w,h = map(int,re.fullmatch(r'x = (\d+), y = (\d+)',header).groups())
    body = ''.join(body)
    require(w == h and re.fullmatch(r'(?:[1-9]?\d*[bo$])+!',body), path)
    x = y = 0
    points = set()
    for count,op in re.findall(r'(\d*)([bo$])',body):
        count = int(count or '1')
        require(0 < count <= w, path)
        if op == '$':
            x,y = 0,y+count
        else:
            if op == 'o':
                points.update((x+i,y) for i in range(count))
            x += count
        require(x <= w and y < h, path)
    return w, points


def featured():
    boards = {}
    expected = {'P':184,'C':186,'A':188,'B':188,'E':190,
                'S01':192,'S02':192,'N112':210, **{f'T0{j}':190 for j in range(1,6)}}
    for label,k in expected.items():
        file = DATA / 'featured' / (label+'.txt')
        n, q = read_board(file)
        require(n == (112 if label == 'N112' else 100) and len(q)==k, file)
        pairs = validate(n,q)
        if label not in ('P','C','A','B'):
            with file.with_suffix('.csv').open() as f:
                cells = [(int(r['x']),int(r['y'])) for r in csv.DictReader(f)]
            require(sorted(cells)==sorted(q),label)
            require(read_rle(file.with_suffix('.rle')) == (n,q),label)
        boards[label] = q
        print(label,n,k,'triples',math.comb(k,3),'lines',pairs)
    for label in ['S01','S02']:
        q = boards[label]
        require(rotate(100,q)==q,label)
    require(not boards['S01'] & boards['S02'], 'overlap')
    require(len(boards['P'] & boards['C'])==46,'initial overlap')
    require(max(len(boards['C'] & t) for t in images(100,boards['A'])) == 6, 'C/A overlap')
    for label in ('C', 'A', 'B'):
        require(max(len(boards['E'] & t) for t in images(100,boards[label])) == 4, 'E/' + label + ' overlap')
    classes = {min(tuple(sorted(x)) for x in images(100,q)) for q in boards.values() if len(q)==190}
    require(len(classes)==6,'190-point duplicates')
    return boards


def insert(points, q):
    require(q not in points, 'repeated insertion')
    seen = set()
    for x,y in points:
        a,b = x-q[0],y-q[1]
        g = math.gcd(a,b)
        if a<0 or (a==0 and b<0):
            g = -g
        ray = a//g,b//g
        require(ray not in seen, 'triple during insertion')
        seen.add(ray)
    points.add(q)


def paths(boards):
    tests = {'PC':(665,168),'PC-high':(1145,170),'CA':(1873,166),'CA-high':(3285,170),
             'CB':(2007,166),'CB-high':(2603,170),'PA-high':(971,168),
             'A-out':(905,176),'B-out':(516,172)}
    for label, (count,minimum) in tests.items():
        initial = boards[label[0]]
        points = initial.copy()
        low = len(points)
        moves = (DATA / 'paths' / (label+'.txt')).read_text().split()
        for token in moves:
            p = int(token[1:])
            require(0<=p<5000 and token[0] in '+-', token)
            group = {divmod(p,100),divmod(9999-p,100)}
            if label.startswith('PA') or label.endswith('out'):
                group |= rotate(100,group)
            for q in group:
                if token[0] == '-':
                    points.remove(q)
                else:
                    insert(points,q)
            low = min(low,len(points))
        require((len(moves),low)==(count,minimum),label)
        if label.endswith('out'):
            require(not points & initial and len(points)==low,label)
        else:
            require(points==boards[label[1]],label)
        print(label, 'steps',count, 'floor',low, 'end',len(points))


def band():
    d = DATA / 'band'
    with (d/'index.csv').open() as f:
        entries = list(csv.DictReader(f))
    require([int(r['n']) for r in entries] == list(range(81,121)), 'coverage')
    lookup = json.loads((d/'catalogue.json').read_text())['lookup']
    ratios = []
    triples = improved = 0
    for row in entries:
        n,k = int(row['n']),int(row['k'])
        file = d/f'{n}.txt'
        size,points = read_board(file)
        require(hashlib.sha256(file.read_bytes()).hexdigest()==row['sha'],file)
        require((size,len(points)) == (n,k),file)
        validate(n,points)
        q = rotate(n,points)
        sym = 'rot4' if q==points else 'rot2' if rotate(n,q)==points else 'none'
        require(sym == row['rotation'],file)
        old = max(z[1] for z in lookup if z[0]<=n)
        for p in range(3,n//2+1,2):
            if all(p%i for i in range(2,math.isqrt(p)+1)):
                old = max(old,3*(p-1))
        require(old == int(row['catalogue']) and k-old == int(row['change']) >= 0,file)
        improved += k>old
        triples += math.comb(k,3)
        ratios.append(Fraction(k,n))
    require(min(ratios)==Fraction(54,29) and improved==36,'interval')
    require([n for n,r in enumerate(ratios,81) if r==min(ratios)] == [116], 'minimum')
    require([int(entries[n-81]['k']) for n in (103,105,107,115,117)] == [196,200,202,216,220], 'new witnesses')
    print('Band:', len(entries),'boards,',triples,'triples, min k/n',min(ratios),'above snapshot',improved)


def extras():
    d = DATA / 'other'
    for p in d.glob('*-*.txt'):
        n,q = read_board(p)
        require(p.stem == f'{n}-{len(q)}',p)
        validate(n,q,False)
    rows = (d/'experiments.txt').read_text().splitlines()
    for line in rows:
        label,*fields = line.split()
        n,k,*v = map(int,fields)
        require(len(v)==2*k,label)
        validate(n,list(zip(v[::2],v[1::2])),False)
    print('Also checked the pair-lines of',len(rows),'experiment outputs and four earlier witnesses.')


if __name__ == '__main__':
    paths(featured())
    band()
    extras()
    print('PASS')
