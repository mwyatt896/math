"""Integer checks for Sections 1–7, no analytic-rank or derivative data.
Python 3.8+. Input models, conductors and reduction data from LMFDB.
"""
from math import isqrt, factorial
from fractions import Fraction as F
if not __debug__: raise RuntimeError("Enable assertions.")


def coefficients(N, model, L):
    """Generalized Weierstrass coefficients in order a1,a2,a3,a4,a6."""
    a,b,c,d,e = model
    A = [0, 1]
    for n in range(2, L+1):
        p = next((k for k in range(2,isqrt(n)+1) if n%k==0), n)
        m = n//p
        if m == 1:
            counts = [0]*p
            for z in range(p):
                counts[z*z%p] += 1
            if p == 2:
                points = sum((y*y+a*x*y+c*y-x**3-b*x*x-d*x-e)%p==0 for x in range(p) for y in range(p))
            else:
                points = sum(counts[((a*x+c)**2+4*(x**3+b*x*x+d*x+e))%p] for x in range(p))
            an = p-points
        else:
            an = A[p]*A[m] - (p*A[m//p] if m%p==0 and N%p else 0)
        assert abs(an)<=2*n
        A.append(an)
    return A


def check(N,model,R,L):
    # pi>3.14. 1+z+z^2/2 < exp(z). sqrt(N) below this rational.
    t=F(628,100)/F(isqrt(10**6 * N)+1,1000)
    assert R*(1+t+t*t/2)>1
    A=coefficients(N,model,L)
    B=[F(0)]
    D=[F(0)]
    for j in range(1,L+1):
        B.append(B[-1]+A[j]*R**(j-1))
        D.append(D[-1]+B[-1])
    tail=2*R**L*(L+1-L*R)/(1-R)**2
    if N==389:
        assert B[1]==1 and max(B[2:])==F(-1,2) and B[-1]+tail<0
        assert A[1:]==[1,-2,-2,2,-3,4,-5,0,1,6,-4,-4,-3,10,6,-4,-6]
    if N==5077:
        assert D[1]==1 and D[2]==F(2,13) and max(D[3:])==F(-549,169)
        assert B[-1]>tail
    if N==234446:
        assert A[2]==-1
        assert D[1]==1 and D[2]==F(101,100)
        assert max(D[3:42])==F(-19203,10000) and min(D[42:])>F(366,100)
        assert B[-1]>56 and tail<38
    print(N,'verified through',L,'B and tail (rounded for display):',float(B[-1]),float(tail))


if __name__=='__main__':
    check(389,(0,1,1,-2,0),F(3,4),17)
    check(5077,(0,0,1,-7,6),F(12,13),120)
    check(234446,(1,-1,0,-79,289),F(99,100),850)


def check_twists():
    """Check Re L(E,chi,1)>0 for the four wild characters of conductor 25.
    All intervals are outward rounded with integers, scale Q. The input
    functional equation and the twist split are explained in the note.
    """
    N = 234446
    Q = 10**18
    L = 30000

    def arctan_inverse(b):
        s = sum(F((-1)**j,(2*j+1)*b**(2*j+1)) for j in range(22))
        return s, s + F(1,45*b**45)

    a,b=arctan_inverse(5)
    c,d=arctan_inverse(239)
    pi0=F(3141592653589793238,Q)
    assert pi0 < 16*a-4*d <= 16*b-4*c < pi0+F(1,Q)
    h=isqrt(N*Q**2)
    t0=2*pi0*Q/(25*(h+1))
    t1=2*(pi0+F(1,Q))*Q/(25*h)
    assert 0<t0<t1<1

    def ceil(x):
        return -((-x)//1)

    def exp_poly(t,k):
        return sum((-t)**i/factorial(i) for i in range(k+1))

    z0=int(Q*exp_poly(t1,7))
    z1=ceil(Q*exp_poly(t0,8))
    assert 0<z0<=z1<Q
    cosines=[]
    for j in range(25):
        x=2*pi0*min(j,25-j)/25
        s=sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(21))
        err=x**42/factorial(42)+F(1,Q)
        cosines.append(((s-err)*Q//1,ceil((s+err)*Q)))

    logs={pow(2,j,25):j for j in range(20)}
    assert len(logs)==20 and logs[6]==8
    A=coefficients(N,(1,-1,0,-79,289),L)
    Acoeff=A
    def poly(x):
        return 4*x**3-3*x*x-316*x+1156
    roots=[]
    for l,r in ((F(11,2),6),(5,F(11,2)),(-11,-10)):
        l,r=F(l),F(r)
        assert poly(l)*poly(r)<0
        for _ in range(50):
            mid=(l+r)/2
            if poly(l)*poly(mid)<0:
                r=mid
            else:
                l=mid
        assert poly(l)*poly(r)<0
        roots.append((l,r))
    def sq(l,r):
        return F(isqrt(l*Q*Q//1),Q),F(isqrt(r*Q*Q//1)+1,Q)
    (e,E),(f,F1),(g,G)=roots
    a,A=sq(e-G,E-g)
    b,B=sq(e-F1,E-f)
    for _ in range(5):
        (a,A),(b,B)=((a+b)/2,(A+B)/2),sq(a*b,A*B)
    omega0=pi0/max(A,B)
    omega1=(pi0+F(1,Q))/min(a,b)
    assert F(148633,100000)<omega0<omega1<F(148634,100000)
    A=Acoeff
    assert A[3]==-3 and A[5]==-4 and A[11]==-6
    lo=hi=Q
    weights=[]
    for n in range(1,L+1):
        lo=lo*z0//Q
        hi=-((-hi*z1)//Q)
        weights.append((n,lo,hi))
    tail=F(4*hi*z1,Q*(Q-z1))
    assert tail<F(1,500)
    labels=[]
    for h0 in range(10):
        a=pow(2,h0,25)
        b=-pow(N*a,-1,25)
        L0=L1=0
        for n,lo,hi in weights:
            c,d=cosines[a*n%25]
            e,f=cosines[b*n%25]
            v=[A[n]*q*t for q in (lo,hi) for t in (c+e,d+f)]
            L0+=min(v)//(n*Q)
            L1+=-((-max(v))//(n*Q))
        bounds=[2*t/u for t in (F(L0,Q)-tail,F(L1,Q)+tail) for u in (omega0,omega1)]
        tag=ceil(min(bounds))
        assert tag==max(bounds)//1 and max(bounds)-min(bounds)<F(1,100)
        labels.append(tag)
    assert labels==[-10,16,-14,12,-16,12,-14,16,-10,8]
    print('Twice the real modular symbols in units of the least real period:',labels)
    assert [labels[j]+labels[j+5] for j in range(5)]==[2,2,2,2,-8]
    # Independent route from the symmetric twisted functional equation.
    for j in (1,2):
        u=(-3*j)%5
        phase=(2*u+5*j*logs[N*u*u%25])%25
        lo=hi=Q
        total=0
        for n in range(1,L+1):
            lo=lo*z0//Q
            hi=-((-hi*z1)//Q)
            if n%5==0:
                continue
            angle=5*j*logs[n%25]
            a,b=cosines[angle%25]
            c,d=cosines[(phase-angle)%25]
            total+=min(A[n]*q*s for q in (lo,hi) for s in (a+c,b+d))//(n*Q)
        # Both incomplete sums have |a_n|/n <=2, |root number|=1.
        tail=F(4*hi*z1,Q*(Q-z1))
        lower=F(total,Q)-tail
        assert lower>1
        print('Twist pair',j,5-j,'phase',phase,'Re L greater than',lower*100//1,'/100')


if __name__=='__main__':
    from math import gcd
    a = coefficients(234446,(1,-1,0,-79,289),11)
    assert (a[3],a[5],a[11]) == (-3,-4,-6)
    assert gcd(4-a[3],6-a[5])==1
    P=[(-10,7),(-9,19),(-8,23),(-7,25)]
    rows=[]
    assert all(y*y+x*y==x**3-x*x-79*x+289 for x,y in P)
    for p,e in ((5,4),(11,8),(13,7),(17,0)):
        assert (4*e**3-3*e**2-316*e+1156)%p==0 and 234446%p
        assert all((x-e)%p for x,y in P)
        rows.append([int(pow(x-e,(p-1)//2,p)!=1) for x,y in P])
    assert rows==[[0,1,1,0],[0,0,1,1],[0,0,1,0],[1,0,0,1]]
    assert all(any(sum(row[i] for i in range(4) if m>>i&1)%2 for row in rows) for m in range(1,16))
    print("Four rational points distinguished modulo doubling")
    check_twists()
