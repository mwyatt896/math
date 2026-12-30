"""Disjoint SU(2) Wilson tubes, with vertex-disjoint square bases.

Run with Python 3, NumPy and SciPy. These deterministic quadrature checks use
only temporal plaquettes along the tubes. They are not an isotropic simulation.
The analytic estimates do not rely on the spectral truncation in this file.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"

from fractions import Fraction as F
from math import comb, factorial
import numpy as np
from numpy.testing import assert_allclose
from scipy.optimize import brentq
from scipy.special import ive

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

N, p0, C = 6, .01, .4


def exact_bounds():
    # Vandermonde products of Bessel series. Powers of (beta/2)^(2n+2k).
    def coeff(n, k, shift):
        return sum(F(1, factorial(j)*factorial(k-j)*factorial(n-shift+j)*
                     factorial(n+shift+k-j)) for j in range(k+1))
    for n in range(1, 11):
        for k in range(15):
            central = coeff(n,k,0)
            assert central == F(comb(2*n+2*k,k), factorial(n+k)**2)
            assert coeff(n,k,1) == central*F(n+k,n+k+1)
    p = F(1,100)
    d = (1+p)/(1-p)**3-1
    c = F(2,5)
    a = 2*p*(1+p)/(1-p)**5
    h = p*(1+9*p+9*p**2+p**3)/(1-p)**7
    assert d < F(41,1000)
    assert ((1+d)/(1-d))**2/3 < c
    assert 16*c*(a/(1-d))**2 < 32*p**2
    assert 16*c*(h/(1-d)+(a/(1-d))**2) < 9*p
    assert (1-d)**3/(1+d)**4 > F(3,4)
    print("Exact Bessel coefficient and uniform rational bounds passed.")


def characters(size, degree):
    # Haar class measure on SU(2), t = trace(g) = 2 cos(theta).
    theta = np.pi*np.arange(1, size+1)/(size+1)
    w = 2*np.sin(theta)**2/(size+1)
    t = 2*np.cos(theta)
    f = np.zeros((size,degree+1))
    df = np.zeros_like(f)
    f[:,0], f[:,1], df[:,1] = 1, t, 1
    for j in range(2,degree+1):
        f[:,j] = t*f[:,j-1]-f[:,j-2]
        df[:,j] = f[:,j-1]+t*df[:,j-1]-df[:,j-2]
    assert_allclose((f.T*w)@f,np.eye(degree+1),atol=1e-13)
    # The four unit S^3 link metrics give |dt|^2=4(4-t^2).
    assert_allclose((df.T*(w*4*(4-t*t)))@df,
                    np.diag([4*j*(j+2) for j in range(degree+1)]),atol=2e-10)
    return t,w,f,df


def calibrated(b,p):
    def residual(beta):
        return 4*b*np.log(ive(2,beta)/ive(1,beta))-np.log(p)
    beta = brentq(residual,.001,10*b,xtol=1e-13)
    dims = np.arange(1,18)
    a = ive(dims,beta)/ive(1,beta)
    assert_allclose(a[1]**(4*b),p,rtol=1e-11)
    assert np.all(a[1:] <= (1+1.e-12)*a[1]**np.arange(1,len(a)))
    # Independent integration of the normalized single-link Wilson weight.
    t,w,f,_ = characters(384,len(a)-1)
    density = np.exp(beta*(t/2-1))
    assert_allclose(w@density,2*ive(1,beta)/beta,rtol=2e-12)
    integral = ((w*density)@f)/(w@density)/dims
    assert_allclose(integral,a,atol=5e-14,rtol=5e-13)
    return beta,a


def block(b,p,size):
    beta,a = calibrated(b,p)
    t,w,f,df = characters(size,len(a)-1)
    lam = a**(4*b)
    K = lambda j: (f*lam**j)@f.T
    K1 = K(1)
    # Four oriented links per base and b Markov steps per stride.
    fine = (f*a**4)@f.T
    assert_allclose(np.linalg.matrix_power(fine*w,b), K1*w,atol=2e-12)
    assert_allclose(K1@w,1,atol=1e-14)
    delta = (1+p)/(1-p)**3-1
    assert np.max(abs(K1-1)) <= delta
    # A few independent normalized joint singular-value checks.
    for i,j in ((0,0),(0,-1),(size//2,-1)):
        joint = (w*K1[i,:])[:,None]*K1*(w*K1[:,j])[None,:]
        D = joint/np.sqrt(np.outer(joint.sum(1), joint.sum(0)))
        sv = np.linalg.svd(D,compute_uv=False)
        assert_allclose(sv[0],1,atol=1e-13)
        assert sv[1] <= delta
    # Scalar score derivative with respect to t. Normalize conditionally
    # on endpoints x,z before multiplying by the full spatial gradient.
    A = (df*lam)@f.T
    K2 = K(2)
    mean = (A*w)@K1/K2
    variance = ((A**2/K1)*w)@K1/K2 - mean**2
    assert variance.min() >= p**2*(1-delta)/(1+delta)**2
    grad2 = 4*(4-t*t)
    E = C*grad2[:,None]*variance
    assert E.max() < 32*p**2
    G = C*np.sqrt(np.outer(grad2,grad2))*(((df*lam)@df.T)/K1-A*A.T/K1**2)
    assert abs(G).max() < 9*p
    Z = np.sum(lam**N)
    def ring(j):
        density = np.outer(w,w)*K(j)*K(N-j)/Z
        assert_allclose(density.sum(),1,atol=2e-13)
        return density
    J = np.sum(ring(2)*E)
    assert J > .75*p**2
    return np.array([beta, J, np.sum(ring(2)*E**2),
                     np.sum(ring(1)*G**4),np.log1p(np.sum(lam[1:]**N))])


if __name__ == "__main__":
    exact_bounds()
    print("N=6, p0=.01, C=.4, k=(Nb) floor(Nb/2)^2")
    print("  b    beta0     beta_w        J       mean tr(E^2)   mean tr|G|^4    log Z")
    previous = None
    for b in (2,8,32,128):
        k = (N*b)*(N*b//2)**2
        rows = []
        for p in (p0,p0/b):
            low,high = (block(b,p,s) for s in (32,64))
            assert_allclose(low,high,rtol=2.e-10,atol=0)
            rows.append(high)
        J,T,U,L = rows[0][1:]+(k-1)*rows[1][1:]
        if previous is not None:
            assert J > previous[0] and T < previous[1] and U < previous[2]
        previous = J,T,U
        print(f"{b:3}  {rows[0][0]:8.4f} {rows[1][0]:8.4f}  {J:11.6g} "
              f"{T:13.6g}  {U:13.6g}  {L:11.6g}")
