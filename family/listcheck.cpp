// Free-standing verifier of a pool, with optional saturation check.
// Each row: identifier time zero k s0 ... s[k-1]. site = n*x+y.
#include <algorithm>
#include <cassert>
#include <array>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <sstream>
#include <vector>
using namespace std;
void require(bool ok){if(!ok)throw runtime_error("invalid pool");}
int main(int argc,char **argv){
    require(argc==4);
    int n=stoi(argv[1]),N=n*n,opt=stoi(argv[3]);
    require(n>1&&n<=160&&opt>=0&&opt<=2);
    ifstream f(argv[2]);require(bool(f));
    vector<int> rank(N);
    vector<int> cover(N);
    set<vector<int>> seen;
    int num=0;
    cout<<"id\tk\tpairs\tmin_blockers\tzero_sites\timages\n";
    string line;
    while(getline(f,line)){
        istringstream in(line);int id,flag,k;
        double tm;
        require(bool(in>>id>>tm>>flag>>k)&&flag==0&&k>=1&&k<=2*n&&id==++num);
        vector<int> sites(k);fill(rank.begin(),rank.end(),0);
        for(int& v:sites){require(bool(in>>v)&&0<=v&&v<N&&!rank[v]);rank[v]=1;}
        string more;require(!(in>>more));
        set<vector<int>> shapes;
        for(int flip=0;flip<2;flip++){
            vector<int> q=sites;
            if(flip)for(int& p:q)p=(p%n)*n+p/n;
            for(int i=0;i<4;i++){
                sort(q.begin(),q.end());shapes.insert(q);
                for(int& v:q)v=(n-1-v%n)*n+v/n;
            }
        }
        if(opt>0)require(seen.insert(*shapes.begin()).second);
        fill(cover.begin(),cover.end(),0);
        int pairs=0;
        for(int a:sites)for(int b:sites)if(a<b){
            ++pairs;
            int x=a/n,y=a%n,dx=b/n-x,dy=b%n-y;
            int g=gcd(dx,dy);dx/=g;dy/=g;
            for(int t:{-1,1}){
                for(int i=x+t*dx,j=y+t*dy;0<=i&&i<n&&0<=j&&j<n;i+=t*dx,j+=t*dy){
                    int v=i*n+j;
                    if(v==b)continue;
                    if(rank[v]){cerr<<id<<" triple "<<a<<" "<<b<<" "<<v<<endl;return 3;}
                    cover[v]++;
                }
            }
        }
        int z=0,low=k;
        for(int i=0;i<N;i++)if(!rank[i]){low=min(low,cover[i]);z+=!cover[i];}
        if(opt==2)require(z==0);
        cout<<id<<'\t'<<k<<'\t'<<pairs<<'\t'<<low<<'\t'<<z<<'\t'<<shapes.size()<<'\n';
    }
    require(num>0&&f.eof());cerr<<"OK "<<num<<" rows, n="<<n<<", mode="<<opt<<endl;
}
