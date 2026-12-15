"""Finite checks for CIG V0.19. Standard library; no SAT oracle.
Checks are tests of the stated inequalities, not proofs of a complexity-class collapse.
"""
import itertools as it
import json
import random
import time
from pathlib import Path


def bits(x):
    while x:
        b=x & -x
        yield b.bit_length()-1
        x ^= b


def rank(vectors):
    B={}
    for x in vectors:
        while x:
            p=x.bit_length()-1
            if p not in B:
                B[p]=x
                break
            x ^= B[p]
    return len(B)


def syndrome(cols,x):
    out=0
    for i in bits(x): out ^= cols[i]
    return out


def mask_from_indices(seq):
    return sum(1<<i for i in seq)


def project(x,indices):
    return sum(((x>>i)&1)<<j for j,i in enumerate(indices))


def full_rank_columns(n,m,rng):
    while True:
        cols=[rng.getrandbits(m) for _ in range(n)]
        if rank(cols)==m: return cols


def affine_solution(cols,b,m):
    """Gaussian elimination tracking preimages of syndrome basis.
    Returns a witness for Hx=b, or None. The chosen section is linear on im H.
    """
    basis={}
    for i,col in enumerate(cols):
        v=col; x=1<<i
        while v:
            p=v.bit_length()-1
            if p not in basis:
                basis[p]=(v,x);break
            w,y=basis[p];v^=w;x^=y
    x=0
    while b:
        p=b.bit_length()-1
        if p not in basis:return None
        w,y=basis[p];b^=w;x^=y
    return x


def valuation(a,h):
    return (a&-a).bit_length()-1 if a else h


def ring_factor_width(mat,h):
    """Smith-pivot count over Z/2^h. Nonzero invariant factors count the
    minimum generators of the column module, equivalently inner rank.
    """
    if not mat or not mat[0]:return 0
    mod=1<<h
    A=[[x%mod for x in row] for row in mat]
    nr,nc=len(A),len(A[0]);k=0
    while k<min(nr,nc):
        best=h;ij=None
        for i in range(k,nr):
            for j in range(k,nc):
                q=valuation(A[i][j],h)
                if q<best:best=q;ij=(i,j)
                if best==0:break
            if best==0:break
        if ij is None:break
        i,j=ij;A[k],A[i]=A[i],A[k]
        for row in A:row[k],row[j]=row[j],row[k]
        p=1<<best;inv=pow(A[k][k]//p,-1,mod)
        A[k]=[x*inv%mod for x in A[k]]
        assert A[k][k]==p
        for i in range(k+1,nr):
            assert A[i][k]%p==0
            q=A[i][k]//p
            if q:A[i]=[(x-q*y)%mod for x,y in zip(A[i],A[k])]
        for j in range(k+1,nc):
            assert A[k][j]%p==0
            # Pivot column below k has been cleared. This column operation
            # changes no entry of the remaining trailing submatrix.
            A[k][j]=0
        k+=1
    return k


def flat(vals,n,A):
    B=[i for i in range(n) if i not in A]
    aa=sorted(A);M=[[0]*(1<<len(B)) for _ in range(1<<len(aa))]
    for x,v in enumerate(vals):
        if v:M[project(x,aa)][project(x,B)]=v
    return M


def cut_stats(cols,A):
    A=set(A)
    ra=rank(c for j,c in enumerate(cols) if j in A)
    rb=rank(c for j,c in enumerate(cols) if j not in A)
    return ra,rb,ra+rb-rank(cols)


def support_tests(rng):
    checks=full=0
    for n in range(2,11):
        for _ in range(18):
            m=rng.randrange(1,n+1)
            cols=[rng.getrandbits(m) for _ in range(n)]
            b=syndrome(cols,rng.randrange(1<<n));C=[x for x in range(1<<n) if syndrome(cols,x)==b]
            a=rng.randrange(1,n);A=set(rng.sample(range(n),a));_,_,w=cut_stats(cols,A)
            for h in [1,3,7]:
                vals=[0]*(1<<n)
                for x in C:
                    if rng.randrange(3):vals[x]=rng.randrange(1,1<<h)
                r=ring_factor_width(flat(vals,n,A),h)
                assert sum(v!=0 for v in vals)*(1<<w)<=r*len(C)
                checks+=1
                vals=[int(x in set(C)) for x in range(1<<n)]
                assert ring_factor_width(flat(vals,n,A),h)==1<<w
                full+=1
    return checks,full


def sum_product_tests(rng):
    checks=0
    for n in [4,6,8,10]:
        m=n//2
        for _ in range(25):
            A=set(rng.sample(range(n),m));h=rng.choice([1,3,6]);q=1<<h
            vals=[0]*(1<<n);bound=0
            for _ in range(rng.randrange(1,5)):
                s=rng.randrange((n+2)//3,2*n//3+1);S=sorted(rng.sample(range(n),s));T=[i for i in range(n) if i not in S]
                d=rng.randrange(1,4);imb=abs(2*len(A.intersection(S))-s)
                bound+=d*(1<<(m-imb))
                for _ in range(d):
                    u=[rng.randrange(q) for _ in range(1<<len(S))];v=[rng.randrange(q) for _ in range(1<<len(T))]
                    for x in range(1<<n):vals[x]=(vals[x]+u[project(x,S)]*v[project(x,T)])%q
            assert ring_factor_width(flat(vals,n,A),h)<=bound
            checks+=1
    return checks


def signed_selector_tests(rng):
    checks=0
    for n in [4,6,8,10]:
        m=n//2
        for _ in range(20):
            cols=full_rank_columns(n,m,rng);b=rng.getrandbits(m);a=affine_solution(cols,b,m)
            assert a is not None and syndrome(cols,a)==b
            h=rng.choice([1,4,9]);mod=1<<h
            # Add canceling constants, with different factorizations. Each
            # individually has off-support entries; the sum is exactly delta_a.
            f1=[1]*(1<<n);f2=[(int(x==a)-1)%mod for x in range(1<<n)]
            S1=set(rng.sample(range(n),m));S2=set(rng.sample(range(n),m));A=set(rng.sample(range(n),m))
            d1=ring_factor_width(flat(f1,n,S1),h);d2=ring_factor_width(flat(f2,n,S2),h)
            assert d1<=1 and d2<=2
            vals=[(u+v)%mod for u,v in zip(f1,f2)]
            assert [x for x,v in enumerate(vals) if v]==[a]
            _,_,w=cut_stats(cols,A)
            bound=sum(d*(1<<(m-abs(2*len(A&S)-len(S)))) for S,d in [(S1,d1),(S2,d2)])
            r=ring_factor_width(flat(vals,n,A),h)
            assert r<=bound and (1<<w)<=r*(1<<m)
            checks+=1
    return checks


def all_cuts_small(rng,n=16):
    m=n//2;cols=full_rank_columns(n,m,rng)
    minw=n;count=0;good=0;nbal=0;hist={}
    for s in range((n+2)//3,2*n//3+1):
        for A in it.combinations(range(n),s):
            ra,rb,w=cut_stats(cols,A);minw=min(minw,w);count+=1
            if s==m:
                nbal+=1;hist[w]=hist.get(w,0)+1
                if min(ra,rb)>=m-2:good+=1
    return {'n':n,'rank_H':m,'cuts_exhausted':count,'minimum_width_on_balanced_range':minw,'balanced_half_cuts':nbal,'half_cuts_deficit_at_most_2':good,'half_cut_width_histogram':hist,'H_columns_hex':[hex(x) for x in cols]}


def anchor_controls(rng):
    controls=[]
    for n in [64,128,256,512]:
        m=n//2;cols=full_rank_columns(n,m,rng);b=rng.getrandbits(m)
        t=time.perf_counter();x=affine_solution(cols,b,m);dt=time.perf_counter()-t
        assert x is not None and syndrome(cols,x)==b
        w=[]
        for _ in range(128):
            _,_,wi=cut_stats(cols,rng.sample(range(n),m));w.append(wi)
        # A rank-one tagged coefficient monomial has a 1-bit vector at each
        # variable; its only nonzero word is x. No complete table is built.
        selector=[(0,1) if x>>i&1 else (1,0) for i in range(n)]
        assert sum((int(p[1]==1)<<i) for i,p in enumerate(selector))==x
        controls.append({'n':n,'rank_H':m,'solution_count':str(1<<m),'sampled_half_cuts':len(w),'minimum_sampled_width':min(w),'maximum_sampled_width':max(w),'selector_width':1,'selected_word':hex(x),'selection_seconds':dt,'witness_verified':True})
    return controls


def guarded_symmetry_tests(rng):
    checks=0
    for n in range(1,8):
        for _ in range(20):
            clauses=[[(rng.randrange(n),rng.randrange(2)) for _ in range(rng.randrange(1,4))] for _ in range(rng.randrange(1,18))]
            def phi(x):return all(any(((x>>i)&1)==v for i,v in C) for C in clauses)
            sat=any(phi(x) for x in range(1<<n))
            def F(x,z,b):return (not z) or (bool(b) and phi(x))
            period=all(F(x,z,0)==F(x,z,1) for x in range(1<<n) for z in [0,1])
            assert period==(not sat);assert F(0,0,0)
            checks+=1
    return checks


def main():
    rng=random.Random(20261214);start=time.perf_counter()
    s,f=support_tests(rng)
    r={'support_density_checks':s,'full_support_rank_checks':f,'cross_layout_rank_checks':sum_product_tests(rng),'signed_selector_checks':signed_selector_tests(rng),'guarded_period_checks':guarded_symmetry_tests(rng),'exhaustive_cut_control':all_cuts_small(rng),'anchor_controls':anchor_controls(rng)}
    r['total_seconds']=time.perf_counter()-start
    Path(__file__).with_name('results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
if __name__=='__main__':main()
