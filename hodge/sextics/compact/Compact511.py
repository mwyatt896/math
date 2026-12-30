"""Independent compact checks. Python 3 with SymPy. Rationals only.
Use target q_v=1/3, sum over the t-line using Newton sums.
All Cech factors kept external until the final line.
"""
import sympy as S
from sympy.polys.rings import ring
assert __debug__
R,r,U=ring("r,U",S.QQ)
rr,V,z,t = S.symbols("r U z t")
W=(3-z)*(1+z)**3
R0=r*r+16*r-44
C=U**2+2*(r-2)**2*R0*U+(r-10)**3*(r-2)**5
F=U**2+2*R0*U+(r-10)**3*(r-2)
def contact(a,b,K,C):
    H=R.from_expr(S.resultant(W-V,K,z))
    S0=(U*a*a+4*b*b)**2
    D=S0+16*U*a**3*(b-a)+64*a*b**3
    L=S0+32*U*a**3*b
    J=(a**6*U**3-32*a**6*U**2-16*a**5*b*U**2-20*a**4*b**2*U**2
       -320*a**3*b**3*U-80*a**2*b**4*U+64*b**6)
    assert D==C*H**2 and 4*(L**3-J**2)==U*D*(D-L)**2
    # p=D/L, q-d=i*sqrt(U C)*Hnum/Hden
    return D,L,2*J,U*C*H*L
a0=6-2*r
a=U**3-3*U**2*(a0-2)**2*(5*a0**2-4*a0+12)/16+3*U*(a0-2)**5*(5*a0**3+66*a0**2+268*a0-72)/256-(a0-2)**8*(a0+14)**2*(a0*a0+12*a0+44)/4096
b=-U**3*(3*a0**2-12*a0+10)/4+U**2*(a0-2)**3*(5*a0**3+18*a0**2+45*a0-250)/32-3*U*(a0-2)**6*(a0**4+24*a0**3+206*a0**2+712*a0+1640)/1024-(a0-2)**9*(a0+14)**3/8192
l=6-2*rr
K=z**6+l/2*z**5+(-l**2/2+2*l-8)*z**4-(l**3/4+12)*z**3+(l**4/16+3*l**2-18*l+12)*z**2+(l**5/32+l**4/4+l**3/2-18*l+24)*z+3*l*(l-2)**2
first=contact(a,b,K,C)
second=contact((r-1)*((r-10)**2-3*U),(-U**2+3*U*(r*r-5*r+22)+(r-10)**3)/2,z**3+2*z**2-(rr+1)*z-12,F)
assert second[0].degree(U)==second[1].degree(U)==8
Z=(r-10)**3*(r-2)**3
gamma=(r-10)**3*(r-2)**2
assert gamma**2*C==Z*(Z**2+2*R0*Z*U+(r-10)**3*(r-2)*U**2)

# Special partner at ten. U in this block denotes t=1/v.
B=3*(r-2)**3+2*r**3*(5*r*r-24*r+60)*U+3*r**6*(r-10)*U**2
d=16*U*r**5*B**2
E=((r-2)**9-6*r**3*(r-2)**7*(r+10)*U+3*r**6*(r-2)**5*(5*r**2+68*r+420)*U**2
   -4*r**9*(r-2)**3*(5*r**3+54*r**2+876*r+2600)*U**3
   +r**12*(15*r**5-6*r**4-424*r**3+27600*r**2-44880*r-50400)*U**4
   -6*r**15*(r**4-12*r**3+304*r**2-2640*r+16432)*U**5+r**18*(r-10)**3*U**6)
J=(E.diff(r)*d-E*d.diff(r)).exquo(96*U*r**4*(r-5)*B)
F0=(r-2)**5-2*U*r**3*R0*(r-2)**2+U**2*r**6*(r-10)**3
assert 4*F0*J**2==4*E**3+d*(E+U*d)**2
Z0=(r*(10-r))**3
assert Z0*C.compose(U,Z0*U)==-r**3*(r-10)**6*F0
ten=(-U*d,E,-J,2*U*r**4*(r-10)**3*B*E)
assert ten[0].degree(U)==ten[1].degree(U)==6

def trace(data):
    rc,Z,partner,argument,twist,bsquare,sprime=data
    u=Z*t
    def get(poly,x):
        return S.Poly(poly.evaluate(r,rc).as_expr(),V).eval(x)
    D,L,Hn,Hd=first
    D0,L0,g0,g1=[get(poly,u) for poly in first]
    Pr=(get(D.diff(r),u)*L0-get(L.diff(r),u)*D0)/L0**2
    p=D0/L0
    N,M,J0,J1=[get(poly,argument) for poly in partner]
    q0=N/M
    if rc==6: N,M=[S.cancel(q*t**8) for q in [N,M]]
    assert S.gcd(N,M,t)==1
    assert S.degree(N,t)==S.degree(M,t)==(6 if rc==5 else 8)
    g=S.cancel(t/q0+q0/3-S.Rational(2,9))
    n,m=g.as_numer_denom()
    f=S.Poly(n,t,domain=S.QQ).monic()
    size=f.degree()
    assert size==(12 if rc==5 else 17) and f.gcd(f.diff()).degree()==0
    assert S.degree(m,t)==size-1
    assert f.nth(0)!=0
    units=[m,t,u-27,1-27*t,get(C,u),D0,L0,g0,g1,N,M,J0,J1,q0-S.Rational(1,3)]
    for expr in units:
        for term in S.cancel(expr).as_numer_denom():
            assert S.gcd(n,term,t)==1
    # Work directly on t, using the first abscissa derivative at fixed u.
    # h_v uses the common eta including the second radical's twist.
    ratio=S.cancel(Z*Pr*J0*twist*g1/(u*p*g0*J1*(q0-S.Rational(1,3))))
    top,bot=ratio.as_numer_denom()
    def pol(e): return S.Poly(e,t,domain=S.QQ)
    reduced=((pol(top)*pol(m)).rem(f)*(pol(bot)*pol(n).diff()).invert(f)).rem(f)
    sums=[S.Integer(size)]
    for j in range(1,size):
        sums.append(-j*f.nth(size-j)-sum(f.nth(size-k)*sums[j-k] for k in range(1,j)))
    raw=sum(sums[j]*reduced.nth(j) for j in range(size))
    val=S.simplify(raw/(2*bsquare*sprime))
    print('r =',rc,'degree',size,'Newton trace before factors',raw,'residue sum',val,
          'absolute compact period',S.Abs(val)*S.Rational(1,3))
    return val
if __name__=="__main__":
    X=trace((5,15625,ten,t,1,25,1))
    Y=trace((6,-4096,second,1/t,-1024/(-4096*t)**2,-16,S.I))
    assert X==-S.Rational(81,14) and Y==-81*S.I/10
