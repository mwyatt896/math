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
    edges=sum(bool(g[i][j]) for i in range(N) for j in range(i))
    def diameter(R):
        diameter=0
        for i in range(N):
            seen={i}
            for k in range(1,N+1):
                nxt=seen|{x for y in seen for x in range(N) if R[y][x]}
                if nxt==seen:break
                seen=nxt
                diameter=max(diameter,k)
            if len(seen)<N:return None
        return diameter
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
        for k in range(len(order)):
            pivot=H[k][k];assert pivot
            pos+=int(pivot>0)
            if check and k<N-1: assert pivot<0
            for i in range(k+1,len(order)):
                if not H[i][k]:continue
                a0,b0=abs(pivot),H[i][k]*(1 if pivot>0 else -1)
                z=gcd(a0,b0);a0//=z;b0//=z
                row=[a0*H[i][j]-b0*H[k][j] for j in range(k+1,len(order))]
                z=gcd(*row)
                H[i][k+1:]=[u//z for u in row]
                H[i][k]=0
        return pos
    back=list(range(N))[::-1];forward=back[::-1]
    from math import sqrt,isqrt
    def inc(q):
        scale=10**18
        return Q(isqrt(int(q*scale**2))+1,scale)
    R=[[inc(g[i][j]**2/(diag[i]*diag[j])) for j in range(N)] for i in range(N)]
    def dist(u,v):
        def labels(x):
            i,j,k=x
            return (i+k,j+k,i+j) if theta else (i,)
        return max(abs(u-v) for u,v in zip(labels(u),labels(v)))
    distances=[[dist(i,j) for j in triples] for i in triples]
    losses=[]
    for k in range(d+1):
        losses.append(max(sum(R[i][j] for j in range(N) if distances[i][j]>k) for i in range(N)))
    print('adjacent' if theta else 'single','beta',beta,'d l rank edges diameter',d,l,N,edges,diameter(g),'bandwidth at 0.001',next(k for k,v in enumerate(losses) if v<=Q(1,1000)))
    print('row losses',*[float(r) for r in losses],flush=True)
    if d>3:return
    def bracket(j,order):
        hi=Q(4);lo=Q(0)
        assert inertia(hi,order)==0
        for _ in range(20):
            m=(hi+lo)/2
            if inertia(m,order)>=j:lo=m
            else:hi=m
        return lo,hi
    lo,hi=bracket(1,back)
    x,y=bracket(2,back)
    b0,b1=bracket(1,back[:-1])
    assert lo>b1
    print('gap lower/upper millionths',int((1-y/lo)*10**6),1+int((1-x/hi)*10**6),'pivot lower millionths',int((1-b1/lo)*10**6))
    # Numerical diagnostic pivots only. The top root is replaced by its bracket midpoint.
    G=[[float(g[i][j])/sqrt(float(diag[i]*diag[j])) for j in range(N)] for i in range(N)]
    def pivots(order):
        lam=float((hi+lo)/2)
        S=[[float(i==j)-G[i][j]/lam for j in order] for i in order]
        W=[[float(i==j) for j in order] for i in order]
        values=[]
        for i in range(len(order)):
            values.append(S[i][i]/W[i][i])
            r=[S[i][j]/S[i][i] for j in range(len(order))]
            for j in range(i+1,len(order)):
                for k in range(i+1,len(order)):
                    W[j][k]+=r[j]*r[k]*W[i][i]-r[j]*W[i][k]-r[k]*W[j][i]
                    S[j][k]-=r[j]*r[k]*S[i][i]
        return min(values)
    print('min induced pivot midpoint diagnostic low/high',pivots(forward[1:]),pivots(back[:-1]))
for beta,l in [(Q(1),17),(Q(2),22),(Q(4),42)]:
    for theta in [False,True]:trial(beta,3,l,theta)
for d in (4,5,6):
    for theta in [False,True]:trial(Q(2),d,22,theta)
