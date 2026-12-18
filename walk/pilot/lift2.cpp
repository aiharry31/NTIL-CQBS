// Exact bounded deletion search on actual points; does not assume symmetry.
// For each outside point q, enumerate its disjoint old blocking pairs. During
// DFS, each pair not already hit forces a binary branch. Two new points force
// deletion of every old point on their line. Three collinear newcomers fail.
// Stop a branch at first strict improvement. Thus EXHAUSTED without a hit
// excludes every improvement at this radius (not every equal reconfiguration).
#include "general.hpp"
#include <sstream>
struct Lift:Geometry{
 static constexpr int MAXD=12;
 using Edge=pair<uint16_t,uint16_t>;
 vector<array<Edge,MAXD>> edge;
 vector<uint8_t> deg,occ,removed,added;
 int d,k,label,ns=0;
 long long cap,nodes=0,win=0;
 vector<int> S,F,R,H;
 array<vector<int>,MAXD+3> pool;
 array<long long,MAXD+2> equal{},gains{};
 ofstream hit{"hits.txt"},paths{"exchanges.tsv"},sum{"spectrum.tsv"};
 double start=cpu();
 Lift(int n,int d,long long cap):Geometry(n,1),edge(N),deg(N),occ(N),removed(N),added(N),d(d),cap(cap){
    must(d>=0&&d<=MAXD&&hit&&paths&&sum);
    sum<<"row\tk\tmin_blockers\teligible\tnodes\timproved\tcomplete";
    for(int i=0;i<=d;i++)sum<<"\tb"<<i;
    for(int i=1;i<=d;i++)sum<<"\tequal"<<i;
    for(int i=0;i<=d;i++)sum<<"\twin"<<i;
    sum<<"\n";paths<<"row\tgain_id\tremoved_sites\tadded_sites\n";
 }
 void take(int a){if(!removed[a]){R.push_back(a);removed[a]=1;}}
 void undo(int nr){while(int(R.size())>nr){removed[R.back()]=0;R.pop_back();}}
 bool feasible(int a){
   int z=R.size();
   for(int i=0;i<deg[a];i++){
      auto [x,y]=edge[a][i];
      z+=!(removed[x]||removed[y]);if(z>d)return false;
   }
   return true;
 }
 void report(){
   vector<int> v=F;for(int a:S)if(!removed[a])v.push_back(a);sort(v.begin(),v.end());
   must(int(v.size())==k+1);
   ns++;win++;gains[R.size()]++;
   hit<<ns<<' '<<cpu()-start<<" 0 "<<v.size();
   for(int a:v)hit<<' '<<a;
   hit<<'\n';
   paths<<label<<'\t'<<ns<<'\t';for(int a:R)paths<<a<<',';
   paths<<'\t';for(int a:F)paths<<a<<',';
   paths<<'\n';
   if(win==1){must(!direct(v),"bad exchange");hit.flush();paths.flush();cerr<<"new "<<k+1<<" row "<<label<<" radius "<<R.size()<<" cpu "<<cpu()-start<<'\n';}
 }
 bool over()const{return cap>0&&nodes>=cap;}
 void extend(int a,int ix,int after){
   if(over())return;
   while(ix<deg[a]){
      auto [x,y]=edge[a][ix++];
      if(removed[x]||removed[y])continue;
      int nr=R.size();if(nr>=d)return;
      take(x);extend(a,ix,after);undo(nr);
      take(y);extend(a,ix,after);undo(nr);
      return;
   }
   ++nodes;
   if(F.size()>R.size()){report();return;}
   if(F.size()==R.size())equal[R.size()]++;
   int m=F.size(),need=1+int(R.size())-m;
   const auto& old=pool[m-1];
   if(int(old.size())-after<need)return;
   auto& cur=pool[m];cur.clear();
   for(int i=after;i<int(old.size());i++)if(feasible(old[i]))cur.push_back(old[i]);
   if(int(cur.size())>=need)walk(m);
 }
 void walk(int m){
    const auto& v=pool[m];int nr=R.size();
    for(int i=0;i+1+nr-m<=(int)v.size()&&!over();i++){
       int a=v[i];bool legal=true;
       for(int b:F){
          line(site[a],site[b],[&](int p){if(added[p])legal=false;else if(occ[p])take(p);});
          if(!legal||int(R.size())>d){legal=false;break;}
       }
       if(legal&&feasible(a)){
          F.push_back(a);added[a]=1;extend(a,0,i+1);added[a]=0;F.pop_back();
       }
       undo(nr);
    }
 }
 void solve(istream& input){
    string line0;
    while(getline(input,line0)){
       istringstream is(line0);int z,e;double tm;
       must(bool(is>>label>>tm>>e>>k)&&!e&&k>0&&k<=2*n);
       S.resize(k);fill(deg.begin(),deg.end(),0);fill(occ.begin(),occ.end(),0);
       for(int& a:S){must(bool(is>>a)&&a>=0&&a<N&&!occ[a]);occ[a]=1;}
       must(!(is>>z));
       for(int i=0;i<k;i++)for(int j=0;j<i;j++){
         int x=S[i],y=S[j];
         line(site[x],site[y],[&](int p){
             must(!occ[p],"invalid seed");
             if(deg[p]<d)edge[p][deg[p]]=Edge(x,y);
             ++deg[p];
         });
       }
       array<int,MAXD+1> b{};int lo=k;
       auto& v=pool[0];v.clear();
       for(int a=0;a<N;a++)if(!occ[a]){
          lo=min(lo,int(deg[a]));
          if(deg[a]<=d){v.push_back(a);b[deg[a]]++;}
       }
       sort(v.begin(),v.end(),[&](int a,int b){return deg[a]>deg[b]||(deg[a]==deg[b]&&a<b);});
       nodes=win=0;equal.fill(0);gains.fill(0);walk(0);
       must(R.empty()&&F.empty());
       sum<<label<<'\t'<<k<<'\t'<<lo<<'\t'<<v.size()<<'\t'<<nodes<<'\t'<<win<<'\t'<<!over();
       for(int i=0;i<=d;i++)sum<<'\t'<<b[i];
       for(int i=1;i<=d;i++)sum<<'\t'<<equal[i];
       for(int i=0;i<=d;i++)sum<<'\t'<<gains[i];
       sum<<'\n';
       if(label%100==0){sum.flush();cerr<<"through "<<label<<" hits "<<ns<<" cpu "<<cpu()-start<<endl;}
    }
    cerr<<"end hits "<<ns<<" cpu "<<cpu()-start<<endl;
    must(input.eof()&&hit&&sum&&paths);
 }
};
int main(int ac,char** av){
 try{must(ac==4);Lift s(stoi(av[1]),stoi(av[2]),stoll(av[3]));s.solve(cin);}
 catch(exception& e){cerr<<e.what()<<endl;return 2;}
}
