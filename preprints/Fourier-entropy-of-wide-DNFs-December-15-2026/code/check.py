"""Reproduce finite examples and local identities. Run with Python 3.10+."""


def restriction_and_amplification():
    """Tests for the read/width bound. Counts and unnormalized Walsh identities
    are exact. Entropy and checks of asymptotic constants use floating point.
    The small formulas exercise identities, not the very large width threshold."""
    from math import log2, log, ceil, exp
    from random import Random
    from itertools import combinations
    rng=Random(305100)
    def transform(vals):
        row=list(vals)
        step=1
        while step<len(row):
            for j in range(0,len(row),step*2):
                for i in range(j,j+step):
                    row[i],row[i+step]=row[i]+row[i+step],row[i]-row[i+step]
            step*=2
        return row
    def ent(vals):
        n=len(vals)
        return -sum(a*a/(n*n)*log2(a*a/(n*n)) for a in transform(vals) if a)
    def verify(n,terms):
        """Represent a literal conjunction by a mask and target assignment."""
        N=1<<n
        bits=[1<<j for j in range(n)]
        first=[next((m for m,t in terms if x&m==t),None) for x in range(N)]
        vals=[1 if m is not None else -1 for m in first]
        L=max((m.bit_count() for m,t in terms),default=1)
        seen=set()
        total=pairs=0
        for x in range(N):
            piv=[i for i in bits if vals[x^i]!=vals[x]]
            total+=len(piv)**2
            if vals[x]==1:
                assert len(piv)<=L
                continue
            good=0
            for i,j in combinations(piv,2):
                if first[x^i]&j or first[x^j]&i:continue
                good+=1
                y=x^i^j
                assert vals[y]==1
                if first[y]&j:i,j=j,i
                assert first[y]&i and first[y^i]&j
                key=(y,i,j)
                assert key not in seen
                seen.add(key)
            assert good>=len(piv)*(len(piv)-1)//2-(L-1)*len(piv)
            pairs+=good
        assert pairs<=L*L*vals.count(1)
        assert total<=5*L*L*vals.count(1)
        assert total*N==sum(k.bit_count()**2*w*w for k,w in enumerate(transform(vals)))
        return vals
    for truth in range(256):
        verify(3,[(7,x) for x in range(8) if truth>>x&1])
    restrictions=0
    for rep in range(96):
        n=rng.randint(3,6)
        N=1<<n
        terms=[]
        for _ in range(rng.randint(1,9)):
            m=rng.randrange(1,N)
            terms.append((m,m&rng.randrange(N)))
        v=verify(n,terms)
        bits=[1<<j for j in range(n)]
        I=sum(v[x^i]!=v[x] for x in range(N) for i in bits)/N
        entropies=0
        for R in range(N):
            inside=[x for x in range(N) if x&R==x]
            outside=[x for x in range(N) if x&R==0]
            for x in outside:
                restrictions+=1
                y=[v[x|z] for z in inside]
                entropies+=ent(y)/len(outside)/N
                if max(y)==min(y):continue
                active=[(m&R,t&R) for m,t in terms if (x^t)&m&~R==0]
                groups=[]
                while active:
                    H=[active.pop()]
                    mask=H[0][0]
                    while True:
                        j=next((j for j,(m,t) in enumerate(active) if m&mask),None)
                        if j is None:break
                        H.append(active.pop(j))
                        mask|=H[-1][0]
                    groups.append((H,mask))
                failure=[u for u in inside if v[x|u]==-1]
                for H,mask in groups:
                    # Any deterministic class label works for the weighting
                    # identity. Use one arbitrary family to mimic bad components.
                    if mask.bit_count()%2==0:continue
                    uvals={u:any((u^t)&m==0 for m,t in H) for u in inside}
                    directions=[i for i in bits if i&mask]
                    count=sum(v[x|u|0]!=v[x|(u^i)] for u in failure for i in directions)
                    local=sum(uvals[u]!=uvals[u^i] for u in inside for i in directions)
                    assert 2*count*sum(not z for z in uvals.values())==local*len(failure)
        assert ent(v)<=2*entropies+4*I+1e-9
    block_cases=0
    for truth in range(1,15):
        g=[truth>>x&1 for x in range(4)]
        for t,k in [(1,3),(2,2),(3,2)]:
            B=4**t
            one=[all(g[(x>>(2*j))%4] for j in range(t)) for x in range(B)]
            big=[1 if any(one[(x//B**j)%B] for j in range(k)) else -1 for x in range(B**k)]
            base=transform(g)
            block=transform(one)
            for m,a in enumerate(block):
                b=1
                for j in range(t):b*=base[m>>(2*j)&3]
                assert a==b
            masses=[0]*B
            for u,a in enumerate(transform(big)):
                if u==0:continue
                while u%B==0:u//=B
                masses[u%B]+=a*a
            denominator=sum(a*a for a in block[1:])
            assert all(masses[j]*denominator==block[j]**2*sum(masses) for j in range(1,B))
            block_cases+=1
    # Verify the worst-case numerical inequalities by logarithms to avoid underflow.
    for z in (1,2,3,5,10,50,100,500,1000):
        for k in range(20,48):
            w=(1<<k)*z
            v=z+log2(w)
            L=ceil(128*v)
            assert v<=w/16384 and L<=w/64
            assert w/36>=40*v*log(2) and L*log(5/4)>=40*v*log(2)
            assert 3*log2(w)+12*z<=w/2
    print('Wide DNF: 256 truth tables, 96 signed formulas, restrictions, product decompositions',
          restrictions,block_cases)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Disable Python optimization so assertions run.")
    restriction_and_amplification()
    import layers
    layers.check()
