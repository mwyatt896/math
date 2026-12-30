"""Explicit quaternion star, exact integer tangent rows, 3 spatial dimensions."""
from itertools import combinations
one=(1,0,0,0)
units=[tuple(int(i==a+1) for i in range(4)) for a in range(3)]
def mul(x,y):
 a,b,c,d=x
 e,f,g,h=y
 return a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e
def bar(x):return x[0],-x[1],-x[2],-x[3]
origin=(0,0,0)
def step(x,i):
 return tuple(x[k]+(1 if i%2==0 else -1)*(k==i//2) for k in range(3))
def path(a,b,n):
 x=origin
 ans=[]
 for i in [a]*n+[b]+[a^1]*n+[b^1]:
  y=step(x,i)
  ans.append(((min(x,y),i//2),i%2))
  x=y
 assert x==origin
 return ans
rows=[(0,3),(0,4),(1,2),(1,5),(2,4),(3,4),(0,2),(3,5),(0,5),(1,3),(1,4),(2,5),(0,2),(1,4),(3,5)]
assert set(rows[:12])=={(a,b) for a,b in combinations(range(6),2) if a//2 != b//2}
axes=[0]*4+[1]*4+[2]*4+[0,1,2]
paths=[path(a,b,1+(j>=12)) for j,(a,b) in enumerate(rows)]
spokes=[path(i,(i+2)%6,1)[0] for i in range(6)]
links={e:one for p in paths for e,s in p}
def setval(es,x):
 e,s=es
 links[e]=bar(x) if s else x
def getval(es):
 e,s=es
 return bar(links[e]) if s else links[e]
for j,p in enumerate(paths):
 ix=1 if j<12 else 2
 e,s=p[ix]
 assert sum(f==e for r in paths for f,t in r)==1 or j<12
 if j<12:
  setval(p[ix],units[axes[j]])
 else:
  v=one
  for es in p[ix+1:]:v=mul(v,getval(es))
  setval(p[ix],mul(mul(bar(getval(p[1])),units[axes[j]]),bar(v)))
def read(p,derivative=None):
 v=one
 if derivative is not None and derivative[0][0] not in [e for e,s in p]: return 0
 for es in p:
  u=getval(es)
  if derivative is not None and derivative[0][0]==es[0]:
   assert u==one
   u=derivative[1] if derivative[0][1]==es[1] else bar(derivative[1])
  v=mul(v,u)
 return v[0]
for j,p in enumerate(paths):
 a,b=rows[j]
 assert read(p)==0
 for c in range(3):
  for i in range(6):
   assert read(p,(spokes[i],units[c]))==(axes[j]==c)*((i==b)-(i==a))
print('All 270 tangent entries verified by integer quaternion multiplication.')
for a in range(6):
 for b in range(6):
  if a//2==b//2:continue
  p=path(a,b,2)
  for e,s in p: links.setdefault(e,one)
  if read(p)!=0:
   print('Additional rectangle',a,b,'value',read(p))
original=dict(links)
extra=path(0,3,2)
signs=[]
for mask in range(32):
 links=original.copy()
 for i in range(1,6):
  if mask&(1<<(i-1)):setval(spokes[i],(-1,0,0,0))
 assert all(read(p)==0 for p in paths)
 signs.append(read(extra))
assert signs.count(1)==signs.count(-1)==16
print('Gauge-fixed zero fiber contains 32 points. Extra rectangle splits them 16/16.')

tree=[(0,3),(0,4),(0,5),(1,3),(1,2)]
family=[path(a,b,2) for a,b in tree]
links=original.copy()
for p in family:
 v=one
 for es in p[1:-1]:v=mul(v,getval(es))
 assert v==one
codes=set()
for mask in range(32):
 links=original.copy()
 sig=[1]+[1-2*((mask>>(i-1))&1) for i in range(1,6)]
 for i,s in enumerate(sig):setval(spokes[i],(s,0,0,0))
 assert all(read(p)==0 for p in paths)
 code=tuple(read(p) for p in family)
 assert code==tuple(sig[a]*sig[b] for a,b in tree)
 u,v,w,x,y=code
 assert [1,u*x,u*x*y,u,v,w]==sig
 codes.add(code)
assert len(codes)==32
for k in range(6):
 from collections import Counter
 sizes=Counter(c[:k] for c in codes)
 assert len(sizes)==2**k and set(sizes.values())=={2**(5-k)}
 print(k,len(sizes),2**(5-k))
