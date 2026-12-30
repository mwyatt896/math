"""Numerical checks for DCXXIV. Independent positive quadrature via Hankel forms."""
from math import ceil, log, exp, lgamma
from mpmath import mp

mp.dps = 110

def rule(mom):
    p = len(mom)//2
    G = mp.matrix(p, p)
    H = mp.matrix(p, p)
    for i in range(p):
        for j in range(p):
            G[i,j] = mom[i+j]
            H[i,j] = mom[i+j+1]
    C = mp.cholesky(G)**-1
    z, U = mp.eigsy(C*H*C.T)
    w = [mom[0]*U[0,j]**2 for j in range(p)]
    assert min(w)>0 and 0 < min(z) < max(z) < 1
    err = max(abs(mp.fsum(wi*yi**k for wi,yi in zip(w,z))/mk-1)
              for k,mk in enumerate(mom))
    assert err < mp.mpf("1e-65")
    return list(zip(w,z))

# Check integer rounding and interpolation product bounds, including odd T.
for n in (1,2,5,32,255,1024):
    for T in range(32*n,32*n+32):
        a = (T+1)//2
        t1 = (3*T+3)//4+1
        h = T//(8*n)
        assert 4*(t1-a)>=T and 8*(t1+(n-1)*h)<=7*T and 16*n*h>=T
    assert lgamma(n)-(n-1)*log(32*n) >= -(n-1)*log(256)
    assert log(n)+(n-1)*log(256)-32*n < -24*n
assert 2048*exp(-16)<.001 and 6144*exp(-16)+exp(-24)<.25
assert .75-5*exp(1)/128-40*exp(-6)>.5
print("Interpolation rounding and annulus checks passed")

# Real-time construction, x=TE. Include the unchanged tail analytically.
for p in (4,8,16,24):
    points = rule([mp.mpf(1)/(k+5) for k in range(2*p)])
    D = mp.mpf(p)/8
    assert points[0][1]>=mp.mpf(5)/(p*(p+5))
    assert abs(mp.fsum(1/y for w,y in points)-mp.mpf(p)*(p+5)/5)<mp.mpf("1e-65")
    def ratio(r):
        return ((r*D)**5*mp.fsum(w*mp.exp(-r*D*y) for w,y in points)
                +mp.gammainc(5,r*D,mp.inf))/24
    error = max(abs(1-ratio(mp.mpf(k)/16)) for k in range(1,17))
    assert error < D**5/60*(mp.e/16)**(2*p) < mp.exp(-mp.mpf(p)/2)/2
    assert ratio(1000*p)<.001
    print("Real p =",p,"max sampled error",mp.nstr(error,5),
          "p*T*first energy",mp.nstr(p*D*points[0][1],7))

# Integer construction. For y=1-exp(-E), integrate each y^k by expanding
# in exp(-jE). Split the integral at E=log 2.
for T in (7,12,21,32):
    p = (T+1)//2
    spectrum = []
    for lower in (True,False):
        def tilted(j):
            x = (j+1)*mp.log(2)
            m = mp.gammainc(5,0,x) if lower else mp.gammainc(5,x,mp.inf)
            return m/(j+1)**5
        moments = [mp.fsum((-1)**j*mp.binomial(k,j)*tilted(j) for j in range(k+1))
                   for k in range(2*p)]
        for w,y in rule(moments):
            assert (y<.5)==lower
            spectrum.append((w/24/(1-y),-mp.log(1-y)))
    error = max(abs(t**5*mp.fsum(w*mp.exp(-t*E) for w,E in spectrum)-1)
                for t in range(1,T+1))
    assert error < mp.mpf("1e-65")
    assert spectrum[0][1]>=mp.mpf(5)/(32*p*(p+5))
    print("Integer T =",T,"max error",mp.nstr(error,5),
          "T^2*first energy",mp.nstr(T*T*spectrum[0][1],7))
