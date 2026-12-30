"""SU(2) single spatial square, free boundary. All tests before formatting use rationals."""
from fractions import Fraction as Q
from math import comb, factorial, gcd
def coeffs(beta,d):
    a=[Q(0)]*(d+1)
    # expand (1+t)^k by t U_j = (U_{j+1}+U_{j-1})/2
    row=[Q(1)]
    for k in range(d+1):
        assert sum((i+1)*v for i,v in enumerate(row))==2**k
        tmp=[Q(0)]*(k+2)
        for j,c in enumerate(row):
            a[j]+=beta**k*c/factorial(k)
            tmp[j]+=c
            tmp[j+1]+=c/2
            if j: tmp[j-1]+=c/2
        row=tmp
    assert all(v>0 for v in a)
    return a
def trial(beta,d):
    a=coeffs(beta,d)
    b=[(v/(j+1))**2 for j,v in enumerate(a)]
    g=[[b[i]*b[j]*sum(a[abs(i-j):i+j+1:2]) for j in range(d+1)] for i in range(d+1)]
    N=d+1
    scale=g[0][0]
    g=[[v/scale for v in row] for row in g]
    tr=sum(g[i][i] for i in range(N))
    wedge=(tr**2-sum(v*v for row in g for v in row))/2
    den=1
    for row in g:
        for v in row: den=den*v.denominator//gcd(den,v.denominator)
    M=[[int(den*v) for v in row] for row in g]
    def inertia(t,reverse=True,check=False):
        order=list(range(N))[::-1] if reverse else list(range(N))
        L=t.denominator*den
        H=[[M[i][j]*t.denominator-(t.numerator*den if i==j else 0)
              for j in order] for i in order]
        prev=1;pos=0
        for k in range(N):
            pivot=H[k][k]
            assert pivot!=0
            if check and k<N-1: assert pivot*prev<0
            pos+=int(pivot*prev>0)
            for i in range(k+1,N):
                for j in range(i,N):
                    v=H[i][j]*pivot-H[i][k]*H[k][j]
                    z,rem=divmod(v,prev)
                    assert not rem
                    H[i][j]=H[j][i]=z
            if k==N-1 and check:
                correction=Q(pivot,prev*L)-(1-t)
                assert correction>0 and pos==1
                return correction
            prev=pivot
        return pos
    def bracket(j):
        lo=Q(0);hi=tr
        for _ in range(22):
            t=(lo+hi)/2
            if inertia(t)>=j: lo=t
            else: hi=t
        assert inertia(lo,False)>=j and inertia(hi,False)<j
        return lo,hi
    assert inertia(Q(0))==N
    l,h=bracket(1)
    m,n=bracket(2)
    assert h>l>n>m>0 and wedge>=l*m
    correction=inertia(Q(1),check=True)
    assert tr-1<1
    assert d+2>2*beta
    err=(2*beta)**(d+1)/factorial(d+1)/(1-2*beta/(d+2))
    assert err<1
    rho=1-(1-err)**5
    lo=1-n/l-rho
    hi=1-m/h+rho
    assert lo>0
    print('beta',beta,'degree',d,'pre-projection features',comb(d+4,4)**4,'rank',N)
    print('normalized trace tail %.9g exterior trace %.9g first-pivot-to-last Schur correction %.9g'%(tr-1,wedge,correction))
    print('top eigenvalue ratios to G00, lower and upper rational intervals:',(l,h),(m,n))
    print('gap truncation budget %.9g'%rho)
    print('full untruncated gap enclosure, outward rounded millionths:',lo*10**6//1,-((-hi*10**6)//1))
for beta,d in [(Q(1,2),9),(Q(1),12),(Q(2),16)]: trial(beta,d)
