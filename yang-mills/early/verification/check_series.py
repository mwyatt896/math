"""Independent low-dimensional numerical cross-checks, standard library only."""
from math import pi,cos,sin,exp,log,ceil,tanh,acos
def kernel(b, n=8192):
    # Weighted SU(2) class integration. All weights rescaled by exp(-beta).
    ws=[0.0]*32
    for i in range(n):
        x=(i+.5)*pi/n
        v=exp(b*(cos(x)-1))*sin(x)
        for d in range(1,32):
            ws[d]+=v*sin(d*x)/d
    return [w/ws[1] for w in ws]
print("beta_t   steps   partial Fourier tail    ratio majorant    weighted row bound")
for b in (.1,1.,5.,20.,100.,1000.):
    k=kernel(b)
    m=ceil(2*b+3)
    q=(b/(b+1.5))**m
    tail=sum(d*d*abs(k[d])**m for d in range(2,32))
    maj=(1+q)/(1-q)**3-1
    row=.36/(1-1.5*(maj+.04))
    assert tail<maj<.25 and row<2/3
    print(f"{b:6.1f} {m:7d} {tail:22.12g} {maj:20.12g} {row:18.12g}")
print("Time-continuum check in the free fundamental square spin loop")
for b in (10.,100.,1000.):
    k=kernel(b)
    print("beta_t", b, "energy in units of step 1/beta_t", -4*b*log(k[2]), "limit 6")
# Show explicitly that a volume-independent contraction of K need not survive MKM.
print("Two-state fixed kinetic gap, increasing spatial dimension, two favored corners")
for n in (1,4,10,20,40):
    r=(1/3)**n
    print("n",n,"gap after compression",2*r/(1+r))
print("All numerical inequalities passed. Truncated quadrature is a diagnostic only.")
