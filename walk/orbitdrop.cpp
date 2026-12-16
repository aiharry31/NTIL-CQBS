// Independent C4-neighbour verifier: start with all DELETION masks, use
// primitive directions to determine admissible additions, then test combinations.
// It does not include the graph explorer or any geometry header from the search.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <ctime>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Bits=uint64_t;
using V=vector<int>;
static void need(bool q,const char* s="check"){if(!q)throw runtime_error(s);}
static double cpu(){return double(clock())/CLOCKS_PER_SEC;}
struct Obstruction{
    int v;
    Bits fixed=0;
    vector<Bits> clauses;
    bool allows(Bits deleted)const{
        if((deleted&fixed)!=fixed)return false;
        for(auto e:clauses)if(!(deleted&e))return false;
        return true;
    }
};
struct Solver{
    int n,m,q,D,M,base,parent=0,t;
    Bits all;
    vector<array<int,4>> points;
    vector<int> dirs,hit;
    vector<Obstruction> options;
    V host,ready,path;
    Bits chosen=0;
    vector<int> head;
    vector<Bits> interesting;
    vector<V> graph;
    map<V,int> index;
    int C[63][8]{};
    long long incident=0,triggers=0,children=0,totalComplete=0,absent=0,totalArcs=0;
    ofstream arcs{"edges.tsv"},up{"higher.tsv"},lost{"outside.tsv"},profile{"counts.tsv"};
    Solver(int order,int size,int d):n(order),m(n/2),q(size),D(d),M(m*m),base(2*n+1),points(M),dirs(2*base*base),hit(2*base*base,-1){
        need(n>=4&&n<=120&&n%2==0&&q>=2&&q<=n/2&&d<=6&&d>0&&d<=q);
        need(arcs&&up&&lost&&profile);
        arcs<<"from\tto\td\ttranspose\n";up<<"from\td\torbits\n";lost<<"from\td\torbits\n";
        profile<<"id\td\tall_masks\tincidences\tat_least_d\ttrials\tvalid_equal\tvalid_higher\tcpu_total\n";
        all=(Bits(1)<<q)-1;
        for(int i=0;i<=q;i++){
            C[i][0]=1;
            for(int j=1;j<=min(i,D);j++)C[i][j]=C[i-1][j]+C[i-1][j-1];
        }
        // For each occupied orbit the canonical point has x,y in the lower half.
        for(int v=0;v<M;v++){
            int a=v/m,b=v%m;
            points[v]={a*base+b,(n-1-a)*base+n-1-b,b*base+n-1-a,(n-1-b)*base+a};
        }
        for(int a=1-n;a<n;++a)for(int b=1-n;b<n;++b)if(a||b){
            int h=gcd(a,b);if(a<0||(!a&&b<0))h=-h;
            dirs[a*base+b+base*base]=base+a/h*base+b/h;
        }
        graph.emplace_back();
    }
    void load(const string& file){
        ifstream in(file);string line;need(bool(getline(in,line)));
        while(getline(in,line)){
            istringstream a(line);
            int i,p,d0,x;need(bool(a>>i>>p>>d0)&&i==int(graph.size()));
            V v;while(a>>x)v.push_back(x);
            need(int(v.size())==q&&v[0]>=0&&v.back()<M&&is_sorted(v.begin(),v.end())&&adjacent_find(v.begin(),v.end())==v.end());
            need(index.emplace(v,i).second,"duplicate");graph.push_back(v);
        }
        need(in.eof()&&graph.size()>1);
    }
    inline int dir(int center,int p)const{return dirs[p-center+base*base];}
    void prepare(){
        options.clear();
        V touched;touched.reserve(4*q+3);
        for(int v=0;v<M;v++){
            if(binary_search(host.begin(),host.end(),v))continue;
            Obstruction o{v,0,{}};
            const int start=points[v][0];
            auto flag=[&](int p,int i){
                int k=dir(start,p);
                int old=hit[k];
                if(old==-1){hit[k]=i;touched.push_back(k);}
                else if(old==q||old==i)o.fixed|=Bits(1)<<i;
                else o.clauses.push_back((Bits(1)<<i)|(Bits(1)<<old));
            };
            for(int j=1;j<4;j++)flag(points[v][j],q);
            for(int j=0;j<q;j++)for(int s:points[host[j]])flag(s,j);
            for(int k:touched)hit[k]=-1;
            touched.clear();
            if(popcount(o.fixed)>D)continue;
            // A matching is a lower bound on the required number of extra deletions.
            Bits used=o.fixed;int price=popcount(o.fixed);
            for(Bits c:o.clauses)if(!(c&used)){++price;used|=c;}
            if(price<=D)options.push_back(move(o));
        }
    }
    inline int rankof(Bits h)const{
        int z=0,j=0;
        while(h){z+=C[countr_zero(h)][++j];h&=h-1;}
        return z;
    }
    void fillrest(Bits drop,Bits left,int r){
        if(!r){
            int k=rankof(drop);
            need(k>=0&&k<int(head.size()),"rank");
            if(++head[k]==t)interesting.push_back(drop);
            ++incident;return;
        }
        while(popcount(left)>=r){
            Bits x=left&-left;left-=x;fillrest(drop|x,left,r-1);
        }
    }
    void divide(const Obstruction& o,int first,Bits drop,Bits fixed,int r){
        if(r<0)return;
        int l=int(o.clauses.size());
        while(first<l&&(o.clauses[first]&drop))++first;
        if(first==l){fillrest(drop,all&~(drop|fixed),r);return;}
        if(!r)return;
        auto u=o.clauses[first]&~fixed;
        // Disjoint branching. The second branch retains the first endpoint.
        if(!u)return;
        auto a=u&-u;
        divide(o,first+1,drop|a,fixed,r-1);
        if(u!=a)divide(o,first+1,drop|(u-a),fixed|a,r-1);
    }
    void report(){
        V b=path;
        for(int j=0;j<q;j++)if(!(chosen>>j&1))b.push_back(host[j]);
        sort(b.begin(),b.end());
        if(int(b.size())==q+1){
            up<<parent<<'\t'<<t<<'\t';for(int j:b)up<<j<<' ';up<<'\n';++totalComplete;return;
        }
        need(int(b.size())==q);
        V w;for(int j:b)w.push_back(j%m*m+j/m);
        sort(w.begin(),w.end());
        bool flip=w<b;if(flip)b.swap(w);
        auto p=index.find(b);
        if(p==index.end()){
            lost<<parent<<'\t'<<t<<'\t';for(int j:b)lost<<j<<' ';lost<<'\n';++absent;
        }else{
            arcs<<parent<<'\t'<<p->second<<'\t'<<t<<'\t'<<flip<<'\n';
        }
        ++totalArcs;
    }
    bool works(int v){
        // Previous orbits already form a legal set. Any new triple can be
        // rotated so a point from v is its chosen representative.
        array<int,4*62+4> mark;
        int len=0,start=points[v][0];
        bool yes=true;
        auto visit=[&](int p){
            int k=dir(start,p);
            if(hit[k]!=-1)yes=false;
            else {mark[len++]=k;hit[k]=0;}
        };
        for(int j=1;j<4;j++)visit(points[v][j]);
        for(int u:path)for(int p:points[u])visit(p);
        auto h=all^chosen;
        while(h){int x=countr_zero(h);for(int p:points[host[x]])visit(p);h&=h-1;}
        while(len)hit[mark[--len]]=-1;
        return yes;
    }
    void tryset(int j){
        int used=int(path.size()),s=int(ready.size());
        if(used==t||used==t+1)report();
        if(used==t+1)return;
        for(int i=j;i<s&&used+s-i>=t;i++){
            ++children;
            int v=ready[i];
            if(used&&!works(v))continue; // first member has been certified by the clauses
            path.push_back(v);tryset(i+1);path.pop_back();
        }
    }
    void verify(int i){
        parent=i;host=graph[i];prepare();
        for(t=0;t<=D;t++){
            auto a=totalArcs,b=totalComplete,e=children;
            interesting.clear();incident=0;
            if(t==0)interesting.push_back(0);
            else {
                head.assign(C[q][t],0);
                for(auto& o:options)divide(o,0,o.fixed,0,t-popcount(o.fixed));
            }
            triggers+=interesting.size();
            for(Bits x:interesting){
                chosen=x;ready.clear();
                for(auto& o:options)if(o.allows(x))ready.push_back(o.v);
                if(t>0)need(int(ready.size())==head[rankof(x)]&&int(ready.size())>=t,"wrong mask multiplicity");
                if(t)tryset(0);
                else for(int v:ready){path.push_back(v);report();path.pop_back();}
            }
            profile<<parent<<'\t'<<t<<'\t'<<C[q][t]<<'\t'<<incident<<'\t'<<interesting.size()<<'\t'<<children-e<<'\t'<<totalArcs-a<<'\t'<<totalComplete-b<<'\t'<<cpu()<<'\n';
        }
    }
    void run(int begin,int end){
        if(end==0)end=int(graph.size())-1;
        need(begin>=1&&end>=begin&&end<int(graph.size()));
        for(int i=begin;i<=end;i++){
            verify(i);
            if(i%100==0)cerr<<"processed "<<i<<" triggers "<<triggers<<" trials "<<children<<" outside "<<absent<<" cpu "<<cpu()<<'\n';
        }
        for(auto f:{&arcs,&up,&profile,&lost}){f->flush();need(bool(*f));}
        cout<<"processed "<<end-begin+1<<" outside "<<absent<<" arcs "<<totalArcs<<" higher "<<totalComplete<<" cpu "<<cpu()<<'\n';
    }
};
int main(int argc,char**argv){
    try{
        need(argc==7,"n q d vertices.tsv begin end");
        Solver s(stoi(argv[1]),stoi(argv[2]),stoi(argv[3]));
        s.load(argv[4]);s.run(stoi(argv[5]),stoi(argv[6]));
    }catch(exception& e){cerr<<e.what()<<'\n';return 2;}
}
