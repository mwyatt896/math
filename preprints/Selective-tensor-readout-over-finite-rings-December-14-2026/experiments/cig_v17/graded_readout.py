"""Exact associated-graded readout of layered matrix products over Z/2^h.

This solves readout from a supplied explicit representation. It does not
construct such representations for arbitrary SAT instances.
"""
from itertools import product
import random, time, json
from pathlib import Path


def val(x,h):
    x %= 1<<h
    return (x & -x).bit_length()-1 if x else h


def dot(a,b,q): return sum(x*y for x,y in zip(a,b)) % q

def rowmul(u,M,q): return [sum(x*y for x,y in zip(u,c))%q for c in zip(*M)]

def colmul(M,u,q): return [dot(r,u,q) for r in M]


def generators(rows,d,h):
    """<=d generators of same row module; no division by nonunit in R."""
    q=1<<h
    rows=[list(x%q for x in r) for r in rows]
    assert all(len(r)==d for r in rows)
    out=[]
    for i in range(d):
        if not rows: break
        j=min(range(len(rows)),key=lambda j:val(rows[j][i],h))
        v=val(rows[j][i],h)
        if v==h: continue
        p=rows.pop(j)
        u=pow(p[i]>>v,-1,q)
        p=[x*u%q for x in p]
        assert p[i]==1<<v
        out.append(p)
        for r in rows:
            assert r[i]%(1<<v)==0
            c=r[i]>>v
            for k in range(i,d): r[k]=(r[k]-c*p[k])%q
    assert not any(any(r) for r in rows)
    return out


def binary_basis(rows,observations):
    """Return original representatives and a coordinate solver for image."""
    # pivot -> reduced bit vector, its coefficient mask in original reps
    piv={}; reps=[]
    def reduce(z):
        c=0
        while z:
            i=z.bit_length()-1
            if i not in piv: break
            b,k=piv[i];z^=b;c^=k
        return z,c
    for u,z in zip(rows,observations):
        a,c=reduce(z)
        if a:
            piv[a.bit_length()-1]=(a,c^(1<<len(reps)))
            reps.append(u)
    def coords(z):
        a,c=reduce(z)
        assert not a
        return c
    return reps,coords


def compile_graded(left, layers, right, h):
    """Return minimum valuation and explicit binary matrix product for its layer.
    None if all coefficients vanish mod 2^h. Fixed widths for reference code.
    """
    assert h>=1
    q=1<<h; d=len(left); n=len(layers)
    assert d and len(right)==d
    S=[None]*(n+1)
    S[n]=generators([right],d,h)
    for i in range(n-1,-1,-1):
        S[i]=generators([colmul(M,v,q) for M in layers[i] for v in S[i+1]],d,h)
    m=min((val(dot(left,w,q),h) for w in S[0]),default=h)
    if m==h:return None
    def observe(i,u):
        z=0
        for j,w in enumerate(S[i]):
            a=dot(u,w,q)
            assert a%(1<<m)==0
            z|=((a>>m)&1)<<j
        return z
    reps=[]; coord=[]
    U=generators([left],d,h)
    for i in range(n+1):
        a,b=binary_basis(U,[observe(i,u) for u in U]);reps.append(a);coord.append(b)
        if i<n:U=generators([rowmul(u,M,q) for u in U for M in layers[i]],d,h)
    init=coord[0](observe(0,left))
    ops=[]
    for i,layer in enumerate(layers):
        ops.append([[coord[i+1](observe(i+1,rowmul(u,M,q))) for u in reps[i]] for M in layer])
    fin=sum(((dot(u,right,q)>>m)&1)<<j for j,u in enumerate(reps[n]))
    return m,init,ops,fin,[len(a) for a in reps]


def bx(u,rows):
    z=0
    while u:
        b=u&-u; z^=rows[b.bit_length()-1];u^=b
    return z


def binary_eval(comp,w):
    if comp is None:return 0
    _,u,ops,v,_=comp
    for M,b in zip(ops,w):u=bx(u,M[b])
    return (u&v).bit_count()%2


def get_word(comp):
    if comp is None:return None
    _,u,ops,v,widths=comp
    # Basis of binary suffix columns. Stored as bit masks.
    S=[None]*(len(ops)+1);S[-1]=[v] if v else []
    for i in range(len(ops)-1,-1,-1):
        piv={}
        for M in ops[i]:
            for w in S[i+1]:
                z=sum(((r&w).bit_count()%2)<<j for j,r in enumerate(M))
                while z:
                    p=z.bit_length()-1
                    if p in piv:z^=piv[p]
                    else:piv[p]=z;break
        S[i]=list(piv.values())
    if not any((u&w).bit_count()%2 for w in S[0]):return None
    x=[]
    for i,layer in enumerate(ops):
        for b,M in enumerate(layer):
            y=bx(u,M)
            if any((y&w).bit_count()%2 for w in S[i+1]):u=y;x.append(b);break
        else:raise AssertionError('lost witness')
    assert (u&v).bit_count()%2
    return x


def evaluate(left,layers,right,h,w):
    q=1<<h;u=left
    for M,b in zip(layers,w):u=rowmul(u,M[b],q)
    return dot(u,right,q)


def test():
    rng=random.Random(17117);start=time.perf_counter();checks=0;solved=0;zero=0;maxwidth=0
    for j in range(360):
        d=rng.randint(1,5);n=rng.randint(0,7);h=rng.randint(1,12);q=1<<h
        left=[rng.randrange(q) for _ in range(d)];right=[rng.randrange(q) for _ in range(d)]
        layers=[[[[rng.randrange(q) for _ in range(d)]for _ in range(d)]for b in range(2)]for i in range(n)]
        if j%3==0:
            a=rng.randrange(h+1);left=[(x<<a)%q for x in left]
        if j%5==0:
            layers=[[[[(x//2)*2 for x in row]for row in M]for M in layer]for layer in layers]
        vals={w:evaluate(left,layers,right,h,w) for w in product([0,1],repeat=n)}
        v=min(val(x,h) for x in vals.values());c=compile_graded(left,layers,right,h)
        assert (c is None)==(v==h)
        if c is None:zero+=1
        else:
            assert c[0]==v and max(c[-1])<=d
            maxwidth=max(maxwidth,max(c[-1]));x=get_word(c);assert val(vals[tuple(x)],h)==v;solved+=1
        for w,a in vals.items():
            assert binary_eval(c,w)==int(v<h and val(a,h)==v);checks+=1
    # Independently check module generator span by enumerating tiny rings.
    modulechecks=0
    for j in range(160):
        h=rng.randint(1,2);q=1<<h;d=rng.randint(1,3);r=rng.randint(0,4)
        rows=[[rng.randrange(q) for _ in range(d)]for _ in range(r)]
        def span(a):return {tuple(sum(c*x[i] for c,x in zip(cs,a))%q for i in range(d))for cs in product(range(q),repeat=len(a))}
        gs=generators(rows,d,h);assert len(gs)<=d and span(gs)==span(rows);modulechecks+=1
    # 80 bits, 2^40 supported words, weighted so first equality pair 11
    # has minimum valuation 50; 00 has valuation 51. Other pairs unweighted.
    n=80;h=100;d=3;left=[1,0,0];right=[1,0,0];layers=[]
    for i in range(n):
        pair=[]
        for b in range(2):
            M=[[0]*d for _ in range(d)]
            if i%2==0:M[0][1+b]=1
            else:M[1+b][0]=(1<<(50 if b else 51)) if i==1 else 1
            pair.append(M)
        layers.append(pair)
    t=time.perf_counter();c=compile_graded(left,layers,right,h);w=get_word(c);elapsed=time.perf_counter()-t
    assert c[0]==50 and w[:2]==[1,1] and all(w[i]==w[i+1]for i in range(0,n,2));assert evaluate(left,layers,right,h,w)==1<<50
    largechecks=0
    for _ in range(500):
        w2=[rng.randrange(2)for _ in range(n)];assert binary_eval(c,w2)==int(w2[:2]==[1,1]and all(w2[i]==w2[i+1]for i in range(0,n,2)));largechecks+=1
        w2=[a for a in [rng.randrange(2)for _ in range(n//2)]for _ in range(2)]
        assert binary_eval(c,w2)==int(w2[:2]==[1,1]);largechecks+=1
    return dict(random_programs=360,zero_programs=zero,nonzero_programs=solved,exhaustive_word_comparisons=checks,module_span_comparisons=modulechecks,largest_random_binary_width=maxwidth,large_control=dict(n=n,h=h,ambient_words=str(1<<n),input_width=d,output_width=max(c[-1]),supported_words=str(1<<(n//2)),minimum_layer_words=str(1<<(n//2-1)),valuation=c[0],witness=''.join(map(str,w)),word_checks=largechecks,seconds=elapsed),total_seconds=time.perf_counter()-start)

if __name__=='__main__':
    r=test();Path(__file__).with_name('results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
