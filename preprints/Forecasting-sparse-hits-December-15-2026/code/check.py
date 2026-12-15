"""Reproduce finite examples and local identities. Run with Python 3.10+."""


def interpolation():
    """Verify distinct evaluation tuples and the conditional moments for r = 1,2,3."""
    from itertools import combinations, product
    from collections import Counter
    total=0
    for h,r,mod in ((3,1,11),(4,2,19),(4,3,19)):
        Q=1<<h
        k=(r+1)*h
        def mul(a,b):
            c=0
            while b:
                if b&1:c^=a
                b>>=1
                a<<=1
                if a&Q:a^=mod
            return c
        tab=[[mul(x,y) for y in range(Q)] for x in range(Q)]
        def ev(coeff,x):
            t=0
            for c in coeff:t=tab[t][x]^c
            return t
        lines=[tuple(ev(c,x) for x in range(k)) for c in product(range(Q),repeat=r+1)]
        total+=len(lines)
        for j in range(k-r):
            assert len({line[j:j+r+1] for line in lines})==len(lines)
        for idx in ((0,k-1),tuple(range(r+1)),tuple(range(0,k,h))):
            freq=Counter(tuple(a[j] for j in idx) for a in lines)
            assert len(freq)==Q**len(idx) and set(freq.values())=={Q**(r+1-len(idx))}
            for t in list(freq)[:64]:
                assert sum(freq[(x,)+t[1:]] for x in range(1,Q))==(Q-1)*freq[(0,)+t[1:]]
    print('Polynomial lookup: addresses, orders 1 to 3',total)


def adaptive_prediction():
    """Evaluate the adaptive decoder by summing over every address-mask count."""
    from math import comb,log2,log,e
    from fractions import Fraction as F
    points=0
    for r in range(1,8):
        for h in (4,5,6,8,12,16,24,32,48):
            k=(r+1)*h;Q=2**h
            if k>Q:continue
            for budget in (1,3,max(1,Q//(k**(r-1))),Q):
                offset=F(1,Q);col=F(budget,k*Q)
                assert col*(k-r-1)*Q<=budget
                D=F(0); mean=F(0);cost=0
                for a in range(k+1):
                    mass=F(comb(k,a),2**k)
                    D+=mass*sum(comb(k+a,t) for t in range(1,r+1))
                    p=min(F(1,2),offset+col*comb(a,r))
                    mean+=mass*((r+1)*offset+(k-r-1)*p)
                    cost+=float(mass)*(k-r-1)*log2(1/float(p))
                    if a*4>=k:
                        assert comb(a,r)*(4*r)**r>=k**r
                assert mean<=(k+budget*D)/Q
                cost+=k+(r+1)*h+k*(Q-1)*(-log(1-1/Q))/log(2)
                assert cost+1e-9 >= k/2 + k*log2(k/mean)
                up=k+(r+1)*h+k*log2(e)+(k-r-1)*(max(1,h+log2(k)-log2(budget)-r*log2(k/(4*r)))+h*e**(-k/8))
                assert cost<=up+1e-8
                points+=1
    print('Adaptive lookup: parameter and budget choices',points)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Disable Python optimization so assertions run.")
    interpolation()
    adaptive_prediction()
    import spectrum
    spectrum.check()
