// Independent refill verification at ordinary integer point level.
// Enumerate all compatible extensions in increasing order with a cardinality
// bound. No graph colouring and no original orbit-incidence headers are used.
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <bit>
#include <iostream>
#include <stdexcept>
#include <cstdint>
using namespace std;
using Mask=__uint128_t;
using Atom=vector<int>;
int X(int p){return p/100;}
int Y(int p){return p%100;}
int R(int p){return (99-Y(p))*100+X(p);}
void need(bool good){if(!good)throw runtime_error("failed");}
bool aligned(int i,int j,int k){
    return (X(i)-X(k))*(Y(j)-Y(k))==(X(j)-X(k))*(Y(i)-Y(k));
}
int pop(Mask v){return popcount(uint64_t(v))+popcount(uint64_t(v>>64));}
int low(Mask v){return uint64_t(v)?countr_zero(uint64_t(v)):64+countr_zero(uint64_t(v>>64));}
Mask bit(int i){need(i>=0&&i<128);return Mask(1)<<i;}
struct Case{
   vector<Atom> blocks;
   int m,want; long long effort=0;
   vector<int> retained;
   vector<Mask> permitted;
   vector<vector<Mask>> cut;
   vector<int> seq;
   int value=0;
   void grow(Mask available) {
      ++effort;
      int s=int(seq.size());
      value=max(value,s);
      while(pop(available)+s>value){
          int v=low(available);available^=bit(v);
          Mask c=available&permitted[v];
          for(int a:seq)c&=~cut[v][a];
          seq.push_back(v);grow(c);seq.pop_back();
      }
   }
   void solve(const vector<int>& old,const vector<int>& left,int r,int expected,int ans){
      // Check validity directly by determinants.
      retained=left;
      auto base=[&](int p){
          for (size_t a=0;a<left.size();a++)for(size_t b=0;b<a;b++)
             if(aligned(p,left[a],left[b]))return false;
          return true;
      };
      vector<int> used(10000,0);
      for(int v:old)used[v]=1;
      auto pair_ok=[&](int p,int q){
          for(int h:left)if(aligned(p,q,h))return false;
          return true;
      };
      for(int p=0;p<10000;p++){
          if(used[p])continue;
          Atom pts{p,9999-p};
          if(r==4){pts.push_back(R(p));pts.push_back(9999-R(p));}
          if(*min_element(pts.begin(),pts.end())!=p || !base(p))continue;
          bool valid=true;
          for(int a:pts)for(int b:pts)if(a<b&&!pair_ok(a,b))valid=false;
          if(valid){for(int v:pts)need(!used[v]&&base(v));blocks.push_back(pts);}
      }
      m=int(blocks.size());want=(ans-int(left.size()))/r;need(m==expected && m<=128);
      need(ans==int(left.size())+want*r && want>=0);
      permitted.assign(m,0);
      cut.assign(m,vector<Mask>(m));
      for(int i=0;i<m;i++)for(int j=0;j<i;j++){
          bool valid=true;
          for(int p:blocks[i])for(int q:blocks[j]){
              if(!pair_ok(p,q))valid=false;
              for(int h:blocks[j])if(h!=q&&aligned(p,q,h))valid=false;
              for(int h:blocks[i])if(h!=p&&aligned(p,q,h))valid=false;
          }
          if(valid){permitted[i]|=bit(j);permitted[j]|=bit(i);}
      }
      for(int i=0;i<m;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++){
          bool bad=false;
          for(int a:blocks[i])for(int b:blocks[j])for(int c:blocks[k])
              if(aligned(a,b,c))bad=true;
          if(bad){
              cut[i][j]|=bit(k);cut[i][k]|=bit(j);
              cut[j][i]|=bit(k);cut[j][k]|=bit(i);
              cut[k][j]|=bit(i);cut[k][i]|=bit(j);
          }
      }
      grow(m==128?~Mask(0):bit(m)-1);
      need(value==want);
      cout<<m<<' '<<r<<' '<<left.size()<<' '<<value<<' '<<effort<<endl;
   }
};
int main(){
    int n,k,r,cnt,ans;
    while(cin>>n>>k>>r>>cnt>>ans){
        need(n>=k&&k>0&&n<=200&&(r==2||r==4));
        vector<int> old(n),left(k);
        for(int& v:old)need(bool(cin>>v)&&v>=0&&v<10000);
        for(int& v:left)need(bool(cin>>v)&&find(old.begin(),old.end(),v)!=old.end());
        Case().solve(old,left,r,cnt,ans);
    }
    return 0;
}
