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
from math import factorial
def exp_bounds(x,n=64):
    x=F(x)
    assert 0<=x<n+2
    lo=sum(x**j/factorial(j) for j in range(n+1))
    return lo,lo+x**(n+1)/factorial(n+1)/(1-x/(n+2))
L=32
N=3*L**4
assert exp_bounds(F(10819,1000))[1]<50000
assert exp_bounds(9)[0]>4096
assert (3*6*L**3*F(10819,1000)-81)*(N-1)>2*10**13
# Enumerate the types of crossing factors per directed plane for small cubes.
from itertools import product
def count(L):
    hits={}
    def step(x,i,k=1):return tuple(t+k*(i==j) for j,t in enumerate(x))
    def inside(x):return min(x)>=0 and max(x)<L
    def add(face):
        pins=[a for a in face if not inside(a[0])]
        if len(pins)==0 or len(pins)==len(face):return
        keys=[a for a in pins if all(0<=u<L for j,u in enumerate(a[0]) if j==a[1])]
        assert keys
        k=keys[0]
        assert k not in hits
        hits[k]=face
    for x in product(range(-1,L),repeat=4):
        for i in range(3):
            add([(x,i),(step(x,3),i)])
            for j in range(i+1,3):
                add([(x,i),(step(x,i),j),(step(x,j),i),(x,j)])
    inc={}
    for f in hits.values():
        for key in f:
            if inside(key[0]):inc[key]=inc.get(key,0)+1
    assert len(hits)==18*L**3-3*L**2
    assert sum(inc.values())==30*L**3-12*L**2
    assert sum(z*z for z in inc.values())==3*(22*L**3+36*L**2-24*L)
    assert all(sum(key in face for face in hits.values())==1 for key in hits) if L<=3 else True
for l in (2,3,4,6):count(l)
M=18*L**3-3*L**2
u=F(3,5)*F(8,100000)**2
s1=30*L**3-12*L**2
s2=3*(22*L**3+36*L**2-24*L)
avg=F(7859,10**6)+u*s1/2+3*u**2*s2/32
assert M==586752 and avg<F(975,100000)
assert exp_bounds(31,100)[0]*F(8,100000)**3>6
print("boundary count and expectation cap",M,float(avg))
# Conditional two-step gap comparison, rational upper square roots.
c=(alpha-F(950,1000))*21/4
p=[F(2,100),F(4,10)]
y=[rho*F(75,10000),rho*F(45,10000)]
z=[2*a*(1-b) for a,b in zip(y,p)]
roots=[F(141422,10**6),F(632456,10**6)]
assert all(a*a>b for a,b in zip(roots,p))
assert c>sum(z)
gap=(sum(a*(1-b)**2 for a,b in zip(y,p))-sum(a*b for a,b in zip(z,roots))**2/(c-sum(z))-(1-alpha))/alpha
assert gap>F(574,10**6)
assert y[0]<1-alpha and sum(y)*(1-p[1])**2 <1-alpha
print("two-threshold lower bound",float(gap))
# Compressed spectrum and finite filter inequalities
t=F(1,10)
r=F(15,1000)
assert F(1,50)/(1+t*(F(1,50)+F(5,2)))>r
assert exp_bounds(6)[1]<20*sum(F(9**j,factorial(j)*factorial(j+1)) for j in range(6))
assert exp_bounds(3)[0]>20
for s,a in [(F(12,1000),F(14,1000)),(F(10,1000),F(18,1000))]:
    assert (exp_bounds(a)[1]+1/exp_bounds(a)[0])/2 < 1+2*(r-s)/(60-r)
    assert ((1-s)/(1+s))**2/4>F(1,5)
assert 2*350000000*F(14,1000)>3*N+100
assert 2*780000000*F(18,1000)>3*N+31*M+100
print("Filter exponent slack",2*350000000*F(14,1000)-3*N,2*780000000*F(18,1000)-3*N-31*M)
# Three binary sites, with the two outer sites in a commuting class.
# No reliance on sampled eigenvalues. Test matrix identities by fractions.
states=list(product([-1,1],repeat=3))
n=len(states)
def mat(f):return [[F(f(i,j)) for j in range(n)] for i in range(n)]
def times(A,B):return mat(lambda i,j:sum(A[i][k]*B[k][j] for k in range(n)))
def combine(*args):return mat(lambda i,j:sum(c*A[i][j] for c,A in args))
I=mat(lambda i,j:int(i==j))
def tr(A):return sum(A[i][i] for i in range(n))
def psd(A):
    assert all(A[i][j]==A[j][i] for i,j in product(range(n),repeat=2))
    A=[row[:] for row in A]
    for i in range(n):
        assert A[i][i]>=0
        if A[i][i]==0:
            assert not any(A[i][i:])
            continue
        for j in range(i+1,n):
            f=A[j][i]/A[i][i]
            for k in range(i+1,n):A[j][k]-=f*A[i][k]
for tau in [F(1,6),F(1,5)]:
    pi=[(1+tau*x*y)*(1+tau*y*z)/8 for x,y,z in states]
    def Q(k):
        return mat(lambda i,j:pi[j]/(pi[i]+pi[i^(1<<(2-k))]) if j in [i,i^(1<<(2-k))] else 0)
    A,B,C=[Q(k) for k in range(3)]
    assert times(A,C)==times(C,A) and times(A,B)!=times(B,A)
    D=times(B,times(A,C))
    H=combine((3,I),(-1,A),(-1,B),(-1,C))
    hh=times(combine((1,I),(-1,A)),combine((1,I),(-1,C)))
    G=combine((1,H),(-2*t/(1+t),hh))
    def adj(X):return mat(lambda i,j:X[j][i]*pi[j]/pi[i])
    def weighted(X):return mat(lambda i,j:pi[i]*X[i][j])
    assert G==adj(G)
    psd(weighted(combine((1,H),(-1,G))))
    # rational comparison via congruence by J=I+t(5/2+H)
    J=combine((1+F(5,2)*t,I),(t,H))
    psd(weighted(combine((1,times(J,times(G,J))),(-1,times(J,H)))))
    X=combine(((60+r)/(60-r),I),(-2/(60-r),G))
    prev,Y=I,X
    for m in range(1,5):
        op=times(Y,D)
        const=sum(op[0])
        V=times(adj(op),op)
        wedge=(tr(V)**2-tr(times(V,V)))/2
        det=sum((op[i][j]*op[k][l]-op[i][l]*op[k][j])**2*pi[i]*pi[k]/(pi[j]*pi[l])
                for i,k,j,l in product(range(n),repeat=4))/4
        assert det==wedge
        HS=tr(V)-const**2
        assert HS<=wedge/const**2<=HS+HS**2/(2*const**2)
        prev,Y=Y,combine((2,times(X,Y)),(-1,prev))
print("Eight noncommuting filter and determinant checks passed.")
