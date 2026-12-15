"""Reproduce finite examples and local identities. Run with Python 3.10+."""


def small_graphs():
    """Finite tests of the two-edge deletion theorem, with no external dependencies."""
    from itertools import combinations, product
    # For each support, the omitted edges of the complete graph are deleted.
    # Every flow on a subgraph occurs this way, by extension by zero.
    def complete(n):
        return list(combinations(range(n),2))
    def three(n,edges):
        # Systematic coordinates on chords to a star at n-1.
        chord=[(i,u,v) for i,(u,v) in enumerate(edges) if v!=n-1]
        spokes=[(i,u) for i,(u,v) in enumerate(edges) if v==n-1]
        seen=set()
        for labels in product((-1,0,1),repeat=len(chord)):
            div=[0]*n
            mask=0
            for (i,u,v),f in zip(chord,labels):
                div[u]+=f
                div[v]-=f
                if f: mask|=1<<i
            for i,u in spokes:
                if div[u]%3: mask|=1<<i
            seen.add(mask)
        return seen
    def four(n,edges):
        # Binary flows are the even subgraphs, and pairs produce all four-flows.
        even=[]
        ends=[(1<<u)|(1<<v) for u,v in edges]
        odd=[0]*(1<<len(edges))
        for m in range(1<<len(edges)):
            if m: odd[m]=odd[m&(m-1)]^ends[(m&-m).bit_length()-1]
            if not odd[m]: even.append(m)
        return {u|v for i,u in enumerate(even) for v in even[:i+1]}
    def bridges(n,edges):
        return [sum(1<<i for i,(u,v) in enumerate(edges)
                    if ((s>>u)^(s>>v))&1) for s in range(1,1<<(n-1))]
    def admissible(m,cuts):
        # Components are allowed, exactly one crossing edge means a bridge.
        return all((m&c).bit_count()!=1 for c in cuts)
    stats=[]
    for n in range(2,7):
        edges=complete(n)
        mm=1<<len(edges)
        three_set=three(n,edges)
        possibilities=set(three_set)
        for _ in range(2):
            possibilities|={m|(1<<i) for m in possibilities for i in range(len(edges))}
        four_set=four(n,edges)
        cuts=bridges(n,edges)
        admiss={m for m in possibilities if admissible(m,cuts)}
        assert admiss<=four_set
        stats.append((n,len(three_set),len(admiss),len(admiss-three_set)))
    # All simple labelled graphs on <=6 vertices, and a sharp witness on ten.
    P=[(i,(i+1)%8) for i in range(8)]+[(0,4),(2,6),(1,8),(5,8),(3,9),(7,9),(8,9)]
    full=(1<<15)-1
    assert admissible(full,bridges(10,P))
    assert full not in four(10,P)
    def possible3(edges):
        # A directed modulo-three orientation requires degree-three vertices
        # to be all sources or all sinks and degree-two vertices to be balanced.
        for signs in product((-1,1),repeat=len(edges)):
            div=[0]*10
            for (u,v),f in zip(edges,signs):
                div[u]+=f
                div[v]-=f
            if all(d%3==0 for d in div):
                return [(u,v) if f==1 else (v,u) for (u,v),f in zip(edges,signs)]
        return None
    assert possible3(P) is None
    assert all(possible3(P[:i]+P[i+1:]) is None for i in range(len(P)))
    H=P[:8]+P[10:]
    D=possible3(H)
    assert D
    pairs={(0,2),(0,6),(4,2),(4,6)}
    found={}
    for s in range(1,1023):
        def active(i):return (s>>i)&1
        out=sum(active(a)>active(b) for a,b in D)
        inn=sum(active(a)<active(b) for a,b in D)
        if (out,inn)!=(3,0):continue
        for x,y in pairs:
            if active(x) and active(y) and not active(x^4) and not active(y^4):
                found[(x,y)]=s
    assert set(found)==pairs
    for x in (0,2,4,6):
        sources=[s for pair,s in found.items() if x in pair]
        sinks=[s^1023 for pair,s in found.items() if x not in pair]
        assert (sources[0]&sources[1]).bit_count()==2
        assert (sinks[0]&sinks[1]).bit_count()==2
    perfect=0
    for M in combinations(P,5):
        if len(set(v for edge in M for v in edge))<10:continue
        perfect+=1
        unseen=set(range(10))
        cycles=[]
        while unseen:
            active={unseen.pop()}
            count=0
            while active:
                v=active.pop()
                count+=1
                for edge in P:
                    if edge in M or v not in edge:continue
                    w=sum(edge)-v
                    if w in unseen:
                        unseen.remove(w)
                        active.add(w)
            cycles.append(count)
        assert cycles==[5,5]
    assert perfect==6
    # Test both reductions at every conserved boundary vector, including zeros.
    boundary=0
    for z in product(range(3),repeat=4):
        if sum(z)%3: continue
        t=(z[0]+z[1])%3
        if t:
            assert (z[2]+z[3]+t)%3==0
        else:
            assert (z[2]+z[3])%3==0
            assert sum(u==0 for u in [z[0],z[2]])<=sum(u==0 for u in z)
        boundary+=1
    print('Flow: (vertices, 3-flow supports, tested graphs, needing a deletion)',stats)
    print('Flow: Petersen matching complements, source pairs, four-cut vectors',perfect,len(found),boundary)
    # Least source shores. No triple may induce just one labelled pair.
    pairs4=complete(4)
    triangles=[sum(1<<j for j,e in enumerate(pairs4) if x not in e)
               for x in range(4)]
    allowed={s for s in range(64) if all((s&t).bit_count()!=1 for t in triangles)}
    assert len(allowed)==15
    stars=[63^t for t in triangles]
    for a in stars:
        assert a in allowed
        assert {s for s in allowed if s&a==s}=={0,a}
        assert min((s^a).bit_count() for s in allowed if s!=a and s&a==a)==2
        assert all(a&b not in (a,b) for b in stars if a!=b)
    assert min(2*i+3*o for i,o in product(range(7),repeat=2)
               if i+o and (i-o)%3==0)==5
    # Check the orientation lemma independently on all simple F with four
    # odd vertices in one component, up to five vertices.
    orient_checks=0
    for n in (4,5):
        E=complete(n)
        for bits in range(1<<len(E)):
            F=[e for j,e in enumerate(E) if bits>>j&1]
            T={v for v in range(n) if sum(v in e for e in F)%2}
            if len(T)!=4:continue
            reached={min(T)}
            for _ in range(n):
                for u,v in F:
                    if u in reached or v in reached:reached.update([u,v])
            if not T<=reached:continue
            requirements={tuple(1 if v in A else -1 if v in T else 0
                                for v in range(n)) for A in combinations(T,2)}
            for signs in product((-1,1),repeat=len(F)):
                div=[0]*n
                for (u,v),f in zip(F,signs):
                    div[u]+=f
                    div[v]-=f
                requirements.discard(tuple(div))
                if not requirements:break
            assert not requirements
            orient_checks+=6
    # Three terminals can be shattered on three length-two parallel paths.
    theta=[(0,j) for j in (1,2,3)]+[(j,4) for j in (1,2,3)]
    for subset in range(8):
        shore={0}|{j for j in (1,2,3) if subset>>(j-1)&1}
        assert sum(u in shore and v not in shore for u,v in theta)==3
        assert all(u in shore or v not in shore for u,v in theta)
    print('Flow: possible labels, orientation demands, three-terminal traces',
          len(allowed),orient_checks,8)
    # All labels on the 3- and 4-cubes. Missing diagonal corners force
    # both remaining corners missing. Test the two half-cube estimates.
    for m in [3,4]:
        dims=[1<<j for j in range(m)]
        V=range(1<<m)
        halves=[sum(1<<x for x in V if bool(x&d)==b)
                for d in dims for b in (False,True)]
        rule=[((1<<x)|(1<<(x^u^v)),(1<<(x^u))|(1<<(x^v)))
              for u,v in combinations(dims,2) for x in V if not x&u]
        passed=0
        for label in range(1<<len(V)):
            if any(not label&a and label&b for a,b in rule):continue
            passed+=1
            for h in halves:
                if h==label:continue
                if h&label==label:assert not label
                if h&label==h:assert (label^h).bit_count()>=1<<(m-2)
        print('Flow: cube dimension, labels, admitted',m,1<<len(V),passed)
    for m in range(3,21):
        w=3*(m-1)
        assert (1<<(m-2))*(12*m-9)>(1<<m)*w
        for p,q in product(range(3*m+3),repeat=2):
            if (p-q)%3 or p+q<3*m-6:continue
            if min(p,q)==0 and p+q==3*m-6:continue
            a,b=(2*p+q)//3,(p+2*q)//3
            assert 3*(3*b-a)==p+5*q
            if q:assert p+5*q>=3*m
            else:assert p>=w
            assert q+2*p>=6


def ring_signatures():
    """Check all small boundary signatures used in the path-plus-edge proof."""
    from itertools import permutations,product
    from collections import defaultdict
    colors=(1,2,3)
    def canonical(t):
        seen={}
        return ''.join(seen.setdefault(x,chr(65+len(seen))) for x in t)
    # Enumerate proper edge assignments on the octagon first. Infer each
    # external label, including the two ends of the common chord.
    patterns=defaultdict(set)
    for ring in product(colors,repeat=8):
        v=[ring[i-1]^ring[i] for i in range(8)]
        if all(v) and v[2]==v[6]:
            patterns[tuple(v[1::2])].add((v[0],v[4]))
    rows={'AAAA':['AA'],'ABAB':['AA','BB'],'AABB':[],'ABBA':[],
          'BABB':['BA'],'ABBB':['AB'],'AAAB':['BA'],'AABA':['AB'],
          'CABB':['CA','AC'],'ACBB':['CA','AC'],
          'AACB':['BC','CB'],'AABC':['BC','CB']}
    for assignment in permutations(colors):
        def word(w):return tuple(assignment[ord(c)-65] for c in w)
        for k,results in rows.items():
            assert patterns[word(k)]=={word(w) for w in results}
    for tips in product(colors,repeat=4):
        if tips[0]^tips[1]^tips[2]^tips[3]:continue
        bad=canonical(tips) in ('AABB','ABBA')
        assert bool(patterns[tips])!=bad
        if bad:
            assert len(set(tips))==2
            for j in range(1,4):
                v=list(tips)
                v[0]^=next(iter(set(colors)-set(tips)))
                v[j]^=tips[0]^v[0]
                assert bool(patterns[tuple(v)])==(j!=2)
    # Enumerate exterior edge colors with exact backtracking, independent
    # of the five-free-edge construction in the report.
    sets=[]
    for n in (1,2):
        edges=[(0,1),(0,7),(3,4),(4,5),(5,6),(6,7),
               (1,8),(5,8),(3,7+n),(7,7+n)]+([(8,9)] if n==2 else [])
        ports=(1,3,6,0,4)
        left=[0]*10
        parity=[0]*10
        seen=set()
        for i,j in edges:
            left[i]+=1
            left[j]+=1
        def search(k):
            if k==len(edges):
                seen.add(tuple(parity[t] for t in ports))
                return
            i,j=edges[k]
            left[i]-=1
            left[j]-=1
            for x in colors:
                parity[i]^=x
                parity[j]^=x
                if all(left[w] or bool(parity[w])==(w in ports) for w in (i,j)):
                    search(k+1)
                parity[i]^=x
                parity[j]^=x
            left[i]+=1
            left[j]+=1
        search(0)
        for v in product(colors,repeat=5):
            p,q,d,a,b=v
            assert (v in seen)==((p^q^d^a^b)==0 and (n==1 or a!=b))
        expected={'AAABC','AABAC','AABCA','ABAAC','ABACA','ABBBC','ABBCB'}
        if n==1:expected.update({'ABCAA','ABCBB','ABCCC'})
        assert set(map(canonical,seen))==expected
        sets.append(len(seen))
    # Exhaust the star-class label count at the path's middle vertex.
    cols=(5,10)
    cases=0
    for pred_a,pred_b,succ_a,succ_b in product((7,11),(13,14),(1,2),(4,8)):
        for c in cols:
            r=sum(x&c==c for x in (pred_a,pred_b))
            s=sum(x&c==x for x in (succ_a,succ_b))
            if not r or not s:continue
            for i,o in product(range(5),repeat=2):
                if i+o and 3*r-i+o==3*s-o+i==3 and i<=2*r and o<=2*s:
                    assert r==s==1 and i==o and i in (1,2)
                    cases+=1
    print('Path and edge: ring words, five-tip signatures, class counts',len(rows)*6,sets,cases)


def matching_cuts():
    """Checks for the three-edge matching argument. No external dependencies."""
    from itertools import product, combinations
    # p+5q is divisible by 3. Every failure must be one of these four types.
    fail={(p,q,d) for p,q,d in product(range(10),range(10),range(4))
          if p+q and (p-q)%3==0 and 3*d>p+5*q}
    assert fail=={(3,0,2),(1,1,3),(3,0,3),(6,0,3)}
    # Close relations: select up to one on each of the three variable pairs.
    I=list(combinations(range(3),2))
    bits=list(product((0,1),repeat=3))
    close=0
    for links in product([None]+list(product((0,1),repeat=2)),repeat=3):
        slots=[j for j,L in enumerate(links) if L is not None]
        if not slots:continue
        def equal(j,b):
            i,k=I[j]
            u,v=links[j]
            return (b[i]^u)==(b[k]^v)
        if len(slots)<3:
            assert any(not any(equal(j,b) for j in slots) for b in bits)
            close+=1
        else:
            for leave,avoid in product(slots,(0,1)):
                assert any(not any(equal(j,b) for j in slots if j!=leave)
                           and (not equal(leave,b) or (b[I[leave][0]]^links[leave][0])!=avoid)
                           for b in bits)
                close+=1
    # One representative from each complementary pair of triples.
    classes=[(b,tuple(1-i for i in b)) for b in bits if b[0]==0]
    assignments=0
    for group in product(*classes):
        for i,j in I:
            left=[b for b in group if b[i]==b[j]]
            right=[b for b in group if b[i]!=b[j]]
            assert len(left)==len(right)==2
            assert all((a[i]!=b[i])+(a[j]!=b[j])==1 for a,b in product(left,right))
        for directions in product((0,1),repeat=4):
            assert any(directions[u]==directions[v] and
                       0<sum(a!=b for a,b in zip(group[u],group[v]))<3
                       for u,v in combinations(range(4),2))
            assignments+=1
    # All labelled seven-vertex trees with 0,1,2 as terminals,
    # generated by Pruefer words. A directed cut requires nonterminal
    # vertices with an external edge to form an independent set.
    trees=full=0
    for w in product(range(7),repeat=5):
        pool=set(range(7))
        adj=[[] for _ in pool]
        def link(i,j):
            adj[i].append(j)
            adj[j].append(i)
        for j,v in enumerate(w):
            u=min(pool-set(w[j:]))
            pool.remove(u)
            link(u,v)
        link(*pool)
        trees+=1
        if any(len(row)>3-(i<3) for i,row in enumerate(adj)):continue
        U={i for i in range(3,7) if len(adj[i])<3}
        if any(U.intersection(adj[i]) for i in U):continue
        ds=[]
        for i in range(2):
            todo=[i]
            d={i:0}
            for x in todo:
                for y in adj[x]:
                    if y not in d:
                        d[y]=d[x]+1
                        todo.append(y)
            ds.extend(d[j] for j in range(i+1,3))
        assert max(ds)<=5 and sum(ds)<=12
        if sum(ds)==12:
            assert ds==[4,4,4] and all(len(adj[j])==1 for j in range(3))
            full+=1
    assert trees==7**5 and full==24
    print('Flow matching: cut types, close relations, signed representatives, trees, equality trees',
          len(fail),close,assignments,trees,full)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Disable Python optimization so assertions run.")
    small_graphs()
    ring_signatures()
    matching_cuts()
    from pathlib import Path
    from tables import verify_flow_tables
    verify_flow_tables(Path(__file__).resolve().parents[1] / "main.tex")
