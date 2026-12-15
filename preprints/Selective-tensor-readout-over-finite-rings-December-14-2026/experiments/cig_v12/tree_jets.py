"""V0.12: weighted Hasse-jet span contraction on a common variable tree.
Requires disjoint variable sets in child subtrees and explicit local tensors.
No general polynomial-width compiler is assumed. Standard library only.
"""
from dataclasses import dataclass
from itertools import product
from pathlib import Path
import json, random, time
from stepanov_descent_v11 import Record, minbasis, local_basis, insert, reduce_vec, separator, clause_pins, sat, rank_at

@dataclass(frozen=True)
class Leaf:
    i: int
    factors: tuple
    @property
    def dim(self):return len(self.factors)
    @property
    def variables(self):return (self.i,)

@dataclass(frozen=True)
class Join:
    l: object
    r: object
    dim: int
    # table[i][j] is the output vector for left basis i, right basis j.
    table: tuple
    @property
    def variables(self):return self.l.variables+self.r.variables
    def apply(self,a,b):
        v=0
        while a:
            i=(a&-a).bit_length()-1;a^=1<<i;c=b
            while c:
                j=(c&-c).bit_length()-1;c^=1<<j;v^=self.table[i][j]
        return v

class Compiler:
    def __init__(self,tree):
        self.tree=tree;self.n=len(tree.variables)
        assert sorted(tree.variables)==list(range(self.n))
        self.cache={};self.stats={'nodes_evaluated':0,'pairs_generated':0,'peak_span_rank':0}
    def _basis(self,node,pins,t):
        key=(id(node),tuple((i,pins[i]) for i in node.variables if i in pins),t)
        if key in self.cache:return self.cache[key]
        self.stats['nodes_evaluated']+=1
        if isinstance(node,Leaf):out=local_basis(node.factors,pins.get(node.i),t)
        else:
            a=self._basis(node.l,pins,t);b=self._basis(node.r,pins,t)
            self.stats['pairs_generated']+=len(a)*len(b)
            out=minbasis((Record(u.cost+v.cost,node.apply(u.vec,v.vec),u.point+v.point,u.jet+v.jet) for u in a for v in b if t is None or u.cost+v.cost<t),t)
        self.stats['peak_span_rank']=max(self.stats['peak_span_rank'],len(out));self.cache[key]=out
        return out
    def basis(self,pins=None,t=None):return self._basis(self.tree,pins or {},t)
    def coefficient(self,point,jet):
        def f(node):
            if isinstance(node,Leaf):
                a,b=point[node.i],jet[node.i]
                return sum((sum((e==b if not a else (e&b)==b) for e in g)&1)<<i for i,g in enumerate(node.factors))
            return node.apply(f(node.l),f(node.r))
        return f(self.tree)
    def solve(self,clauses,t):
        start=time.perf_counter();G=self.basis(t=t);B={}
        for cl in clauses:
            pins=clause_pins(cl,self.n)
            if pins is None:continue
            for r in self.basis(pins,t):insert(r.vec,B)
            if len(B)==len(G):break
        gap=len(G)-len(B);assert gap>=0
        res={'n':self.n,'clauses':len(clauses),'threshold':str(t),'global_rank':len(G),'rejected_rank':len(B),'gap':gap,**self.stats}
        if gap:
            w=next(w for w in G if reduce_vec(w.vec,B));c=separator(B,w.vec)
            point=[0]*self.n;jet=[0]*self.n
            for i,a,b in zip(self.tree.variables,w.point,w.jet):point[i]=a;jet[i]=b
            assert sat(clauses,point) and (self.coefficient(point,jet)&c).bit_count()&1
            res.update(witness=point,jet_order=str(sum(jet)),coefficients=c)
        res['seconds']=time.perf_counter()-start
        return res

def rand_tree(rng,n,indices=None):
    indices=list(range(n)) if indices is None else indices
    if len(indices)==1:return Leaf(indices[0],tuple(tuple(sorted(rng.sample(range(4),rng.randrange(0,5)))) for _ in range(rng.randrange(1,5))))
    k=rng.randrange(1,len(indices));l=rand_tree(rng,n,indices[:k]);r=rand_tree(rng,n,indices[k:]);d=rng.randrange(1,5)
    return Join(l,r,d,tuple(tuple(rng.randrange(1<<d) for _ in range(r.dim)) for _ in range(l.dim)))

def brute_rows(node):
    # Independent explicit polynomial expansion in the ordinary multivariate ring.
    def expand(n):
        if isinstance(n,Leaf):return [{(e,) for e in f} for f in n.factors]
        a,b=expand(n.l),expand(n.r);out=[set() for _ in range(n.dim)]
        for i,f in enumerate(a):
            for j,g in enumerate(b):
                for k in range(n.dim):
                    if n.table[i][j]>>k&1:out[k].symmetric_difference_update({u+v for u in f for v in g})
        return out
    from math import comb
    exps=expand(node);n=len(node.variables);rows=[]
    degree=[max((e[i] for p in exps for e in p),default=0) for i in range(n)]
    for x in product((0,1),repeat=n):
        for b in product(*(range(d+1) for d in degree)):
            v=0
            for i,f in enumerate(exps):
                z=0
                for e in f:
                    c=1
                    for a,d,k in zip(x,e,b):
                        c*=int(k==d) if a==0 else (comb(d,k)%2 if k<=d else 0)
                    z^=c
                v|=z<<i
            if v:
                xx=[0]*n;bb=[0]*n
                for i,a,k in zip(node.variables,x,b):xx[i]=a;bb[i]=k
                rows.append(Record(sum(b),v,tuple(xx),tuple(bb)))
    return rows

def paired_control(n,q):
    # P=(x_0^(2q)+x_0^q) product over pairs (x_i^q+x_j^q), q=2^k.
    # No satisfying assignment supplied; the polynomial is compiled from the
    # local XOR checks. Tree bonds <=2, formal degree huge, no ordinary readout.
    nodes=[];clauses=[]
    for i in range(0,n,2):
        f=((q,),(0,)) if i else ((2*q,3*q),(q,2*q))
        u=Leaf(i,f);v=Leaf(i+1,((0,),(q,)))
        nodes.append(Join(u,v,1,((1,0),(0,1))))
        clauses.extend([(i+1,i+2),(-i-1,-i-2)])
    while len(nodes)>1:
        nodes=[Join(nodes[i],nodes[i+1],1,((1,),)) if i+1<len(nodes) else nodes[i] for i in range(0,len(nodes),2)]
    return nodes[0],clauses

def test():
    rng=random.Random(20261214);checks=gaps=positive=0;start=time.perf_counter()
    for trial in range(80):
        n=rng.randrange(1,5);order=list(range(n));rng.shuffle(order);tree=rand_tree(rng,n,order);C=Compiler(tree);rows=brute_rows(tree)
        pins={i:rng.randrange(2) for i in range(n) if rng.randrange(3)==0}
        for ps in [{},pins]:
            basis=C.basis(ps);br=[r for r in rows if all(r.point[i]==v for i,v in ps.items())]
            for t in range(1,3*n+2):assert rank_at(basis,t)==rank_at(br,t);checks+=1
        clauses=[tuple(rng.choice([-1,1])*rng.randrange(1,n+1) for _ in range(rng.randrange(0,4))) for _ in range(rng.randrange(0,8))]
        for t in [1,2,3*n+1]:
            result=C.solve(clauses,t);expected=rank_at(rows,t)-rank_at([r for r in rows if not sat(clauses,r.point)],t)
            assert result['gap']==expected;gaps+=1;positive+=expected>0
    tree,clauses=paired_control(128,1<<80)
    z=Compiler(tree).solve(clauses,1);assert z['gap']==0 and z['global_rank']==0
    r=Compiler(tree).solve(clauses,(1<<80)+1);assert r['gap']==1 and sat(clauses,r['witness']);assert int(r['jet_order'])==1<<80
    result={'random_trees':80,'rank_checks':checks,'gap_checks':gaps,'positive_gaps':positive,'large_control':r,'ordinary_control':z,'total_seconds':time.perf_counter()-start}
    Path(__file__).with_name('tree_results.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':test()
