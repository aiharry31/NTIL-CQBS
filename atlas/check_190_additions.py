"""Verify the December 26 additions against the earlier archive."""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from check_submissions import geometry
from atlas import read


def main():
    old = {tuple(r[-1]) for r in read.baseline(100, 190)}
    additions = list(read.additions_190())
    assert len(old) == 17029 and len(additions) == 20
    distinct = set()
    for _, _, _, _, _, _, points in additions:
        key = tuple(points)
        assert key not in old and key not in distinct
        distinct.add(key)
        geometry([divmod(p, 100) for p in points])
    assert sum(r[4] == 2 for r in additions) == 10
    assert list(read.records(100, 190))[17029:] == additions
    assert sum(1 for _ in read.merged(100, 190)) == 17049
    counts = next(r for r in read.table('counts.csv') if (r['n'], r['k']) == ('100', '190'))
    assert int(counts['classes']) == 17049
    print('20 legal new 190-point classes against the 17,029-class baseline')


if __name__ == '__main__':
    main()
