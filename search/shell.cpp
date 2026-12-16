// Exact replacements of d specified C4 orbits, without reusing a removed full orbit.
// A marked subcube means exactly ONE prospective new orbit is legal, considered alone.
// Each subcube fixes deleted and kept orbits and leaves the other bits arbitrary.
// Subcubes for the same prospective orbit are pairwise disjoint.
// Rank d-subsets in colex order on a small suffix to tally how many offers fit.
#include "oldgraph.hpp"
#include <limits>
#include <sstream>
struct Shell:Old{
    using Word=uint32_t;
    struct Term{U in,out;int site;};
    static constexpr int L=14,Q=1<<L;
    int mbit,top,d,t,goal,base,minD,extra;
    U allLow,rankTotals=0,touched=0,eligible=0,layouts=0,admissible=0,recursions=0,opportunities=0,success=0,recorded=0;
    U current=0,subcubes=0;
    vector<vector<Term>> pool;
    vector<Word> r1,r2;
    vector<Word> qualified;
    vector<int> select,offer,keep;
    vector<uint16_t> counter;
    vector<U> hist;
    ofstream win{"wins.tsv"},log{"shell.tsv"};
    U number=0;double start=0;
    Shell(int n,string file,int cut,int end,int add,int tail):Old(n,file),
        mbit(min(b,28)),top(b-mbit),d(0),t(0),goal(end),base(cut),minD(1),extra(add),allLow((1ULL<<mbit)-1),
        pool(top+1),r1(Q),r2(Q*15),hist(M+1){
        must(b<=52&&end<=min(12,b)&&cut>=1&&cut<=end&&cut+add>=1&&tail>=0&&tail<=1);
        minD=tail;
        for(int v=0;v<Q;v++){
            int p=0;for(int u=v;u;u&=u-1){
                int j=countr_zero(unsigned(u));p++;
                r1[v]+=Word(bin[j][p]);
                for(int l=0;l<=14;l++)r2[v*15+l]+=Word(bin[j+14][p+l]);
            }
        }
        win<<"d\tdrop\tnew_count\told_left\tlast_free\tnew_orbits\tfree_orbits\tselected_orbits\n";
        log<<"d\tneed\tall\tcounted\tcubes\toffers\tuseful\tcalls\tfullsets\twith_tail\tfree_orbits\tcpu\thist\n";
        cerr<<"n "<<n<<" b "<<b<<" lower "<<cut<<" upper "<<end<<" more "<<add<<" tail "<<tail<<" low "<<mbit<<endl;
    }
    void build(int x,U rest,U f,U g,int free){
        int u=-1,z=0;U act=0;
        for(U a=rest;a;a&=a-1){
            int i=get(a),deg=popcount(edges[x][i]&rest);
            if(deg)act|=1ULL<<i;
            if(deg>z){z=deg;u=i;}
        }
        if(!z){
            if(d>b-popcount(g))return;
            pool[0].push_back({f,g,x});rankTotals+=bin[b-popcount(f|g)][free];return;
        }
        if(!free)return;
        U p=1ULL<<u,w=edges[x][u]&act;
        build(x,act^p,f|p,g,free-1);
        if(z<=free)build(x,act^p^w,f|w,g|p,free-z);
    }
    inline Word index(Word a)const{
        Word l=a&(Q-1U);return r1[l]+r2[(a>>L)*15+popcount(l)];
    }
    inline void hit(Word a){
        Word q=index(a);
        assert(q<number);
        auto v=++counter[q];
        if(v==t)qualified.push_back(a);
    }
    template<int K>inline void list(Word f,Word more){
        if constexpr(K==0)hit(f);else{
            while(more){
                Word h=more&-more;more-=h;
                list<K-1>(f|h,more);
            }
        }
    }
    void variants(Word f,Word more,int k){
        if(k==0){hit(f);return;}
        if(k==1)return list<1>(f,more);
        if(k==2)return list<2>(f,more);
        if(k==3)return list<3>(f,more);
        if(k==4)return list<4>(f,more);
        while(more){
            Word h=more&-more;more-=h;
            if(popcount(more)<k-1)break;
            variants(f|h,more,k-1);
        }
    }
    bool newFits(int a)const{
        for(int v:select){
            if(banned(a,v))return false;
            bool bad=false;
            together(a,v,[&](int q){
                bad|=bool(old[q]&~current);
                for(int p:select)if(q==p)bad=true;
            });
            if(bad)return false;
        }
        return true;
    }
    void got(){
        vector<int> baseSet;for(int i=0;i<b;i++)if(!(current>>i&1))baseSet.push_back(H[i]);
        baseSet.insert(baseSet.end(),select.begin(),select.end());
        must(int(baseSet.size())==b+extra);
        if(n<=40||admissible<100)must(!direct(baseSet));
        vector<uint8_t> forbidden(M);
        for(int x:baseSet){
            forbidden[x]=1;
            for(int i=1;i<=2;i++)line(padded[x][0],padded[x][i],[&](int q){forbidden[q]=1;});
            for(int y:baseSet)if(x<y)together(x,y,[&](int z){forbidden[z]=1;});
        }
        vector<int> free;
        for(int j=0;j<M;j++)if(!forbidden[j])free.push_back(j);
        admissible++;
        opportunities+=free.size();success+=!free.empty();
        if(minD&&!free.size())return;
        win<<d<<'\t'<<current<<'\t'<<t<<'\t'<<b-d<<'\t'<<free.size()<<'\t';
        for(int a:select)win<<a<<' ';
        win<<'\t';for(int a:free)win<<a<<' ';
        win<<'\t';for(int x:baseSet)win<<x<<' ';win<<'\n';
        ++recorded;
    }
    void extend(int i){
        ++recursions;
        if(int(select.size())==t){got();return;}
        for(;int(offer.size())-i>=t-int(select.size());i++)if(newFits(offer[i])){
            select.push_back(offer[i]);extend(i+1);select.pop_back();
        }
    }
    void finish(U prefix,int k,const vector<Term>& terms){
        number=bin[mbit][k];
        if(terms.empty()){hist[0]+=number;return;}
        if(k==0){
            hist.at(terms.size())++;
            if(int(terms.size())>=t){
                current=prefix;offer.clear();for(auto r:terms)offer.push_back(r.site);
                ++eligible;extend(0);
            }
            return;
        }
        counter.assign(number,0);
        qualified.clear();
        for(auto r:terms){
            Word f=Word(r.in&allLow),more=Word(allLow&~(r.in|r.out));
            int h=k-popcount(f);
            assert(h>=0&&h<=popcount(more));
            variants(f,more,h);
        }
        for(auto v:counter)hist[v]++;
        eligible+=qualified.size();
        for(Word f:qualified){
            current=prefix|f;offer.clear();
            for(auto r:terms)if((r.in&current)==r.in&&!(r.out&current))offer.push_back(r.site);
            must(offer.size()==counter[index(f)]);
            extend(0);
        }
    }
    void distribute(int i,int k,U prefix){
        if(k<0||k>b-i)return;
        auto& v=pool[i];
        if(v.empty()){hist[0]+=bin[b-i][k];return;}
        if(i==top||k==0){finish(prefix,k,v);return;}
        auto& w=pool[i+1];
        U p=1ULL<<(b-i-1),rest=p-1;
        for(int del=0;del<=1;del++){
            int cap=k-del,remain=b-i-1-cap;if(min(cap,remain)<0)continue;
            w.clear();
            for(auto r:v)if(!(p&(del?r.out:r.in))&&popcount(r.in&rest)<=cap&&popcount(r.out&rest)<=remain)w.push_back(r);
            distribute(i+1,cap,prefix|(del?p:0));
        }
    }
    void run(){
        for(d=base;d<=goal;d++){
            t=d+extra;
            eligible=recursions=rankTotals=admissible=success=opportunities=0;
            start=cpu();pool[0].clear();fill(hist.begin(),hist.end(),0);
            for(int x=0;x<M;x++)if(!old[x]&&popcount(force[x])<=d)
                build(x,mask^force[x],force[x],0,d-popcount(force[x]));
            subcubes=pool[0].size();
            cerr<<"d "<<d<<" cubes "<<subcubes<<" offers "<<rankTotals<<endl;
            distribute(0,d,0);
            U cnt=0,items=0,tally=0;
            for(int i=0;i<=M;i++){cnt+=hist[i];items+=hist[i]*i;if(i>=t)tally+=hist[i];}
            must(cnt==bin[b][d]&&items==rankTotals&&tally==eligible,"counter checksum");
            log<<d<<'\t'<<t<<'\t'<<bin[b][d]<<'\t'<<cnt<<'\t'<<subcubes<<'\t'<<rankTotals<<'\t'<<eligible<<'\t'<<recursions<<'\t'<<admissible<<'\t'<<success<<'\t'<<opportunities<<'\t'<<cpu()-start<<'\t';
            for(int i=0;i<=M;i++)if(hist[i])log<<i<<':'<<hist[i]<<' ';
            log<<endl;win.flush();must(bool(log)&&bool(win));
            cerr<<"done "<<d<<" useful "<<eligible<<" full "<<admissible<<" tail "<<success<<" cpu "<<cpu()-start<<endl;
        }
    }
};
int main(int argc,char**argv){
    try{must(argc==7);Shell a(stoi(argv[1]),argv[2],stoi(argv[3]),stoi(argv[4]),stoi(argv[5]),stoi(argv[6]));a.run();}
    catch(exception&e){cerr<<"error "<<e.what()<<endl;return 1;}
}
