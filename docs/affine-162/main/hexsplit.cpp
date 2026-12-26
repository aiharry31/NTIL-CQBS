// Use the relaxed geometry and search from hex.cpp, partition by first chosen
// orbit, including the preceding skipped labels. No paths selected by heuristics are omitted.
#include <filesystem>
#include <string>
#define main old_hex_exec
#include "hex.cpp"
#undef main
double tm0(){return chrono::duration<double>(chrono::steady_clock::now().time_since_epoch()).count();}
int main(int ac,char**av){
    assert(ac==8);
    int r=stoi(av[1]),mode=stoi(av[2]),k=stoi(av[3]),lo=stoi(av[4]),end=stoi(av[5]),seconds=stoi(av[6]);
    double begin=tm0();
    assert(k>0&&3*k<=r&&0<=lo&&lo<end&&seconds>=0&&seconds<=260);
    Search a(r,mode);
    int skips=r-3*k;
    M v=a.all;L labels=(1ULL<<r)-1;
    int id=0;
    while(skips>=0){
        int b=-1,low=a.n+1;
        for(L z=labels;z;z&=z-1){
            int i=countr_zero(z),n=a.meet[i].count(v);
            if(n<low)b=i,low=n;
        }
        assert(b>=0);
        M h=v;
        for(int j=0;j<W;j++)h.w[j]&=a.meet[b].w[j];
        for(int i:h.get()){
            int job=id++;
            if(job<lo||job>=end)continue;
            if(seconds&&(tm0()-begin>=seconds||filesystem::exists(av[7]))){
                cout<<"PAUSE "<<job<<endl;return 0;
            }
            double t=tm0();a.steps=0;
            if(seconds){
                a.path[0]=i;M w=v;w.cut(a.ban[i]);
                a.visit(w,labels^a.o[i].mask,skips,1,k);
            }
            assert(!a.stop);
            cout<<"ticket "<<job<<" "<<b+1<<" "<<a.o[i].a<<" "<<a.o[i].b<<" "<<skips<<" "<<a.steps<<" "<<(a.hit?"YES":seconds?"NO":"LIST")<<" "<<tm0()-t<<endl;
            if(a.hit)return 10;
        }
        v.cut(a.meet[b]);labels^=1ULL<<b;--skips;
    }
    cout<<"TOTAL "<<id<<endl;
    return 0;
}
