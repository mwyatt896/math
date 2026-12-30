"""DCXXXV. Rational three-state check and Gaussian sharpness diagnostics."""
import numpy as np
from fractions import Fraction as F

W=[[26,1,6],[1,26,6],[6,6,3]]
S=[[F(v,sum(row)) for v in row] for row in W]
P=[F(sum(row),81) for row in W]
t=range(3)
def prod(a,b):
    return [[sum(a[i][k]*b[k][j] for k in t) for j in t] for i in t]
S2=prod(S,S)
def cost(f):
    tot=sum(P[i]*f[i]**2 for i in t)
    v=tot-sum(P[i]*sum(S[i][j]*f[j] for j in t)**2 for i in t)
    d=tot-sum(P[i]*sum(S[i][k]*f[k]*S[k][j] for k in t)**2/S2[i][j]
              for i in t for j in t)
    return d/v
assert cost([1,-1,0]) == F(13935751,24561376)
assert cost([1,1,0]) == F(10681277695,12396719328)
f=[1,-1,0]
cov=sum(S[2][i]*S[i][j]*f[i]*f[j] for i in t for j in t)
assert cov**2/((1-S[2][2])*(1-S2[2][2]))==F(3125,5544)

def sweep(r):
    p,q=r.shape
    v=np.eye(p+q)[:,:p]
    for k in range(p+q-2,-1,-1):
        for i in range(p):
            j=k-i
            if 0<=j<q:
                a=r[i,j]
                v[[i,p+j],:] = np.array([[1,a],[a,1]])@v[[i,p+j],:]/np.sqrt(1-a**2)
    assert np.max(abs(v[:p].T@v[:p]-v[p:].T@v[p:]-np.eye(p)))<1e-10
    return v[p:]

def gauss(r):
    p,q=r.shape
    z=[]
    for j in range(q):
        left=np.vstack(z+list(np.eye(p+q)[:p]))
        ort=np.linalg.qr(left.T)[0].T[j:]
        ort*=np.sign(np.diag(ort[:,:p]))[:,None]
        w=np.eye(p+q)[p+j]
        for i in reversed(range(p)):
            w=w*np.sqrt(1-r[i,j]**2)+r[i,j]*ort[i]
        z.append(w)
    z=np.stack(z)
    assert np.max(abs(z@z.T-np.eye(q)))<1e-10
    return z[:,:p]

rng=np.random.default_rng(63035)
for p in range(1,6):
    for q in range(1,6):
        for k in range(8):
            r=rng.random((p,q))*.47
            h=np.linalg.norm(sweep(r),2)
            g=np.linalg.norm(gauss(r),2)
            assert abs(1/(1+h*h)-(1-g*g))<1e-10
            theta=sum(max(np.arctanh(r[i,j]) for i in range(p) for j in range(q)
                          if i+j==k0) for k0 in range(p+q-1))
            assert h<=np.sinh(theta)+1e-10
print('DCXXXV exact three-state ratios and 200 Gaussian sweeps passed.')
