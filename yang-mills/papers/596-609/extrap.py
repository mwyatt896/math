"""Exact angular Gram and dyadic interpolation checks for DCIII."""
from fractions import Fraction as F
from math import factorial as fact, prod

def G(k):
    return {(a,b,k-a-b):F(1, fact(2*a+1)*fact(2*b+1)*fact(2*(k-a-b)+1))
             for a in range(k+1) for b in range(k-a+1)}

def ip(f,g):
    def odds(i):return prod(range(1,2*i+1,2))
    def moment(a):return F(prod(odds(x) for x in a),odds(1+sum(a)))
    return sum(c*d*moment(tuple(x+y for x,y in zip(a,b)))
               for a,c in f.items() for b,d in g.items())

def gram_schmidt(M):
    rows=[]
    for k in [0]+list(range(2,M+1)):
        w=G(k)
        for h,hh in rows:
            alpha=ip(w,h)/hh
            for a,c in h.items():w[a]=w.get(a,0)-alpha*c
        v=ip(w,w)
        assert v>0
        if k>=2:
            m=k-1
            r=[F(1,4**i) for i in range(m)]
            C=v*(prod(r)/sum(1/x for x in r))**2
            print('m',m,'gamma^2',v,'C_m',C)
            if m==1: assert v==F(1,1063125)
        rows.append((w,v))

def weights(m):
    r=[F(1,4**i) for i in range(m)]
    H=sum(1/x for x in r)
    c=[prod(y/(y-x) for y in r if y!=x) for x in r]
    z=F(10)
    w=[a/(x*(H-z/6)) for a,x in zip(c,r)]
    assert sum(a*(1-z*x/6) for a,x in zip(w,r))==1
    assert all(sum(a*x**k for a,x in zip(w,r))==0 for k in range(2,m+1))
    assert sum(a*x**(m+1) for a,x in zip(w,r))==(-1)**(m-1)*prod(r)/(H-z/6)
    assert sum(map(abs,w))==prod((1+x)/(1-x) for x in r[2:]+[F(1,4**m)])/(1-z/(6*H))
    assert sum(map(abs,w))<=F(17,10)
if __name__=='__main__':
    gram_schmidt(6)
    for m in range(2,24): weights(m)
    print('EX2 exact checks passed for 2 through 23 grids, z=10.')
