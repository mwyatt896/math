"""Adjacent open SU(2) plaquettes and disconnected control. Standard library, exact rationals."""
from fractions import Fraction as Q
from math import comb, factorial, gcd
def coeffs(beta,d):
    a=[Q(0)]*(d+1)
    # expand (1+t)^k by t U_j = (U_{j+1}+U_{j-1})/2
    row=[Q(1)]
    for k in range(d+1):
        assert sum((i+1)*v for i,v in enumerate(row))==2**k
        tmp=[Q(0)]*(k+2)
        for j,c in enumerate(row):
            a[j]+=beta**k*c/factorial(k)
            tmp[j]+=c
            tmp[j+1]+=c/2
            if j: tmp[j-1]+=c/2
        row=tmp
    assert all(v>0 for v in a)
    return a
from functools import lru_cache
@lru_cache(None)
def haar(i,j,k):
    # u,v,w are normalized traces of X,Y,X Y^{-1}. Character moment.
    if (i-j)%2 or (i-k)%2: return Q(0)
    def m(i,r):return comb(i,(i-r)//2)-(comb(i,(i-r)//2-1) if i>r else 0)
    return sum(Q(m(i,r)*m(j,r)*m(k,r),2**(i+j+k)*(r+1)) for r in range(k%2,min(i,j,k)+1,2))
def trial(beta,d,l,theta):
    a=coeffs(beta,l)
    b=[v/(j+1)/a[0] for j,v in enumerate(a)]
    triples=[(i,j,k) for i in range(d+1) for j in range(d+1-i) for k in range(d+1-max(i,j))] if theta else [(i,0,0) for i in range(d+1)]
    triples.sort(key=sum)
    N=len(triples)
    def add(s,t):return tuple(i+j for i,j in zip(s,t))
    @lru_cache(None)
    def raw(t):return haar(*t)
    @lru_cache(None)
    def weighted(t):
        i,j,k=t
        def h(m):return sum(Q(comb(r,m))*beta**r/factorial(r)/a[0] for r in range(m,l+1))
        return sum(x*y*haar(i+p,j+q,k) for p,x in enumerate(pol) for q,y in enumerate(pol if theta else [Q(1)]))
    pol=[sum(Q(comb(r,m))*beta**r/factorial(r)/a[0] for r in range(m,l+1)) for m in range(l+1)]
    def dot(p,q,foo):
        return sum(x*y*foo(add(s,t)) for s,x in p.items() for t,y in q.items())
    norms=[];basis=[];diag=[]
    for t in triples:
        i,j,k=t
        p={t:Q(1)}
        for q,r in zip(basis,norms):
            z=dot(p,q,raw)/r
            if z:
                for s,x in q.items():
                    assert all(a<=b and (a-b)%2==0 for a,b in zip((s[0]+s[2],s[1]+s[2],s[0]+s[1]),(i+k,j+k,i+j)))
                    p[s]=p.get(s,Q(0))-z*x
        r=dot(p,p,raw); assert r>0
        basis.append(p);norms.append(r)
        diag.append(r/(b[i+k]**3*b[j+k]**3*b[i+j]))
    g=[[dot(p,q,weighted) for q in basis] for p in basis]
    assert g[0][0]==diag[0]==1
    tr=sum(g[i][i]/diag[i] for i in range(N))
    wedge=(tr**2-sum(g[i][j]**2/diag[i]/diag[j] for i in range(N) for j in range(N)))/2
    den=[]
    for i,row in enumerate(g):
        v=1
        for q in row+[diag[i]]: v=v*q.denominator//gcd(v,q.denominator)
        den.append(v)
    M=[[int(den[i]*g[i][j]) for j in range(N)] for i in range(N)]
    D=[int(den[i]*diag[i]) for i in range(N)]
    def inertia(t,order,check=False):
        H=[[M[i][j]*t.denominator-(t.numerator*D[i] if i==j else 0) for j in order] for i in order]
        # pivot signs are those of symmetric pencil since each row scaling is positive
        pos=0
        for k in range(N):
            pivot=H[k][k];assert pivot
            pos+=int(pivot>0)
            if check and k<N-1: assert pivot<0
            for i in range(k+1,N):
                if not H[i][k]:continue
                a0,b0=abs(pivot),H[i][k]*(1 if pivot>0 else -1)
                z=gcd(a0,b0);a0//=z;b0//=z
                row=[a0*H[i][j]-b0*H[k][j] for j in range(k+1,N)]
                z=gcd(*row)
                H[i][k+1:]=[u//z for u in row]
                H[i][k]=0
        return pos
    back=list(range(N))[::-1];forward=back[::-1]
    def bracket(j):
        lo=Q(0);hi=Q(4);assert tr<hi
        for _ in range(31):
            t=(lo+hi)/2
            if inertia(t,back)>=j:lo=t
            else:hi=t
        assert inertia(lo,forward)>=j and inertia(hi,forward)<j
        return lo,hi
    assert inertia(Q(0),back)==N
    L,H=bracket(1);P,R=bracket(2)
    assert L>R>P>0 and wedge>=L*P
    assert inertia(Q(1),back,True)==1
    # exact correction at threshold 1 via two independent orders
    def schur(order):
        h=[[g[i][j]-(diag[i] if i==j else 0) for j in order] for i in order]
        for k in range(N-1):
            assert h[k][k]<0
            for i in range(k+1,N):
                for j in range(i,N):
                    h[i][j]-=h[i][k]*h[k][j]/h[k][k]
                    h[j][i]=h[i][j]
        return h[-1][-1]
    z=schur(back);assert z==schur(forward[1:]+[0]) and z>0
    # lost temporal eigenvalues computed before spatial multiplication
    def omitted(i,j,k):
        if max(i,j,k)<=d:return Q(0)
        return b[i]**3*b[j]**3*b[k]
    tail=max(omitted(i,j,k) for i in range(l+1) for j in range(l+1) for k in range(abs(i-j),min(l,i+j)+1,2)) if theta else b[d+1]**4
    assert all(v>=w for v,w in zip(b,b[1:]))
    loss=tail*(sum(pol)**(2 if theta else 1))
    err=(2*beta)**(l+1)/factorial(l+1)/(1-2*beta/(l+2))
    rho=1-(1-err)**(9 if theta else 5)
    lo=1-(R+loss)/L-rho
    hi=1-P/(H+loss)+rho
    assert lo>0
    print('geometry', 'adjacent' if theta else 'disconnected (one factor computed)', 'beta',beta,'d',d,'l',l,'rank',N if theta else N*N)
    print('one matrix lower/upper brackets', L,H,P,R)
    print('one matrix normalized exterior trace, vacuum Schur at 1, omitted-label loss, Taylor loss:',*[float(v) for v in (wedge,z,loss,rho)])
    print('gap enclosure billionths:',lo*10**9//1,-((-hi*10**9)//1),flush=True)
for beta,l in [(Q(1,2),13),(Q(1),17),(Q(2),22)]:
    for theta in [False,True]:trial(beta,3,l,theta)
