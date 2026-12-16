// Nested co-linearity budgets for labelled C4 sets.
// This is an estimator for a restricted counting problem. A zero estimate
// is not a proof. Exact counts of valid output boards are verified separately.
#include "dense.hpp"
#include <iomanip>
struct Sample{
    vector<int> ids,loc;
    vector<int16_t> costs;
    int e=0,root=-1;
};
struct Levels:Dense{
    int k,Nr,lambda,stepcount,split,top,minE=INT32_MAX;
    long long trials=0,draws=0,moves=0,active=0,versus=0,escapes=0;
    vector<Sample> a;
    vector<int> opts,wt;
    Archive out;
    ofstream stats{"stages.tsv"},total{"replicas.tsv"};
    int trial=0;
    Levels(int n,U seed,int count,int keep,int Pop,int heat,int duration,int b,int high):
         Dense(n,4,seed,3),k(count/4),Nr(Pop),lambda(heat),stepcount(duration),split(b),top(high),
         a(Pop),opts(M),wt(M),out(*this,keep){
        must(k*4==count&&k>1&&count<=2*n&&Pop>=2&&heat>=0&&heat<=96&&duration>0&&split>=1&&high>=0&&high<=6000);
        for(auto &v:a){v.loc.resize(M);v.costs.resize(M);v.ids.reserve(k);}
        stats<<"rep\tbudget\tkept\tN\ttypes\tancestors\tmin_in\tmin_out\tvisits\tactive\tjumps\tmoves\tlog10\tcpu\n";
        total<<"rep\tfinished\tlog10_initial\tlog10_estimate\tminE\ttypes\tcpu\tdraws\n";
    }
    // Exact uniform draw on [0,m) under the idealization of independent uniform 32-bit words.
    int randbelow(int m){
        must(m>0);uint32_t b=m,g=uint32_t(-b)%b;
        while(true){uint32_t r=next();draws++;if(r>=g)return int(r%b);}
    }
    void use(Sample& s){
        s.ids.swap(S);s.loc.swap(pos);s.costs.swap(cost);swap(energy,s.e);
    }
    void uniform(Sample &v,int id){
        S.clear();energy=0;fill(pos.begin(),pos.end(),-1);fill(cost.begin(),cost.end(),0);
        while(int(S.size())<k){int t=randbelow(M);if(pos[t]<0)put(t);}
        v.root=id;use(v);
    }
    // Pivot weight w(e)=1+lambda*e, normalization k+3*lambda*B
    // independent of current state. Left-over weight stays in place.
    void transition(int B){
        ++trials;
        int i=randbelow(k+3*lambda*B),u=-1;
        for(int v:S){
            i-=1+lambda*damage(v);
            if(i<0){u=v;break;}
        }
        if(u<0)return;
        ++active;
        int orig=energy,r=damage(u);
        take(u);
        must(energy==orig-r&&cost[u]==r);
        int hi=B-energy;
        must(hi>=r&&hi<8192);
        int count=0,W=0;
        for(int j=0;j<M;j++)if(j!=u&&cost[j]<=hi){
            int b=1+lambda*cost[j];
            W+=b;opts[count]=j;wt[count++]=W;
        }
        if(W==0){put(u);return;}
        ++versus;
        int rank=randbelow(W);
        int v=opts[upper_bound(wt.begin(),wt.begin()+count,rank)-wt.begin()];
        int R=W+lambda*(r-cost[v]); // reverse proposal mass (excludes v)
        must(R>0&&pos[v]<0&&cost[v]<=hi);
        if(W>=R||randbelow(R)<W){put(v);moves++;if(energy<orig)escapes++;}
        else put(u);
        must(energy<=B&&int(S.size())==k);
    }
    void seen(int &lo){
        if(energy<=lo){
            lo=energy;
            if(!energy)out.valid(S,trials);
            if(energy<minE){
                minE=energy;
                if(energy){
                    test();out.near(*this,trials);
                    auto prior=S;
                    while(energy){
                        int best=-1,w=0;
                        for(int x:S)if(damage(x)>w)w=damage(x),best=x;
                        must(best>=0);take(best);
                    }
                    out.valid(S,trials,1);
                    loadv(prior);
                }
            }
        }
    }
    void one(){
        ++trial;double t0=cpu();
        for(int i=0;i<Nr;i++)uniform(a[i],i);
        double logZ=0;for(int i=0;i<k;i++)logZ+=log10(double(M-i)/(i+1));
        double obs=logZ;
        int low=INT32_MAX,distinct=0;
        // Deterministic budgets. No choice of level or effort uses the observed samples.
        for(int B=top;;B=max(0,B-max(1,B/split))){
            vector<int> surv,dead;
            set<int> orig;
            set<vector<int>> unique;
            int before=INT32_MAX,after=INT32_MAX;
            for(int i=0;i<Nr;i++){
                before=min(before,a[i].e);
                if(a[i].e<=B){
                    surv.push_back(i);orig.insert(a[i].root);
                    auto v=a[i].ids;sort(v.begin(),v.end());unique.insert(v);
                }else dead.push_back(i);
            }
            distinct=int(unique.size());
            low=min(low,before);
            if(surv.empty())obs=-INFINITY;else obs+=log10(double(surv.size())/Nr);
            auto pt=trials,pc=active,pm=moves,pp=versus;
            if(!surv.empty()){
                for(int i:dead)a[i]=a[surv[randbelow(int(surv.size()))]];
                for(int i=0;i<Nr;i++){
                    use(a[i]);seen(low);
                    int cnt=B?stepcount:0;
                    for(int j=0;j<cnt;j++){
                        transition(B);seen(low);
                    }
                    after=min(after,energy);
                    if(i==0)test();
                    use(a[i]);
                }
            }
            stats<<trial<<'\t'<<B<<'\t'<<surv.size()<<'\t'<<Nr<<'\t'<<unique.size()<<'\t'<<orig.size()<<'\t'<<before<<'\t'<<(after==INT32_MAX?-1:after)
                <<'\t'<<trials-pt<<'\t'<<active-pc<<'\t'<<versus-pp<<'\t'<<moves-pm<<'\t'<<setprecision(14)<<obs<<'\t'<<cpu()-t0<<endl;
            if(B==0||surv.empty()){
                total<<trial<<'\t'<<int(!surv.empty())<<'\t'<<setprecision(15)<<logZ<<'\t'<<obs<<'\t'<<low<<'\t'<<distinct<<'\t'<<cpu()-t0<<'\t'<<draws<<endl;
                break;
            }
        }
        out.progress<<trials<<'\t'<<cpu()-out.t0<<"\tmonitor\t"<<4*k<<'\t'<<low<<"\t-\t"<<trial<<endl;
        must(stats&&total);
    }
};
