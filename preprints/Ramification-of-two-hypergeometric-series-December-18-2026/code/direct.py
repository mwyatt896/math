from math import comb
from collections import defaultdict
M=7**7
def strip(n):
 d=0
 while n%7==0:n//=7;d+=1
 return n%M,d
for s in range(1,6):
 P=7**s;r=(P-1)//3
 unit,vb=1,0
 C=[defaultdict(int) for j in range(7)]
 for n in range(7*P):
  j,i=divmod(n,P)
  a=2*s+j+vb
  assert a>=0
  for k in range(j+1):
   for h in range(j-k+1):
    e=i-r-h*(P//7)
    c=unit*7**a*comb(j,k)*comb(j-k,h)*(-7)**h
    C[k][e]=(C[k][e]+c)%M
  u,d=strip(6*n+3)
  unit=unit*pow(u,6,M)%M;vb+=6*d
  den=1
  for l in range(3,9):
   u,d=strip(6*n+l);den=den*u%M;vb-=d
  unit=unit*pow(den,-1,M)%M
 a=(C[0][0]//49)%7
 assert a!=0
 for k in range(3):C[k][0]=(C[k][0]-a*[49,21,1][k])%M
 err=[min((strip(c)[1]*P+e if c else 7*P+e) for e,c in row.items()) for row in C]
 print(s,a,err)
 assert all(err[k]>(2-k)*P for k in range(3))
 assert min(err[3:])>0
