"""Fixed-U transverse trace projectors by Vieta. Map data from Transverse501.py."""
import sympy as S
from sympy.polys.rings import ring
from itertools import permutations
assert __debug__
def check_first():
    R,s,U = ring('s,U',S.QQ)
    t = 6-2*s
    T = -2*(s-2)**2*(s**2+16*s-44)
    P = (s-10)**3*(s-2)**5
    C = U**2-T*U+P
    assert T**2-4*P == 256*(s-1)**3*(s-2)**4

    # H = Res_z((3-z)(1+z)^3-U,K). The opposite monic polynomial
    # gives the same resultant since deg K=6. Take the norm of K.
    K = [3*t*(t-2)**2,t**5/32+t**4/4+t**3/2-18*t+24,
         t**4/16+3*t**2-18*t+12,-(t**3/4+12),-t**2/2+2*t-8,
         t/2,R.one]
    mat = []
    for i in range(4):
        a = [R.zero]*i + K
        while len(a)>4:
            v = a.pop()
            a[-4] += (3-U)*v
            a[-3] += 8*v
            a[-2] += 6*v
        mat.append(a)
    H = R.zero
    for p in permutations(range(4)):
        sign = (-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:])
        H += sign*mat[0][p[0]]*mat[1][p[1]]*mat[2][p[2]]*mat[3][p[3]]
    assert H.degree(U) == 6 and H.get((0,6)) == 1
    a = (U**3-3*U**2*(t-2)**2*(5*t**2-4*t+12)/16
         +3*U*(t-2)**5*(5*t**3+66*t**2+268*t-72)/256
         -(t-2)**8*(t+14)**2*(t**2+12*t+44)/4096)
    b = (-U**3*(3*t**2-12*t+10)/4+U**2*(t-2)**3*(5*t**3+18*t**2+45*t-250)/32
         -3*U*(t-2)**6*(t**4+24*t**3+206*t**2+712*t+1640)/1024
         -(t-2)**9*(t+14)**3/8192)
    D = (U*a**2+4*b**2)**2 + 16*U*a**3*(b-a)+64*a*b**3
    L = (U*a**2+4*b**2)**2 + 32*U*a**3*b
    J = (a**6*U**3-32*a**6*U**2-16*a**5*b*U**2-20*a**4*b**2*U**2
         -320*a**3*b**3*U-80*a**2*b**4*U+64*b**6)
    assert J and D == C*H**2
    assert -4*L**3+U*(D-L)**2*D == -4*J**2
    # P^*e = U*i (L_s D - L D_s)/(2 J H eta) ds.
    assert L.diff(s)*D-L*D.diff(s) == -96*(s-2)*J*H
    return L,D

def check_partner():
    R,s,t = ring('s,t',S.QQ)
    F = (s-2)**5-2*t*s**3*(s**2+16*s-44)*(s-2)**2+t**2*s**6*(s-10)**3
    Z = s**3*(10-s)**3
    u = Z*t
    T = -2*(s-2)**2*(s**2+16*s-44)
    P = (s-10)**3*(s-2)**5
    eta2 = u*(u**2-T*u+P)
    assert eta2 == -s**3*(s-10)**6*t*F
    W = 3*(s-2)**3+2*s**3*(5*s**2-24*s+60)*t+3*s**6*(s-10)*t**2
    d = 16*t*s**5*W**2
    C = ((s-2)**9-6*s**3*(s-2)**7*(s+10)*t
         +3*s**6*(s-2)**5*(5*s**2+68*s+420)*t**2
         -4*s**9*(s-2)**3*(5*s**3+54*s**2+876*s+2600)*t**3
         +s**12*(15*s**5-6*s**4-424*s**3+27600*s**2-44880*s-50400)*t**4
         -6*s**15*(s**4-12*s**3+304*s**2-2640*s+16432)*t**5
         +s**18*(s-10)**3*t**6)
    num = C.diff(s)*d-C*d.diff(s)
    J = num.exquo(96*t*s**4*(s-5)*W)
    assert J and 4*C**3+d*(C+t*d)**2 == 4*F*J**2
    den = 32*t**2*s**9*(s-10)**3*W**3
    # y=i eta J/den. Then d_s(ell)/y = num*den/(i eta J d^2).
    assert -eta2*d**3 == 4*F*den**2
    assert num*den == -12*u*(s-5)*J*d**2
    return C,d


x,l,U,t=S.symbols('s l U t')
for j,(f,g) in enumerate([check_first(),check_partner()]):
    assert f.gcd(g)==1
    print('degrees/gcd',f.degree(),g.degree(),f.gcd(g),flush=True)
    a,b=f.as_expr(),g.as_expr()
    pol=S.Poly(a-l*b,x)
    n=pol.degree()
    trace=[]
    for k in range([3,4][j]):
        z=x**k/[x-2,x**2*(x-5)][j]
        val=0
        for y in [[2],[0,5]][j]:
            # -residue of z * dlog(pol) at y
            h=S.cancel(z*(x-y)**(2 if y==0 else 1))
            A,B,C=[pol.diff((x,m)).eval(y) for m in (0,1,2)]
            lr=S.cancel(B/A)
            val-=h.subs(x,y)*lr if y else h.diff(x).subs(x,0)*lr+h.subs(x,0)*(C/A-lr**2)
        if j==0 and k==1: val+=n
        if j==0 and k==2: val+=2*n-pol.nth(n-1)/pol.nth(n)
        if j==1 and k==3: val+=n
        trace.append(S.factor(val))
    print(n,trace)

    m=[48,21][j]
    assert n==m and trace==[[0,48,288],[S.Rational(-3,4),S.Rational(-3,2),-3,6]][j]
    vec=S.Matrix([[-2,1,0],[0,0,-5,1]][j])
    projector=vec*S.Matrix([trace])/m
    assert projector**2==projector and projector.rank()==1
    print("idempotent",projector)
