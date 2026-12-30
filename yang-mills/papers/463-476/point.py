"""Algebraic checks related to P1, P24-P26.  Finite models only."""
import numpy as np
# 2D cyclic Wilson torus.  Plaquette angles are independent conditioned on
# total zero. In a fixed flux-zero fiber each plaquette list has equal
# counting multiplicity by solving edges on a dual spanning tree.
cases=0
for m in (3,5,9,15):
    theta=2*np.pi*np.arange(m)/m
    c=np.cos(theta)
    s=np.sin(theta)
    k=(np.arange(m)[None,:]-np.arange(m)[:,None])%m
    for beta in (.15,.9,1.8,5.,12.):
        f=np.exp(beta*(c-1))
        f=f/f.sum()
        T=f[k]
        F=(f*s)[k]
        for period in range(7,21):
            volume=4*period
            mat=lambda n: np.linalg.matrix_power(T,n)
            Z=mat(volume)[0,0]
            pair=(F@F@mat(volume-2))[0,0]/Z
            assert pair<=2.e-14
            def chord(n):
                value=mat(n)[0,:]*mat(volume-n)[:,0]
                return value@(2-2*c)/Z
            for n in range(1,period//4+1):
                assert chord(2*n)<=2*chord(n)+1e-12
                cases+=1
print('odd/even cyclic torus strip tests:',cases)
# Lattice T3 evaluated by two integrations. Check the correlations are
# moments, and verify the fourth-moment coefficient via Gaussian quadrature.
from numpy.polynomial.hermite_e import hermegauss
x,w=hermegauss(5); w/=np.sqrt(2*np.pi)
q=2-2*np.cos(np.arange(24)*2*np.pi/24)
a=q[:,None,None]+q[None,:,None]+q[None,None,:]
b=q[:,None,None]+q[None,:,None]
amp=np.divide(b,np.sqrt(a*(a+4)),out=np.zeros_like(a),where=a>0)
omega=2*np.arcsinh(np.sqrt(a)/2)
variance=amp.mean()
for j in range(1,11):
    C=(amp*np.exp(-j*omega)).mean()
    tt=np.arange(256)*2*np.pi/256
    direct=sum((np.divide(b,a+2-2*np.cos(t),out=np.zeros_like(a),
                          where=a>0)*np.cos(j*t)).mean() for t in tt)/len(tt)
    assert abs(C-direct)<1e-12
    Y=x[:,None]*np.sqrt(variance)
    Z=Y*C/variance+x[None,:]*np.sqrt(variance-C*C/variance)
    gamma=(w@((Y*Y-variance)*(Z*Z-variance))@w)/4
    assert abs(gamma-C*C/2)<1.e-15
    C2=(amp*np.exp(-2*j*omega)).mean()
    assert (C2/C)**2<=np.exp(-2*j*omega[amp>0].min())+1.e-12
print('point-source Wick coefficient and spectral ratios: 10 lags')

