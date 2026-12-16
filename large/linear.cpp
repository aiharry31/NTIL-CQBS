// Check a concrete hyperbola certificate directly. If a triple is collinear, at least
// two points have the same residues mod p (a primitive line intersects XY=c in <=2).
// With side <=2p this forces slope 0, infinity, +/-1. Extra points are tested separately.
#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <set>
#include <string>
using namespace std;
using Point=pair<int,int>;
void must(bool x){if(!x){cerr<<"FAIL\n";exit(1);}}
int main(int ac,char**av){
    must(ac==7);ifstream f(av[1]);int p=stoi(av[2]),c=stoi(av[3]),x0=stoi(av[4]),y0=stoi(av[5]);string tag=av[6];
    must(p>=5&&p<=1000000&&0<c&&c<p);
    for(int i=2;i*i<=p;i++)must(p%i);
    int n,k;f>>n>>k;must(n>0&&n<=1000000&&k>0&&k<=2*n);
    vector<Point> P;vector<int> extras;vector<unsigned char> row(n),col(n),di(2*n),ad(2*n);
    int X=n,Y=n,U=-1,V=-1;
    for(int i=0;i<k;i++){
        int x,y;f>>x>>y;must(f&&0<=x&&x<n&&0<=y&&y<n);
        if(i)must(P.back()<Point{x,y});P.emplace_back(x,y);
        long long a=x+x0,b=y+y0;
        if(a<-(p/2)||a>p+p/2||b<=0||b>=2*p||(a*b%p+p)%p!=c){extras.push_back(i);continue;}
        must(++row[x]<=2&&++col[y]<=2&&++di[x-y+n]<=2&&++ad[x+y]<=2);
        X=min(X,x);Y=min(Y,y);U=max(U,x);V=max(V,y);
    }
    string q;must(!(f>>q));must(U-X<2*p&&V-Y<2*p&&extras.size()<=4);
    for(int i:extras){
        vector<int64_t> w;w.reserve(k);
        for(int j=0;j<k;j++)if(i!=j){
            int a=P[i].first-P[j].first,b=P[i].second-P[j].second;
            int d=gcd(a,b)*((a>0||(a==0&&b>0))?1:-1);
            w.push_back(2LL*n*(a/d)+b/d);
        }
        sort(w.begin(),w.end());must(adjacent_find(w.begin(),w.end())==w.end());
    }
    cout<<"OK "<<tag<<" n="<<n<<" k="<<k<<" p="<<p<<" c="<<c<<" base="<<P.size()-extras.size()<<" extra="<<extras.size()<<endl;
}
