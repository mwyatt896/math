"""Independent finite arithmetic for H69 D. Python standard library only."""
from itertools import product
from functools import lru_cache
from math import prod
def exps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in exps(n-a,k-1):yield (a,)+b
def rank(rows,p):
    basis={}
    for row in rows:
        r=[x%p for x in row]
        for i in range(len(r)):
            v=r[i]
            if v==0:continue
            if i in basis:r=[(x-v*y)%p for x,y in zip(r,basis[i])]
            else:
                inv=pow(v,-1,p)
                basis[i]=[(x*inv)%p for x in r]
                break
    return len(basis)
p=101
# F=sum x_i y_i (x_i-y_i)(x_i+y_i)(x_i-2y_i)(x_i-3y_i)
#   +103(x0 y1-x1 y0)y2^4. Reduction at 103 has separable blocks.
roots=[0,-1,1,2,3]
assert len(set(a%103 for a in roots))==5 and 6%103!=0
def derivative(a):return prod(a-b for b in roots if a!=b)
slopes=[0,1,2,3]
def restrict(e,slope):
    x,y,z,a,b,c=e
    return (0 if z else pow(slope,x+y,p)),(x+a,y+b,z+c)
@lru_cache(None)
def socle(i,j,k,slope):
    assert i+j+k==12
    if k>=5:return 0
    c=103*pow(derivative(slope),-1,p)%p
    if i>=5:return -c*socle(i-5,j+1,k+4,slope)%p
    if j>=5:return c*socle(i+1,j-5,k+4,slope)%p
    return int((i,j,k)==(4,4,4))
@lru_cache(None)
def trace(e,t):
    a,b=restrict(e,t)
    return a*socle(*b,t)%p
S4=list(exps(4,6));S8=list(exps(8,6))
direct=rank(([u*int(v==w) for t in slopes for u,v in [restrict(e,t)] for w in exps(4,3)] for e in S4),p)
print('restriction rank',direct,'kernel dimension',len(S4)-direct)
for weights in [(1,1,1,1),(1,7,-11,-4)]:
    @lru_cache(None)
    def L(e):return sum(c*trace(e,t) for c,t in zip(weights,slopes))%p
    def row(e):
        return [L(tuple(x+y for x,y in zip(e,f))) for f in S8]
    matrix=[row(e) for e in S4]
    r=rank(matrix,p)
    print('mixed trace rank',weights,r)
    assert r==direct
for m,d,a,r in product(range(1,9),range(3,45),range(1,7),range(2,15)):
    if d<=(r+1)*a:continue
    for c in range(2,m+2):
        N=(m+1)*(d-2)
        B=(m+1)*(a-1)+c*(a-1)+(m+1-c)*(d-a-1)
        assert N-B==c*(d-2*a) and (2*r-2)*a<N-B
print('equal-degree ranges checked')
