#include <vector>
#include <iostream>
#include <algorithm>
#include <array>
#include <cassert>
using namespace std;
using V=array<int,5>;
int d,nn,gens;
V a,b,delta;
V act(V v,V c){int z=v[d-1];for(int i=d-1;i>=0;i--)v[i]=((i?v[i-1]:0)+z*c[i])%19;return v;}
V inv(V v,V c){int z=0;while(z*c[0]%19!=v[0])z++;for(int i=0;i<d-1;i++)v[i]=(v[i+1]+19*19-z*c[i+1])%19;v[d-1]=z;return v;}
int enc(V v){int n=0;for(int i=d-1;i>=0;i--)n=19*n+v[i];return n;}
V dec(int x){V v{};for(int i=0;i<d;i++)v[i]=x%19,x/=19;return v;}
int main(){while(cin>>nn>>gens>>d){
 assert(d>0 && d<=5);
 int N=1;
 for(int i=0;i<d;i++)cin>>a[i],N*=19;
 for(int i=0;i<d;i++)cin>>b[i],delta[i]=(a[i]-b[i]+19)%19;
 vector<V> col(gens),row(gens);
 for(int j=0;j<gens;j++){
 col[j]=j?act(col[j-1],a):delta;
 for(int i=0;i<d;i++){
 V v{};v[i]=1;
 for(int k=0;k<j;k++)v=inv(v,a);
 row[j][i]=inv(v,b)[d-1];
 }
 }
 vector<bool> seen(N,false);int best=N,ans=0,no=0;
 for(int l=1;l<N;l++)if(!seen[l]){
 vector<int> q(1,l);seen[l]=true;no++;
 for(int u=0;u<int(q.size());u++){
 V v=dec(q[u]);
 for(int j=0;j<gens;j++){
 int s=0;for(int i=0;i<d;i++)s+=v[i]*row[j][i];s%=19;
 if(!s)continue;
 V w=v;for(int i=0;i<d;i++)w[i]=(w[i]+s*col[j][i])%19;
 int t=enc(w);assert(t);
 if(!seen[t]){seen[t]=true;q.push_back(t);}
 }
 }
 if(int(q.size())<best)best=q.size(),ans=l;
 }
 cout<<nn<<" "<<d<<" "<<best<<" "<<no<<" ";V w=dec(ans);for(int i=0;i<d;i++)cout<<w[i]<<",";cout<<endl;
}}
