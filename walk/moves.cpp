// A fixed host of quarter-turn orbits. A move changes the set of missing
// old orbits. Empty positions for refilling must all come from outside the
// starting host. Score the largest *simultaneous* legal refill, not just
// the number of orbits acceptable in isolation. No random seed is used.
#include <iostream>
#include <vector>
#include <array>
#include <cstdint>
#include <algorithm>
#include <bit>
#include <numeric>
#include <set>
#include <unordered_map>
#include <stdexcept>
#include <string>
#include <tuple>
using namespace std;
using U=uint64_t;
using V=__uint128_t;
constexpr int N=100,M=2500,K=128;
constexpr U impossible=U(1)<<60;
static void require(bool ok){if(!ok)throw runtime_error("inconsistent input or capacity exceeded");}
static int lo(V x){return U(x)?countr_zero(U(x)):64+countr_zero(U(x>>64));}
static int pop(V x){return popcount(U(x))+popcount(U(x>>64));}
static int x(int p){return p/N;}
static int y(int p){return p%N;}
static int R(int p){return (99-y(p))*N+x(p);}
static int rep(int i){return (i/50)*N+i%50;}
static int orb(int p){
  for(int r=0;r<4;++r,p=R(p))if(x(p)<50 && y(p)<50)return x(p)*50+y(p);
  throw runtime_error("no representative");
}
static bool col(int p,int q,int r){
  return (x(q)-x(p))*(y(r)-y(p))==(y(q)-y(p))*(x(r)-x(p));
}
struct Needs{U mandatory=0;vector<U> hit;bool ok(U del) const{
  if((mandatory&~del)!=0)return false;
  for(U e:hit)if(!(e&del))return false;
  return true;
}};
struct Interaction{U del=0; vector<int>third;};
struct Score{int k=0;U multiplicity=0,edges=0;int count=0;
#ifdef COUNT_FIRST
  auto key()const{return tuple{count,edges};}
#else
  auto key()const{return tuple{k,multiplicity,edges,count};}
#endif
};
struct Host{
  array<U,M> old{};
  vector<int> label,external;
  array<Needs,M> need{};
  U all=0;
  unordered_map<int,Interaction> pairs;
  unordered_map<U,Score> known;
  V adj[K],tri[K][K];
  int mapid[M],prefix[K+1];
  vector<int> a,best;
  U nodes=0;
  void build(){
    int n,m;require(bool(cin>>n>>m)&&n==N&&(m==188||m==192));
    vector<int>grid;set<int>ids;
    for(int i=0;i<m;++i){
      int s,t;require(bool(cin>>s>>t)&&s>=0&&t>=0&&s<N&&t<N);
      grid.push_back(s*N+t);ids.insert(orb(grid.back()));
    }
    require(4*int(ids.size())==m&&int(set<int>(grid.begin(),grid.end()).size())==m);
    for(int i=0;i<m;++i)for(int j=0;j<i;++j)for(int k=0;k<j;++k)require(!col(grid[i],grid[j],grid[k]));
    for(int id:ids){old[id]=U(1)<<label.size();all|=old[id];label.push_back(id);}
    for(int i=0;i<M;++i)if(!old[i]){
      external.push_back(i);
      int p=rep(i);
      auto& z=need[i];
      for(int j=0;j<m;++j){
        int s=grid[j];U u=old[orb(s)];
        // One old point and two new points.
        for(int q=R(p);q!=p;q=R(q))if(col(p,q,s))z.mandatory|=u;
        // Two old points and one new point.
        for(int k=0;k<j;++k)if(col(p,s,grid[k])){
          U h=u|old[orb(grid[k])];
          if(h==u)z.mandatory|=h;else z.hit.push_back(h);
        }
      }
      sort(z.hit.begin(),z.hit.end());
      z.hit.erase(unique(z.hit.begin(),z.hit.end()),z.hit.end());
      erase_if(z.hit,[&](U v){return (v&z.mandatory)!=0;});
    }
    fill(mapid,mapid+M,-1);
  }
  const Interaction& interaction(int i,int j){
    require(i<j&&!old[i]&&!old[j]);
    auto [it,newone]=pairs.try_emplace(i*M+j);
    auto& e=it->second;
    if(newone){
      int p=rep(i),q=rep(j);
      for(int t=0;t<4;++t,q=R(q)){
        int dx=x(q)-x(p),dy=y(q)-y(p);
        int g=gcd(dx,dy);dx/=g;dy/=g;
        for(int w:{-1,1}){
          for(int s=x(p)+w*dx,h=y(p)+w*dy;s>=0&&h>=0&&s<N&&h<N;s+=w*dx,h+=w*dy){
            int r=s*N+h;if(r==q)continue;
            int k=orb(r);
            if(k==i||k==j)e.del|=impossible;
            else if(old[k])e.del|=old[k];
            else if(k>j)e.third.push_back(k);
          }
        }
      }
    }
    return e;
  }
  void extend(int depth,V available,Score& result){
    ++nodes;
    if(depth>result.k){
      result.k=depth;result.multiplicity=0;
      best.assign(prefix,prefix+depth);
    }
    if(depth==result.k){++result.multiplicity;require(result.multiplicity!=0);}
    while(available&&depth+pop(available)>=result.k){
      int v=lo(available);
      available&=available-1;
      V more=available&adj[v];
      if(depth+1+pop(more)<result.k)continue;
      for(int t=0;t<depth&&more;++t)more&=~tri[prefix[t]][v];
      prefix[depth]=v;
      extend(depth+1,more,result);
    }
  }
  Score compute(U del){
    a.clear();best.clear();
    for(int i:external)if(need[i].ok(del))a.push_back(i);
    int n=int(a.size());require(n<=K);
    for(int i=0;i<n;++i){
      mapid[a[i]]=i;adj[i]=0;
      fill(tri[i],tri[i]+n,V(0));
    }
    Score s;s.count=n;
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){
      const auto&e=interaction(a[i],a[j]);
      if(e.del&~del)continue;
      adj[i]|=V(1)<<j;++s.edges;
      for(int k:e.third){
        int h=mapid[k];
        if(h>=0)tri[i][j]|=V(1)<<h;
      }
    }
    for(int i:a)mapid[i]=-1;
    // Chosen vertices come in increasing order, so tri[i][j] need only
    // store conflicts with a third vertex k>j.
    extend(0,n==K?~V(0):(V(1)<<n)-1,s);
    return s;
  }
  Score score(U del){
    auto [it,added]=known.try_emplace(del);
    if(added)it->second=compute(del);
    return it->second;
  }
  void report(int trial,int step,U del,int degree,int improved,const char*status){
    Score s=compute(del);require(s.key()==score(del).key());
    vector<int> removed;for(int i:label)if(old[i]&del)removed.push_back(i);
    auto list=[](const vector<int>&l){
      cout<<"[";const char*c="";for(int v:l){cout<<c<<v;c=",";}cout<<"]";
    };
    vector<int>w;for(int i:best)w.push_back(a[i]);
    cout<<"{\"trial\":"<<trial<<",\"step\":"<<step<<",\"k\":"<<s.k<<",\"ways\":"<<s.multiplicity
        <<",\"edges\":"<<s.edges<<",\"count\":"<<s.count<<",\"removed\":";list(removed);
    cout<<",\"full\":";list(a);cout<<",\"witness\":";list(w);
    cout<<",\"tested\":"<<degree<<",\"improved\":"<<improved<<",\"visited\":"<<known.size()
        <<",\"nodes\":"<<nodes<<",\"status\":\""<<status<<"\"}"<<endl;
  }
  void run(int cap){
    int d,trial=0;
    while(cin>>d){
      require(d>0&&d<=15);U del=0;
      for(int i=0;i<d;++i){int id;require(bool(cin>>id)&&id>=0&&id<M);del|=old[id];}
      require(popcount(del)==d);
      for(int step=0;;++step){
        auto current=score(del).key(),high=current;U choice=del;
        int total=0,improved=0;
        if(step<cap)for(U i=del;i;i&=i-1)for(U j=all^del;j;j&=j-1){
          U next=del^(i&-i)^(j&-j);
          auto value=score(next).key();
          ++total;if(value>current)++improved;
          if(value>high||(value==high&&value>current&&next<choice)){
            high=value;choice=next;
          }
        }
        report(trial,step,del,total,improved,step==cap?"budget":choice==del?"peak":"move");
        if(choice==del)break;
        del=choice;
      }
      ++trial;
    }
    require(cin.eof()&&trial>0);
  }
};
int main(int argc,char**argv){
  require(argc==2);int cap=stoi(argv[1]);require(cap>=0&&cap<=100);
  Host host;host.build();host.run(cap);
}
