"""E.650-653. A logarithmic trapezoidal enclosure for C1, with direct point counts."""
from flint import arb, arb_poly,ctx
from math import isqrt, factorial
import numpy as np
assert __debug__
ctx.prec=3520
P,T,B,K=117223,186000,256,3120
N=2*P
c=2*arb.pi()/arb(N).sqrt()
assert all(P%d for d in range(2,isqrt(P)+1)) and P<T
assert 1/arb(78)<c<1/arb(76) and c*arb('1.5').cos()>1/arb(1200)
assert (arb(K)/B).exp()>T and (arb(K)/B).exp()<200000
assert 2*10**9/((3*B*arb.pi()).exp()-1) < arb('1e-1030')
# Point counts from the discriminant of the equation in y.
assert 4*T**3+3*T*T+316*T+1156<2**63
def prime_trace(p):
    if p==2:
        return p-sum((y*y+x*y-x**3+x*x+79*x-289)%2==0 for x in range(p) for y in range(p))
    leg=np.full(p,-1,dtype=np.int8)
    t=np.arange(1,(p+1)//2,dtype=np.int64)
    leg[t*t%p]=1
    leg[0]=0
    x=np.arange(p,dtype=np.int64)
    return -int(leg[(((4*x-3)*x-316)*x+1156)%p].sum(dtype=np.int64))
def coefficients():
    factor=[0]*(T+1)
    a=[0,1]
    for n in range(2,T+1):
        p=factor[n]
        if not p:
            for i in range(n*n,T+1,n):
                factor[i]=n
            a.append(prime_trace(n))
            assert a[-1]**2<=4*n
        else:
            d=n//p
            a.append(a[d]*a[p]-(p*a[d//p] if p not in (2,P) and d%p==0 else 0))
    assert [a[i] for i in (2,3,5,13,23,29,P)]==[-1,-3,-4,-6,-6,-6,1]
    return a

a=coefficients()
# For k>0 take a provable upper bound for T/y via a ball upper endpoint.
sums=[arb(0) for j in range(81)]
for k in range(K+1):
    u=arb(k)/B
    y=u.exp()
    M=min(T,int((T/y).upper().ceil().unique_fmpz()))
    assert 0<M<=T and (M+1)*y>T
    term=(1 if k==0 else 2)*c*y*arb_poly(a[:M+1])((-c*y).exp())/B
    for r in range(len(sums)):
        sums[r]+=term
        term*=u**2/((2*r+1)*(2*r+2))
# Uniform aliasing and truncation, including t=k/B=0 and both signs of k.
assert arb('1.5').exp()<5 and 4*5*(1200+1200**2)*1200<76*10**9
assert 1/(1-(-c).exp())<79
trunc=4*(200000**2)*(T+2)*79**2*(2*K+1)*(-arb(T)/78).exp()
assert trunc<arb('1e-1009')
assert ((2-arb(T)/78)/B).exp()<arb(1)/2
omitted=16*(200000**2)*79**2*(-arb(T)/78).exp()
assert omitted<arb('1e-1009')
# Enclose all h_{2k} to k=80, storing the Taylor coefficients of G and P.
s=[z+arb(0,'1e-1005') for z in sums]
assert abs(s[0])<arb('1e-1000') and abs(s[1])<arb('1e-1000')
h4='8.94384739590088904641759168346833061221419928739317546155859'
assert abs(s[2]-arb(h4))<arb('1e-59')
assert all(x>0 for x in s[2:])
print("C1 |h2| < 10^-1000, h4 within 10^-59 of",h4)
# Positive even moments beyond k=160 and bound on the full Taylor tail.
assert arb('5.5').exp()>3*78 and arb('7.1').exp()<16*76
assert 2*(1/(1-(-arb(3)).exp())**2-1)<arb(1)/2
assert (arb(7)/arb('5.5'))**162>1560*arb(16).exp()
assert 8*factorial(10)*78**10<10**27
tail=10**27*arb('0.4')**162/(1-arb('0.4')**2)
assert tail<arb('1e-37')
print("h_{2k} positive for k >= 2. Tail for |z|<=4 after z^160 < 10^-36.")
# w=z^2. G(w)=H(z)/z^2=h2+wP(w). Polynomial through degree 78 of P.
R=16
P0=arb_poly(s[2:])
def norm(p,r=R):
    return sum(abs(p[k])*r**k for k in range(len(p)))
assert norm(P0-P0[0],1)<25
assert norm(P0-P0[0],arb('1e-1000'))<arb('2e-999')
assert P0[0]>8
Q=P0
D0=arb_poly([1])
roots=['1.73353224715782688313','2.33521073422517082516',
       '3.04515892157587192445','3.58968450682503648478']
for (a,b),root in zip([(3,4),(5,6),(9,10),(12,13)],roots):
    # Sign changes and centers for an approximate factorization.
    L,U=arb(a),arb(b)
    left=P0(-L)>0
    assert left!=(P0(-U)>0)
    for k in range(96):
        mid=(L+U)/2
        m=P0(-mid)
        assert abs(m)>0
        if (m>0)==left: L=mid
        else: U=mid
    assert abs(P0(-L))>arb('1e-36') and abs(P0(-U))>arb('1e-36')
    assert (P0(-L)>0)!=(P0(-U)>0)
    assert abs(L.sqrt()-arb(root))<arb('1e-20')
    assert abs(U.sqrt()-arb(root))<arb('1e-20')
    print("Simple zero pair at +/- i times",root,"within 10^-20")
    t=(L+U)/2
    l=arb_poly([1,1/t])
    Q=Q//l
    D0*=l
assert norm(P0-Q*D0)<arb('1e-25')
J=[1/Q[0]]
for n in range(1,257):
    J.append(-sum(Q[i]*J[n-i] for i in range(1,min(n+1,len(Q))))/Q[0])
B0=arb_poly(J)
assert norm(B0)<12000 and norm(1-B0*Q)<arb('1e-5')
assert abs(P0[0]-s[2])<arb('1e-990')
prod=arb(1)
for t in (3,5,9,12):
    prod*=1-arb('2.89')/t
assert prod>arb(1)/200 and (arb(16)/13-1)**4>arb(1)/400
assert arb(1)/(200*13000)-arb('1e-24')>arb('1e-7')
print("Residual norm < 10^-25. Inverse norm < 12000. Inverse defect < 10^-5.")
