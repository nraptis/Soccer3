#include "Cipher.hpp"
#include "Jelly.hpp"
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <limits>
#include <memory>
#include <random>
#include <vector>
#if !JELLY_USE_NEON
#error This measurement requires native NEON.
#endif
extern "C" Cipher *MakeGeneric(unsigned,unsigned,const std::size_t *);
extern "C" Cipher *MakeFixed(unsigned,unsigned,const std::size_t *);
using Bytes=std::vector<std::uint8_t>;
using Clock=std::chrono::steady_clock;
void Fill(Bytes &b,std::mt19937_64 &rng) {for(std::size_t i=0;i<b.size();i+=8){auto w=rng();std::memcpy(b.data()+i,&w,8);}}
bool Apply(const Cipher &c,bool inverse,const Bytes &src,Bytes &dst){return inverse?c.UnsealData(src.data(),nullptr,dst.data(),src.size(),nullptr):c.SealData(src.data(),nullptr,dst.data(),src.size(),nullptr);}
double Timed(const Cipher &c,bool inverse,const Bytes &src,Bytes &dst){
 std::atomic_signal_fence(std::memory_order_seq_cst);auto start=Clock::now();
 if(!Apply(c,inverse,src,dst))std::abort();
 std::atomic_signal_fence(std::memory_order_seq_cst);auto stop=Clock::now();
 return std::chrono::duration<double,std::micro>(stop-start).count();
}
int main(int argc,char **argv){
 if(argc!=2)return 1;std::ofstream raw(std::string(argv[1])+"/samples.csv"),summary(std::string(argv[1])+"/summary.csv");
 raw<<"round,row_a,row_b,inverse,trial,generic_us,specialized_us\n";
 summary<<"round,row_a,row_b,inverse,generic_median_us,specialized_median_us,paired_median_ratio\n";
 std::mt19937_64 rng(0xFA031A501ULL);std::uint64_t checksum=0;
 // Compare both implementations and inverses, including wrap/modulo edges.
 for(unsigned a=0;a<8;++a)for(unsigned b=a+1;b<8;++b)if(b-a>=2 && b-a<=6){
  for(std::size_t n:{64U,128U,192U,448U,4096U,1048576U}) {
   const std::size_t r[]={0U,1U,n/64-1U,std::numeric_limits<std::size_t>::max()};
   std::unique_ptr<Cipher> g(MakeGeneric(a,b,r)),s(MakeFixed(a,b,r));Bytes input(n),x(n),y(n),restored(n);Fill(input,rng);
   if(!Apply(*g,false,input,x)||!Apply(*s,false,input,y)||x!=y||!Apply(*s,true,y,restored)||restored!=input||!Apply(*g,true,y,x)||x!=input)return 2;
  }
 }
 std::puts("PASS: all 20 row pairs, forward/inverse equivalence, six sizes and wrap edges.");std::fflush(stdout);
 constexpr unsigned trials=256;constexpr std::size_t n=1048576;
 Bytes input(n),x(n),y(n);const std::size_t rotations[]={2053,6151,10007,14009};
 std::vector<std::array<unsigned,2>> pairs;for(unsigned a=0;a<8;++a)for(unsigned b=a+1;b<8;++b)if(b-a>=2 && b-a<=6)pairs.push_back({a,b});
 for(unsigned round=0;round<3;++round){
  std::shuffle(pairs.begin(),pairs.end(),rng);
  for(auto pair:pairs){auto a=pair[0],b=pair[1];std::unique_ptr<Cipher> g(MakeGeneric(a,b,rotations)),s(MakeFixed(a,b,rotations));
   for(bool inverse:{false,true}){
    std::vector<double> gt,st,ratios;
    for(unsigned i=0;i<trials+8;++i){Fill(input,rng);auto &gd=(i&2)?x:y;auto &sd=(i&2)?y:x;double gv,sv;
     if(i&1){sv=Timed(*s,inverse,input,sd);gv=Timed(*g,inverse,input,gd);}else{gv=Timed(*g,inverse,input,gd);sv=Timed(*s,inverse,input,sd);}
     if(gd!=sd)return 3;checksum+=gd[(i*7919)%n];
     if(i>=8){gt.push_back(gv);st.push_back(sv);ratios.push_back(gv/sv);raw<<round<<','<<a<<','<<b<<','<<inverse<<','<<i-8<<','<<gv<<','<<sv<<'\n';}
    }
    std::sort(gt.begin(),gt.end());std::sort(st.begin(),st.end());std::sort(ratios.begin(),ratios.end());
    summary<<round<<','<<a<<','<<b<<','<<inverse<<','<<gt[trials/2]<<','<<st[trials/2]<<','<<ratios[trials/2]<<'\n';
   }
  }
  std::printf("Completed round %u/3\n",round+1);std::fflush(stdout);
 }
 std::printf("checksum=%llu\n",static_cast<unsigned long long>(checksum));
}
