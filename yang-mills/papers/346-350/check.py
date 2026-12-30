"""Internal finite checks for CCCXLVI--CCCL. Run with Python 3 and SymPy.
No finite computation here establishes a Wilson scaling estimate.
"""
from fractions import Fraction as Q
from itertools import product
from math import asinh, sqrt, sin, pi
import sympy as sy

def require(x,label):
    if not x: raise ArithmeticError(label)

print("Plane obstruction and thresholds")
n=sy.symbols('n', positive=True)
d=sy.Rational(85,18)*sy.Rational(247,25)/(n-sy.Rational(1,2))**2
t=1-5/(n*n+1)
A=t*(1+t)**3/8
B0=(1-t)*(1+t)**3
extra=(n-3)*(n-2)*(n-1)*(n*n+6*n+5)/(n*(n**4-1))-t**4
c=(5*n*(n+1)/(6*(n*n+1)))**4
bound=d/(1-d)+5/n**2
def positive(f):
    X=sy.symbols('X')
    a,b=sy.fraction(sy.cancel(f.subs(n,X+17)))
    if b.subs(X,0)<0: a,b=-a,-b
    for z in (a,b):
        require(min(sy.Poly(z,X).all_coeffs())>=0 and z.subs(X,0)>0,"coefficient sign")
for f in (1-d,extra,B0/c-bound,-sy.diff(n**2*bound,n),sy.diff(n**2*B0/c,n)):
    positive(f)
# 355/113 is used only for a numerical cross-check. The proof needs pi^2 < 9.88.
require(pi<355/113 and Q(355,113)**2<Q(247,25),"pi bound")
print("Rational inequalities for every n>=17 by nonnegative coefficients passed.")
for m,g in [(16,sy.Rational(1,4)),(64,sy.Rational(1,50))]:
    value=lambda f: float(f.subs(n,m+1))
    eta=value(1-1/(2*(1-d)))
    gamma=value((c*g-B0-extra)/A)
    old=asinh(sqrt(gamma)/59)
    new=2*asinh(sqrt(gamma/108))
    require(gamma>0,"conditional gamma")
    print(f"m={m} g={g} eta_lower={eta:.10f} first_upper={value(bound):.10f} "
          f"B0/c={value(B0/c):.10f} B/c={value((B0+extra)/c):.10f}")
    print(f"Gamma={gamma:.12f} old={old:.10f} signed={new:.10f} rate_ratio={new/old:.6f}")
# Direct zero-extension check independent of the formal Hodge identity.
for L in [8,33,50,129,194,519]:
    a=lambda i: sin(pi*i/L)**2 if 1<=i<L else 0.
    aa=sum(a(i)**2 for i in range(L+1))
    da=sum((a(i+1)-a(i))**2 for i in range(L))
    dd=sum((2*a(i)-a(i-1)-a(i+1))**2 for i in range(L+1))
    s=sin(pi/L)**2
    require(abs(da/aa-4*s/3)<1e-12 and dd/da<=4*s+1e-12,"boundary")
for b in [2,3,5,8,19,64]:
    G=lambda i,j: min(i,j)-Q(i*j,3*b)
    for r in (b,2*b):
        require(G(r,r)==Q(2*b,3) and G(b,2*b)==Q(b,3),"kernel")
        require(sum(G(r,k)**2 for k in range(1,3*b))==Q(4*b**3+b,9),"G squared")
print("Six zero-extension floating point and six exact Dirichlet kernel checks passed.")

# Small exact reversible three-state model with nonuniform equilibrium.
K=sy.Matrix([[8,2,0],[1,8,1],[0,2,8]])/10
p=[sy.Rational(1,4),sy.Rational(1,2),sy.Rational(1,4)]
D=sy.diag(*p)
require(D*K==K.T*D and set(K.eigenvals())=={1,sy.Rational(4,5),sy.Rational(3,5)},"chain")
I=range(3)
k=[K**j*D.inv() for j in range(23)]
for r,h,s in [(1,2,1),(2,5,3),(1,7,4)]:
    true={}; cross={}
    for a,x,y,b in product(I,repeat=4):
        idx=a,x,y,b
        base=p[a]*p[x]*p[y]*p[b]*k[r][a,x]*k[s][y,b]
        true[idx]=base*k[h][x,y]
        cross[idx]=base*k[h+s][x,b]*k[r+h][a,y]/k[r+h+s][a,b]
    require(sum(true.values())==sum(cross.values())==1,"pair normalization")
    for a,b in product(I,repeat=2):
        M=sy.Matrix(3,3,lambda x,y:true[a,x,y,b])
        C=sy.Matrix(3,3,lambda x,y:cross[a,x,y,b])
        one=sy.ones(3,1)
        require(C*one==M*one and C.T*one==M.T*one and C.rank()==1,"conditional product")
    for x,y in product(I,repeat=2):
        require(sum(p[a]*p[b]*k[r][a,x]*k[r+h][a,y]*k[s][y,b]
                    for a,b in product(I,repeat=2))==k[2*r+h][x,y],"detour identity")
print("Three exact bridge comparisons passed, including detour densities.")

f=[-1,sy.Rational(2,3),1]
F=sy.diag(*f)
for j in (2,3,5,8):
    C=K**j*(F*K-K*F)*K**j*D.inv()
    sq=sy.Integer(0)
    for a,b in product(I,repeat=2):
        num=sum(p[x]*p[y]*k[j][a,x]*k[1][x,y]*k[j][y,b]*(f[x]-f[y])
                for x,y in product(I,repeat=2))
        require(C[a,b]==num,"commutator")
        sq+=p[a]*p[b]*num**2/k[2*j+1][a,b]
    require(sq<=2*sum(p[a]*p[b]*abs(C[a,b]) for a,b in product(I,repeat=2)),"L1")
    Z=(K**(2*j)).trace()
    require(Z<=Z**2/(K**(4*j)).trace()<=Z**2,"partition ratio")
print("Four exact signed-insertion and trace checks passed.")

# Recursive binary corrections on a correlated four-point product.
mass=sy.diag(7,1,2,6)/16
pairs=list(product(range(2),repeat=2))
def pred(axis):
    H=sy.Matrix([[int(axis==0 and x==r or axis==1 and y==r) for r in range(2)] for x,y in pairs])
    return H*(H.T*mass*H).inv()*H.T*mass
P=[pred(0),pred(1)]
Id=sy.eye(4)
avg=sum(P,sy.zeros(4))/2
norm2=lambda z:(z.T*mass*z)[0]
for bits in product([0,1],repeat=4):
    g=sy.Matrix(bits)
    g-=sy.ones(4,1)*(sy.ones(1,4)*mass*g)[0]
    for j in (1,2,5,11):
        u=sum([avg**i*g for i in range(j)],sy.zeros(4,1))/2
        h=avg**j*g
        require(g==(Id-P[0])*u+(Id-P[1])*u+h,"correction")
        require(sum(norm2((Id-pi0)*h) for pi0 in P)<=2*norm2(g)/(2*j+1),"defect")
print("64 exact binary correction tests passed.")

# Two sites and one copy per site. Copy factors have unit conditional sum.
states=list(product(range(2),repeat=2))
V=sy.kronecker_product(sy.Matrix([[9,1],[1,9]])/10,sy.ones(2)/2)
def prob(x,z):
    return sy.Rational(9 if x[0]==z[1] else 1,10)*sy.Rational(9 if x[1]==z[0] else 1,10)
lift=sy.Matrix([[sy.sqrt(prob(x,z)) if x==y else 0 for y in states]
                for x,z in product(states,repeat=2)])
require(lift.T*lift==Id,"isometry")
V2=lift*V*lift.T
require(V2.charpoly().as_expr()==sy.expand(V.charpoly().as_expr()*V.charpoly().gen**12),"spectra")
print("Exact copy-channel characteristic polynomial passed.")
print("Finite checks only. No scaling hypothesis is tested by this script.")
