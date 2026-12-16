// C4 orbit conflicts stored per unordered pair. Exact zero set identical
// for multiplicities, unique clauses and clauses without binary subclauses.
#pragma once
#include "incidence.hpp"
// Replace a diagonal orbit by the opposite pair on x=y.
// A pair of orbits conflicts when an old orbit blocks a new point,
// except when only the missing sides of the shortened orbit would obstruct.
// All diagonal options are mutually exclusive (four points on x=y).
struct Axle:State{
 vector<int> diagonal;
 vector<unsigned char> partial;
 void setupAxle(){
    must(n%2==0&&r==4&&model==3);
    partial.assign(M,0);
    for(int x=0;x<m;x++){int a=x*(m+1);partial[a]=1;diagonal.push_back(a);}
    for(auto& v:ban)v.clear();
    for(int a=0;a<M;a++)for(int j=partial[a]?2:1;j<=2;j++){
        line(padded[a][0],padded[a][j],[&](int b){
            if(b!=a){ban[a].push_back(b);ban[b].push_back(a);}
        });
    }
    for(auto &v:ban){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
    for(int a:diagonal)for(int b:diagonal)must(a==b||banned(a,b),"diagonal incompatibility");
 }
 vector<int> packed(const vector<int>& v)const{
    vector<int> u;u.reserve(v.size()*4);
    for(int a:v)for(int j=0;j<4;j+=1+partial[a])u.push_back(pt[a][j]);
    sort(u.begin(),u.end());return u;
 }

 int model;
 struct Row{uint32_t first,last;};
 vector<Row> links;
 vector<uint16_t> common;
 vector<int> rem;
 vector<uint8_t> blocked;
 double setup=0;
 Axle(int n,int r,U seed,int md):State(n,r,seed),model(md),blocked(M){
    double t=cpu();setupAxle();
    if(model!=0){
      must(M<=3400&&r==4&&model<=3&&model>0);
      links.resize(M*M);common.reserve(16*M*M);
      vector<int> seen(M,0);vector<uint8_t> incompatible;
      if(model==3){
        incompatible.resize(M*M,0);
        for(int a=0;a<M;a++)for(int b:ban[a])incompatible[a*M+b]=1;
      }
      for(int a=1;a<M;a++)for(int b=0;b<a;b++){
         int stamp=a*M+b;
         uint32_t from=uint32_t(common.size());
         if(model!=3||!incompatible[stamp])together(a,b,[&](int q){
           if(model>1){
              if(seen[q]==stamp)return;
              seen[q]=stamp;
              if(model==3&&(incompatible[a*M+q]||incompatible[b*M+q]))return;
           }
           common.push_back(q);
         });
         links[stamp]=links[b*M+a]={from,uint32_t(common.size())};
      }
    }
    setup=cpu()-t;
    cerr<<"model "<<model<<" M "<<M<<" ordered_clauses "<<common.size()<<" setup "<<setup<<endl;
 }
 template<int z> inline void move(int a){
    if(model==0){update<z>(a);return;}
    const auto* R=links.data()+M*a;
    auto* p=cost.data();
    for(int b:S)__builtin_prefetch(R+b,0,1);
    for(int q:ban[a])p[q]+=z;
    for(int b:S){
       Row f=R[b];
       for(auto j=f.first;j<f.last;j++)p[common[j]]+=z;
    }
 }
 void put(int a){
    assert(pos[a]<0&&!blocked[a]);energy+=cost[a];move<1>(a);pos[a]=int(S.size());S.push_back(a);++flips;
    cost[a]+=8192;
 }
 void take(int a){
    int i=pos[a];assert(i>=0&&!blocked[a]);cost[a]-=8192;energy-=cost[a];
    pos[S.back()]=i;S[i]=S.back();S.pop_back();pos[a]=-1;move<-1>(a);++flips;
    assert(energy>=0);
 }
 void lock(int a){assert(pos[a]<0&&!blocked[a]);blocked[a]=1;cost[a]+=4096;rem.push_back(a);}
 void unlock(int a){assert(pos[a]<0&&blocked[a]);blocked[a]=0;cost[a]-=4096;}
 void release(){for(int a:rem)unlock(a);rem.clear();}
 int damage(int a)const{return cost[a]-8192;}
 void loadv(const vector<int>& init){
    fill(cost.begin(),cost.end(),0);fill(pos.begin(),pos.end(),-1);fill(blocked.begin(),blocked.end(),0);S.clear();rem.clear();energy=0;
    for(int a:init)put(a);
 }
 void test(){
    release();auto v=S;auto c=cost;int e=energy;
    reverse(v.begin(),v.end());loadv(v);must(c==cost&&e==energy,"asymmetric incident clauses");
    Geometry geo(n,1);must((geo.direct(packed(v))==0)==(e==0),"assert energy");
    reverse(v.begin(),v.end());loadv(v);
 }
 int cheapest(int& least,int excite=0){
    int16_t lo=32000;
    const auto *p=cost.data();
    for(int i=0;i<M;++i)lo=min(lo,p[i]);
    least=lo;
    must(lo>=0&&lo<4096);
    int x=pick(M);
    if(excite&&lo&&freq(excite))++lo;
    for(int i=x;i<M;i++)if(p[i]==lo)return i;
    for(int i=0;i<x;i++)if(p[i]==lo)return i;
    must(lo>least);
    for(int i=x;i<M;i++)if(p[i]==least)return i;
    for(int i=0;i<x;i++)if(p[i]==least)return i;
    throw runtime_error("no proposal");
 }
 // uniform random choice in minimal cost bucket
 vector<int> buf;
 int uniformLower(int bump=0){
    const auto *p=cost.data();int16_t lo=32000;
    for(int i=0;i<M;i++)lo=min(lo,p[i]);
    must(lo>=0&&lo<4096);
    if(buf.empty())buf.resize(M);
    int b=lo>0&&bump&&freq(bump);
    for(;b>=0;--b){
       int v=lo+b,k=0;
       for(int i=0;i<M;i++){buf[k]=i;k+=p[i]==v;}
       if(k)return buf[pick(k)];
    }
    throw runtime_error("no candidate");
 }
 void keep(Archive& out,long long tick){
    if(!energy){out.valid(S,tick);return;}
    int k=int(S.size()-1)*r;if(k<out.keep&&k<=out.maxK)return;
    for(int x:S)if(damage(x)==energy){
       vector<int> v;for(int y:S)if(y!=x)v.push_back(y);
       out.valid(v,tick,1);
    }
 }
};
