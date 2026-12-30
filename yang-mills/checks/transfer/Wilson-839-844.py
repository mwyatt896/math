"""Finite transfer examples. Exact fractions except logarithms."""
from fractions import Fraction as F
from itertools import product
from math import log
def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def tr(A): return sum(A[i][i] for i in range(len(A)))
for b in [1,3,5]:
    K=[[7,b,1],[b,9,2],[1,2,6]]
    for a in [1,3,5]:
        W=K
        for _ in range(a-1): W=mul(W,K)
        H=mul(W,W)
        Z=tr(H)
        affinity=F(tr(mul(H,H)),Z**2)
        p=lambda i,j:F(W[i][j]**2,Z)
        marginal=[sum(p(i,j) for i in range(3)) for j in range(3)]
        mi=sum(float(p(i,j))*log(p(i,j)/(marginal[i]*marginal[j])) for i,j in product(range(3),repeat=2))
        swap=F(0)
        kl=0
        for i,j,k,l in product(range(3),repeat=4):
            swap+=F(W[i][j]*W[k][l]*W[i][l]*W[k][j],Z**2)
            P=p(i,j)*p(k,l)
            Q=p(i,l)*p(k,j)
            kl+=float(P)*log(P/Q)
        assert swap==affinity
        assert float(1-affinity)<=4*mi+1e-12
        assert mi<=kl/2+1e-12
        def layers(U):
            L=[U]
            for _ in range(2*a): L.append(mul(mul(K,L[-1]),K))
            return [[t for row in A for t in row] for A in L]
        f=layers([[2,4,1],[1,3,2],[2,2,5]])
        g=layers([[1,8,3],[2,2,1],[4,1,3]])
        def dot(x,y):return sum(i*j for i,j in zip(x,y))
        z=dot(f[a],f[a])
        vals=[]
        for r in range(a+1):
            w=f[2*a-r]
            assert dot(f[r],w)==z and dot(g[r],w)==dot(g[a],f[a])
            vals.append(sum(F(x*x*y,u*z) for x,y,u in zip(g[r],w,f[r]))-F(dot(g[r],w),z)**2)
        assert all(x>=y for x,y in zip(vals,vals[1:]))
        assert vals[-1]==F(dot(g[a],g[a]),z)-F(dot(g[a],f[a]),z)**2
        print(b,a,float(1-affinity),mi)
print('All nine finite models passed')
