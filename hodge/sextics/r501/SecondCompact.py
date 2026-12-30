#!/usr/bin/env python3
"""Exact affine traces used by SecondCompact.md. Python 3 with SymPy only."""
import sympy as sp

r, u, v, z = sp.symbols('r u v z')

C = u**2 + 2 * (r - 2)**2 * (r**2 + 16*r - 44) * u + (r - 10)**3 * (r - 2)**5
C6 = sp.expand(C.subs(r, 6))


def first_section():
    a0 = 6 - 2*r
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
    H6 = sp.resultant((3-z)*(1+z)**3-u, K.subs(r, 6), z)
    D6, L6, J6, Dr, Lr = [sp.expand(E.subs(r, 6)) for E in
                           (D, L, J, sp.diff(D, r), sp.diff(L, r))]
    assert sp.expand(D6 - C6*H6**2) == 0
    assert sp.expand(-4*L6**3 + u*(D6-L6)**2*D6 + 4*J6**2) == 0
    # B_u = 2 i u J eta/(C^2 H^3), X_u = -u L/D
    assert sp.expand((Lr*D6 - L6*Dr) + 384*J6*H6) == 0
    return D6, L6, H6, J6


def partner_section():
    F = v**2 + 2*(r**2+16*r-44)*v + (r-10)**3*(r-2)
    K = z**3 + 2*z**2 - (r+1)*z - 12
    a = (r-1)*((r-10)**2-3*v)
    b = (-v**2+3*v*(r**2-5*r+22)+(r-10)**3)/2
    H = sp.resultant((3-z)*(1+z)**3-v, K, z)
    D = (v*a**2+4*b**2)**2 + 16*v*a**3*(b-a) + 64*a*b**3
    L = (v*a**2+4*b**2)**2 + 32*v*a**3*b
    J = (a**6*v**3 - 32*a**6*v**2 - 16*a**5*b*v**2 - 20*a**4*b**2*v**2
         - 320*a**3*b**3*v - 80*a**2*b**4*v + 64*b**6)
    D, L, J = [sp.expand(X) for X in (D,L,J)]
    assert sp.expand(D - F*H**2) == 0
    DP, LP, JP, VP = [sp.Poly(X, r, v) for X in (D,L,J,v)]
    assert (-4*LP**3 + VP*(DP-LP)**2*DP + 4*JP**2).is_zero
    Z = (r-10)**3 * (r-2)**3
    assert sp.cancel((r-10)**6*(r-2)**4*C/u**3 - (v*F).subs(v, Z/u)) == 0
    return tuple(X.subs(r, 6) for X in (F, D, L, H, J))


def check():
    D6, L6, H6, J6 = first_section()
    F, D, L, H, J = partner_section()
    f = sp.expand((3*D-L)/2)
    assert sp.degree(D, v) == sp.degree(L, v) == sp.degree(f, v) == 8
    assert sp.gcd(D, L, v) == 1
    assert f == (v**8 + 294*v**7 - 20003*v**6 + 2058392*v**5 - 64519680*v**4
                 + 484855808*v**3 - 456982528*v**2 - 111673344*v - 234881024)

    def tv(h):
        return sp.cancel(h.subs(u, -4096/v))

    assert sp.cancel(tv(1024**2*C6/u**3) - v*F) == 0
    for E in (sp.diff(f, v), v, v-27, F, D, L, H, J, tv(u-27), tv(C6), tv(D6),
              tv(L6), tv(H6), tv(J6)):
        assert sp.gcd(E.as_numer_denom()[0], f, v) == 1
    pv = D/L
    du_pv = v**2/4096*sp.diff(pv, v)
    # Value of the local ratio divided by i.
    value = -24*F**2*H**3/(tv(C6)*pv*J*du_pv)
    # Also obtain the same expression from the unsimplified three factors.
    I = sp.I
    eta = sp.Symbol('eta')
    w = -1024*eta/u**2
    A3 = 4*I*pv * 2*I*J*w/(v*F**2*H**3)
    jac = I*4*I*du_pv
    direct = sp.cancel((-192*I/eta)/(A3*jac*I)).subs(eta**2, u*C6)
    assert sp.cancel(tv(direct) - value) == 0
    a, b = sp.cancel(value).as_numer_denom()
    rr = sp.rem(sp.rem(a, f, v)*sp.invert(b, f, v), f, v)
    tr = sp.rem(rr*sp.diff(f, v), f, v).coeff(v, 7)/f.coeff(v, 8)
    assert tr == sum(sp.rem(rr*v**k, f, v).coeff(v, k) for k in range(8))
    assert tr == -sp.Rational(81, 20)
    ans = abs(6**4*2*2*tr/6**5)
    assert ans == sp.Rational(27, 10)
    print('Trace divided by i =', tr)
    print('Absolute period =', ans)


if __name__ == '__main__':
    check()
