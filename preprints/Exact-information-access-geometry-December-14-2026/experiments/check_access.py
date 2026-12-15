#!/usr/bin/env python3
"""Independent small-instance checks of exact acquisition frontiers."""
from functools import lru_cache
from itertools import combinations
import json, random
from pathlib import Path

def rank(vs):
    piv={}
    for v in vs:
        while v:
            i=v.bit_length()-1
            if i in piv:v^=piv[i]
            else:piv[i]=v;break
    return len(piv)

def spaces(n):
    out={frozenset([0])}; level=out.copy()
    for _ in range(n):
        nxt=set()
        for U in level:
            for a in range(1,1<<n):
                if a not in U:nxt.add(U|frozenset(a^u for u in U))
        out.update(nxt); level=nxt
    return sorted(out,key=lambda U:(len(U),tuple(sorted(U))))

def mask(S):return sum(1<<i for i in S)
def parity(a):return a.bit_count()%2

def run():
    rng=random.Random(20261214); frontiers=weighted=one_read=isotropy=0
    for n in range(1,5):
        Q=1<<n; subs=spaces(n)
        cuts=[mask(x for x in range(Q) if parity(x&a)) for a in range(1,Q)]
        mons=[0]+[1<<i for i in range(n)]+[(1<<i)|(1<<j) for i,j in combinations(range(n),2)]
        coeffs=list(range(1<<len(mons))) if n<=3 else rng.sample(range(1<<len(mons)),36)
        for c in coeffs:
            f=[sum(((c>>i)&1) for i,m in enumerate(mons) if x&m==m)%2 for x in range(Q)]
            ones=mask(i for i in range(Q) if f[i]); rows=[sum((f[(1<<i)^(1<<j)]^f[1<<i]^f[1<<j]^f[0])<<j for j in range(n)) for i in range(n)]
            r=rank(rows); delta=int(any(f[x]!=f[0] for x in range(Q) if all(not parity(x&a) for a in rows)))
            @lru_cache(None)
            def depth(F):
                if F&ones==0 or F&ones==F:return 0
                return min(1+max(depth(F&cut),depth(F&~cut)) for cut in cuts if F&cut and F&~cut)
            best=[n+1]*(n+1)
            for U in subs:
                s=n-(len(U).bit_length()-1)
                cosets={mask(x^u for u in U) for x in range(Q)}
                best[s]=min(best[s],max(depth(F) for F in cosets))
            expected=[0 if s>=r+delta else max(1,r//2-s+1) for s in range(n+1)]
            assert best==expected,(n,c,best,expected)
            frontiers+=n+1
        for _ in range(60):
            W=rng.choice(subs); a=rng.randrange(Q); cost=[rng.randrange(0,10) for i in range(n)]
            def wt(v):return sum(cost[i] for i in range(n) if v>>i&1)
            direct=min(wt(a^w) for w in W)
            annih=[x for x in range(Q) if all(not parity(x&w) for w in W)]
            lower=min(wt(I) for I in range(Q) if all(not parity(a&x) for x in annih if not (x&I)))
            assert direct==lower;weighted+=1
        for _ in range(30):
            forms=[]
            for j in range(3):
                rows=[0]*n
                for i,k in combinations(range(n),2):
                    if rng.randrange(2): rows[i]^=1<<k;rows[k]^=1<<i
                forms.append(rows)
            def bil(rows,x,y):return sum(parity(rows[i]&y) for i in range(n) if x>>i&1)%2
            kbest=min(n-len(U).bit_length()+1 for U in subs if all(not bil(B,x,y) for B in forms for x in U for y in U))
            def search(V,k):
                if all(not bil(B,x,y) for B in forms for x in V for y in V):return True
                if not k:return False
                B=next(B for B in forms if any(bil(B,x,y) for x in V for y in V))
                return any(search(frozenset(y for y in V if not bil(B,x,y)),k-1) for x in V if any(bil(B,x,y) for y in V))
            for k in range(n+1):assert search(frozenset(range(Q)),k)==(k>=kbest);isotropy+=1
    for n in range(1,25):
        t=(n+1).bit_length()-1; cols=list(range(1,1<<t))+[0]*(n-(1<<t)+1)
        for a in (range(1<<n) if n<=8 else [rng.randrange(1<<n) for _ in range(60)]):
            syn=0
            for j,h in enumerate(cols):
                if a>>j&1:syn^=h
            assert syn==0 or syn in cols;one_read+=1
    result=dict(quadratic_frontier_comparisons=frontiers,weighted_zero_transcript_comparisons=weighted,one_read_syndrome_checks=one_read,isotropic_codimension_decisions=isotropy,scope='Finite checks; not a proof of asymptotic claims.')
    print(json.dumps(result,indent=2));Path(__file__).with_name('review_checks.json').write_text(json.dumps(result,indent=2)+'\n')
if __name__=='__main__':run()
