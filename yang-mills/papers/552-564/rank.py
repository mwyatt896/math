"""Exact quadratic free-curvature band ranks. Run with Python 3 and sympy.

Coordinates are (Euclidean time, x1,x2,x3), p=(0,0,q). Probe (i,j)
is E_ii or E_ij+E_ji in the six ordered planes. For z=(u,y) set
C=|z|^2 wedge^2(I-2zz^T/|z|^2). Fourier-Laplace inversion replaces
u by d/dE, y by -i d/dp in tr(S C T C^T), acting on (E^2-p^2)^4
inside E>|p|. The second slot has time-reflection parity (-1)^b.
Take probe phases (-i)^b in the linear first slot and i^b in the
conjugate second slot to obtain a real symmetric matrix.
An irrelevant common positive factor, including 1/3840, is suppressed.
Exact integration over 1<E<2 gives the certificate. For q=1 any
open interior interval has the same kernel by positivity and
polynomiality; scaling and rotations then handle all p != 0.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import factorial
import sympy as sp

z = sp.symbols('u y1 y2 y3')
E = sp.symbols('E')
planes = list(combinations(range(4), 2))
pairs = list(combinations_with_replacement(range(6), 2))
eps = [int((0 in planes[i]) != (0 in planes[j])) for i,j in pairs]
D = sum(x*x for x in z)
def comp(i, j, k, l):
    A = (z[i]*z[k]*int(j==l) - z[i]*z[l]*int(j==k)
         - z[j]*z[k]*int(i==l) + z[j]*z[l]*int(i==k))
    return D*int((i,j)==(k,l)) - 2*A
C = sp.Matrix(6,6,lambda a,b:comp(*planes[a],*planes[b]))
assert (C*C-sp.eye(6)*D**2).expand() == sp.zeros(6)
s4 = sp.Poly((z[0]**2-sum(x*x for x in z[1:]))**4,*z)
@lru_cache(None)
def derivative(alpha,q):
    """Real partial derivative of s^4 evaluated at (E,0,0,q)."""
    value = 0
    for powers,coeff in s4.terms():
        left = tuple(a-b for a,b in zip(powers,alpha))
        if min(left)<0 or left[1] or left[2]:
            continue
        for a,b in zip(powers,left):
            coeff *= factorial(a)//factorial(b)
        value += coeff*E**left[0]*q**left[3]
    return value

entries = [[(i,j)] if i==j else [(i,j),(j,i)] for i,j in pairs]
def matrix(q):
    G = sp.zeros(21)
    for a,b in combinations_with_replacement(range(21),2):
        num = sum(C[j,k]*C[l,i] for i,j in entries[a] for k,l in entries[b])
        ans = 0
        for alpha,coeff in sp.Poly(num,*z).terms():
            degree = sum(alpha[1:])+eps[a]+eps[b]
            assert degree%2==0 or not coeff
            ans += (-1)**(degree//2)*coeff*derivative(alpha,q)
        G[a,b]=G[b,a]=ans
    return G

def integrate(f):
    return sum(c*sp.Rational(2**(k+1)-1,k+1)
               for (k,),c in sp.Poly(f,E).terms())

def pivots(A):
    """Exact symmetric elimination without pivoting, retaining positive pivots."""
    A = A.copy()
    pp = {}
    for i in range(A.rows):
        d = A[i,i]
        if d==0:
            assert A[i,:]==sp.zeros(1,A.rows)
            continue
        assert d>0
        pp[i]=d
        A -= A[:,i]*A[i,:]/d
    assert A==sp.zeros(21)
    return pp

if __name__=='__main__':
    print("planes",planes)
    print("pairs",pairs)
    for q,expected in ((0,17),(1,21)):
        G = matrix(q)
        B = G.applyfunc(integrate)
        pp = pivots(B)
        assert len(pp)==B.rank()==expected
        print("q",q,"band rank",len(pp),"positive pivots",list(pp.values()))
        print("principal minor",list(pp),"determinant",sp.prod(pp.values()))
        for vec in B.nullspace():
            assert (G*vec).expand()==sp.zeros(21,1)
            print("kernel",[(pairs[i],v) for i,v in enumerate(vec) if v])
        H = G.subs(E,2)
        print("point rank at E=2", H.rank())
        assert len(pivots(H))==H.rank()

def rest_quadratic():
    """Independent sum-of-squares expression, time rest frame E=1.

    Columns of P are 01,02,03,23,31,12. A and B are symmetric
    3-by-3 matrices, C is an arbitrary electric-magnetic block.
    Frobenius squares for real coefficients polarize to the Hermitian
    squares; changing phase on the odd block leaves them invariant.
    """
    P = sp.eye(6)[:,[0,1,2,5,4,3]] * sp.diag(1,1,1,1,-1,1)
    x = sp.symbols("s0:21",real=True)
    S = sp.zeros(6)
    for (i,j),value in zip(pairs,x):
        S[i,j]=S[j,i]=value
    S = P.T*S*P
    A,B,C = S[:3,:3],S[3:,3:],S[:3,3:]
    def tl2(M):
        return sum(v**2 for v in M)-sp.trace(M)**2/3
    form = (640*sp.trace(A+B)**2 + 192*tl2(A+B) + 1152*tl2(A-B)
            + 2560*sp.trace(C)**2 + 768*tl2((C+C.T)/2))
    return sp.hessian(form,x)/2

def boost_probes(q,energy):
    """Matrix of the boost on probe coordinates after diagonal phase."""
    assert energy>q>=0
    L=sp.eye(4)
    c=energy/sp.sqrt(energy**2-q**2)
    s=q/sp.sqrt(energy**2-q**2)
    L[0,0]=L[3,3]=c
    L[0,3]=-sp.I*s
    L[3,0]=sp.I*s
    D=sp.diag(-1,1,1,1)
    assert L.T*L==sp.eye(4) and D*L.conjugate()*D==L
    W=sp.Matrix(6,6,lambda a,b:L.extract(planes[a],planes[b]).det())
    cols=[]
    for slot in entries:
        S=sp.zeros(6)
        for i,j in slot:
            S[i,j]=1
        T=W*S*W.T
        cols.append(sp.Matrix([T[i,j] for i,j in pairs]))
    U=sp.Matrix.hstack(*cols)
    phase=sp.diag(*((-sp.I)**b for b in eps))
    return phase.conjugate()*U*phase

if __name__=='__main__':
    G0=rest_quadratic()
    assert (matrix(0)-G0*E**4).expand()==sp.zeros(21)
    print("sum-of-squares: all rest entries agree")
    G=matrix(1)
    scalar=sp.Matrix([int(i==j) for i,j in pairs])
    assert sp.expand((scalar.T*G*scalar)[0]-3840*6*(E**2-1)**2)==0
    print("scalar probe: 6s^2 after division by 3840")
    H=sp.zeros(21)
    for e,r in [(2,17),(3,20),(4,21)]:
        U=boost_probes(1,e)
        P=G.subs(E,e)
        assert (U.T*P*U-(e**2-1)**2*G0).applyfunc(sp.simplify)==sp.zeros(21)
        H+=P
        assert H.rank()==r
        print("boost congruence at E =",e,"passed, cumulative rank",r)
