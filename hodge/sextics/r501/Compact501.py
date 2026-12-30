#!/usr/bin/env python3
"""Exact affine traces used by Compact501.md. Python 3 with SymPy only."""
import sympy as sp

s, u, t, z = sp.symbols('s u t z')
t5 = u / 15625
B = 10 - s
C = u**2 + 2 * (s - 2)**2 * (s**2 + 16*s - 44) * u + (s - 10)**3 * (s - 2)**5
C5 = sp.expand(C.subs(s, 5))


def first_section():
    a0 = 6 - 2*s
    a = (u**3 - 3*u**2*(a0-2)**2*(5*a0**2-4*a0+12)/16
         + 3*u*(a0-2)**5*(5*a0**3+66*a0**2+268*a0-72)/256
         - (a0-2)**8*(a0+14)**2*(a0**2+12*a0+44)/4096)
    b = (-u**3*(3*a0**2-12*a0+10)/4
         + u**2*(a0-2)**3*(5*a0**3+18*a0**2+45*a0-250)/32
         - 3*u*(a0-2)**6*(a0**4+24*a0**3+206*a0**2+712*a0+1640)/1024
         - (a0-2)**9*(a0+14)**3/8192)
    D = (u*a**2+4*b**2)**2 + 16*u*a**3*(b-a) + 64*a*b**3
    L = (u*a**2+4*b**2)**2 + 32*u*a**3*b
    J = (a**6*u**3 - 32*a**6*u**2 - 16*a**5*b*u**2 - 20*a**4*b**2*u**2
         - 320*a**3*b**3*u - 80*a**2*b**4*u + 64*b**6)
    K = (z**6+(a0/2)*z**5+(-a0**2/2+2*a0-8)*z**4-(a0**3/4+12)*z**3
         + (a0**4/16+3*a0**2-18*a0+12)*z**2
         + (a0**5/32+a0**4/4+a0**3/2-18*a0+24)*z+3*a0*(a0-2)**2)
    H5 = sp.resultant((3-z)*(1+z)**3-u, K.subs(s, 5), z)
    D5, L5, J5, Ds, Ls = [sp.expand(E.subs(s, 5)) for E in
                           (D, L, J, sp.diff(D, s), sp.diff(L, s))]
    assert sp.expand(H5 - (u-27)**4*(u**2 + 690*u + 50625)) == 0
    assert sp.expand(D5 - C5*H5**2) == 0
    assert sp.expand(-4*L5**3 + u*(D5-L5)**2*D5 + 4*J5**2) == 0
    # B_u = 2 i u J eta/(C^2 H^3), X_u = -u L/D
    assert sp.expand((Ls*D5 - L5*Ds) + 288*J5*H5) == 0
    return D5, L5, H5, J5


def partner_section():
    W = 3*(s-2)**3 + 2*s**3*(5*s**2-24*s+60)*t + 3*s**6*(s-10)*t**2
    d = 16*t*s**5 * W**2
    Cv = ((s-2)**9 - 6*s**3*(s-2)**7*(s+10)*t
          + 3*s**6*(s-2)**5*(5*s**2+68*s+420)*t**2
          - 4*s**9*(s-2)**3*(5*s**3+54*s**2+876*s+2600)*t**3
          + s**12*(15*s**5-6*s**4-424*s**3+27600*s**2-44880*s-50400)*t**4
          - 6*s**15*(s**4-12*s**3+304*s**2-2640*s+16432)*t**5
          + s**18*(s-10)**3*t**6)
    # t independent at the differentiation stage. Evaluate the removable value at 5.
    N = sp.diff(Cv, s)*d - Cv*sp.diff(d, s)
    assert sp.expand(N.subs(s, 5)) == 0
    J5 = sp.cancel((sp.diff(N, s) / (96*t*s**4*W)).subs(s, 5).subs(t, t5))
    assert J5.is_polynomial(u)
    W5, d5, Cv5 = [sp.expand(E.subs(s, 5).subs(t, t5)) for E in (W, d, Cv)]
    # eta^2 = -s^3(s-10)^6 t F_partner
    F5 = sp.cancel(-u*C5/(5**9*t5))
    assert sp.expand(4*Cv5**3 + d5*(Cv5+t5*d5)**2 - 4*F5*J5**2) == 0
    return W5, d5, Cv5, J5


def check():
    D5, L5, H5, J5 = first_section()
    W5, d5, Cv5, Jv5 = partner_section()
    f = sp.primitive(Cv5 + 3*t5*d5, u)[1]
    if sp.LC(f, u) < 0:
        f = -f
    assert sp.degree(f, u) == sp.degree(Cv5, u) == sp.degree(t5*d5, u) == 6
    assert sp.gcd(Cv5, t5*d5, u) == 1
    for E in (sp.diff(f, u), u, u-27, 15625-27*u, C5, D5, L5, H5, J5,
              W5, d5, Cv5, Jv5):
        assert sp.gcd(f, E, u) == 1
    assert f == (407*u**6 - 2429550*u**5 + 1700740625*u**4 - 298814062500*u**3
                 + 34577666015625*u**2 - 1201354980468750*u + 15016937255859375)
    print('Sextic f =', f)
    pv = -t5*d5 / Cv5
    # Divide the coefficient of dlog(w0/w2) ^ dlog(w1/w2)
    # by A_3 and det(d(A_1,A_2)/d(s,u)).
    value = -144*32*t5**3*5**9*(-5)**3*W5**3 / (u*C5 * 25 * pv * Jv5 * sp.diff(pv, u))
    a, b = sp.cancel(value).as_numer_denom()
    r = sp.rem(sp.rem(a, f, u)*sp.invert(b, f, u), f, u)
    tr = sp.rem(r*sp.diff(f, u), f, u).coeff(u, 5)/f.coeff(u, 6)
    # Double check by the trace of the multiplication matrix.
    assert tr == sum(sp.rem(r*u**k, f, u).coeff(u, k) for k in range(6))
    assert tr == -sp.Rational(81, 28)
    ans = abs(6**4 * 2 * 2 * tr / 6**5)
    assert ans == sp.Rational(27, 14)
    print('Trace on the sextic =', tr)
    print('Absolute period =', ans)


if __name__ == '__main__':
    check()
