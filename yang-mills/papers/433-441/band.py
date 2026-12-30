"""Checks for CDXXXIV. Exact endpoint identities and finite model diagnostics."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
from math import log, ceil
import numpy as np

def endpoint_check(b,j,s):
    # Positive symmetric stochastic matrix. Integer numerators suffice.
    P=np.array([[7,2,1],[2,5,3],[1,3,6]],dtype=object)
    def K(i):return np.linalg.matrix_power(P,i)
    F=np.diag(np.array([-1,0,1],dtype=object))
    L=3*b+2*j+8
    D=F@K(b)-K(b)@F
    def pred(t):
        A=K(t)@D@K(t)
        B=K(2*t+b)
        return {x:Q(A[x],B[x]) for x in product(range(3),repeat=2)}
    H=pred(j);Hn=pred(j+1)
    S=K(s); core=K(b+2*(j-s)); rev=K(L-b-2*j-2)
    total=Q(0); dv=Q(0); u=Q(0); common=Q(0); direct=Q(0)
    for a,h in H:
        r=defaultdict(lambda:defaultdict(int))
        for x,y in H:
            for z,t in H:
                weight=rev[h,a]*P[a,x]*S[x,z]*core[z,t]*S[t,y]*P[y,h]
                r[H[x,y]][z,t]+=weight
                dv+=weight*(H[x,y]-Hn[a,h])**2
        den={z:sum(b[z] for b in r.values()) for z in H}
        mass=sum(den.values())
        total+=mass
        assert sum(w*sum(law.values()) for w,law in r.items())==mass*Hn[a,h]
        for z in H:
            posterior=sum(w*law[z] for w,law in r.items())/den[z]
            direct+=sum(law[z]*(w-posterior)**2 for w,law in r.items())
        for w,law in r.items():
            for v,other in r.items():
                overlap=sum(Q(law[z]*other[z],den[z]) for z in H)
                u+=(w-v)**2*overlap/2
                common+=(w-v)**2*Q(sum(law.values())*sum(other.values()),2*mass)
    assert total==np.trace(K(L))
    assert 0<u==direct<=dv==common
for b,j in product((1,2),(1,2,3)):
    for s in range(1,j+1):
        endpoint_check(b,j,s)
print("12 exact three-state band, overlap and full-loss checks passed.")

def lift(N,d,gamma):
    rng=np.random.default_rng(N+d)
    M=np.zeros((2*N,2*N))
    sign=np.tile([1,-1],N)
    for i in range(d):
        u=rng.permutation(N)
        for x in range(2*N):
            y=2*u[x//2]+(x%2) ^ int(i<d//5)
            M[x,y]+=1/(2*d)
            M[y,x]+=1/(2*d)
    P=(1-2*gamma)*M+gamma*np.eye(2*N)+gamma/(2*N)
    lam=(1-2*gamma)*(1-2*(d//5)/d)+gamma
    assert np.allclose(P@sign,lam*sign)
    assert np.allclose(P.sum(0),1) and np.min(P)>0
    assert np.linalg.eigvalsh(P)[0]>0
    Pi=np.ones_like(P)/(2*N)
    Fast=P-Pi-lam*np.outer(sign,sign)/(2*N)
    f=np.linalg.norm(Fast,2)
    n=23
    for j in range(1,n):
        a=np.linalg.matrix_power(P,j)
        b=np.linalg.matrix_power(P,n-j)
        tr=np.trace((sign[:,None]*a)@(sign[:,None]*b))
        assert abs(tr-lam**j-lam**(n-j)) <= 2*N*f**n+1.e-11
        assert abs(np.trace(a@b)-1-lam**n)<=2*N*f**n+1.e-11
for N in (5,12,18):
    lift(N,70,.3)
print("66 signed-lift trace checks passed.")

for b in [10,50,100,500,1000,10000]:
    # Bound scales without generating the asymptotic examples.
    logd=16*log(b); logg=-4*log(b)
    logN=4*(b+1)*(log(2)+logd);l=ceil(logN)
    assert log(2*l)+logN+l*(log(4*l*l)-logd-2*logg)<0
    assert log(2)+logN+20*b*(log(2)+logg)<0
    logR=log(2)+logN/4
    assert 2*logR+log(2)-logN+4*log(b)<0
print("Six large-parameter checks of the trace, return and path estimates passed.")
