"""Rational checks for Parabolic501.md. Run with Python 3 and SymPy.

Independent of the earlier scripts. Label the branch roots by s=1+x**2.
Recover each lift by interpolation of its tangency data at the two roots.
Compute the orthogonal complement by 4x4 determinants in Q(x).
"""
import sympy as sy
from sympy.polys.fields import field
from sympy.polys.rings import ring

assert __debug__, "Enable assertions"
l, t, c, z = sy.symbols('l t c z')
D = 4*l**3 + (l+t)**2
R = (t-6*t**2)*l + (12*t+1)*l**2 + 16*l**3 + 48*l**4
rhs = t*(1-27*t)*(3*(l+t)**2-D)-(1-54*t)*(l+t)*D-6*D**2
assert sy.expand(2*rhs-2*R.diff(l)*D+3*R*D.diff(l)) == 0
A = t + (3-36*t)*l + 12*l**2
# (1-27t)*partial_t(e)/27 = (1/3+l/(9t))*e - d_l(A/(54*t*y)).
assert sy.expand(-2*t*(1-27*t)*(l+t) - (18*t+6*l)*D
                 + A.diff(l)*D-A*D.diff(l)/2) == 0
assert sy.expand(D.subs({l:c+z, t:-6*c**2-c})
                 - 4*c**3*(1+9*c) - z**2*(1+12*c+4*z)) == 0
print("Elliptic frame, Picard-Fuchs identity and local node model verified")

# Laurent primitive at infinity, variable z=1/U, with terms solved in sequence.
T, P, a1, b1, a0, b0, bminus = sy.symbols("T P a1 b1 a0 b0 bminus")
a = a1/z+a0
b = b1/z+b0+bminus*z
lam = z/2 + z*(2-T*z)/(2*(1-T*z+P*z**2))
ea = -z**2*a.diff(z)-lam*a-2*z*b/9-1
eb = -z**2*b.diff(z)+(z-lam)*b-27*z**2*a/(1-27*z)
equations = []
for eq, n in [(ea,2),(eb,3)]:
    pol = sy.expand(sy.series(eq,z,0,n).removeO())
    equations.extend(pol.coeff(z,k) for k in range(n))
sol, = sy.solve(equations,(a1,b1,a0,b0,bminus),dict=True)
assert sol == {a1:-2,b1:0,a0:2*T/3-16,b0:108,bminus:1260-48*T}
p0,p1,p2,p3,p4 = p = sy.symbols("p:5")
integrand = z**2*(b*(p0+p1/z+p2/z**2)-a*(p3+p4/z))/(1-T*z+P*z**2)
coef = sy.expand(sy.series(integrand.subs(sol),z,0,2).removeO()).coeff(z)
row = [coef.coeff(pi) for pi in p]
assert row == [0,108,60*T+1260,2,4*T/3+16]
print("Cutoff pairing covector verified from the primitive")

K,x = field("x",sy.QQ)
B,U = ring("U",K)
s = 1+x*x
Z = s**3*(10-s)**3
def root(x):
    return (x-1)**2*(x+1)**3*(3-x)**3
f,g = root(x),root(-x)
assert f+g == -2*(s-2)**2*(s**2+16*s-44)
assert f*g == (s-10)**3*(s-2)**5
def dx(P):
    return P.diff(x)
def deriv(poly):
    return sum((U**i*dx(a) for (i,),a in poly.items()), B.zero)
def first(p):
    return U**2*p[2]+U*p[1]+p[0]
def second(p):
    return U*p[4]+p[3]
def interp(f,g,u,v):
    return ((U-g)*u-(U-f)*v).exquo(B(f-g))
def lift(p,f,g,H):
    F = (U-f)*(U-g)
    A, E = first(p), second(p)
    # At the root r the ds (here dx) coefficient is -r' times the dU coefficient.
    def at(r):
        return (-dx(r)*A.evaluate(U,r)/(r*(r-27)), -dx(r)*E.evaluate(U,r)/r)
    a,b = at(f)
    c,d = at(g)
    C = U*(U-27)*interp(f,g,a,c)
    G = U*interp(f,g,b,d)
    for Q,R in [(A,C),(E,G)]:
        assert not (R+Q*dx(f)).rem(U-f)
        assert not (R+Q*dx(g)).rem(U-g)
    HUF = U*F*H
    def scalar(Q,R):
        return R.diff(U) + (Q*deriv(HUF)-R*HUF.diff(U)).exquo(2*HUF)
    X = scalar(A,C)-2*G.exquo(9*U)
    Y = scalar(E,G)+G.exquo(U)-27*C.exquo(U*(U-27))
    assert X.degree()<=2 and Y.degree()<=1
    vals = [X.get((i,),K.zero) for i in range(3)]+[Y.get((i,),K.zero) for i in range(2)]
    return vals,C,G
def det(rows):
    if len(rows)==1:
        return rows[0][0]
    return sum((-1)**j*a*det([v[:j]+v[j+1:] for v in rows[1:]])
               for j,a in enumerate(rows[0]) if a)
def dot(v,w):
    return sum(a*b for a,b in zip(v,w))
def check(side,f,g,H,normalization):
    columns = [lift([K(int(i==k)) for i in range(5)],f,g,H)[0] for k in range(5)]
    T0 = f+g
    cov = [K(0), K(108), 60*T0+1260, K(2), 4*T0/3+16]
    rows = [cov]
    for j in range(3):
        rows.append([dx(a)+dot(col,rows[-1]) for a,col in zip(rows[-1],columns)])
    # Independent small rational rank witness, at x=4 or s=17.
    sample = [[a.subs(x,4) for a in v] for v in rows]
    assert f.subs(x,4) != g.subs(x,4)
    assert all(h.subs(x,4) for h in [f,g,f-27,g-27,H,Z,Z-729])
    print(side, "first four columns at x=4, determinant =",det([v[:-1] for v in sample]))
    assert det([v[:-1] for v in sample])
    minors = [(-1)**k*det([v[:k]+v[k+1:] for v in rows]) for k in range(5)]
    p = [minor*normalization/minors[4] for minor in minors]
    assert p[4] and all(not dot(p,v) for v in rows)
    # The derivative of the fourth row must also annihilate p.
    assert not dot(p,[dx(a)+dot(col,rows[-1]) for a,col in zip(rows[-1],columns)])
    Lp,C,G = lift(p,f,g,H)
    assert list(map(dx,p)) == Lp
    # Return to ds and test that both coefficients descend from Q(x) to Q(s).
    coeffs = p+[val/dx(s) for poly in [C,G] for val in poly.values()]
    assert all(i%2==0 for a in coeffs for pol in (a.numer,a.denom) for (i,) in pol)
    print(side, "rank four, fifth row dependent, closed, regular at the moving roots, descends")
    return p,C.exquo(B(dx(s))),G.exquo(B(dx(s)))
check("u",f,g,K.one,(2*s**3-24*s**2+89*s-70)/((s-1)*(s-2)**3*(s-5)*(s-10)**2))
check("v",Z/f,Z/g,-s*(s-2),(11*s**3-56*s**2+216*s-168)*(s-2)**3/
      ((s**2-3*s+18)*(s-1)*(s-10)**2*s**3))

# New constant-sum-4 trajectory. Here the parameter previously named s is r.
d = s-1
N = d*(d-9)**2
f4,g4 = (1-x)*(3+x)**3,(1+x)*(3-x)**3
assert f4+g4 == -2*(s**2+16*s-44)
assert f4*g4 == (s-10)**3*(s-2)
p,C,G = check("A=4",f4,g4,K.one,(2*s+1)/N)
assert [i*N for i in p] == [
    (d-1)*(d**4-31*d**3+288*d**2-2349*d+2187)/54,
    (4*d**3+59*d**2-357*d+324)/54,
    (d-3)/18,(d-1)*(2*d**2+45*d+81),2*d+3]
assert C*(27*d**2*(d-9)**3) == -U*(U-27)*(
    U*(2*d**2-9*d+27)+(d**2-2*d+9)*(2*d**2+63*d-81))
assert G*(d-9)**3 == -4*U*(U+d**2+36*d+27)
print("A=4 explicit coefficients verified")
