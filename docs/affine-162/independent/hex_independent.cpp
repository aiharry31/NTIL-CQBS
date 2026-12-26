// Direct enumeration of the axial hexagonal 12-point orbit relaxation.
#include <algorithm>
#include <array>
#include <bit>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <filesystem>
#include <iostream>
#include <numeric>
#include <set>
#include <stdexcept>
#include <vector>

using P = std::array<int, 2>;
struct Mask {
    std::array<std::uint64_t,9> words{};

    bool test(int index) const { return (words[index/64]>>(index%64))&1; }
    bool operator[](int index) const { return test(index); }
    void set(int index) { words[index/64] |= std::uint64_t(1)<<(index%64); }
    void reset(int index) { words[index/64] &= ~(std::uint64_t(1)<<(index%64)); }

    int count() const {
        int total=0;
        for (std::uint64_t word : words) total+=std::popcount(word);
        return total;
    }

    int first() const {
        for (int i=0;i<9;++i) if (words[i])
            return 64*i+std::countr_zero(words[i]);
        return -1;
    }

    Mask& operator&=(const Mask& other) {
        for (int i=0;i<9;++i) words[i] &= other.words[i];
        return *this;
    }

    friend Mask operator&(Mask left,const Mask& right) { return left &= right; }
    friend Mask operator~(Mask mask) {
        for (auto& word : mask.words) word=~word;
        return mask;
    }
};
using Labels = uint64_t;

struct Orbit {
    std::vector<P> points;
    std::set<P> directions;
    std::bitset<100> differences;
    Labels labels{};
};

struct Search {
    const int radius;
    const int target;
    const int spare_parity;
    const int batch_seconds;
    const int selected_root;
    const std::chrono::steady_clock::time_point start = std::chrono::steady_clock::now();
    std::vector<Orbit> orbit;
    std::vector<int> owner;
    std::vector<Mask> by_label, compatible, third;
    std::vector<std::vector<int>> slots;
    std::vector<int> path;
    std::uint64_t pair_entries{}, triple_entries{}, triples{}, nodes{}, solutions{};
    std::array<std::uint64_t, 18> depths{};
    bool exists_only = false;
    bool list_only = false;
    bool clique_subtrees = false;

    Search(int r,int k,int batch,int root=-1) : radius(r), target(k), spare_parity(r*(r+1)/2%2),
        batch_seconds(batch), selected_root(root), owner((2*r+1)*(2*r+1),-1), by_label(r), slots(r) {
        if (r<4 || r>49 || k<1 || 3*k>r || batch<10 || batch>270 || root<-1)
            throw std::runtime_error("bad radius, target, root, or time budget");
        make_orbits();
        make_restrictions();
    }

    void check_budget() const {
        if (std::filesystem::exists("../STOP")) throw std::runtime_error("STOP detected");
        if (std::chrono::steady_clock::now()-start > std::chrono::seconds(batch_seconds)) throw std::runtime_error("batch ceiling");
    }

    bool inside(P p) const {
        return std::abs(p[0])<=radius && std::abs(p[1])<=radius && std::abs(p[0]+p[1])<=radius;
    }

    int index(P p) const {
        return (p[0]+radius)*(2*radius+1)+p[1]+radius;
    }

    static P primitive(P p) {
        const int g=std::gcd(p[0],p[1]);
        assert(g);
        return {p[0]/g,p[1]/g};
    }

    void make_orbits() {
        for (int a=1; a<radius; ++a) for (int b=a+1; a+b<=radius; ++b) {
            Orbit item;
            std::array<int,3> v{-a-b,a,b};
            const int id=int(orbit.size());
            do {
                for (int s : {-1,1}) {
                    P p{s*v[0],s*v[1]};
                    assert(inside(p) && owner[index(p)]<0);
                    owner[index(p)]=id;
                    item.points.push_back(p);
                    P d=primitive(p);
                    if (d[0]<0 || (d[0]==0 && d[1]<0)) d={-d[0],-d[1]};
                    item.directions.insert(d);
                }
            } while (std::next_permutation(v.begin(),v.end()));
            assert(item.points.size()==12 && item.directions.size()==6);
            for (auto d : {b-a,2*a+b,a+2*b}) item.differences.set(d);
            for (auto q : {a,b,a+b}) {
                item.labels|=Labels(1)<<(q-1);
                by_label[q-1].set(id);
                slots[q-1].push_back(id);
            }
            orbit.push_back(std::move(item));
        }
    }

    Mask& triple_mask(int i,int j) {
        if (i>j) std::swap(i,j);
        return third[std::size_t(j)*(j-1)/2+i];
    }

    void make_restrictions() {
        const int n=int(orbit.size());
        compatible.resize(n);
        third.resize(std::size_t(n)*(n-1)/2);
        for (int j=0;j<n;++j) for (int i=0;i<j;++i) {
            const auto& a=orbit[i];
            const auto& b=orbit[j];
            if ((a.labels&b.labels) || (a.differences&b.differences).any()) continue;
            bool shares_direction=false;
            for (const auto& d : a.directions) if (b.directions.contains(d)) shares_direction=true;
            if (shares_direction) continue;
            compatible[i].set(j);
            compatible[j].set(i);
            ++pair_entries;
        }
        for (int j=0;j<n;++j) {
            check_budget();
            for (int i=0;i<j;++i) {
                if (!compatible[j].test(i)) continue;
                auto& blocked=triple_mask(i,j);
                const auto& p=orbit[i].points.front();
                for (const auto& q : orbit[j].points) {
                    const auto d=primitive({q[0]-p[0],q[1]-p[1]});
                    for (int step : {-1,1}) {
                        P r{p[0]+step*d[0],p[1]+step*d[1]};
                        while (inside(r)) {
                            const int k=owner[index(r)];
                            if (k>=0 && k!=i && k!=j) blocked.set(k);
                            r[0]+=step*d[0]; r[1]+=step*d[1];
                        }
                    }
                }
                blocked &= compatible[i]&compatible[j];
                triple_entries+=blocked.count();
                for (int k=j+1;k<n;++k) if (blocked[k]) ++triples;
            }
        }
    }

    Mask pair_neighbors(int e) {
        Mask adjacent=compatible[e];
        for (int p : path) adjacent &= ~triple_mask(p,e);
        return adjacent;
    }

    void print_witness() {
        std::cout<<"witness_orbit_ids";
        for (int e : path) std::cout<<" "<<e;
        std::cout<<"\n";
        for (int e : path) {
            std::cout<<"witness_labels";
            for (Labels l=orbit[e].labels;l;l&=l-1) std::cout<<" "<<std::countr_zero(l)+1;
            std::cout<<"\n";
        }
        std::cout<<std::flush;
    }

    // Candidate order is a proper coloring of the graph conditional on the current path.
    // Every prefix of that order has clique number at most its largest color.
    void search_clique(Mask live) {
        if ((++nodes & ((1u<<15)-1))==0) check_budget();
        ++depths[path.size()];
        const int need=target-int(path.size());
        if (need==0) {
            ++solutions;
            if (exists_only) print_witness();
            return;
        }
        if (live.count()<need) return;
        std::array<int,576> order;
        std::array<int,576> color;
        Mask uncolored=live;
        int length=0, level=0;
        while (uncolored.first()>=0) {
            ++level;
            Mask same_color=uncolored;
            for (int e=same_color.first();e>=0;e=same_color.first()) {
                same_color.reset(e);
                uncolored.reset(e);
                same_color &= ~pair_neighbors(e);
                order[length]=e;
                color[length++]=level;
            }
        }
        for (int i=length-1;i>=0;--i) {
            if (color[i]<need) return;
            const int e=order[i];
            const auto child=live&pair_neighbors(e);
            path.push_back(e);
            search_clique(child);
            path.pop_back();
            if (exists_only && solutions) return;
            live.reset(e);
        }
    }

    // If at most 'colors' independent classes cover the remaining candidates,
    // there is no clique larger than 'colors'. Previous orbits refine adjacency.
    bool cover_with_colors(Mask uncolored,int colors) {
        for (int c=0;c<colors;++c) {
            if (uncolored.first()<0) return true;
            Mask independent=uncolored;
            for (int e=independent.first();e>=0;e=independent.first()) {
                independent.reset(e);
                uncolored.reset(e);
                independent &= ~pair_neighbors(e);
            }
        }
        return uncolored.first()<0;
    }

    bool skip_possible(int q,int spare,int skipped_parity) const {
        return spare>1 || (spare==1 && ((skipped_parity^(q+1))&1)==spare_parity);
    }

    void branch(const Mask& live, Labels unused, int spare, int skipped_parity, bool root=false) {
        if ((++nodes & ((1u<<15)-1))==0) check_budget();
        ++depths[path.size()];
        if (int(path.size())==target) {
            assert(std::popcount(unused)==spare);
            constexpr Labels odd_positions=0x5555555555555555ULL;
            if ((skipped_parity^(std::popcount(unused&odd_positions)&1))!=spare_parity) return;
            ++solutions;
            if (exists_only) print_witness();
            return;
        }

        if (!root) {
            const int need=target-int(path.size());
            const int available=live.count();
            if (available<need) return;
            if (path.size()>=3 && need>=3 && available<=4*need+6 && cover_with_colors(live,need-1))
                return;
        }
        int pivot=-1,min_choices=10000;
        Labels forced_skips=0;
        Mask choices;
        for (Labels labels=unused;labels;labels &= labels-1) {
            const int q=std::countr_zero(labels);
            const auto here=live&by_label[q];
            const int matches=int(here.count());
            const int degree=matches+int(skip_possible(q,spare,skipped_parity));
            if (!degree) return;
            if (!root && matches==0) forced_skips|=Labels(1)<<q;
            if (degree<min_choices) {
                min_choices=degree;
                choices=here;
                pivot=q;
            }
        }
        if (forced_skips) {
            const int forced_count=std::popcount(forced_skips);
            if (forced_count>spare) return;
            constexpr Labels odd_positions=0x5555555555555555ULL;
            const int parity=std::popcount(forced_skips&odd_positions)&1;
            branch(live,unused^forced_skips,spare-forced_count,skipped_parity^parity);
            return;
        }
        assert(pivot>=0);
        if (root) {
            std::cout<<"root_pivot "<<pivot+1<<" root_slots "<<min_choices<<std::endl;
            if (selected_root>=min_choices) throw std::runtime_error("root slot out of range");
        }
        int order=0;
        auto explore=[&](const Mask& next, Labels rest,int left,int parity,int e) {
            const int ticket=order++;
            if (root && selected_root>=0 && selected_root!=ticket) return;
            if (root && list_only) {
                std::cout<<"root_ticket "<<ticket<<" orbit "<<e<<std::endl;
                return;
            }
            const auto before=nodes;
            const auto witness_before=solutions;
            if (root) {
                check_budget();
                std::cout<<"root_begin "<<ticket<<" orbit "<<e<<std::endl;
            }
            if (e>=0) path.push_back(e);
            if (root && clique_subtrees) search_clique(next);
            else branch(next,rest,left,parity);
            if (e>=0) path.pop_back();
            if (root) std::cout<<"root_end "<<ticket<<" nodes "<<nodes-before
                <<" witnesses "<<solutions-witness_before<<std::endl;
        };
        if (skip_possible(pivot,spare,skipped_parity)) {
            explore(live & ~by_label[pivot],unused ^ (Labels(1)<<pivot),
                spare-1,skipped_parity^((pivot+1)&1),-1);
            if (exists_only && solutions) return;
        }
        for (int e : slots[pivot]) {
            if (!choices[e]) continue;
            Mask next=live&compatible[e];
            for (int p : path) next &= ~triple_mask(p,e);
            explore(next,unused ^ orbit[e].labels,spare,skipped_parity,e);
            if (exists_only && solutions) return;
        }
    }

    std::uint64_t brute(int first) {
        if (int(path.size())==target) return 1;
        std::uint64_t count=0;
        for (int i=first;i<int(orbit.size());++i) {
            bool ok=true;
            for (int j : path) if (!compatible[i][j]) ok=false;
            for (unsigned a=0;a<path.size();++a) for (unsigned b=0;b<a;++b)
                if (triple_mask(path[a],path[b])[i]) ok=false;
            if (!ok) continue;
            path.push_back(i);
            count+=brute(i+1);
            path.pop_back();
        }
        return count;
    }

    void run(const std::vector<int>& prefix_skips={}) {
        Mask full;
        for (int i=0;i<int(orbit.size());++i) full.set(i);
        Labels unused=(Labels(1)<<radius)-1;
        int parity=0;
        int spare=radius-3*target;
        if (int(prefix_skips.size())>spare) throw std::runtime_error("too many fixed omissions");
        for (int label : prefix_skips) {
            if (label<1 || label>radius || !(unused&(Labels(1)<<(label-1))))
                throw std::runtime_error("invalid fixed omission");
            std::cout<<"prefix_skip "<<label<<'\n';
            unused ^= Labels(1)<<(label-1);
            full &= ~by_label[label-1];
            parity ^= label&1;
            --spare;
        }
        branch(full,unused,spare,parity,true);
        if (radius<=13 && selected_root<0 && !list_only && prefix_skips.empty()) assert(brute(0)==solutions);
        std::cout<<"radius "<<radius<<" target "<<target<<" orbits "<<orbit.size()
            <<" compatible_unordered_pairs "<<pair_entries<<" triple_mask_entries "<<triple_entries
            <<" unique_forbidden_triples "<<triples<<" nodes "<<nodes<<" solutions "<<solutions<<"\n";
        std::cout<<"depths";
        for (unsigned i=0;i<=unsigned(target);++i) std::cout<<" "<<depths[i];
        std::cout<<"\n";
    }
};

int main(int argc,char**argv) {
    try {
        if (argc<2) return 2;
        const std::string mode=argv[1];
        if (mode=="roots" || mode=="target-skip" || mode=="target-skip-clique") {
            if (argc<7) return 2;
            Search settings(std::stoi(argv[2]),std::stoi(argv[3]),std::stoi(argv[4]),std::stoi(argv[5]));
            settings.exists_only=settings.radius>13;
            settings.list_only=mode=="roots";
            settings.clique_subtrees=mode=="target-skip-clique";
            std::vector<int> prefix;
            for (int i=6;i<argc;++i) prefix.push_back(std::stoi(argv[i]));
            settings.run(prefix);
        } else if (mode=="target" || mode=="target-clique") {
            if (argc!=5 && argc!=6) return 2;
            Search settings(std::stoi(argv[2]),std::stoi(argv[3]),std::stoi(argv[4]),
                argc==6?std::stoi(argv[5]):-1);
            settings.exists_only=settings.radius>13;
            settings.clique_subtrees=mode=="target-clique";
            settings.run();
        } else {
            for (int i=1;i<argc;++i) {
                const int r=std::stoi(argv[i]);
                Search settings(r,(r-1)/3,150);
                settings.exists_only=settings.radius>13;
                settings.run();
            }
        }
    } catch (const std::exception& e) {
        std::cerr<<e.what()<<"\n";
        return 3;
    }
    return 0;
}
