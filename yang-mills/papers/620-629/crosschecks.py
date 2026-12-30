"""Independent checks for XXVII. No simulation of Wilson dynamics."""
from fractions import Fraction as F
import numpy as np
from mpmath import mp
mp.dps = 75

def solve(M):
    for i in range(len(M)):
        k = M[i][i]
        assert k
        M[i] = [x/k for x in M[i]]
        for j in range(len(M)):
            if j!=i:
                M[j] = [a-M[j][i]*b for a,b in zip(M[j],M[i])]
    return [row[-1] for row in M]

cnt = 0
for p in range(1,13):
    for q in [F(1,2), F(2,3), F(9,10), F(99,100)]:
        m = [1/(1-q**(5+k)) for k in range(2*p)]
        c = solve([m[i:i+p]+[-m[i+p]] for i in range(p)])+[F(1)]
        ratio = q**(1-p)*(1-q**(5+p))/(1-q**5)*(1-q**p)/(1-q)
        assert -c[1]/c[0]==ratio
        cnt+=1
print('Reciprocal node sum, exact Hankel systems:',cnt)

for L in [16,32,64]:
    a = mp.pi**2/(L+8*mp.log(L))
    M = int(mp.ceil((2*L+40)/(5*a)))
    u = mp.mpf(0)
    for i in range(15):
        t = mp.exp(i*a/15)
        estimate = mp.fsum(mp.exp(5*j*a-t*mp.exp(j*a))
                           for j in range(-M,M+1))*t**5*a/24
        u = max(u,abs(estimate-1))
    print('Sampled log grid, L =',L,'relative error / tolerance',mp.nstr(u*mp.exp(L),6))
    assert u < mp.exp(-L)
# For five probes at each dimension, test the orthogonal projection identity,
# conditional variances, and the product rule for the optimum relative margin.
rng = np.random.default_rng(96524)
def criterion(S):
    m = S.shape[0]
    assert np.max(np.abs(S.sum(axis=0)-1))<1e-12
    pair = S@S
    B = np.einsum('xy,yz->xzy',S,S)/pair[:,:,None]
    def norm(a):
        return np.sum(pair*a*a)/m
    for j in range(5):
        f = rng.normal(size=m)
        g = np.linalg.solve(np.eye(m)+pair,S@f)
        pred = B@f
        dif = pred-g[:,None]-g[None,:]
        assert np.max(np.abs((pair*dif).sum(axis=1)))<1e-12
        rhs = f@(np.eye(m)-pair)@np.linalg.solve(np.eye(m)+pair,f)/m - norm(dif)
        assert abs(rhs-(f@f/m-norm(pred)))<1e-11
    D = np.eye(m)-np.einsum('xzi,xzj,xz->ij',B,B,pair)
    v,u = np.linalg.eigh(np.eye(m)-pair)
    W = u[:,1:]/np.sqrt(v[1:])
    return np.linalg.eigvalsh(W.T@D@W)[0]
def chain(m):
    X = rng.random((m,m))
    for _ in range(90):
        X/=X.sum(axis=0,keepdims=True)
        X/=X.sum(axis=1,keepdims=True)
    return X@X.T
for i in range(20):
    S,V = chain(3),chain(4)
    c = min(criterion(S),criterion(V))
    assert abs(criterion(np.kron(S,V))-c)<1e-10
print('Bridge projections: 300 random real tests. Best constant: 20 product checks.')
for k in range(1,32):
    s,p = F(k,32),F(1,10**10)
    u,v = (1-s)*p,s+(1-s)*p
    probs=[(1-p)*(1-p*(1-s*s)), 2*p*(1-p)*(1-s*s), p*(p+(1-p)*s*s)]
    mids=[u*(1-v)/((1-u)**2+u*(1-v)),v/(1+s),v*v/(v*v+(1-v)*u)]
    c=(p-sum(t*x*x for t,x in zip(probs,mids)))/(p*(1-p)*(1-s*s))
    assert c>F(1,2) and mids[-1]-mids[1]>F(1,2)
    assert abs(c-(1-2*s*s/(1+s)**2))<F(1,10**7)
print('Rare endpoints: 31 exact comparisons at p=10^-10.')


# All uncharged transitions of the stopping procedure, Appendix B.
def psi(a,s,y):
    return s+3*y+2*(a%2)-a//2
transitions=0
for i in range(70):
    for s in range(10):
        for y in range(3):
            if s+4*y >=10: continue
            v=psi(i,s,y)
            assert -35<=v<=11
            moves=[]
            if i==0 and s: moves.append((1,s-1,y))
            if i:
                moves.extend([(i-1,s,y+1),(i,s+1,y)])
            if i>=2: moves.append((i-2,s,y))
            for z in moves:
                assert psi(*z)>=v+1
                transitions+=1
print("Strip procedure, uncharged transitions:",transitions)
# One application of the point-residual exponent map, in tenths.
ex=4
for gain in [4,5,5]:
    ex=min(20,ex+gain,10+gain)
assert ex==15
for j in range(2,21):
    assert (j-1)*2>=j
    assert 2*(j-1)>=j
print('Point iterations and Taylor powers verified.')

