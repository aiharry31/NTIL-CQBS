// Input is a nonempty legal union of quarter-turn orbits; retain the entire input.
// Traces use x*n+y throughout. This observer consumes no search random numbers.
#pragma once
struct OrbitLift {
    Geometry& g;
    Geometry& cells;
    int limit;
    vector<uint8_t> closed,old;
    vector<int> open,part;
    vector<U> forbid;
    vector<vector<int>> win;
    int high=0;
    long long steps=0;
    explicit OrbitLift(Geometry& g,Geometry& c,int cap):g(g),cells(c),limit(cap),closed(g.M),old(g.N){
        must(g.r==4&&cells.r==1&&g.n==cells.n&&limit>0&&limit<=44);
    }
    void available(const vector<int>& v){
        must(!v.empty(),"nonempty orbits needed");
        fill(closed.begin(),closed.end(),0);open.clear();
        auto deny=[&](int z){closed[z]=1;};
        for(int a:v){
            deny(a);
            g.line(g.padded[a][0],g.padded[a][1],deny);
            g.line(g.padded[a][0],g.padded[a][2],deny);
            for(int b:v)if(a<b)g.together(a,b,deny);
        }
        // Symmetry takes care of the other representatives. On odd boards the
        // centre is already on every line through a pair of antipodal points.
        for(int b=0;b<g.M;b++)if(!closed[b])for(int j=0;j<4;j++)open.push_back(g.pt[b][j]);
    }
    bool safe(int p)const{
        int x=p/g.n,y=p%g.n;
        for(int a:part)for(int b:part)if(a<b)
            if((a/g.n-x)*(b%g.n-y)==(a%g.n-y)*(b/g.n-x))return false;
        return true;
    }
    void grow(U mask){
        steps++;
        if((int)part.size()>high){win.clear();high=part.size();}
        if(int(part.size())==high)win.push_back(part);
        while(mask&&int(part.size())+popcount(mask)>=high){
            int i=countr_zero(mask);mask&=mask-1;
            if(!safe(open[i]))continue;
            part.push_back(open[i]);grow(mask&~forbid[i]);part.pop_back();
        }
    }
    bool extend(const vector<int>& v){
        win.clear();high=0;steps=0;part.clear();
        available(v);
        int m=open.size();
        if(!m)return true;
        if(m>limit){
           // A lower witness only. No claim to have found all completions.
           high=2;
           for(int i=0;i<m;i+=4)for(int j=0;j<2;j++)win.push_back({open[i+j],open[i+j+2]});
           return false;
        }
        fill(old.begin(),old.end(),0);
        for(int a:v)for(int j=0;j<4;j++)old[g.pt[a][j]]=1;
        forbid.assign(m,0);
        for(int i=0;i<m;i++)for(int j=0;j<i;j++){
            bool bad=false;
            cells.line(cells.site[open[i]],cells.site[open[j]],[&](int q){bad|=old[q]!=0;});
            if(bad){forbid[i]|=U(1)<<j;forbid[j]|=U(1)<<i;}
        }
        grow((U(1)<<m)-1);
        must(high>=2&&!win.empty(),"antipodal pair must fit");
        return true;
    }
};
struct Collector {
    Geometry& g;
    Geometry cells;
    Archive out;
    OrbitLift lift;
    int cutoff;
    set<vector<int>> visited;
    ofstream log{"complete.tsv"};
    ofstream builds{"augment.tsv"};
    long long count=0,ext=0,large=0;
    Collector(Geometry& a,int keep,int monitor,int width):
       g(a),cells(g.n,1),out(cells,keep),lift(g,cells,width),cutoff(monitor){
        must(cutoff>=8&&cutoff<=2*g.n);
        log<<"id\tstep\tk\tfree\textra\tsolutions\tcomplete\tnodes\torbits\n";
        builds<<"id\tstep\tk\tadded_sites\tall_sites\n";
    }
    void note(const vector<int>& proposal,long long t,int code){
        if(proposal.empty())return;
        vector<int> core4;
        for(int a:proposal)if(!g.light(a))core4.push_back(a);
        if(core4.size()!=proposal.size()){
            must(core4.size()+1==proposal.size(),"two half-pairs on one ray");
            out.valid(g.expand(proposal),t,21);
        }
        const vector<int>& v=core4;
        int base=int(v.size())*4;
        if(!base)return;
        if(base>out.maxK||base>=out.keep)out.valid(g.expand(v),t,code);
        if(base<cutoff)return;
        vector<int> key=v;sort(key.begin(),key.end());
        if(!visited.insert(key).second)return;
        count++;
        bool full=lift.extend(key);if(!full)large++;
        log<<count<<'\t'<<t<<'\t'<<base<<'\t'<<lift.open.size()<<'\t'<<lift.high<<'\t'<<lift.win.size()<<'\t'<<full<<'\t'<<lift.steps<<'\t';
        for(int a:key)log<<a<<' ';
        log<<'\n';
        for(auto add:lift.win){
            ++ext;
            vector<int> u=g.expand(v);u.insert(u.end(),add.begin(),add.end());sort(u.begin(),u.end());
            if(base+lift.high>=out.keep||base+lift.high>out.maxK){
                builds<<count<<'\t'<<t<<'\t'<<u.size()<<'\t';
                for(int p:add)builds<<p<<',';
                builds<<'\t';for(int p:u)builds<<p<<' ';builds<<'\n';
            }
            out.valid(u,t,11);
        }
    }
    void finish(){
        log.flush();builds.flush();must(log&&builds);
        cerr<<"seeds "<<count<<" augmented "<<ext<<" large "<<large<<endl;
    }
};
