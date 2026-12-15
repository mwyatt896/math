"""Computational Stepanov comparison over F2.
Exact minimum-weight Hasse-jet spans and rank-gap synthesis on CNF subcubes.
Candidate libraries may be sparse monomials OR explicitly factored products
of univariate sparse binary polynomials (one factor per coordinate).
No claim of polynomial-size adequate libraries for unrestricted SAT.
Python 3.10+, standard library only.
"""
from dataclasses import dataclass
from itertools import product
from pathlib import Path
import json, random, time

@dataclass(frozen=True)
class Record:
    cost: int
    vec: int
    point: tuple
    jet: tuple


def reduce_vec(v, basis):
    while v:
        j=v.bit_length()-1
        if j not in basis: break
        v ^= basis[j]
    return v


def insert(v, basis):
    v=reduce_vec(v,basis)
    if not v:return False
    basis[v.bit_length()-1]=v
    return True


def minbasis(records, cap=None):
    """Retain actual vectors, preserving all spans below every cost threshold."""
    B={};out=[]
    for rec in sorted(records,key=lambda r:r.cost):
        if cap is not None and rec.cost>=cap:break
        if insert(rec.vec,B):out.append(rec)
    return out


def normalize_factor(exps):
    out=set()
    for e in exps:
        assert isinstance(e,int) and e>=0
        if e in out:out.remove(e)
        else:out.add(e)
    return tuple(sorted(out))


def monomial_library(exponents):
    return [tuple((e,) for e in row) for row in exponents]


def local_basis(factors, fixed=None, cap=None):
    """Vectors indexed by candidates: local Hasse coefficients for (a,beta).
    First build a weighted span in distinct exponent coordinates and map
    linearly into candidate-factor coordinates. Works for binary exponents.
    """
    exps=sorted({e for f in factors for e in f})
    R=len(exps)
    if not R:return []
    eindex={e:j for j,e in enumerate(exps)}
    factors=[sum(1<<eindex[e] for e in normalize_factor(f)) for f in factors]
    out=[]
    if fixed in (None,0):
        # At zero the beta-th coefficient is the coefficient of x^beta.
        out.extend(Record(e,1<<j,(0,),(e,)) for j,e in enumerate(exps) if cap is None or e<cap)
    if fixed in (None,1):
        # At one, Lucas: choose beta bits, retaining exponents containing them.
        active=[Record(0,(1<<R)-1,(1,),(0,))]
        for bit in range(max(exps).bit_length()):
            b=1<<bit
            mask=sum(1<<j for j,e in enumerate(exps) if e&b)
            active=minbasis(active+[Record(r.cost+b,r.vec&mask,(1,),(r.jet[0]+b,)) for r in active],cap)
        out+=active
    # Linear map from exponent coordinates into local derivative values.
    mapped=[Record(r.cost,sum(((f&r.vec).bit_count()&1)<<j for j,f in enumerate(factors)),r.point,r.jet) for r in out]
    return minbasis(mapped,cap)


class Compiler:
    def __init__(self,n,library):
        self.n=n
        self.library=[tuple(normalize_factor(f) for f in P) for P in library]
        assert all(len(P)==n for P in self.library)
        self.R=len(library);self.cache={};self.stats={'local_bases':0,'global_layers':0,'candidate_transitions':0,'peak_span_rank':0}

    def jet_basis(self,pins=None,cap=None):
        """Span of coefficient-evaluation vectors for points matching pins.
        Cap t keeps exactly jets of total order < t.
        """
        pins=pins or {};assert all(0<=i<self.n and a in (0,1) for i,a in pins.items())
        active=[Record(0,(1<<self.R)-1,(),())] if self.R and (cap is None or cap>0) else []
        for i in range(self.n):
            key=(i,pins.get(i),cap)
            if key not in self.cache:
                self.cache[key]=local_basis([P[i] for P in self.library],pins.get(i),cap)
                self.stats['local_bases']+=1
            local=self.cache[key];self.stats['global_layers']+=1
            self.stats['candidate_transitions']+=len(active)*len(local)
            active=minbasis((Record(a.cost+b.cost,a.vec&b.vec,a.point+b.point,a.jet+b.jet) for a in active for b in local),cap)
            self.stats['peak_span_rank']=max(self.stats['peak_span_rank'],len(active))
            if not active:break
        return active

    def coefficient(self,point,jet):
        out=0
        for j,P in enumerate(self.library):
            c=1
            for f,a,b in zip(P,point,jet):
                if a==0:c&=int(b in f)
                else:c&=sum((b&e)==b for e in f)&1
                if not c:break
            out|=c<<j
        return out

    def min_multiplicity(self,coeffs,pins=None):
        for r in self.jet_basis(pins):
            if (r.vec&coeffs).bit_count()&1:return r
        return None


def clause_pins(clause,n):
    pins={}
    for lit in clause:
        assert 1<=abs(lit)<=n
        i=abs(lit)-1;value=int(lit<0)
        if i in pins and pins[i]!=value:return None # tautological clause: no violation
        pins[i]=value
    return pins


def sat(clauses,point):
    return all(any(point[abs(l)-1]==int(l>0) for l in C) for C in clauses)


def separator(B,v):
    """Solve b.c=0 (b in span B), v.c=1, for v outside span B."""
    b=reduce_vec(v,B);assert b
    equations={k:(r,0) for k,r in B.items()};equations[b.bit_length()-1]=(b,1)
    c=0
    for k,(r,rhs) in sorted(equations.items()):
        if ((r&c).bit_count()&1)!=rhs:c|=1<<k
    assert all(not((r&c).bit_count()&1) for r in B.values()) and ((v&c).bit_count()&1)
    return c


def synthesize(n,clauses,library,t):
    assert t>=1
    start=time.perf_counter();C=Compiler(n,library)
    allrows=C.jet_basis(cap=t);B={}
    for cl in clauses:
        pins=clause_pins(cl,n)
        if pins is None:continue
        for r in C.jet_basis(pins,cap=t):insert(r.vec,B)
        if len(B)==len(allrows):break
    gap=len(allrows)-len(B);assert gap>=0
    result={'n':n,'clauses':len(clauses),'dictionary_size':len(library),'threshold':str(t),'all_rank':len(allrows),'rejected_rank':len(B),'gap':gap,**C.stats}
    if gap:
        w=next(r for r in allrows if reduce_vec(r.vec,B))
        c=separator(B,w.vec)
        assert sat(clauses,w.point) and (C.coefficient(w.point,w.jet)&c).bit_count()&1
        result.update(witness=list(w.point),jet=list(w.jet),jet_order=str(w.cost),coefficients=hex(c))
    result['seconds']=time.perf_counter()-start
    return result


def submasks(e):
    b=e
    while True:
        yield b
        if not b:break
        b=(b-1)&e


def translated(P,point):
    """Independent exhaustive Taylor expansion for tiny controls."""
    factors=[]
    for f,a in zip(P,point):
        terms=set()
        for e in f:
            for b in (submasks(e) if a else (e,)):
                if b in terms:terms.remove(b)
                else:terms.add(b)
        factors.append(sorted(terms))
    return set(product(*factors))


def brute_rows(n,library,pins=None):
    pins=pins or {};rows=[]
    for point in product((0,1),repeat=n):
        if any(point[i]!=v for i,v in pins.items()):continue
        coeff={}
        for j,P in enumerate(library):
            for b in translated(P,point):coeff[b]=coeff.get(b,0)^(1<<j)
        rows.extend(Record(sum(b),v,point,b) for b,v in coeff.items() if v)
    return rows


def rank_at(rows,t):
    B={}
    for r in rows:
        if r.cost<t:insert(r.vec,B)
    return len(B)


def rank_gap_brute(rows,clauses,t):
    return rank_at(rows,t)-rank_at([r for r in rows if not sat(clauses,r.point)],t)


def test():
    rng=random.Random(20261214);res={};start=time.perf_counter();cases=thresholds=minimums=gaps=positive=0
    for trial in range(240):
        n=rng.randrange(1,5);R=rng.randrange(1,7)
        # Mix monomial libraries with products of univariate polynomials.
        L=[tuple(tuple(sorted(rng.sample(range(5),rng.randrange(1,4)))) if trial%2 else (rng.randrange(5),) for i in range(n)) for j in range(R)]
        pins={i:rng.randrange(2) for i in range(n) if rng.randrange(3)==0}
        C=Compiler(n,L);full=brute_rows(n,L);sub=brute_rows(n,L,pins)
        for p,brute in [(None,full),(pins,sub)]:
            rows=C.jet_basis(p)
            for t in range(1,4*n+2):
                assert rank_at(rows,t)==rank_at(brute,t),(n,L,p,t)
                thresholds+=1
            for k in range(4):
                c=rng.randrange(1<<R)
                expected=min((r.cost for r in brute if (r.vec&c).bit_count()&1),default=None)
                w=C.min_multiplicity(c,p)
                assert (w.cost if w else None)==expected
                if w:assert C.coefficient(w.point,w.jet)==w.vec
                minimums+=1
        clauses=[[rng.choice((-1,1))*rng.randrange(1,n+1) for _ in range(rng.randrange(4))] for _ in range(rng.randrange(0,7))]
        for t in [1,rng.randrange(1,4*n+2)]:
            out=synthesize(n,clauses,L,t)
            assert out['gap']==rank_gap_brute(full,clauses,t),(n,L,clauses,t,out)
            if out['gap']:
                c=int(out['coefficients'],16)
                assert all(not ((r.vec&c).bit_count()&1) for r in full if r.cost<t and not sat(clauses,r.point))
                assert sat(clauses,out['witness']);positive+=1
            gaps+=1
        # Frobenius lifts all exponents; ranks at equally scaled t invariant.
        t=rng.randrange(1,6);lift=[tuple(tuple(e*8 for e in f) for f in P) for P in L]
        a=synthesize(n,clauses,L,t);b=synthesize(n,clauses,lift,8*t)
        assert (a['all_rank'],a['rejected_rank'])==(b['all_rank'],b['rejected_rank'])
        cases+=1
    res.update(random_libraries=cases,threshold_rank_checks=thresholds,minimum_multiplicity_checks=minimums,cnf_gap_checks=gaps,positive_gap_checks=positive,frobenius_invariance_checks=cases)
    # Both candidates vanish everywhere at order zero. Each has a nonzero
    # order-H jet at the rejected point x1=0, all other coordinates one.
    # Their sum cancels that jet and distinguishes all-ones at order H.
    n=128;H=1<<80
    L=[((H,2*H),)+((2*H,),)*(n-1),((H,3*H),)+((2*H,),)*(n-1)]
    # Cycle of implications plus x1 OR x3: unique all-ones point, no units.
    clauses=[[-(i+1),(i+1)%n+1] for i in range(n)]+[[1,3]]
    ordinary=synthesize(n,clauses,L,1)
    assert ordinary['gap']==0 and ordinary['all_rank']==0
    control=synthesize(n,clauses,L,H+1)
    assert control['gap']==1 and control['jet_order']==str(H) and control['witness']==[1]*n and control['coefficients']=='0x3'
    res['large_multiplicity_control']={**control,'ordinary_evaluation_rank':ordinary['all_rank'],'ordinary_evaluation_gap':ordinary['gap'],'designed_library':True}
    # All-zero singleton is dense in the monomial basis but factored rank-one.
    # Hide its indicator among decoys; each candidate has one factor per x.
    n=64;H=1<<20
    target=[rng.randrange(2) for _ in range(n)]
    # Ensure distinct decoys, and place target at a random index.
    masks=[target.copy()]
    for i in range(15):
        a=target.copy();a[i]^=1;masks.append(a)
    rng.shuffle(masks)
    L=[tuple((H,) if a else (0,H) for a in point) for point in masks]
    clauses=[[i+1 if a else -(i+1)] for i,a in enumerate(target)]
    control=synthesize(n,clauses,L,H)
    assert control['gap']==1 and control['witness']==target
    res['factored_control']={**control,'target_anf_terms':str(1<<target.count(0)),'target_in_dictionary':True,'candidate_family_contains_known_target_by_construction':True}
    # Outside promise zero rank-gap is inconclusive, even when SAT.
    res['zero_gap_sat_example']=synthesize(2,[[-1],[-2]],monomial_library([(1,0),(0,1),(1,1)]),1)
    assert res['zero_gap_sat_example']['gap']==0
    res['total_seconds']=time.perf_counter()-start
    return res

if __name__=='__main__':
    r=test();Path(__file__).with_name('results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps({k:v for k,v in r.items() if not isinstance(v,dict)},indent=2))
    for k,v in r.items():
        if isinstance(v,dict):print(k,{a:b for a,b in v.items() if a not in ('witness','jet')})
