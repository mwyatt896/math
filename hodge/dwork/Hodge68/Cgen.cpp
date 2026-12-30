#include <iostream>
#include <vector>
#include <numeric>
#include <algorithm>
using namespace std;
int n; bool unit[40]; vector<int> M,V,U;
long long nodes=0,leaves=0,tot=0;
void rec(int i,int left) {
  if(left<0||left>n-i) return;
  ++nodes;
  if(i==n) {
    if(left!=0)return;
    ++leaves;
    for(int a:U) {
      int s=0;
      for(int j=0;j<M.size();j++) s+=(V[j]*a)%n-(M[j]*a)%n;
      if(s!=n/2)return;
      // interlace via running sum, 0 is missing
      unsigned long long m=0,v=0;
      for(int j=0;j<M.size();j++){m|=1ULL<<((M[j]*a)%n);v|=1ULL<<((V[j]*a)%n);}
      while(m) {
        if(__builtin_ctzll(m)>__builtin_ctzll(v))return;
        m&=m-1;
        if(m&&__builtin_ctzll(m)<__builtin_ctzll(v))return;
        v&=v-1;
      }
    }
    vector<int> f(n,1); for(int x:M)f[x]=0;for(int x:V)f[x]=2;
    for(int x:f)cout<<x;
    cout<<"\n";++tot;return;
  }
  for(int h:M)if(unit[i-h])return;
  for(int k=i+1;k<n;k++){
    if(k-i>left)break;
    bool ok=true;for(int h:V)if(unit[k-h]){ok=false;break;}if(!ok)continue;
    for(int j=k+1;j<=n;j++){
      if(n-j<left-(k-i))break;
      M.push_back(i);V.push_back(k);rec(j,left-(k-i));M.pop_back();V.pop_back();
    }
  }
}
int main(){for(int degree:{6,12,14,18,20,24,30,36}){
 n=degree;for(int j=0;j<n;j++)unit[j]=gcd(j,n)==1;U.clear();for(int a=2;a<n/2;a++)if(gcd(a,n)==1)U.push_back(a);
 nodes=leaves=tot=0;rec(0,n/2);cerr<<n<<" nodes "<<nodes<<" leaves "<<leaves<<" good "<<tot<<"\n";
}}
