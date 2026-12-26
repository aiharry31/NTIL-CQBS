// Independent normalized orbit validation and exact maximal extension on every legal translate.
// Input a contiguous list of tuples u,v. Geometry entirely Euclidean. No random steps.
#include <algorithm>
#include <set>
#include <map>
#include <array>
#include <vector>
#include <utility>
#include <cmath>
#include <numeric>
#include <fstream>
#include <cassert>
#include <iostream>
#include <string>
#include <cstdint>
using namespace std;
using P=pair<int,int>;
using V=vector<P>;
const int K=156;
static bool col(P a,P b,P c){
    return (b.first-a.first)*(c.second-a.second)==(b.second-a.second)*(c.first-a.first);
}
bool valid(V const &s) {
    for(int i=0;i<(int)s.size();i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)if(col(s[i],s[j],s[k]))return false;
    return true;
}
V orbit(int u,int v){
    array<int,3> a{-u-v,u,v};assert(is_sorted(a.begin(),a.end()));
    set<P> r;
    do{r.emplace(a[0],a[1]);r.emplace(-a[0],-a[1]);}
    while(next_permutation(a.begin(),a.end()));
    return V(r.begin(),r.end());
}
V plusv(V u,V const&v){
    u.insert(u.end(),v.begin(),v.end());return u;
}
struct Extend{
    int top=0,radius=-1,freeBest=-1,x0=-1,y0=-1,Nspecial=0,M1=0,M2=0,M12=0;
    long long searched=0;
    V base,fre,extra,taken;
    vector<vector<unsigned char>> allowed;
    vector<int> path;
    vector<array<int,2>> block[121][121];
    void dfs(vector<int>const&left,int a,int b){
        ++searched;
        if(x0<0||path.size()>extra.size()){
            extra.clear();for(int u:path)extra.push_back(fre[u]);
            x0=a;y0=b;
        }
        for(unsigned k=0;k<left.size();k++){
            if(path.size()+(left.size()-k)<=extra.size())break;
            int p=left[k];
            vector<int> w;
            for(unsigned j=k+1;j<left.size();j++){
                int q=left[j];
                if(!allowed[p][q])continue;
                bool ok=true;
                for(int u:path)if(col(fre[u],fre[p],fre[q])){ok=false;break;}
                if(ok)w.push_back(q);
            }
            path.push_back(p);dfs(w,a,b);path.pop_back();
        }
    }
    void init(){
        assert(base.size()==K&&set<P>(base.begin(),base.end()).size()==K);
        assert(top>=39&&top<=49);
        assert(valid(base));
        radius=99-top;assert(radius<=60);
        for(int i=0;i<K;i++)for(int j=0;j<i;j++){
            auto [x,y]=base[i];int a=base[j].first-x,b=base[j].second-y,d=gcd(a,b);a/=d;b/=d;
            for(int s:{1,-1})for(int u=x+s*a,v=y+s*b;abs(u)<=radius&&abs(v)<=radius;u+=s*a,v+=s*b)
                if(P(u,v)!=base[j])block[u+60][v+60].push_back({i,j});
        }
        for(P t:base){auto&v=block[t.first+60][t.second+60];assert(v.empty());v.push_back({-1,-1});}
        for(int x=-radius;x<=radius;x++)for(int y=-radius;y<=radius;y++)
            if(block[x+60][y+60].empty())fre.emplace_back(x,y);
        int n=fre.size();allowed.resize(n,vector<unsigned char>(n,1));
        for(int i=0;i<n;i++)for(int j=0;j<i;j++)
           for(P p:base)if(col(fre[i],fre[j],p)){allowed[i][j]=allowed[j][i]=0;break;}
    }
    void search(){
        for(int a=top;a<=radius;a++)for(int b=top;b<=radius;b++){
            vector<int>s;
            for(int i=0;i<int(fre.size());i++){
                auto[x,y]=fre[i];
                if(0<=x+a&&x+a<100&&0<=y+b&&y+b<100)s.push_back(i);
            }
            freeBest=max(freeBest,int(s.size()));
            if(x0<0||s.size()>extra.size())dfs(s,a,b);
        }
        V solution=plusv(base,extra);assert(valid(solution));
        for(auto[x,y]:solution)assert(0<=x+x0&&x+x0<100&&0<=y+y0&&y+y0<100);
    }
    void specials(){
        vector<V>X,Y;
        for(int type=0;type<=1;type++)for(int u=1;u*(type+1)<=49;u++){
            V w=type?orbit(u,u):orbit(0,u);assert(w.size()==6);
            bool good=true;
            for(auto[x,y]:w)if(!block[x+60][y+60].empty()){good=false;break;}
            if(good&&valid(plusv(base,w)))(type?Y:X).push_back(w);
        }
        M1=X.size();M2=Y.size();
        for(auto&u:X)for(auto&v:Y){
            V z=plusv(u,v);
            if(valid(plusv(base,z))){
                ++M12;taken=z;
            }
        }
        if(!M12&&(M1||M2))taken=M1?X[0]:Y[0];
        assert(taken.size()<=extra.size());
    }
    void write(string name,int x,int y,V const&ext)const{
        ofstream f(name);assert(f);V z=plusv(base,ext);sort(z.begin(),z.end());
        for(auto[a,b]:z)f<<a+x<<" "<<b+y<<"\n";
        f.close();assert(f);
    }
};
#ifndef EXT13_LIB
int main(int ac,char**av){
    assert(ac==2);ifstream f(av[1]);assert(f);int k,index=0;
    while(f>>k){
        assert(k==index);index++;
        Extend t;
        for(int j=0;j<13;j++){
            int u,v;f>>u>>v;assert(f&&0<u&&u<v&&u+v<=49);
            t.top=max(t.top,u+v);t.base=plusv(t.base,orbit(u,v));
        }
        t.init();t.search();t.specials();
        cout<<k<<" "<<t.top<<" "<<t.fre.size()<<" "<<t.freeBest<<" "<<t.extra.size()<<" "<<t.x0<<" "<<t.y0<<" "<<t.searched<<" "<<t.M1<<" "<<t.M2<<" "<<t.M12<<endl;
        t.write("extend_"+to_string(k)+".txt",t.x0,t.y0,t.extra);
        if(t.M1||t.M2)t.write("sym_"+to_string(k)+".txt",49,49,t.taken);
    }
    assert(f.eof());return 0;
}
#endif
