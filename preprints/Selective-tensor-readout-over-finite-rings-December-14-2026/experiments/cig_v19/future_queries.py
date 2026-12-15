"""Exact bounded-degree future-query representatives on supplied F2 tree sums.
Uses the V0.18 deterministic nonzero routine for a fixed number of layouts.
"""
from itertools import combinations, product
from pathlib import Path
import random, json, time
from layout_readout_v18 import (Node, nonzero, value, combine_same, random_tree,
                              parity_tree, same_shape_delta, delta_tree)
from selective_orientation import bits, rank


def monomials(n,d):
    return [sum(1<<i for i in s) for j in range(min(n,d)+1) for s in combinations(range(n),j)]


def evaluation(mons,x):
    return sum(1<<i for i,m in enumerate(mons) if x&m==m)


def orthogonal_basis(rows,D):
    """Basis for vectors p with dot(p,row)=0, using GF(2) RREF."""
    A=list(rows);piv=[];k=0
    for j in range(D):
        i=next((i for i in range(k,len(A)) if A[i]>>j&1),None)
        if i is None:continue
        A[k],A[i]=A[i],A[k]
        for i in range(len(A)):
            if i!=k and A[i]>>j&1:A[i]^=A[k]
        piv.append(j);k+=1
    P=set(piv);res=[]
    for j in range(D):
        if j in P:continue
        z=1<<j
        for i,p in enumerate(piv):
            if A[i]>>j&1:z^=1<<p
        assert all((z&r).bit_count()%2==0 for r in rows)
        res.append(z)
    return res


def mask_tree(T,m):
    if T.var>=0:
        tab=[row.copy() for row in T.table]
        if m>>T.var&1:tab[0]=[0]*T.d
        return Node(T.var,tab)
    return Node(-1,T.table,mask_tree(T.left,m),mask_tree(T.right,m))


def multiply_polynomial(T,mons,p):
    terms=[mask_tree(T,mons[i]) for i in bits(p)]
    assert terms
    if len(terms)==1:return terms[0]
    return combine_same(terms,[1]*len(terms),1)


def representative_set(trees,n,d):
    """Return support words spanning the degree-d evaluation vectors.
    No enumeration of the support. Polynomial for fixed c=#trees and d.
    The V0.18 direct-sum implementation is a dense reference implementation.
    """
    mons=monomials(n,d);D=len(mons);rows=[];words=[];calls=0
    while len(rows)<D:
        found=False
        for p in orthogonal_basis(rows,D):
            masked=[multiply_polynomial(t,mons,p) for t in trees]
            w=nonzero(masked,n,1);calls+=1
            if w is None:continue
            x=sum(b<<i for i,b in enumerate(w));e=evaluation(mons,x)
            assert (e&p).bit_count()&1 and sum(value(t,w,2) for t in trees)%2
            assert rank(rows+[e])==len(rows)+1
            words.append(x);rows.append(e);found=True;break
        if not found:break
    return mons,words,{'queries':calls,'dimension':len(rows),'bound':D}


def main():
    rng=random.Random(1901);start=time.perf_counter();cases=queries=checks=0
    for n in range(1,5):
        for j in range(8):
            c=1 if j<5 else 2
            if c==2:
                # Independent shapes with exact cancellation (possibly singleton).
                A=parity_tree(rng.sample(range(n),n),1,rng)
                B=parity_tree(rng.sample(range(n),n),1,rng)
                if j%2:B=combine_same([B,same_shape_delta(B,[rng.randrange(2) for _ in range(n)])],[1,1],1)
                trees=[A,B]
            else:trees=[random_tree(n,rng.randrange(1,3),1,rng)]
            d=2 if c==1 and n<=3 and j%2 else 1
            mons,words,st=representative_set(trees,n,d);queries+=st['queries'];cases+=1
            S=[x for x in range(1<<n) if sum(value(t,[(x>>i)&1 for i in range(n)],2) for t in trees)%2]
            assert all(x in S for x in words)
            assert rank(evaluation(mons,x) for x in S)==len(words)
            # Exhaust every Boolean coefficient vector for low-dimensional controls.
            if len(mons)<=8:
                ps=range(1<<len(mons))
            else:ps=[rng.getrandbits(len(mons)) for _ in range(100)]
            for p in ps:
                f=lambda x: bool((evaluation(mons,x)&p).bit_count()%2)
                assert any(f(x) for x in S)==any(f(x) for x in words);checks+=1
    # Full cube, degree one: no list of n+1 labels is safe against every
    # conjunction of n pins. Exhibit a concrete missing label.
    n=8
    def one(order):
        from layout_readout_v18 import make_tree
        return make_tree(order,lambda i:Node(i,[[1],[1]]),lambda a,b:Node(-1,[[[1]]],a,b))
    mons,words,st=representative_set([one(list(range(n)))],n,1)
    missing=next(x for x in range(1<<n) if x not in words)
    assert len(words)==n+1 and missing not in words
    res={'small_systems':cases,'nonzero_queries':queries,'future_predicate_checks':checks,'full_cube_control':{'n':n,'support_size':1<<n,'degree':1,'representatives':len(words),'sample_words':words,'missing_pin_query':missing,'stats':st},'seconds':time.perf_counter()-start}
    Path(__file__).with_name('future_query_results.json').write_text(json.dumps(res,indent=2)+'\n');print(json.dumps(res,indent=2))
if __name__=='__main__':main()
