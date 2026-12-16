// Nested constraints with waste recycling. Collect the occupancy of all time steps,
// not just the last state of each reversible trajectory. All clocks have fixed length.
// Uniform reservoir replacement (including inherited root labels) controls memory.
#include "levelbase.hpp"
struct Stream:Levels{
    struct Pick{vector<int> ids;int parent;};
    int emphasis;
    vector<Pick> box;
    ofstream logstream{"paths.tsv"};
    Stream(int n,U seed,int count,int keep,int Pop,int heat,int duration,int b,int high,int emphasis):
        Levels(n,seed,count,keep,Pop,heat,duration,b,high),emphasis(emphasis),box(Pop){
        logstream<<"rep\tbudget\tnext\tentries\tdenominator\treservoir\tunique\troots\tlow\tactive\tjumps\tmoves\tlog10\tcpu\n";
        must(emphasis>=0&&emphasis<=20000);
    }
    void draw(int slot,int label){
        if(slot<Nr){box[slot].ids=S;box[slot].parent=label;}
    }
    void refill(int count){
        // When fewer than Nr visits survive, retain all of them and
        // refill each missing slot from the uniform empirical measure.
        int keep=min(count,Nr);
        must(keep>0);
        for(int i=0;i<Nr;i++){
            int q=i<keep?i:randbelow(keep);
            if(i<keep){loadv(box[q].ids);use(a[i]);a[i].root=box[q].parent;}
            else a[i]=a[q];
        }
    }
    void cycle(){
        ++trial;double t0=cpu();double logZ=0;
        int low=INT32_MAX;
        for(int i=0;i<k;i++)logZ+=log10(double(M-i)/(i+1));
        double obs=logZ;
        int B=-1,goal=top;
        while(true){
            int span=B<0?1:stepcount+int((1LL*stepcount*emphasis)/(B*B));
            must(1LL*span*Nr<INT32_MAX);
            int count=0;
            auto pc=active,pm=moves,pp=versus;
            for(int i=0;i<Nr;i++){
                if(B<0)uniform(a[i],i);
                use(a[i]);
                if(B>=0)must(energy<=B);
                for(int j=0;j<span;j++){
                    auto prev=moves;
                    if(B>=0)transition(B);
                    if(!j||moves>prev)seen(low);
                    if(energy<=goal){
                        int slot=count<Nr?count:randbelow(count+1);
                        draw(slot,a[i].root);count++;
                    }
                }
                if(i==0)test();
                use(a[i]);
            }
            int keep=min(count,Nr);
            set<vector<int>> unique;set<int> roots;
            for(int i=0;i<keep;i++){
                auto v=box[i].ids;
                sort(v.begin(),v.end());unique.insert(v);
                roots.insert(box[i].parent);
            }
            if(!count)obs=-INFINITY;else obs+=log10(double(count)/(Nr*span));
            logstream<<trial<<'\t'<<B<<'\t'<<goal<<'\t'<<count<<'\t'<<Nr*span<<'\t'<<keep<<'\t'<<unique.size()<<'\t'<<roots.size()<<'\t'<<low
                <<'\t'<<active-pc<<'\t'<<versus-pp<<'\t'<<moves-pm<<'\t'<<setprecision(15)<<obs<<'\t'<<cpu()-t0<<endl;
            if(!count||!goal){
                total<<trial<<'\t'<<!!count<<'\t'<<setprecision(15)<<logZ<<'\t'<<obs<<'\t'<<low<<'\t'<<unique.size()<<'\t'<<cpu()-t0<<'\t'<<draws<<endl;
                break;
            }
            refill(count);
            B=goal;goal=max(0,B-max(1,B/split));
        }
        out.progress<<trials<<'\t'<<cpu()-out.t0<<"\tmonitor\t"<<4*k<<'\t'<<low<<"\t-\t"<<trial<<endl;
        must(logstream&&total);
    }
};
int main(int argc,char **argv){
    try{
        must(argc==15,"n r seed target keep lambda population empty steps 0 split top repetitions emphasis");
        must(stoi(argv[2])==4&&string(argv[8])=="empty"&&stoi(argv[10])==0);
        Stream e(stoi(argv[1]),stoull(argv[3]),stoi(argv[4]),stoi(argv[5]),stoi(argv[7]),stoi(argv[6]),stoi(argv[9]),stoi(argv[11]),stoi(argv[12]),stoi(argv[14]));
        for(int j=0;j<stoi(argv[13]);j++)e.cycle();
        e.out.finish(e.trials,e.flips);
    }catch(exception& e){cerr<<"error "<<e.what()<<endl;return 1;}
}
