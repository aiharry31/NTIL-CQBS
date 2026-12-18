// Read one decoded representative per line: n k source_mask orientation_mask rotation occurrences ids...
// The sorted cells use id=x*n+y. Equal directions from a pivot identify a forbidden triple.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
#include <utility>
#include <stdexcept>
#include <string>
using namespace std;
using Board=vector<int>;
void require(bool b){if(!b)throw runtime_error("invalid record");}
Board transform(const Board& a,int n,int op){
 Board z; z.reserve(a.size());
 for(int id:a){
  int x=id/n,y=id%n;
  if(op&4)swap(x,y);
  for(int t=0;t<(op&3);t++){int tmp=x;x=n-1-y;y=tmp;}
  z.push_back(x*n+y);
 }
 sort(z.begin(),z.end());
 return z;
}
void check(const Board& v, int n, const Board& previous) {
 const int k=v.size();
 // Any triple absent from the previous valid set must contain an added point.
 Board added;
 set_difference(v.begin(),v.end(),previous.begin(),previous.end(),back_inserter(added));
 vector<int> x(k),y(k),next(k),head(4*k+1,-1);
 for(int i=0;i<k;i++){x[i]=v[i]/n;y[i]=v[i]%n;}
 const bool small=added.size()*4U<v.size();
 for(int pivot:small?added:v){
  int i=lower_bound(v.begin(),v.end(),pivot)-v.begin();
  // Map parallel directions to one bucket, then compare exact determinants.
  fill(head.begin(),head.end(),-1);
  for(int j=small?0:i+1;j<k;j++){
   if(i==j)continue;
   int a=x[j]-x[i],b=y[j]-y[i];
   if(a<0 || (a==0 && b<0)){a=-a;b=-b;}
   int h=int(int64_t(2*k)*(a+abs(b)+b)/(a+abs(b)));
   for(int l=head[h];l>=0;l=next[l]){
    if(int64_t(a)*(y[l]-y[i])==int64_t(b)*(x[l]-x[i]))
       throw runtime_error("collinear points");
   }
   next[j]=head[h];head[h]=j;
  }
 }
}
// The Python reader checks seed and output hashes and performs the crop.
// A translated subset of a checked seed is valid. Only additions need new checks.
void derived(){
 int n,k,extra,rows=0;
 while(cin>>n){
  require(bool(cin>>k>>extra) && n>=1 && n<=32000 && k>=1 && k<=2*n && extra>=0 && extra<=k);
  Board v(k);
  for(int &q:v)require(bool(cin>>q) && q>=0 && q<n*n);
  Board subset;
  if(rows>=11)subset.assign(v.begin(),v.end()-extra);
  else require(extra==0);
  sort(v.begin(),v.end());
  sort(subset.begin(),subset.end());
  require(adjacent_find(v.begin(),v.end())==v.end());
  check(v,n,subset);
  ++rows;
 }
 require(cin.eof() && rows==568);
 cout<<"Verified 11 seeds and 557 derived boards\n";
}
int main(int argc,char** argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 if(argc==2 && string(argv[1])=="--derived"){derived();return 0;}
 require(argc==1);
 int n,k,mask,seen,rot,num,oldn=0,oldk=0;
 Board prev;long long count=0,points=0;
 while(cin>>n){
  try{
   require(bool(cin>>k>>mask>>seen>>rot>>num));
   require(n>=1 && n<=32000 && k>=1 && k<=2*n && num>0 && mask>0 && seen>0 && seen<256);
   Board v(k);
   for(int&i:v)require(bool(cin>>i)&&i>=0&&i<n*n);
   require(is_sorted(v.begin(),v.end())&&adjacent_find(v.begin(),v.end())==v.end());
   require(n>oldn || (n==oldn && (k>oldk || (k==oldk && prev<v))));
   int sym=1;
   for(int t=1;t<8;t++){
    Board b=transform(v,n,t);require(v<=b);
    if(v==b){if(t==1)sym=4;if(t==2&&sym==1)sym=2;}
   }
   require(sym==rot);
   if(n!=oldn)prev.clear();
   check(v,n,prev);
   oldn=n;oldk=k;prev.swap(v);count++;points+=k;
  }catch(const exception& e){
   cerr<<"Record "<<count+1<<" n="<<n<<" k="<<k<<": "<<e.what()<<"\n";return 1;
  }
 }
 require(cin.eof() && count>0);
 cout<<"Verified "<<count<<" D4 classes, "<<points<<" points\n";
}
