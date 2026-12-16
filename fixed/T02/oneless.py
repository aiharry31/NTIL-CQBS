"""Exact restricted theorem on sides 100-130. Python 3.10+, standard library.
Usage in the package: python3 -I -B oneless.py
The certificates are upper partitions and two attaining configurations.
All arithmetic is integral. The proof below is not used by Lean.
"""
from pathlib import Path
import re,csv,sys,json
from itertools import combinations
from math import gcd
def need(ok,msg='verification failed'):
    if not ok:raise ValueError(msg)
def read(p):
    with p.open(newline='')as f:s=[(int(x['x']),int(x['y']))for x in csv.DictReader(f)]
    need(len(set(s))==len(s));return set(s)
def align(p):return (p[0]+30,p[1]+30)
def raw(p):
    a=p.read_text()
    return set((int(x),int(y))for x,y in re.findall(r'\((\d+),(\d+)\)',a.split('def ptAt')[1].split('def core')[0]))
def col(a,b,c):return (b[0]-a[0])*(c[1]-a[1])==(b[1]-a[1])*(c[0]-a[0])
def valid(s,n):
    need(all(0<=x<n and 0<=y<n for x,y in s))
    need(not any(col(*q)for q in combinations(s,3)),'collinear')
def open_list(s):
    # Every containing box is in this union; mark the entire secant,
    # not just the segment. Independent of all stored blocker tables.
    grid=set((x,y)for x in range(-30,130)for y in range(-30,130))-s
    for (x,y),(u,v)in combinations(s,2):
        a,b=u-x,v-y;g=gcd(a,b);a//=g;b//=g
        for t in (-1,1):
            p,q=x,y
            while -30<=p<=129 and -30<=q<=129:
                grid.discard((p,q));p+=t*a;q+=t*b
    return grid
def span(p):return 1+max(max(99,x)-min(0,x) for x in p)
def verify(base):
    U,V,G,L=[read(base/x) for x in ('T02.csv','V.csv','199.csv','200.csv')]
    need(len(U)==190 and len(V)==188 and V==U&{(99-y,x)for x,y in U})
    need(U-V=={(86,13),(13,86)})
    D=U-{(86,13)}
    for key,s in [('U',U),('V',V)]:
        valid(s,100);need(all((min(z),max(z))==(0,99)for z in zip(*s)))
        need(raw(base/'lean'/(key+'Core.lean'))==set(map(align,s)),'Lean core mismatch')
    need(U<=G and D<=L and len(G)==199 and len(L)==200)
    valid(G,130);valid(L,130)
    need(G-L=={(86,13)}and L-G=={(86,129),(129,13)})
    openings={'U':open_list(U),'V':open_list(V)}
    classes=json.loads((base/'groups.json').read_text())
    total=0
    print('n,F_U,F_D,F_V')
    for n in range(100,131):
        numbers=[]
        for key,s in [('U',U),('V',V)]:
            row=next(row for row in classes[key]if row['end']>=n)
            stop=row['end']
            parts=[[tuple(p)for p in g]for g in row['groups']]
            cells=[p for g in parts for p in g]
            need(len(cells)==len(set(cells)))
            need(set(cells)=={p for p in openings[key]if span(p)<=stop})
            for g in parts:
                for a,b in combinations(g,2):
                    if max(abs(a[0]-b[0]),abs(a[1]-b[1]))>=stop:continue
                    need(any(col(a,b,x)for x in s),'same group could coexist')
            ub=len(s)+len(parts)
            witness={p for p in G if max(p)<n}if n<130 or key=='U'else L
            need(s<=witness and len(witness)==ub,'not attained')
            if key=='V':need(D<=witness)
            numbers.append(ub);total+=1
        u,v=numbers
        need(u==v if n<130 else (u==199 and v==200))
        print(n,u,v,v,sep=',')
    need(total==62)
    print('OK: one specified deletion. First difference at 130. No unrestricted optimum claimed.')
if __name__=='__main__':verify(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent)
