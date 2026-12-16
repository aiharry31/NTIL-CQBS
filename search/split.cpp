// Batch 17, C4 search with a variable number of half-turn pairs.
// a->b iff two sites of a and one of b are collinear, but not vice versa.
// A one-way blocker cannot use an antipodal pair: in that case b and -b
// also lie on the line through the centre, making it bidirectional.
// Thus when all other constraints are satisfied, replacing EACH tail which
// has a selected head by one antipodal pair gives a certified subset.
// Hard clauses are mutual pairs and every ternary involving 3 distinct
// full orbits (the latter may be stricter than necessary with multiple tails).
#include "dense.hpp"
struct Split:Dense{
    Geometry unit;
    Archive out;
    vector<vector<int>> to,from;
    vector<int16_t> degree,I0,I1;
    vector<int> birth;
    vector<int> tabu;int ring=0;
    int tails=0,goal,allow,weight,mode,eps,mix,recorder;
    int iter=0,prev=-1,oldlo=10000,glow=100000,steps=0;
    array<long long,1024> hist{};
    array<array<long long,51>,51> pairs{};
    vector<int16_t> merit;
    vector<U> fingerprint;
    U sig=0;
    vector<U> trace;
    vector<int> visited;
    int cycles=0,heat=0;
    set<vector<int>> rare;
    ofstream rarelog{"rare.tsv"};
    ofstream hlog{"hist.tsv"};
    Split(int n,int r,U s,int k,int keep,int kind,int noise,string input,int wgt,int tenure,int mixing,int rec):
    Dense(n,r,s,2),unit(n,1),out(unit,keep),to(M),from(M),degree(M),I0(M),I1(M),
    birth(M,-20000),tabu(tenure,-1),goal((k+3)/4),allow((4*goal-k)/2),weight(wgt),mode(kind),eps(noise),mix(mixing),recorder(rec),
    merit(M),fingerprint(M),trace(1<<15),visited(1<<15,-20000){
        must(r==4&&goal<=m&&k%2==0&&tenure>0&&allow<=1&&weight>=0&&weight<=24);
        vector<uint8_t> b(M*M);
        int dir=0,mut=0;
        for(int a=0;a<M;a++)for(int j:{1,2})line(padded[a][0],padded[a][j],[&](int u){if(u!=a)b[M*a+u]=1;});
        for(int a=0;a<M;a++){
            vector<int> hard;
            for(int u:ban[a]){
                bool ab=b[M*a+u],ba=b[M*u+a];must(ab||ba);
                if(ab&&ba){hard.push_back(u);mut++;}
                else if(ab){to[a].push_back(u);from[u].push_back(a);dir++;}
            }
            swap(ban[a],hard);
        }
        cerr<<"oneway "<<dir<<" mutual "<<mut/2<<" goal "<<goal<<" allow "<<allow<<endl;
        RNG salt(10011);for(auto& x:fingerprint)x=(U(salt.next())<<32)+salt.next();
        auto start=unit.load(input);
        if(!start.empty()){
            must(!unit.direct(start));out.valid(start,0,9);
            vector<int> c(M);
            for(int p:start)c[group[p]]++;
            for(int i=0;i<M;i++)if(c[i]){
                must(c[i]==4||c[i]==2);
                enter(i);
            }
            must(int(S.size())<=goal);
            if(energy==0)show(0);
        }
        while(int(S.size())<goal){
            int a=selectOne(0);enter(a);
            if(!energy)show(0);
        }
        rarelog<<"step\thard\ttails\tfull\torbits\n";
        verify();
    }
    int potential(int d)const{return weight*max(0,d-allow);}
    int value()const{return 8*energy+potential(tails);}
    int opens(int a)const{return (degree[a]!=0)+I0[a];}
    int closes(int a)const{return (degree[a]!=0)+I1[a];}
    int loss(int a)const{return 8*damage(a)+potential(tails)-potential(tails-closes(a));}
    void account(int a,int mult){
        if(degree[a]==0)for(int x:to[a])I0[x]+=mult;
        if(degree[a]==1)for(int x:to[a])I1[x]+=mult;
    }
    void updateTail(int a,int mult){
        bool act=pos[a]>=0;
        if(act){account(a,-1);tails-=degree[a]>0;}
        degree[a]+=mult;
        assert(degree[a]>=0);
        if(act){account(a,1);tails+=degree[a]>0;}
    }
    void enter(int a){
        int want=tails+opens(a);
        for(int z:from[a])updateTail(z,1);
        tails+=degree[a]>0;account(a,1);sig^=fingerprint[a];
        put(a);birth[a]=iter;
        must(tails==want,"insert tail mismatch");
    }
    void remove1(int a){
        int want=tails-closes(a);
        for(int z:from[a])updateTail(z,-1);
        tails-=degree[a]>0;account(a,-1);sig^=fingerprint[a];
        take(a);must(tails==want&&tails>=0,"delete tail mismatch");
    }
    void forbid(int a){
        if(tabu[ring]>=0)unlock(tabu[ring]);
        tabu[ring]=a;ring=(ring+1)%tabu.size();
        blocked[a]=1;cost[a]+=4096;
    }
    // Maintain exact first differences on both sides of each directed edge.
    int selectOne(int noise){
        int16_t lo=32000;
        const auto* c=cost.data();const auto* d=degree.data();const auto* f=I0.data();auto *v=merit.data();
        int16_t wa=(tails==0&&allow),w=weight;
        for(int i=0;i<M;i++){
            int16_t a=min<int16_t>(c[i],1024);
            int16_t u=min<int16_t>(d[i],1)+f[i];
            v[i]=int16_t(8*a+w*max<int16_t>(0,u-wa));
            lo=min(lo,v[i]);
        }
        must(lo>=0&&lo<8192);
        int x=pick(M);
        if(lo&&noise&&freq(noise)){
            for(int i=x;i<M;i++)if(v[i]<=lo+8&&v[i]>lo)return i;
            for(int i=0;i<x;i++)if(v[i]<=lo+8&&v[i]>lo)return i;
        }
        if(mix&1){
            if(buf.empty())buf.resize(M);int cnt=0;
            for(int i=0;i<M;i++){buf[cnt]=i;cnt+=(v[i]==lo);}
            return buf[pick(cnt)];
        }
        for(int i=x;i<M;i++)if(v[i]==lo)return i;
        for(int i=0;i<x;i++)if(v[i]==lo)return i;
        throw runtime_error("no proposal");
    }
    int pivot(int avoid,bool flat,bool historic){
        int a=-1,hi=-1,count=0;
        for(int b:S){
            if(b==avoid)continue;
            int e=loss(b);if(e<=0)continue;
            int score=(flat?1:e)*2048;
            if(historic)score+=min(iter-birth[b],2047);
            else if(mode!=0)score-=int(b==prev);
            if(score>hi){hi=score;a=b;count=1;}
            else if(score==hi&&pick(++count)==0)a=b;
        }
        if(a<0&&avoid>=0)return pivot(-1,flat,historic);
        if(a<0)return S[pick(int(S.size()))];
        return a;
    }
    vector<int> actual(int skip=-1)const{
        vector<int> v;
        for(int a:S)if(a!=skip){
            int k=degree[a];
            if(skip>=0&&binary_search(to[a].begin(),to[a].end(),skip))k--;
            must(k>=0);
            for(int i=0;i<4;i+=(k?2:1))v.push_back(pt[a][i]);
        }
        sort(v.begin(),v.end());
        return v;
    }
    void show(int code,int skip=-1){
        int k=4*int(S.size())-2*tails;
        if(skip>=0)k+=2*closes(skip)-4;
        if(k<=out.maxK&&k<out.keep)return;
        auto v=actual(skip);must(int(v.size())==k);
        out.valid(v,iter,code);
    }
    void verify(){
        int total=0;
        for(int a=0;a<M;a++){
            int g=0,i=0,j=0;
            for(int b:to[a])g+=pos[b]>=0;
            for(int b:from[a])if(pos[b]>=0){i+=degree[b]==0;j+=degree[b]==1;}
            must(g==degree[a]&&i==I0[a]&&j==I1[a]);
            total+=g>0&&pos[a]>=0;
        }
        must(total==tails);
        // Dense::test assumes every missing pair is a hard clause. Here,
        // independently reconstruct only the hard contributions and verify
        // the actual point set whenever this relaxed score is zero.
        int sum=0;
        for(int a:S){
            int got=0;
            for(int b:S)if(a!=b){if(banned(a,b)){got++;sum+=(a<b);}
                if(a<b){
                    auto p=links[M*a+b];
                    for(uint32_t q=p.first;q<p.last;q++){
                       int c=common[q];
                       if(pos[c]>=0&&b<c)sum++;
                    }
                }
            }
            must(got<=damage(a));
        }
        must(sum==energy,"hard score");
        if(energy==0)must(!unit.direct(actual()),"invalid reduced set");
    }
    void normalize(){
        vector<pair<int,int>> lost;
        while(energy){
            int a=pivot(-1,false,false);
            if(!damage(a)){for(int b:S)if(damage(b)){a=b;break;}}
            lost.emplace_back(a,birth[a]);remove1(a);
        }
        show(2);
        for(auto q=lost.rbegin();q!=lost.rend();++q){enter(q->first);birth[q->first]=q->second;}
    }
    void monitor(){
        int e=value();hist[min(1023,e)]++;
        pairs[min(50,energy)][min(50,tails)]++;
        if(energy<=recorder&&tails<=allow+2){
            auto t=S;sort(t.begin(),t.end());
            if(rare.insert(t).second){
                rarelog<<iter<<'\t'<<energy<<'\t'<<tails<<'\t'<<4*goal;
                for(int q:t)rarelog<<'\t'<<q;
                rarelog<<'\n';
            }
        }
        if(!energy)show(1);
        if(energy<=4&&4*(goal-1)>=min(out.keep,out.maxK+1)){
            for(int a:S)if(damage(a)==energy&&energy>0)show(3,a);
        }
        int grade=energy+max(0,tails-allow);
        if(grade<glow){
            glow=grade;
            auto pts=expand(S);
            if(tails&&allow){
                int q=-1;for(int a:S)if(degree[a]&&(q<0||degree[a]>degree[q]))q=a;
                for(int j:{1,3})pts.erase(lower_bound(pts.begin(),pts.end(),pt[q][j]));
            }
            int tr=unit.direct(pts);
            if(grade>0){
                must(tr>0,"reduced score incorrect");
                out.nears<<iter<<'\t'<<cpu()-out.t0<<'\t'<<pts.size()<<'\t'<<grade<<'\t'<<tr;
                for(int z:pts)out.nears<<'\t'<<z;
                out.nears<<endl;
                out.progress<<iter<<'\t'<<cpu()-out.t0<<"\tnear\t"<<pts.size()<<'\t'<<grade<<'\t'<<tr<<'\t'<<energy<<','<<tails<<endl;
            }else must(!tr);
            normalize();
        }
    }
    void step(){
        if(mix&2){
            auto i=sig&(trace.size()-1);
            if(trace[i]==sig&&iter-visited[i]<75){cycles++;heat=4+pick(6);}
            trace[i]=sig;visited[i]=iter;
            if(heat)heat--;
        }
        int before=value(),a,b,pert=heat?eps+540:eps;bool age=mode==2||mode==4||(mode==5&&freq(6500));
        if(mode==3||(mode==4&&freq(1350))){
            b=selectOne(pert);int pred=8*cost[b]+potential(tails+opens(b))-potential(tails);
            enter(b);must(value()==before+pred,"choose before removal");
            a=pivot(b,freq(heat?3500:1100),age);
            auto z=value()-loss(a);remove1(a);must(value()==z);forbid(a);
        }else{
            if(!before||freq(heat?350:20))a=S[pick(int(S.size()))];
            else a=pivot(mode==1?prev:-1,freq(heat?3800:(age?550:1500)),age);
            int after=before-loss(a);remove1(a);must(value()==after);forbid(a);
            b=selectOne(pert);int pred=8*cost[b]+potential(tails+opens(b))-potential(tails);
            enter(b);must(value()==after+pred,"choose after removal");
        }
        prev=b;
    }
    void run(int T,double seconds){
        auto t=cpu();
        for(iter=0;iter<=T;iter++){
            monitor();
            if(!(iter%1000000)){
                verify();
                out.progress<<iter<<'\t'<<cpu()-t<<"\tmonitor\t"<<4*goal-2*allow<<'\t'<<value()<<"\t-\t"<<energy<<','<<tails<<','<<glow<<','<<cycles<<','<<rare.size()<<endl;
            }
            if(iter==T||(!(iter&4095)&&seconds&&cpu()-t>=seconds))break;
            step();
        }
        verify();normalize();
        hlog<<"hard\ttails\tfrequency\n";
        for(int i=0;i<=50;i++)for(int j=0;j<=50;j++)if(pairs[i][j])hlog<<i<<'\t'<<j<<'\t'<<pairs[i][j]<<'\n';
        for(int i=0;i<1024;i++)if(hist[i])cerr<<"hist "<<i<<" "<<hist[i]<<'\n';
        must(bool(hlog)&&bool(rarelog));out.finish(iter,flips);
    }
};
int main(int ac,char** av){
    try{
        must(ac==15);
        Split z(stoi(av[1]),stoi(av[2]),stoull(av[3]),stoi(av[4]),stoi(av[5]),stoi(av[6]),stoi(av[7]),av[8],stoi(av[11]),stoi(av[12]),stoi(av[13]),stoi(av[14]));
        z.run(stoi(av[9]),stod(av[10]));
    }catch(exception& e){cerr<<"fatal "<<e.what()<<endl;return 2;}
}
