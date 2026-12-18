#include <algorithm>
#include <fstream>
#include <vector>
#include <iostream>
#include <set>
#include <cstdint>
using namespace std;
int main(int argc,char**argv){
 if(argc<2)return 2;
 for(int a=1;a<argc;a++){
    ifstream f(argv[a]);int n,k;
    if(!(f>>n>>k)||n<1||n>1000000||k<1||k>2*n)return 2;
    vector<long long> x(k),y(k);set<pair<long long,long long>>s;
    for(int i=0;i<k;i++){
        if(!(f>>x[i]>>y[i])||x[i]>=n||x[i]<0||y[i]>=n||y[i]<0||!s.emplace(x[i],y[i]).second)return 2;
    }
    string z;if(f>>z)return 2;
    uint64_t bad=0,ct=0;
    for(int i=0;i<k;i++)for(int j=0;j<i;j++){
        const auto dx=x[i]-x[j],dy=y[i]-y[j];
        for(int l=0;l<j;l++){bad+=(dx*(y[l]-y[j])==dy*(x[l]-x[j]));ct++;}
    }
    cout<<argv[a]<<'\t'<<n<<'\t'<<k<<'\t'<<ct<<'\t'<<bad<<endl;
    if(bad||ct!=uint64_t(k)*(k-1)*(k-2)/6)return 1;
 }
}
