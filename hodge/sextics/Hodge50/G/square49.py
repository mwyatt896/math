"""Exact arithmetic in the symmetric coordinates of the projected cubic."""
from fractions import Fraction as Fr
from math import isqrt
if not __debug__: raise RuntimeError('Need assertions')
class P(dict):
    def __add__(x,y):
        r=P(x)
        for m,a in poly(y).items():
            r[m]=r.get(m,0)+a
            if not r[m]: del r[m]
        return r
    __radd__=__add__
    def __neg__(x): return P({m:-a for m,a in x.items()})
    def __sub__(x,y):return x+-poly(y)
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,P):
            return P({m:a*y for m,a in x.items()}) if y else P()
        r=P()
        for (i,j),a in x.items():
            for (k,h),b in y.items():
                m=(i+k,j+h)
                r[m]=r.get(m,0)+a*b
                if not r[m]: del r[m]
        return r
    __rmul__=__mul__
    def __pow__(x,n):
        r=poly(1)
        for i in range(n): r*=x
        return r
    def __repr__(x):return " ".join(str(v)+"*s^%db^%d"%m for m,v in sorted(x.items()))
def poly(y):return y if isinstance(y,P) else P({(0,0):y}) if y else P()
s=P({(1,0):1})
b=P({(0,1):1})
def discriminant():
    # Ascending coefficient order. Permutation DP for the Sylvester matrix.
    current={0:{(0,)*7:1}}
    for i in range(11):
        new={}
        for mask,poly in current.items():
            for j in (range(7) if i<5 else range(1,7)):
                k=i+j if i<5 else i-6+j
                if (mask>>k)&1:
                    continue
                sign=(-1)**bin(mask>>(k+1)).count('1')*(1 if i<5 else j)
                out=new.setdefault(mask|(1<<k),{})
                for mon,c in poly.items():
                    m=mon[:j]+(mon[j]+1,)+mon[j+1:]
                    out[m]=out.get(m,0)+sign*c
        current={k:{m:c for m,c in p.items() if c} for k,p in new.items()}
    raw=current[2047]
    assert all(m[6]>=1 for m in raw)
    return {m[:6]+(m[6]-1,):-c for m,c in raw.items()}

disc=discriminant()
assert len(disc)==246 and disc[(5,0,0,0,0,0,5)]==-46656
def symdisc(q):
    terms={}
    for (v,d,c,j,a,t,w),r in disc.items():
        assert (d+j+t)%2==0
        m=a,j,c
        terms[m]=terms.get(m,0)+r*(-1)**((d+j+t)//2)*q**(d+t)
    assert all(terms[(c,j,a)]==v for (a,j,c),v in terms.items())
    return terms
def numerator(q,N,D):
    V=[poly(2),s*D]
    for i in range(2,7):V.append(s*D*V[-1]-N*D*V[-2])
    return sum(v*b**j*N**c*D**(6-a)*(V[a-c] if a>c else 1) for (a,j,c),v in symdisc(q).items() if a>=c)
def sqrt_poly(Z):
    i,j=max(Z)
    v=Z[(i,j)]
    assert i%2==j%2==0 and v>0 and isqrt(v)**2==v
    H=P({(i//2,j//2):isqrt(v)})
    while Z-H**2:
        U=Z-H**2
        k,l=max(U)
        assert k>=i//2 and l>=j//2
        H+=P({(k-i//2,l-j//2):Fr(U[k,l],2*isqrt(v))})
    return H
D=b+4*s+20
N=(b-64)*s**2+(16*b-1420)*s+9*b**2-160*b-7900

def audit():
    # R in the report. Compare the normalized root with the discriminant
    # computed from all permutations of the Sylvester matrix.
    W=-numerator(8,N,D)
    assert max(W)==(12,0) and W[max(W)]==4194304
    R=sqrt_poly(W)
    assert len(R)==31 and len(W)==105 and R**2==W
    assert all(v.denominator==1 for v in R.values())
    assert R[6,0]==2048
    print('Discriminant and integer square verified, 246 Sylvester terms, 105 numerator terms and 31 root terms')
    print('R(s,b) in ascending monomial order',R)
    rem=sum(v*s**i*(-4*s-20)**j for (i,j),v in N.items())
    assert rem[3,0]==-4 and max(rem)==(3,0)
    print('D does not divide N, simple-pole irreducibility check passed')
    return R

# Projective local expansion over Z[w]/(w^2+w-1).

class Local(dict):
    def __add__(x,y):
        r=Local(x)
        for m,a in py(y).items():
            r[m]=r.get(m,0)+a
            if not r[m]: del r[m]
        return r
    __radd__=__add__
    def __neg__(x): return Local({m:-a for m,a in x.items()})
    def __sub__(x,y):return x+-py(y)
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,Local):
            return Local({m:a*y for m,a in x.items()}) if y else Local()
        r=Local()
        for m,a in x.items():
            for n,b in y.items():
                k=tuple(i+j for i,j in zip(m,n))
                t=k[-1]
                for l,g in ([(k,a*b)] if t<2 else [(k[:-1]+(0,),a*b),(k[:-1]+(1,),-a*b)]):
                    r[l]=r.get(l,0)+g
                    if not r[l]: del r[l]
        return r
    __rmul__=__mul__
    def __pow__(x,n):
        r=py(1)
        for i in range(n): r*=x
        return r
    def __repr__(x):return " ".join(str(v)+"*A^%dB^%dC^%dw^%d"%m for m,v in sorted(x.items(),key=lambda t:wt(t[0])))
def py(y):return y if isinstance(y,Local) else Local({(0,0,0,0):y}) if y else Local()
def wt(m):return 3*m[0]+4*m[1]+5*m[2]
A,B,C,w=[Local({tuple(int(i==j) for i in range(4)):1}) for j in range(4)]
r=-8-5*w
a=-10*w**2-5*r*w-A
b0=10*w**3+10*r*w**2-B+2*w*A
c=5*w**4+10*r*w**3+w*w*A-w*B+C
u=a+c
D0=b0+4*u+20
N0=(b0-64)*u**2+(16*b0-1420)*u+9*b0**2-160*b0-7900

assert w*w+w==py(1) and r*w**5==py(-1) and r+5*w==py(-8)
assert 5*w**4*r+w**5==py(-8)
assert 1+w**5*r==py(0)
assert Local({k:v for k,v in (N0-D0*a*c).items() if wt(k)<=8})==50*A*C-80*B**2
assert D0==-2*w*A-(1+4*w)*B+4*C
if __name__=='__main__':
    R=audit()
    print('Exact weighted initial form 50AC - 80B^2 at both nodes with one exceptional root verified.')

from collections import defaultdict
# Monic coefficients a0..a5. Kronecker encoding in base 32.
# All intermediate weights <=30 along determinant terms, so exponents do not carry.
def add(out,f,mult=1,shift=0):
    for v,c in f.items():
        w=v+shift
        out[w]=out.get(w,0)+mult*c
        if not out[w]: del out[w]
def muladd(out,f,g,s):
    for m,c in g.items():
        add(out,f,c*s,m)
def hankel():
    p=[{0:6}]
    for k in range(1,11):
        a={}
        for j in range(1,min(k,7)):
            add(a,p[k-j],-1,32**(6-j))
        if k<=6: add(a,{0:-k},1,32**(6-k))
        p.append(a)
    terms={0:{0:1}}
    for i in range(6):
        nxt=defaultdict(dict)
        for mask,f in terms.items():
            for j in range(6):
                if mask>>j & 1: continue
                muladd(nxt[mask|1<<j],f,p[i+j],(-1)**((mask>>(j+1)).bit_count()))
        terms=nxt
    out={}
    for v,c in terms[63].items():
        ex=tuple(v//32**i % 32 for i in range(6))
        assert sum(ex)<=10 and sum((6-i)*a for i,a in enumerate(ex))==30
        out[ex+(10-sum(ex),)]=c
    return out
def coords(q,w,P=None):
    w=Fr(w)
    if P is None:
        P=-q*w*(w+1)/(2*(w*w+w+1))
    X=q+2*P
    a=1/w**2+2*P*X-P**2+2*w
    b=-2*P/w**2+X*(-P**2+2*w)-2*P*w
    c=(-P**2+2*w)/w**2+2*P*w*X+w**2
    return a,b,c
def mat(q,a,b,c):
    m=1 if q==8 else -2
    E=b*(a*a+m*a*c+c*c)-q//2*a*c*(a+c)
    return [a*a,a*b,a*c,b*b,b*c,c*c,a,b,c,Fr(1),-E]
def gauss(rows):
    s={}
    for y in rows:
        for j in sorted(s):
            y=[u-y[j]*v for u,v in zip(y,s[j])]
        if not any(y):continue
        j=next(i for i,t in enumerate(y) if t)
        y=[u/y[j] for u in y]
        for k in s:s[k]=[u-s[k][j]*v for u,v in zip(s[k],y)]
        s[j]=y
    return s
if __name__=='__main__':
    assert hankel()==disc
    print('All 246 coefficients agree via the independent H48 Hankel computation.')
    rows=[mat(8,*coords(8,i)) for i in range(1,32)]
    answer=[-64,16,-148,9,16,-64,-1420,-160,-1420,-7900]
    assert all(sum(x*y for x,y in zip(answer,r))==r[-1] for r in rows)
    reduced=gauss(rows)
    assert len(reduced)==10 and [reduced[i][-1] for i in range(10)]==answer
    print('Double-pair branch interpolation, rank and 31 checks passed.')
