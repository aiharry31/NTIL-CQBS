"""Audit the 512 and 640 paired starts. Use --replay for both C++ rankings."""
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import json
from math import comb
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(HERE), str(HERE.parent), str(ROOT)]
from corners import free, prove
from compare import expand
from verify import read_board, rotate, validate


def rows(file):
    with file.open() as f:
        return list(csv.DictReader(f))


def hosts():
    e = read_board(ROOT/'data/featured/E.txt')[1]
    h = e & rotate(100, e)
    boards = {'H': h, 'J': (h - expand([1524])) | expand([1530])}
    seen = Counter()
    for r in rows(ROOT/'sampling/hits.csv'):
        i = int(r['trial'])
        seen[i] += 1
        boards[f'trial{i:02d}_{seen[i]}'] = {divmod(int(s), 100) for s in r['points'].split()}
    for board in boards.values():
        assert board == rotate(100, board) and len(board) == 188
        validate(100, board, exhaustive=False)
    return boards


def check_choices(h):
    y = h - expand([234, 590, 805, 1091, 1691])
    y |= expand([221, 284, 1561]) | {(30,69), (69,30), (40,90), (90,59)}
    a, b, c = (9,9), (9,40), (59,9)
    assert len(y) == 184 and set(free(y)) == {a,b,c}
    assert (9,64) in y and (35,9) in y and not set(free(y | {a}))
    validate(100, y | {a})
    validate(100, y | {b,c})
    assert read_board(HERE/'choice184.txt') == (100, y)


def allowed(left, old):
    # Each of the four sites must also work together with its three rotations.
    sites = set(free(left)) - old
    for x,y in sites:
        if max(x,y) >= 50:
            continue
        i = 50*x + y
        group = expand([i])
        if group <= sites:
            try:
                validate(100, left | group, exhaustive=False)
            except ValueError:
                continue
            yield i


def check_catalogue(boards):
    shells = {r['core']:r for r in rows(HERE.parent/'shells.csv') if r['d']=='10'}
    limits = {r['host']:r for r in rows(HERE/'limits.csv')}
    best = defaultdict(dict)
    for r in rows(HERE/'tops.csv'):
        name = r['host']
        old = boards[name]
        drop, add = (tuple(map(int,r[k].split())) for k in ('removed','added'))
        assert len(set(drop)) == 10 and len(set(add)) == 9
        assert expand(drop) <= old and not expand(add) & old
        left = old - expand(drop)
        options = set(allowed(left, old))
        assert set(add) <= options
        validate(100, left | expand(add), exhaustive=False)
        assert (drop, add) not in best[name]
        best[name][drop, add] = len(options)
    for name, entries in best.items():
        s = limits[name]
        hist = {int(k):int(v) for k,v in (z.split(':') for z in shells[name]['histogram'].split())}
        assert sum(hist.values()) == comb(47,10) == int(s['all'])
        assert sum(v for f,v in hist.items() if f>=9) == int(s['individual_at_least_d_minus_one'])
        assert len({d for d,a in entries}) == int(s['masks'])
        assert len({a for d,a in entries}) == int(s['new_sets'])
        assert len(entries) == int(s['max_boards'])
        assert min(entries.values()) == int(s['minF_at_best'])
        assert max(entries.values()) == int(s['maxF_at_best']) < max(hist) == int(s['best_F'])
        print(name, len(entries), 'boards. F range', min(entries.values()), max(entries.values()))
    assert set(best) == {'H','J'}
    return best


def ranks(prefix, count, used):
    size = comb(47,10)
    i = 0
    while count:
        h = sha256((prefix+str(i)).encode()).digest()
        i += 1
        v = int.from_bytes(h[:8], 'big')
        if v >= (2**64//size)*size or v % size in used:
            continue
        used.add(v % size)
        count -= 1
        yield v % size


def unrank(rank, board):
    ids = sorted(50*x+y for x,y in board if max(x,y) < 50)
    result = []
    assert len(ids) == 47
    for t in range(10,0,-1):
        p = 46
        while comb(p,t) > rank:
            p -= 1
        result.append(ids[p])
        rank -= comb(p,t)
    assert rank == 0 and len(set(result)) == 10
    return result[::-1]


def check_pairs(boards):
    trials = defaultdict(list)
    for row in rows(HERE/'pairs.csv'):
        name = row['host']
        assert int(row['index']) == len(trials[name])
        trials[name].append(row)
    assert set(boards) == set(trials)
    used = set()
    shared = list(ranks('E-47-10-paired-starts/trial/', 256, used))
    for name in boards:
        expected = shared if name in ('H','J') else list(ranks('paired-fresh-47-v1/'+name+'/',128,used))
        assert [int(t['rank']) for t in trials[name]] == expected, name
    for primary in (True, False):
        sample = [t for name in boards if (name in ('H','J')) == primary for t in trials[name]]
        for t in sample:
            assert int(t['joint'])-int(t['single']) == int(t['difference'])
            for key in ('joint','single','initial'):
                assert int(t[key]) in range(148,185,4)
        vals = [int(t['difference']) for t in sample]
        stats = (sum(v>0 for v in vals), vals.count(0), sum(v<0 for v in vals), sum(vals))
        assert stats == ((368,123,21,2140) if primary else (470,148,22,2756))
        assert [sum(t[a]=='184' for t in sample) for a in ('joint','single')] == ([8,0] if primary else [4,2])
        print(len(vals), 'win, tie, loss and total point difference', stats)
    return trials


def replay(boards, trials, best):
    hits = set()
    with TemporaryDirectory() as d:
        for arm, flags in [('joint',[]), ('single',['-DCOUNT_FIRST'])]:
            exe = Path(d)/arm
            subprocess.run([os.environ.get('CXX','c++'), '-std=c++20', '-O3', *flags,
                            HERE.parent/'moves.cpp', '-o', exe], check=True)
            for name, cases in trials.items():
                old = boards[name]
                for start in range(0, len(cases), 32):
                    group = cases[start:start+32]
                    data = ['100 188'] + [f'{x} {y}' for x,y in sorted(old)]
                    for row in group:
                        drop = unrank(int(row['rank']), old)
                        data.append('10 '+' '.join(map(str,drop)))
                    paths = defaultdict(list)
                    result = subprocess.check_output([exe,'8'],input='\n'.join(data)+'\n',text=True)
                    for line in result.splitlines():
                        state = json.loads(line)
                        paths[state['trial']].append(state)
                    assert len(paths) == len(group)
                    for i,row in enumerate(group):
                        path = paths[i]
                        first,last = path[0],path[-1]
                        assert 148+4*first['k'] == int(row['initial'])
                        assert 148+4*last['k'] == int(row[arm]), (name, arm, row)
                        assert last['step'] == int(row[arm+'_moves']) and last['status'] == row[arm+'_stop']
                        drop,add = tuple(last['removed']),tuple(sorted(last['witness']))
                        assert not old & expand(add)
                        validate(100, (old-expand(drop)) | expand(add), exhaustive=False)
                        if name in best and last['k'] == 9:
                            assert (drop,add) in best[name]
                            hits.add((name,drop,add))
                print('PASS', arm, name, len(cases), flush=True)
    assert len(hits) == 6


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    data = hosts()
    check_choices(data['H'])
    prove(ROOT/'data/featured/E.txt')
    inventory = check_catalogue(data)
    samples = check_pairs(data)
    if '--replay' in sys.argv:
        replay(data, samples, inventory)
