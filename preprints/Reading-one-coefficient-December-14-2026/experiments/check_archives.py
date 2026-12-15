"""Independent finite checks accompanying the revised preprint. Python 3.10+.
No asymptotic lower bound is inferred from these tests.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb
import json, random
from pathlib import Path


def rank(cols):
    piv = {}
    for a in cols:
        while a:
            k = a.bit_length()-1
            if k in piv:
                a ^= piv[k]
            else:
                piv[k] = a
                break
    return len(piv)


def width(cols):
    r=rank(cols)
    return max(rank(cols[:i])+rank(cols[i:])-r for i in range(len(cols)+1))


def kraw(j,s,L):
    return sum((-1)**u * comb(s,u)*comb(L-s,j-u)
               for u in range(max(0,j-(L-s)),min(j,s)+1))


def core_count(m,s):
    M=comb(m,2)
    if s%2: return [0]*(M+1)
    vals=[sum(kraw(h,s,m)*kraw(k,h*(m-h),M) for h in range(m+1))
          for k in range(M+1)]
    assert all(x%(1<<m)==0 for x in vals)
    return [v//(1<<m) for v in vals]


def full_group_dp(cols):
    dp={(0,0):1}
    for col in cols:
        new=dp.copy()
        for (b,k),v in dp.items():
            key=b^col,k+1
            new[key]=new.get(key,0)+v
        dp=new
    return dp


def edited_formula(m, deleted, inserted, b, core):
    # Equation (3.1)--(3.2) in the manuscript, here enumerating the *small*
    # edit list as a deliberately independent check of the signed identity.
    e=len(deleted)+len(inserted)
    M=comb(m,2); out=[0]*(M+e+1)
    for mask in range(1<<e):
        residual=b
        for j,col in enumerate(deleted+inserted):
            if mask>>j&1: residual^=col
        sign=(-1)**((mask&((1<<len(deleted))-1)).bit_count())
        shift=mask.bit_count()
        for k,v in enumerate(core[residual.bit_count()]):out[k+shift]+=sign*v
    for _ in deleted:
        for k in range(2,len(out)):out[k]+=out[k-2]
    N=M-len(deleted)+len(inserted)
    assert all(v==0 for v in out[N+1:])
    return out[:N+1]


def sparse(r):
    triples=list(product(range(r), repeat=3)); N=len(triples)
    labels={}; cols=[]; sw=[]; links={}; fixed=0
    def row(name, target=True):
        nonlocal fixed
        if name not in labels:
            labels[name]=len(labels)
            if target: fixed|=1<<labels[name]
        return 1<<labels[name]
    # Every possible triple has one external port on each original strand.
    ports={(a,i):row(('port',a,i)) for a in range(3) for i in range(N)}
    for i in range(N):
        a=row(('a',i),False); aa=row(('aa',i),False)
        b=row(('b',i)); c=row(('c',i))
        sw.append((a,aa,(a|b|c,aa|b|c,ports[0,i]|b|c,a|ports[1,i]|ports[2,i])))
    for axis in range(3):
        for val in range(r):
            ids=[i for i,t in enumerate(triples) if t[axis]==val]
            for i,j in zip(ids,ids[1:]):
                priv=row(('link',axis,i,0))|row(('link',axis,i,1))
                links[axis,i]=(ports[axis,i]|priv,ports[axis,j]|priv)
    for i in range(N):
        cols.extend(sw[i][2])
        for axis in range(3):cols.extend(links.get((axis,i),()))
    linkfirst=[c for L in links.values() for c in L]+[c for _,_,S in sw for c in S]
    assert len(labels)==13*N-6*r and len(cols)==10*N-6*r
    assert all(c.bit_count()==3 for c in cols) and len(set(cols))==len(cols)
    assert max(sum(c>>i&1 for c in cols) for i in range(len(labels)))<=3
    def target(enabled):return fixed|sum(a if enabled>>i&1 else aa for i,(a,aa,S) in enumerate(sw))
    return triples,cols,linkfirst,len(links)*2,target


def exact_cover_count(cols,b):
    # Enumerate exact covers of the target, not matchings. Saturation ensures
    # these are exactly the fixed-weight XOR solutions in this construction.
    available=[c for c in cols if c&~b==0]
    @lru_cache(None)
    def rec(left):
        if not left:return 1
        opts=None; u=left
        while u:
            bit=u&-u;u^=bit
            matches=[c for c in available if c&bit and c&left==c]
            if not matches:return 0
            if opts is None or len(matches)<len(opts):opts=matches
            if len(opts)==1:break
        return sum(rec(left^c) for c in opts)
    return rec(b)


def matching_count(r,enabled,triples):
    idx={t:i for i,t in enumerate(triples)}
    return sum(all(enabled>>idx[(i,y[i],z[i])]&1 for i in range(r))
               for y in permutations(range(r)) for z in permutations(range(r)))


def main():
    rng=random.Random(20261214); stats={}
    core_checks=0;edit_checks=0
    for m,d in [(8,1),(10,2)]:
        cols=[(1<<i)|(1<<j) for i,j in combinations(range(m),2)]
        stars=sorted(cols,key=lambda a:not(a&1));assert width(stars)==m-2
        all_core=[core_count(m,s) for s in range(m+1)]
        dp=full_group_dp(cols)
        for b in range(1<<m):
            for k,val in enumerate(all_core[b.bit_count()]):
                assert val==dp.get((b,k),0)
                core_checks+=1
        deleted=[3<<(2*i) for i in range(d)]
        inserted=[a^b for a,b in zip(deleted,deleted[1:])]
        edited=[c for c in cols if c not in deleted]+inserted
        edit_dp=full_group_dp(edited)
        for b in rng.sample(range(1<<m),32):
            expected=[edit_dp.get((b,k),0) for k in range(len(edited)+1)]
            assert edited_formula(m,deleted,inserted,b,all_core)==expected
            edit_checks+=len(expected)
    stats['complete_graph_coefficient_comparisons']=core_checks
    stats['signed_edit_coefficient_comparisons']=edit_checks
    stats['sparse_width_controls']=[]; count_checks=0;positive=0
    for r in (1,2,3,4):
        triples,cols,linksfirst,linkcut,target=sparse(r)
        expected=0 if r==1 else 3 if r==2 else 2*r
        got=width(cols);assert got==expected,(r,got)
        cut=rank(linksfirst[:linkcut])+rank(linksfirst[linkcut:])-rank(linksfirst)
        assert cut==r**3-3*r+2
        stats['sparse_width_controls'].append({'r':r,'columns':len(cols),'lex_width':got,'links_first_cut_width':cut})
        masks=range(1<<len(triples)) if r<=2 else [rng.getrandbits(len(triples)) for _ in range(12)] if r==3 else []
        for mask in masks:
            b=target(mask); assert b.bit_count()==3*(4*r**3-2*r)
            expected_count=matching_count(r,mask,triples)
            assert exact_cover_count(cols,b)==expected_count,(r,mask,expected_count)
            count_checks+=1;positive+=expected_count>0
    stats['independent_exact_cover_matching_comparisons']=count_checks
    stats['positive_matching_instances']=positive
    stats['scope']='Finite checks of selected identities and explicit orders; no exhaustive order optimization or asymptotic proof.'
    Path(__file__).with_name('review_checks.json').write_text(json.dumps(stats,indent=2)+'\n')
    print(json.dumps(stats,indent=2))
if __name__=='__main__':main()
