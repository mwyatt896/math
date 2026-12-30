"""CDXXXVII. Fourier and direct conditional checks in the sheared torus model.
Only NumPy is required. No continuum claims are inferred from quadrature.
"""
import numpy as np
from math import pi
from functools import lru_cache

grid=80
x=2*pi*np.arange(grid)/grid
diff=(np.arange(grid)[None,:]-np.arange(grid)[:,None])%grid
q=np.arange(-12,13)
E=np.exp(1j*np.outer(x,q))
def modes(c):
    return [E@((1j*q)**i*c) for i in range(3)]
def heat(t):
    # Independently compute the kernel for direct band integration.
    if t>2:
        return 1+2*np.cos(x[:,None]*q[None,13:])@np.exp(-t*q[13:]**2)
    u=x[:,None]+2*pi*np.arange(-5,6)[None,:]
    return np.sqrt(pi/t)*np.exp(-u*u/(4*t)).sum(axis=1)

@lru_cache(maxsize=1000)
def reading(t,R=12):
    p,p1,p2=modes(np.exp(-(1+2*t)*q*q))
    f,f1,f2=modes((np.exp(-q*q)-np.exp(-(1-q)**2))*np.exp(-t*(q*q+(1-q)**2)))
    g=f/p
    g1=(f1-g*p1)/p
    g2=(f2-2*g1*p1-g*p2)/p
    grad=abs(1j*g-g1)**2+abs(g1)**2
    hess=abs(-g-2j*g1+g2)**2+2*abs(1j*g1-g2)**2+abs(g2)**2
    wt=p.real*heat(R-1-2*t)/heat(R)[0]
    assert abs(wt.mean()-1)<1.e-12
    return tuple((z*wt).mean() for z in (abs(g)**2,grad,hess))+(g,)

def band(b,j,s,R=12):
    # Drop common factor c_N². Fix the left exterior spin at zero by rotation.
    # Sums integrate the band interior and its conditioned expectation.
    t=j/b
    V,D,B,g=reading(t,R)
    left=heat(1/b)[0+np.arange(grid)]
    right=heat(s/b)[diff]
    mat=left[:,None]*right/grid
    den=mat.sum(axis=0)   # p_{(1+s)/b}(angle)
    mat/=np.maximum(den,1.e-80)
    initial=np.exp(1j*x[:,None])*g[diff]
    # entry H(c,v) at left inner angle c and middle right spin v
    H=mat.T@initial
    H2=mat.T@(abs(initial)**2)
    back=heat(R-1-2*(j+1)/b)/heat(R)[0]
    mid=heat(1+2*(j-s)/b)[diff]
    mass=energy=loss=0.
    for r in range(grid):
        kernel=np.roll(mat,(r,r),(0,1))
        w=den[:,None]*np.roll(den,r)[None,:]*mid*back[r]/grid**3
        conditional_square=abs(H@kernel)**2
        energy+=(w*(H2@kernel)).sum()
        loss+=(w*(H2@kernel-conditional_square)).sum()
        mass+=w.sum()
    assert abs(mass-1)<1.e-10 and abs(energy-V)<1.e-10
    lo=D**2/(B+(1+1/s)*b*D/2)
    nxt=reading((j+1)/b,R)[0]
    prv=reading((j-s)/b,R)[0]
    hi=((prv-V)+s*s*(V-nxt))/(s+1)**2
    assert lo-1.e-10<=loss<=min(V-nxt,hi)+1.e-10,(lo,loss,hi,V-nxt)
    return loss

for b in (4,8,16,32):
    for j in (1,b):
        for s in (1, min(j,3)):
            if j==1 and s==1:continue
            band(b,j,s)
    band(b,1,1)
for t in (.03,.4,1.,1.5,3.):
    a=1.e-5
    V,D,B,_=reading(t)
    dV=(reading(t+a)[0]-reading(t-a)[0])/(2*a)
    assert abs(dV+2*D)<1.e-8
print('12 torus band quadratures and 5 heat-loss derivative checks passed.')

y=np.arange(41)*2*pi/41
for N in (3,5,8,16,32,64,128):
    slopes=(0.3+0.5j,-1.7+0.2j)
    even=(2.+1j,3.-0.4j)
    A=1+np.cos(N*y)**2
    drift=-N*np.sin(N*y)
    metric=sum(abs(z)**2*A.mean() for z in slopes)
    base=sum(abs(z)**2 for z in slopes)
    LH=even[0]*A[:,None]+even[1]*A[None,:]+slopes[0]*drift[:,None]+slopes[1]*drift[None,:]
    assert abs(metric-1.5*base)<1.e-11
    assert metric**2/np.mean(abs(LH)**2)<=4.5*base/(N*N)
print('7 nuisance-angle generator comparisons passed.')
