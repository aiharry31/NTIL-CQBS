"""Audit direct reuse and axis-aligned crops separately from the search results."""
import argparse
from collections import Counter
from math import comb
from pathlib import Path
import os
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from gallery import stored_boards, lookup
from index import ROOT, rows, read_board, read_rle, sha, txt, board


def summaries():
    raw = lookup(HERE/'index.csv')
    rows_by_n = lookup(HERE/'transfer.csv')
    assert list(rows_by_n) == list(range(75,501))
    best, above, gains, crop = 0, 0, [], 0
    pairs = 0
    for n,r in rows_by_n.items():
        k, b, m = int(r['k']), int(r['b']), int(r['origin'])
        scored = int(raw[n]['k']) if n>=81 or n in (75,77,79) else 0
        best = max(best,scored)
        assert int(r['raw']) == scored and int(r['pad']) == best
        assert int(raw[n]['baseline']) == b and k >= max(b, best)
        assert k-b == int(r['gain']) and k-max(b,best)==int(r['better'])
        assert r['method'] == ('pad' if n>m else 'crop' if n<m else 'as_is')
        if r['base'] != 'site':
            assert int(raw[m]['k']) >= k
        assert 0 <= int(r['x']) <= max(0,m-n) and 0 <= int(r['y']) <= max(0,m-n)
        pairs += comb(k,2)
        if n>=81:
            above += k>b
            crop += k>max(b,best)
            if scored<=b<k:
                gains.append(n)
    assert gains == [153,162,175,177,183,185,237,244,497,498]
    assert (above,crop,pairs) == (340,43,62497055)
    print('426 sides, 340 above the reference in 81–500. Additional sides:', gains)
    return rows_by_n


def sources(folder):
    archive = dict(stored_boards())
    data = lookup(HERE/'index.csv')
    transformations = {'edit':lookup(HERE/'edits.csv'),'window':lookup(HERE/'windows.csv')}
    original = []
    for spec in rows(HERE/'transfer-bases.csv'):
        n = int(spec['n'])
        path = folder/f'{n}.txt'
        m,q = read_board(path) if path.exists() else read_rle(folder/f'{n}.rle')
        assert m == n and sha(txt(n,sorted(q,key=lambda p:p[::-1]))) == spec['sha256']
        original.append((n,'site',sorted(q)))
    for n in [75,77,79,*range(81,501)]:
        kind = data[n]['method']
        if kind in transformations:
            pts = board(n,kind,transformations[kind][n],folder)
        elif kind == 'band':
            pts = read_board(ROOT/f'data/band/{n}.txt')[1]
        else:
            assert kind == 'survey'
            pts = archive[n]
        assert len(pts)==int(data[n]['k'])
        original.append((n,'trial' if n<81 else 'main',sorted(pts)))
    assert len(original) == 462
    return original


def replay(folder, expected, tmp):
    inputs = sources(folder)
    text = ''.join(f'{i} '+txt(m,q) for i,(m,kind,q) in enumerate(inputs,1))
    exe = tmp/'windows'
    checker = tmp/'check'
    for path,target in [(HERE/'ladder.cpp',exe),(ROOT/'survey/exact.cpp',checker)]:
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++20','-O3',path,'-o',target],check=True)
    def verify(files):
        res = subprocess.check_output([checker,*files],text=True).splitlines()
        assert len(res)==len(files) and all(r.split('\t')[4]=='OK' for r in res)
        return sum(int(r.split('\t')[3]) for r in res)
    start = []
    for i,(m,_,pts) in enumerate(inputs):
        path = tmp/f'source{i}.txt'
        path.write_text(txt(m,pts))
        start.append(path)
    verify(start)
    output = subprocess.check_output([exe],input=text,text=True)
    rows_it = iter(output.splitlines())
    best = {}
    windows = 0
    for i,(m,kind,pts) in enumerate(inputs,1):
        for n in range(75,501):
            x=y=0
            k=len(pts)
            if n<m:
                j,t,k,x,y = map(int,next(rows_it).split())
                assert (j,t)==(i,n)
                windows += (m-n+1)**2
            key = k,m==n,kind=='site',m<n,-abs(m-n),-x,-y
            if n not in best or key>best[n][0]:
                best[n]=(key,i,x,y)
    assert not list(rows_it) and windows==2821356263
    files=[]
    for n,(key,i,x,y) in best.items():
        w=expected[n]
        m,kind,pts=inputs[i-1]
        assert (m,kind,key[0],x,y)==(int(w['origin']),w['base'],int(w['k']),int(w['x']),int(w['y']))
        p=[(a-x,b-y) for a,b in pts if x<=a<x+n and y<=b<y+n]
        assert len(p)==key[0] and sha(txt(n,p))==w['sha256']
        path=tmp/f'{n}.txt'
        path.write_text(txt(n,p))
        files.append(path)
    assert verify(files)==62497055
    local = tmp/'local'
    subprocess.run([os.environ.get('CXX','c++'),'-std=c++20','-O3','-ftrapv',
                    HERE/'recent/rearrange.cpp','-o',local],check=True)
    expected_moves = {(int(t['n']),int(t['k'])): t for t in rows(HERE/'recent/steps.csv')}
    stops = set()
    for line in subprocess.check_output([local,*files],text=True).splitlines():
        n,k,_,_,_,_,_,d,a,*xy = map(int,line.split())
        assert len(xy) == 2*(d+a) and n not in stops
        if a == 0:
            stops.add(n)
            continue
        t = expected_moves.pop((n,k+1))
        ids = [x*n+y for x,y in zip(xy[::2],xy[1::2])]
        assert sorted(ids[:d]) == sorted(map(int,t['drop'].split()))
        assert sorted(ids[d:]) == sorted(map(int,t['add'].split()))
    assert not expected_moves and stops==set(range(75,501))
    print('Reproduced all 37 local moves and 426 stopping points.')
    print('Checked 462 inputs,',windows,'windows and 62,497,055 output pairs.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bases',type=Path,help='rerun the window scan using local public boards')
    args=parser.parse_args()
    results=summaries()
    if args.bases:
        with TemporaryDirectory() as temp:
            replay(args.bases,results,Path(temp))
