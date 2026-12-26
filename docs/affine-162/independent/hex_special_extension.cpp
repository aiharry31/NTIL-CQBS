// Full-orbit geometry for one six-point orbit of each kind.
#define main independent_ordinary_entry
#include "hex_independent.cpp"
#undef main

#include <tuple>

struct SpecialOrbit {
    int type, parameter;
};

using PairMenu=std::bitset<1176>;

struct Extension {
    Search base;
    int side, size, goal;
    std::vector<std::vector<P>> groups;
    std::vector<int> point_owner, path;
    std::vector<SpecialOrbit> special;
    std::vector<std::bitset<649>> unavailable;
    std::vector<Mask> ordinary, can_add;
    std::vector<std::vector<Mask>> mixed;
    std::vector<std::pair<int,int>> pair_choice;
    std::vector<PairMenu> menu_by_orbit, blocked_menu;
    std::vector<std::uint64_t> single_I_mask, blocked_I;
    int one=-1,two=-1;
    std::uint64_t nodes=0;
    std::uint64_t pair_count=0, special_compatible=0, candidates_size=0, candidates_labels=0, candidates_color=0;

    Extension(int radius,int wanted,int budget)
        : base(radius,wanted,budget), side(radius),size(int(base.orbit.size())),
          goal(wanted),point_owner(base.owner) {
        for (const auto& src : base.orbit) groups.push_back(src.points);
        for (int a=1;a<=radius;++a) add_special(1,a,{-a,0,a});
        for (int a=1;2*a<=radius;++a) add_special(2,a,{-2*a,a,a});
        unavailable.resize(groups.size());
        build_full_pairs();
        build_cross_constraints();
    }

    void add_special(int type,int parameter,std::array<int,3> v) {
        std::set<P> points;
        do {
            for (int s : {-1,1}) points.insert({s*v[0],s*v[1]});
        } while (std::next_permutation(v.begin(),v.end()));
        assert(points.size()==6);
        for (P p : points) {
            assert(base.inside(p) && point_owner[base.index(p)]<0);
            point_owner[base.index(p)]=int(groups.size());
        }
        groups.emplace_back(points.begin(),points.end());
        special.push_back({type,parameter});
    }

    template<class F> void walk(P p,P q,F accept) const {
        const auto d=Search::primitive({q[0]-p[0],q[1]-p[1]});
        for (int s : {-1,1}) {
            P x{p[0]+s*d[0],p[1]+s*d[1]};
            while (base.inside(x)) {
                if (x!=q) {
                    const int owner=point_owner[base.index(x)];
                    if (owner>=0) accept(owner);
                }
                x[0]+=s*d[0];
                x[1]+=s*d[1];
            }
        }
    }

    static bool collinear(P p,P q,P r) {
        return (q[0]-p[0])*(r[1]-p[1])==(r[0]-p[0])*(q[1]-p[1]);
    }

    static bool exact(const std::vector<P>& points) {
        for (std::size_t i=0;i<points.size();++i)
            for (std::size_t j=i+1;j<points.size();++j)
                for (std::size_t k=j+1;k<points.size();++k)
                    if (collinear(points[i],points[j],points[k])) return false;
        return true;
    }

    void build_full_pairs() {
        for (int i=0;i<int(groups.size());++i) {
            base.check_budget();
            const auto& points=groups[i];
            unavailable[i].set(i);
            assert(exact(points));
            for (std::size_t q=1;q<points.size();++q) {
                walk(points.front(),points[q],[&](int j) {
                    assert(j!=i);
                    unavailable[i].set(j);
                    unavailable[j].set(i);
                });
            }
        }

        ordinary.resize(size);
        for (int i=0;i<size;++i) for (int j=0;j<i;++j) {
            if (unavailable[i][j]) continue;
            assert(base.compatible[i][j]);
            ordinary[i].set(j);
            ordinary[j].set(i);
            ++pair_count;
        }

        for (int i=size;i<int(groups.size());++i)
            for (int j=i+1;j<int(groups.size());++j) {
                auto points=groups[i];
                points.insert(points.end(),groups[j].begin(),groups[j].end());
                assert(exact(points)==!unavailable[i][j]);
            }
    }

    void build_cross_constraints() {
        can_add.resize(special.size());
        mixed.assign(special.size(),std::vector<Mask>(size));
        for (int s=0;s<int(special.size());++s) {
            base.check_budget();
            const auto p=groups[size+s].front();
            for (int i=0;i<size;++i) {
                if (unavailable[size+s][i]) continue;
                can_add[s].set(i);
                for (P q : groups[i]) walk(p,q,[&](int j) {
                    if (j<size && ordinary[i][j] && !unavailable[size+s][j]) mixed[s][i].set(j);
                });
            }
            for (int i=0;i<size;++i) for (int j=0;j<i;++j)
                assert(mixed[s][i][j]==mixed[s][j][i]);
        }
    }

    Mask neighbors(int e) {
        Mask allowed=ordinary[e];
        if (one>=0) allowed &= ~mixed[one][e];
        if (two>=0) allowed &= ~mixed[two][e];
        for (int p : path) allowed &= ~base.triple_mask(e,p);
        return allowed;
    }

    int colors(Mask live,std::array<int,576>& order,std::array<int,576>& color) {
        int total=0,k=0;
        while (live.first()>=0) {
            ++k;
            auto cls=live;
            for (int e=cls.first();e>=0;e=cls.first()) {
                cls.reset(e);
                live.reset(e);
                cls &= ~neighbors(e);
                order[total]=e;
                color[total++]=k;
            }
        }
        return total;
    }

    bool search(Mask live) {
        if ((++nodes & ((1u<<14)-1))==0) base.check_budget();
        const int need=goal-int(path.size());
        if (need==0) return true;
        if (live.count()<need) return false;
        if (need==1) {
            path.push_back(live.first());
            return true;
        }
        std::array<int,576> order,limits;
        const int total=colors(live,order,limits);
        for (int i=total-1;i>=0;--i) {
            if (limits[i]<need) break;
            const int e=order[i];
            const Mask child=live&neighbors(e);
            path.push_back(e);
            if (search(child)) return true;
            path.pop_back();
            live.reset(e);
        }
        return false;
    }

    Mask candidate_mask() const {
        Mask m=can_add[one]&can_add[two];
        const P p=groups[size+one].front();
        for (P q:groups[size+two]) walk(p,q,[&](int e) {
            if (e<size) m.reset(e);
        });
        return m;
    }

    void print_point_certificate() const {
        std::vector<P> pts=groups[size+one];
        pts.insert(pts.end(),groups[size+two].begin(),groups[size+two].end());
        for (int i : path) pts.insert(pts.end(),groups[i].begin(),groups[i].end());
        assert(std::set<P>(pts.begin(),pts.end()).size()==pts.size() && exact(pts));
        std::sort(pts.begin(),pts.end());
        std::cout<<"witness_size "<<pts.size()<<"\n";
        for (const auto& p:pts) std::cout<<"POINT "<<p[0]<<" "<<p[1]<<"\n";
        std::cout<<std::flush;
    }

    PairMenu& menu_block(int i,int j) {
        if (i>j) std::swap(i,j);
        return blocked_menu[std::size_t(j)*(j-1)/2+i];
    }

    PairMenu prepare_joint() {
        std::vector<PairMenu> menus_containing(special.size());
        menu_by_orbit.resize(size);
        PairMenu all;
        for (one=0;one<side;++one) for (two=side;two<int(special.size());++two) {
            if (unavailable[size+one][size+two]) continue;
            const Mask live=candidate_mask();
            if (live.count()<goal) continue;
            const int j=int(pair_choice.size());
            all.set(j);
            menus_containing[one].set(j);
            menus_containing[two].set(j);
            pair_choice.emplace_back(one,two);
            for (int e=0;e<size;++e) if (live[e]) menu_by_orbit[e].set(j);
        }
        one=two=-1;
        blocked_menu.resize(std::size_t(size)*(size-1)/2);
        for (int j=0;j<size;++j) for (int i=0;i<j;++i) if (ordinary[i][j]) {
            auto& restrictions=menu_block(i,j);
            for (int s=0;s<int(special.size());++s)
                if (mixed[s][i][j]) restrictions |= menus_containing[s];
        }
        return all;
    }

    bool joint_search(Mask live,const PairMenu& available) {
        if ((++nodes & ((1u<<14)-1))==0) base.check_budget();
        const int need=goal-int(path.size());
        if (need==0) {
            for (int i=0;i<int(pair_choice.size());++i) if (available[i]) {
                std::tie(one,two)=pair_choice[i];
                return true;
            }
            assert(false);
        }
        if (live.count()<need) return false;
        std::array<int,576> order,limits;
        const int total=colors(live,order,limits);
        for (int i=total-1;i>=0;--i) {
            if (limits[i]<need) break;
            const int e=order[i];
            auto next=available&menu_by_orbit[e];
            for (int j : path) next &= ~menu_block(j,e);
            if (next.any()) {
                const auto child=live&neighbors(e);
                path.push_back(e);
                if (joint_search(child,next)) return true;
                path.pop_back();
            }
            live.reset(e);
        }
        return false;
    }

    void joint(int start,int end) {
        const auto all=prepare_joint();
        // Partition by whether the penultimate positive label occurs among ordinary orbits.
        const int pivot=side-2;
        Mask all_orbits;
        for (int i=0;i<size;++i) all_orbits.set(i);
        const int slots=1+base.by_label[pivot].count();
        std::cout<<"joint_scope "<<side<<" "<<goal<<" ordinary "<<size<<" full_pairs "<<pair_count
                 <<" special_pairs "<<pair_choice.size()<<" pivot "<<pivot+1<<" slots "<<slots<<std::endl;
        int slot=0;
        auto work=[&](int e,const Mask& live,const PairMenu& menu) {
            std::cout<<"joint_ticket "<<slot<<" "<<e<<std::endl;
            const int selected=slot++;
            if (selected<start || selected>=end) return false;
            path.clear();
            if (e>=0) path.push_back(e);
            base.check_budget();
            const auto before=nodes;
            const bool found=menu.any() && joint_search(live,menu);
            std::cout<<"joint_end "<<selected<<" "<<e<<" nodes "<<nodes-before<<" "
                     <<(found?"YES":"NO")<<std::endl;
            if (found) {
                std::cout<<"special_witness "<<special[one].parameter<<" "<<special[two].parameter<<std::endl;
                print_point_certificate();
            }
            return found;
        };
        if (work(-1,all_orbits&~base.by_label[pivot],all)) return;
        for (int e : base.slots[pivot])
            if (work(e,ordinary[e],menu_by_orbit[e])) return;
        assert(slot==slots);
        std::cout<<"joint_complete "<<slot<<" nodes "<<nodes<<std::endl;
    }

    std::uint64_t forbidden_I_pair(int i,int j) const {
        if (i>j) std::swap(i,j);
        return blocked_I[std::size_t(j)*(j-1)/2+i];
    }

    using Menus=std::array<std::uint64_t,576>;
    using Rows=std::array<std::array<std::uint64_t,9>,576>;

    bool fixed_search(Mask live,std::uint64_t possible_I,
                      const Menus* parent_menu=nullptr,const Rows* parent_edges=nullptr,
                      int previous=-1) {
        if ((++nodes & ((1u<<14)-1))==0) base.check_budget();
        const int need=goal-int(path.size());
        assert(need>0);
        if (live.count()<need) return false;

        Menus available;
        Rows adjacency;
        Labels covered=0, maxima=0;
        for (Mask rest=live;rest.first()>=0;) {
            const int e=rest.first();
            rest.reset(e);
            std::uint64_t menu=possible_I&single_I_mask[e];
            if (parent_menu) menu=possible_I&(*parent_menu)[e]&~forbidden_I_pair(previous,e);
            if (!menu) {
                live.reset(e);
                continue;
            }
            available[e]=menu;
            covered |= base.orbit[e].labels;
            maxima |= std::bit_floor(base.orbit[e].labels);
            if (need==1) {
                path.push_back(e);
                one=std::countr_zero(menu);
                return true;
            }
            Mask neighbors_here;
            if (parent_edges) {
                neighbors_here.words=(*parent_edges)[e];
                neighbors_here &= ~base.triple_mask(previous,e);
            } else {
                neighbors_here=ordinary[e]&~mixed[two][e];
            }
            adjacency[e]=neighbors_here.words;
        }
        const int pool=live.count();
        if (pool<need || std::popcount(covered)<3*need || std::popcount(maxima)<need) return false;

        const bool refine=pool<=65;
        std::array<int,576> order,limits;
        int length=0,color=0;
        Mask uncolored=live;
        while (uncolored.first()>=0) {
            ++color;
            Mask independent=uncolored;
            for (int e=independent.first();e>=0;e=independent.first()) {
                independent.reset(e);
                uncolored.reset(e);
                Mask edge;
                edge.words=adjacency[e];
                if (!refine) independent &= ~edge;
                else {
                    for (Mask maybe=independent&edge;maybe.first()>=0;) {
                        const int j=maybe.first();
                        maybe.reset(j);
                        if (available[e]&available[j]&~forbidden_I_pair(e,j)) independent.reset(j);
                    }
                }
                order[length]=e;
                limits[length++]=color;
            }
        }
        for (int i=length-1;i>=0;--i) {
            if (limits[i]<need) break;
            const int e=order[i];
            Mask edge;
            edge.words=adjacency[e];
            const auto child=live&edge;
            path.push_back(e);
            if (fixed_search(child,available[e],&available,&adjacency,e)) return true;
            path.pop_back();
            live.reset(e);
        }
        return false;
    }

    void by_fixed_II(int start,int end) {
        blocked_I.resize(std::size_t(size)*(size-1)/2);
        for (int j=0;j<size;++j) for (int i=0;i<j;++i) if (ordinary[i][j]) {
            auto& restriction=blocked_I[std::size_t(j)*(j-1)/2+i];
            for (int s=0;s<side;++s) if (mixed[s][i][j]) restriction |= std::uint64_t(1)<<s;
        }
        std::cout<<"fixed_scope "<<side<<" "<<goal<<" ordinary "<<size<<" full_pairs "<<pair_count
                 <<" special_II_cases "<<side/2<<std::endl;
        for (int parameter=start;parameter<end;++parameter) {
            base.check_budget();
            assert(1<=parameter && parameter<=side/2);
            two=side+parameter-1;
            single_I_mask.assign(size,0);
            std::uint64_t all=0;
            Mask live;
            for (one=0;one<side;++one) {
                if (unavailable[size+one][size+two]) continue;
                auto choices=candidate_mask();
                if (choices.count()<goal) continue;
                const auto flag=std::uint64_t(1)<<one;
                all |= flag;
                for (int e=choices.first();e>=0;e=choices.first()) {
                    choices.reset(e);
                    single_I_mask[e] |= flag;
                    live.set(e);
                }
            }
            path.clear();
            one=-1;
            const auto before=nodes;
            std::cout<<"fixed_start "<<parameter<<" I_count "<<std::popcount(all)
                     <<" ordinary_candidates "<<live.count()<<std::endl;
            const bool found=all && fixed_search(live,all);
            std::cout<<"fixed_end "<<parameter<<" nodes "<<nodes-before<<" "
                     <<(found?"YES":"NO")<<std::endl;
            if (found) {
                std::cout<<"special_witness "<<special[one].parameter<<" "<<special[two].parameter<<std::endl;
                print_point_certificate();
                return;
            }
        }
        std::cout<<"fixed_complete "<<start<<" "<<end<<" nodes "<<nodes<<std::endl;
    }

    void run(int start,int end,bool plan_only) {
        std::cout<<"scope "<<side<<" "<<goal<<" ordinary "<<size<<" full_pairs "<<pair_count
                 <<" special_I "<<side<<" special_II "<<side/2<<std::endl;
        int index=0;
        for (one=0;one<int(special.size());++one) if (special[one].type==1)
            for (two=0;two<int(special.size());++two) if (special[two].type==2) {
                base.check_budget();
                if (unavailable[size+one][size+two]) continue;
                ++special_compatible;
                const Mask live=candidate_mask();
                if (live.count()<goal) continue;
                ++candidates_size;
                Labels labels=0;
                for (int e=0;e<size;++e) if (live[e]) labels|=base.orbit[e].labels;
                if (std::popcount(labels)<3*goal) continue;
                ++candidates_labels;
                std::array<int,576> order,limits;
                const int total=colors(live,order,limits);
                if (total==0 || limits[total-1]<goal) continue;
                const int slot=index++;
                ++candidates_color;
                if (plan_only) std::cout<<"case "<<slot<<" "<<special[one].parameter<<" "
                    <<special[two].parameter<<" "<<live.count()<<" "<<limits[total-1]<<"\n";
                if (plan_only || slot<start || slot>=end) continue;
                path.clear();
                const auto before=nodes;
                const bool witness=search(live);
                std::cout<<"end "<<slot<<" "<<special[one].parameter<<" "<<special[two].parameter
                    <<" nodes "<<nodes-before<<" "<<(witness?"YES":"NO")<<std::endl;
                if (witness) {
                    print_point_certificate();
                    return;
                }
            }
        std::cout<<"complete special_compatible "<<special_compatible<<" feasible_by_count "<<candidates_size
                 <<" feasible_by_labels "<<candidates_labels<<" after_initial_filters "<<candidates_color
                 <<" searched_nodes "<<nodes<<std::endl;
    }
};

int main(int argc,char**argv) {
    try {
        if (argc!=6 && argc!=7) return 2;
        const int r=std::stoi(argv[1]),goal=std::stoi(argv[2]),start=std::stoi(argv[3]),
                  end=std::stoi(argv[4]),budget=std::stoi(argv[5]);
        Extension work(r,goal,budget);
        const std::string mode=argc==7?argv[6]:"";
        if (mode=="joint") work.joint(start,end);
        else if (mode=="fixed-II") work.by_fixed_II(start,end);
        else work.run(start,end,mode=="plan");
        return 0;
    } catch (const std::exception& e) {
        std::cerr<<e.what()<<"\n";
        return 3;
    }
}
