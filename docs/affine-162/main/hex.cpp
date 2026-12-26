// Affine hexagonal group on (x,y,z), x+y+z=0. No field reduction.
// Loose packing: reject equal abs labels, differences, centre rays, and
// collinearity between three different generic orbits. Ignore soft chords.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using L=uint64_t;
using V=pair<int,int>;
constexpr int W=12,MAX=64,OFF=65,SPAN=2*OFF+1;
struct M {
    array<L,W>w{};
    void set(int i){w[i>>6]|=1ULL<<(i&63);}
    bool has(int i)const{return (w[i>>6]>>(i&63))&1;}
    int size()const{int r=0;for(L t:w)r+=popcount(t);return r;}
    int count(M const&b)const{int n=0;for(int i=0;i<W;i++)n+=popcount(w[i]&b.w[i]);return n;}
    void cut(M const&b){for(int i=0;i<W;i++)w[i]&=~b.w[i];}
    vector<int> get(int k=-1)const{
        vector<int> v;if(k>0)v.reserve(k);
        for(int j=0;j<W;j++){for(L b=w[j];b;b&=b-1)v.push_back(64*j+countr_zero(b));}
        return v;
    }
};
struct Orbit {
    int a,b;L mask=0;array<int,3>dif;vector<V> p;
    Orbit(int x,int y): a(x),b(y){
        int c=a+b;
        mask=(1ULL<<(a-1))|(1ULL<<(b-1))|(1ULL<<(c-1));
        dif={b-a,c+a,c+b};
        array<int,3> t={-c,a,b};
        do for(int s:{-1,1})p.push_back({t[0]*s,t[1]*s});while(next_permutation(t.begin(),t.end()));
        assert(p.size()==12);
    }
    bool bad(const Orbit&v)const{
        if(mask&v.mask||a*v.b==b*v.a)return true;
        for(int u:dif)for(int t:v.dif)if(u==t)return true;
        return false;
    }
};
struct Search {
    int r,n,style; vector<Orbit> o;
    int id[SPAN][SPAN];
    vector<M> ban,third;
    M all,meet[64];
    uint64_t steps=0,limit=0,level[64]{};
    int path[32]{};
    bool hit=false,stop=false;
    Search(int R,int mode):r(R),style(mode){
        assert(r>4&&r<56);
        for(auto&t:id)fill_n(t,SPAN,-1);
        for(int a=1;a<r;a++)for(int b=a+1;a+b<=r;b++){
            int i=int(o.size());assert(i<64*W);
            all.set(i);o.emplace_back(a,b);
            for(auto[x,y]:o[i].p){
                assert(id[x+OFF][y+OFF]<0);
                id[x+OFF][y+OFF]=i;
            }
            for(auto h:{a,b,a+b})meet[h-1].set(i);
        }
        n=int(o.size());
        ban.resize(n);third.resize(n*n);
        for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(o[i].bad(o[j]))ban[i].set(j);
        auto line=[&](V a,V b,auto f){
            auto[x,y]=a;auto[u,v]=b;int p=u-x,q=v-y,g=gcd(p,q);assert(g);
            p/=g;q/=g;
            for(int s:{-1,1})for(int t=x+s*p,z=y+s*q;abs(t)<=r&&abs(z)<=r;t+=s*p,z+=s*q){
                int k=id[t+OFF][z+OFF];if(k>=0)f(k);
            }
        };
        if(style>0)for(int i=0;i<n;i++)for(int a=1;a<12;a++)
            line(o[i].p[0],o[i].p[a],[&](int j){if(j!=i){ban[i].set(j);ban[j].set(i);}});
        for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(!ban[i].has(j)){
            for(auto b:o[j].p)line(o[i].p[0],b,[&](int k){
                if(!ban[i].has(k)&&!ban[j].has(k)){third[i*n+j].set(k);third[j*n+i].set(k);}
            });
        }
        long long a=0,b=0;
        for(auto&w:ban)a+=w.size();
        for(auto&w:third)b+=w.size();
        cout<<"radius "<<r<<" mode "<<style<<" orbits "<<n<<" pairs "<<a<<" triples "<<b<<endl;
        for(int i=0;i<n;i++)for(int j=0;j<i;j++)for(int k:third[i*n+j].get())
            assert(third[i*n+k].has(j)&&third[j*n+k].has(i));
    }
    void visit(M const&v,L labels,int skips,int d,int target){
        steps++;level[d]++;
        if(d==target){
            hit=true;cout<<"PACK";
            for(int i=0;i<d;i++)cout<<" "<<o[path[i]].a<<","<<o[path[i]].b;
            cout<<endl;return;
        }
        if(limit&&steps>=limit){stop=true;return;}
        assert(popcount(labels)==3*(target-d)+skips);
        int b=-1,low=n+1;
        for(L t=labels;t;t&=t-1){
            int x=countr_zero(t),f=meet[x].count(v);
            if(!f){
                labels^=1ULL<<x;
                if(--skips<0)return;
            }else if(f<low){b=x;low=f;}
        }
        assert(b>=0);
        for(int j=0;j<W;j++)for(L t=v.w[j]&meet[b].w[j];t;t&=t-1){
            int x=64*j+countr_zero(t);
            assert((o[x].mask&labels)==o[x].mask);
            path[d]=x;
            M h=v;h.cut(ban[x]);
            for(int q=0;q<d;q++)h.cut(third[n*x+path[q]]);
            visit(h,labels^o[x].mask,skips,d+1,target);
            if(hit||stop)return;
        }
        if(skips){M h=v;h.cut(meet[b]);visit(h,labels^(1ULL<<b),skips-1,d,target);}
    }
};
int main(int ac,char**av){
    assert(ac==5);
    int r=atoi(av[1]),mode=atoi(av[2]),k=atoi(av[3]);assert(k>0&&3*k<=r);
    Search a(r,mode);a.limit=stoull(av[4]);
    a.visit(a.all,(1ULL<<r)-1,r-3*k,0,k);
    cout<<"target "<<k<<" "<<(a.hit?"YES":a.stop?"LIMIT":"NO")<<" nodes "<<a.steps<<" depth";
    for(int x=0;x<=k;x++)cout<<" "<<a.level[x];
    cout<<endl;
}
