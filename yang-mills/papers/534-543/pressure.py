"""Finite transfer checks of R1 through R4. Uses real symmetric positive transfer
matrices with reversible two-mark insertions, not Wilson samples.
"""
import numpy as np
from math import comb, factorial
from numpy.testing import assert_allclose as close
rng=np.random.default_rng(53471)
cnt=0
for run in range(48):
    n=3+run%5
    C=rng.uniform(.1,2,(n,n));T=C.T@C+1.1*np.eye(n)
    levels,Q=np.linalg.eigh(T); psi=abs(Q[:,-1]);pi=psi**2
    K=T*psi[None,:]/psi[:,None]/levels[-1]
    mark=rng.uniform(-.9,.9,(2,n,n));mark=(mark+mark.transpose((0,2,1)))/2
    J=pi[None,:,None]*K[None,:,:]/2
    mark-=(J*mark).sum()
    g=(K*mark.mean(axis=0)).sum(axis=1)
    R=np.linalg.inv(np.eye(n)-K+pi[None,:])
    h=R@g; u=2*h
    V=mark+h[None,None,:]-h[None,:,None]
    def cond(x):return (K*x.mean(axis=0)).sum(axis=1)
    close(cond(V),0,atol=1e-13)
    c2,c3=cond(V**2),cond(V**3); c4=cond(V**4)-3*c2**2
    chi=pi@c2; W=c2-chi
    alg=pi@(c4+3*W**2+4*u*c3+6*u**2*W)
    # Independent Cauchy extraction from the tilted leading level.
    s=.09*np.exp(2j*np.pi*np.arange(64)/64)
    vals=[]
    for x in s:
        z=np.linalg.eigvals(K*np.exp(x*mark).mean(axis=0))
        vals.append(np.log(z[np.argmin(abs(z-1))]))
    deriv=[(factorial(j)*np.mean(vals/s**j)).real for j in range(5)]
    close(chi,deriv[2],atol=1e-9)
    # Carry raw moments of the path energy by binomial convolution.
    E=[K*(mark**j).mean(axis=0) for j in range(5)]
    A=np.eye(n); L=[A]+[np.zeros((n,n)) for j in range(4)]
    d=[0.]
    for m in range(1,9):
        L=[sum(comb(j,q)*L[q]@E[j-q] for q in range(j+1)) for j in range(5)]
        def moment(j):
            return sum(comb(j,q)*np.sum(pi[:,None]*L[q]*(h[:,None]+h[None,:])**(j-q)) for q in range(j+1))
        k3=moment(3)-pi@u**3
        D=moment(4)-3*moment(2)**2-(pi@u**4-3*(pi@u**2)**2)
        d.append(D)
        close(k3/m,deriv[3],atol=1e-8)
        correction=6*((R@W)*pi)@((np.eye(n)-L[0])@(R@W))/m
        close(D/m+correction,deriv[4],atol=1e-8)
        if m>1:
            step=6*(W*pi)@(np.linalg.matrix_power(K,m-2)@W)
            close(d[m]-2*d[m-1]+d[m-2],step,atol=1e-10)
            assert D/m>=d[m-1]/(m-1)-1e-11
        else:close(alg,D,atol=1e-11)
        cnt+=1
print('Third and fourth pressure identities',cnt,'block convexity checks',cnt-48,'conditional cancellations',48)
# Weighted finite differences test all monomials through degree 16.
cnt=0
for p in range(17):
    for delta in (.04,.17,.4,.7):
        sec=(p*delta**(p-1)-p*(-delta)**(p-1))/(2*delta)
        integral=0 if p<4 or p%2 else 4*p*delta**(p-1)
        close(sec-integral/(4*delta),2*(p==2),atol=1e-12)
        cnt+=1
print('Fourth derivative tent identities',cnt)

# Independent pressure profile from the nearly degenerate two-state example
for r in (2,4,8,16,32,64):
    eps=r**(-8); a=r**(-5)
    def scaled(y):
        z=a*r**(-3)*y
        return np.cosh(z)/(1+(np.sinh(z)/eps)**2)**1.5
    c=.01
    assert (scaled(c)+scaled(-c)-2*scaled(0))/c**2 < -2.98
    assert np.max(scaled(np.linspace(-r, r, 501))) <=1+1e-14
print('Narrow peak profiles',6)

