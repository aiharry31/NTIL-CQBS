// Exact deletion costs for arbitrary new grid points. C++20, 2 <= n <= 120.
// Old points counted one by one. No constraint on symmetry of an answer.
// Count first-orbit incidences, balancing with integer weights 12*s/r.
// Input: n k followed by k ordered pairs. Arguments: deletion limit [0|1 symmetry reduction].
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <ctime>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <stdexcept>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
static void verify(bool t){if(!t)throw runtime_error("invalid input, capacity or invariant");}
using Word=uint64_t;
using Id=uint8_t;
constexpr int BAD=255,MAXK=14;
constexpr uint16_t X=0xffff;
struct Mask{
    Word x[4]{};
    bool has(Id a)const{return (x[a/64]>>(a%64))&1;}
    void put(Id a){x[a/64]|=Word(1)<<(a%64);}
    int size()const{return popcount(x[0])+popcount(x[1])+popcount(x[2])+popcount(x[3]);}
    Mask operator|(const Mask& b)const{
        return {{x[0]|b.x[0],x[1]|b.x[1],x[2]|b.x[2],x[3]|b.x[3]}};
    }
    int both(const Mask& b)const{
        return popcount(x[0]&b.x[0])+popcount(x[1]&b.x[1])+popcount(x[2]&b.x[2])+popcount(x[3]&b.x[3]);
    }
    void force(uint16_t code){
        if(code&255)put(Id(code&255));
        if(code>>8)put(Id(code>>8));
    }
};
struct Edge{Id a,b;};
struct Site{
    int p,root,s;
    Mask used;
    vector<Edge> ls;
    int fee()const{return int(ls.size());}
};
struct Hit{int i,cost;Mask d;};
struct Count{
    int K,n,m,stride,order;
    vector<int> dirs,old;
    vector<Site> pool;
    vector<vector<uint16_t>> pairdata;
    vector<int> path;
    vector<Edge> edges;
    Word weighted[241][MAXK+1]{};
    Word visited=0,work=0,pairs=0;
    int rot(int p)const{return (n-1-p%n)*n+p/n;}
    bool aligned(int a,int b,int c)const{
        return (b/n-a/n)*(c%n-a%n)==(c/n-a/n)*(b%n-a%n);
    }
    int direction(int p,int q)const{return dirs[(p/n-q/n+n)*stride+p%n-q%n+n];}
    int cover(Mask d,int limit){
        ++work;
        int lb=d.size();
        if(lb>limit)return BAD;
        // A disjoint greedy packing is a lower bound. If all residual edges
        // are packed it is exact. Otherwise branch on the two endpoints of
        // an unpacked edge. Covering one of them is necessary and sufficient
        // for that edge. Neighbours of leaves can be taken without loss.
        Mask pack=d;
        Id deg[256]={};Edge pivot={0,0};
        for(auto e:edges){
            auto [a,b]=e;
            if(d.has(a)||d.has(b))continue;
            ++deg[a];++deg[b];
            if(!pack.has(a)&&!pack.has(b)){
                pack.put(a);pack.put(b);if(++lb>limit)return BAD;
            }else pivot=e;
        }
        if(!pivot.a)return lb;
        Mask f=d;bool increased=false;
        for(auto [a,b]:edges)if(!d.has(a)&&!d.has(b)){
            if(deg[a]==1&&deg[b]>1){f.put(b);increased=true;}
            if(deg[b]==1&&deg[a]>1){f.put(a);increased=true;}
        }
        if(increased)return cover(f,limit);
        auto [u,v]=pivot;
        if(deg[u]<deg[v])swap(u,v);
        Mask first=d;first.put(u);
        int a=cover(first,limit);
        if(a==lb)return a;
        d.put(v);return min(a,cover(d,min(limit,a-1)));
    }
    int with(int i,Mask need){
        auto &g=pool[i].ls;size_t offset=edges.size();
        edges.insert(edges.end(),g.begin(),g.end());
        int r=cover(need,K);edges.resize(offset);return r;
    }
    void accept(int depth,int fee,int root,int same,int last){
        verify(depth<=2*n&&fee<=K&&same>0&&same<=pool[root].s);
        int w=12*pool[root].s/same;
        verify(w*same==12*pool[root].s);
        auto& v=weighted[depth][fee];verify(v<=numeric_limits<Word>::max()-w);
        v+=w;++visited;
        if(fee<=depth){
            cerr<<"entry "<<depth<<" "<<fee<<" "<<w;
            for(int u:path)cerr<<" "<<pool[u].p;
            cerr<<" "<<pool[last].p<<endl;
        }
        if((visited & ((Word(1)<<26)-1))==0)cerr<<"processed "<<visited<<" time "<<double(clock())/CLOCKS_PER_SEC<<endl;
    }
    void expand(const vector<Hit>& row,Mask touched,int same){
        // The row contains precisely the individually feasible next sites.
        // Its order is fixed. For an extension a<b, test the two-site edge,
        // the possible triple with a previous new site, then the old cover.
        const int root=path.front();
        vector<Hit> children;
        for(size_t a=0;a<row.size();++a){
            auto h=row[a];int u=h.i;
            const auto& node=pool[u];
            int same2=same+(node.root==pool[root].root);
            accept(int(path.size())+1,h.cost,root,same2,u);
            if(a+1==row.size())continue;
            size_t was=edges.size();edges.insert(edges.end(),node.ls.begin(),node.ls.end());
            Mask present=touched|node.used|h.d;
            children.clear();
            for(size_t b=a+1;b<row.size();++b){
                auto t=row[b];int v=t.i;
                auto code=pairdata[u][v-u-1];if(code==X)continue;
                const auto& add=pool[v];
                if(h.cost+add.fee()-present.both(add.used)>K)continue;
                bool ok=true;
                for(int l:path)if(aligned(pool[l].p,node.p,add.p)){ok=false;break;}
                if(!ok)continue;
                Mask nd=h.d|t.d;nd.force(code);
                int fee=with(v,nd);
                if(fee<=K)children.push_back({v,fee,nd});
            }
            if(!children.empty()){
                path.push_back(u);expand(children,present,same2);path.pop_back();
            }
            edges.resize(was);
        }
    }
    void run(bool quotient){
        auto start=chrono::steady_clock::now();
        verify(bool(cin>>n>>m)&&n>=2&&n<=120&&m>=1&&m<=2*n&&K>=0&&K<=MAXK);
        vector<char> used(n*n);string tail;
        for(int i=0;i<m;i++){
            int a,b;verify(bool(cin>>a>>b)&&min(a,b)>=0&&max(a,b)<n);
            int p=a*n+b;verify(!used[p]);used[p]=1;old.push_back(p);
            for(int j=0;j<i;j++)for(int l=0;l<j;l++)verify(!aligned(old[l],old[j],p));
        }
        verify(!(cin>>tail));
        order=1;
        if(quotient){
            if(all_of(old.begin(),old.end(),[&](int p){return used[rot(rot(p))];}))order=2;
            if(all_of(old.begin(),old.end(),[&](int p){return used[rot(p)];}))order=4;
        }
        stride=2*n+1;dirs.assign(stride*stride,0);
        for(int x=1-n;x<n;x++)for(int y=1-n;y<n;y++)if(x||y){
            int g=gcd(x,y);if(x<0||(x==0&&y<0))g=-g;
            dirs[(x+n)*stride+y+n]=(x/g)*stride+y/g+n;
        }
        vector<uint16_t> table(stride*(n+1));
        auto index=[&](int p){
            for(int k=0;k<m;k++){
                auto& z=table[direction(p,old[k])];verify(z<256);
                z=uint16_t((z<<8)|(k+1));
            }
        };
        auto reset=[&](int p){
            for(int q:old)table[direction(p,q)]=0;
        };
        for(int p=0;p<n*n;p++)if(!used[p]){
            index(p);
            Site a{p,p,1,{},{}};
            for(int k=0;k<m;k++){
                auto z=table[direction(p,old[k])];
                if(z>255&&(z&255)==k+1){
                    a.ls.push_back({Id(z>>8),Id(z&255)});a.used.force(z);
                }
            }
            reset(p);
            if(a.fee()>K)continue;
            verify(a.used.size()==2*a.fee());
            int t=order==4?rot(p):order==2?rot(rot(p)):p;
            a.s=(t==p?1:order);
            for(int j=1;j<order;j++){
                a.root=min(a.root,t);t=order==4?rot(t):rot(rot(t));
            }
            pool.push_back(a);
        }
        sort(pool.begin(),pool.end(),[](const Site&a,const Site&b){
            return tuple{-a.fee(),a.root,a.p}<tuple{-b.fee(),b.root,b.p};
        });
        int z=int(pool.size());
        cerr<<"pool "<<z<<" symmetry "<<order<<endl;
        pairdata.resize(z);
        for(int i=0;i<z;i++){
            auto& p=pool[i];index(p.p);
            edges=p.ls;pairdata[i].assign(z-i-1,X);
            for(int j=i+1;j<z;j++){
                auto& q=pool[j];
                if(p.fee()+q.fee()-p.used.both(q.used)>K)continue;
                auto a=table[direction(p.p,q.p)];Mask d;d.force(a);
                if(with(j,d)<=K){pairdata[i][j-i-1]=a;++pairs;}
            }
            reset(p.p);
        }
        cerr<<"edges "<<pairs<<endl;
        vector<Hit> startRow;
        for(int i=0;i<z;i++){
            auto& p=pool[i];
            if(p.p!=p.root)continue;
            accept(1,p.fee(),i,1,i);
            edges=p.ls;path={i};startRow.clear();
            for(int j=i+1;j<z;j++){
                auto a=pairdata[i][j-i-1];if(a==X)continue;
                Mask d;d.force(a);
                int cost=with(j,d);verify(cost<=K);
                startRow.push_back({j,cost,d});
            }
            expand(startRow,p.used,1);
        }
        for(int t=1;t<=2*n;t++){
            bool nonempty=false;
            for(int k=0;k<=K;k++)nonempty=nonempty||weighted[t][k];
            if(!nonempty)break;
            cout<<t;
            for(int k=0;k<=K;k++){
                auto cnt=weighted[t][k];verify(cnt%12==0);cout<<' '<<cnt/12;
            }
            cout<<'\n';
        }
        cerr<<"visited "<<visited<<" covers "<<work<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
    }
};
int main(int ac,char**av){
    try{verify(ac==2||ac==3);Count v{};v.K=stoi(av[1]);v.run(ac==2||stoi(av[2])!=0);}
    catch(const exception&e){cerr<<e.what()<<endl;return 2;}
}
