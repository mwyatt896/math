"""H70 B sanity checks. Python 3, no packages. Run from Hodge70."""
import math,collections,itertools
p=1000003
def conv(x,y,m):
 return [sum(x[i]*y[j-i] for i in range(max(0,j+1-len(y)),min(len(x),j+1)))%p for j in range(m+1)]
def logcoeff(f,m):
 # [T^m]log f via solving f*(log f)'=f'
 w=[]
 for j in range(1,m+1):
  w.append((j*(f[j] if j<len(f) else 0)-sum(f[i]*w[j-1-i] for i in range(1,min(j,len(f)))))%p)
 return w[-1]*pow(m,-1,p)%p
checks=0
for m in range(3,45):
 for k in range(m//2+1,m):
  s=m-k
  for seed in [1,3,9]:
   x=[i*i+seed for i in range(1,k+1)]
   E=[1]
   for v in x:E=conv(E,[1,-v],len(E))
   H=[1]
   for j in range(1,s+1):H.append(-sum(E[i]*H[j-i] for i in range(1,j+1))%p)
   L=conv(E,H,m)
   assert L[1:s+1]==[0]*s and L[-1]==H[-1]*E[-1]%p
   assert (sum(pow(i,m,p) for i in x)-m*logcoeff(H,m)+m*L[-1]+m*logcoeff(L[:k],m))%p==0
   checks+=1
print('truncated reciprocal checks',checks)
flips=0
for n in range(4,257,2):
 for b in range(2,n,2):
  if n%b:continue
  d=n//b
  phases=[1]*(b-1)+[1-b]
  assert sum(phases)==0 and all((a*d-d)%n==0 for a in phases)
  assert d*(b//2)==n//2
  assert all((a-c)%b==0 for a in phases for c in phases)
  for j in range(1,b//2):
   assert (j*d+(b-j)*d)%n==0
  flips+=1
print('all even block corrections',flips)
dat={x.strip() for f in ['../Hodge68/Cdata.txt','Cdata.txt'] for x in open(f)}
out=collections.defaultdict(list)
for r in sorted(dat):
 n=len(r);m=n//2
 V=[i for i,c in enumerate(r) if c=='2']
 h=len(V)
 assert r[0]=='0' and r.count('0')==h
 assert all(math.gcd(a-b,n)>1 for a,b in itertools.combinations(V,2))
 a,b=sorted([sum(i%2==j for i in V) for j in (0,1)],reverse=True)
 rho=next(((j-1)**2 for j in range(3,n+1,2) if n%j==0),None)
 if rho:assert rho*a*b<=(m-a)*(m-b)
 else:assert b==0
 if h==m:
  assert r=='02'*m
  c=2
 else:
  c=2*h-1
  if 2*a>m:c-=2*a-m-1
  c+=c%2
 assert c<=2*h and 10*c<=7*n+10 and c<n
 out[n].append((c,h))
for n in sorted(out):print(n,'profiles',len(out[n]),'maximum count',max(out[n])[0],'h<=2',sum(h<=2 for c,h in out[n]))
