"""Check the first eleven scheduled empty starts, including repeated best hits."""
from collections import defaultdict
import csv
from hashlib import sha256
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[1]))
from verify import read_board, validate, images, rotate


def rows(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def canonical(n,q):
    return min(tuple(sorted(t)) for t in images(n,q))


def check():
    base = {int(r['n']):r for r in rows(HERE.parent/'latest.csv')}
    trials = {int(r['n']):r for r in rows(HERE/'comparison.csv')}
    assert sorted(trials)==sorted([165,*range(164,201,4)])
    records = defaultdict(list)
    for r in rows(HERE/'hits.csv'):
        n,k = int(r['n']),int(r['k'])
        assert k == int(trials[n]['empty']) and int(trials[n]['first']) <= int(r['step']) <= 1200000
        pts = [divmod(int(i),n) for i in r['ids'].split()]
        assert len(pts)==len(set(pts))==k
        validate(n,pts,exhaustive=False)
        records[n].append(canonical(n,pts))
    changes = {}
    triples = 0
    for n,r in trials.items():
        path = HERE/f'{n}.txt'
        assert sha256(path.read_bytes()).hexdigest()==r['sha256']
        size,q = read_board(path)
        k = len(q)
        assert n==size and k==int(r['empty'])
        validate(n,q)
        triples += comb(k,3)
        turn = rotate(n,q)
        assert r['rotation']==('rot4' if q==turn else 'rot2' if q==rotate(n,turn) else 'none')
        seed = 468165 if n==165 else 470000+n
        args = r['args'].split()
        assert int(r['seed'])==seed and len(args)==15 and args[:3]==[str(n),'4',str(seed)]
        assert all(v.isdecimal() or v=='empty' for v in args)
        assert args[7:10]==['empty','1200000','0'] and 0<int(r['first'])<=1200000
        assert len(records[n])==int(r['logged']) and len(set(records[n]))==int(r['classes'])
        if records[n]:
            assert canonical(n,q) in records[n]
        prev = base[n]
        assert (r['baseline'],r['school'],r['batch46'])==(prev['baseline'],prev['school_k'],prev['k'])
        old = int(prev['k'])
        assert int(r['kept'])==max(k,old) and int(r['gain'])==max(k-old,0)
        if k>old:
            changes[n] = k
    assert (len(records[165]),len(set(records[165])))==(30,13)
    best = {n:changes.get(n,int(t['k'])) for n,t in base.items()}
    assert all(5*best[n]>9*n for n in range(81,167))
    print('11 boards,',triples,'triples, improvements',changes)
    print('Above baseline',sum(best[n]>int(t['baseline']) for n,t in base.items()))


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    check()
