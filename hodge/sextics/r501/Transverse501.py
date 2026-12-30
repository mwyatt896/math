"""Signed transverse comparison audit. Run with assertions, optionally supplying
the path to Verify491.py (only the c,g second components are read as data).
Python 3 + SymPy. No numerical evaluations or period fits.
"""
import ast
from itertools import permutations
from pathlib import Path
import sys
import sympy as S
from sympy.polys.rings import ring

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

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
    print('First point, resultant sign and transverse derivative verified.')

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
    print('Partner point, common radical and transverse derivative verified.')

def check_frame():
    l,t = S.symbols('l t')
    f = 4*l**3+(l+t)**2
    A = S.Rational(1,3) + l/(9*t)
    R = -S.Rational(1,54)+(36*t-3)*l/(54*t)-2*l**2/(9*t)
    # h = (1-27t) nabla_t e/27 = A e + d(R/y).
    assert S.cancel(-(1-27*t)*(l+t)/27-A*f-R.diff(l)*f+R*f.diff(l)/2)==0
    # nabla_t h = 2e/(9t)-h/t by reducing the derivative of A e.
    G = -2*l/(9*t)
    assert S.cancel((A.diff(t)-2/(9*t)+A/t)*f-A*(l+t)
                    -G.diff(l)*f+G*f.diff(l)/2)==0
    print('Second-kind frame and both connection columns verified.')

def read_row(path, name, s):
    # Whitelist the integer/arithmetic syntax of the actual second row.
    node, = [a.value.elts[1] for a in ast.parse(path.read_text(encoding='utf8')).body
             if isinstance(a, ast.Assign) and isinstance(a.targets[0],ast.Name)
             and a.targets[0].id==name]
    def expr(a):
        if isinstance(a,ast.Constant) and type(a.value)==int:
            return S.Integer(a.value)
        if isinstance(a,ast.Name) and a.id=='s':
            return s
        if isinstance(a,ast.Attribute) and a.attr=='zero' and isinstance(a.value,ast.Name) and a.value.id=='K':
            return S.Integer(0)
        if isinstance(a,ast.UnaryOp) and isinstance(a.op,ast.USub):
            return -expr(a.operand)
        if isinstance(a,ast.BinOp):
            import operator as op
            f = {ast.Add:op.add, ast.Sub:op.sub, ast.Mult:op.mul,
                 ast.Div:op.truediv, ast.Pow:op.pow}[type(a.op)]
            return f(expr(a.left),expr(a.right))
        raise ValueError(ast.dump(a))
    return [expr(a) for a in node.elts]

def check_transverse(path):
    s,U = S.symbols('s U')
    Z = s**3*(10-s)**3
    T = -2*(s-2)**2*(s**2+16*s-44)
    P = (s-10)**3*(s-2)**5
    gamma = s**5*(s-10)**3/(s-2)**2
    u = Z/U
    D1 = U*(U**2-T*U+P)
    D2 = -s*(s-2)*U*(U**2-Z*T/P*U+Z**2/P)
    assert S.cancel(D2-gamma**2*(u**2-T*u+P)/u**3)==0
    assert S.cancel(gamma/u + U*s**2/(s-2)**2)==0
    for row,D,B,f,k,m in (
            ('c', D1, 2*(s-6)/(U*(s-2)**3*(s-10)**2), s-2, 32, 48),
            ('g', D2, -8*(s-2)**2/(U*s**4*(s-10)**2), s**2*(s-5)/(s-2)**2, 8, 12)):
        h = sum(a*U**j for j,a in enumerate(read_row(path,row,s)))
        assert S.cancel(h-k*f-B.diff(s)*D-B*D.diff(s)/2)==0
        # Q(kappa,e) = P^*e = -m i U f ds / w.
        lam = S.cancel((-m*S.I*U)/(-k*2*S.pi*S.I*U/9))
        assert lam==27/(4*S.pi)
        print(row, 'exact derivative verified, Betti coefficient',lam)
    assert S.simplify(-2*lam**2*8/6561 - (-1/(9*S.pi**2))) == 0

if __name__ == '__main__':
    source = (Path(sys.argv[1]) if len(sys.argv)>1 else
              Path(__file__).resolve().parents[1]/'r491'/'Verify491.py')
    check_first()
    check_partner()
    check_frame()
    check_transverse(source)
