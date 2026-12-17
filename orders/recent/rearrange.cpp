// A step from k to k+1 while deleting at most two old sites.
// Consecutive steps are optional. The endpoint is deliberately biased by tie order.
#include <algorithm>
#include <fstream>
#include <iostream>
#include <vector>
#include <numeric>
#include <map>
#include <set>
#include <utility>
#include <string>
#include <stdexcept>
#include <limits>
#include <functional>
using namespace std;
using Pt=pair<int,int>;
struct Lines { int cnt=0;int a[2]={-1,-1},b[2]={-1,-1}; };
bool col(Pt a,Pt b,Pt c){
    return (b.first-a.first)*(c.second-a.second)==(b.second-a.second)*(c.first-a.first);
}
struct Change { vector<int> del; vector<Pt> add; int low=-1;int f[3]={0,0,0}; long long tries=0; };
Change step(int n,const vector<Pt>&A){
    int k=A.size();Change out;out.low=k;
    vector<Lines> L(n*n);vector<bool> marked(n*n);
    for(auto [x,y]:A)marked[n*x+y]=true;
    for(int i=0;i<k;++i)for(int j=i+1;j<k;++j){
        auto [x,y]=A[i];int dx=A[j].first-x,dy=A[j].second-y;
        int g=gcd(dx,dy);if(!g)throw runtime_error("duplicate");dx/=g;dy/=g;
        while(x-dx>=0&&x-dx<n&&y-dy>=0&&y-dy<n){x-=dx;y-=dy;}
        for(;x>=0&&x<n&&y>=0&&y<n;x+=dx,y+=dy){
            if(Pt{x,y}==A[i]||Pt{x,y}==A[j])continue;
            if(marked[x*n+y])throw runtime_error("bad input");
            Lines &l=L[x*n+y];int t=l.cnt++;
            if(t<2)l.a[t]=i,l.b[t]=j;
        }
    }
    vector<Pt> free;map<int,vector<Pt>> one;map<Pt,vector<Pt>> two;
    for(int pos=0;pos<n*n;++pos)if(!marked[pos]){
        const Lines &l=L[pos];Pt p{pos/n,pos%n};
        out.low=min(out.low,l.cnt);if(l.cnt>2)continue;
        ++out.f[l.cnt];
        if(l.cnt==0)free.push_back(p);
        if(l.cnt==1){one[l.a[0]].push_back(p);one[l.b[0]].push_back(p);}
        if(l.cnt==2){
            for(int u:{l.a[0],l.b[0]})for(int v:{l.a[1],l.b[1]}){
                if(u==v)throw runtime_error("blocks must be disjoint");
                two[minmax(u,v)].push_back(p);
            }
        }
    }
    auto allowed=[&](Pt p,Pt q,int i,int j){
        ++out.tries;
        for(int t=0;t<k;t++)if(t!=i&&t!=j&&col(p,q,A[t]))return false;
        return true;
    };
    if(!free.empty()){out.add={free[0]};return out;}
    for(auto& [i,V]:one)for(Pt p:V)for(Pt q:V)if(p<q&&allowed(p,q,i,-1)){
        out.add={p,q};out.del={i};return out;
    }
    for(auto i=one.begin();i!=one.end();++i)for(auto j=next(i);j!=one.end();++j)two[{i->first,j->first}];
    for(auto& [ij,V]:two){
        auto [i,j]=ij;
        for(int h:{i,j})if(one.count(h))V.insert(V.end(),one[h].begin(),one[h].end());
        sort(V.begin(),V.end());V.erase(unique(V.begin(),V.end()),V.end());
        int z=V.size();if(z<3)continue;
        for(int a=0;a<z-2;a++)for(int b=a+1;b<z-1;b++)if(allowed(V[a],V[b],i,j))
            for(int c=b+1;c<z;c++)if(!col(V[a],V[b],V[c])&&allowed(V[a],V[c],i,j)&&allowed(V[b],V[c],i,j)){
                out.add={V[a],V[b],V[c]};out.del={i,j};return out;
            }
    }
    return out;
}
int main(int ac,char**av){
  if(ac<2)return 2;
  for(int h=1;h<ac;h++){
    ifstream in(av[h]);int n,k;
    if(!(in>>n>>k)||n<3||n>500||k>2*n||k<1)throw runtime_error("header");
    vector<Pt>A(k);for(auto& [x,y]:A)if(!(in>>x>>y)||x<0||y<0||x>=n||y>=n)throw runtime_error("coordinates");
    string junk;if(in>>junk)throw runtime_error("trailing");
    while(true){
        auto w=step(n,A);
        cout<<n<<" "<<A.size()<<" "<<w.low<<" "<<w.f[0]<<" "<<w.f[1]<<" "<<w.f[2]<<" "<<w.tries<<" "<<w.del.size()<<" "<<w.add.size();
        for(int i:w.del)cout<<" "<<A[i].first<<" "<<A[i].second;
        for(auto [x,y]:w.add)cout<<" "<<x<<" "<<y;
        cout<<'\n';
        if(w.add.empty())break;
        for(auto i=w.del.rbegin();i!=w.del.rend();++i)A.erase(A.begin()+*i);
        A.insert(A.end(),w.add.begin(),w.add.end());
        if(A.size()>size_t(2*n))throw runtime_error("impossible");
    }
  }
}
