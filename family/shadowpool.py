"""Generate a reproducible deletion family from explicitly supplied saturated drawings.
Use only exact coordinate tuples to detect duplicates, not digests."""
from pathlib import Path
from collections import Counter
import csv,sys
D=100
def need(ok,what='check failed'):
    if not ok:raise ValueError(what)
def maps():
    for flip in (False,True):
        for k in range(4):
            t=[]
            for u in range(D*D):
                x,y=divmod(u,D)
                if flip:x,y=y,x
                for j in range(k):x,y=D-1-y,x
                t.append(x*D+y)
            yield tuple(t)
tables=list(maps())
def root(v):
    return min(tuple(sorted(map(t.__getitem__,v))) for t in tables)
def parse(p):
    for j,r in enumerate(Path(p).open(),1):
        i,a,e,k,*v=map(int,r.split())
        need(i==j and a==e==0 and len(v)==len(set(v))==k and min(v)>=0 and max(v)<D*D)
        yield i,k,tuple(sorted(v))
def generate(p,folder,minimum=190):
    folder=Path(folder);out=folder/'pool.txt';index=folder/'index.csv'
    top={};origins={}
    for i,k,v in parse(p):
        need(k>=minimum)
        target=top.setdefault(k,{})
        u=root(v);need(u not in target,'duplicate root')
        target[u]=(i,0,-1)
    by_size=Counter();sat=Counter()
    with out.open('x')as f,index.open('x',newline='')as w:
        z=csv.writer(w,lineterminator='\n')
        z.writerow(['id','k','seed','parent_id','dropped_site','saturated'])
        i=0
        for k in range(max(top),minimum-1,-1):
            for v,(seed,parent,drop)in sorted(top[k].items()):
                i+=1;by_size[k]+=1;sat[k]+=int(parent==0)
                print(i,0,0,k,*v,file=f)
                z.writerow([i,k,seed,parent,drop,int(parent==0)])
                if k>minimum:
                    dst=top.setdefault(k-1,{})
                    for t in range(k):
                        u=root(v[:t]+v[t+1:])
                        if u in dst:need(dst[u][1]>0,'a root can be extended')
                        else:dst[u]=(seed,i,v[t])
    print('all',dict(by_size),'saturated',dict(sat),flush=True)
    return dict(by_size),dict(sat)
def inspect(folder):
    folder=Path(folder)
    with (folder/'index.csv').open()as f,(folder/'checks.tsv').open()as g:
        items=list(csv.DictReader(f));rows=list(csv.DictReader(g,delimiter='\t'))
    need(len(items)==len(rows)>0)
    hist=Counter()
    for row,entry in zip(rows,items):
        k=int(row['k']);id=int(row['id'])
        need(int(entry['id'])==id and int(entry['k'])==k)
        need(int(row['pairs'])==k*(k-1)//2 and int(row['images'])in (1,2,4,8))
        need(bool(int(entry['saturated']))==(int(row['zero_sites'])==0)==(int(row['min_blockers'])>0))
        hist[k,int(entry['saturated']),int(row['images'])]+=1
    print('checked (k, saturated, images):',sorted(hist.items()))
if __name__=='__main__':
    if sys.argv[1]=='generate':generate(sys.argv[2],sys.argv[3])
    elif sys.argv[1]=='check':inspect(sys.argv[2])
    else:raise ValueError('mode')
