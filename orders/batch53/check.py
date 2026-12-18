"""Validate the 282 final point sets, ten edit paths and the transition from 46C + span."""
from pathlib import Path
from collections import Counter
from math import comb
from hashlib import sha256
import csv
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'range201'))
from check import check_points


def rows(name):
    with (HERE/name).open(encoding='utf8') as f:
        return list(csv.DictReader(f))


def digest(n, points):
    body = f'{n} {len(points)}\n' + ''.join(f'{x} {y}\n' for x,y in points)
    return sha256(body.encode()).hexdigest()


def board(file, expected):
    raw = (HERE/file).read_bytes()
    assert sha256(raw).hexdigest() == expected
    head, *body = raw.decode('ascii').splitlines()
    n, k = map(int, head.split())
    pts = [tuple(map(int, row.split())) for row in body]
    check_points(n,k,pts)
    return n, set(pts)


def runs():
    data = rows('runs.csv')
    lines = [line for i in range(2) for line in (HERE/f'outputs-{i}.txt').read_text().splitlines()]
    assert len(data) == len(lines) == 282
    results = {}
    pairs = {}
    totals = steps = 0
    for i,(row,line) in enumerate(zip(data,lines),1):
        n,k = int(row['n']), int(row['k'])
        ident,*ids = map(int,line.split())
        assert ident == i == int(row['id'])
        args = row['args'].split()
        assert (args[0],args[2],args[7],args[8]) == (row['n'],row['seed'],'empty',row['steps'])
        assert 0 <= int(row['first']) <= int(row['steps'])
        pts = [divmod(t,n) for t in ids]
        assert digest(n,pts) == row['sha256'] and comb(k,3) == int(row['triples'])
        check_points(n,k,pts)
        results[row['id']] = n,set(pts)
        totals += comb(k,3)
        steps += int(row['steps'])
        if row['batch']=='Paired49':
            pairs[n,row['seed'],row['engine']] = (row['k'],row['sha256'])
    assert {n for n,_ in results.values()} == set(range(121,201))
    assert (totals,steps,len(pairs)) == (1594414456,315600000,144)
    wins = Counter()
    for p in rows('paired.csv'):
        for key in ('span','ray'):
            assert pairs.pop((int(p['n']),p['seed'],key.title()+'200')) == (p[key],p[key+'_sha256'])
        diff = int(p['ray']) - int(p['span'])
        wins[(diff>0)-(diff<0)] += 1
    assert not pairs and wins == {-1:28,0:30,1:14}
    stats = rows('classes.csv')
    for key,expected in [('logged',18044),('distinct_with_finals',13328)]:
        assert sum(int(row[key]) for row in stats) == expected
    print('282 final boards verified. Paired runs: Span 28, equal 30, Ray 14.')
    return results


def edits():
    out = {}
    for record in json.loads((HERE/'edit/changes.json').read_text()):
        n, pts = board('edit/'+record['input'],record['sha0'])
        for step in record['steps']:
            assert (n,len(pts)) == (step['old_n'],step['start'])
            n = step['n']
            if step['type'] == 'shift':
                dx,dy = step['offset']
                pts = {(x+dx,y+dy) for x,y in pts}
            else:
                drop = set(map(tuple,step['deleted']))
                add = set(map(tuple,step['added']))
                assert step['type']=='edit' and drop <= pts and not add & pts
                pts = (pts-drop) | add
            assert digest(n, sorted(pts)) == step['sha']
            check_points(n,step['end'],sorted(pts))
        file = record['output']
        assert (n,pts) == board('edit/'+file,record['sha'])
        out[file] = n,pts
    assert len(out) == 10
    return out


def check():
    if not __debug__:
        raise RuntimeError('Run without -O')
    outputs, paths = runs(), edits()
    prior = {int(r['n']):r for r in rows('../latest.csv')}
    span = {int(r['n']):r for r in rows('../span/comparison.csv') if int(r['gain'])>0}
    changes = {int(r['n']):r for r in rows('changes.csv')}
    current = rows('current.csv')
    assert [int(r['n']) for r in current] == sorted(prior) and len(current) == 1067
    assert set(changes)==set(range(161,207))-{163,164,165,166,188,192}
    direct = []
    high = 0
    totals = Counter()
    for row in current:
        n,k,base,old = (int(row[key]) for key in ('n','k','baseline','previous'))
        r = prior[n]
        assert all(r[key]==row[key] for key in ('school_k','baseline','stored_k'))
        assert old == int(span[n]['kept'] if n in span else r['k'])
        assert k-old == int(row['gain']) >= 0 and k-base == int(row['delta'])
        if n in changes:
            z = changes[n]
            assert all(row[key]==v for key,v in z.items() if key!='sha256')
            assert row['file']==f'boards/{n}.txt'
            m,q = outputs[row['run']] if row['method']=='search' else paths[row['edit']]
            assert m==int(row['origin'])
            sz,pts = board(row['file'],z['sha256'])
            assert sz==n and len(pts)==k and pts=={(x,y) for x,y in q if x<n and y<n}
        else:
            assert k==old and row['method']==('span' if n in span else '46C')
            assert row['credit']==('教师与AI追加空盘搜索' if n in span else r['credit'])
        if n!=100 and row['stored_k'] and k>base:
            direct.append(row)
        if k>=high:
            high,origin = k,n
        assert int(row['padded'])==high and int(row['padded_from'])==origin
        if 121<=n<=200:
            assert k>base
        totals.update(gain=int(k>old),above=int(k>base),carry=int(high>base),
                      band=int(n<=500 and k>base),school=int(int(row['school_k'] or 0)==k>base))
    assert totals == dict(gain=38,above=1045,carry=1048,band=404,school=151)
    assert direct == rows('direct.csv') and len(direct)==40
    assert (HERE/'boards/200.txt').read_bytes()==(HERE/'../range201/points/200_362.txt').read_bytes()
    print('PASS 1067 sizes, 38 gains, 1045 above the archived baseline, 40 direct excluding n=100')


if __name__=='__main__':
    check()
