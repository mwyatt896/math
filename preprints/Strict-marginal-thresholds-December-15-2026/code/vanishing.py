"""Finite checks for the vanishing-polynomial identities in Section 7.
Run python3 -B vanishing.py with Python 3.9+ and assertions enabled.
No third-party packages.  These are finite examples, not a general proof.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb
from random import Random

def cyclic(k):
    # Variable j has indices 3*j (clone), 3*j+1 and 3*j+2 (pair).
    return [(3*((j+t)%k),3*j+1,3*j+2) for j in range(k) for t in range(3)]

def amplify(rows, x, length):
    # Lemma 6.1. Keep the original variable as clone 0.
    n=len(rows)
    u=[None]+[n+3*j+1 for j in range(length)]
    v=[None]+[n+3*j+2 for j in range(length)]
    z=[x]+[n+3*j for j in range(length)]
    copies=iter(z[:3])
    old=[tuple(next(copies) if i==x else i for i in row) for row in rows]
    return old+[(z[(j+t)%(length+1)],u[j],v[j])
                for j in range(1,length+1) for t in range(3)]

def columns(rows):
    n=len(rows)
    assert n%3==0 and len({tuple(sorted(row)) for row in rows})==n
    assert all(len(set(row))==3 for row in rows)
    cols=[sum(1<<r for r,row in enumerate(rows) if j in row) for j in range(n)]
    assert all(bin(c).count('1')==3 for c in cols)
    return cols

def xor_sum(vals):
    out=0
    for v in vals: out ^= v
    return out

def direct_counts(rows, mark):
    # Three separate ways to count, followed by exact Walsh moments.
    a=columns(rows)
    n=len(a)
    d=n//3
    D=1<<n
    B=comb(n,d)
    F=[Counter(),Counter()]
    direct=[0,0]
    walsh=Counter()
    for S in combinations(range(n),d):
        b=int(mark in S)
        valid=all(sum(i in S for i in row)==1 for row in rows)
        e=1+sum(a[j] for j in S)
        syndrome=xor_sum(a[j] for j in S)^(D-1)
        assert 0<e<3*D and (e%D==0)==valid==(syndrome==0)
        F[b][e]+=1
        direct[b]+=valid
        walsh[syndrome]+=2*b-1
    assert sum(sum(f.values()) for f in F)==B
    delta=direct[1]-direct[0]
    assert walsh[0]==delta
    # Direct signs. A selected column contributes a factor +1 or -1.
    sx=sxx=0
    for t in range(D):
        z=[(-1)**((t>>j)&1) for j in range(n)]
        def monomial(j):
            r=[i for i,row in enumerate(rows) if j in row]
            return z[r[0]]*z[r[1]]*z[r[2]]
        terms=[monomial(j) for j in range(n)]
        terms[mark]*=-1
        # Multiply by markers -1 and -prod(z) to obtain C1-C0.
        sample=-((-1)**bin(t).count('1'))*elementary(terms,d)
        sx+=sample
        sxx+=sample*sample
    assert sx==D*delta
    variance=sum(m*m for j,m in walsh.items() if j)
    assert sxx==D*(delta**2+variance)
    assert variance>=abs(-B//3-delta)
    # Work mod 65537 with D | p-1. Polynomial division is exact over Z.
    p=65537
    assert (p-1)%D==0 and 3*D<p
    wrong_passes=0
    for b,f in enumerate(F):
        Q,R=Counter(),Counter()
        for e,value in f.items():
            i=e
            while i>=D:
                Q[i-D]+=value
                i-=D
            R[i]+=value
        c=R.pop(0,0)
        assert c==direct[b] and max(Q,default=-1)<2*D
        R={e-1:v for e,v in R.items()}
        assert max(R,default=-1)<D-1
        restored=Counter({0:c})
        for e,v in Q.items():
            restored[e+D]+=v
            restored[e]-=v
        for e,v in R.items(): restored[e+1]+=v
        assert restored==f
        for z in (0,1,p-1,2,17,404,2357,64731):
            q=sum(v*pow(z,e,p) for e,v in Q.items())%p
            r=sum(v*pow(z,e,p) for e,v in R.items())%p
            rhs=((pow(z,D,p)-1)*q+z*r)%p
            lhs=evaluate(a,mark,b,z,p)
            assert (lhs-c)%p==rhs
            if z:
                fabricated = (lhs-c-1)*pow(z,-1,p)%p
                assert (lhs-c-1)%p == z*fabricated%p
            wrong_passes+=int((lhs-c-1)%p==rhs)
    assert wrong_passes==0
    assert [trellis(a,mark,b)[0] for b in (0,1)]==direct
    return tuple(direct),variance

def elementary(vals,d,p=None):
    c=[1]+[0]*d
    for v in vals:
        for j in range(d,0,-1):
            c[j]+=v*c[j-1]
            if p: c[j]%=p
    return c[d]

def evaluate(cols,mark,b,z,p):
    # Evaluate F_b without listing subsets or constructing the remainder.
    d=len(cols)//3
    terms=[pow(z,c,p) for j,c in enumerate(cols) if j!=mark]
    return z*pow(z,b*cols[mark],p)*elementary(terms,d-b,p)%p

def reduce_span(x,basis):
    while x:
        j=x.bit_length()-1
        if j not in basis: break
        x^=basis[j]
    return x

def trellis(cols,mark,b):
    # Keep only syndromes whose residual is in the suffix span.
    n=len(cols)
    t=(1<<n)-1
    if b: t^=cols[mark]
    d=n//3-b
    cols=cols[:mark]+cols[mark+1:]
    suffix=[{}]
    for c in reversed(cols):
        basis=suffix[-1].copy()
        z=reduce_span(c,basis)
        if z: basis[z.bit_length()-1]=z
        suffix.append(basis)
    states={(0,0):1}
    peak=1
    for c,basis in zip(cols,reversed(suffix[:-1])):
        fresh=Counter()
        for (s,u),v in states.items():
            for x,k in ((s,u),(s^c,u+1)):
                if k<=d and not reduce_span(x^t,basis): fresh[x,k]+=v
        states=fresh
        peak=max(peak,len(states))
    return states[t,d],peak

def check_unique_block():
    # The duplicate rows equate successive control copies. Verify this
    # directly, as well as the extension counts after identifying them.
    for q in (2, 3):
        def good(row):
            return sum(row) == 1 if q == 2 else len(set(row)) == 3
        for a, c, u, v in product(range(q), repeat=4):
            if good((a, u, v)) and good((c, u, v)):
                assert a == c
        for a, b in product(range(q), repeat=2):
            ways = 0
            for u0, u1, v0, v1 in product(range(q), repeat=4):
                rows = ((a,u0,v1), (a,u0,v0), (b,u1,v0), (b,u1,v1))
                if all(good(row) for row in rows):
                    assert v0 == v1
                    ways += 1
            if q == 2:
                assert ways == 1 + int(a == b == 0)
            else:
                assert ways == 1 + int(a == b)
    assert 100 < 513 and 100*65537 > 99*66049
    print("Control-block counts and cover colors verified.")

def main():
    assert __debug__
    if not __debug__: raise RuntimeError("Enable assertions")
    check_unique_block()
    rng=Random(52)
    for k in (3,4):
        rows=cyclic(k)
        for mark in (0,1):
            target=direct_counts(rows,mark)
            rng.shuffle(rows)
            assert direct_counts(rows,mark)==target
            print("N=%d mark=%d (C0,C1)=%s exact sign variance=%d"%(3*k,mark,*target))
    # Cubic connected hard-gap illustrations on the SAME system.
    # Amplify both bits of one pair. Their false branches multiply,
    # so all clones are simultaneously likely, but either paired bit is rare.
    rows=amplify(amplify(cyclic(3),1,10),2,10)
    cols=columns(rows)
    assert len(cols)==69
    for mark,expected in [(0,(8192,1048576)),(1,(1052672,4096))]:
        hits=[trellis(cols,mark,b) for b in (0,1)]
        C=tuple(t[0] for t in hits)
        assert C==expected
        ratio=Fraction(C[1],sum(C))
        assert ratio>Fraction(99,100) if mark==0 else ratio<Fraction(1,100)
        print("N=69 mark=%d (C0,C1)=%s p=%s peak trellis states=%d"%
              (mark,C,ratio,max(t[1] for t in hits)))
    print("Token, quotient, sign-moment and trellis checks passed.")

if __name__=='__main__': main()
