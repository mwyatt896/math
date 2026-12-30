"""H50 supplementary marking check using H45, transported to t=+4i/3. No floating decisions."""
from fractions import Fraction as F
from math import factorial, comb, isqrt
from itertools import permutations
import sys
if not __debug__:raise RuntimeError('Assertions required')
S=1<<640
def rat(x):
    v=F(x)*S
    return (v.numerator//v.denominator,-((-v.numerator)//v.denominator))
def div(a,k):
    assert k>0
    return (a[0]//k,-((-a[1])//k))
def ratio(x,y):
    assert y[0]*y[1]>0
    l=[F(u,w) for u in x for w in y]
    return (rat(min(l))[0],rat(max(l))[1])
def mul(x,y):
    l=[u*w for u in x for w in y]
    return div((min(l),max(l)),S)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def diff(a,b):return (a[0]-b[1],a[1]-b[0])
def times(c,x):
    a,b=x
    return (c*a,c*b) if c>=0 else (c*b,c*a)
def widen(x,e):return (x[0]-e,x[1]+e)
def norm(x):return max(abs(x[0]),abs(x[1]))
def square_root(n):
    a=isqrt(n*S*S)
    return (a,a+1)
def power(x,n):
    if not n:return (S,S)
    return mul(x,power(x,n-1))
def gamma(k):
    # integrate exp(-x) x^(k/6-1) up to R=(5/2)^6
    b=F(5,2);R=b**6; n=1420
    assert R>240 and sum(F(5**j,factorial(j)) for j in range(10))>128
    assert 6*b**k*R**(n+1)/factorial(n+1)<F(1,2**330)
    a=6*b**k; g=(0,0)
    for j in range(n+1):
        g=add(g,rat(a/(6*j+k)))
        a=a*(-R)/(j+1)
    return widen(g,2*(S>>330))
def initial(k):
    # f_k divided by its gamma-dependent leading coefficient
    Y=[(0,0)]*5
    a=F(1,2**(k-1));l=k
    for m in range(100):
        for j in range(5):Y[j]=add(Y[j],rat(a*F(l-1,4)**j))
        a*=-F(l**5,64*(l+1)*(l+2)*(l+3)*(l+4)*(l+5));l+=6
    assert F(1,64)*F(l+5,l-1)**4<F(1,32)
    assert 2*abs(a)*F(l-1,4)**4 < F(1,2**550)
    return [widen(y,S>>550) for y in Y]
N=178
def prepare(x):
    r=x**6;a,b=r.numerator,r.denominator
    C=256*16**7
    d=[(b*(j==0)+a*comb(7,j))+(b if j==1 else 0) for j in range(8)]
    U=(0,24,-50,35,-10); V=(1,5,10,10,5)
    # Y(v), s=x(1+v/16), 16 D(v) dY/dv=M(v)Y
    rows=[[] for _ in range(5)]
    for j in range(7):
        z=C//16**j
        rj=a*comb(6,j)
        for i in range(4):rows[i].append((j,i+1,4*(b*(j==0)+rj)*z))
        for l in range(5):
            rows[4].append((j,l,-(U[l]*b*(j==0)+V[l]*rj)*(z//4**(4-l))))
    den=16*d[0]*C
    corr=[-16*d[j]*(C//16**j) for j in range(1,8)]
    return rows,den,corr
def advance(Y,prep,v):
    rows,den,corr=prep
    assert v[0]>=0 and v[1]<=S
    coeff=[Y]
    for n in range(N-1):
        cur=[]
        for i,row in enumerate(rows):
            a=b=0
            for j,l,c in row:
                if j>n:break
                lo,hi=coeff[n-j][l]
                if c<0:lo,hi=hi,lo
                a+=c*lo;b+=c*hi
            for j,c in enumerate(corr):
                if j>=n:break
                lo,hi=coeff[n-j][i]
                a+=c*(n-j)*hi;b+=c*(n-j)*lo
            cur.append(div((a,b),(n+1)*den))
        coeff.append(cur)
    y=[(0,0)]*5
    for row in reversed(coeff):
        for j in range(5):y[j]=add(row[j],mul(y[j],v))
    err=1+(sum(norm(t) for t in Y)>>(2*N-24))
    return [widen(t,err) for t in y]
def determinant(A):
    d=(0,0)
    for p in permutations(range(4)):
        q=(S,S)
        for j in range(4):q=mul(q,A[j][p[j]])
        d=add(d,times((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4)),q))
    return d
def main():
    x=F(1,2);y=[initial(k) for k in range(1,6)]
    steps=0
    while True:
        last=x*F(17,16)>=F(4,3)
        v=times(16,diff(ratio(rat(F(4,3)),rat(x)),rat(1))) if last else rat(1)
        prep=prepare(x);y=[advance(w,prep,v) for w in y];steps+=1
        if last:break
        x*=F(17,16)
    print('ODE steps',steps,'Taylor terms',N,flush=True)
    g=gamma(1)
    for k in range(1,6):
        h=mul(rat(F(6**(k-1),factorial(k-1))),power(ratio(gamma(k),g),6))
        y[k-1]=[mul(z,h) for z in y[k-1]]
    # zeta_6^(jk) i^(k-1) with real and imaginary parts in half-integers times 1 or sqrt3.
    half=rat(F(1,2));s=div(square_root(3),2)
    cosine=[rat(1),s,half,rat(0),times(-1,half),times(-1,s)]
    cosine+=[times(-1,z) for z in cosine]
    rows=[[(0,0) for _ in range(6)] for r in range(4)]
    for j in range(6):
        for k in range(1,6):
            z=2*j*k+3*(k-1)
            for r in range(4):
                rows[r][j]=add(rows[r][j],mul(cosine[(z-3*(r%2))%12],y[k-1][r//2]))
    mat=[[diff(w,row[5]) for w in row[:5]] for row in rows]
    minors=[times((-1)**j,determinant([row[:j]+row[j+1:] for row in mat])) for j in range(5)]
    assert minors[0][0]*minors[0][1]>0
    X=[ratio(u,minors[0]) for u in minors]; X.append(times(-1,tuple(map(sum,zip(*X)))))
    q=[20,-36,36,-20,6,-6]
    A=[[795,1248,891,-96,-453],[1248,2496,2592,1248,-96],[891,2592,3483,2592,891],
     [-96,1248,2592,2496,1248],[-453,-96,891,1248,795]]
    N2=(0,0)
    for i,row in enumerate(A):
        for j,c in enumerate(row):N2=add(N2,times(c,mul(X[i],X[j])))
    print('normalized kernel centers for display only',[(a+b)/(2*S) for a,b in X])
    err=max(norm(diff(X[i],rat(F(q[i],20)))) for i in range(6))
    print('coordinate error bound in binary: strictly below 2^',err.bit_length()-640)
    print('normalized norm lower and upper, units 1e-8:',N2[0]*10**8//(2*S),-((-N2[1]*10**8)//(2*S)))
    assert 52*S<N2[0]<=N2[1]<54*S
    assert err*2**250<S
    assert steps==17
    assert sum(c*q[i]*q[j] for i,row in enumerate(A) for j,c in enumerate(row))==2*10422
    assert sum(q)==0 and q[0]+q[2]+q[4]==62
    assert 19**2*27 < 10422 < 21**2*26
    assert 6**2*27 < 1158 < 7**2*26
    print('Invariant lattice enclosure passed, subject to H45 marking. Conditional coordinates up to sign',q)
if __name__=='__main__':main()
