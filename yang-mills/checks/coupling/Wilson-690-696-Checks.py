"""Exact rational comparison of every displacement by separability."""
from fractions import Fraction as F
from itertools import product
def corr(a,b,d):
    return sum(v*b[i+d] for i,v in enumerate(a) if 0<=i+d<len(b))
def norm(a):return corr(a,a,0)
def R(a):return F(sum(a)**2,len(a)*norm(a))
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
            for x1 in (p,q):
                assert 21*max(x1)<=sum(x1)
                assert 54*max(x1[:2]+x1[-2:])<=sum(x1)
                for x2 in (x,y):
                    for k in range(-L,L+1):
                        for dist,cap in [(2,991),(3,974),(4,950),(8,810)]:
                            if abs(k)>=dist:
                                assert 1000*corr(x1,x2,k)<=cap*corr(x1,x2,0)
            Q+=w*v*pp*qq**3
            A+=w*v*pp*qq**2*corr(q,y,1)
            B+=w*v*pq*qp*qq**2
    assert 0<A<=B
    r=F(A,B)
    rho=F(S*S,L**4*Q)*(1+2*r)/3
    t=(1-F(A,Q))/rho

    return F(A,Q),rho
alpha,rho=mixed(32)
print("alpha,rho",float(alpha),float(rho))
for dist,cap,den,bad in [(2,991,54,8),(3,974,21,10),(4,950,21,10),(8,810,21,11)]:
    c=(alpha-F(cap,1000))*den/4
    if dist==2:c=min(c,(alpha-F(974,1000))*21/4)
    y=rho/100
    p=F(bad,100)
    z=2*y*(1-p)
    assert c>z
    gap=(y*(1-p)**2-z*z*p/(c-z)-(1-alpha))/alpha
    print("radius, allowed bad %, c, lower bound",dist,bad,float(c),float(gap))
    assert gap>F({2:109,3:16,4:96,8:25}[dist],10**6)
# Check local boundary incidence formula by explicit factor enumeration.
def incidence(L):
    freq={}
    from itertools import product
    for v in product(range(L),repeat=4):
        i=0 # axes equivalent
        def step(x,j,k):
            return tuple(a+k*(l==j) for l,a in enumerate(x))
        def outside(x):
            return int(any(a<0 or a>=L for a in x))
        t=sum(outside(step(v,3,k)) for k in (-1,1))
        pins=[]
        for j in (1,2):
            for b in (v,step(v,j,-1)):
                pins.extend([(y,o) for y,o in [(b,i),(step(b,j,1),i),(b,j),(step(b,i,1),j)] if outside(y)])
        assert len(pins)==len(set(pins))
        k=t+len(pins)
        I=int(v[0]==L-1)
        assert k==t+sum(2*I+(v[j]==L-1)+(3-I)*(v[j]==0) for j in (1,2))
        freq[k]=freq.get(k,0)+3
    assert sum(k*m for k,m in freq.items())==3*(14*L**3-2*L**2)
    assert sum(k*k*m for k,m in freq.items())==3*(38*L**3+118*L**2-22*L)
for l in (2,3,4,8):incidence(l)
L=32
s1=3*(14*L**3-2*L**2)
s2=3*(38*L**3+118*L**2-22*L)
d=F(7,10**6)
loss=s1*d*d/2+3*s2*d**4/32
h=F(1,64)
gamma=1-14*h*h/4
C=gamma/(gamma-14*h*h)*(1+(14*h/gamma)**2)
b=2*(3*h)**7/(5040*(1-6*h))
label=(1-6*L**4*b)*F(837,100000)
raw=1/(1/gamma+C/label)
print("continuous net estimate, rounding loss, all-boundary floor",float(raw),float(loss),float(raw-loss))
assert raw>F(789690,10**8) and loss<F(33568,10**9)
assert raw-loss>F(78633,10**7)>F(7859,10**6)>(1-alpha)/rho
# Exact square-root comparison for the finite trace test
q=F(7859,10**6)
s=F(1,100)
assert F(887,10000)**2>q and 506**2*16>s2
assert F(887,10000)+506*F(2,10**5)<F(1,10)
# Binary pair, density (1+r xy)/4. The two retained signs have
# inner product r so the centered gap of H is 1-r.
states=[(x,y) for x in (-1,1) for y in (-1,1)]
def mat(A,B):
    return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]
def trace(A):return sum(A[i][i] for i in range(4))
for r in [F(3,5),F(7,8),F(99,100)]:
    def update(j):
        return [[(1+r*b[0]*b[1])/2 if a[1-j]==b[1-j] else F(0) for b in states] for a in states]
    X,Y=update(0),update(1)
    P=[[(x+y)/2 for x,y in zip(a,b)] for a,b in zip(X,Y)]
    D=mat(X,Y);Dstar=mat(Y,X)
    W=D
    for m in range(11):
        Z=trace(mat(Dstar,W))-1
        lam=1-r
        bound=(1-2*lam)**2*(1-lam/2)**(2*m)
        assert bound<=Z<=r*r*(1-lam/2)**(2*m)
        if m==0:assert Z==r*r
        W=mat(P,mat(P,W))
print("33 rational trace tests passed")
