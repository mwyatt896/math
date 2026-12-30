"""Exact geometric checks for CCCXLI-CCCXLV. Python 3 and SymPy.
These calculations do not compute a Wilson spectral gap.
"""
import sympy as S
from itertools import combinations, combinations_with_replacement

X=S.Symbol("X")
m=16+X
N=m+1
def C(j):
    return (N-j-1)*(N-j)*(N-j+1)*(N*N+3*j*N+j*j+1)/(N*(N**4-1))
def check(flag,label):
    if not flag: raise ArithmeticError(label)
def pos(expr,label):
    num, den=S.fraction(S.cancel(expr))
    if S.Poly(den,X).LC()<0: num,den=-num,-den
    check(min(S.Poly(den,X).all_coeffs())>=0 and den.subs(X,0)>0, label+" denominator")
    check(min(S.Poly(num,X).all_coeffs())>=0,label+" numerator")
def identity(expr,label): check(S.cancel(expr)==0,label)

t=1-5/(N*N+1)
A=t*(1+t)**3/8
B0=(1-t)*(1+t)**3
w=B0+A-1
p0=t*(1-t)*(3*t*t-4*t+5)/4
ph=t*(1-t)*(1+4*t-t*t)
p1=t*(1-t)*(9*t*t-4*t-1)/8
eps=C(2)-t**4
B=B0+eps
r=S.Rational(5,6)*N*(N*N-1)/(m*(N*N+1))
s=r**4

def correction(d):
    result=eps*S.prod((1,0,-1,0)[j] for j in d)
    for p,c in [(p0,S.Integer(0)),(ph,S.Rational(1,2)),(p1,S.Integer(1))]:
        T=(1,c,2*c*c-1,4*c**3-3*c)
        result+=p*sum(S.prod((-1)**d[j] if j in I else T[d[j]] for j in range(4))
                      for I in combinations(range(4),2))/6
    return result
def remainder(d):
    return A-S.prod(C(j) for j in d)-correction(d)

i,j=S.symbols("i j",integer=True)
v=i*(N-i)
sq=S.summation(v**2,(i,1,N-1))
identity(C(j)*sq-S.summation(v*(i+j)*(N-i-j),(i,1,N-j-1)),"open correlation")
identity(r*m*sq-S.summation(v,(i,1,N-1))**2,"mass")
identity(C(1)-t,"nearest")
identity(w-p0-ph-p1,"mass of correction")
for k,h in enumerate([p0,ph,p1,eps,t*t-C(2),A-w-eps-C(4),A-w-eps-C(3)*t,A-w-eps-C(2)**2*t**2]):
    pos(h,"scalar %d"%k)
for k in range(5):
    identity(remainder((0,)*(4-k)+(1,)*k)+(B if k==0 else 0),"neighbor %d"%k)
short=["0002","0003","0012","0112","1112","0022","0122"]
for d in short:
    pos(remainder(tuple(map(int,d))),"pattern "+d)
print("Polynomial identities and inequalities passed at m=16+X for all real X>=0.")
print("The combinatorics use integral m and compatible periods.")
def ev(y,n): return S.cancel(y.subs(X,n-16))
for n in [16,24,32,64,128]:
    vec=[i*(n+1-i) for i in range(1,n+1)]
    cc=[S.Rational(sum(x*y for x,y in zip(vec[k:],vec)),sum(x*x for x in vec)) for k in range(5)]
    check(cc==[ev(C(k),n) for k in range(5)],"vector overlaps")
    for d in combinations_with_replacement(range(4),4):
        if max(d)>1: check(ev(remainder(d),n)>=0,"explicit "+str(d))
    g0=ev(B/s,n)
    print(f"m={n:3d}, threshold {g0} = {float(g0):.10f}")
    for g in [S.Rational(23,50),S.Rational(1,4),S.Rational(1,5),S.Rational(1,50),S.Rational(1,16),S.Rational(3,8)**4]:
        G=ev((s*g-B)/A,n)
        if G>0:print(f"      g={str(g):6s} Gamma={float(G):.10f}  2 asinh(sqrt(Gamma/108))={float(2*S.asinh(S.sqrt(G/108))):.10f}")
check(ev((s*S.Rational(1,50)-B)/A,64)>S.Rational(1,1500),"m=64 margin")
check(ev((s/4-B)/A,16)>S.Rational(1,100),"m=16 margin")
print("Exact margins checked.")
U=S.Matrix(16,16,lambda i,j: 2**bin(int(i)^int(j)).count("1") if i<j else 0)
V=U.T*U
v=V**2*S.ones(16,1)
check(v[0]==0 and all(t>0 for t in list(v)[1:]) and all(x>=0 for x in 59**2*v-V*v),"DL constant")
print("16-color norm bound 59 passed.")
