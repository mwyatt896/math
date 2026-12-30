"""Trace, count, affinity, and mutual information checks for note XV.
Finite integrations and matrix equalities only. No four-dimensional
continuum claim. All information is in nats.
"""
import numpy as np
from scipy.special import xlogy, iv
from itertools import product

def cube(beta):
    # Spatial open cube, cyclic group of order two. Gauge-fix a spanning tree.
    edges=[(s,s^a) for s in range(8) for a in (1,2,4) if not s&a]
    tree=[(x&(x-1),x) for x in range(1,8)]
    rem=[e for e in edges if e not in tree]
    E={e:j for j,e in enumerate(edges)}
    states=np.ones((32,12))
    states[:,[E[e] for e in rem]]=list(product([-1.,1.],repeat=5))
    faces=[]
    for a,b in ((1,2),(1,4),(2,4)):
        for s in range(8):
            if s&(a|b): continue
            faces.append([E[s,s+a],E[s,s+b],E[s+a,s+a+b],E[s+b,s+a+b]])
    assert len(faces)==6 and len(rem)==5
    half=np.exp(.5*beta*(states[:,faces].prod(axis=2).sum(axis=1)-6))
    J=np.zeros((32,32))
    for u in product([-1,1],repeat=7):
        g=(1,)+u
        signs=np.array([g[x]*g[y] for x,y in edges])
        J+=np.exp(beta*((states*signs)@states.T-12))
    return J*half[:,None]*half[None,:]/128

def check(T):
    ev,H=np.linalg.eigh(T)
    assert np.min(ev)>-1e-10*ev[-1]
    K=T/ev[-1]
    ev=np.maximum(ev/ev[-1],0)
    h=abs(H[:,-1]);assert min(h)>0 and np.linalg.norm(K@h-h)<1e-10
    pi=h*h
    for n in (1,2,4,9):
        M=np.linalg.matrix_power(K,n)
        p=M*M; Z=p.sum(); p/=Z
        z=sum(ev**(2*n));assert np.isclose(z,Z)
        px=p.sum(axis=1)
        I=xlogy(p,p/np.outer(px,px)).sum()
        c=M*np.outer(h,h)
        Ic=xlogy(c,c/np.outer(pi,pi)).sum()
        assert Ic-1.e-10<=np.log(Z)<=I+1.e-10
        A=np.sqrt(p)
        assert abs(np.linalg.norm(A,2)-1/np.sqrt(Z))<1.e-10
        assert Z**-2-1.e-10<=np.linalg.norm(A@np.sqrt(px))**2<=1/Z+1.e-10
        x=ev**(2*n)
        lag=np.array([np.trace(np.linalg.matrix_power(A.T@A,j)) for j in range(1,9)])
        assert np.allclose(lag,[sum(x**j)/Z**j for j in range(1,9)])
        for j in range(1,7):
            relative=lag[j-1]*lag[j+1]/lag[j]**2-1
            positive=.5*sum(sum((np.outer(x,x)**j)*(x[:,None]-x[None,:])**2))/sum(x**(j+1))**2
            assert abs(relative-positive)<1.e-10
        for E in (0,.2,.75,1.5,4):
            assert np.log(np.sum(ev>=np.exp(-E)))<=np.log(z)+2*n*E+1.e-10
for beta in (.08,.24,.4,.51,.63,1.,1.7,2.):
    check(cube(beta))
print("C1-C8: eight gauge-reduced Z2 spatial cubes, 32 opposite-slice laws.")

# Rounded quadrature for a circle of 4 spatial links, compact U(1).
# Pure electric transfer on the holonomy, normalized Fourier coefficients.
for beta in (1.,2.,5.,8.,12.):
    angles=2*np.pi*np.arange(96)/96
    kernel=np.exp(beta*(np.cos(angles)-1))
    K=kernel[(np.arange(96)[:,None]-np.arange(96))%96]/kernel.sum()
    eig=np.linalg.eigvalsh(K)
    assert abs(eig[-2]-iv(1,beta)/iv(0,beta))<1.e-10
    check(np.linalg.matrix_power(K,4))
print("U(1) circle: five 96-point quadratures and first Bessel coefficients.")
# A positive nonuniform Perron vector and explicitly known simple top pair.
for t in np.linspace(.25,1.25,17):
    h=np.array([np.cos(t),np.sin(t)])
    f=np.array([-h[1],h[0]])
    pi=h*h
    u=.65**16
    M=np.outer(h,h)+u*np.outer(f,f)
    Q=M*M/(1+u*u); q=Q.sum(axis=0)
    C=M*np.outer(h,h)
    A=xlogy(C,C/np.outer(pi,pi)).sum()
    B=xlogy(Q,Q/np.outer(q,q)).sum()
    assert abs(A/u**2-.5)<.01 and abs(B/u**2-2)<.03
print("C9: 17 nonuniform stationary/periodic asymptotic comparisons.")
# A single extra two-state mode has bounded log trace cost but arbitrary gap.
for v in (10,100,1000,10000):
    for gap in (1.e-3,1.e-7,1.e-15):
        assert np.log1p(np.exp(-v*gap))<=np.log(2.)
print("Spectator trace test: 12 cases.")

