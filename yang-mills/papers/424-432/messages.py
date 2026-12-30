"""Deterministic checks of scalar message lemmas. These are finite tests,
not a proof of Wilson asymptotics. Standard library, Python 3.10+.
"""
from math import comb, expm1, floor, log, log1p, sqrt
from fractions import Fraction as F
from itertools import product
if not __debug__:
    raise RuntimeError("Assertions must be enabled")

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def normsum(x,y,z):
    v=tuple(a+b+c for a,b,c in zip(x,y,z))
    return dot(v,v)

def cov(distribution):
    d=range(4)
    mu=[sum(p*x[i] for p,x in distribution) for i in d]
    return [[sum(p*x[i]*x[j] for p,x in distribution)-mu[i]*mu[j]
             for j in d] for i in d]

# Discrete independent products on S^3 with different weights. Every
# pair has the four-corner identity, even with the other staples fixed.
S=[tuple(sign*int(i==j) for i in range(4)) for j in range(4) for sign in [-1,1]]
P=[(F(1+i,36),v) for i,v in enumerate(S)]
Q=[(F(15-2*i,64),v) for i,v in enumerate(S)]
z=(1,-1,1,-1)
old=F(0)
fourth=F(0)
atoms=[]
for (a,u),(b,v),(c,x),(d,y) in product(P,P,Q,Q):
    w=a*b*c*d
    cross=normsum(u,x,z)-normsum(v,x,z)-normsum(u,y,z)+normsum(v,y,z)
    assert cross==2*dot(sub(u,v),sub(x,y))
    old+=w*cross**2
    fourth+=w*cross**4
    atoms.append((w,cross**2))
m,n=cov(P),cov(Q)
tr=sum(dot(r,t) for r,t in zip(m,n))
assert old==16*tr
assert sum(p for p,val in atoms if 2*val>=old)>=old*old/(4*fourth)
print('4,096 four-corner identities, exact second moment and probability bound passed.')

# Finite fair-switch test. Check every short interval using all left
# endpoints in the support. Ties at the optimal width are excluded.
def maxhits(points,width):
    p=sorted(points)
    right=best=0
    for left,x in enumerate(p):
        while right<len(p) and p[right]-x<width:
            right+=1
        best=max(best,right-left)
    return best
tests=0
for size in range(1,13):
    for weights in [[4]*size, [4+((i*7)%13) for i in range(size)],
                    [1+(i*i+5*i)%11 for i in range(size)]]:
        active=sum(a>=4 for a in weights)
        sums=[dot(weights,b) for b in product([0,1],repeat=size)]
        observed=maxhits(sums,4)
        bound=comb(active,active//2)*2**(size-active)
        assert observed<=bound
        if weights==[4]*size:
            assert observed==bound
        tests+=1
assert maxhits([0,4],4)==1  # a closed interval of length 4 would contain both
print(tests,'fair-switch families tested. Equal-weight cases attain the bound.')

# Finite binomial toy comparison. D=(1+1/beta^2)^(-J), J~Bin(L,1/2).
# Compute the optimal scalar K by exact interval dynamic programming.
# Nearest response in |hD-1|^2 has consecutive bins ordered by 1/D.
def optimal(beta,L):
    points=L+1
    D=[F(beta**2,beta**2+1)**j for j in range(points)]
    p=[F(comb(L,j),2**L) for j in range(points)]
    costs={}
    maxmass=F(0)
    for i in range(points):
        a=b=c=F(0)
        for j in range(i,points):
            a+=p[j]
            b+=p[j]*D[j]
            c+=p[j]*D[j]**2
            costs[i,j+1]=a-b*b/c
            if D[i]<=3*D[j]:
                maxmass=max(maxmass,a)
    dp={0:F(0)}
    for k in range(1,points+1):
        dp={t:min(val+costs[i,t] for i,val in dp.items() if i<t)
            for t in range(k,points+1)}
        if dp[points]<=F(1,16):
            assert k*maxmass>=F(3,4)
            break
    assert dp[points]<=F(1,16)

    # Compute the relative error in log coordinates, without exponentiating
    # large inverse multipliers directly.
    step=log1p(1/beta**2)
    mu=L*step/2
    sigma=sqrt(L)*step/2
    risk=0.
    labels=set()
    for j in range(points):
        residual=j*step-mu
        if abs(residual)>6*sigma:
            loss=1.
            labels.add(None)
        else:
            index=floor((residual+6*sigma)*8)
            labels.add(index)
            eps=index/8-6*sigma-residual
            loss=expm1(eps)**2
        risk+=float(p[j])*loss
    assert risk<=1/64+1/36+1e-12
    assert k<=len(labels)<=floor(96*sigma)+2
    return k
out=[optimal(beta,L) for beta,L in product([1,2,4], [1,4,16,36,64])]
print('15 exact optimal binomial message counts verified against lower and upper bounds:',out)
