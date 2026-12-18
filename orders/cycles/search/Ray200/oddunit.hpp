// Teacher/AI research batch 17. Odd and even C4 squares. Odd centre omitted. Site id = x*n+y.
// Binary conflicts have unit cost. Distinct-orbit collinear triples are counted
// per orbit under rotation. cost=0 iff valid. No dependence on search.cpp.
#pragma once
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <ctime>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <tuple>
#include <vector>
#include <stdexcept>
using namespace std;
static inline void must(bool v,const char* s="invariant"){if(!v)throw runtime_error(s);}
static inline double cpu(){return double(clock())/CLOCKS_PER_SEC;}
using U=uint64_t;
struct RNG{
 U state;
 explicit RNG(U s):state(s){}
 uint32_t next(){U z=(state+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return uint32_t((z^(z>>31))>>32);}
 int pick(int n){assert(n>0);return int((U(next())*n)>>32);}
 bool freq(int numerator,int denominator=10000){return pick(denominator)<numerator;}
 template<class Vec>void shuffle(Vec& v){for(int i=(int)v.size()-1;i>0;--i)swap(v[i],v[pick(i+1)]);}
};
// One ray in representative coordinates is chosen before the search.
 // Its orbits retain only points 0 and 2. The quotient still names all
 // four sites for incidence checks. At most one shortened orbit can occur:
 // the retained pairs would lie on the same line through the centre.
 inline int ray=1;
struct Geometry{
 bool light(int a)const{
    if(r!=4)return false;
    int x=a/(n-m),y=a%(n-m);
    if(ray==1)return x==y;
    if(ray==2)return (n&1)&&y==m;
    return 3*(n-1-2*x)==n-1-2*y;
 }
 int n,r,m,N,M,w,O;
 vector<array<int,4>> pt,padded;
 vector<int> group,raw,delta,site;
 vector<vector<int>> ban;
 Geometry(int nn,int rr):n(nn),r(rr),m(n/2),N(n*n),M(N/r),w(2*n-1),O((n-1)*(w+1)),pt(M),padded(M),group(N,-1),raw(O+1,-1),delta(2*O+1),site(N),ban(M){
   must((n%2==0||r==4||r==1)&&n>=4&&n<=200&&(r==1||r==2||r==4));
   for(int i=1-n;i<n;i++)for(int j=1-n;j<n;j++)if(i||j){int p=i*w+j;delta[O+p]=p/gcd(i,j);}
   for(int a=0;a<M;a++){
     int w0=(r==4?n-m:n);int x=a/w0,y=a%w0;
     for(int i=0;i<r;i++){
       int s=x*n+y,d=x*w+y;must(group[s]<0);
       site[s]=d;group[s]=raw[d]=a;pt[a][i]=s;padded[a][i]=d;
       int t=x;x=r==4?n-1-y:n-1-x;y=r==4?t:n-1-y;
     }
   }
   if(n%2&&r==4){
     // This special value permits a ray to pass through the missing centre.
     must(group[m*n+m]==-1);raw[m*w+m]=-2;
     for(int i=0;i<N;i++)if(i!=m*n+m)must(group[i]>=0);
   }
   for(int a=0;a<M;a++)for(int i=1;i<=r/2;i++){
     if(i==1&&light(a))continue;
     line(padded[a][0],padded[a][i],[&](int b){
       if(a!=b){ban[a].push_back(b);ban[b].push_back(a);}
     });
   }
   for(auto& v:ban){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
 }
 template<class F>inline void line(int a,int b,F f)const{
   int d=delta[O+b-a];
   for(int q=a-d;unsigned(q)<=unsigned(O)&&raw[q]!=-1;q-=d)if(raw[q]>=0)f(raw[q]);
   for(int q=a+d;q!=b;q+=d)if(raw[q]>=0)f(raw[q]);
   for(int q=b+d;unsigned(q)<=unsigned(O)&&raw[q]!=-1;q+=d)if(raw[q]>=0)f(raw[q]);
 }
 template<class F>inline void together(int a,int b,F f)const{
   for(int j=0;j<r;j++)line(padded[a][0],padded[b][j],[&](int q){if(q!=a&&q!=b)f(q);});
 }
 bool banned(int a,int b)const{return binary_search(ban[a].begin(),ban[a].end(),b);}
 vector<int> load(const string& file)const{
   vector<int> v;if(file=="empty")return v;
   int n0,k,x,y;ifstream f(file);must(bool(f>>n0>>k)&&n==n0&&k<=2*n&&k>0,"header");
   vector<uint8_t> cnt(M,0),seen(N,0);
   for(int i=0;i<k;i++){
      must(bool(f>>x>>y)&&0<=x&&x<n&&0<=y&&y<n&&!seen[x*n+y]++,"invalid input");
      int a=group[x*n+y];must(a>=0,"centre omitted");if(!cnt[a]++)v.push_back(a);
   }
   string t;must(!(f>>t));for(int a:v)must(cnt[a]==r,"input symmetry");return v;
 }
 vector<int> expand(const vector<int>& v)const{
   vector<int> p;p.reserve(v.size()*r);
   for(int a:v)for(int j=0;j<r;j++)if(!(j&1)||!light(a))p.push_back(pt[a][j]);
   sort(p.begin(),p.end());return p;
 }
 void write(ostream& f,const vector<int>& v)const{
   auto p=expand(v);f<<n<<' '<<p.size()<<'\n';
   for(int a:p)f<<a/n<<' '<<a%n<<'\n';
 }
 int direct(const vector<int>& v)const{
   auto p=expand(v);int ans=0;must(adjacent_find(p.begin(),p.end())==p.end());
   for(int a:p)must(a>=0&&a<N);
   for(int i=0;i<(int)p.size();i++)for(int j=0;j<i;j++){
     int x=p[i]/n,y=p[i]%n,u=p[j]/n-x,t=p[j]%n-y;
     for(int k=0;k<j;k++)ans+=(p[k]%n-y)*u==(p[k]/n-x)*t;
   }
   return ans;
 }
};
struct State:Geometry,RNG{
 vector<int> S,pos;
 vector<int16_t> cost;
 int energy=0;
 long long flips=0;
 State(int n,int r,U seed):Geometry(n,r),RNG(seed),pos(M,-1),cost(M){S.reserve(2*n/r+1);}
 template<int z>inline void update(int a){
    for(int x:ban[a])cost[x]+=z;
    for(int b:S)together(a,b,[&](int q){cost[q]+=z;});
 }
 void add(int a){
    assert(pos[a]<0);energy+=cost[a];update<1>(a);pos[a]=int(S.size());S.push_back(a);flips++;
 }
 void del(int a){
    int i=pos[a];assert(i>=0);energy-=cost[a];pos[S.back()]=i;S[i]=S.back();S.pop_back();pos[a]=-1;update<-1>(a);flips++;
    assert(energy>=0);
 }
 void reset(const vector<int>& initial){
    S.clear();fill(cost.begin(),cost.end(),0);fill(pos.begin(),pos.end(),-1);energy=0;
    for(int a:initial)add(a);
 }
 void validate(){
    int e=energy;
    auto v=S;auto q=cost;
    reverse(v.begin(),v.end());reset(v);must(q==cost&&e==energy,"incremental check");
    must((direct(S)==0)==(energy==0),"energy check");
    reverse(v.begin(),v.end());reset(v);
 }
};
struct Archive{
 Geometry& g;
 int keep,maxK=0;
 long long multi=0,nhit=0;
 ofstream hits,progress,nears;
 vector<int> best;
 map<int,int> low;
 map<int,long long> counts;
 set<vector<int>> seen;
 double t0=cpu();
 bool report;
 Archive(Geometry& geom,int threshold,bool output=true):g(geom),keep(threshold),report(output){
    if(!report)return;
    hits.open("hits.txt");progress.open("trace.tsv");nears.open("near.tsv");must(hits&&progress&&nears);
    progress<<"step\tcpu\tevent\tk\tscore\ttriples\tdetail\n";
    nears<<"step\tcpu\tk\tscore\ttriples\tsite_ids\n";
 }
 void valid(const vector<int>& v,long long step,int code=0){
    int k=int(v.size())*g.r;if(k<=maxK&&k<keep)return;
    bool improve=k>maxK;
    if(improve){
       must(!g.direct(v),"illegal purported best");
       maxK=k;best=v;
       if(report){progress<<step<<'\t'<<cpu()-t0<<"\tbest\t"<<k<<"\t0\t0\t"<<code<<endl;
          cerr<<"best "<<k<<" at "<<step<<" cpu "<<cpu()-t0<<" code "<<code<<endl;}
    }
    if(k<keep)return;
    multi++;
    vector<int> a(v);sort(a.begin(),a.end());
    if(!seen.insert(a).second)return;
    ++nhit;counts[k]++;
    if(report){
       hits<<step<<' '<<cpu()-t0<<" 0 "<<k;
       for(int s:g.expand(v))hits<<' '<<s;
       hits<<'\n';if(improve||(nhit&127)==0)hits.flush();
    }
 }
 void near(const State& a,long long step){
    int k=int(a.expand(a.S).size()),e=a.energy;if(k<keep||!e)return;
    auto it=low.find(k);if(it!=low.end()&&it->second<=e)return;
    low[k]=e;
    if(report){
       int t=a.direct(a.S);must(t>0,"positive score with legal board");
       nears<<step<<'\t'<<cpu()-t0<<'\t'<<k<<'\t'<<e<<'\t'<<t;
       for(int s:a.expand(a.S))nears<<'\t'<<s;
       nears<<endl;
       progress<<step<<'\t'<<cpu()-t0<<"\tnear\t"<<k<<'\t'<<e<<'\t'<<t<<"\t-\n"<<flush;
    }
 }
 void harvest(const State& a,long long step){
    if(!a.energy){valid(a.S,step);return;}
    int k=int(a.S.size()-1)*g.r;
    if(k<keep&&k<=maxK)return;
    for(int x:a.S)if(a.cost[x]==a.energy){
       vector<int> v;v.reserve(a.S.size()-1);
       for(int y:a.S)if(y!=x)v.push_back(y);
       valid(v,step,1);
    }
 }
 void finish(long long step,long long flips){
    must(!best.empty()&&!g.direct(best),"no output");if(!report)return;
    ofstream out("out.txt");g.write(out,best);out.close();hits.flush();
    progress<<step<<'\t'<<cpu()-t0<<"\tend\t"<<maxK<<"\t0\t0\t"<<nhit<<endl;
    cerr<<"end steps "<<step<<" flips "<<flips<<" best "<<maxK<<" cpu "<<cpu()-t0<<" candidates "<<multi<<" unique "<<nhit;
    for(auto [k,c]:counts)cerr<<" n"<<k<<' '<<c;
    cerr<<endl;
    must(hits&&progress&&nears&&out);
 }
};
