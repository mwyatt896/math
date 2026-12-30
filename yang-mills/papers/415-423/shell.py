"""CDXVI. Rational tests of stationarity and transfer sign on a Wilson strip."""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError('Keep assertions enabled')
I=range(4)
t,w,z=Q(49,50),Q(22,25),Q(9,11)
S=list(product((1,-1),repeat=2))
weight=[w**a.count(-1) for a in S]
def entry(i,j):
    x,y=[u*v for u,v in zip(S[i],S[j])]
    return (1+t**4*(x+y)+t**6*x*y)*weight[j]/4
def mat(h): return [[h(i,j) for j in I] for i in I]
def mul(a,b): return mat(lambda i,j: sum(a[i][k]*b[k][j] for k in I))
def tr(a): return sum(a[i][i] for i in I)
def add(*terms): return mat(lambda i,j: sum(t*a[i][j] for t,a in terms))
def adj(a): return mat(lambda i,j: a[j][i]*weight[j]/weight[i])
def positive(a):
    while a:
        assert a==list(map(list,zip(*a)))
        assert a[0][0]>0
        J=range(1,len(a))
        a=[[a[i][j]-a[i][0]*a[0][j]/a[0][0] for j in J] for i in J]
def solve(a,v):
    g=[row+[b] for row,b in zip(a,v)]
    for i in I:
        k=next(k for k in range(i,4) if g[k][i])
        g[k],g[i]=g[i],g[k]
        g[i]=[x/g[i][i] for x in g[i]]
        for j in I:
            if j!=i:g[j]=[x-g[j][i]*y for x,y in zip(g[j],g[i])]
    return [row[-1] for row in g]

K=mat(entry)
assert K==adj(K)
positive(mat(lambda i,j: weight[i]*K[i][j]))
P=[mat(lambda i,j: Q(i==j))]
for _ in range(28): P.append(mul(P[-1],K))
R=[[149,-70,-70],[-1143,1331,-96],[-1143,-96,1331],[-1036,-668,-668]]
def trial(f): return [sum(Q(x,10000)*(f[j]-f[3]) for j,x in enumerate(row)) for row in R]
def loss(f,s,m):
    D=mat(lambda i,j: (f[i]-f[j])*K[i][j])
    V=mul(D,P[m-2])
    H=mul(K,V)
    G=mul(K,mat(lambda i,j: 2*s[i]*V[i][j]-s[i]**2*P[m-1][i][j]))
    L=mat(lambda i,j:H[i][j]**2/P[m][i][j]-z*G[i][j])
    return add((Q(1,2),L),(Q(1,2),adj(L)))
def control(k,m):
    return mat(lambda i,j: Q(i==k)+Q(j==k)-
          (K[i][k]*P[m-1][k][j]+P[m-1][i][k]*K[k][j])/P[m][i][j])

m=28
C=[control(k,m) for k in range(3)]
eq=[[A[i][i] for A in C]+[Q(1)] for i in I]
def corrected(f):
    M=loss(f,trial(f),m)
    G=mat(lambda i,j:M[i][j]/P[m][i][j])
    h=solve(eq,[G[i][i] for i in I])
    H=mat(lambda i,j:G[i][j]-sum(h[k]*C[k][i][j] for k in range(3)))
    assert all(H[i][i]==h[-1] for i in I)
    return H
H=[corrected(v) for v in P[0][:3]]
HH={(i,j):corrected([x+y for x,y in zip(P[0][i],P[0][j])]) for i in range(3) for j in range(i)}
for a in I:
    for b in range(a+1):
        T=[[Q(0)]*3 for _ in range(3)]
        for i in range(3):
            T[i][i]=-H[i][a][b]-Q(1,10**6)
            for j in range(i):
                T[i][j]=T[j][i]=(H[i][a][b]+H[j][a][b]-HH[i,j][a][b])/2
        positive(T)
print('10 corrected quadratic matrices have margin > 1e-6 for all readings')

# Failure of all separate slice trials at an identical pair of endpoints.
f=[1,-1,1,-1]
V=mul(mat(lambda i,j:K[i][j]*(f[i]-f[j])),P[26])
best=[V[i][1]/P[27][i][1] for i in I]
gap=loss(f,best,28)[1][1]/P[28][1][1]
assert gap>Q(177,100000)
f0=P[0][0]
old=tr(loss(f0,trial(f0),27))/tr(P[27])
assert old>Q(24,10**6)
print('Best fixed-pair excess %.9f, 27-stride obstruction %.9f'%(float(gap),float(old)))

# The return-weighted proof uses the Hilbert metric diag(weight).
s=[Q(i,1000) for i in (16,-248,38,-341)]
M=loss(f,s,26)
M1=add((Q(1,2),mul(K,M)),(Q(1,2),mul(M,K)))
unweighted=tr(M)/tr(P[26])
assert unweighted>Q(32,10**6)
def operator(n): return mat(lambda i,j: Q(n[i][j],10**5)/weight[i])
A=operator([[1165,175,-1798,-745],[175,18,-440,-181],
            [-1798,-440,-898,-341],[-745,-181,-341,-129]])
B=operator([[0,60,-103,-5],[-60,0,441,83],[103,-441,0,-69],[5,-83,69,0]])
assert A==adj(A) and B==add((-1,adj(B)))
H=mul(A,A)
G=add((1,mul(mul(A,K),A)),(-Q(1,2),mul(K,H)),(-Q(1,2),mul(H,K)),
      (1,mul(B,K)),(-1,mul(K,B)),(-1,M1),(-Q(1,2*10**6),P[0]))
positive(mat(lambda i,j: weight[i]*G[i][j]))
for j in range(1,29):
    assert tr(mul(M,P[j]))<0
print('26-stride excess %.9f, weighted certificate margin > 5e-7 for every positive return'%float(unweighted))
