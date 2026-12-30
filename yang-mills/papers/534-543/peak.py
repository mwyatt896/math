"""Finite checks of XX's auxiliary field examples. No Wilson samples.

Only Python and NumPy are required. Checks evaluate the mark crossing
equations and a two-state susceptibility by independent differentiations.
"""
from itertools import product
import numpy as np
from numpy.testing import assert_allclose as close

# Continuous example x=log(beta), integrate u=beta z using t=log u.
# Beyond the first few crossings the upper integration limit can be clipped.
u0,w0=np.polynomial.legendre.leggauss(300)
def mark(x):
    a,b=-44.,min(x,5.)
    t=(a+b)/2+(b-a)/2*u0
    u=np.exp(t)
    wt=w0*(b-a)/2*u*np.exp(-u)
    sig=np.sin(0.5*(t-x))
    return wt@sig, -(wt*u)@sig # beta B and beta^2 B'
def bisect(f,a,b):
    fa=f(a)
    assert fa*f(b)<0
    for _ in range(65):
        m=(a+b)/2
        if f(m)*fa>0:a=m
        else:b=m
    return (a+b)/2
roots=[]
for i in range(1,9):
    x=bisect(lambda z: mark(z)[0],2*np.pi*i-1.,2*np.pi*i+1.)
    b,db=mark(x)
    assert abs(b)<1.e-12 and .35<abs(db)<.5
    roots.append(x)
close(np.diff(roots),2*np.pi,atol=1.e-11)
print("Oscillatory mark crossings",len(roots))

# Adjacent lacunary marks, remove exp(-3q) to avoid underflow.
def lac(t,n):
    q=2.**n
    m=np.arange(1,n+7)
    rel=2.**(m-n)
    terms=(-1.)**(m-n)*np.exp(q*(3-rel-2/rel)-t/rel)
    return terms.sum(), -(terms/rel).sum()
for n in range(2,22):
    t=bisect(lambda s:lac(s,n)[0],-1.,1.)
    b,db=lac(t,n)
    assert abs(b)<1.e-12 and -.51<db<-.49
print("Lacunary mark crossings",20)

# One time column. Two mark laws with tilted weights equal at x=B.
# Compare pressure curvature against the independent energy covariance sum.
# At zero effective field the signs have correlation ratio (1-t)/(1+t).
z=np.array([0.,.18,.61])
for B in np.linspace(1,9,21):
    prob=np.array([[.4,.15,.45],[.25,.55,.2]])
    def p(x):
        masses=prob@np.exp(-(x-B)*z)
        w=np.sqrt(masses)
        T=np.outer(w,w)*np.array([[1,np.exp(-x)],[np.exp(-x),1]])
        return np.log(np.linalg.eigvalsh(T)[-1])
    t=np.exp(-B)
    means=prob@z
    var=prob@(z*z)-means**2
    b=(means[1]-means[0])/2
    expected=var.mean()+t/(1+t)**2+b*b/t
    eps=min(0.002,0.15*t)
    second=(-p(B-2*eps)+16*p(B-eps)-30*p(B)+16*p(B+eps)-p(B+2*eps))/(12*eps**2)
    close(expected,second,atol=2.e-6,rtol=3.e-6)
print("Two-state pressure curvature checks",21)

# Exhaustive finite-graph disagreement and axial positivity check.
N=8
spins=np.array(list(product([-1,1],repeat=N)))
edges=[(i,i^(1<<d)) for i in range(N) for d in range(3) if i<(i^(1<<d))]
diff=np.stack([spins[:,i]!=spins[:,j] for i,j in edges],axis=1)
cnt=0
for B,h in product([.1,1.,2.,3.,6.,10.],[-.08,0,.05]):
    p=np.exp(h*spins.sum(1)-B*diff.sum(1))
    p/=p.sum()
    assert (p@diff<=np.exp(-B)+1.e-13).all()
    assert ((spins.T*p)@spins>=-1.e-12).all()
    cnt+=len(edges)
print('Finite graph bond checks',cnt)

