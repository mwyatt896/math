"""The c=8i experiment. Run alongside Ordinary501.py, Python 3 with SymPy."""
import Ordinary501 as o
from Ordinary501 import K,s as r,T,D,U
from sympy import I, Rational

assert __debug__

def main():
    first,last = r-2, 10-r
    zbig = ((r-10)*(r-2))**3
    gamma = (r-10)**3*(r-2)**2
    k,u = o.cubic()
    o.triples()
    p,c = o.pencil(T,D,K.one,2)
    assert zbig*T/D==T/(r-2)**2 and zbig**2/D==D/(r-2)**4
    q,g = o.pencil(T/(r-2)**2,D/(r-2)**4,K.one,2)
    # Literal second-side forms as printed in the note.
    E = (r-10)**2*(r-1)
    L1 = (r-10)**3*(r-1)**2
    q0 = ((r-2)*(r**4-35*r**3+387*r**2-3022*r+4856)
          +(4*r**3+47*r**2-463*r+736)*U+3*(r-4)*U**2)/(54*E)
    q1 = ((r-2)*(2*r**2+41*r+38)+(2*r+1)*U)/E
    g0 = -U*(U-27)*((r**2-4*r+12)*(2*r**2+59*r-142)
                     +(2*r**2-13*r+38)*U)/(27*L1)
    g1 = -4*U*(U+r**2+34*r-8)/(r-10)**3
    assert q==(q0,q1) and g==(g0,g1)
    fv = U**2+2*(r**2+16*r-44)*U+(r-10)**3*(r-2)
    assert g1==8-4*fv/(r-10)**3+o.ds_poly(fv)/(r-10)**2
    w = o.wedge(p,c,q,g,zbig,gamma,K.one)
    J0,J1,Wmap,H = o.ordinary(k,u,zbig,first,last)
    R = [sum(x*y for x,y in zip(row,w)) for row in Wmap]
    print('Support R',[j for j,x in enumerate(R) if x])
    targets = [*H,R]
    D0,L,n = o.bounds(J0,J1,targets,zbig)
    mat,op = o.system(J0,J1,targets,D0,L,n,zbig)
    print('Dimensions',mat.shape)
    print('Primitive columns with R')
    assert o.certify(mat[:,:-4].row_join(mat[:,-1:]),101)
    print('Primitive columns with H')
    assert o.certify(mat[:,:-1],101)
    print('Combined')
    assert not o.certify(mat,101)
    parts = o.exact(mat,op,H,R,D0,n)
    # H_j here is i^(j+1) times the restriction of the actual c derivative,
    # because ds=i dr, s=i(r-2), c-s=i(10-r).
    assert parts == [Rational(x,6561) for x in (-4,-312,-1930)]
    actual = [v*I**(j+1) for j,v in enumerate(parts)]
    print('Ambient coefficients for actual c derivatives',actual)
    print('Relative ratios',[x/actual[0] for x in actual])
    assert o.certify(mat,31,parts)
    # Test additional poles over all collisions and one ordinary point.
    D1 = D0*(zbig-729)*(r-3)
    more,_ = o.system(J0,J1,H,D1,L*(r-3),D1.numer.degree()+5,zbig)
    print("Enlarged space",more.shape)
    assert o.certify(more,101)

if __name__=='__main__':
    main()
