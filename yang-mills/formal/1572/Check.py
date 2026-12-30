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
    def central(i,r):
        # Integral of u^i polynomial_weight(u) U_r(u) under Haar.
        return sum(z*Q(comb(j,(j-r)//2)-(comb(j,(j-r)//2-1) if j>r else 0),2**j)
                   for h,z in enumerate(pol) for j in (h+i,) if j>=r and (j-r)%2==0)
    @lru_cache(None)
    def weighted(t):
        i,j,k=t
        if not theta:return central(i,0)
        return sum(central(i,r)*central(j,r)*Q(comb(k,(k-r)//2)-(comb(k,(k-r)//2-1) if k>r else 0),2**k*(r+1))
                   for r in range(k%2,k+1,2))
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
    # New finite stationary calculations
    def mat(x):return [sum(y*v for y,v in zip(row,x)) for row in g]
    def pair(x,y):return sum(a*b*d for a,b,d in zip(x,y,diag))
    def step(x):return [u/d for u,d in zip(mat(x),diag)]
    def quality(x):
        y=step(x)
        q=pair(x,y)/pair(x,x)
        r=[z-q*w for z,w in zip(y,x)]
        return q,pair(r,r)/pair(x,x)
    tr=sum(g[i][i]/diag[i] for i in range(N))
    # one and two subspace residuals, then power iteration
    v=[Q(1)]+[Q(0)]*(N-1)
    R=10**45
    rows=[[int(z*R/c) for z in row] for row,c in zip(g,diag)]
    for it in range(31):
        if it in (0,1,30):
            q,r=quality(v)
            print('iter',it,'rayleigh',float(q),'squared offdiagonal norm',float(r))
        if it==30:break
        w=[sum(a*b for a,b in zip(row,v)) for row in rows]
        v=[Q(round(z*R/w[0]),R) for z in w]
    print("trace",float(tr));assert q>1 and tr-1<q
    def omitted(i,j,k):
        if max(i,j,k)<=d:return Q(0)
        return b[i]**3*b[j]**3*b[k]
    tail=max(omitted(i,j,k) for i in range(l+1) for j in range(l+1) for k in range(abs(i-j),min(l,i+j)+1,2)) if theta else b[d+1]**4
    assert all(z>=w for z,w in zip(b,b[1:]))
    sup=sum(pol)**(2 if theta else 1)
    loss=tail*sup
    err=(2*beta)**(l+1)/factorial(l+1)/(1-2*beta/(l+2))
    diff=loss+sup*((1-err)**(-9)-1)
    print('tail',float(tail),'sup',float(sup),'normerr',float(diff),flush=True)
    eps=Q(1,10**24)
    assert r<eps**2*(q-(tr-1))**2 # sin angle of state vs leading eigenvector
    a={}
    for coeff,p in zip(v,basis):
        for t,bv in p.items(): a[t]=a.get(t,0)+coeff*bv
    def moment(i,j):
        return dot(a,a,lambda t:weighted((t[0]+i,t[1]+j,t[2])))
    mass=moment(0,0)
    assert mass==q*pair(v,v)
    u=moment(1,0)/mass
    z=moment(2,0)/mass
    if theta:
        assert moment(1,0)==moment(0,1) and moment(2,0)==moment(0,2)
        cross=moment(1,1)/mass
    else:
        cross=u*u
    cov=cross-u*u
    # normalize by z and z-u² for raw and centered orthogonal projection leverage
    var=z-u*u
    assert var>Q(1,100)
    raw=cross/z; cc=cov/var
    print('beta',beta,'geometry',('adjacent' if theta else 'single + disconnected'),'rank',N)
    print('mean second cross covariance',*[float(x) for x in [u,z,cross,cov]])
    if theta: assert cov>100*eps and raw>cc>0
    else: assert cov==cc==0
    print('raw centered raw^2 centered^2',*[float(x) for x in [raw,cc,raw**2,cc**2]])
    # enclose raw, centered to absolute rounding unit 10^-12
    for k,x in [('raw',raw),('centered',cc)]:
        print(k,'in trillionths',int(((x-1000*eps)*10**12)//1),int(-((-(x+1000*eps)*10**12)//1)))
    gap=2*q-tr
    assert diff<gap
    e=4*(diff/(gap-diff)+eps)
    assert var>3*e
    ecor=6*e/(var-3*e)
    print('full ratio error',float(ecor))
    for k,x in [('raw',raw),('centered',cc)]:
        print('full',k,'in trillionths',int(((x-ecor)*10**12)//1),int(-((-(x+ecor)*10**12)//1)))
    print('verified',flush=True)
    return u,e,cc,ecor
for beta,d,l in [(Q(3),6,38),(Q(4),6,42)]:
    a,ae,_,_=trial(beta,d,l,False)
    b,be,cc,r=trial(beta,d,l,True)
    x=2*(b-a)
    y=2*(be+ae)
    assert cc-r>0 and x>y
    print("pressure derivative in trillionths",int(((x-y)*10**12)//1),int(-((-(x+y)*10**12)//1)),flush=True)
