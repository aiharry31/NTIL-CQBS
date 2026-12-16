// For each new 4-orbit, all deletion sets making it admissible in a C4 starting set.
// A single deletion can hit several constraints. The counting branches on a
// deletion, then its complementary keep branch (which forces all its neighbours).
#pragma once
#include "incidence.hpp"
struct Old:Geometry {
    using Graph=array<U,64>;
    vector<int> H;
    vector<U> old,force,forceOne;
    vector<Graph> edges;
    U bin[64][64]{},mask;
    int b;
    explicit Old(int size,const string& file):Geometry(size,4),old(M),force(M),forceOne(M),edges(M){
        ifstream f(file);int u,k;must(bool(f>>u>>k)&&u==n);
        vector<int> use(M);
        for(int j=0;j<k;j++){
            int x,y;must(bool(f>>x>>y)&&x>=0&&x<n&&y>=0&&y<n);
            int id=group[x*n+y];int z=0;while(z<4&&pt[id][z]!=x*n+y)z++;
            must(z<4&&!(use[id]>>z&1));use[id]|=1<<z;
        }
        int tail=0;
        for(int j=0;j<M;j++)if(use[j]==15)H.push_back(j);else if(use[j]){must(use[j]==5||use[j]==10);tail++;}
        b=int(H.size());must(b>=1&&b<=60&&tail<=1&&direct(H)==0);
        mask=(1ULL<<b)-1;
        for(int i=0;i<b;i++)old[H[i]]=1ULL<<i;
        for(int a=0;a<M;a++)if(!old[a])for(int y:ban[a])force[a]|=old[y];
        for(int i=0;i<b;i++){
            int a=H[i];
            for(int j=1;j<=2;j++)line(padded[a][0],padded[a][j],[&](int q){forceOne[q]|=1ULL<<i;});
            for(int j=0;j<i;j++)together(a,H[j],[&](int q){
                edges[q][i]|=1ULL<<j;edges[q][j]|=1ULL<<i;
            });
        }
        for(int i=0;i<=b;i++){
            bin[i][0]=1;for(int j=1;j<=i;j++)bin[i][j]=bin[i-1][j]+bin[i-1][j-1];
        }
        for(int a=0;a<M;a++)if(!old[a])must(!(forceOne[a]&~force[a]));
    }
    static inline int get(U t){return countr_zero(t);}
    bool available(int a,U deleted,bool half=false)const{
        U remain=mask^deleted;
        if((half?forceOne[a]:force[a])&remain)return false;
        for(U c=remain;c;c&=c-1)if(edges[a][get(c)]&remain)return false;
        return true;
    }
    template<class F>void dfs(int a,U unresolved,U mandatory,int free,int left,F& f){
        if(left<0)return;
        int u=-1,z=0;U active=0;auto& E=edges[a];
        for(U c=unresolved;c;c&=c-1){
            int i=get(c);int t=popcount(E[i]&unresolved);
            if(t)active|=1ULL<<i;
            if(t>z){u=i;z=t;}
        }
        if(!z){f(a,mandatory,free,left);return;}
        if(!left)return;
        U v=1ULL<<u,w=E[u]&active;
        dfs(a,active^v,mandatory|v,free-1,left-1,f);
        if(z<=left)dfs(a,active^v^w,mandatory|w,free-1-z,left-z,f);
    }
    template<class F>void count(int d,bool half,F f){
        must(d<=b);
        for(int a=0;a<M;a++)if(!old[a]){
            U m=half?forceOne[a]:force[a];
            dfs(a,mask^m,m,b-popcount(m),d-popcount(m),f);
        }
    }
};
