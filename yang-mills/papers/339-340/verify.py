"""Numerical consistency checks for CCCXXXIX and CCCXL. Run using Python 3 and NumPy."""
import math as m
import numpy as np
from itertools import product
rng=np.random.default_rng(2703)
def delta(x): return np.arcsinh(np.sqrt(x)/2)
def phi(A): return delta(np.linalg.eigvalsh(A).clip(0.)).sum()
# Scalar Gaussian integral, midpoint quadrature on a large interval.
x=np.linspace(-11,11,801); y=x[None,:]
for z in (.25,1.,5.):
    A=1+z*z/2; p=m.sqrt(A*A-1)
    v=np.exp(-p*x*x/2)
    K=(x[1]-x[0])/m.sqrt(2*m.pi)*np.exp(-z*z*(y*y+x[:,None]**2)/4-(x[:,None]-y)**2/2)
    calc=v@(K@v)/(v@v)
    assert abs(calc-m.exp(-m.asinh(z/2))) < 1e-10
print('Scalar Gaussian checks passed')
# Fourier check on periodic scalar covariant shifts. Each complexified
# mode contributes two transverse eigenvalues and a zero.
k=np.array(list(product(range(4),repeat=3)))
for twist in (np.zeros(3),np.array([.7,0.,-.2]),np.ones(3)):
    spectrum=0
    for q in k:
        z=np.exp(1j*(2*m.pi*q+twist)/4)-1
        D=np.array([[-z[1],z[0],0],[-z[2],0,z[0]],[0,-z[2],z[1]]])
        assert np.allclose(np.linalg.eigvalsh(D.conj().T@D),[0,z.conj()@z,z.conj()@z])
        spectrum+=2*delta(float(np.vdot(z,z).real))
    if not twist.any(): ref=spectrum
    assert spectrum >= ref-1e-8
    print('twisted trace excess',round(spectrum-ref,9))
# Commuting and noncommuting random projector check of signed bound
# on Z/4Z. Each vertex has only two possibly noncommuting neighbors.
Q=[]
for j in range(4):
    v=rng.normal(size=2);v/=np.linalg.norm(v)
    w=np.zeros(4);w[[j,(j+1)%4]]=v
    Q.append(np.outer(w,w))
H=sum(Q); A=sum((-1)**j*Q[j] for j in range(4))
assert np.linalg.eigvalsh(H@H+4*H-A@A).min()>=-1e-12
for b in [1,2,8,64]:
    h=m.pi/(4*b)
    assert 4*(1-m.cos(h))+2*(1-m.cos(2*h))<=12*(1-m.cos(h))+1e-13
print('Projection and midpoint checks passed')
# Finite window weights and improved threshold via separable sine spectrum.
for size in [16,32,64,128]:
    j=np.arange(1,size+1)
    w=np.sqrt(2/(size+1))*np.sin(m.pi*j/(size+1))
    t=m.cos(m.pi/(size+1))
    r=(w.sum()**2/size)**4
    assert np.allclose(w@w,1.) and abs(w[:-1]@w[1:]-t)<1e-10
    v=2*np.cos(m.pi*j[::2]/(size+1))+1
    u=(2/(size+1))/np.tan(m.pi*j[::2]/(2*(size+1)))**2
    assert abs(u.sum()-size)<1e-9
    pair=np.outer(v,v).ravel()
    weights=np.outer(u,u).ravel()
    S=0.
    for i in range(0,len(pair),64):
        S+=np.sum(weights[i:i+64,None]*weights[None,:]/(81-pair[i:i+64,None]*pair[None,:]))
    g_sine=(81-(1+2*t)**4)/r; g_opt=size**4/S
    assert 0<g_opt<=g_sine
    print('window size %d, sine %.8f, optimized %.8f'%(size,g_sine,g_opt))
# Stationary covariance checks for alternating sums and additive endpoint loss
for u in (.03,.2,1.,3.):
    r=m.exp(-u); n=20000; j=np.arange(1,n)
    def v(x):return n+2*((n-j)*x**j).sum()
    err=abs(v(-r)/v(r)-m.tanh(u/2)**2)
    assert err<0.0001
    assert abs(1-2*r*r/(1+r*r)-m.tanh(u))<1e-12
print('Transfer and scalar filter checks passed')
# Projective plane example, direct posterior residual.
for q in [2,3,5,7,11]:
    P=np.array([(1,i,j) for i in range(q) for j in range(q)]+[(0,1,j) for j in range(q)]+[(0,0,1)])
    N=len(P); A=((P@P.T)%q==0).astype(float)
    assert np.allclose(A@A,q*np.eye(N)+np.ones((N,N)))
    T=(A+2*m.sqrt(q)*np.eye(N))/(q+1+2*m.sqrt(q))
    f=np.arange(N)%2; f=(f-f.mean())/f.std()
    loss=1-((T@np.diag(f)@T)**2/(T@T)).sum()/N
    assert -1e-12<=loss<=1.
    print('plane order %d, exact nonlinear residual %.8f'%(q,loss))
print('Checks complete. Finite examples do not verify asymptotic Yang-Mills claims.')
