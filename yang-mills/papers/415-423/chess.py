"""CDXVII. Reflected copies on the two-square strip, using rational arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import lcm

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")

def mat(n, m, f):
    return [[f(i, j) for j in range(m)] for i in range(n)]

def mul(A, B):
    return mat(len(A), len(B[0]), lambda i,j:
               sum(A[i][k]*B[k][j] for k in range(len(B))))

def power(A, n):
    ans = mat(len(A),len(A),lambda i,j:int(i==j))
    while n:
        if n%2:
            ans = mul(ans, A)
        n //= 2
        if n:
            A = mul(A,A)
    return ans

def tr(A):
    return sum(r[i] for i,r in enumerate(A))

def invpos(A):
    # Symmetric input, no row swaps. Strictly positive successive pivots.
    B = [r + [int(i==j) for j in range(3)] for i,r in enumerate(A)]
    for k in range(3):
        p = B[k][k]
        assert p>0
        B[k] = [F(x,p) for x in B[k]]
        for i in range(3):
            if k!=i:
                B[i] = [x-B[i][k]*y for x,y in zip(B[i],B[k])]
    return [r[3:] for r in B]

d = 22
z = F(9,11)
t,m = F(49,50),F(22,25)
states = list(product((1,-1),repeat=2))
I = range(4)
J = range(3)
pi = [m**x.count(-1) for x in states]
def raw(i,j):
    a,b = [x*y for x,y in zip(states[i],states[j])]
    return (1+t**4*(a+b)+t**6*a*b)*pi[j]
den = lcm(*(raw(i,j).denominator for i,j in product(I,repeat=2)))
L = mat(4,4,lambda i,j:int(den*raw(i,j)))
assert all(pi[i]*L[i][j]==pi[j]*L[j][i] for i,j in product(I,repeat=2))
P,tail = power(L,d),power(L,d-2)
v = list(map(sum,power(L,40)))
u = [sum(L[i][j]*v[j] for j in I) for i in I]
lam = sum(pi[i]*v[i]*u[i] for i in I)/sum(pi[i]*v[i]**2 for i in I)
Q = mat(4,4,lambda i,j:F(L[i][j]*v[j],u[i]))
S = mat(4,3,lambda i,j:int(i==j)-Q[i][j])
Z = tr(mul(P,P))
eta = Z/lam**(2*d)-1
assert 0 < eta < F(36,10000)

def forms(i,j):
    w = mat(4,4,lambda k,l:F(L[i][k]*L[k][l]*tail[l][j],P[i][j]))
    assert sum(map(sum,w))==1
    avg = [F(0)]*3
    A = mat(3,3,lambda u,v:F(0))
    for k,l in product(I,repeat=2):
        a = [int(k==x)-int(l==x) for x in J]
        b = S[k]
        for x in J:
            avg[x] += w[k][l]*a[x]
            for y in J:
                A[x][y] += w[k][l]*(a[x]*b[y]+b[x]*a[y]-b[x]*b[y])
    return mat(3,3,lambda x,y:avg[x]*avg[y]-z*A[x][y])

H = mat(4,4,forms)
W = mat(4,4,lambda i,j:F(P[i][j]*P[j][i],Z))
D = mat(3,3,lambda x,y:-sum(W[i][j]*H[i][j][x][y] for i,j in product(I,repeat=2)))
Dinv = invpos(D)
assert mul(D,Dinv)==power(D,0)
B = F(0)
for i,j in product(I,repeat=2):
    C = mat(3,3,lambda x,y:H[i][j][x][y]+D[x][y])
    U = mul(Dinv,C)
    B += W[i][j]*tr(mul(U,U))
assert 150<B<151
assert eta*B < F(74,100)**2
assert H[3][3][0][0]>F(19,10000)
print("Signed pair, d=22. 3 positive pivots, trace cost %.9f, B %.6f, product %.6f" %
      tuple(map(float,[eta,B,eta*B])))
print("Endpoint -- to --, reading 1[++], excess %.8f"%float(H[3][3][0][0]))

# Check the ratios for the violating set on several whole rings, with asymmetric boundaries.
bad = mat(4,4,lambda i,j:int(H[i][j][0][0]>0))
badP = mat(4,4,lambda i,j:P[i][j]*bad[i][j])
reflected = mat(4,4,lambda i,j:P[i][j]*bad[j][i])
p = F(tr(mul(badP,P)), Z)
assert 0<p<1 and tr(mul(badP,reflected))==p*Z
assert bad!=list(map(list,zip(*bad)))
for n in [44,45,67,88,89,111,132]:
    R = power(L,n-d)
    ZN = tr(mul(P,R))
    event = F(tr(mul(badP,R)),ZN)
    chi = F(Z*tr(mul(R,R)),ZN**2)-1
    assert 0<=chi<=eta and (event-p)**2 <= chi*p*(1-p)
    for q in range(2,n//d+1,2):
        cost = tr(power(mul(badP,reflected),q//2))
        assert tr(mul(badP,R))**(q*n)<=cost**n * ZN**(q*(n-d))
print("7 return lengths, even reflected products through six copies, event mass %.7f on 44" % float(p))
