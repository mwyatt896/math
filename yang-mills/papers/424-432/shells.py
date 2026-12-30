"""Checks for CDXXX and CDXXXI. Standard Python 3 only. Keep assertions enabled.
A finite spin ring checks the projection identities by exhaustive summation.
Independent angular quadrature checks one- and two-link Bochner formulas.
Neither calculation establishes the interacting lower bound on a physical sequence.
"""
from fractions import Fraction as F
from itertools import product
from math import exp, sin, cos, pi, fsum

N = 12
rows = list(product((-1, 1), repeat=N))
w = [2**sum(x[t]==x[t-1] for t in range(N)) for x in rows]
mass = sum(w)
def proj(f,keep):
    keep = sorted(keep)
    keys = [tuple(x[t] for t in keep) for x in rows]
    n,d = {},{}
    for p,y,a in zip(w,keys,f):
        n[y] = n.get(y,0) + p*a
        d[y] = d.get(y,0) + p
    return [F(n[y],d[y]) for y in keys]
def sub(f,g):
    return [x-y for x,y in zip(f,g)]
def norm2(f):
    return F(sum(p*x*x for p,x in zip(w,f)),mass)
def residual(f,C):
    return sub(f,proj(f,set(range(N))-C))

# B_j = all sites strictly between the two endpoints, G at site zero.
G = [x[0] for x in rows]
H,S,V = [],[],[]
for j in (1,2,3,4,5):
    Sj={j,N-j}
    f=proj(G,Sj)
    assert f==proj(G,range(j,N-j+1))
    H.append(f); S.append(Sj); V.append(norm2(f))
for M in (1,2,3,4):
    R=[sum(z)/M for z in zip(*H[:M])]
    assert proj(R,range(M+1,N-M))==H[M]
    assert norm2(R)>=V[M]
    lhs=sum(norm2(residual(H[j],S[j])) for j in range(M))
    assert lhs<=V[0]-V[M]
    for c in (set(range(0,N,2)),set(range(1,N,2)),{1,4,7,10}):
        terms=[residual(H[j],S[j]&c) for j in range(M)]
        res=residual(R,c)
        assert [sum(z)/M for z in zip(*terms)]==res
        assert M*M*norm2(res)==sum(norm2(t) for t in terms)<=V[0]-V[M]
print('Nested boundary projections, 12 color equalities and 4 separator bounds passed exactly.')

# Haar polar coordinates on S^3, tilted by exp(s x), x = cos(angle).
# Hess(x)=-x*g, |grad x|^2=1-x^2. The variable x is a quaternion coordinate.
def near(a,b):
    assert abs(a-b)<=2.e-10*max(1.,abs(a),abs(b)),(a,b)
def calc(s,n=4096):
    t=[pi*(i+.5)/n for i in range(n)]
    x=[cos(v) for v in t]
    w=[sin(v)**2*exp(s*(cos(v)-1)) for v in t]; mass=fsum(w)
    def E(f):
        return fsum(p*f(y) for p,y in zip(w,x))/mass
    def L(x):
        return -3*x+s*(1-x*x)
    A=E(lambda x:1-x*x)
    T=E(lambda x:x*x)
    J=E(lambda x:L(x)**2)
    H=E(lambda x:3*x*x)
    U=E(lambda x:(2+s*x)*(1-x*x))
    near(A,E(lambda x:-x*L(x)))
    near(J,H+U)
    near(E(L),0)
    assert A*A <= (T-E(lambda x:x)**2)*J+1.e-12
    # h=x^2, so Hess h=2 dx tensor dx -2x^2*g.
    J2=E(lambda x:(2*(1-x*x)+2*x*L(x))**2)
    H2=E(lambda x:(2-4*x*x)**2+8*x**4)
    near(J2,H2+E(lambda x:(2+s*x)*4*x*x*(1-x*x)))
    return A,T,J,H,U
scores=[calc(s) for s in (0.,.1,.4,2.,4.,9.,30.,80.)]
for a,t,j,h,u in scores:
    for b,r,k,g,v in scores:
        # For xy, L(xy)=yLx+xLy. Two off-diagonal Hessian entries are essential.
        near(r*j+t*k+2*a*b,r*(h+u)+t*(g+v)+2*a*b)
        assert 2*a*b>1.e-7
print('Spherical generators and Hessians passed at 8 tilts and 64 tilt pairs.')

# Directly differentiate the normalized average on a discrete interior.
# G in {-1,1}, inward action for spin q equals 1-q cos(t).
for beta in (.1,1.,4.,20.):
    for t in (.2,1.,1.4,2.3):
        p=[exp(beta*q*cos(t)) for q in (-1.,1.)]
        weights=[u/sum(p) for u in p]
        g=weights[1]-weights[0]
        a=g*sin(t)
        h1=-beta*fsum(w*(q-g)*q*sin(t) for w,q in zip(weights,(-1.,1.)))
        h2=fsum(w*(q-g)*(beta**2*(q*sin(t)-a)**2-beta*q*cos(t))
                for w,q in zip(weights,(-1.,1.)))
        near(h1,-beta*sin(t)*(1-g*g))
        near(h2,-beta*cos(t)*(1-g*g)-2*beta**2*sin(t)**2*g*(1-g*g))
print('Interior normalized covariance derivatives passed at 16 parameter pairs.')
