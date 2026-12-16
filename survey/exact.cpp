// Input 0-based n k and k integer pairs. The first point of any bad triple sees two equal unoriented directions.
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <chrono>
#include <vector>
#include <string>
#include <set>
#include <numeric>
using namespace std;
int main(int ac,char**av){
 bool ok=true;
 for(int a=1;a<ac;a++){
    auto start=chrono::steady_clock::now();
    int64_t count=0;
    int n=0,k=0; ifstream in(av[a]);in>>n>>k;
    bool pass=in&&n>=1&&n<=1000000&&k>=1&&k<=min<int64_t>(2*n,1LL*n*n);
    if(!pass){cerr<<av[a]<<" header\n";return 2;}
    vector<pair<int,int>> v(k);
    for(auto& [x,y]:v){in>>x>>y;pass&=bool(in)&&x>=0&&x<n&&y>=0&&y<n;}
    string junk;if(in>>junk)pass=false;
    sort(v.begin(),v.end());pass&=adjacent_find(v.begin(),v.end())==v.end();
    if(!pass){cerr<<av[a]<<" malformed\n";return 2;}
    unsigned M=4;while(M<4u*k)M*=2;
    vector<uint64_t> h(M);vector<int> t(M,-1),index(M);
    const int shift=64-__builtin_ctz(M);
    for(int i=0;i<k&&pass;i++){
        auto [x,y]=v[i];
        for(int j=i+1;j<k;j++){
            int u=v[j].first-x,w=v[j].second-y, g=std::gcd(u,w);
            uint64_t code=uint64_t(u/g)*(2*n)+w/g+n;
            auto p=(code*0x9e3779b97f4a7c15ULL)>>shift;
            while(t[p]==i && h[p]!=code)p=(p+1)&(M-1);
            if(t[p]==i){pass=false;cerr<<av[a]<<" collinear sorted indices "<<i<<" "<<index[p]<<" "<<j<<"\n";break;}
            t[p]=i;h[p]=code;index[p]=j;count++;
        }
    }
    pass&=count==int64_t(k)*(k-1)/2;ok&=pass;
    cout<<av[a]<<'\t'<<n<<'\t'<<k<<'\t'<<count<<'\t'<<(pass?"OK":"FAIL")<<'\t'<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 return ac>=2&&ok?0:1;
}
