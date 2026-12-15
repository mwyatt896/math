"""Exact nonzero readout of a sum of supplied tree tensor programs over Z/2^h.
Different variable trees allowed. Polynomial for a fixed number of programs.
No universal SAT compiler is assumed. Standard library only.
"""
from dataclasses import dataclass
from itertools import product
from pathlib import Path
import random,time,json

@dataclass
class Node:
    # leaf: var >=0, table is two row vectors; internal: table[a][b][c]
    var: int
    table: list
    left: object=None
    right: object=None
    @property
    def d(self): return len(self.table[0]) if self.var>=0 else len(self.table[0][0])


def val(x,h):
    x%=1<<h
    return (x&-x).bit_length()-1 if x else h


def module_solver(rows,d,h):
    """Return membership/representation solver. Include annihilator rows to
    preserve the kernel at nonunit pivots; track actual generator coefficients.
    """
    q=1<<h; m=len(rows); R=[([v%q for v in r],[int(i==j) for j in range(m)]) for i,r in enumerate(rows)]; piv=[]
    def sub(a,b,c):return [(x-c*y)%q for x,y in zip(a,b)]
    for k in range(d):
        if not R: break
        j=min(range(len(R)),key=lambda j:val(R[j][0][k],h))
        a=val(R[j][0][k],h)
        if a==h:continue
        p,e=R.pop(j);inv=pow(p[k]>>a,-1,q);p=[v*inv%q for v in p];e=[v*inv%q for v in e]
        assert p[k]==1<<a
        piv.append((k,a,p,e))
        for j,(r,t) in enumerate(R):
            c=r[k]>>a;R[j]=(sub(r,p,c),sub(t,e,c))
        # Every combination of the current generators with coordinate k=0
        # belongs to the span of the cleared rows and this annihilator row.
        z=q>>a
        p2=[v*z%q for v in p]
        if any(p2):R.append((p2,[v*z%q for v in e]))
    assert not any(any(r) for r,e in R)
    def solve(t):
        t=[v%q for v in t]; coeff=[0]*m
        for k,a,p,e in piv:
            if t[k]%(1<<a):return None
            c=t[k]>>a;t=sub(t,p,c);coeff=[(x+c*y)%q for x,y in zip(coeff,e)]
        return None if any(t) else coeff
    return solve


def select(rows,labels,d,h):
    # Greedy inclusion then remove redundant actual generators. Over the local
    # ring, an inclusion-minimal generating set has size <=d (Nakayama).
    chosen=[]; tags=[]; solve=module_solver([],d,h)
    for r,t in zip(rows,labels):
        if solve(r) is None:
            chosen.append(r);tags.append(t);solve=module_solver(chosen,d,h)
    i=len(chosen)-1
    while i>=0:
        if module_solver(chosen[:i]+chosen[i+1:],d,h)(chosen[i]) is not None:
            chosen.pop(i);tags.pop(i)
        i-=1
    assert len(chosen)<=d
    return chosen,tags,module_solver(chosen,d,h)


def apply(B,a,b,q):
    z=[0]*len(B[0][0]);
    for i,x in enumerate(a):
        if not x:continue
        for j,y in enumerate(b):
            if not y:continue
            for k,v in enumerate(B[i][j]):z[k]=(z[k]+x*y*v)%q
    return z


def evaluate(T,x,q):
    if T.var>=0:return [a%q for a in T.table[x[T.var]]]
    return apply(T.table,evaluate(T.left,x,q),evaluate(T.right,x,q),q)


def value(T,x,q):
    r=evaluate(T,x,q);assert len(r)==1;return r[0]


def pins_merge(a,b):return {**a,**b}


def compile_relations(T,h):
    """Returns actual root sample words and local interpolation relations.
    A relation is (local assignment, [(coefficient, sample assignment),...]).
    Empty span is allowed. Do not expand all words.
    """
    q=1<<h;relations=[]
    def visit(t):
        if t.var>=0:
            rows=[[x%q for x in r] for r in t.table];labels=[{t.var:0},{t.var:1}]
        else:
            L,LA=visit(t.left);R,RA=visit(t.right)
            rows=[apply(t.table,a,b,q) for a in L for b in R]
            labels=[pins_merge(a,b) for a in LA for b in RA]
        bas,tags,solve=select(rows,labels,t.d,h)
        for r,l in zip(rows,labels):
            coeff=solve(r);assert coeff is not None
            # Omit tautological relations (the sample itself, coefficient 1).
            terms=[(c,t) for c,t in zip(coeff,tags) if c]
            if terms==[(1,l)]:continue
            relations.append((l,terms))
        # If child span is zero, all assignments of the parent are zero and
        # the child's relations already imply the required global vanishing.
        return bas,tags
    _,tags=visit(T)
    return tags,relations


def combine_pinned(T,terms,h):
    """sum c*T(pinned variables), still on the same tree; direct-sum blocks.
    The root has scalar output, other nodes use concatenated disjoint blocks.
    Each term is (scalar, mapping of fixed input variables).
    """
    q=1<<h;terms=[(c%q,p) for c,p in terms if c%q];k=len(terms)
    if not k:terms=[(0,{})];k=1
    def visit(t,root):
        if t.var>=0:
            rows=[]
            for b in range(2):
                if root:
                    rows.append([sum(c*t.table[p.get(t.var,b)][0] for c,p in terms)%q])
                else:rows.append([v%q for c,p in terms for v in t.table[p.get(t.var,b)]])
            return Node(t.var,rows)
        L=visit(t.left,False);R=visit(t.right,False);dl=t.left.d;dr=t.right.d;d=t.d
        B=[[[0]*(1 if root else k*d) for j in range(R.d)]for i in range(L.d)]
        for a,(c,p) in enumerate(terms):
            for i in range(dl):
                for j in range(dr):
                    if root:B[a*dl+i][a*dr+j][0]=c*t.table[i][j][0]%q
                    else:B[a*dl+i][a*dr+j][a*d:(a+1)*d]=[v%q for v in t.table[i][j]]
        return Node(-1,B,L,R)
    return visit(T,True)


def nonzero(trees,n,h,stats=None):
    """Return actual word with nonzero sum, or None iff identically zero.
    All tensors share n named binary variables, potentially different trees.
    Polynomial for fixed number of input trees; no common layout required.
    """
    q=1<<h
    if stats is None:stats={'calls':0,'relation_tests':0,'sample_tests':0,'max_width':0}
    stats['calls']+=1
    if not trees:return None
    T=trees[0];tags,rels=compile_relations(T,h)
    def width(t):return t.d if t.var>=0 else max(t.d,width(t.left),width(t.right))
    stats['max_width']=max(stats['max_width'],*(width(t) for t in trees))
    if not tags: # first tree identically zero
        return nonzero(trees[1:],n,h,stats)
    if len(trees)==1:
        w=[tags[0][i] for i in range(n)];assert value(T,w,q);return w
    for s in tags:
        w=[s[i] for i in range(n)];stats['sample_tests']+=1
        if sum(value(t,w,q) for t in trees)%q:return w
    for p,exp in rels:
        # T obeys the relation, so remove it from recursive subproblem.
        terms=[(1,p)]+[(-c,s) for c,s in exp]
        # coalesce identical pinned patterns and drop zero coefficients
        D={}
        for c,s in terms:
            key=tuple(sorted(s.items()));D[key]=(D.get(key,0)+c)%q
        terms=[(c,dict(s)) for s,c in D.items() if c]
        if not terms:continue
        stats['relation_tests']+=1
        sub=[combine_pinned(t,terms,h) for t in trees[1:]]
        y=nonzero(sub,n,h,stats)
        if y is not None:
            for c,pin in terms:
                w=[pin.get(i,y[i]) for i in range(n)]
                if sum(value(t,w,q) for t in trees)%q:return w
            raise AssertionError('nonzero relation without nonzero summand')
    return None


def minimum_layer(trees,n,h):
    # binary search for least exponent at which the sum is not identically zero.
    w=nonzero(trees,n,h)
    if w is None:return None
    lo=0;hi=h
    while hi-lo>1:
        mid=(lo+hi)//2;z=nonzero(trees,n,mid)
        if z is None:lo=mid
        else:hi=mid;w=z
    w=nonzero(trees,n,hi);assert w is not None
    return hi-1,w


def make_tree(order,leaf,join,rng=None):
    if len(order)==1:return leaf(order[0])
    s=len(order)//2 if rng is None else rng.randrange(1,len(order))
    return join(make_tree(order[:s],leaf,join,rng),make_tree(order[s:],leaf,join,rng))


def random_tree(n,d,h,rng):
    q=1<<h;order=list(range(n));rng.shuffle(order)
    def leaf(i):return Node(i,[[rng.randrange(q) for j in range(d)]for b in range(2)])
    def join(L,R):return Node(-1,[[[rng.randrange(q) for _ in range(d)]for j in range(R.d)]for i in range(L.d)],L,R)
    t=make_tree(order,leaf,join,rng)
    if t.var>=0:t.table=[[r[0]]for r in t.table]
    else:t.table=[[[v[0]]for v in row]for row in t.table]
    return t


def parity_tree(order,h,rng=None):
    # indicator of even parity, arbitrary binary grouping
    def leaf(i):return Node(i,[[1,0],[0,1]])
    def join(L,R):return Node(-1,[[[int((i^j)==k)for k in range(2)]for j in range(2)]for i in range(2)],L,R)
    t=make_tree(order,leaf,join,rng)
    if t.var>=0:t.table=[[r[0]]for r in t.table]
    else:t.table=[[[v[0]]for v in row]for row in t.table]
    return t


def delta_tree(order,target,rng=None):
    def leaf(i):return Node(i,[[int(b==target[i])]for b in range(2)])
    def join(L,R):return Node(-1,[[[1]]],L,R)
    return make_tree(order,leaf,join,rng)


def equality_tree(n):
    # pairs (i,i+n/2) local at bottom; rank 2^(n/2) across half cut
    def pair(i):return Node(-1,[[[int(a==b)]for b in range(2)]for a in range(2)],Node(i,[[1,0],[0,1]]),Node(i+n//2,[[1,0],[0,1]]))
    def combine(nodes):
        if len(nodes)==1:return nodes[0]
        mid=len(nodes)//2;return Node(-1,[[[1]]],combine(nodes[:mid]),combine(nodes[mid:]))
    return combine([pair(i)for i in range(n//2)])


def same_shape_delta(T,target):
    if T.var>=0:return Node(T.var,[[int(b==target[T.var])]for b in range(2)])
    return Node(-1,[[[1]]],same_shape_delta(T.left,target),same_shape_delta(T.right,target))


def combine_same(trees,weights,h):
    q=1<<h
    def rec(nodes,root):
        t=nodes[0];assert all(x.var==t.var for x in nodes)
        if t.var>=0:
            rows=[[sum(c*x.table[b][0]for x,c in zip(nodes,weights))%q] if root else [v%q for x in nodes for v in x.table[b]]for b in range(2)]
            return Node(t.var,rows)
        L=rec([x.left for x in nodes],False);R=rec([x.right for x in nodes],False)
        B=[[[0]*(1 if root else sum(x.d for x in nodes))for _ in range(R.d)]for _ in range(L.d)];a=b=c=0
        for x,w in zip(nodes,weights):
            for i in range(x.left.d):
                for j in range(x.right.d):
                    if root:B[a+i][b+j][0]=w*x.table[i][j][0]%q
                    else:B[a+i][b+j][c:c+x.d]=[v%q for v in x.table[i][j]]
            a+=x.left.d;b+=x.right.d;c+=x.d
        return Node(-1,B,L,R)
    return rec(trees,True)


def test():
    rng=random.Random(18001);start=time.perf_counter();checks=0
    # Independently compare exact span and returned coefficient witnesses.
    for _ in range(120):
        d=rng.randrange(1,4);h=rng.randrange(1,4);q=1<<h;r=rng.randrange(0,4)
        rows=[[rng.randrange(q)for _ in range(d)]for _ in range(r)]
        exp={tuple(sum(c*a[i] for c,a in zip(cs,rows))%q for i in range(d))for cs in product(range(q),repeat=r)}
        solve=module_solver(rows,d,h)
        for t in product(range(q),repeat=d):
            z=solve(t);assert (z is not None)==(t in exp)
            if z is not None:assert tuple(sum(c*a[i]for c,a in zip(z,rows))%q for i in range(d))==t
            checks+=1
    randomchecks=0;zeros=0;coefchecks=0;graded=0
    for j in range(150):
        n=rng.randrange(1,7);h=rng.randrange(1,5);q=1<<h;count=rng.randrange(1,4);d=rng.randrange(1,3)
        if j%3==0:
            orders=[rng.sample(range(n),n)for _ in range(2)];A,B=[parity_tree(o,h,rng)for o in orders]
            trees=[A,combine_same([B],[-1],h)]
            if j%2:
                target=[rng.randrange(2)for _ in range(n)];trees[-1]=combine_same([B,same_shape_delta(B,target)],[-1,1<<rng.randrange(h)],h)
        else:trees=[random_tree(n,d,h,rng)for _ in range(count)]
        vals={w:sum(value(t,w,q)for t in trees)%q for w in product([0,1],repeat=n)};coefchecks+=len(vals)
        w=nonzero(trees,n,h);assert (w is None)==(not any(vals.values()))
        if w is None:zeros+=1
        else:assert vals[tuple(w)]
        randomchecks+=1
        if j%5==0:
            z=minimum_layer(trees,n,h);m=min(val(v,h)for v in vals.values());assert (z is None)==(m==h)
            if z is not None:assert z[0]==m==val(vals[tuple(z[1])],h)
            graded+=1
    # Soundness check for a given CNF: restrict each violated-clause subcube.
    # Construct a known support-safe singleton as cancellation of two parity
    # representations in unrelated variable trees, modulo 2^100.
    n=80;h=100;q=1<<h;target=[rng.randrange(2)for _ in range(n)]
    A=parity_tree(list(range(n)),h);B=parity_tree(rng.sample(range(n),n),h,rng)
    B=combine_same([B,same_shape_delta(B,target)],[-1,1<<73],h)
    stats={'calls':0,'relation_tests':0,'sample_tests':0,'max_width':0};t=time.perf_counter();w=nonzero([A,B],n,h,stats);elapsed=time.perf_counter()-t
    assert w==target and sum(value(T,w,q)for T in [A,B])%q==1<<73
    # A second control: one chart has exponential cut-rank on the other chart.
    n2=80;F=equality_tree(n2);G=parity_tree(list(range(n2)),1)
    stats2={'calls':0,'relation_tests':0,'sample_tests':0,'max_width':0};t=time.perf_counter();w2=nonzero([F,G],n2,1,stats2);elapsed2=time.perf_counter()-t
    assert w2 is not None and value(F,w2,2)^value(G,w2,2)
    # An UNSAT-support identity test across layouts: no witness exists for the
    # zero sum of parity charts. This forces all relation tests rather than
    # early termination at a nonzero root sample.
    C=combine_same([parity_tree(rng.sample(range(n),n),h,rng)],[-1],h)
    stats3={'calls':0,'relation_tests':0,'sample_tests':0,'max_width':0};t=time.perf_counter();assert nonzero([A,C],n,h,stats3) is None;elapsed3=time.perf_counter()-t
    return {'module_membership_checks':checks,'random_sum_checks':randomchecks,'random_zero_sums':zeros,'exhaustive_coefficients':coefchecks,'minimum_layer_checks':graded,'hidden_singleton_control':{'n':n,'h':h,'valuation':73,'stats':stats,'seconds':elapsed},'incompatible_cut_control':{'n':n2,'cut_rank_first_on_second_tree':str(1<<(n2//2)),'stats':stats2,'seconds':elapsed2},'complete_cancellation_control':{'n':n,'h':h,'stats':stats3,'seconds':elapsed3},'total_seconds':time.perf_counter()-start}

if __name__=='__main__':
    r=test();Path(__file__).with_name('results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
