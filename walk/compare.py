"""Replay two deterministic rankings from the same distinct deletion sets."""
from collections import Counter, defaultdict
import csv
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exchanges import ROOT, build, orbits
from verify import read_board, rotate, validate


def expand(ids):
    p = {divmod(i, 50) for i in ids}
    p |= rotate(100, p)
    p |= rotate(100, rotate(100, p))
    return p


def check(tmp):
    def get(name):
        return read_board(ROOT / 'data/featured' / (name+'.txt'))[1]

    boards = {label: get(label) for label in ('S01', 'S02', 'A', 'B')}
    e = get('E')
    boards['H'] = e & rotate(100, e)
    boards['J'] = boards['H'] - expand([1524]) | expand([1530])
    with (HERE / 'refill.csv').open() as f:
        base = {(r['core'], tuple(sorted(map(int, r['removed'].split())))): int(r['total'])
                for r in csv.DictReader(f) if r['order'] == '4'}
    trials = defaultdict(list)
    margins = Counter()
    with (HERE / 'moves.csv').open() as f:
        for row in csv.DictReader(f):
            label = row['core']
            start = tuple(map(int, row['start'].split()))
            left = len(boards[label]) - 4*len(start)
            assert len(start) == int(row['d'])
            assert base.pop((label, start)) == left + 4*int(row['before'])
            trials[label].append(row)
            margins[4*(int(row['joint_max']) - int(row['count_max']))] += 1
    assert not base and margins == {0: 5, 4: 10, 8: 9, 12: 3}

    inputs, answers = [], []
    for mode, flags in [('joint', []), ('count', ['-DCOUNT_FIRST'])]:
        exe = tmp / mode
        subprocess.run([os.environ.get('CXX', 'c++'), '-std=c++20', '-O3', *flags,
                        HERE / 'moves.cpp', '-o', exe], check=True)
        for name, rows in trials.items():
            old = boards[name]
            lines = [f'100 {len(old)}'] + [f'{x} {y}' for x, y in sorted(old)]
            lines += [r['d']+' '+r['start'] for r in rows]
            output = subprocess.check_output([exe, '8'], input='\n'.join(lines)+'\n', text=True)
            paths = defaultdict(list)
            for line in output.splitlines():
                state = json.loads(line)
                paths[state['trial']].append(state)
            assert set(paths) == set(range(len(rows)))
            for i, row in enumerate(rows):
                path = paths[i]
                assert path[0]['removed'] == list(map(int, row['start'].split()))
                assert path[0]['k'] == int(row['before'])
                d = int(row['d'])
                for j, state in enumerate(path):
                    removed = state['removed']
                    assert j == state['step'] and len(set(removed)) == d
                    assert set(removed) <= set(orbits(old))
                    assert state['tested'] == d * (len(old)//4 - d)
                    if j:
                        assert len(set(removed) ^ set(path[j-1]['removed'])) == 2
                    left = old - expand(removed)
                    added = expand(state['witness'])
                    assert not (old & added) and len(added) == state['k'] * 4
                    validate(100, left | added, exhaustive=False)
                last = path[-1]
                assert last['status'] == 'peak' and last['improved'] == 0
                assert last['removed'] == list(map(int, row[mode+'_removed'].split()))
                assert last['step'] == int(row[mode+'_steps'])
                assert last['k'] == int(row[mode+'_max'])
                assert last['count'] == int(row[mode+'_candidates'])
                codes = [100*x+y for p in (old, left) for x, y in sorted(p)]
                inputs.append(' '.join(map(str, [len(old), len(left), 4, last['count'],
                                                 len(left)+4*last['k'], *codes])))
                answers.append([last['count'], 4, len(left), last['k']])
    exe = build(tmp, HERE / 'refill.cpp')
    output = subprocess.check_output([exe], input='\n'.join(inputs)+'\n', text=True)
    assert len(answers) == 54
    assert [list(map(int, line.split()))[:4] for line in output.splitlines()] == answers
    print('27 matched starts, 54 endpoints verified. Joint minus count (points):', dict(sorted(margins.items())))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    with tempfile.TemporaryDirectory() as folder:
        check(Path(folder))
