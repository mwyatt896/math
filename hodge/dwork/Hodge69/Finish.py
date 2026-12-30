exec(open('Joint.py').read().split('for p in (109')[0])
n=6
p=next(q for q in (109,97,61,37,31,19,13,7,11) if any(j**3%q==3 for j in range(q)))
k=next(j for j in range(p) if j**3%p==3)
print(p,k)
U,D,X,Y,Z,T=vars0()
S=add(pw(X,3),pw(Y,3)); H=add(pw(Z,3),pw(T,3)); P=mul(X,Y); R=mul(Z,T)
V=sc(k,mul(D,R))
L=[S,add(pw(S,2),sc(-3,pw(P,3))),add(H,pw(D,3)),add(pw(H,2),sc(-1,mul(H,pw(D,3))),pw(D,6),sc(-3,pw(R,3))),add(U,V),add(pw(U,2),sc(-1,mul(U,V)),pw(V,2))]
assert add(*(mul(*L[i:i+2]) for i in range(0,6,2)))==add(pw(U,3),*(pw(t,9) for t in [D,X,Y,Z,T]))
J=jac(L)
from B import cover,hit,X as profiles
assert len(hit)==25
for i,a,b,c,d in [(13,1,0,3,6),(19,0,1,4,7),(29,1,3,0,6),(33,0,4,1,7),(40,1,6,0,3),(42,0,7,1,4)]:
 r=J.get((1-a,7-b,5,2,7-c,7-d),0)
 print(i,r);assert r
 cover('Hesse6',[9,3,2,1,1,1,1],[0,2*a+1,b,5,11,2*c+1,2*d+1])
 assert i in hit
for j in range(8):cover('Hesse4',[9,3,3,2,1],[0,1,3,j,15-2*j])
p=109;n=4
v=calc((2,1,73,10,43,76,49))
assert v==[38,38,60,99,60,79]
for c,d,x in [(0,5,11),(1,2,14),(1,5,8),(3,5,2),(3,2,8),(4,2,5)]:cover('Section',[6,6,3,2,1],[0,1,c,d,x])
assert sorted(hit)==list(range(45))
import csv,math
with open('Coverage.csv','w') as f:
 w=csv.writer(f);w.writerow(['Index','Construction','Block sizes','Exponents','Dimension'])
 total=0
 for i in range(45):
  dim=math.factorial(18)//2**(18-len(set(profiles[i])))
  w.writerow([i,*hit[i],dim]);total+=dim
 print(len(hit),total)
p=109;n=4
C,D,A,x=vars0()
Q=add(pw(C,2),pw(D,2))
G=add(pw(C,4),sc(-1,mul(pw(C,2),pw(D,2))),pw(D,4))
H=add(*(sc((-1)**j,mul(pw(A,8-j),pw(x,2*j))) for j in range(9)))
assert add(mul(Q,G),mul(add(A,pw(x,2)),H))==add(pw(A,9),pw(x,18),pw(C,6),pw(D,6))
J=jac([Q,G,add(A,pw(x,2)),H])
out=[J.get((3,1,7-j,1+2*j),0) for j in range(8)]
print('Hesse4',out);assert all(out)
