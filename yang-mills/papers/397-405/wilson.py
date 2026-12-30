"""Coupled SU(2) Wilson square walls, including the nonlinear score.

This is a deliberately sparse action. Only temporal walls above k horizontal
squares, the spatial walls between successive squares at anchor times, and
the horizontal magnetic weights at those times are present. The quadrature
uses k=2. Its end pins are traces on the actual interacting return law.
The rational inequalities do not rely on character truncation or quadrature.
Python 3, NumPy and SciPy. Run with assertions enabled.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"
from fractions import Fraction as F
from math import comb
import numpy as np
from numpy.testing import assert_allclose
from scipy.optimize import brentq
from scipy.special import ive

if not __debug__:
    raise RuntimeError('Enable assertions')


def constants():
    q = F(1,100)
    d = (1+q)/(1-q)**3 - 1
    A = 2*q*(1+q)/(1-q)**5
    B = 6*q**2*(1+q)/(1-q)**7
    H = q*(1+9*q+9*q**2+q**3)/(1-q)**7
    for j in range(1,100):
        c = lambda m: comb(m+6,6) if m>=0 else 0
        assert (j+1)*2*comb(j+3,5)==6*(c(j-2)+c(j-3))
        assert comb(j+2,3)**2==sum(a*c(j-i-1) for i,a in enumerate([1,9,9,1]))
    c = (B+H)/(1-d)
    e = (H-q+q*d)/(1-d) + (A/(1-d))**2
    kappa = F(1,4)-4*c
    assert c < F(12882,10**6) and e < F(2694,10**6)
    assert kappa > F(19847,100000)
    prices = [(q+e)**2/kappa**2,e**2/kappa**2]
    assert sum(prices) < F(4275,10**6)
    print('Rational envelope: curvature %.9f, prices %.9f + %.9f = %.9f' %
          (float(kappa), *map(float, prices), float(sum(prices))))
    return tuple(float(v) for v in [q,d,A,B,H,c,e,kappa])


Q,DELTA,A,B,H,C,E,KAPPA = constants()


def tail_prices(mmax=4):
    # Coefficientwise majorant L=H/(1-d)+A^2/(1-d)^2.
    # Exact rational remainder after taking all characters through degree m.
    q = F(1,100)
    d = (1+q)/(1-q)**3 - 1
    A = 2*q*(1+q)/(1-q)**5
    H = q*(1+9*q+9*q**2+q**3)/(1-q)**7
    L = H/(1-d)+(A/(1-d))**2
    f = [F(0)]  # H/(1-d)
    g = [F(0)]  # A/(1-d)
    tails=[]
    for j in range(1,mmax+1):
        f.append(comb(j+2,3)**2+sum((r+1)**2*f[j-r] for r in range(1,j+1)))
        g.append(comb(j+2,3)*(j+1)+sum((r+1)**2*g[j-r] for r in range(1,j+1)))
        coef=f[j]+sum(g[r]*g[j-r] for r in range(j+1))
        L-=coef*q**j
        assert L>0
        tails.append(float(L))
    assert_allclose(tails[0],E,atol=1e-17)
    return np.array(tails)


TAILS=tail_prices()


def basis(t,degree):
    t = np.asarray(t,float).ravel()
    M = np.zeros((3,len(t),degree+1))
    z,dp,d2 = M
    z[:,0],z[:,1],dp[:,1]=1,t,1
    for j in range(2,degree+1):
        z[:,j]=t*z[:,j-1]-z[:,j-2]
        dp[:,j]=t*dp[:,j-1]+z[:,j-1]-dp[:,j-2]
        d2[:,j]=t*d2[:,j-1]+2*dp[:,j-1]-d2[:,j-2]
    return M


def wall(q,steps,N):
    # Weight normalized to make the trivial multiplier one before adding
    # the spatial potentials. Test contraction of four sides over all rows.
    beta = brentq(lambda b: (ive(2,b)/ive(1,b))**(4*steps)-q,1.e-3,12.*steps)
    multipliers=ive(np.arange(1,N+2),beta)/ive(1,beta)
    coeff=multipliers**(4*steps)
    assert_allclose(coeff[1],q,atol=1e-14)
    assert np.all(coeff<=q**np.arange(N+1)*(1+1e-11))
    return beta,coeff


def radial(size):
    theta=np.pi*np.arange(1,size+1)/(size+1)
    return 2*np.cos(theta),2*np.sin(theta)**2/(size+1)


def experiment(size,q=Q,qt=Q,b=4,s=3,n=6):
    degree=16
    t,w=radial(size)
    beta,temporal=wall(q,b,degree)
    gamma,spatial=wall(qt,s,degree)
    z,d,d2=basis(t,degree)
    assert_allclose((z.T*w)@z,np.eye(degree+1),atol=1e-13)
    def validate(coeff,steps):
        D=(z*coeff)@z.T
        dx=(d*coeff)@z.T
        dxx=(d2*coeff)@z.T
        dxy=(d*coeff)@d.T
        assert abs(D-1).max()<DELTA
        assert abs(dx).max()<A and abs(dxx).max()<B and abs(dxy).max()<H
        mixed=dxy/D-dx*dx.T/D**2
        hxx=dxx/D-(dx/D)**2
        assert abs(mixed-coeff[1]).max()<E
        largest=.5*(hxx+hxx.T+np.hypot(hxx-hxx.T,2*mixed))
        assert largest.max()<C
        single=(z*coeff**(1/steps))@z.T
        assert_allclose(np.linalg.matrix_power(single*w,steps),D*w,atol=2e-13)
        return D
    T=validate(temporal,b)
    W=validate(spatial,s)
    # The actual return is an interacting path on a spatial pair of loops.
    y=np.stack([np.repeat(t,size), np.tile(t,size)],axis=1)
    h=np.array([1.3,-.8])
    mask=np.exp(y@h/2)*W.ravel()
    weight=np.outer(w,w).ravel()*mask
    S=np.kron(T,T)*weight
    right=np.array([-1.4,.9])
    Kc=(basis(right,degree)[0]*temporal)@z.T
    r=np.kron(*Kc)
    for _ in range(n-3):
        r=S@r
    # Y is the first row after X. The log-score normalization and all
    # one-sided potentials disappear from its conditional covariance.
    stats=[]
    for x in ([0.,0.],[.3,.75],[1.,-1.1],[-1.7,1.2]):
        m1,m2,_=basis(x,degree)
        d0=(m1*temporal)@z.T
        sc=(m2*temporal)@z.T/d0
        fx=np.column_stack((np.repeat(sc[0],size),np.tile(sc[1],size)))
        p=np.kron(*d0)*weight*r
        p/=p.sum()
        F=y-p@y
        f=fx-p@fx
        gram=lambda g:(g.T*p)@g
        cov=gram(F)
        J=(F.T*p)@f
        coef=np.linalg.solve(cov,J)
        explained=J.T@coef
        residual=gram(f-F@coef)
        assert_allclose(gram(f),explained+residual,atol=1e-15)
        assert_allclose((F.T*p)@(f-F@coef),0,atol=1e-14)
        assert np.linalg.eigvalsh(explained).max()<(Q+E)**2/KAPPA
        assert np.linalg.eigvalsh(residual).max()<E**2/KAPPA
        assert np.linalg.eigvalsh(residual).min()>1e-17
        if qt>0:
            assert abs(cov[0,1])>1e-4
        # Improve the response using successive character features.
        tailtrace=[]
        old=gram(f)
        for m,tail in enumerate(TAILS,start=1):
            Z=basis(y.ravel(),m)[0][:,1:].reshape(len(y),2*m)
            Z=Z-p@Z
            fit=Z@np.linalg.solve(gram(Z),(Z.T*p)@f)
            extra=gram(f-fit)
            assert np.linalg.eigvalsh(old-extra).min()>-1.e-18
            assert np.linalg.eigvalsh(extra).max()<tail**2/KAPPA
            old=extra
            tailtrace.append(np.trace(extra))
        assert_allclose(tailtrace[0],np.trace(residual),atol=1.e-18)
        # Directly differentiate the normalized predicted features.
        def average(u):
            kernel=(basis(u,degree)[0]*temporal)@z.T
            law=np.kron(*kernel)*weight*r
            return (law@y)/law.sum()
        step=1.e-4
        check=np.stack([(average(x+u)-average(x-u))/(2*step) for u in step*np.eye(2)],axis=1)
        assert_allclose(J,check,atol=1.e-10)
        stats.append([cov[0,1], np.trace(explained),*tailtrace])
    return np.array(stats)


if __name__=='__main__':
    a,b=experiment(22),experiment(32)
    assert_allclose(a,b,rtol=5.e-10,atol=1.e-18)
    print('Coupled walls k=2, b=4, s=3, n=6. Deterministic quadrature')
    print('Residual budgets m=1..4:', ' '.join('%.8g'%i for i in TAILS**2/KAPPA**2))
    print('  covariance      explained     residual traces m=1..4')
    for row in b:
        print(' '.join('%13.7g'%v for v in row))
