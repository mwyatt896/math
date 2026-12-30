"""Preflight for the swarm after CDXXIII. Python 3.10+ standard library only.

The finite examples deliberately test the stated inequalities under correlated
toy laws. No simulated law here is claimed to be a four-dimensional Wilson law.
Run with assertions enabled. Analytical derivation is in the accompanying plan.
"""
from fractions import Fraction as F
from itertools import product
from math import exp, log, sqrt, fsum
from random import Random
if not __debug__:
    raise RuntimeError('Enable assertions')
rng = Random(424)
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
def check(rows,prior,weights,policy,lam,logC):
    """lam = t beta / 2. Verify the all-subset hypothesis directly."""
    M=len(rows[0]); J=len(weights)
    assert abs(sum(prior)-1)<1.e-12 and min(prior)>0
    assert all(min(v)>=0 and abs(sum(v)-1)<1.e-12 for v in weights+policy)
    assert min(min(v) for v in rows)>=0
    for mask in product([0,1],repeat=M):
        lhs=log(fsum(p*exp(lam*dot(v,mask)) for v,p in zip(rows,prior)))
        assert lhs<=sum(mask)*logC/2+2.e-12
    nu=[fsum(p*a[j] for a,p in zip(policy,prior)) for j in range(J)]
    assert min(nu)>0
    info=cost=prod_exp=weighted_info=0.
    cap=max(map(max,weights))
    for j,w in enumerate(weights):
        tau=max(w)
        L=fsum(p*exp(lam*dot(v,w)/tau) for v,p in zip(rows,prior))
        assert log(L)<=logC/(2*tau)+2.e-12
        prod_exp+=nu[j]*fsum(p*exp(lam*dot(v,w)/cap) for v,p in zip(rows,prior))
        d=fsum(p*a[j]*log(a[j]/nu[j]) for p,a in zip(prior,policy) if a[j]>0)
        gain=fsum(p*a[j]*dot(v,w) for p,v,a in zip(prior,rows,policy))
        assert lam*gain <= nu[j]*logC/2+tau*d+2.e-12
        weighted_info+=tau*d
        info+=d
        cost+=gain
    assert log(prod_exp)<=logC/(2*cap)+2.e-12
    assert lam*cost <= logC/2+weighted_info+2.e-12
    assert weighted_info<=cap*info+2.e-12 and info<=log(J)+2.e-12
    # Binary score V_i on these menus. Expand each subset exponential
    # against the binomial upper bound, then test the entropy envelope.
    assert all(x in (0,1) for row in rows for x in row)
    q=exp(logC/2-lam)
    assert 0<q<1
    for theta in (.05,.7,1.2,2.8,5.):
        psi=log(1+q*(exp(theta)-1))
        for w in weights:
            rho=max(w)
            actual=log(fsum(p*exp(theta*dot(v,w)/rho) for p,v in zip(prior,rows)))
            assert rho*actual<=psi+1.e-11
        assert theta*cost<=psi+weighted_info+1.e-11
    if cost>q:
        kl=cost*log(cost/q)+(1-cost)*log((1-cost)/(1-q))
        assert kl<=weighted_info+1.e-11

# A dependent six-site law with variable mass on adjacent simultaneous defects.
# Calibrate C by the maximum over the 63 nonempty subsets. Recheck all 64.
M=6
rows=list(product([0,1],repeat=M))
def prob(x):
    return 2**sum(a*b for a,b in zip(x,x[1:]+x[:1]))/23**sum(x)
z=fsum(map(prob,rows)); prior=[prob(x)/z for x in rows]
lam=1.7
logC=max(2*log(fsum(p*exp(lam*dot(v,m)) for v,p in zip(rows,prior)))/sum(m)
         for m in rows if sum(m))
def norm(a):
    return [x/sum(a) for x in a]
for it in range(48):
    J=1+it%8
    w=[norm([rng.randrange(1,18) for i in range(M)]) for j in range(J)]
    choice=[norm([exp((it%10)*dot(v,b))*rng.randrange(1,8) for b in w]) for v in rows]
    check(rows,prior,w,choice,lam,logC)
print('48 adaptive menus, 64 subsets per menu. Joint, variable-cap, binary tilt and KL tests passed.')

# Uniformly random location of one spike. Here exp(lam)=20, sqrt(C)=8/5.
# G1 follows by the binomial inequality for ANY subset of size s.
M=32
for s in range(M+1):
    assert 1+F(19*s,M)<=F(8,5)**s
assert F(8,5)**2<20
# Without selection cost, the proposed bound on maximum score one would give
# 1 <= log(8/5)/log(20), contradicted even without using floating point.
assert F(8,5)<20
for m in (1,2,4,8,16,32):
    J=M//m
    # Select the fixed m-site block containing the spike. Score 1/m.
    # Compare exp(log 20) with exp(m log(8/5) + log J).
    assert 20<=F(8,5)**m*J
print('32-location spike. Omitting selection cost fails. Six fixed partitions pass.')

# Verify the cluster truncation on a cyclic list with all dependent configurations.
M=8; gamma=log(2); u=F(1,2)
for row in product((0,1),repeat=M):
    def size(i):
        if not row[i]:return 0
        seen={i};todo=[i]
        while todo:
            a=todo.pop()
            for j in ((a+1)%M,(a-1)%M):
                if row[j] and j not in seen:seen.add(j);todo.append(j)
        return len(seen)
    K=list(map(size,range(M)))
    v=[1+x*x for x in K];w=[F(a,sum(v)) for a in v]
    a=sum(p*2**k for k,p in zip(K,w) if k)
    for cut in range(1,M+1):
        small=F(0) if cut==1 else 2**(cut-1)*dot(w,row)/u
        large=sum(2**k for k in K if k>=cut)
        assert a<=small+large
print('2,048 exact cyclic cluster splits passed.')

# A selector can spoil conditional centering. Even unconditional zero fails.
pairs=[(1,-1),(-1,1)]
assert all(sum(x)==0 for x in zip(*pairs))
assert sum(max(x) for x in pairs)==2
# Flat commuting holonomy. L links of angle pi/L along one periodic direction,
# identity along the rest give identity plaquettes but trace/2=-1 on a winding loop.
from math import cos,pi
for L in [4,8,16,32,64]:
    assert abs(cos(L*(pi/L))+1)<1.e-14
print('Selection and flat-holonomy negative controls passed.')
# Fixed wave with finite angular wavelength on the whole torus. Temporal plaquettes
# can be uniformly small even though the winding trace changes by order one.
for L in [4,8,16,32,64]:
    assert 1-cos(2*pi/(L*L))<=2*pi*pi/L**4
    assert abs(cos(L*(2*pi*(L//2)/(L*L)))+1)<1.e-12
print('Smooth varying winding check passed. No spectral inference from a configuration.')


# Contractible b by b square loop on an isotropic periodic SU(2) lattice.
# The connection is diagonal. Use its first eigenvalue and reconstruct the
# normalized trace by the real part. All other directions have identity links.
from cmath import exp as phase
from math import sin
def link(y,t,b):
    return phase(1j*(pi/(2*b))*sin(pi*y/(2*b))*cos(pi*t/(2*b)))
def square(y,t,b):
    u=1+0j
    for i in range(b):
        u*=link(y,t,b)
    for i in range(b):
        u*=link(y+b,t,b).conjugate()
    return u.real
def facebound(y,t,b):
    a=link(y,t,b)
    return max(.5*abs(a-link(y+1,t,b))**2, .5*abs(a-link(y,t+1,b))**2)
for b in [2,3,4,8,12,16,32,64]:
    W=4*b
    P=max(facebound(y,t,b) for y in range(W) for t in range(W))
    assert P<=(pi**4/(32*b**4))*(1+1.e-11)
    V=[]
    for y in range(W):
        f=[square(y,j*b,b) for j in range(4)]
        d=cos(pi*y/(2*b))-sin(pi*y/(2*b))
        assert max(abs(f[j]-(1 if j%2 else cos(pi*d/2))) for j in range(4))<1.e-11
        for j in range(4):
            U=f[(j+1)%4]-f[(j+2)%4]
            JU=f[(j-1)%4]-f[(j-2)%4]
            assert abs(U-JU)<1.e-11
            V.append(U*U)
    mean=fsum(V)/len(V)
    assert mean>=.25-1.e-12
    print('b=%2d max V=%.8g, space and stride-time mean U^2=%.8f'%(b,P,mean))

# Stronger test. The offset in time makes the trace 2b-periodic but generically
# not b-periodic. Every fine shift has equal forward and reflected differences.
def link2(y,t,b):
    return phase(1j*pi/(4*b)*sin(pi*y/(2*b))*(1+cos(pi*t/b)))
for b in [2,3,4,8,12,16,32,64]:
    total=[]; P=0.
    for y in range(4*b):
        d=cos(pi*y/(2*b))-sin(pi*y/(2*b))
        alpha=pi*d/4
        loops=[]
        for t in range(2*b):
            h=link2(y,t,b)
            P=max(P,.5*abs(h-link2(y+1,t,b))**2,.5*abs(h-link2(y,t+1,b))**2)
            m=1+0j
            for j in range(b):
                m*=h*link2(y+b,t,b).conjugate()
            loops.append(m.real)
        for t in range(2*b):
            U=loops[(t+b)%(2*b)]-loops[t]
            JU=loops[(t-b)%(2*b)]-loops[(t-2*b)%(2*b)]
            c=cos(pi*t/b)
            assert abs(U-JU)<1.e-11 and abs(U-2*sin(alpha)*sin(alpha*c))<1.e-11
            assert U*U>=d**4*c*c/4-1.e-11
            total.append(U*U)
    mean=fsum(total)/len(total)
    assert mean>=3/16-1.e-11
    assert P<=(pi**4/(32*b**4))*(1+1.e-10)
    print('b=%2d max V=%.8g, all fine shifts mean U^2=%.8f'%(b,P,mean))

# Independent polar-angle quadrature for the SU(2) conditional second moment
# and a direct check of the normalized staple direction on the smooth example.
for s0 in (.1,.5,1.,2.,3.,8.,32.,120.,500.):
    count=16000
    angles=[pi*(j+.5)/count for j in range(count)]
    w=[sin(x)**2*exp(s0*(cos(x)-1)) for x in angles]
    d2=fsum(v*2*(1-cos(x)) for v,x in zip(w,angles))/fsum(w)
    assert 0<d2<=3/s0+1.e-12
for b in (2,3,4,8,12,16,32,64):
    xi=pi**2/(4*b*b)
    for y in range(4*b):
        for t in range(2*b):
            v=link2(y,t,b)
            staples=[link2(y+j,t,b) for j in (-1,1)]+[link2(y,t+j,b) for j in (-1,1)]+[v,v]
            m=sum(staples)
            assert max(abs(v-x) for x in staples)<=xi+1.e-13
            assert abs(m)>=6*(1-xi) and abs(v-m/abs(m))<=2*xi+1.e-13
print('Single-link moment bound passed at 9 tilts and staple geometry at 8 strides.')
print('All preflight checks passed.')
