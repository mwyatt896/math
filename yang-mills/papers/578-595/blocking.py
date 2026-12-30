"""Exact finite-state check of A1-A4, C5, and selected exponent arithmetic."""
import sympy as S
from itertools import product
from fractions import Fraction as F
K=S.Matrix([[7,2,1],[2,6,2],[1,2,7]])/10
I=S.eye(3)
J=S.ones(3)/3
Y=S.Matrix([[0,2,-1],[-2,0,4],[1,-4,0]])
f=S.Matrix([3,-4,1])
ix=range(3)
pairs=list(product(ix,repeat=2))
triples=list(product(ix,repeat=3))
g=S.Matrix([sum(K[i,j]*Y[i,j] for i in ix) for j in ix])
u=(I-K+J).inv()*g
A={(i,j):Y[i,j]-u[j]+u[i] for i,j in pairs}
c=sum(K[i,j]*A[i,j]**2 for i,j in pairs)/3
assert c>0 and c==sum(K[i,j]*Y[i,j]**2 for i,j in pairs)/3-2*g.dot(u)/3
for i in ix:
    assert sum(K[i,j]*A[i,j] for j in ix)==0
    assert sum(K[j,i]*A[j,i] for j in ix)==0
r=S.sqrt(2)
Z={(i,j,k):(Y[i,j]+Y[j,k])/r+f[k]-f[i] for i,j,k in triples}
h=S.Matrix([sum(K[i,j]*K[j,k]*Z[i,j,k] for i,j in pairs) for k in ix])
assert (h-(I+K)*g/r-(I-K**2)*f).applyfunc(S.simplify)==S.zeros(3,1)
z=(I-K**2+J).inv()*h
H={(i,j,k):S.simplify(Z[i,j,k]-z[k]+z[i]) for i,j,k in triples}
assert all(S.simplify(H[i,j,k]-(A[i,j]+A[j,k])/r)==0 for i,j,k in triples)
assert sum(K[i,j]*K[j,k]*H[i,j,k]**2 for i,j,k in triples)/3==c
assert (r*(I+K).inv()*h-g-r*(I-K)*f).applyfunc(S.simplify)==S.zeros(3,1)
print("A1-A4 and C5 on all 27 paths, residual norm squared",c)
assert 2+4/F('3.80')==F(58,19)
assert 13-10*F('1.9')==-6
# Check the terminal saving by exact rational arithmetic.
for k in range(3,12):
    for d in range(2,100):
        sigma=max(F('.225')*(k-d),F('.89') if d==2 else 0)
        assert F('1.78')*d+sigma>=4+F('.10')*(k-2)
print("W1 power 58/19, C12 rough error power -6, terminal inequalities k=3..11 d'=2..99")


# DXCIV. Check exponent slack again with the adjusted split.
slack=min(F("1.78")*d+max(F(".225")*(k-d),F(".89") if d==2 else 0)
          -4-F(".10")*(k-2) for k in range(3,12) for d in range(2,100))
assert slack>=F(".05") and F("1.90")-2*F(".70")-F(".44")==F(".06")
# C16/C17 from the Taylor coefficients of the exact averaging polynomial.
u,x,z=S.symbols("u x z",positive=True)
def mass(p):
    return S.integrate(S.expand(u**4*p/64),(u,0,x))
m=mass(1)
for h in (2,4,8,16,32):
    # z=(h-1)/b. Retain the actual discrete second Taylor coefficient.
    A=sum(1-z*u*j/(h-1)+(z*u*j/(h-1))**2/2 for j in range(h))/h
    cross=mass(A)
    sq=mass(A**2)
    assert S.simplify(sq.coeff(z,1)+x**6/384)==0
    assert S.simplify(S.expand(m*sq-cross**2).coeff(z,2)/m**2-5*x**2/1008)==0
print("C13 minimum terminal slack",slack,"C16/C17 exact multiplier moments at h=2,4,8,16,32")

