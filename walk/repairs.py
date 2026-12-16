"""Recover one-orbit unions from the core list and verify minimum point deletions."""
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import csv
import math

BASE = Path(__file__).resolve().parent


def transpose(codes):
    return tuple(sorted(50*(i%50)+i//50 for i in codes))


def unions():
    # Group 47-orbit configurations by a common 46-orbit subset.
    groups = defaultdict(list)
    for file in sorted(BASE.glob('core-*.txt')):
        for line in file.read_text().splitlines():
            source = tuple(map(int,line.split()))
            for row in (source,transpose(source)):
                assert len(row)==47 and tuple(sorted(set(row)))==row
                for i,v in enumerate(row):
                    groups[row[:i]+row[i+1:]].append(v)
    combined = {tuple(sorted(core+pair)) for core,items in groups.items()
                for pair in combinations(items,2)}
    assert len(combined)==1578
    assert all(row!=transpose(row) and transpose(row) in combined for row in combined)
    return {row for row in combined if row<transpose(row)}


def expand(codes):
    samples = {divmod(code,50) for code in codes}
    for _ in range(3):
        samples |= {(99-y,x) for x,y in samples}
    assert len(samples)==192 and all(0<=x<100 and 0<=y<100 for x,y in samples)
    return samples


def triples(points):
    # Count at the lexicographically first site, including every triple on a long line.
    sites = sorted(points)
    for i,(x,y) in enumerate(sites):
        seen = defaultdict(list)
        for a,b in sites[i+1:]:
            g=math.gcd(a-x,b-y)
            line=seen[(a-x)//g,(b-y)//g]
            for middle in line:
                yield frozenset(((x,y),middle,(a,b)))
            line.append((a,b))


def repairs(bad, removed=frozenset()):
    if not bad:
        yield removed
    elif len(removed)<4:
        for site in bad[0]:
            yield from repairs([t for t in bad if site not in t],removed|{site})


def main():
    pool=unions()
    witnesses={}
    for tag in ('E','S01','S02'):
        file=BASE.parent/'data'/'featured'/(tag+'.txt')
        witnesses[tag]={tuple(map(int,line.split())) for line in file.read_text().splitlines()[1:]}
    counts=Counter()
    with (BASE/'repair.csv').open() as f:
        for row in csv.DictReader(f):
            codes=tuple(map(int,row['canonical_orbits'].split()))
            pool.remove(codes)
            q=expand(codes)
            mirror={(y,x) for x,y in q}
            tags=[t for t,s in witnesses.items() if s<=q or s<=mirror]
            assert tags==([] if row['anchor']=='-' else [row['anchor']])
            bad=list(triples(q))
            options=set(repairs(bad))
            cost=min(map(len,options))
            optimal={s for s in options if len(s)==cost}
            observed=(len(bad),cost,192-cost,len(set().union(*bad)),len(optimal))
            assert observed==tuple(int(row[k]) for k in ('triples','minimum_deletions',
                'largest_subset','points_in_triples','optimal_repair_count'))
            if cost==2:
                assert all(len(s)==2 and {(99-x,99-y) for x,y in s}==s for s in optimal)
            if tags==['E']:
                oriented=q if witnesses['E']<=q else mirror
                assert cost==2 and not list(triples(witnesses['E']))
                assert oriented==witnesses['E'] | {(99-y,x) for x,y in witnesses['E']}
            counts[len(bad),cost]+=1
    assert not pool and counts=={(0,0):2,(4,2):6,(4,4):435,(8,4):200,(12,4):94,(16,4):52}
    print('Verified',sum(counts.values()),'unions by (triples, minimum deletions)',dict(sorted(counts.items())))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    main()
