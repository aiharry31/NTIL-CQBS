#include "axle.hpp"
#include "orbitlift2.hpp"
// Variants 0/1/2: drop then insert with alternative recency and noise;
// 3: insert first; 4/5: test competition among drops. All are heuristic.
struct Sweep:Axle{
 int k,mode,noise,tenure,policy;
 int prev=-1,prev2=-1;
 long long tick=0;
 vector<int> queue;
 int ring=0;
 Collector collected;
 Archive& out;
 int probe;
 array<long long,512> hist{};
 int bestE=100000;
 vector<int> cand,epoch;
 Sweep(int n,int r,U seed,int target,int keep,int kind,int eps,string file,int model,int tabu,int pol,int base,int test):
  Axle(n,r,seed,model),k((target+2)/r),mode(kind),noise(eps),tenure(tabu),policy(pol),
  queue(tabu,-1),collected(*this,keep,base,20),out(collected.out),probe(test),epoch(M,-1000){
    must(k*r-2==target&&target<=2*n&&tenure>0&&file=="empty"&&k+tenure+1<M);
    vector<int> v=load(file);
    must(int(v.size())<=k);
    loadv(v);must(!energy,"start conflicts");
    note(v,0,0);
    while(int(S.size())<k){put(cheapestInsertion());harvestMore();}
 }
 void note(const vector<int>& v,long long t,int code){
    if(v.empty())return;
    vector<int> b;int count=0;
    for(int y:v){if(partial[y])count++;else b.push_back(y);}
    must(count<=1);
    if(!count){collected.note(v,t,code);return;}
    out.valid(packed(v),t,21);
    if(!b.empty())collected.note(b,t,code);
    // The same set of labels might also be legal with both opposite pairs.
    bool square=true;
    for(int a:v)if(partial[a])line(padded[a][0],padded[a][1],[&](int x){
       if(x!=a&&find(b.begin(),b.end(),x)!=b.end())square=false;
    });
    if(square)collected.note(v,t,22);
 }
 void markNear(){
    if(!energy)return;
    auto z=packed(S);
    int defect=collected.cells.direct(z);
    must(defect>0);
    out.nears<<tick<<'\t'<<cpu()-out.t0<<'\t'<<z.size()<<'\t'<<energy<<'\t'<<defect;
    for(int p:z)out.nears<<'\t'<<p;
    out.nears<<endl;
 }
 void forget(int a){
    if(queue[ring]!=-1)unlock(queue[ring]);
    queue[ring]=a;ring=(ring+1)%tenure;
    blocked[a]=1;cost[a]+=4096;
 }
 void cleanup(){
    vector<int> e;
    while(energy){int a=drop(0,-1,0);must(a>=0);e.push_back(a);take(a);}
    note(S,tick,2);
    for(auto i=e.rbegin();i!=e.rend();i++)put(*i);
 }
 int cheapestInsertion(){
    int lo;
    return policy==1?uniformLower(noise):cheapest(lo,noise);
 }
 int drop(int how,int skip,int random){
    int id=-1,top=0,count=0;
    bool flat=random&&freq(random);
    for(int a:S){
       int d=damage(a);
       if(!d||a==skip)continue;
       int h=flat?1:d;
       if(how==1)h=h*3-(a==prev?2:a==prev2?1:0);
       if(how==2)h=h*1000+int(min<long long>(999,tick-epoch[a]));
       if(h>top){top=h;count=1;id=a;}
       else if(h==top&&pick(++count)==0)id=a;
    }
    if(id<0&&skip>=0)return drop(how,-1,random);
    return id;
 }
 void insertNew(int b){
    put(b);prev2=prev;prev=b;epoch[b]=int(tick);
 }
 // Simulate the one-drop neighbourhood without readding each trial.
 // Accumulate reductions in an array for clauses involving the proposed drop.
 vector<int16_t> orig;
 int branch(){
    cand.clear();int hi=0;
    for(int a:S)hi=max(hi,damage(a));
    for(int a:S)if(damage(a)>=max(1,hi-(energy<=4))&&a!=prev)cand.push_back(a);
    if(cand.empty())return drop(0,-1,0);
    shuffle(cand);
    int score=10000,chosen=-1,ties=0;
    for(int z=0;z<(int)cand.size()&&z<5;z++){
       int a=cand[z];orig=cost;
       int index=pos[a],end=S.back();
       S[index]=end;S.pop_back();move<-1>(a);
       int16_t m=32000;
       for(int j=0;j<M;j++)m=min(m,cost[j]);
       S.push_back(end);S[index]=a;cost.swap(orig);
       int c=m-damage(a);
       if(c<score){chosen=a;score=c;ties=1;}
       else if(c==score&&pick(++ties)==0)chosen=a;
       if(c+energy==0)break;
    }
    return chosen;
 }
 void step(){
    if(mode==3||(mode==5&&freq(2300))){
       int q=cheapestInsertion();
       insertNew(q);
       int a=drop(0,q,1500);
       if(a<0)a=S[pick(k)];
       take(a);forget(a);
    }else{
       int a;
       if(!energy||freq(30))a=S[pick(k)];
       else if(mode==6&&energy>4)a=drop(2,-1,900);
       else if(mode==7&&energy<=4&&freq(5000))a=drop(0,-1,900);
       else if(mode>=4&&energy<=5&&!freq(1500))a=branch();
       else if(mode==0)a=drop(0,-1,2000);
       else if(mode==2)a=drop(2,-1,500);
       else a=drop(1,prev,1200);
       must(a>=0);
       take(a);forget(a);
       insertNew(cheapestInsertion());
    }
 }
 void harvestMore(){
    int cut=min(out.keep,collected.cutoff);
    int c=int(S.size())*4;
    if(!energy){note(S,tick,0);return;}
    if(c-4>=cut||c-4>out.maxK){
      for(int a:S)if(damage(a)==energy){
        vector<int> v;for(int q:S)if(q!=a)v.push_back(q);
        note(v,tick,1);
      }
    }
    if(energy>probe||c-8<cut||model!=3)return;
    for(int a:S)if(damage(a)>0&&damage(a)<energy){
      for(int b:S)if(b<a&&damage(b)<energy&&damage(a)+damage(b)>=energy){
        int both=banned(a,b);
        auto L=links[a*M+b];
        for(auto j=L.first;j<L.last;j++)both+=pos[common[j]]>=0;
        if(damage(a)+damage(b)-both!=energy)continue;
        vector<int> v;for(int q:S)if(q!=a&&q!=b)v.push_back(q);
        note(v,tick,12);
      }
    }
 }
 void run(long long maxT,double sec){
    double t=cpu();int low=100000;
    for(;tick<=maxT;tick++){
      ++hist[min(energy,511)];
      if(energy<bestE){
         markNear();
         bestE=energy;cleanup();
      }
      if(energy<=max(3,probe))harvestMore();
      if(!energy){
         for(int a=0;a<M;a++)if(pos[a]<0&&cost[a]%4096==0){
            auto v=S;v.push_back(a);note(v,tick,4);
         }
         if(out.maxK>=2*n)break;
      }
      low=min(low,energy);
      if(tick%1000000==0){
         out.progress<<tick<<'\t'<<cpu()-t<<"\tmonitor\t"<<k*r-2<<'\t'<<energy<<"\t-\t"<<low<<endl;
         low=100000;
      }
      if(tick==maxT||(!(tick&4095)&&sec>0&&cpu()-t>=sec))break;
      step();
    }
    cleanup();
    for(int a:queue)if(a>=0)unlock(a);
    test();
    for(int i=0;i<512;i++)if(hist[i])cerr<<"hist "<<i<<' '<<hist[i]<<'\n';
    collected.finish();out.finish(tick,flips);
 }
};
int main(int ac,char** av){
 try{
    must(ac==16,"args n r seed target keep kind eps start steps seconds model tabu chooser cutoff probe");
    Sweep a(stoi(av[1]),stoi(av[2]),stoull(av[3]),stoi(av[4]),stoi(av[5]),stoi(av[6]),stoi(av[7]),av[8],stoi(av[11]),stoi(av[12]),stoi(av[13]),stoi(av[14]),stoi(av[15]));
    a.run(stoll(av[9]),stod(av[10]));
 }catch(exception& e){cerr<<"fatal "<<e.what()<<endl;return 2;}
}
