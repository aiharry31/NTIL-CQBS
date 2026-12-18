// A second complete audit for the 172 and 200 boards. C++17 standard library only.
// For each vacant site, generate ALL deletion sets of <=4 old sites that free it.
// Count equal deletion sets by sorting a packed list of (set, site) pairs.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <iterator>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using namespace std;
int N,K;
using P=int;using Board=set<P>;using Entry=uint64_t;
static void test(bool b){if(!b)throw runtime_error("certificate failure");}
static Board read(const string& name) {
    ifstream f(name);int n,k,x,y;Board b;
    test(bool(f>>n>>k)&&n==N&&(k==K||k==K-6));
    for(int i=0;i<k;i++){test(bool(f>>x>>y)&&x>=0&&y>=0&&x<n&&y<n);test(b.insert(x*N+y).second);}
    string junk; test(!(f>>junk)); return b;
}
static Board rot(const Board&b) {
    Board r;for(auto p:b)r.insert((N-1-p%N)*N+p/N);return r;
}
static Board diff(const Board&a,const Board&b){
    Board r;set_difference(a.begin(),a.end(),b.begin(),b.end(),inserter(r,r.begin()));return r;
}
static void triples(const Board& b) {
    vector<int> a(b.begin(),b.end());long long ct=0;
    for(P x:a)test(0<=x&&x<N*N);
    for(size_t i=0;i<a.size();i++)for(size_t j=0;j<i;j++)for(size_t k=0;k<j;k++){
        P u=a[i],v=a[j],w=a[k];
        test((u/N-v/N)*(w%N-v%N)!=(w/N-v/N)*(u%N-v%N));ct++;
    }
    test(ct==int64_t(K)*(K-1)*(K-2)/6);
}
// For an unoccupied point, two occupied points are aligned with it if
// their normalized vectors agree up to a global sign.
struct Site {P p; vector<pair<int,int>> pairs;};
using Nodes=vector<Site>;
static Nodes scan(const Board& B) {
    Nodes good; vector<int> stamp(400*400,-1),first(400*400);
    for(int p=0;p<N*N;p++)if(!B.count(p)){
        Site s{p,{}};int idx=0;
        for(int u:B) {
            int dx=u/N-p/N,dy=u%N-p%N;
            int g=gcd(dx,dy);if(dx<0||(!dx&&dy<0))g=-g;
            int j=(200+dx/g)*400+200+dy/g;
            test(j>=0&&j<int(stamp.size()));
            if(stamp[j]==p){test(first[j]>=0);s.pairs.emplace_back(first[j],idx);first[j]=-1;}
            else{first[j]=idx;stamp[j]=p;}
            ++idx;
        }
        if (int(B.size())==K)test(s.pairs.size()>=2);
        if(s.pairs.size()<=4)good.push_back(s);
    }
    return good;
}
static void extra(const Site& s, int r,int z,int start,array<int,4> v,vector<Entry>& entries) {
    if(z<r){
        for(int i=start;i<=K-(r-z);i++){
            if(find(v.begin(),v.begin()+z,i)!=v.begin()+z)continue;
            v[z]=i;extra(s,r,z+1,i+1,v,entries);
        }
        return;
    }
    sort(v.begin(),v.begin()+r);
    Entry key=0;for(int i=0;i<r;i++)key=(key<<9)+v[i];
    entries.push_back((key<<16)+s.p);
}
static Board normal(Board x) {
    Board rep=x;
    for(int t=0;t<4;t++){
        Board y;for(P p:x)y.insert(p%N*N+p/N);
        rep=min(rep,min(x,y));x=rot(x);
    }
    return rep;
}
static void verify(const Board&B,const set<Board>&all,const string&name) {
    triples(B);test(rot(rot(B))==B && rot(B)!=B);
    Nodes a=scan(B);vector<int> b(B.begin(),B.end());
    for(int r=1;r<=4;r++) {
        vector<Entry> entries;
        if(r==4)entries.reserve(13500000);
        for(const auto &s:a){
            int m=int(s.pairs.size());if(m>r)continue;
            for(int mask=0;mask<(1<<m);mask++) {
                array<int,4> v{};for(int j=0;j<m;j++)
                    v[j]=(mask>>j)&1?s.pairs[j].first:s.pairs[j].second;
                extra(s,r,m,0,v,entries);
            }
        }
        sort(entries.begin(),entries.end());entries.erase(unique(entries.begin(),entries.end()),entries.end());
        size_t maximum=0;set<Board> found;
        for(size_t i=0,j;i<entries.size();i=j){
            Entry key=entries[i]>>16;
            for(j=i+1;j<entries.size()&&(entries[j]>>16)==key;j++){}
            maximum=max(maximum,j-i);
            if(j-i>=size_t(r)) {
                test(j-i==size_t(r));Board x=B;
                for(int t=0;t<r;t++){test(x.erase(b.at(key&511))==1);key>>=9;}
                for(size_t t=i;t<j;t++)test(x.insert(entries[t]&65535).second);
                triples(x);test(found.insert(x).second);
            }
        }
        set<Board> expect;
        for(const auto& y:all)if(diff(B,y).size()==size_t(r))expect.insert(y);
        test(found==expect);
        cout<<name<<" removed="<<r<<" pairs="<<entries.size()<<" max_free="<<maximum<<" enough="<<found.size()<<endl;
    }
}
static void solve(int n,int k,int rings) {
    N=n;K=k;
    string dir=to_string(N)+"/";
    Board common=read(dir+"common.txt");
    test(int(common.size())==K-6);
    vector<int> free;
    for(auto t:scan(common))if(t.pairs.empty())free.push_back(t.p);
    test(free.size()==12);
    // Direct enumeration: all collinear triples of two or three vacant sites
    // with at most one old point. These are the remaining possible conflicts.
    auto col=[](P u,P v,P w){
        return (u/N-v/N)*(w%N-v%N)==(w/N-v/N)*(u%N-v%N);
    };
    vector<unsigned> bad;
    for(int i=0;i<12;i++)for(int j=0;j<i;j++){
        int multiplicity=0;
        for(auto p:common)if(col(free[i],free[j],p))++multiplicity;
        if(multiplicity){bad.push_back((1<<i)|(1<<j));test(multiplicity==1);}
        for(int t=0;t<j;t++)test(!col(free[i],free[j],free[t]));
    }
    test(bad.size()==12);
    set<Board> all,expected,classes;
    int hist[13]{};
    for(unsigned m=0;m<4096;m++){
        if(any_of(bad.begin(),bad.end(),[m](unsigned w){return (m&w)==w;}))continue;
        int z=__builtin_popcount(m);test(z<=6);hist[z]++;
        if(z==6){
            Board a=common;for(int j=0;j<12;j++)if((m>>j)&1)a.insert(free[j]);
            all.insert(a);classes.insert(normal(a));
        }
    }
    vector<string> names;
    for(int i=0;i<(1<<rings);i++){
        string t=dir+"b";for(int j=rings-1;j>=0;j--)t+=char('0'+((i>>j)&1));t+=".txt";
        names.push_back(t);test(expected.insert(read(t)).second);
    }
    test(all==expected&&int(classes.size())==(1<<(rings-1)));
    cout<<N<<" counts";for(auto u:hist)cout<<" "<<u;
    cout<<" D4 "<<classes.size()<<endl;
    for(auto t:names)verify(read(t),all,t);
}
int main(){solve(172,314,3);solve(200,362,2);cout<<"PASS"<<endl;}
