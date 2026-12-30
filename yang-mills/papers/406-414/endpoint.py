"""Exact tests for the change of endpoints on two Wilson squares."""
from itertools import product
from fractions import Fraction as F
from functools import reduce
from math import lcm
if not __debug__: raise RuntimeError("Enable assertions")
I=range(4)
S=list(product((1,-1),repeat=2))
t,m=F(49,50),F(22,25)
def face(a,b):
    x,y=a[0]*b[0],a[1]*b[1]
    return (1+t**4*(x+y)+t**6*x*y)*m**b.count(-1)
s=lcm(*(face(a,b).denominator for a in S for b in S))
L=[[int(s*face(a,b)) for b in S] for a in S]
def mul(A,B):
    return [[sum(A[i][j]*B[j][k] for j in I) for k in I] for i in I]
D=reduce(mul,[L]*80)
R=max(F(D[i][j]*D[k][l],D[i][l]*D[k][j]) for i,j,k,l in product(I,repeat=4))
assert R<F(10003,10000)
pin=1/sum(max(F(D[i][k],D[1][k]) for k in I)*max(F(D[k][i],D[k][1]) for k in I) for i in I)
assert pin>F(1,20)
def forms(J):
    a=list(map(sum,J)); b=list(map(sum,zip(*J))); Z=sum(a)
    C=[[F((b[i] if i==j else 0)*Z-b[i]*b[j],Z**2) for j in I] for i in I]
    B=[[sum(F(J[k][i]*J[k][j],Z*a[k]) for k in I)-F(b[i]*b[j],Z**2) for j in I] for i in I]
    return C,B
C,B=forms([[D[0][x]*L[x][y]*D[y][0] for y in I] for x in I])
H=[[F(77,100)*C[i][j]-B[i][j] for j in range(3)] for i in range(3)]
while H:
    assert H[0][0]>0
    K=range(1,len(H))
    H=[[H[j][k]-H[j][0]*H[0][k]/H[0][0] for k in K] for j in K]
remote=1-F(23,100)/R**2
assert remote<F(771,1000)
C,B=forms([[L[1][x]*L[x][y]*D[y][0] for y in I] for x in I])
g=[1,-1,1,-1]
def val(A): return sum(g[i]*g[j]*A[i][j] for i in I for j in I)
risk=val(C)-val(B)
d=F(55,100)*val(C)/R-R*risk
assert d>F(5,1000)
print('ratio %.10f, remote upper %.10f, pin lower %.10f, defect lower %.10f'%(float(R),float(remote),float(pin),float(d)))
for v,eta,a,z in [(F(448,1000),F(1,998000),F(2,1000),F(45,100)),(F(424,1000),F(38,100000),F(3,100),F(45,100)),(F(78,100),F(38,100000),F(22,1000),F(9,11))]:
    total=(1+a)*v+(1+1/a)*eta
    assert total<z
    print("retained %.3f, required %.9f < %.9f"%(float(v),float(total),float(z)))
for count in range(1,33):
    p=F(1,2**count)
    v=F(45,100)
    lam=F(3,5)
    a=lam-v
    w=(2*a*p,2*a*(1-p))
    assert (1-p)*w[0]+p*w[1]==4*a*p*(1-p)
    b00=v*((1-p)/(v+w[0])+p/(v+w[1]))
    b11=lam*(p/(v+w[0])+(1-p)/(v+w[1]))
    b01sq=v*lam*p*(1-p)*(1/(v+w[0])-1/(v+w[1]))**2
    assert b00<=1 and b11<=1 and (1-b00)*(1-b11)==b01sq
print("32 exact diagonal certificates passed.")
# Increment with one common distant pin. Minimize prediction risk at two different sites.
cx,bx=forms([[sum(D[0][a]*L[a][x] for a in I)*L[x][y]*D[y][0] for y in I] for x in I])
ca,ba=forms([[D[0][a]*mul(L,L)[a][y]*D[y][0] for y in I] for a in I])
assert ca==cx
H=[[(cx[i][j]-bx[i][j])-F(56,100)*(ca[i][j]-ba[i][j]) for j in range(3)] for i in range(3)]
while H:
    assert H[0][0]>0
    K=range(1,len(H))
    H=[[H[j][k]-H[j][0]*H[0][k]/H[0][0] for k in K] for j in K]
assert 1-F(56,100)/R**2<F(441,1000)
print("Increment upper %.9f"%(float(1-F(56,100)/R**2)))
# Finite-region comparison for all offsets
lo=F(min(2*r[i]-sum(r) for i,r in enumerate(L)),max(map(sum,L)))
assert lo>F(2,3)
assert F(88,100)**2>F(771,1000)
delta=F(3,10000)
a=F(409,100)
assert a*a>2/F(12,100)
b=F(63,10000)
assert delta*a*F(3,2)**4<b and delta*F(3,2)**5<1
left=(1+delta)**2*(F(771,1000)+(b/(1-delta))**2)
right=F(9,11)*(1-(2+delta)*(2*b+delta))
assert left<F(772,1000)<F(795,1000)<right
print('Two regions: lower eigenvalue %.8f, costs <= %.8f and >= %.8f'%(float(lo),float(left),float(right)))
