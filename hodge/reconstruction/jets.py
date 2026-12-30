"""Finite phase certificates for the order-2, -3 and -4 simultaneous lifts.

All exponents are integer tuples. A phase is the character restricted to the
product-one subgroup. A degree-six Jacobian relation has the form
x_j (x_i^5 - t W/x_i). Nonzero t and ell(W^2) != 0 are geometric inputs.
"""
from itertools import permutations,combinations_with_replacement
from collections import defaultdict,Counter


def exponents(n,r=6):
    if r==1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in exponents(n-i,r-1):
                yield (i,)+rest


def plus(*vs):
    return tuple(map(sum,zip(*vs)))


def minus(u,v):
    return tuple(x-y for x,y in zip(u,v))


def phase(v):
    return tuple((x-v[-1])%6 for x in v[:-1])


def monomial(p):
    v=[0]*6
    for j,i in enumerate(p):
        v[i]=3-j
    return tuple(v)


V=list(permutations(range(6),3))
H={phase(monomial(p)):p for p in V}
W=(1,)*6


def verify_hessian():
    inv={v for v in exponents(12) if phase(v)==(0,)*5}
    assert len(inv)==28
    S=set(exponents(6))
    G=defaultdict(set)
    for v in S:
        G[phase(v)].add(v)
    assert len(S)==462 and len(G)==426
    J=set()
    for i in range(6):
        for j in range(6):
            high=tuple(5*(b==i)+(b==j) for b in range(6))
            low=tuple(1-(b==i)+(b==j) for b in range(6))
            assert phase(high)==phase(low) and max(low)<=2
            J.add(high)
    assert len(J)==36 and len({phase(v) for v in S-J})==426
    unpaired={v for v in S-J if all(min(minus(u,v))<0 for u in inv)}
    assert unpaired=={monomial(p) for p in V} and len(H)==120
    for v in (S-J)-unpaired:
        partner=G[phase(tuple(-x for x in v))]-J
        assert len(partner)==1 and plus(v,next(iter(partner))) in inv
    print("Jacobian slice 426, Hessian rank 306, radical 120.")


def missing_test(terms):
    total=plus(*(monomial(t) for t in terms))
    return H.get(phase(tuple(-x for x in total)))


def verify_jet(name,U,degree):
    tested=[]
    for r in range(2,degree+1):
        count=0
        for terms in combinations_with_replacement(U,r):
            assert missing_test(terms) is None
            count+=1
        tested.append(count)
    for terms in combinations_with_replacement(U,degree+1):
        h=missing_test(terms)
        if h is not None:
            print(name, "monomials checked",tested,"through order",degree)
            print("   first phase-allowed next term",terms,"against",h)
            return
    raise AssertionError("Expected a phase-allowed term")


def check_triples():
    types=Counter()
    for a,b in combinations_with_replacement(V,2):
        c=missing_test((a,b))
        if c is None:
            continue
        product=plus(*(monomial(p) for p in (a,b,c)))
        types[tuple(sorted(product))]+=1
        edges=[p[1:] for p in (a,b,c)]
        assert any(y==j and k==v and w==i
                   for (i,y),(j,k),(v,w) in permutations(edges))
    assert types=={(0,0,0,6,6,6):120,(3,3,3,3,3,3):720}
    print("Compatible unordered pairs by triple exponent type",dict(types))


def check_degree_bounds():
    for n in range(2,61):
        for d in range(3,81):
            s=(n+1)*(d-2)
            assert (s-d>=d-2)==((n-1)*(d-2)>=2)
            assert (s-d<d-2)==((n,d)==(2,3))
    # All eligible fourfold sextic CI degree multisets with the correct socle.
    types=[e for e in combinations_with_replacement(range(1,6),6) if sum(e)==18]
    viable=[]
    for e in types:
        height=all(sum(x<=a for x in e)>=sum(x>=6-a for x in e) for a in (1,2))
        paired=all(x+y==6 for x,y in zip(e,e[::-1]))
        assert height==paired
        if paired:
            viable.append(e)
    assert len(viable)==10
    print("Sextic socle patterns:",len(types),"passing the height bounds:",len(viable))


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    verify_hessian()
    check_triples()
    check_degree_bounds()
    U36=[p for p in V if p[1]<3<=p[2]]
    U12=[p for p in V if p[1:]==(p[1],p[1]+3)]
    U8=[p for p in V if p[0] in (3,4) and p[1] in (0,1) and p[2] in (3,4,5)]
    for U,n,r in [(U36,36,2),(U12,12,3),(U8,8,4)]:
        assert len(U)==n and set(U)<=set(U36)
        verify_jet("dim "+str(n),U,r)
