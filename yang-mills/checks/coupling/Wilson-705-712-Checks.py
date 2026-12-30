from fractions import Fraction as F
from math import factorial
from itertools import product
from collections import Counter
def Z(u):
    term=F(1)
    lo=term
    for k in range(1,25):
        term*=u*u/(4*k*(k+1))
        lo+=term
    return lo,lo+term*2*u*u/(4*25*26)
p=F(257,256)
a=6*p
terms=[(a*a/4)**k/(factorial(k)*factorial(k+1)) for k in range(25)]
mhi=(sum(2*i*t for i,t in enumerate(terms))+100*terms[-1])/a/sum(terms)
assert mhi<F(764,1000)
assert 1-mhi**2-3*mhi/a>F(36,1000)
z0=Z(F(6))[0]
z1=Z(a)[1]
assert z1**256/z0**257 < sum(F(15611,10000)**k/factorial(k) for k in range(20))
c=F(18,1000)
assert c*(1-6*c*36/(2*256))>F(178,10000)
print('tilted maximum mean and variance floor',float(mhi),float(1-mhi**2-3*mhi/a))
# 0 through L-1 are free. A private link tangent to each face is selected.
# At a double upper corner the lower orientation index is selected.
def pins(L):
    for axis in range(4):
        for sign in (-1,L):
            for i in range(3):
                if i==axis:continue
                for u in product(range(L),repeat=3):
                    v=u[:axis]+(sign,)+u[axis:]
                    if sign==L and axis<3 and i>axis and v[i]==L-1:continue
                    yield v+(i,)
def group(x):
    return 2*x[4]+((sum(x[:4])-x[x[4]])%2)
def nearby(x):
    i=x[4]
    for j in range(4):
        if j==i:continue
        for s in (-1,1):
            u=list(x);u[j]+=s
            yield tuple(u)
        if j!=3:
            for a,b in [(0,0),(1,0),(0,-1),(1,-1)]:
                u=list(x);u[i]+=a;u[j]+=b;u[4]=j
                yield tuple(u)
def hist(L):
    S=set(pins(L))
    assert len(S)==18*L**3-3*L**2
    H=Counter()
    for x in S:
        g=group(x)
        if g==0:H[0]+=1;continue
        H[sum(1 for y in nearby(x) if y in S and group(y)==g-1)]+=1
    return H
H=hist(32)
M=sum(H.values())
print('previous group neighbors',H,'total',M)
def deficit(k):
    u=F(764,1000)
    return 36-(6-k+k*u)**2-k*(1-u*u)
Lcost=M*F(15611,10000)-F(178,10000)*sum(v*deficit(k) for k,v in H.items())
print('cost',float(Lcost),float(Lcost/M))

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
        assert 1000*sum(p[1:-1])*sum(q[1:-1])**3>=939*sum(p)*sum(q)**3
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
assert Lcost<861117
j=F(862200-861117,257)
assert sum(j**k/factorial(k) for k in range(21))>F(1000,15)
c2=min((alpha-F(991,1000))*54/4,(alpha-F(974,1000))*21/4)
bad=F(76,1000)
y=rho/100
z=2*y*(1-bad)
gap=(y*(1-bad)**2-z*z*bad/(c2-z)-(1-alpha))/alpha
print('implied raw floor',float(gap))
assert 2*F(18,1000)*287000000-3*3*32**4-862200>100
# Tangent weights summed over the box using permutation symmetry of transverse coordinates.
from itertools import combinations_with_replacement
n=33
u=[k*(n-k) for k in range(1,n)]
A=[]
for d in (0,2):
    q=[x*(n*n-d*x) for x in u]
    a=[x+y for x,y in zip(q,q[1:])]+[0]
    A.append((a,q))
(a,q),(b,y)=A
S=sum(a)*sum(q)**3+12*sum(b)*sum(y)**3
L4=32**4
hs=count=0
for j,k,l in combinations_with_replacement(range(32),3):
    m=1 if j==l else (3 if j==k or k==l else 6)
    for i in range(32):
        W=L4*(a[i]*q[j]*q[k]*q[l]+12*b[i]*y[j]*y[k]*y[l])
        h=max(0,760*W-361*S)
        assert 1000*h<=1609*400*W
        hs+=m*h
        count+=m
assert count==L4
Hmean=F(hs,400*S*L4)
c4=(alpha-F(950,1000))*21/4
g=rho/100
t=F(95,100)
K=F(1609,1000)
target=F(175,1000)
margin=(g*(2*t-t*t-Hmean*target/(1-K*g/c4))-(1-alpha))/alpha
print('tangent normalization, implied floor',float(Hmean),float(margin))
assert 1-K*g/c4>0 and margin>F(27,10**6)
assert mhi<F(763588,1000000)
assert Hmean<F(1132,1000)
assert gap>F(169,10**6) and margin>F(28,10**6)
assert H==Counter({0:164608,1:4576,2:125338,3:34380,4:257850})
