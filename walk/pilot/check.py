"""A finite pilot, a rejected 200-site state and two types of 188-point core."""
from pathlib import Path
from itertools import combinations
from functools import lru_cache
from hashlib import sha256
import csv
import sys
from math import gcd

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT))
from verify import images, rotate, read_board, validate, insert


def free_sites(q):
    free = set(range(10000)) - {100*x+y for x,y in q}
    for (x,y),(a,b) in combinations(q,2):
        g = gcd(x-a,y-b)
        dx,dy = (x-a)//g,(y-b)//g
        for s in (-1,1):
            u,v=x+s*dx,y+s*dy
            while 0<=u<100 and 0<=v<100:
                free.discard(100*u+v)
                u+=s*dx
                v+=s*dy
    return {divmod(i,100) for i in free}


def completions():
    # All 96 deletions from the two 192-point configurations.
    cases=0
    for key in ('S01','S02','E','T01','T02','T03','T04','T05'):
        n,q=read_board(ROOT/f'data/featured/{key}.txt')
        assert n==100
        validate(n,q,False)
        if len(q)==192:
            for x,y in q:
                if x<50 and y<50:
                    block={(x,y),(99-y,x),(99-x,99-y),(y,99-x)}
                    assert block<=q and free_sites(q-block)==block
                    cases+=1
        else:
            core=q & rotate(n,q)
            options=free_sites(core)
            assert len(core)==188 and len(options)==4
            valid=[]
            for a,b in combinations(options,2):
                try:
                    insert(core | {a},b)
                except ValueError:
                    continue
                valid.append({a,b})
            assert len(valid)==2 and q-core in valid and not set.intersection(*valid)
    assert cases==96
    print('96 uniquely restored blocks. Six other cores have only two admissible pairs each.')


def rejected():
    step,groups,w,o,*reps=map(int,(HERE/'rejected.txt').read_text().split())
    assert (step,groups,w,o)==(1816616,50,1,3)
    q={divmod(x,50) for x in reps}
    for _ in range(3):
        q |= rotate(100,q)
    assert len(q)==200
    bad=[{(x,y),(u,v),(a,b)} for (x,y),(u,v),(a,b) in combinations(sorted(q),3)
         if (u-x)*(b-y)==(a-x)*(v-y)]
    assert len(bad)==24
    cover={p:sum(1<<i for i,t in enumerate(bad) if p in t) for p in q}

    @lru_cache(None)
    def cost(mask):
        if not mask:
            return 0
        i=(mask & -mask).bit_length()-1
        return 1+min(cost(mask & ~cover[p]) for p in bad[i])

    assert cost((1<<len(bad))-1)==12
    print('Rejected R03: 24 collinear triples, minimum deletions 12. No 200-point witness.')


def pilot():
    with (HERE/'runs.csv').open() as f:
        runs={r['run']:r for r in csv.DictReader(f)}
    assert len(runs)==37 and sum(int(r['steps']) for r in runs.values())==433000000
    with (HERE/'hits.csv').open() as f:
        hits=list(csv.DictReader(f))
    unique=set()
    for row,hit in zip((HERE/'pool.txt').read_text().splitlines(),hits,strict=True):
        key,k,*ids=map(int,row.split())
        assert key==int(hit['id']) and len(ids)==k==188 and int(hit['step'])<=int(runs[hit['run']]['steps'])
        q={divmod(i,100) for i in ids}
        assert len(q)==188 and rotate(100,q)==q
        validate(100,q,False)
        data='100 188\n'+''.join(f'{x} {y}\n' for x,y in sorted(q))
        assert sha256(data.encode()).hexdigest()==hit['sha256']
        unique.add(min(tuple(sorted(t)) for t in images(100,q)))
    assert len(unique)==len(hits)==49
    with (HERE/'first.csv').open() as f:
        first=list(csv.DictReader(f))
    with (HERE/'later.csv').open() as f:
        later=list(csv.DictReader(f))
    assert len(first)==46 and len(later)==102
    a = verify_moves('inputs.txt','spectrum.txt',first+hits,10279110)
    b = verify_moves('later.txt','later-spectrum.txt',later,9145644)
    assert unique<=a and len(a | b)==197
    print('46 + 49 + 71 + 31 distinct 188-point boards. Five-deletion summaries checked.')


def verify_moves(file,stats,records,expected_nodes):
    with (HERE/stats).open() as f:
        summary=list(csv.DictReader(f,delimiter='\t'))
    nodes=0
    rows=(HERE/file).read_text().splitlines()
    combined=set()
    for i,(line,hit,stat) in enumerate(zip(rows,records,summary,strict=True),1):
        ident,t,score,k,*ids=map(int,line.split())
        assert ident==i==int(stat['row']) and t==score==0 and len(ids)==k==188
        assert int(stat['improved'])==0 and int(stat['complete'])==1 and int(stat['min_blockers'])>0
        q={divmod(j,100) for j in ids}
        assert len(q)==188 and rotate(100,q)==q
        validate(100,q,False)
        data='100 188\n'+''.join(f'{x} {y}\n' for x,y in sorted(q))
        assert sha256(data.encode()).hexdigest()==hit['sha256']
        combined.add(min(tuple(sorted(a)) for a in images(100,q)))
        nodes+=int(stat['nodes'])
    assert len(combined)==len(rows) and nodes==expected_nodes
    return combined


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    pilot()
    rejected()
    completions()
