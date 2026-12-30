from itertools import combinations
from math import factorial,prod
from collections import Counter
import csv
def pure():
 for ones in combinations(range(2,18),8):
  s=[int(i not in ones) for i in range(1,18)]
  d=[0]+[1+a-b for a,b in zip(s,s[1:]+[0])]
  x=[j for j,a in enumerate(d) for _ in range(a)]
  if all(sum((u*j+k)%18 for j in x)==162 for u in (1,5,7) for k in range(18) if all((u*j+k)%18 for j in x)):yield tuple(x)
X=sorted(pure())
assert X==[tuple(int(v)+1 for v in row[1].split()) for row in csv.reader(open('../Hodge67/Blocks.csv')) if row[0]=='18']
hit={}
def cover(name,w,e):
 r=tuple(sorted(t+1+j*(18//b) for b,t in zip(w,e) for j in range(b)))
 if r in X:hit.setdefault(X.index(r),(name,w,e))
 else:print('miss',name,r)
for a in range(1,10):cover('Newton',[2]*8+[1,1],list(range(8))+[a-1,17-a])
cover('99',[9,9],[0,0])
for a in range(2):cover('963',[9,6,3],[0,a,3-2*a])
for a in range(5):cover('6633',[6,6,3,3],[1,0,a,4-a])
for i,js in enumerate([[1,2,4,5,7],[0,2,3,5,6]]):
 for j in js:cover('9621',[9,6,2,1],[0,i,j,18-6*i-2*j])
assert len(hit)==25
def dimension(r):return factorial(18)//prod(factorial(c) for c in Counter(r).values())
with open('Bprofiles.csv','w',newline='') as f:
 w=csv.writer(f)
 w.writerow(['ID','residues','method','weights','powers','dimension'])
 for i,r in enumerate(X):
  w.writerow([i,r,*hit.get(i,('other team','','')),dimension(r)])
print('B covers',sorted(hit),'rank',sum(dimension(X[i]) for i in hit))
print('others',sorted(set(range(45))-set(hit)))
# Newton sum from roots of T^8 - E1 T^7 + ... + E8.
# For E_j=s^j check values and first derivatives by coefficient arithmetic at s=1, enough by homogeneity.
def q(E):
 q=[8]
 for n in range(1,10):
  q.append(sum((-1)**(j-1)*E[j-1]*(q[n-j] if j<n else n) for j in range(1,min(8,n)+1)))
 return q[9]+9*E[7]
assert q([1]*8)==1
for i in range(8):
 E=[1]*8; E[i]+=1009
 assert q(E)%1009**2==1
assert all((18-2-r)>=0 for r in range(17))
