# Separate socle-rank verification of all ten targeted weighted monomials.
import csv,math
exec(open('Last.py').read().split('for r in range(1,p):')[0])
profiles=list(csv.reader(open('../Hodge67/Cprofiles.csv')))[1:]
def mon(weights,d):
 if not weights:
  if not d:yield ()
  return
 for i in range(d//weights[0]+1):
  for v in mon(weights[1:],d-i*weights[0]):yield (i,)+v
def checkrank(L,wt,tests,extra):
 top=24-sum(wt);piv={}
 def ins(row):
  while row:
   i=min(row)
   if i not in piv:piv[i]=row;return True
   v=row[i]*pow(piv[i][i],-1,p)
   for j,u in piv[i].items():
    row[j]=(row.get(j,0)-v*u)%p
    if not row[j]:del row[j]
  return False
 for g in L:
  deg,={sum(i*j for i,j in zip(m,wt)) for m in g}
  for v in mon(wt,top-deg):
   ins({tuple(i+j for i,j in zip(u,v)):x for u,x in g.items() if x%p})
 N=len(list(mon(wt,top)))
 print(p,len(piv),N)
 assert len(piv)==N-1
 for i,v in tests:
  assert sum(a*b for a,b in zip(v,wt))==top
  orig=piv.copy()
  assert ins({v:1})
  piv=orig
  e=sorted(a+j*(12//b) for b,a in extra+list(zip(wt,v))[:(3 if p==37 else 4)] for j in range(b))
  assert e==[int(t,16) for t in profiles[i][1]],(i,e)
  print(profiles[i][:3])
  reached.add(i)
reached=set()
checkrank([add(S,T),add(P,Q),add(pw(T,2),sc(-1,pw(Q,2))),mul(T,Q)],(2,2,1,1),[(1,(4,0,9,1)),(11,(2,0,9,5)),(29,(4,2,5,1))],[(6,0)])
checkrank([add(S,sc(-10,P)),add(T,sc(-10,Q)),pw(P,2),pw(Q,2)],(2,2,1,1),[(13,(4,0,7,3))],[(6,0)])
p=37
c,x,y,z=vars0();q=mul(x,y);w=add(pw(x,4),pw(y,4))
u=add(sc(3,pw(c,2)),sc(3,mul(c,q)),sc(5,pw(q,2)))
v=add(sc(3,pw(c,3)),sc(5,mul(pw(c,2),q)),sc(3,mul(c,pw(q,2))),pw(q,3))
checkrank([add(w,sc(-1,u)),add(pw(u,2),sc(-1,pw(q,4))),z,v],(2,1,1,6),[(5,(3,8,0,0)),(8,(0,9,5,0)),(16,(1,10,2,0)),(23,(4,5,1,0)),(24,(1,8,4,0)),(34,(3,6,2,0))],[(4,1),(4,0)])
B={0,17,35,38,4,26,32,37,39}
assert B.isdisjoint(reached) and (B|reached)=={i for i,r in enumerate(profiles) if r[3]=='open'}
with open('Coverage.csv','w',newline='') as f:
 out=csv.writer(f);out.writerow(['ID','Capped exponents','Dimension','Construction'])
 for i,r in enumerate(profiles):
  out.writerow(r[:3]+[('B' if i in B else 'Cubic' if i in {1,11,13,29} else 'Section' if i in reached else r[3])])
print('last ten',sum(int(profiles[i][2]) for i in reached),'all',sum(int(r[2]) for r in profiles))
