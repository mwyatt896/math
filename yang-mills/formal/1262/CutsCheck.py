"""Exact controls. Binary periodic nearest-neighbor chains, not Wilson data."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
def test(n,a,b,read):
    B=n//2
    X=list(product((-1,1),repeat=n))
    weights=[]
    for x in X:
        t=1
        for i in range(n): t*=a if x[i]==x[i-1] else b
        weights.append(t)
    Z=sum(weights)
    def prod(f,g): return sum((w*u*v for w,u,v in zip(weights,f,g)),Q(0))/Z
    def norm(f):return prod(f,f)
    def sub(f,g):return [u-v for u,v in zip(f,g)]
    def add(f,g):return [u+v for u,v in zip(f,g)]
    def proj(f,J):
        key=[tuple(x[i] for i in J) for x in X]
        den=defaultdict(int)
        num=defaultdict(int)
        for k,w,u in zip(key,weights,f):
            den[k]+=w
            num[k]+=w*u
        return [Q(num[k],den[k]) for k in key]
    v=[read(x,B) for x in X]
    one=[1]*len(X)
    mean=prod(v,one)
    O=[u-mean for u in v]
    C=lambda t:prod(O,[read(tuple(x[(2*t-i)%n] for i in range(n)),B)-mean for x in X])
    F=proj(O,[0]);L=proj(O,[0,B]);M=proj(O,[0,B+1])
    Y=proj(O,[1,B+1]);T=proj(O,[1,B])
    assert C(0)==norm(L) and C(1)==norm(Y)
    assert M==proj(L,[0,B+1])==proj(Y,[0,B+1])
    assert Y==proj(T,[1,B+1])
    assert L==proj(T,[0,B])
    assert norm(L)==norm(M)+norm(sub(L,M))
    assert norm(L)==norm(F)+norm(sub(M,F))+norm(sub(L,M))
    assert norm(Y)-norm(L)==norm(sub(T,L))-norm(sub(T,Y))
    assert norm(Y)-norm(L)==norm(sub(Y,M))-norm(sub(L,M))
    # The analogue of one color erasure, repeated eight times.
    P=lambda f:proj(f,[1,n-1,B,B+1])
    def cost(f):return norm(sub(f,P(f)))
    def val(f):return cost(f)-norm(sub(L,f))
    for fn in [M,F]:
        assert prod(Y,fn)==norm(fn)
        assert C(1)-C(0)==val(fn)+norm(sub(Y,P(fn)))
    assert C(1)-C(0)==cost(L)-norm(sub(T,Y))+norm(sub(T,P(L)))
    shifted=sub(M,F)
    mu=val(M)-val(F)
    q=norm(P(shifted));r=prod(sub(Y,P(F)),P(shifted))
    assert mu==2*r-q
    if q: assert r*r/q>=max(mu,0)
    # Monotone iterative refinement on the admissible shifted class
    U=F
    for _ in range(3):
        d=proj(sub(Y,P(U)),[0,B+1])
        step=add(U,d)
        assert val(step)-val(U)==2*norm(d)-norm(P(d))>=norm(d)
        assert val(step)<=C(1)-C(0)
        U=step
    return (norm(sub(L,F)),norm(sub(L,M)),val(F),val(M),val(U),C(1)-C(0),mu)
if __name__=='__main__':
    count=worse=0
    for n in [8,10]:
        for a,b in [(2,1),(3,1),(5,1)]:
            for u,v,w in [(1,0,0),(0,1,0),(0,0,1),(1,-1,0),(1,1,1),(1,-3,1)]:
                data=test(n,a,b,lambda x,B:u*x[2]+v*x[B-1]+w*x[2]*x[B-1])
                count+=1
                worse+=data[-1]<0
                if count==1:print('n=8, transfer (2,1), O=X2. Old and shifted defects, old and shifted scores, three-refinement score, true difference:',*[str(x) for x in data[:-1]])
                if data[-1]<0 and worse==1:print('Negative raw gain example:',n,a,b,u,v,w,data[-1])
    print('Cases:',count,'negative raw shift gains:',worse)
    data=test(8,2,1,lambda x,B:10*x[2]-3*x[3])
    assert data[0]>data[1] and data[-1]<0
    print('Extra negative raw gain example: n=8, transfer (2,1), O=10 X2-3 X3, change in score:',data[-1])
