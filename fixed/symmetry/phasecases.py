"""Self-contained finite examples of lowering the required symmetry.
Python 3.10+, no project imports and no external services. Coordinates x,y start at 0."""
from itertools import combinations,product
from collections import Counter,defaultdict
from pathlib import Path
import sys,json,math
EXAMPLES={
  12:([4,8,30,32],[7,10,28],2,3),
  16:([4,15,34,41,58],[0,5,40,45],2,4),
  18:([1,7,19,22,33,48],[40,53,70],4,4),
  24:([7,96,83,38,58,106,89,42,21,61,110],[52,143],4,4)}
def r(n,p):
    x,y=p;return n-1-y,x
def turn(n,A):return frozenset(r(n,p)for p in A)
def orbit(n,p):
    a=[p]
    for j in range(3):a.append(r(n,a[-1]))
    return tuple(a)
def square(n,k):
    p=divmod(k,n//2)
    assert n%2==0 and max(p)<n//2
    return orbit(n,p)
def line(A,B,C):
    x,y=A;a,b=B;c,d=C
    return (a-x)*(d-y)==(b-y)*(c-x)
def clear(A):return not any(line(*p)for p in combinations(A,3))
def ordered(L):return [list(a)for a in sorted(L)]
def kind(n,v):
    t=turn(n,v)
    return 'C4' if v==t else 'C2' if v==turn(n,t) else 'other'
def example(n,old,avail,two,all_):
    H=frozenset(p for j in old for p in square(n,j))
    assert len(H)==4*len(old)and clear(H)and turn(n,H)==H
    O=[square(n,k)for k in avail]
    fresh=[p for a in O for p in a]
    inside=set(product(range(n),repeat=2))
    free=[p for p in inside-H if not any(line(a,b,p) for a,b in combinations(H,2))]
    assert len(free)==len(fresh)and set(free)==set(fresh)
    assert all(not clear(H|set(o))for o in O)
    for o in O:
        for j in range(4):
            assert not clear(H|{o[j],o[(j+1)%4]})and clear(H|{o[j],o[(j+2)%4]})
    # Independent exhaustive pass over every subset of the free cells.
    m=len(fresh);bad={}
    for i,j in combinations(range(m),2):
        a,b=fresh[i],fresh[j]
        for z in H:
            if line(a,b,z):bad[(1<<i)|(1<<j)]=(a,b,z)
        for k in range(j+1,m):
            z=fresh[k]
            if line(a,b,z):bad[(1<<i)|(1<<j)|(1<<k)]=(a,b,z)
    ok={p for p in range(1<<m) if not any(x&p==x for x in bad)}
    def decode(p):return frozenset(x for j,x in enumerate(fresh)if p>>j&1)
    def best(bucket):
        v=max(x.bit_count()for x in bucket)
        return [ordered(decode(x))for x in sorted(bucket)if x.bit_count()==v]
    groups=defaultdict(set)
    for x in ok:
        v=decode(x);assert clear(H|v)
        groups[kind(n,v)].add(x)
    saturated={x for x in ok if all(x|1<<j not in ok for j in range(m) if x>>j&1==0)}
    assert groups['C4']=={0}
    big=best(ok);sm=best(groups['C2']|groups['C4'])
    assert len(sm[0])==two and len(big[0])==all_
    assert all(len(w)==all_ for w in big)
    pairs=[({a[0],a[2]},{a[1],a[3]})for a in O]
    local=[];global_=[]
    for x in product([0,1],repeat=len(O)):
        chosen=[v[b]for v,b in zip(pairs,x)]
        F=set().union(*chosen)
        if all(clear(H|a|b)for a,b in combinations(chosen,2)):
            local.append(dict(bits=x,new_triples=[ordered(T)for T in combinations(sorted(F),3)if line(*T)]))
        if clear(H|F):global_.append(x)
    assert len(global_)==sum(p.bit_count()==len(O)*2 for p in ok)
    poly=lambda ids:[sum(x.bit_count()==k for x in ids)for k in range(all_+1)]
    if n==18:assert len(local)==2 and not global_ and all(len(t['new_triples'])==2 for t in local)
    if n==24:assert poly(ok)==[1,8,20,8,2]and poly(saturated)==[0,0,8,0,2]
    if n==16:assert all(len({min(orbit(n,tuple(p))) for p in w})==4 for w in big)
    return dict(n=n,old_ids=old,free_ids=avail,H=ordered(H),new=ordered(fresh),all_masks=1<<m,
        pair_admissible=local,global_choices=global_,labelled=poly(ok),maximal=poly(saturated),C2=poly(groups['C2']|groups['C4']),
        best_free=big,best_half=sm,max_size=all_+len(H),symmetric_max=two+len(H),
        three_forbidden=len(bad),classes=sorted({min(tuple(sorted(q))for q in orbit_group(n,H|set(map(tuple,w))))for w in big}))
def orbit_group(n,A):
    for t in (A,frozenset((y,x)for x,y in A)):
        for _ in range(4):yield t;t=turn(n,t)
def main():
    results={}
    for n,args in EXAMPLES.items():
        e=example(n,*args);results[str(n)]=e
        print(n,len(e['H']),e['all_masks'],e['labelled'],e['maximal'],e['C2'],e['best_free'][0],len(e['classes']),flush=True)
    text=json.dumps(results,ensure_ascii=False,indent=1)+'\n'
    if len(sys.argv)>1:
        p=Path(sys.argv[1])
        if p.exists():assert json.loads(p.read_bytes())==json.loads(text)
        else:
            with p.open('x')as f:f.write(text)
if __name__=='__main__':
    assert __debug__,'Do not use Python -O.'
    main()
