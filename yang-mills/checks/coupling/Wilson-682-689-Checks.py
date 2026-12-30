"""Exact rational comparison of every displacement by separability."""
from fractions import Fraction as F
from itertools import product
def corr(a,b,d):
    return sum(v*b[i+d] for i,v in enumerate(a) if 0<=i+d<len(b))
def norm(a):return corr(a,a,0)
def R(a):return F(sum(a)**2,len(a)*norm(a))
def check(L):
    n=L+1
    q=[k*(n-k)*(20*n*n-29*k*(n-k)) for k in range(1,n)]
    p=[a+b for a,b in zip(q,q[1:])]+[0]
    alpha=F(corr(q,q,1),norm(q))
    K=F(norm(p),4*norm(q))
    r=alpha/K
    assert 0<=r<=1
    for d in range(-L,L+1):
        if d:
            for x in (p,q): assert corr(x,x,d)<=alpha*norm(x)
        assert 2*corr(p,q,d)<=norm(p)
        if d in (0,1):assert 2*corr(p,q,d)==norm(p)
    assert r*K==alpha
    rho=R(q)**3*R(p)*(1+2*r)/3
    t=(1-alpha)/rho
    print(L,float(alpha),float(rho),1+int(10**6*t))
    return t
for L in [2,3,4,6,8,12,16,24,32,48,64]:check(L)

# A lower bound on the infinite-volume margin only IF the finite gaps pass.
from math import factorial
ell=32
N=3*ell**4
h=F(1,64)
gamma=1-14*h*h/4
K=gamma/(gamma-14*h*h)
C=K*(1+(14*h/gamma)**2)
# Log error per link using exp(x)<=1/(1-x)
b=2*(3*h)**7/(factorial(7)*(1-6*h))
exterior=36*N*F(1,10**11)
target=F(837,100000)
label=(1-2*N*b)*target
raw=(1-exterior)/(1/gamma+C/label)
assert raw>F(7882,10**6)>check(32)
print('gamma,C,2Nb,exterior loss,conditional raw floor:',*[float(v) for v in (gamma,C,2*N*b,exterior,raw)])
# high-degree cap
assert sum((k+1)**2 for k in range(7))==140
def mixed(L):
    n=L+1
    u=[k*(n-k) for k in range(1,n)]
    S=Q=A=B=0
    for d,w in [(0,1),(2,12)]:
        q=[x*(n*n-d*x) for x in u]
        p=[a+b for a,b in zip(q,q[1:])]+[0]
        S+=w*sum(p)*sum(q)**3
        for e,v in [(0,1),(2,12)]:
            y=[x*(n*n-e*x) for x in u]
            x=[a+b for a,b in zip(y,y[1:])]+[0]
            pp,qq,pq,qp=[corr(a,b,0) for a,b in [(p,x),(q,y),(p,y),(q,x)]]
            assert pq==corr(p,y,1) and qp==corr(q,x,-1)
            for k in range(-L,L+1):
                assert corr(p,y,k)<=pq and corr(q,x,k)<=qp
                assert corr(p,x,k)<=pp and corr(q,y,k)<=qq
                if k:
                    assert corr(q,y,k)<=corr(q,y,1)
                    assert corr(p,x,k)*qq<=pp*corr(q,y,1)
            Q+=w*v*pp*qq**3
            A+=w*v*pp*qq**2*corr(q,y,1)
            B+=w*v*pq*qp*qq**2
    assert 0<A<=B
    r=F(A,B)
    rho=F(S*S,L**4*Q)*(1+2*r)/3
    t=(1-F(A,Q))/rho
    print("mixed",L,1+int(10**6*t))
    return t
for L in [4,8,12,16,24,32,48,64]:mixed(L)
assert mixed(32)<F(7859,10**6)
assert raw>F(78879,10**7)>mixed(32)
