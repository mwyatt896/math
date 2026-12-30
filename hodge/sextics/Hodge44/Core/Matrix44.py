"""Coordinate matrices, Fourier tests and finite certificates for Hodge 44."""
from pathlib import Path
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
import sys, json
from math import prod
assert __debug__
from itertools import product,combinations
V=list(product(range(3),repeat=4))
D=[(0,)+tuple(u)+((-sum(u))%3,)for u in V]
def typ(u):
 return sum(x*x for x in u)%3
def ph(u,v):
 return sum(x*y for x,y in zip(u,v))%3
def eclass(u):return tuple((i-u[0])%3 for i in u)
def index(e):return D.index(eclass(e))
def van(a):
   i,j,k=a
   return (i-j)*(i-k)*(j-k)//2
tri=[(0,i,j) for i,j in combinations(range(1,6),2)]
def split(A,u):
   return van([u[i]for i in A])*van([u[i]for i in range(6)if i not in A])
def rep(u):
   return next(tuple((i+k)%3 for i in u)for k in range(3)if sum((i+k)%3 for i in u)==6)
def rr(A,p):
    piv={}; ii=[]
    for i,row in enumerate(A):
        v=[x%p for x in row]
        for j in range(len(v)):
            if not v[j]:continue
            if j not in piv:
                piv[j]=[int(x)*pow(v[j],-1,p)%p for x in v]
                ii.append(i);break
            v=[(x-v[j]*y)%p for x,y in zip(v,piv[j])]
    return ii
def rank(A,p):return len(rr(A,p))
X=[c for c in D if typ(c)!=1]
Y=[c for c in D if typ(c)==1]
p,z=13,3
S=[x for x in product(range(5),repeat=6) if sum(x)==6]
def pat(x):
 X=tuple(i for i,a in enumerate(x) if a%2)
 return X if len(X)<=2 else tuple(i for i,a in enumerate(x) if a%2==0)
Y2=sorted(y for y in set(permutations((1,-1,0,0,0,0))) if next(x for x in y if x)>0)
Y4=sorted(y for y in set(permutations((1,1,-1,-1,0,0))) if next(x for x in y if x)>0)
Y6=sorted(set(permutations((1,1,1,1,1,-5))))
from math import prod
from functools import lru_cache
@lru_cache(None)
def B(r):
    y=tuple(i//2 for i in r)
    return sum(c*sum(prod(x**e for x,e in zip(v,y))for v in YY)for YY,c in [(Y2,-3402),(Y4,126),(Y6,1)]if not r[0]%2 or YY==Y6)
classes=[()]+list(combinations(range(6),2))
cols={A:[x for x in S if pat(x)==A]for A in classes}
def k(x):return sum(i%2 for i in x)>2
def scalar(x,y):
 return B(tuple(a+b for a,b in zip(x,y)))*(pow(-5,-1,p) if k(x) and k(y) else 1)%p
bs={A:[[scalar(x,y)for x in cols[A]]for y in cols[A]]for A in classes}
mat={(A,i):[[a*pow(z,2*ph(D[i],x),p)%p for a,x in zip(row,cols[A])]for row in bs[A]]for A in classes for i in range(81)}
def rks(ids):
 return [rank(sum([mat[(A,i)]for i in ids],[]),p)for A in classes]
ids=[0,27,46,5]
def combine(A,c):
 v=cols[A]
 matA=[[[a*pow(z,2*ph(D[i],y),p)%p for a in row] for row,y in zip(mat[(A,i)],v)]for i in ids]
 return [[sum(x*y for x,y in zip(co,c))%p for co in zip(*r)]for r in zip(*matA)]
def mults(y,d):
    return [prod(y[i] for i in a) for a in combinations_with_replacement(range(6),d)]
def block(A):
    B=tuple(i for i in range(6) if i not in A)
    d=4-len(A)//2
    e=4-len(B)//2
    rows=[]
    for y in Y2+Y4+Y6:
        u=prod(y[i] for i in A)
        v=prod(y[i] for i in B)
        if not (u or v): continue
        # Torus coefficient of x_B/x_A is W/product(y_i for i in A).
        # Scale the B columns by 1/W_torus and compensate pure B rows.
        rows.append([(1 if u else 0)*a for a in mults(y,d)]+
            [(Fraction(1,u) if u and v else int(bool(v)))*b for b in mults(y,e)])
    return rows
def invert(A):
    n=len(A)
    M=[list(row)+[int(i==j)for j in range(n)]for i,row in enumerate(A)]
    for j in range(n):
        i=next(i for i in range(j,n) if M[i][j])
        M[j],M[i]=M[i],M[j]
        M[j]=[x*pow(M[j][j],-1,p)%p for x in M[j]]
        for i in range(n):
            if i!=j and M[i][j]:
                M[i]=[(a-M[i][j]*b)%p for a,b in zip(M[i],M[j])]
    return [r[n:] for r in M]
def tr(A): return list(zip(*A))
def pack(row):return sum(a*16384**i for i,a in enumerate(row))
lean=['''import Lean
namespace H44Minors
set_option maxRecDepth 10000
set_option maxHeartbeats 100000000
-- Fourteen bits per entry. The base exceeds every possible unreduced entry.
def small (x : Nat) : Nat → Bool
  | 0 => x == 0
  | n+1 => x%16384 < 13 && small (x/16384) n
def dot (x : Nat) : List Nat → Nat
  | [] => 0
  | a :: r => x%16384*a + dot (x/16384) r
def correct (x : Nat) : Nat → Nat → Bool
  | 0, _ => x == 0
  | n+1, i => x%16384%13 == (if i=0 then 1 else 0) &&
      correct (x/16384) n (if i=0 then n+1 else i-1)
def test (A B : List Nat) (n : Nat) : Bool :=
  n*12*12 < 16384 && A.length == n && B.length == n &&
  A.all (fun x => small x n) && B.all (fun x => small x n) &&
  A.zipIdx.all (fun r => correct (dot r.1 B) n r.2)
''']
manifest={}
def cert(label,A,n):
    A=[[int(Fraction(x).numerator*pow(Fraction(x).denominator,-1,p)%p) for x in row]for row in A]
    r=rr(A,p);c=rr(tr(A),p)
    assert len(r)==len(c)==n,(label,len(r),n)
    M=[[A[i][j]for j in c]for i in r]
    I=invert(M)
    assert all(sum(x*y for x,y in zip(a,b))%p==(i==j)for i,a in enumerate(M)for j,b in enumerate(tr(I)))
    manifest[label]=dict(n=n,rows=r,cols=c)
    print(label,n)
    lean.append('def '+label+'M : List Nat := '+repr(list(map(pack,M)))+'\ndef '+label+'B : List Nat := '+repr(list(map(pack,I)))+'\ntheorem '+label+' : test '+label+'M '+label+'B '+str(n)+' = true := by decide +kernel\n')
    return r
assert (p,z)==(13,3) and z**3%p==1 and z!=1
triv=block(()); pair=block((0,1))
cert('trivialOctic',triv,60)
cert('pairOctic',pair,28)
cert('boundaryOctic',triv[:-6],55)
cert('boundaryPair',pair[:-6],22)
cert('augmentedOctic',[r+[int(i>=60)]for i,r in enumerate(triv)],61)
nodes=Y2+Y4+Y6
rel=[[split(A,y)for y in nodes]for A in tri]
assert all(sum(a*b for a,b in zip(r,c))==0 for c in tr(triv)for r in rel)
cert('boundaryRelations',rel,5)
row=[-3402]*15+[126]*45+[21]*6
assert all(sum(a*b for a,b in zip(row,c))==0 for c in tr(triv))
print('All ten alternating relations and T8 annihilate the trivial octic block.')
assert (len(X),len(Y))==(51,30)
assert all(sorted(v)==[0,0,1,1,2,2] for v in Y)
reps={}
for tt in combinations_with_replacement(range(6),6):
    a=tuple(tt.count(i)for i in range(6))
    char=eclass(a)
    if max(a)<=2:
        reps.setdefault(char,a)
    if char in Y:
        assert sorted(a)==[0,0,1,1,2,2]
        assert all(split(A,a)==split(A,char)for A in tri)
    vals=[prod(x**j for x,j in zip(y,a)) for y in nodes]
    for A,r in zip(tri,rel):
        s=sum(x*y for x,y in zip(vals,r))
        assert s==2*split(A,a)
assert set(reps)==set(D)
for a in sorted(set(tuple(sorted(v))for v in reps.values())):
    print('degree twelve',a,B(tuple(2*x for x in a)))
assert all(B(tuple(2*x for x in e))!=0 for e in reps.values())
six=[0,27,46,5,49,23]
def balanced(ids):
    return [[pow(z,ph(D[i],v),p)*split(A,v) for v in Y]for i in ids for A in tri]
cert('sixSupports',balanced(six),30)
first=[[pow(z,ph(u,v),p) for v in X]for u in D]
chosen=cert('unbalanced',first,51)
cert('balancedPart',balanced(chosen),30)
manifest['six']=six;manifest['fiftyOne']=chosen
print('six translates',six,'\n51 translates',chosen)
for i,A in enumerate(classes):
    cert('sumBlock'+str(i),combine(A,[1,1,1,4]),len(cols[A]))
    if i<=1:cert('oneBlock'+str(i),bs[A],30 if i==0 else 18)
assert sum(len(cols[A])for A in classes)==426
assert len({tuple((v-x[0])%6 for v in x) for x in S})==426
opp={tuple((x[0]-v)%6 for v in x) for x in S}
lost=[x for x in S if tuple((v-x[0])%6 for v in x) not in opp]
assert len(lost)==120 and all(sorted(x)==[0,0,0,1,2,3] for x in lost)
print('426 total. 120 cannot pair after invariant projection.')
lean.append('end H44Minors\n')
for name,data in [('Minors.lean','\n'.join(lean)),('selection.json',json.dumps(manifest,indent=1)+'\n')]:
    path=Path(__file__).parent/name
    if '--build' in sys.argv:
        path.write_text(data)
    else:
        assert data==path.read_text(),name
