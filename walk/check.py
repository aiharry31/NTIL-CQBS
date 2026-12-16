"""Audit the supplied quarter-turn cores, their extensions and the induced exchange graph."""
from pathlib import Path
import csv
import math
import os
import subprocess
import tempfile
from collections import Counter, deque
from itertools import combinations

BASE = Path(__file__).resolve().parent


def expand(row):
    reps = [divmod(k,50) for k in row]
    assert all(0 <= i < 50 and 0 <= j < 50 for i,j in reps)
    points = set(reps)
    for _ in range(3):
        points |= {(99-y,x) for x,y in points}
    assert len(points) == 4*len(row)
    return points


def canonical(s):
    choices=[]
    for t in (s, {(y,x) for x,y in s}):
        for _ in range(4):
            choices.append(tuple(sorted(t)))
            t = {(99-y,x) for x,y in t}
    return min(choices)


def can_add(points, extra):
    for x,y in extra:
        rays = set()
        for i,j in points:
            u,v = x-i,y-j
            g = math.gcd(u,v)
            if not g:
                return False
            if u<0 or (u==0 and v<0):
                g = -g
            rays.add((u//g,v//g))
        if len(rays) < len(points):
            return False
        points = points | {(x,y)}
    return True


def check_geometry(rows, folder):
    boards = [expand(row) for row in rows]
    pool = folder/'boards.txt'
    with pool.open('w') as f:
        for i,board in enumerate(boards,1):
            print(i,0,0,188,*sorted(100*x+y for x,y in board),file=f)
    exe = folder/'check'
    subprocess.run([os.environ.get('CXX','c++'),'-O3','-std=c++20',
                    BASE.parent/'family/listcheck.cpp','-o',exe],check=True)
    out = subprocess.check_output([exe,'100',pool,'1'],text=True)
    counts = {int(x['id']):int(x['zero_sites']) for x in csv.DictReader(out.splitlines(),delimiter='\t')}
    free = {}
    for line in (BASE/'free.txt').read_text().splitlines():
        i,code = map(int,line.split())
        assert i not in free
        free[i] = expand([code])
    assert len(free)==102 and counts=={i:len(free.get(i,())) for i in range(1,len(rows)+1)}
    classes = set()
    for i,q in free.items():
        board = boards[i-1]
        assert all(can_add(board,[v]) for v in q)
        for k in (2,3,4):
            for extra in combinations(q,k):
                if can_add(board,extra):
                    classes.add(canonical(board|set(extra)))
    sizes = Counter(map(len,classes))
    assert sizes == {190:198,191:96,192:2}
    print('Directly extendible cores:',len(free),'extension classes:',dict(sizes))
    return set(free)


def audit_graph(rows, free):
    # Mirror images are identified, so take the smaller distance to either orientation.
    codes = [(sum(1<<a for a in r),sum(1<<((a%50)*50+a//50) for a in r)) for r in rows]
    graph = [[] for _ in rows]
    for i,(a,_) in enumerate(codes):
        for j in range(i):
            b,c = codes[j]
            d = 47-max((a&b).bit_count(),(a&c).bit_count())
            assert d>0
            if d<=6:
                graph[i].append((j,d))
                graph[j].append((i,d))
    with (BASE/'reach.csv').open() as f:
        expected = list(csv.DictReader(f))
    assert len(expected)==6
    for cap,row in enumerate(expected,1):
        dist = dict.fromkeys(range(3174),0)
        todo = deque(dist)
        while todo:
            i = todo.popleft()
            for j,d in graph[i]:
                if d<=cap and j not in dist:
                    dist[j] = dist[i]+1
                    todo.append(j)
        pending = set(dist)
        sizes = []
        while pending:
            todo = deque([pending.pop()])
            size = 0
            while todo:
                size += 1
                for j,d in graph[todo.popleft()]:
                    if d<=cap and j in pending:
                        todo.append(j)
                        pending.remove(j)
            sizes.append(size)
        edges = sum(d<=cap for i in dist for _,d in graph[i])//2
        actual = (cap,len(dist),max(dist.values()),len(sizes),sizes.count(1),max(sizes),edges)
        assert actual == tuple(map(int,row.values())),actual
        print('Radius',cap,'reachable',len(dist),'extendible',len({i+1 for i in dist}&free))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    rows = [list(map(int,l.split())) for f in sorted(BASE.glob('core-*.txt')) for l in f.read_text().splitlines()]
    assert len(rows)==3237 and all(len(r)==47 for r in rows)
    with tempfile.TemporaryDirectory() as tmp:
        audit_graph(rows,check_geometry(rows,Path(tmp)))
