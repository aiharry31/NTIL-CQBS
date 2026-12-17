// Exact maximum of the window count for each target side and each source board.
// Integrals use 32-bit counts on boards of side at most 500. Ties favour small offsets.
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <vector>
#include <stdexcept>
int main(){
    int idx,m,k;
    while(std::cin>>idx>>m>>k) {
        if(m<74||m>500||k<1||k>2*m)throw std::runtime_error("header");
        const int w=m+1;std::vector<int> tab(w*w);
        int a,b;
        for(int h=0;h<k;h++){
            if(!(std::cin>>a>>b)||a<0||b<0||a>=m||b>=m||tab[(a+1)*w+b+1])throw std::runtime_error("position");
            tab[(a+1)*w+b+1]=1;
        }
        for(int x=1;x<=m;x++)for(int y=1;y<=m;y++){
            auto i=x*w+y;tab[i]+=tab[i-w]+tab[i-1]-tab[i-w-1];
        }
        if(tab.back()!=k)throw std::runtime_error("count");
        for(int n=75;n<m;++n){
            int best=-1,X=0,Y=0;
            for(int x=0;x<=m-n;x++){
                const int*lo=&tab[x*w],*hi=&tab[(x+n)*w]; int s=-1;
                for(int y=0;y<=m-n;y++)s=std::max(s,hi[y+n]-hi[y]-lo[y+n]+lo[y]);
                if(s>best){
                    best=s;X=x;Y=0;
                    while(Y<=m-n&&hi[Y+n]-hi[Y]-lo[Y+n]+lo[Y]!=s)++Y;
                    if(Y>m-n)throw std::runtime_error("window");
                }
            }
            std::cout<<idx<<' '<<n<<' '<<best<<' '<<X<<' '<<Y<<'\n';
        }
    }
    if(!std::cin.eof())return 2;
    return 0;
}
