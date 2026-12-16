"""Attribute archived scores by complete program ancestry, including tied runs."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import io
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
ORIGINAL = 'student-cpp'
DERIVATIVE = 'school-cpp-expanded'
FOLLOWUP = {'orbit1', 'focus1', 'multi1', 'exchange1', 'bridge2', 'walk1', 'bridges.py'}


def rows(path):
    with path.open(encoding='utf-8') as stream:
        return list(csv.DictReader(stream))


def route(t, trials):
    """A final executable alone cannot identify who reached a score."""
    seen, programs = set(), set()
    while True:
        assert t['trial'] not in seen
        seen.add(t['trial'])
        programs.add(t['program'])
        if not t['start'].startswith('trial-'):
            break
        parent = trials[t['start'][6:]]
        assert parent['n'] == t['n']
        t = parent
    assert programs <= FOLLOWUP | {ORIGINAL, DERIVATIVE}
    if t['start'] == 'derived':
        assert t['n'] == '512' and t['program'] == DERIVATIVE
    else:
        assert t['start'] in ('empty', 'catalogue')
    if DERIVATIVE in programs:
        return 'expanded'
    if programs == {ORIGINAL}:
        return 'school'
    return 'relay' if ORIGINAL in programs else 'followup'


def check_512(trials):
    # The same-size trial links stop at "derived". Rebuild this cross-size input.
    src = (HERE/'boards/500.txt').read_bytes()
    assert sha256(src).hexdigest() == trials['244']['sha256']
    assert route(trials['244'], trials) == 'school'
    points = {tuple(map(int, line.split())) for line in src.splitlines()[1:]}
    seed = {(x, y+11) for x, y in points} | {(355, 4), (503, 0), (504, 409), (506, 368)}
    assert len(seed) == 876 and all(0 <= x < 512 and 0 <= y < 512 for x, y in seed)
    text = '512 876\n' + ''.join(f'{x} {y}\n' for x, y in sorted(seed))
    assert sha256(text.encode()).hexdigest() == 'b05d80e32709ce9c923fbf539245c44cce8a326f373d88b7a1e643c1cb6816b8'
    t = trials['1303']
    assert t['start'] == 'derived' and route(t, trials) == 'expanded'
    assert sha256((HERE/'boards/512.txt').read_bytes()).hexdigest() == t['sha256']


def classify(winners):
    if 'school' in winners:
        return '双方分别达到' if 'followup' in winners else '仅校内原版'
    if 'followup' in winners:
        return '教师与AI后续计算'
    if winners == {'relay'}:
        return '原版与后续程序接力'
    if winners == {'expanded'}:
        return '校内程序扩容版接力'
    assert winners in ({'edit'}, {'window'}), winners
    return '公开图增删' if 'edit' in winners else '公开图裁窗'


def build():
    trials = {r['trial']: r for r in rows(ROOT/'survey/trials.csv')}
    assert len(trials) == 2024
    check_512(trials)
    school = {int(r['n']): r for r in rows(HERE/'school.csv')}
    by_size = defaultdict(list)
    for trial, t in trials.items():
        by_size[int(t['n'])].append((route(t, trials), int(t['k']), trial))
    for key, path in [('followup', ROOT/'data/band/index.csv'),
                      ('edit', HERE/'edits.csv'), ('window', HERE/'windows.csv')]:
        for r in rows(path):
            by_size[int(r['n'])].append((key, int(r['k']), 'band' if key == 'followup' else key))

    result = []
    for row in rows(HERE/'improved.csv'):
        n, k, baseline = (int(row[key]) for key in ('n', 'k', 'baseline'))
        items = by_size[n]
        assert max(v for _, v, _ in items) == k > baseline
        top = {kind for kind, v, _ in items if v == k}
        matches = [ref for _, v, ref in items if v == k]
        selected = row['trial'] or row['method']
        assert selected in matches

        def best(*kinds):
            # Prefer a direct run to a continuation when both have this score.
            choices = [(v, ref) for key, v, ref in items if key in kinds]
            def rank(pair):
                score, ref = pair
                direct = ref not in trials or not trials[ref]['start'].startswith('trial-')
                return score, direct
            return max(choices, key=rank, default=(None, ''))

        original, school_trial = best('school')
        followup, followup_ref = best('followup', 'edit', 'window')
        if n in school:
            assert int(school[n]['school_only']) == original
            assert int(school[n]['baseline']) == baseline
        else:
            assert original is None
        result.append(dict(n=n, k=k, baseline=baseline, delta=k-baseline,
                           credit=classify(top), school_k=original,
                           followup_k=followup, relay_k=best('relay')[0],
                           expanded_k=best('expanded')[0], representative=selected,
                           school_trial=school_trial, followup_ref=followup_ref,
                           matches=' '.join(matches)))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--print-csv', action='store_true', help='write the rebuilt CSV to stdout')
    args = parser.parse_args()
    data = build()
    by_n = {r['n']: r for r in data}
    assert len(by_n) == len(data) == 971 and by_n[100]['credit'] == '教师与AI后续计算'
    counts = Counter(r['credit'] for r in data if r['n'] != 100)
    assert counts == {'仅校内原版': 194, '双方分别达到': 68, '原版与后续程序接力': 2,
                      '校内程序扩容版接力': 4, '教师与AI后续计算': 141,
                      '公开图增删': 154, '公开图裁窗': 407}
    above = [r for r in data if (r['school_k'] or 0) > r['baseline']]
    assert len(above) == 302 and sum(r['school_k'] == r['k'] for r in above) == 262
    empty = {int(r['n']): int(r['school_empty']) for r in rows(HERE/'school.csv')}
    assert sum(empty[r['n']] == r['k'] for r in above) == 257
    assert [r['n'] for r in data if r['credit'] == '原版与后续程序接力'] == [256, 353]
    assert [r['n'] for r in data if r['credit'] == '校内程序扩容版接力'] == [512, 755, 844, 1000]
    assert by_n[404]['school_k'] == 696 and by_n[404]['followup_k'] == 700
    out = io.StringIO()
    writer = csv.DictWriter(out, fieldnames=list(data[0]), lineterminator='\n')
    writer.writeheader()
    writer.writerows(data)
    if args.print_csv:
        print(out.getvalue(), end='')
    else:
        assert out.getvalue().encode() == (HERE/'credits.csv').read_bytes()
        print('971 improvements verified. Excluding n = 100:', dict(counts))


if __name__ == '__main__':
    main()
