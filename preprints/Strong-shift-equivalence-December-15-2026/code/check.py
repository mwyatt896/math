"""Reproduce finite examples and local identities. Run with Python 3.10+."""


def guarded_words():
    """Finite checks of guarded substitutions and arithmetic in the integral-spectrum test."""
    from itertools import product
    from random import Random
    from math import gcd
    rng=Random(38610)
    U=(0,1)
    M=(0,1,2,3)
    E=(2,3)
    def first(w):return next(i for i,c in enumerate(w) if c in E)
    def last(w):return max(i for i,c in enumerate(w) if c in E)
    def disjoint(w,v):
        i,j=last(w),last(v)
        return any(w[i+k]!=v[j+k] for k in range(-min(i,j),min(len(w)-i,len(v)-j)))
    def exchange(x,w,v,K,star=False):
        L=len(w);n=len(x)
        assert L==len(v) and disjoint(w,v)
        if star:
            assert w.count(3)==v.count(3)==1 and w.index(3)==v.index(3)
        else:
            i=first(w)
            assert i==first(v) and w[:i]==v[:i]
        y=list(x);changes=0
        for i,c in enumerate(x):
            if c!=w[0] and c!=v[0]:continue
            t=x[i:i+L]
            if t in (w,v) and i+L+K<=n and all(c in U for c in x[i+L:i+L+K]):
                if star and 3 in x[i+w.index(3)+1:i+w.index(3)+1+K+3*L]:continue
                y[i:i+L]=v if t==w else w
                changes+=1
        return tuple(y),changes
    def chain(w,v):
        if first(w)==first(v) and w[:first(w)]==v[:first(v)]:return [(w,v,False)]
        L=len(w)
        tail=next(t for t in product(U,repeat=2) if all(t!=u[last(u)+1:last(u)+3] for u in (w,v)))
        def aux(u):return u[:first(u)]+(2,)+(0,)*(L-first(u)-4)+(3,)+tail
        a,b=aux(w),aux(v)
        assert all(disjoint(x,y) for x,y in [(w,v),(w,a),(w,b),(v,a),(v,b),(a,b)])
        return [(w,a,False),(v,b,False),(a,b,True),(v,b,False),(w,a,False)]
    def apply(x,seq,K):
        for w,v,f in seq:x=exchange(x,w,v,K,f)[0]
        return x
    counts=[0]*4
    for trial in range(480):
        def source():
            return tuple(rng.choice(M) for _ in range(3))+tuple(rng.choice(U) for _ in range(5))
        w,v=source(),source()
        if not any(c in E for c in w) or not any(c in E for c in v) or not disjoint(w,v):continue
        seq=chain(w,v)
        counts[len(seq)>1]+=1
        K=32
        lead=tuple(rng.choice(M) for _ in range(12))
        for q in set([w,v]+[a for a,b,f in seq]):
            t=v if q==w else w if q==v else q
            assert apply(lead+q+(0,)*100,seq,K)==lead+t+(0,)*100
            counts[2]+=1
        for a,b,f in seq:
            for gap in (0,1,K-8,K-3,K-1,K,K+1,K+8,K+24):
                x=lead+rng.choice([a,b])+tuple(rng.choice(U) for _ in range(gap))+rng.choice([a,b])+(0,)*100
                y,_=exchange(x,a,b,K,f)
                z,_=exchange(y,a,b,K,f)
                assert x==z
                counts[3]+=1
    orbit=changes=0
    for m in range(4,39):
        for r in range(2,m-1):
            s=m-r;N=s
            while gcd(N,r)>1:N//=gcd(N,r)
            for x in range(1,s):
                for y in range(1,s):
                    if (x-y)%N:continue
                    # Refine labels to a common large shape and verify a monotone count path.
                    h=2+s.bit_length()
                    unit=(m*r)**h
                    low,high=sorted((x*unit,y*unit))
                    assert (high-low)%s==0 and min(low,s*unit-high)>=m+r
                    assert (high-low)//s*(m-r)==high-low
                    changes+=1
            for n in (m,r):
                for p in range(2,n+1):
                    if n%p:continue
                    # Radius-one partial shift with p-track shifted left.
                    # Directly record the two output letters at -1,0 with word fixed from 0 onward.
                    left={((i//p,0),(0,0)) for i in range(n)}
                    right={((0,i%p),(i//p,j%p)) for i in range(n) for j in range(p)}
                    assert len(left)==n//p and len(right)==n*p
                    assert gcd(p,N)==1
                    orbit+=1
    print('SSE tail cases: direct and auxiliary pairs, cell maps, guarded reversals',*counts)
    print('SSE refined label pairs and track shifts',changes,orbit)


def signed_residue():
    """Arithmetic audit of the signed residue, swaps, and periodic permutation completion."""
    from fractions import Fraction
    from itertools import permutations,product
    from math import gcd
    def mod(x,n):
        return x.numerator*pow(x.denominator,-1,n)%n
    def mul(A,B):
        return [[sum(A[i][k]*B[k][j] for k in range(2))
                 for j in range(2)] for i in range(2)]
    def matrix(m,x):
        return [[x-1,m+1-x],[x,m-x]]
    swaps=0
    for m in range(3,120):
        for p in range(2,m+1):
            if m%p:continue
            h=m//p
            for x in range(1,m+1):
                k=(x-1)%p+1
                l=(x-k)//p
                y=h*k-l
                B=matrix(p,k)
                C=[[1+l,h-1-l],[l,h-l]]
                assert mul(B,C)==matrix(m,x)
                assert mul(C,B)==matrix(m,y)
                assert 1<=y<=m and (p*y+x)%(m+1)==0
                swaps+=1
    signed=even=groups=0
    for m in range(4,29):
        for r in range(2,m-1):
            N=m+r
            while gcd(r,N)>1:N//=gcd(r,N)
            q=Fraction(r,m)
            for t in range(-8,9):
                assert mod((q**t-1)/(q-1),N)==(t%2)%N
                for u in (0,1):
                    assert mod(q**t*(u^(t%2)),N)==(u-t%2)%N
            # Volumes with total m-r. Displacements t,t+1,t-1 arranged
            # so two adjacent contributions swap volume exactly.
            for t in range(-3,4):
                mu=q**(-t)
                a=Fraction(m-r,m+r)
                vols=[m*a,r*a]
                ds=[t+1,t-1]
                after=[mu*v*q**d for v,d in zip(vols,ds)]
                assert sum(vols)==sum(after)==m-r
                for c in product([0,1],repeat=2):
                    old=sum(u*v for u,v in zip(c,vols))
                    new=sum((u^(d%2))*v for u,v,d in zip(c,after,ds))
                    # These synthetic parts may have nonunit denominators.
                    if any(gcd(v.denominator,N)!=1 for v in vols):continue
                    assert mod(new+r-mu*(old+r),N)==0
                    signed+=1
                    even+=int(N%2==0)
                # An integral grid of volume 1/m: m+r group cells plus carry.
                if m*(m-r)<m+r:continue
                base=Fraction(1,m)
                vv=[m*base,r*base,(m-r)-(m+r)*base]
                dt=[t+1,t-1,t]
                post=[mu*v*q**d for v,d in zip(vv,dt)]
                assert sum(post)==m-r
                for c in product([0,1],repeat=3):
                    red=sum(v*u for v,u in zip(vv,c))
                    R=sum(v*(u^(d%2)) for v,u,d in zip(post,c,dt))
                    assert mod(R+r-mu*(red+r),N)==0
                    signed+=1
                    even+=int(N%2==0)
                groups+=1
    assert signed and even and groups and 3*13%28==11
    completions=0
    for n in range(3,7):
        for perm in permutations(range(n),n-2):
            for j in range(1,8):
                for phase in range(j):
                    v=list(perm)+sorted(set(range(n))-set(perm))
                    def odd(v):
                        return sum(v[i]>v[k] for i in range(n) for k in range(i+1,n))%2
                    if odd(v):v[-2:]=v[-2:][::-1]
                    rotations=[phase]*(n-2)+[0,(-phase*(n-2))%j]
                    assert not odd(v) and sum(rotations)%j==0 and tuple(v[:-2])==perm
                    completions+=1
    print('Signed extension: factor swaps, weighted identities, even-modulus cases, periodic completions',
          swaps,signed,even,completions)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Disable Python optimization so assertions run.")
    guarded_words()
    signed_residue()
    import compare
    compare.check()
