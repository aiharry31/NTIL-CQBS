"""Exhaust all completions of the intersection of four stored outputs."""
from paths57 import *
from collections import Counter
root=Path(__file__).resolve().parent
make=sys.argv[1:]==['--init']
def keep(name,body):
    f=root/name
    if make:
        with f.open('x',encoding='utf-8')as g:g.write(body)
    require(f.read_bytes()==body.encode())
def txt(n,S):
    return f'{n} {len(S)}\n'+''.join(f'{x} {y}\n'for x,y in sorted(S))
def solve(n,k,ident):
    trials=trimcpu(root/'search'/'hits'/(ident+'.txt'))
    L=[frozenset(divmod(int(p),n)for p in row[3:])for row in trials]
    require(len(L)==len(set(L))==4 and all(len(s)==k for s in L))
    def turn(s):return frozenset((n-1-y,x)for x,y in s)
    def canon(s):
        orbit=[]
        for i in range(4):
            orbit+=[tuple(sorted(s)),tuple(sorted((y,x)for x,y in s))]
            s=turn(s)
        return min(orbit)
    require(len({canon(s)for s in L})==2)
    S=frozenset.intersection(*L)
    require(len(S)==k-6 and turn(S)==S)
    V=sorted(q for q,b in geometry(n,S).items()if not b)
    require(len(V)==12)
    def line(p,q,t):
        return (p[0]-t[0])*(q[1]-t[1])==(p[1]-t[1])*(q[0]-t[0])
    pair={(i,j):sorted(p for p in S if line(V[i],V[j],p))for i,j in combinations(range(12),2)}
    edges=[(i,j) for (i,j),w in pair.items() if w]
    require(len(edges)==12 and not any(line(*t)for t in combinations(V,3)))
    nb=[sorted(j for j in range(12)if tuple(sorted((i,j)))in edges)for i in range(12)]
    require(all(len(x)==2 for x in nb))
    unseen=set(range(12));cycles=[]
    while unseen:
        i=min(unseen);C=[i];unseen.remove(i)
        while True:
            nxt=[u for u in nb[C[-1]]if u in unseen]
            if not nxt:break
            C.append(nxt[0]);unseen.remove(nxt[0])
        require(C[-1] in nb[i] and len(C)%2==0)
        cycles.append(C)
    good=Counter();a=[]
    for mask in range(4096):
        if any((mask>>i)&(mask>>j)&1 for i,j in edges):continue
        good[mask.bit_count()]+=1
        require(mask.bit_count()<=6)
        if mask.bit_count()==6:a.append(S|{p for i,p in enumerate(V)if (mask>>i)&1})
    b={}
    for bits in product('01',repeat=len(cycles)):
        z=S|{V[i]for C,k0 in zip(cycles,bits)for i in C[int(k0)::2]}
        b[''.join(bits)]=z
    require(len(set(b.values()))==len(a) and set(a)==set(b.values()) and set(L)<=set(a))
    O=sorted({canon(s) for s in a})
    require(len(O)==len(a)//2)
    info=[]
    keep(f'{n}/common.txt',txt(n,S))
    for bits,X in b.items():
        require(len(X)==k and turn(turn(X))==X and turn(X)!=X)
        name=f'{n}/b{bits}.txt'
        keep(name,txt(n,X))
        info.append(dict(bits=bits,file=name,sha=sha(root/name),d4=1+O.index(canon(X)),source=1+L.index(X)if X in L else 0,common90=len(turn(X)&X),new=[i for i,p in enumerate(V)if p in X]))
    return dict(n=n,k=k,id=ident,logged_steps=[int(r[0]) for r in trials],size=len(S),positions=V,cycles=cycles,
                edges=[[i,j,pair[i,j]] for i,j in edges],counts=[good[i] for i in range(13)],boards=info,classes=len(O))
data=[solve(172,314,'Free200_551172'),solve(200,362,'Ray200_517200')]
keep('enumeration.json',json.dumps(data,indent=1)+'\n')
for t in data:print('PASS',t['n'],t['size'],[len(c) for c in t['cycles']],t['counts'][:7],t['classes'],[(a['bits'],a['source'],a['d4'])for a in t['boards']])
