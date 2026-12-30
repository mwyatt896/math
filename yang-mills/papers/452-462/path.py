"""Finite checks of the column bounds, twisted mixed costs and limiting range."""
from fractions import Fraction as F
from itertools import product
from math import factorial, exp, tanh, ceil
import numpy as np
from scipy.optimize import minimize_scalar
from scipy.special import softmax
rng=np.random.default_rng(459)
def exp_upper(x):
    s=sum(x**k/factorial(k) for k in range(11))
    return s+x**11/factorial(11)/(1-x/12)
e1=exp_upper(F(1,1000))
e2=exp_upper(F(35,24))
assert e1<F(1002,1000) and (e2-1)/(e2+1)<F(623,1000)
assert F(3,8)*F(1002,1000)/(1-F(623,1000)*F(1002,1000))<1
print("W6: exact rational comparison, both strict margins passed.")
def bound(w):
    y=1/(1+np.exp(w))
    return y*(w-2*y/3)/6
o=minimize_scalar(lambda w:-bound(w),bounds=(0.,10.),method='bounded',options=dict(xatol=1.e-13))
assert .04191862<-o.fun<.04191863
print('W7: B* numerical optimization %.10f at omega %.7f'%(-o.fun,o.x))
for A in [20,500,10000,1.e6]:
    m=ceil(3*A/8)
    b=1/(24*A)
    s=.001
    q=tanh((A/(2*m)+8*(m-1)*b)/2)
    Bs=np.expm1(s)/np.expm1(s/m)/(1-q*exp(s))
    eta=12*tanh(b)*(2*Bs-1)
    if A>=500: assert eta<1
    print("scaled A=%g, m=%d, eta=%.8f"%(A,m,eta))
# A four-edge spatial square with Z/2 links. Use its exact kinetic
# logarithmic oscillation in place of (A1). The comparison uses deliberately
# conservative 12-neighbor estimates, while W below uses its true graph.
x=np.array(list(product([-1,1],repeat=4)))
S=1-x.prod(axis=1)
ix=np.arange(16)
adj=np.ones((4,4))-np.eye(4)
acts=x*np.roll(x,-1,axis=1)
gi=np.argmin(((x[:,None,None,:]-x[None,None,:,:]*acts[None,:,None,:])**2).sum(3),axis=2)
def tv(a,b):return np.abs(a-b).sum()*.5
ctr=0
for beta,bs,m,L in product([.18,.37,.52],[.0003,.0015],[2,3],[7,10]):
    kernel=np.exp(beta*x@x.T-bs*(S[:,None]+S[None,:])/2)
    kernel/=(2*np.cosh(beta))**4
    M=[np.linalg.matrix_power(kernel,t) for t in range(L+1)]
    d=2*np.arctanh(np.tanh(beta)**m)
    omega=d+8*bs*(m-1); q=tanh(omega/2); s=.1
    eta=12*tanh(bs)*(2*sum(exp(s*j/m) for j in range(m))/(1-q*exp(s))-1)
    assert eta<1
    C=exp(s)/(1-eta)
    def u(t):return q**(np.asarray(t)//m)
    a=np.arange(1,L)
    B=tanh(bs)*np.kron(u(np.abs(a[:,None]-a)),adj)
    W=np.linalg.solve(np.eye(len(B))-B,np.kron(u(L-a)[:,None],np.eye(4))).reshape(-1,4,4)
    assert np.all(W.sum(2)<=C*np.exp(-s*(L-a[:,None])/m)+1.e-12)
    assert np.allclose(W,W.transpose(0,2,1))
    J=exp(2*omega)*(2*omega*W[m-1]+4*bs*adj@W[:m-1].sum(0))
    jL=exp(2*omega)*(2*omega+48*bs*(m-1))*C*exp(-s*(L-m)/m)
    assert J.sum(1).max()<=jL+1e-12
    H=np.log(M[L])
    eig=np.linalg.eigvalsh(kernel)
    assert eig[-2]/eig[-1]<=exp(-s/m)+1e-12
    for e,f in product(range(4),repeat=2):
        i=ix^(1<<e);j=ix^(1<<f)
        delta=H[i,:]-H
        assert abs(delta[:,j]-delta).max()<=J[e,f]+2e-12
        # Product-group action sends each incident edge to its negative.
        g=ix^(1<<e);h=ix^(1<<f)
        D=H[:,gi[0,g]]-H[:,gi[0,:]]
        if e!=f:
            inc=np.array([e,(e+1)%4]); inc2=np.array([f,(f+1)%4])
            assert abs(D[:,h]-D).max()<=J[inc,:][:,inc2].sum()+1e-11
        ctr+=1
    for trial in range(8):
        left,right,edge,t=rng.integers([16,16,4,L-1]); t+=1
        def marginal(y):
            return M[t][left,:]*M[L-t][:,y]/M[L][left,y]
        changed=right^(1<<edge)
        gap=np.abs((marginal(right)-marginal(changed))@x[:,::-1]/2)
        assert np.all(gap<=W[t-1,:,edge]+1e-11)
print("W2-W5: %d link mixed differences, gauge rotation inequalities and 192 bridge marginals passed."%ctr)

