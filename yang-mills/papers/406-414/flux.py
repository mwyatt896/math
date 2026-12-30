"""CDXI checks. All inequalities and finite sums here use exact arithmetic."""
from fractions import Fraction as F
from functools import reduce
from itertools import product
from math import comb
from random import Random


def constants():
    amp = F(1, 4)
    c = 3*amp**2 / (8*(1-amp**2))
    assert c/(1+c) == F(1, 41)
    assert amp**2/4 == F(1, 64)
    assert amp**2*128**2/(4+amp**2*128**2) > F(996, 1000)
    # Ratio proof for all m by pairing scaled shifts after canceling m+1.
    assert all(F(i,5) <= F(j,4) for i,j in zip([2,3,4,6],[2,3,4,5]))
    R = F(5**5,4**4)
    Q = F(1,20)
    delta = F(1,10)
    r = Q/(1-delta)
    bound = (1-delta)*(15*r**4+3*r**5+comb(31,6)*r**6/(1-r*R))
    assert bound < F(61,1000) < delta
    assert F(7,10)*F(7,6)**2 < 1
    assert F(6**2,4)*delta/(1-delta)==1
    print('Absolute root bound <= %.9f (rounded)' % float(bound))
    for beta,limit in [(F(1,100), F(17,10**10)), (F(1,50), F(11,10**6))]:
        # exp(t) <= 1/(1-t) for 0 <= t < 1.
        a = beta*(1+beta)/(1-beta)
        assert a <= F(35,1000)
        B = 20*a**4 + 5*a**5 + (20*a)**6
        if beta==F(1,100):
            assert B < F(73,10**6)
        kappa = 2-21*beta
        base = B**2/(B**2+kappa**2)
        assert B < beta and base < limit
        print('beta=%.2f, B <= %.11g, base <= %.11g (rounded)' %
              (float(beta),float(B),float(base)))


def cycles(L,m):
    root = (0,0,0)
    neighbor = (1,0,0)
    def visit(path):
        u = path[-1]
        for axis,sign in product(range(3),(-1,1)):
            v = tuple((x+(sign if i==axis else 0))%L for i,x in enumerate(u))
            if len(path)==m:
                if v==root and path[1]<path[-1]:
                    yield path
            elif v not in path:
                yield from visit(path+[v])
    paths = list(visit([root]))
    return len(paths), sum(neighbor in (p[1], p[-1]) for p in paths)


def mul(q,r):
    a,b,c,d = q
    e,f,g,h = r
    return (a*e-b*f-c*g-d*h, a*f+b*e+c*h-d*g,
            a*g-b*h+c*e+d*f, a*h+b*g-c*f+d*e)


def inv(q):
    a,b,c,d = q
    return (a,-b,-c,-d)


def contraction():
    # Unit quaternion vertices of the cross polytope integrate the
    # products exactly, which have degree two in each connector.
    vertices = [tuple(int(i==j)*s for i in range(4))
                for j,s in product(range(4),(-1,1))]
    for i,j in product(range(4), repeat=2):
        assert F(sum(v[i]*v[j] for v in vertices),8)==F(i==j,4)
    choices = vertices + [tuple(F(s,2) for s in p)
                          for p in product((-1,1),repeat=4)]
    rng = Random(406)
    nonzero = 0
    # The integrand is unchanged when any connector changes sign.
    # It suffices to retain one sign per coordinate axis.
    axes = vertices[1::2]
    for _ in range(32):
        links = [(rng.choice(choices),rng.choice(choices)) for _ in range(4)]
        factors = []
        for x,y in links:
            factors.append([[reduce(mul,[x,v,inv(y),inv(u)])[0]
                             for v in axes] for u in axes])
        def term(path):
            return reduce(lambda a,b:a*b,
                          [factors[j][path[j]][path[(j+1)%4]] for j in range(4)])
        actual = sum(term(p) for p in product(range(4),repeat=4))*F(1,4**4)
        expected = reduce(mul,[x for x,y in links])[0]*reduce(mul,[y for x,y in links])[0]*F(1,64)
        assert actual==expected
        nonzero += (actual!=0)
    assert nonzero>0
    print('32 exact SU(2) connector contractions (%d nonzero)' % nonzero)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    constants()
    for L in range(4,9):
        assert cycles(L,4) == ((15,5) if L==4 else (12,4))
        assert cycles(L,5) == ((3,1) if L==5 else (0,0))
    print('Root and edge cycle counts for cubic periods 4 through 8 passed.')
    contraction()
