"""Independent finite-field checks of all the Hessian factors plus rational normalization."""
from fractions import Fraction as Q
from itertools import permutations,product,combinations
from math import prod
def det(M,p):
    n=len(M)
    return sum((-1)**sum(r[i]>r[j] for i in range(n) for j in range(i+1,n))
      *prod(M[i][r[i]] for i in range(n)) for r in permutations(range(n)))%p
def local(p):
    def root(a): return next(u for u in range(1,p) if (u*u-a)%p==0)
    def div(a,b):return a*pow(b,-1,p)%p
    i=root(-1); t=root(-80); w=div(-20,t); assert (1-t**6)%p
    def verify(x,s):
        assert sum(x[j]**2 for j in range(6))%p==0
        assert (sum(z**6 for z in x)-6*t*prod(x))%p==0
        invlam=63 if s==6 else 3
        def others(*indices):return prod(x[j] for j in range(6) if j not in indices)
        assert all((6*x[j]**5-6*t*others(j)-invlam*2*x[j])%p==0 for j in range(6))
        active=[j for j in range(6) if x[j]]
        hold=max(active,key=lambda j:x[j]*x[j]%p==(-5)%p)
        elim=next(j for j in active if j!=hold)
        free=[j for j in range(6) if j not in [hold,elim]]
        M=[[30*x[j]**4-2*invlam if j==k else -6*t*others(j,k) for j in range(6)] for k in range(6)]
        u=[div(x[j],x[elim]) for j in free]
        H=[[(M[j][k]-a*M[elim][k]-b*M[j][elim]+a*b*M[elim][elim])%p
          for k,b in zip(free,u)] for j,a in zip(free,u)]
        J=div(x[hold],2*x[elim]); D=det(H,p)
        d={2:72,4:2592,6:93312}[s]
        assert D and (J*J*d*d+D)%p==0
    for s,pat,n in [(2,(1,i,0,0,0,0),30),(4,(1,1,i,i,0,0),360),(6,(1,1,1,1,1,w),96)]:
        nodes=set()
        for z in set(permutations(pat)):
            for signs in product([-1,1],repeat=s-1):
                a=iter([1]+list(signs));x=tuple(v*next(a)%p if v else 0 for v in z)
                if s==6 and prod(x)%p!=w:continue
                first=next(v for v in x if v)
                key=tuple(div(v,first) for v in x)
                if key not in nodes: verify(x,s)
                nodes.add(key)
        assert len(nodes)==n
    roots=[z for z in range(p) if pow(z,5,p)==1]
    assert len(roots)==5
    for a,b in product(roots,repeat=2):
        x=[i*a,a,i*b,b,i,1]
        mixed=30*i*a**4*30*i*b**4
        assert (div(prod(x)**2,6*i*mixed)-div(-i,5400))%p==0
    print('p =',p,'486 constrained Hessians, 25 plane contributions')
for p in [61,181,241]:local(p)
R=Q(96,25)*5*Q(6,63)*Q(900,93312)
G=R**2*Q(1-(-80)**3,6)
assert R==Q(10,567) and G==Q(2150,81)
assert 81**2*G==174150==86*45**2
N=[174150//m**2 for m in range(1,418) if 174150%(6*m**2)==0]
assert N==[174150,19350,6966,774]
# Coordinate image of the integral difference lattice, modulo the standard integral rows.
pairs=list(combinations(range(6),2))
keep=[c for c in product(range(2),repeat=6) if all((c[i]+c[j])%2==0 for i,j in pairs)]
assert keep==[(0,)*6,(1,)*6]
assert all(30+96+24*sum(i in e for e in pairs)==246 for i in range(6))
assert all(30+96+24*sum(i in e and j in e for e in pairs)==150 for i,j in pairs)
print('ratio up to sign',R,'square',G,'integral square',81**2*G,'from norm alone and mod 6',N)

assert [174150//m**2 for m in range(1,418) if 174150%(m**2)==0 and 2150%m==0]==[174150,6966]
print('after integral pairing filter',174150,6966)
