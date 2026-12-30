"""Standalone exact checks for Graph501.md. Requires Python 3 and SymPy."""
from fractions import Fraction as Rat
import math
import sympy as S
from sympy.polys.rings import ring
assert __debug__

def equations():
    A,z,s,u = ring("z,s,u", S.QQ)
    T = -2*(s-2)**2*(s**2+16*s-44)
    P = (s-10)**3*(s-2)**5
    Z = (s*(10-s))**3
    assert T*T-4*P == 256*(s-1)**3*(s-2)**4
    assert (27**2-27*T+P) and Z**2-27*Z*T+27**2*P
    t = 6-2*s
    W = (3-z)*(1+z)**3
    p = z**2-t*z+t*t/4+2*t-8
    K = z**6+(t/2)*z**5+(-t*t/2+2*t-8)*z**4-(t**3/4+12)*z**3 \
          +(t**4/16+3*t**2-18*t+12)*z**2+(t**5/32+t**4/4+t**3/2-18*t+24)*z+3*t*(t-2)**2
    a = u**3-3*u**2*(t-2)**2*(5*t**2-4*t+12)/16 \
        +3*u*(t-2)**5*(5*t**3+66*t**2+268*t-72)/256-(t-2)**8*(t+14)**2*(t**2+12*t+44)/4096
    b = -u**3*(3*t**2-12*t+10)/4+u**2*(t-2)**3*(5*t**3+18*t**2+45*t-250)/32 \
        -3*u*(t-2)**6*(t**4+24*t**3+206*t**2+712*t+1640)/1024-(t-2)**9*(t+14)**3/8192
    assert (1-z*z)*a.compose(u,W)-2*b.compose(u,W)==p*K**2
    H = (W-u).resultant(K).set_ring(A)
    D = (u*a**2+4*b**2)**2+16*u*a**3*(b-a)+64*a*b**3
    L = (u*a**2+4*b**2)**2+32*u*a**3*b
    J = a**6*u**3-32*a**6*u**2-16*a**5*b*u**2-20*a**4*b**2*u**2-320*a**3*b**3*u-80*a**2*b**4*u+64*b**6
    assert D==(u**2-T*u+P)*H**2
    assert H.degree(u)==6 and H[(0,0,6)]==1 and J.degree(u)==21 and L and D
    assert -4*L**3+u*(D-L)**2*D==-4*J**2
    assert L.diff(s)*D-L*D.diff(s)==-96*(s-2)*J*H
    print("First point, completed square and transverse derivative verified")

    # Reuse z as the variable t=1/v. Differentiate at fixed t.
    t=z
    F=(s-2)**5-2*t*s**3*(s**2+16*s-44)*(s-2)**2+t**2*s**6*(s-10)**3
    W=3*(s-2)**3+2*s**3*(5*s**2-24*s+60)*t+3*s**6*(s-10)*t**2
    d=16*t*s**5*W**2
    C=(s-2)**9-6*s**3*(s-2)**7*(s+10)*t+3*s**6*(s-2)**5*(5*s**2+68*s+420)*t**2 \
      -4*s**9*(s-2)**3*(5*s**3+54*s**2+876*s+2600)*t**3 \
      +s**12*(15*s**5-6*s**4-424*s**3+27600*s**2-44880*s-50400)*t**4 \
      -6*s**15*(s**4-12*s**3+304*s**2-2640*s+16432)*t**5+s**18*(s-10)**3*t**6
    J=(C.diff(s)*d-C*d.diff(s)).exquo(96*t*s**4*(s-5)*W)
    assert J.degree(s)==27 and J.degree(t)==8 and C and W
    assert 4*C**3+d*(C+t*d)**2==4*F*J**2
    eta2=Z*t*((Z*t)**2-T*Z*t+P)
    assert eta2==-s**3*(s-10)**6*t*F
    Bden=32*t**2*s**9*(s-10)**3*W**3
    assert -eta2*d**3==4*F*Bden**2
    assert -t*Bden*(C.diff(s)*d-C*d.diff(s))==12*Z*t**2*(s-5)*J*d**2
    print("Partner, common radical, completed square and transverse derivative verified")

def determinant():
    C,U,S0,p,P=S.eye(5).tolist()
    C,U,S0,p,P=map(lambda row:S.Matrix([row]), [C,U,S0,p,P])
    s,b,u,a,d,q,Q=S.symbols("s b u p P q Q")
    r,R=1-a-q,1-d-Q
    L,K=S0/s,(C-S0)/b
    M,N=U/u,3*L+3*K-U/u
    dq=q*r/(q-r)*(M+(1/a-1/r)*p)
    dQ=Q*R/(Q-R)*(N+(1/d-1/R)*P)
    rows=[L+p/a,L+dq/q,L-(p+dq)/r,K+P/d,K+dQ/Q]
    det=S.Matrix.vstack(*rows).det(method="domain-ge")
    assert S.cancel(det*u*s*b*a*(q-r)*d*(Q-R))==1
    assert (6*S.eye(5)-S.ones(5)).det()==1296
    print("Five-coordinate Jacobians and ordered residue sign verified")

def frame():
    l,t=S.symbols("ell t")
    f=4*l**3+(l+t)**2
    A=(t-6*t**2)*l+(12*t+1)*l**2+16*l**3+48*l**4
    assert S.expand(t*(1-27*t)*(-f+3*(l+t)**2)-(1-54*t)*(l+t)*f-6*f**2
                 -A.diff(l)*f+S.Rational(3,2)*A*f.diff(l))==0
    g=S.rem((l+t)*S.invert(f.diff(l),f,l),f,l)
    assert S.cancel(g.expand().coeff(l,2)*(1-27*t)/27+1/(9*t))==0
    # Duplication in y^2=4*l^3+(l+t)^2, using the tangent.
    m=f.diff(l)/2 # slope m/y
    x2=S.cancel((m*m/f-1)/4-2*l)
    y2_div_y=-1-m*(x2-l)/f
    assert S.cancel(x2.diff(l)-2*y2_div_y)==0
    assert S.cancel(f.subs(l,x2)-f*y2_div_y**2)==0
    print("Frame differential equation, pairing coefficient and [2]*e=2e verified")

def slices():
    s,U=S.symbols('s U')
    Z=s**3*(10-s)**3
    T=-2*(s-2)**2*(s**2+16*s-44)
    P=(s-10)**3*(s-2)**5
    gamma=s**5*(s-10)**3/(s-2)**2
    L=U**2-T*U+P
    R=-s*(s-2)*(U**2-U*Z*T/P+Z**2/P)
    assert S.cancel(gamma**2+s*(s-2)*Z**3/P)==0
    assert S.cancel(gamma/Z+s**2/(s-2)**2)==0
    c=-8*U*(s**4+11*s**3-266*s**2+1476*s-2248)/((s-10)**3*(s-2)**2) \
        -8*U**2*(s**2-13*s+46)/((s-10)**3*(s-2)**4)
    g=32*U*(s**4+17*s**3-152*s**2+636*s-880)/(s*(s-10)**3*(s-2)) \
        -8*U**2*(s-2)**2*(3*s**2-21*s+70)/(s**4*(s-10)**3)
    data=[(L,c,32*(s-2),(2*s-12)/((s-2)**3*(s-10)**2)),
          (R,g,8*s**2*(s-5)/(s-2)**2,-8*(s-2)**2/(s**4*(s-10)**2))]
    for Q,C,E,D in data:
        assert S.cancel(C-E-Q*D.diff(s)-Q.diff(s)*D/2)==0
    for num,den in [(48,32),(12,8)]:
        assert Rat(num*9,den*2)==Rat(27,4)
    assert 2*Rat(27,4)**2*Rat(8,6561)*1296==144
    assert 144**2*16*Rat(57,32)==590976
    print("Transverse primitives, two section scalars and the class coefficient 144 verified")

def period():
    def atan(x,n):
        return sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    a,b=Rat(1,5),Rat(1,239)
    lo=16*atan(a,6)-4*atan(b,5)
    hi=16*atan(a,5)-4*atan(b,6)
    def term(n):
        return Rat(math.factorial(6*n)*(532*n*n+126*n+9),math.factorial(n)**6*10**(6*n))
    assert Rat(6,10)**6*4<Rat(1,5)
    n=5
    series=sum(term(j) for j in range(n))
    lo=576*Rat(18,125)*lo**2*series
    hi=576*Rat(18,125)*hi**2*(series+Rat(5,4)*term(n))
    assert 7775<lo<hi<7777
    print("Oriented intersection is between",float(lo),"and",float(hi),"(checked over rationals)")

if __name__=="__main__":
    equations()
    determinant()
    frame()
    slices()
    period()
