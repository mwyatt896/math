"""Window estimates under noncommuting dynamics. Python 3, NumPy."""
import numpy as np
from math import cos,sin,sqrt,exp
rng=np.random.default_rng(447)
adj=lambda A:A.conj().T
norm=np.linalg.norm
op=lambda A:norm(A,ord=2)
def random_matrix(n):
    return rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))
def unitary(n):
    return np.linalg.qr(random_matrix(n))[0]
def study(n,d):
    # Vary the subspace at each time, with unsuppressed reentry.
    I=np.eye(n)
    h=[random_matrix(n)[:,0]]
    h[0]/=norm(h[0])
    U=[unitary(n)[:,:rng.integers(1,n)] for i in range(d+1)]
    E=[u@adj(u) for u in U]
    gamma=rng.uniform(.05,.9,d)
    L=[np.zeros((n,n),complex)]
    B=[];C=[]
    P=[E[0]]
    M=[np.empty((n,0),complex)]
    for i in range(d):
        # A* A <= E + (1-gamma) Q
        W=unitary(n)
        A=(W*rng.uniform(.68,1,n))@adj(W)@unitary(n)@(E[i]+sqrt(1-gamma[i])*(I-E[i]))
        h.append(A@h[i])
        B.append(E[i+1]@A@E[i]);C.append(E[i+1]@A@(I-E[i]))
        P.append(B[i]@P[i])
        L.append(B[i]@L[i]@adj(B[i])+C[i]@adj(C[i])/gamma[i])
        M.append(np.hstack([B[i]@M[i],C[i]/sqrt(gamma[i])]))
        assert norm(L[-1]-M[-1]@adj(M[-1]))<1.e-10
        assert norm(C[i]@adj(C[i])-E[i+1]@A@adj(A)@E[i+1]+B[i]@adj(B[i]))<1.e-10
        assert norm(h[i+1])**2+gamma[i]*norm((I-E[i])@h[i])**2<=norm(h[i])**2+1.e-10
        assert norm(E[i+1]@h[i+1]-P[i+1]@h[0])**2 <= op(L[-1])*(1-norm(h[-1])**2)+1.e-10
    Ln=np.array([op(l) for l in L[:-1]])
    for m in range(d):
        J=(1+gamma[m:]@Ln[m:])/sum(gamma[m:])
        assert norm(h[-1])<=norm(P[m]@h[0])+sqrt(J*(1-norm(h[-1])**2))+1.e-10
        r=.3
        eig,vec=np.linalg.eigh(adj(P[m])@P[m])
        p=norm(adj(vec[:,eig>r*r])@h[0])
        rho=sqrt(r*r+(1-r*r)*p*p)
        assert norm(P[m]@h[0])<=rho+1.e-10
        assert norm(h[-1])**2<=1-((1-rho)/(1+sqrt(J)))**2+1.e-10

for i in range(90):
    study(3+i%4,8)
print('720 noncommuting window checks and 720 return-operator recursions passed.')

I=np.eye(4)
e=np.array([1,1,-1,-1])/2
f=np.array([1,-1,1,-1])/2
pi=np.ones((4,4))/4
def rotating(b,oscillate):
    t=sqrt(b/(b+1)); g=1/(b+1)
    u=1/sqrt(b) if oscillate else 0.
    tau=t+(1-t)/(1+4*u) if oscillate else 1-1/(4*b)
    z=tau*cos(2*u)
    prev=e.copy()
    L=0.
    for j in range(b):
        w=cos(u)*e+(-1)**j*sin(u)*f
        v=cos(u)*e-(-1)**j*sin(u)*f
        E=np.outer(w,w)
        A=t*I+(1-t)*pi+(tau-t)*E
        assert A.min()>0 and max(abs(A.sum(1)-1))<1.e-10
        assert np.linalg.eigvalsh(A)[0]>0
        assert abs(v@A@w-z)<1.e-10
        C=v@A@(I-E)
        L=L*z*z+norm(C)**2/g
        prev=A@prev
    assert abs(L-t*t*sin(2*u)**2*(1-z**(2*b))/((1-z*z)*g))<1.e-8
    if not oscillate:
        assert norm(prev-e*tau**b)<1.e-10 and L<1.e-10
    return z**b,norm(prev),L/b
for b in (8,32,128,512,2048):
    q0=rotating(b,False);q=rotating(b,True)
assert abs(q[0]-exp(-2))<.01 and 1-q[1]<.05 and abs(q[2]-1+exp(-4))<.05
print('Fixed and rotating stochastic comparisons at 5 lengths passed.')
