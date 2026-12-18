// C4 incidence with one freely chosen opposite pair. energy is the full objective.
#pragma once
#include "oddunit.hpp"
struct Dense:State{
 int model;
 // Full four-point groups form a base. At most one of them may
 // shrink to a pair of opposite corners. The choice is not fixed in advance.
 vector<vector<int>> removable,reverseAdj;
 vector<int16_t> relief,prepared;
 int maxRelief() const{
    int x=0;for(int a:S)x=max(x,int(relief[a]));return x;
 }
 int editEnergy()const{return energy-maxRelief();}
 // prepared[p] gives the exact CHANGE in the reduced objective
 // when adding p. Return the old maximum saving. Maxima are
 // attained either by p itself or by one of today's maximizers.
 int forecast(){
    const int16_t h=int16_t(maxRelief());
    for(int a=0;a<M;a++)prepared[a]=int16_t(cost[a]-max(0,int(relief[a]-h)));
    for(int a:S)if(relief[a]==h)for(int b:removable[a])
        prepared[b]=min(prepared[b],int16_t(cost[b]-1));
    return h;
 }
 void prepareCuts(){
    relief.assign(M,0);prepared.resize(M);removable.resize(M);reverseAdj.resize(M);
    vector<vector<int>> adj(M),opp(M);
    // Retaining corners 0 and 2 of A eliminates precisely the adjacent
    // pair constraint outgoing from A, unless another reason remains.
    for(int a=0;a<M;a++){
       line(padded[a][0],padded[a][1],[&](int b){if(a!=b)adj[a].push_back(b);});
       line(padded[a][0],padded[a][2],[&](int b){if(a!=b)opp[a].push_back(b);});
       sort(adj[a].begin(),adj[a].end());sort(opp[a].begin(),opp[a].end());
    }
    auto has=[](const vector<int>& v,int x){return binary_search(v.begin(),v.end(),x);};
    for(int a=0;a<M;a++)for(int b:ban[a]){
       bool ab=has(adj[a],b),ba=has(adj[b],a),fixed=has(opp[a],b)||has(opp[b],a);
       must(ab||ba||fixed);
       if(fixed||(ab&&ba)){
          // Only these pairs make a triple constraint redundant in every choice of the exceptional group.
          incompatible[a*stride+(b>>6)]|=uint64_t(1)<<(b&63);
       }else if(ab){
          removable[a].push_back(b);reverseAdj[b].push_back(a);
       }
    }
 }
 struct Row{uint32_t first,last;};
 // Each unordered pair has a stable key. Store just the rows that were used.
 // A row consists of a count and that many third-orbit IDs. Index zero is null.
 // Rebuilding a row changes no random-generator state and never depends on S.
 vector<uint32_t> rowOffset;
 vector<uint16_t> common;
 vector<uint64_t> incompatible,seen;
 uint64_t generation=0,calls=0,flushes=0;
 int stride=0;
 vector<int> rem;
 vector<uint8_t> blocked;
 double setup=0;
 #ifndef ROW_CAP
 #define ROW_CAP (256u<<20)
 #endif
 static constexpr uint32_t capacity=ROW_CAP;
 inline bool pairban(int a,int b)const{
    return (incompatible[a*stride+(b>>6)]>>(b&63))&1u;
 }
 Dense(int n,int r,U seed,int md):State(n,r,seed),model(md),blocked(M){
    double t=cpu();
    must(M<=10000&&r==4&&model==3&&capacity>=2048);
    stride=(M+63)/64;
    incompatible.resize(M*stride);
    prepareCuts();
    seen.resize(M);rowOffset.resize(M*(M-1)/2);
    common.reserve(capacity);common.push_back(0);
    setup=cpu()-t;
    cerr<<"lazily cached C4 pairs "<<M<<" space "<<capacity<<" setup "<<setup<<endl;
 }
 ~Dense(){cerr<<"row calls "<<calls<<" cache loads "<<generation<<" flushes "<<flushes<<" last entries "<<common.size()<<endl;}
 inline Row rowFor(int a,int b){
    ++calls;
    if(a==b||pairban(a,b))return {0,0};
    if(a<b)std::swap(a,b);
    const int k=a*(a-1)/2+b;
    uint32_t r0=rowOffset[k];
    if(!r0){
      if(common.size()+1+4*n>capacity){fill(rowOffset.begin(),rowOffset.end(),0);common.resize(1);++flushes;}
      r0=uint32_t(common.size());rowOffset[k]=r0;common.push_back(0);++generation;
      together(a,b,[&](int q){
         if(seen[q]==generation)return;
         seen[q]=generation;
         if(!pairban(a,q)&&!pairban(b,q))common.push_back(uint16_t(q));
      });
      const auto count=common.size()-r0-1;
      must(count<=size_t(4*n)&&common.size()<=capacity,"row");
      common[r0]=uint16_t(count);
    }
    return {r0+1,r0+1+common[r0]};
 }
 template<int z> inline void move(int a){
    auto* p=cost.data();
    for(int q:ban[a])p[q]+=z;
    for(int q:reverseAdj[a])relief[q]+=z;
    for(int b:S){
       Row f=rowFor(a,b);
       for(auto j=f.first;j<f.last;j++)p[common[j]]+=z;
    }
 }
 void put(int a){
    assert(pos[a]<0&&!blocked[a]);energy+=cost[a];move<1>(a);pos[a]=int(S.size());S.push_back(a);++flips;
    cost[a]+=16384;
 }
 void take(int a){
    int i=pos[a];assert(i>=0&&!blocked[a]);cost[a]-=16384;energy-=cost[a];
    pos[S.back()]=i;S[i]=S.back();S.pop_back();pos[a]=-1;move<-1>(a);++flips;
    assert(energy>=0);
 }
 void lock(int a){assert(pos[a]<0&&!blocked[a]);blocked[a]=1;cost[a]+=8192;rem.push_back(a);}
 void unlock(int a){assert(pos[a]<0&&blocked[a]);blocked[a]=0;cost[a]-=8192;}
 void release(){for(int a:rem)unlock(a);rem.clear();}
 int damage(int a)const{return cost[a]-16384;}
 void loadv(const vector<int>& init){
    fill(relief.begin(),relief.end(),0);fill(cost.begin(),cost.end(),0);fill(pos.begin(),pos.end(),-1);fill(blocked.begin(),blocked.end(),0);S.clear();rem.clear();energy=0;
    for(int a:init)put(a);
 }
 void test(){
    release();auto v=S;auto c=cost;auto r0=relief;int e=energy;
    reverse(v.begin(),v.end());loadv(v);must(c==cost&&e==energy&&r0==relief,"asymmetric incident clauses");
    must((direct(v)==0)==(e==0),"assert energy");
    reverse(v.begin(),v.end());loadv(v);
 }
 int cheapest(int& least,int excite=0){
    int16_t lo=32000;
    const auto *p=cost.data();
    for(int i=0;i<M;++i)lo=min(lo,p[i]);
    least=lo;
    must(lo>=0&&lo<8192);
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
    must(lo>=0&&lo<8192);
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
