"""Reproduce finite examples and local identities. Run with Python 3.10+."""


def dual_and_derivatives():
    """The exact tests check local algebra, not all SDP inputs."""
    from fractions import Fraction as F
    from itertools import product
    from random import Random
    rng=Random(18310)
    # Projection of [[a,b],[b,c]] on (a,b). At b=1, min a with
    # trace cap T=t+1/t is 1/t. The multiplier for trace is 1/(t²-1).
    count=0
    for t in range(2,50):
        cap=t+F(1,t)
        mu=F(1,t*t-1)
        nu=-2*t*mu
        a,b,c=1+mu,nu/2,mu
        assert a>0 and c>0 and a*c==b*b
        assert a/t+2*b+c*t==0
        assert -nu-cap*mu==F(1,t)
        for x,z in product(range(1,6),repeat=2):
            assert a*x*x+2*b*x*z+c*z*z>=0
            count+=1
    # Exact barrier directional derivative for positive definite two by two.
    tests=0
    for _ in range(256):
        a,b,c,d=[rng.randint(-8,8) for _ in range(4)]
        x,y,z=1+a*a+b*b,a*c+b*d,1+c*c+d*d
        u,v=rng.randint(-8,8),rng.randint(-8,8)
        eps=F(1,rng.randint(2,128))
        p,q,r=u*u+eps,u*v,v*v+eps
        det=x*z-y*y
        assert det>0 and p*r-q*q>0
        deriv=-eps*(z*(p-x)-2*y*(q-y)+x*(r-z))/det
        assert deriv<=2*eps
        tests+=1
    # Greedy compression, one hidden exceptional direction in each family.
    def reduce_rows(A):
        m=[list(map(F,row)) for row in A]
        pivots=[]
        for j in range(len(m[0])):
            r=len(pivots)
            i=next((i for i in range(r,len(m)) if m[i][j]),None)
            if i is None:continue
            m[r],m[i]=m[i],m[r]
            m[r]=[x/m[r][j] for x in m[r]]
            for i in range(len(m)):
                if i!=r and m[i][j]:
                    m[i]=[x-m[i][j]*y for x,y in zip(m[i],m[r])]
            pivots.append(j)
        free=[j for j in range(len(m[0])) if j not in pivots]
        K=[]
        for j in free:
            v=[F(int(j==i)) for i in range(len(m[0]))]
            for r,i in enumerate(pivots):v[i]=-m[r][j]
            K.append(v)
        return len(pivots),K
    def matrix_sum(coeff,basis,n):
        return [[sum(t*M[i][j] for t,M in zip(coeff,basis)) for j in range(n)] for i in range(n)]
    done=0
    for n in range(5,9):
        for trial in range(6):
            # Variable matrices consist of arrows plus multiples of identity.
            u=[rng.randint(-4,4) for _ in range(n)]
            if not any(u):u[0]=1
            basis=[]
            for k in range(5):
                v=[rng.randint(-5,5) for _ in range(n)]
                basis.append([[u[i]*v[j]+u[j]*v[i]+(k+1)*int(i==j) for j in range(n)] for i in range(n)])
            from itertools import combinations
            B=basis[0]
            assert reduce_rows(B)[0]>=n-2
            I=next(I for r in (3,4) for I in combinations(range(n),r)
                   if reduce_rows([[B[i][j] for j in I] for i in I])[0]==r)
            restrictions=[[M[i][j] for M in basis] for i in I for j in I]
            _,K=reduce_rows(restrictions)
            assert all(sum((k+1)*x for k,x in enumerate(w))==0 for w in K)
            reduced=[matrix_sum(w,basis,n) for w in K]
            P=[[0]*n for _ in range(n)]
            while True:
                h,U=reduce_rows(P)
                Q=next((Q for M in reduced for t in range(1,n+2)
                        for Q in [matrix_sum([1,t],[P,M],n)] if reduce_rows(Q)[0]>h),None)
                if Q is None:break
                P=Q
            assert h<=2
            for M in reduced:
                for u1,u2 in product(U,repeat=2):
                    assert sum(u1[i]*M[i][j]*u2[j] for i in range(n) for j in range(n))==0
            done+=1
    print('Measured SDP: dual inequalities, barrier derivatives, hidden directions',count,tests,done)


def bordered_systems():
    """Exact checks for the low-dimensional Hessian-span feasibility argument."""
    from fractions import Fraction as F
    from random import Random
    from itertools import product
    rng=Random(18309)
    def dot(a,b):
        return sum(x*y for x,y in zip(a,b))
    def tr(A):
        return list(zip(*A))
    def mm(A,B):
        return [[dot(x,y) for y in tr(B)] for x in A]
    def add(A,B,s=1):
        return [[a+s*b for a,b in zip(x,y)] for x,y in zip(A,B)]
    def rnd(n,m):
        return [[F(rng.randint(-4,4),rng.randint(1,5)) for _ in range(m)] for _ in range(n)]
    def diag(d):
        return [[v if i==j else F(0) for j in range(len(d))] for i,v in enumerate(d)]
    def pair(A,B):
        return sum(dot(x,y) for x,y in zip(A,B))
    def block(A,B,C,D):
        return [list(a)+list(b) for a,b in zip(A,B)]+[list(c)+list(d) for c,d in zip(C,D)]
    def rank(A):
        a=[list(map(F,row)) for row in A]
        r=0
        for j in range(len(a[0])):
            i=next((u for u in range(r,len(a)) if a[u][j]),None)
            if i is None:continue
            a[r],a[i]=a[i],a[r]
            a[r]=[x/a[r][j] for x in a[r]]
            for u in range(r+1,len(a)):
                a[u]=[x-a[u][j]*y for x,y in zip(a[u],a[r])]
            r+=1
        return r
    certificates=0
    for n in range(1,5):
        for m in range(1,7):
            for _ in range(4):
                B,E=rnd(m,n),rnd(m,n)
                Z=rnd(n,n)
                U=mm(Z,tr(Z))
                d=[F(rng.randint(1,9),rng.randint(1,7)) for _ in range(m)]
                D,T=diag(d),diag([1/x for x in d])
                C=mm(T,B)
                V=diag([F(1)]*n)+[[-x for x in row] for row in C]
                A=mm(tr(B),C)
                W=mm(mm(V,U),tr(V))
                M=block(A,tr(B),B,D)
                assert not any(any(row) for row in mm(M,W))
                A1=rnd(n,n)
                A1=add(A1,tr(A1))
                direction=block(A1,tr(E),E,diag([0]*m))
                derivative=add(add(mm(tr(E),C),mm(tr(C),E)),A1,-1)
                assert -pair(direction,W)==pair(U,derivative)
                assert pair(U,mm(tr(E),mm(T,E)))>=0
                certificates+=1
    # At the regularized optimum q_i=(eps²-x_i²)/2, x_i=eps.
    # Multipliers eps on the squared constraints give stationarity and
    # a nullity meeting the proposed s bound, including active LP rows.
    bordered=0
    for n in range(2,11):
        for s in range(1,n):
            for a in range(n-s+1):
                ep=F(1,11)
                T=diag([F(0)]*s+[ep]*(n-s))
                x=[ep]*s+[F(0)]*(n-s)
                A=diag([F(1)]*n)[s:s+a]
                K=block(T,tr(A),A,diag([0]*a)) if a else T
                assert len(K)-rank(K)==s
                assert all(dot(t,x+[F(0)]*a)==0 for t in K)
                assert rank([row[s:] for row in K[s:]])==len(K)-s
                bordered+=1
    # Work in Q(sqrt(2),sqrt(3)), using basis 1,sqrt(2),sqrt(3),sqrt(6).
    # Conjugate tuples compute the exact products used for interpolation.
    zero=(0,0,0,0)
    one=(1,0,0,0)
    def plus(x,y,t=1):
        return tuple(u+t*v for u,v in zip(x,y))
    def times(x,y):
        z=[0]*4
        for i in range(4):
            for j in range(4):
                z[i^j]+=x[i]*y[j]*(1,2,3,6)[i&j]
        return tuple(z)
    def images(x):
        a,b,c,d=x
        return [(a,i*b,j*c,i*j*d) for i,j in product((1,-1),repeat=2)]
    def mul(a,b):
        c=[zero]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                c[i+j]=plus(c[i+j],times(x,y))
        return c
    def eval_at(a,x):
        y=zero
        for c in a[::-1]:
            y=plus(times(y,x),c)
        return y
    def deriv(a):
        return [plus(zero,t,i) for i,t in enumerate(a) if i]
    def poly(a):
        p=[one]
        for x in images(a):
            p=mul(p,[plus(zero,x,-1),one])
        assert all(t[1:]==(0,0,0) for t in p)
        assert eval_at(p,a)==zero
        return p
    cases=0
    for _ in range(20):
        coords=[(0,1,0,0),(0,0,1,0)]+[tuple(rng.randint(-3,3) for _ in range(4)) for _ in range(3)]
        for t in range(81):
            a=eval_at(coords,(t,0,0,0))
            if len(set(images(a)))==4:break
        dx=eval_at(deriv(poly(a)),a)
        assert dx!=zero
        for b in coords:
            us=[u for u in range(21) if len(set(images(plus(a,b,u))))==4][:5]
            assert len(us)==5
            du=zero
            for u in us:
                L=[one]
                for v in us:
                    if u!=v:L=mul(L,[(F(-v,u-v),0,0,0),(F(1,u-v),0,0,0)])
                du=plus(du,times(L[1],eval_at(poly(plus(a,b,u)),a)))
            assert plus(du,times(dx,b))==zero
            cases+=1
    # Weak infeasibility, matrix [[0,1],[1,x]]. At fixed theta the
    # relaxed box allows x<=1+delta, so determinant max is delta(1+2delta)-theta².
    for h in range(1,41):
        theta=F(1,2**h)
        det=lambda d:d*(1+2*d)-theta**2
        assert det(theta**2/2)<0<det(theta**2)
    # Normalized feasible matrix [[x,theta],[theta,y]] with |x|,|y|<=1.
    # Maximizing -x/theta gives -theta, with unattained limit 0.
    # Maximizing y/theta gives 1/theta, unbounded as theta falls.
    for h in range(1,41):
        t=F(1,2**h)
        x,y=t*t,F(1)
        assert x*y==t*t and -x/t==-t and y/t==2**h
        assert all(x*y0<t*t for y0 in (F(-1),F(0),F(1,2),F(1)-t))
        assert all(x0*y<t*t for x0 in (F(0),x/2,x*(1-t)))
    print('Compressed SDP: Schur multipliers, bordered systems, algebraic coordinates, weak-discrepancy brackets, objective scales',certificates,bordered,cases,40,40)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Disable Python optimization so assertions run.")
    dual_and_derivatives()
    bordered_systems()
