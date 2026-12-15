"""Length-two subspace promise, including t > ceil(h/2).
Use the supplied ring arithmetic, but compute replies by direct image enumeration.
Checks both a mixed-characteristic and an equal-characteristic binary example.
"""
from collections import Counter
from itertools import combinations
from rings import Ring

if not __debug__:
    raise SystemExit("Enable assertions")


def plus(x, y):
    return tuple(a ^ b for a,b in zip(x,y))


def span(basis, zero):
    out={zero}
    for v in basis:
        out |= {plus(x,v) for x in out}
    return out


def run(kind,h,t):
    ring=Ring(kind,2,2,h)
    zero=ring.zero
    residue=lambda v: tuple(i%2 for i in v)
    V={residue(x) for x in ring.U}
    W=span(ring.E[:t],zero)
    illegal={ring.shift(v) for v in V-W}
    lines=[v for v in ring.directions() if residue(v) in W]
    # Enumerate all legal annihilators. Generators of a legal annihilator
    # have residues in W. Rejecting forbidden socle elements is monotone.
    gen=[(v,ring.span([v])) for v in lines]+[(ring.shift(v),ring.span([ring.shift(v)])) for v in W-{zero}]
    queue=[frozenset([zero])]
    seen=set(queue)
    for K in queue:
        for v,line in gen:
            if v in K:
                continue
            A=frozenset(ring.axpy(x,1,y) for x in K for y in line)
            if A.isdisjoint(illegal) and A not in seen:
                queue.append(A)
                seen.add(A)
    values=Counter()
    Ulist=set()
    for K in queue:
        D=[x for x in ring.U if all(ring.dot(x,y)==0 for y in K)]
        assert len(D)*len(K)==len(ring.U)
        queried=set()
        def query(v):
            assert v in lines
            queried.add(v)
            return len({ring.dot(v,x) for x in D})
        good=[]
        bad=[]
        for e in ring.E[:t]:
            for z in sorted(span(bad,zero)):
                u=plus(e,z)
                if query(u)<4:
                    good.append(u)
                    break
            else:
                bad.append(e)
        U=span(good,zero)
        assert U=={x for x in V if ring.shift(x) in K}
        Ulist.add(frozenset(U))
        generators=[ring.shift(x) for x in good]
        for v in sorted(U-{zero}):
            todo=set(V)
            while todo:
                z=min(todo)
                todo-= {plus(z,u) for u in U}
                x=ring.axpy(v,1,ring.shift(z))
                if query(x)==1:
                    generators.append(x)
        assert ring.span(generators)==K
        r=len(good)
        assert len(queried) <= (r+1)*(2**(t-r)-1)+(2**r-1)*2**(h-r)
        values[len(queried)]+=1
    # Brute-force the least number of negative lines separating each
    # possible U from *all* other subspaces of the same dimension.
    for U in Ulist:
        same=[T for T in Ulist if T!=U and len(T)==len(U)]
        r=len(U).bit_length()-1
        least=next(k for k in range(len(W)) if any(all(not T.isdisjoint(B) for T in same)
                   for B in combinations(W-U,k)))
        if r:
            assert least==(1+r)*(2**(t-r)-1)
        # Every lift class is necessary on the socle baseline.
        if r==0:
            continue
        base=frozenset(ring.shift(v) for v in U)
        alternatives=set()
        for v in lines:
            if residue(v) in U:
                J=ring.span(list(base)+[v])
                assert J in seen and len(J)==2*len(base)
                alternatives.add(J)
        sets=[J.intersection(lines) for J in alternatives]
        assert sum(map(len,sets))==len(set().union(*sets))
        assert len(sets)==(len(U)-1)*2**(h-r)
    bounds=[(r+1)*(2**(t-r)-1)+(2**r-1)*2**(h-r) for r in range(t+1)]
    assert max(values)==max(bounds)
    assert len(lines)==(2**t-1)*2**(h-1)
    print(kind,h,t,"kernels",len(queue),"adaptive",max(values),"fixed",len(lines),"rank bounds",bounds)


for kind in ("Z","T"):
    for h,t in ((3,2),(3,3),(4,3)):
        run(kind,h,t)
