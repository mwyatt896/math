"""Independent companion to SecondTrans.md, c=8i. Run with Python 3 and SymPy.
The first-side input and the assumed ordinary wedge relation are separate.
"""
from itertools import permutations
import sympy as S
from sympy.polys.rings import ring

assert __debug__

def point():
    R,r,v=ring("r,v", S.QQ)
    F=v**2+2*(r**2+16*r-44)*v+(r-10)**3*(r-2)
    # H = Res_z((3-z)(1+z)^3-v, z^3+2z^2-(r+1)z-12).
    # Interchanging degrees 4,3 has positive sign. Compute the norm
    # of the actual, negatively led quartic in the monic cubic algebra.
    mat=[]
    for i in range(3):
        a=[R.zero]*i + [3-v,R(8),R(6),R.zero,-R.one]
        while len(a)>3:
            c=a.pop()
            a[-3]+=12*c
            a[-2]+=(r+1)*c
            a[-1]-=2*c
        mat.append(a)
    H=R.zero
    for p in permutations(range(3)):
        sign=(-1)**sum(x>y for i,x in enumerate(p) for y in p[i+1:])
        H+=sign*mat[0][p[0]]*mat[1][p[1]]*mat[2][p[2]]
    assert H.degree(v)==3 and H.get((0,3))==-1
    a=(r-1)*((r-10)**2-3*v)
    b=(-v**2+3*v*(r**2-5*r+22)+(r-10)**3)/2
    D=(v*a**2+4*b**2)**2+16*v*a**3*(b-a)+64*a*b**3
    L=(v*a**2+4*b**2)**2+32*v*a**3*b
    J=(a**6*v**3-32*a**6*v**2-16*a**5*b*v**2-20*a**4*b**2*v**2
       -320*a**3*b**3*v-80*a**2*b**4*v+64*b**6)
    assert H and J and D==F*H**2
    assert -4*L**3+v*(D-L)**2*D==-4*J**2
    # X=-vL/D, B=+2ivJw/(F^2 H^3), w^2=vF.
    # a_v^*e = iv (L_r D-L D_r) dr/(2 J H w).
    assert L.diff(r)*D-L*D.diff(r)==24*J*H
    print("Oriented resultant and completed square verified. lambda = +12i.")

def transverse():
    r,v=S.symbols("r v")
    T=-2*(r-2)**2*(r**2+16*r-44)
    P=(r-10)**3*(r-2)**5
    s=S.I*(r-2)
    Z=S.expand((s*(8*S.I-s))**3)
    gamma=(r-10)**3*(r-2)**2
    F=v**2+2*(r**2+16*r-44)*v+(r-10)**3*(r-2)
    assert S.cancel(F-(v**2-Z*T/P*v+Z**2/P))==0
    assert S.cancel(gamma**2-Z**3/P)==0
    u=Z/v
    D=v*F
    assert S.cancel(D-gamma**2*(u**2-T*u+P)/u**3)==0
    assert S.expand(S.discriminant(F,v)-256*(r-1)**3)==0
    assert S.degree(F,r)==4 and S.discriminant(F,r)!=0
    assert S.gcd(S.Poly(Z-729,r),S.Poly(Z.diff(r),r)).degree()==0
    print("Coordinate change, cover, branch discriminant and generic smoothness verified.")

    d=(r-10)**2*(r-1)
    q=S.Matrix([
        ((r-2)*(r**4-35*r**3+387*r**2-3022*r+4856)
         +(4*r**3+47*r**2-463*r+736)*v+3*(r-4)*v**2)/(54*d),
        ((r-2)*(2*r**2+41*r+38)+(2*r+1)*v)/d])
    g=S.Matrix([
        (27*(r**2-4*r+12)*(2*r**2+59*r-142)*v
         -(2*r**4+51*r**3-408*r**2+1627*r-2730)*v**2
         -(2*r**2-13*r+38)*v**3)/(27*(r-10)**3*(r-1)**2),
        -4*v*(r**2+34*r-8+v)/(r-10)**3])
    assert S.cancel(q[1].diff(v)-(2*r+1)/d)==0
    K=S.Matrix([[0,-2/(9*v)],[-27/(v*(v-27)),1/v]])
    err=2*D*(q.diff(r)-g.diff(v)-K*g)-D.diff(r)*q+D.diff(v)*g
    assert all(S.cancel(x)==0 for x in err)
    B=2/(v*(r-10)**2)
    assert S.cancel(g[1]-8-B.diff(r)*D-B*D.diff(r)/2)==0
    print("Partner closedness, last coefficient and transverse exact derivative verified.")

def constants():
    lam=S.symbols("lambda")
    I,pi=S.I,S.pi
    au=27/(4*pi)
    av=S.cancel(lam/(-8*2*pi*I/9))
    assert S.simplify(av+9*lam/(16*pi*I))==0
    assert S.simplify(av.subs(lam,12*I)+au)==0
    graph=-2*au*av
    primitive=S.simplify(graph*(-4*I/6561)*(-1296)*(2*pi*I)**2)
    assert primitive==-24*lam and primitive.subs(lam,12*I)==-288*I
    actual=[1,78*I,-S.Rational(965,2)]
    assert [-4*I*c*I**(-j-1) for j,c in enumerate(actual)]==[-4,-312,-1930]
    print("Partner Betti factor",av,"and normalized compact coefficient",primitive)

if __name__=="__main__":
    point()
    transverse()
    constants()
