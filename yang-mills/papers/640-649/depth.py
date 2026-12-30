"""DCXLII. Rational comparisons for two-state tests and independent cut checks."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt
import numpy as np

bits = [0, 1]
def binary(p):
    p = Q(p)
    pi = [1-p,p]
    P = [[(int(i==j)+pi[j])/2 for j in bits] for i in bits]
    R = [2*(1+x)/(3*(1+3*x)) for x in pi]
    def interval(i,j):
        t = 4*R[i]*R[j]
        units = 10**9
        a = isqrt(units**2*t.numerator//t.denominator)
        assert Q(a,units)**2 <= t < Q(a+1,units)**2
        return (2-Q(a+1,units), 2-Q(a,units))
    G = [[interval(i,j) for j in bits] for i in bits]
    return P,G

def mean(w,f):
    return sum(a*b for a,b in zip(w,f))/sum(w)

P,G = binary('0.01')
assert mean(P[1],[hi for lo,hi in G[1]]) < Q('.878')
P,G = binary('0.25')
assert min(lo for row in G for lo,hi in row)>1
P,G = binary('0.18')
weights = [P[1][b]*P[b][1] for b in bits]
assert mean(weights,[hi for lo,hi in G[1]]) < Q('.996')
u = {(0,0):8428,(0,1):8941,(1,0):9465,(1,1):10000}
ratios = []
for x,y,v,a,b in product(bits,repeat=5):
    u1 = mean([P[y][t]*P[t][b] for t in bits],[u[t,b] for t in bits])
    u2 = mean([P[a][t]*P[t][v] for t in bits],[u[a,t] for t in bits])
    ratios.append(G[x][a][0]+4-2*(u1+u2)/u[a,b])
assert min(ratios)>Q('1.008')
print('Depth two at p=.18. All 32 pointwise comparisons exceed 1.008.')
print('All-depth obstruction at p=.01 and depth-zero success at p=.25 checked.')

# Direct finite tests of the conditional RMS cut and summable end variances.
# Use a 3-state chain with a nonuniform stationary probability for these checks.
rng=np.random.default_rng(640)
n=0
for size in (2,3):
    pi=np.arange(1,size+1,dtype=float)
    pi/=pi.sum()
    s=0.002
    P=(1-s)*pi[None,:]+s*np.eye(size)
    d,D=0.5,1.01
    alpha=1-d
    eta=(d/D)**2
    B=1
    K=P/pi[None,:]
    assert K.min()>=d and K.max()<=D
    while D*alpha**(B-1)>eta/16:
        B+=1
    # For a small direct test use the observed one-step deviation, rather
    # than the coarser Doeblin estimate, in selecting a block of length one.
    assert np.max(abs(K-1)) <=eta/16
    B=1
    C0=(D/d)**(B+1)
    def energy(q,f,i):
        av=(q*f).sum(axis=i,keepdims=True)/q.sum(axis=i,keepdims=True)
        return (q*(f-av)**2).sum()
    for r in range(2,7):
        X=np.indices((size,)*r)
        for y,v in product(range(size),repeat=2):
            w=P[y,X[0]]*np.prod(P[X[:-1],X[1:]],axis=0)*P[X[-1],v]
            w/=w.sum()
            for num in range(3):
                u=np.exp(rng.standard_normal(w.shape)*num)
                u/=np.sqrt((w*u**2).sum())
                e=np.array([energy(w,u,i) for i in range(r)])
                beta=[]
                for j in range(1,r+1):
                    tail=tuple(range(j,r))
                    q=w.sum(axis=tail)
                    f=np.sqrt((w*u**2).sum(axis=tail)/q)
                    beta.append(energy(q,f,j-1))
                    for i in range(j-1):
                        assert energy(q,f,i)<=e[i]+1e-12
                for i in range(r-1):
                    assert beta[i]<=4.5*C0*e[i]+.5*beta[i+1]+1e-12
                n+=1
print('Conditional RMS cuts on',n,'positive finite bridges passed.')
