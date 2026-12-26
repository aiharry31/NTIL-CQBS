// Extension for k=13, from the same relaxed masks. Use 9 words, not 12.
// Exact necessary conditions only: counts of possible labels, possible smallest/largest
// labels and a greedy hitting set for the surviving triples. Ties largest label first.
#include <cassert>
#include <algorithm>
#include <array>
#include <bit>
#include <sstream>
#include <fstream>
#include <filesystem>
#include <random>
#include <string>
using namespace std;
#define main hex_legacy
#include "hex.cpp"
#undef main
using Clock=chrono::steady_clock;
double now(){return chrono::duration<double>(Clock::now().time_since_epoch()).count();}
struct N9{
    L a[9]{};
    void load(const M&w){copy_n(w.w.begin(),9,a);for(int t=9;t<W;t++)assert(w.w[t]==0);}
    int count(const N9&b)const{
        int z=0;
        #pragma clang loop unroll(full)
        for(int j=0;j<9;j++)z+=popcount(a[j]&b.a[j]);
        return z;
    }
    void diff(const N9&b){
        #pragma clang loop unroll(full)
        for(int j=0;j<9;j++)a[j]&=~b.a[j];
    }
    bool has(int i)const{return (a[i/64]>>(i%64))&1;}
    int total()const{int z=0;for(auto b:a)z+=popcount(b);return z;}
};
struct Fast:Search{
    N9 share[49],pairs[576],avail;
    vector<N9>tr;
    L lookup[72][256]{},first[72][256]{},last[72][256]{};
    int need,flags;
    bool reverse;

    long long no_labels=0,no_c=0,no_a=0,no_cover=0;
    double until;
    Fast(int k,int m,int opt):Search(49,m),tr(576*576),need(k),flags(opt),reverse(opt&1){
        assert(n==576);
        for(int i=0;i<49;i++)share[i].load(meet[i]);
        for(int i=0;i<n;i++)pairs[i].load(ban[i]);
        for(int i=0;i<n*n;i++)tr[i].load(third[i]);
        avail.load(all);
        for(int j=0;j<72;j++)for(unsigned x=1;x<256;x++){
            auto&y=o[8*j+countr_zero(x)];
            lookup[j][x]=lookup[j][x&(x-1)]|y.mask;
            first[j][x]=first[j][x&(x-1)]|(1ULL<<(y.a-1));
            last[j][x]=last[j][x&(x-1)]|(1ULL<<(y.a+y.b-1));
        }
    }
    inline L aggr(const N9&v,const L table[72][256])const{
        L z=0;
        for(int j=0;j<9;j++){
            L q=v.a[j];
            while(q){int b=countr_zero(q)&~7;z|=table[8*j+(b>>3)][(q>>b)&255];q&=~(255ULL<<b);}
        }
        return z;
    }
    inline int pivot(const N9&v,L labels)const{
        int b=-1,l=999;
        for(L t=labels;t;){
            int x=reverse?63-countl_zero(t):countr_zero(t);
            t^=1ULL<<x;
            int f=share[x].count(v);assert(f);
            if(f<l){l=f;b=x;if(f==1)break;}
        }
        return b;
    }
    inline int cover(const N9&v,L labels,int t){
        // Remove all edges containing the most frequent available label. The
        // labels actually chosen cover all edges if the process empties the mask.
        N9 w=v;
        for(int j=0;j<t;j++){
            if(w.total()<t-j)return j;
            int b=-1,hi=0;
            for(L z=labels;z;z&=z-1){
                int i=countr_zero(z),u=w.count(share[i]);
                if(u>hi){b=i;hi=u;}
            }
            assert(b>=0);w.diff(share[b]);labels^=1ULL<<b;
        }
        return t;
    }
    bool screen(const N9&v,L&labels,int d){
        int t=need-d;
        if(flags&2){
            L coverable=aggr(v,lookup);assert((labels&coverable)==coverable);labels=coverable;
        }else{
            L z=0;for(L x=labels;x;x&=x-1)if(share[countr_zero(x)].count(v))z|=x&(-x);
            labels=z;
        }
        if(popcount(labels)<3*t){no_labels++;return false;}
        if(d>=5&&flags&4){
            if(popcount(aggr(v,first))<t){no_a++;return false;}
            if(popcount(aggr(v,last))<t){no_c++;return false;}
        }
        if(d>=5&&(flags&8)&&v.total()<=t*2&&cover(v,labels,t)<t){no_cover++;return false;}
        return true;
    }
    template<bool sampling=false> long double visit2(const N9&v,L labels,int d,mt19937_64*gen=nullptr){
        steps++;level[d]++;
        if(d==need){
            if(!sampling){cout<<"PACK";for(int i=0;i<d;i++)cout<<" "<<o[path[i]].a<<","<<o[path[i]].b;cout<<endl;}
            return 1;
        }
        if(!sampling&&(steps&262143)==0&&now()>until){stop=true;return 1;}
        if(!screen(v,labels,d))return 1;
        int b=pivot(v,labels);
        assert(b>=0);int skip=popcount(labels)>3*(need-d);
        int w=1,q=0;
        if(sampling){w=share[b].count(v)+skip;q=(*gen)()%w;}
        long double mass=1;
        for(int j=0;j<9;j++)for(L t=v.a[j]&share[b].a[j];t;t&=t-1){
            if(sampling&&q-->0)continue;
            int x=j*64+countr_zero(t);assert((labels&o[x].mask)==o[x].mask);
            path[d]=x;
            N9 h=v;h.diff(pairs[x]);
            for(int z=0;z<d;z++)h.diff(tr[n*x+path[z]]);
            mass+=w*visit2<sampling>(h,labels^o[x].mask,d+1,gen);
            if(hit||stop||sampling)return mass;
        }
        if(skip){N9 h=v;h.diff(share[b]);mass+=w*visit2<sampling>(h,labels^(1ULL<<b),d,gen);}
        return mass;
    }
    struct Job {N9 v;L labels;array<int,3> picks;int d;};
    vector<Job> todos;
    void split(const N9&v,L labels,int d,int depth){
        if(d==depth){
            Job z={v,labels,{},d};
            copy_n(path,d,z.picks.begin());todos.push_back(z);return;
        }
        if(!screen(v,labels,d))return;
        int b=pivot(v,labels);
        for(int j=0;j<9;j++)for(L t=v.a[j]&share[b].a[j];t;t&=t-1){
            int x=j*64+countr_zero(t);path[d]=x;
            N9 h=v;h.diff(pairs[x]);for(int z=0;z<d;z++)h.diff(tr[n*x+path[z]]);
            split(h,labels^o[x].mask,d+1,depth);
        }
        if(popcount(labels)>3*(need-d)){N9 h=v;h.diff(share[b]);split(h,labels^(1ULL<<b),d,depth);}
    }
};
int main(int ac,char**av){
    double t0=now();assert(ac==9);
    int k=stoi(av[1]),m=stoi(av[2]),opt=stoi(av[3]),depth=stoi(av[4]),lo=stoi(av[5]),hi=stoi(av[6]),sec=stoi(av[7]);
    assert(depth>=0&&depth<=3&&12<=k&&k<=16&&sec>=0&&sec<=255);
    auto f=make_unique<Fast>(k,m,opt);
    f->until=t0+sec;
    constexpr L L49=(1ULL<<49)-1;
    if(lo<0){
        mt19937_64 gen(541552);
        long double u=0,v=0;
        for(int i=0;i<hi;i++){long double z=f->visit2<true>(f->avail,L49,0,&gen);u+=z;v+=z*z;}
        cout<<"cost "<<k<<" "<<m<<" "<<opt<<" "<<double(u/hi)<<" err "<<double(sqrt(v/(u*u)-1.L/hi))<<" "<<now()-t0<<endl;
        return 0;
    }
    f->split(f->avail,L49,0,depth);
    int nt=f->todos.size();
    cout<<"TASKS "<<nt<<" "<<k<<" "<<m<<" "<<opt<<" "<<depth<<endl;
    int j=lo;
    for(;j<min(hi,nt);j++){
        if(sec&&(now()>=f->until||filesystem::exists(av[8])))break;
        auto&t=f->todos[j];double t1=now();f->steps=0;
        copy_n(t.picks.begin(),depth,f->path);
        if(sec)f->visit2(t.v,t.labels,t.d);
        cout<<"job "<<j<<" "<<t.picks[0]<<" "<<t.picks[1]<<" "<<t.picks[2]<<" "<<t.labels<<" "<<f->steps<<" "<<(f->hit?"YES":f->stop?"LIMIT":sec?"DONE":"LIST")<<" "<<now()-t1<<endl;
        if(f->hit)return 10;
        if(f->stop)break;
    }
    cout<<"END "<<j<<" dropped "<<f->no_labels<<" "<<f->no_a<<" "<<f->no_c<<" "<<f->no_cover<<" elapsed "<<now()-t0<<endl;
}
