"""Exact, coordinate-equivariant chart discovery for explicit binary quadratic maps.
No satisfying assignments, hidden coordinates, or grouping passed to the compiler.
Centroid direct decomposition is established algebra; this implementation adds
quadratic-refinement defect gluing and cross-view checks for the CIG atlas.
Python 3.10+, standard library.
"""
from dataclasses import dataclass
from itertools import combinations
import random,time,json
from pathlib import Path

def bits(v):
    while v:
        k=v&-v;yield k.bit_length()-1;v^=k

def xor(xs):
    a=0
    for x in xs:a^=x
    return a

def reduce(v,B):
    while v:
        p=v.bit_length()-1
        if p not in B:break
        v^=B[p]
    return v

def add(v,B):
    v=reduce(v,B)
    if v:B[v.bit_length()-1]=v;return True
    return False

def basis(xs):
    B={};out=[]
    for x in xs:
        if add(x,B):out.append(x)
    return out

def rank(xs):return len(basis(xs))
def kernel(rows,n):
    B={}
    for r in rows:add(r,B)
    out=[]
    for j in range(n):
        if j in B:continue
        x=1<<j
        for k in sorted(B):
            if (x&B[k]).bit_count()&1:x^=1<<k
        out.append(x)
    return out

def ident(n):return tuple(1<<i for i in range(n))
def apply(A,x):return xor(A[i] for i in bits(x))
def compose(A,B):return tuple(apply(A,b) for b in B)
def matxor(A,B):return tuple(a^b for a,b in zip(A,B))
def inv(A):
    n=len(A);rows=[sum(((A[j]>>i)&1)<<j for j in range(n))|(1<<(n+i)) for i in range(n)]
    for j in range(n):
        k=next(k for k in range(j,n) if rows[k]>>j&1);rows[k],rows[j]=rows[j],rows[k]
        for k in range(n):
            if k!=j and rows[k]>>j&1:rows[k]^=rows[j]
    return tuple(sum(((rows[i]>>(n+j))&1)<<i for i in range(n)) for j in range(n))
def scramble(n,rng):
    A=list(ident(n))
    for _ in range(8*n*n):
        if n>1:
            i,j=rng.sample(range(n),2);A[i]^=A[j]
    return tuple(A)

@dataclass
class Quad:
    n:int;m:int;linear:tuple;cross:dict;constant:int=0
    def value(self,x):
        idx=list(bits(x));return self.constant^xor(self.linear[i] for i in idx)^xor(self.cross.get((i,j),0) for i,j in combinations(idx,2))
    def q(self,x):return self.value(x)^self.constant
    def polar(self,x,y):return self.q(x^y)^self.q(x)^self.q(y)
    def table(self):return [[self.cross.get(tuple(sorted((i,j))),0) if i!=j else 0 for j in range(self.n)] for i in range(self.n)]
    @classmethod
    def from_evaluation(cls,n,m,f):
        c=f(0);L=tuple(f(1<<i)^c for i in range(n));B={}
        for i,j in combinations(range(n),2):
            b=f((1<<i)|(1<<j))^c^L[i]^L[j]
            if b:B[i,j]=b
        return cls(n,m,L,B,c)
    def transported(self,A,D,b,c):
        return Quad.from_evaluation(self.n,self.m,lambda x:apply(D,self.value(apply(A,x)^b))^c)

class AtlasError(Exception):pass

class Compiler:
    def __init__(self,Q):
        self.Q=Q;self.n=n=Q.n;self.m=m=Q.m;self.size=n*n+m*m;self.B=B=Q.table()
        if rank(Q.cross.values())!=m:raise AtlasError('polar image not full')
        # Radical: common kernel of all polar slices.
        if rank(sum(((B[i][j]>>k)&1)<<i for i in range(n)) for j in range(n) for k in range(m))!=n:
            raise AtlasError('nonzero common polar radical')
    def pack(self,A,C):return sum(v<<(self.n*i) for i,v in enumerate(A))|(sum(v<<(self.m*i) for i,v in enumerate(C))<<(self.n*self.n))
    def unpack(self,v):
        n,m=self.n,self.m;A=tuple((v>>(n*i))&((1<<n)-1) for i in range(n));v>>=n*n
        return A,tuple((v>>(m*i))&((1<<m)-1) for i in range(m))
    def product(self,x,y):
        A,C=self.unpack(x);B,D=self.unpack(y);return self.pack(compose(A,B),compose(C,D))
    def equations(self):
        n,m,B=self.n,self.m,self.B
        slices=[[sum(((B[k][j]>>t)&1)<<k for k in range(n)) for t in range(m)] for j in range(n)]
        outmasks=[[sum(1<<(n*n+m*k+t) for k in bits(v)) for t in range(m)] for v in sorted(set(x for row in B for x in row))]
        lookup=dict(zip(sorted(set(x for row in B for x in row)),outmasks))
        for i in range(n):
            for j in range(n):
                for t in range(m):
                    yield (slices[j][t]<<(n*i))^lookup[B[i][j]][t]
    def compile(self):
        n,m=self.n,self.m;t=time.perf_counter();Z=kernel(self.equations(),self.size);t1=time.perf_counter()
        # Frobenius is linear on this commutative algebra. Solve z^2+z=0.
        dif=[self.product(z,z)^z for z in Z]
        eq=[sum(((d>>i)&1)<<j for j,d in enumerate(dif)) for i in range(self.size)]
        idem=[xor(Z[j] for j in bits(x)) for x in kernel(eq,len(Z))]
        one=self.pack(ident(n),ident(m));parts=[one]
        for e in idem:
            nxt=[]
            for f in parts:
                g=self.product(e,f)
                if g:nxt.append(g)
                if f^g:nxt.append(f^g)
            parts=nxt
        assert len(parts)==len(idem) and xor(parts)==one
        assert all(self.product(e,e)==e for e in parts)
        assert all(not self.product(e,f) for e,f in combinations(parts,2))
        polar=[self.unpack(p) for p in parts];V=[basis(A) for A,C in polar];W=[basis(C) for A,C in polar]
        # The quadratic refinement can have linear cross-block terms invisible to B.
        # Merge exactly those primitive blocks connected by such a term.
        edges=[];parent=list(range(len(parts)))
        def root(i):
            while parent[i]!=i:parent[i]=parent[parent[i]];i=parent[i]
            return i
        for i,(A,C) in enumerate(polar):
            for j,(Aj,Cj) in enumerate(polar):
                if i!=j and any(apply(Cj,self.Q.q(v)) for v in V[i]):
                    edges.append((i,j));parent[root(i)]=root(j)
        self.polar_chart=polar;self.defect_edges=edges
        groups={}
        for i,p in enumerate(parts):groups.setdefault(root(i),[]).append(p)
        final=[self.unpack(xor(ps)) for ps in groups.values()]
        # Check the normalized quadratic map itself on a degree-2 interpolation grid.
        for A,C in final:
            for x in list(ident(n))+[a^b for a,b in combinations(ident(n),2)]:
                assert self.Q.q(apply(A,x))==apply(C,self.Q.q(x))
        return final,{'n':n,'m':m,'centroid_dim':len(Z),'primitive_polar_blocks':len(parts),'polar_dims':sorted([len(v) for v in V]),'linear_gluing_edges':len(edges),'chart_dims':sorted(rank(A) for A,C in final),'elimination_seconds':t1-t,'compile_seconds':time.perf_counter()-t}

def solve(Q,target,chart,cap=20):
    rhs=target^Q.constant;x=0;visits=0
    for A,C in chart:
        V=basis(A);d=len(V);wanted=apply(C,rhs)
        if d>cap:return 'budget',None,visits
        z=0;prev=0
        for j in range(1<<d):
            gray=j^(j>>1)
            if j:z^=V[(gray^prev).bit_length()-1]
            prev=gray;visits+=1
            if Q.q(z)==wanted:x^=z;break
        else:return 'unsat',None,visits
    assert Q.value(x)==target
    return 'sat',x,visits

def path_order(k,edges):
    """Find an intrinsic path ordering on degree <=2 coupling components.
    General connected graphs use a deterministic DFS order, without width optimality.
    """
    G=[set() for _ in range(k)]
    for i,j in edges:G[i].add(j);G[j].add(i)
    order=[];seen=set()
    for start in sorted(range(k),key=lambda i:(len(G[i]),i)):
        stack=[start]
        while stack:
            u=stack.pop()
            if u in seen:continue
            seen.add(u);order.append(u);stack.extend(sorted(G[u]-seen,reverse=True))
    return order

def solve_glued(Q,target,compiler,cap=20,state_cap=200000):
    """Enumerate only local choices, then existentially glue output sums.
    Keep a representative for each viable partial output (not all histories).
    """
    chart=compiler.polar_chart;k=len(chart);order=path_order(k,compiler.defect_edges);blocks=[];local_visits=0
    rhs=target^Q.constant
    for i in order:
        A,C=chart[i];V=basis(A);d=len(V)
        if d>cap:return 'budget',None,{'reason':'local dimension'}
        choices={};z=prev=0
        for j in range(1<<d):
            gray=j^(j>>1)
            if j:z^=V[(gray^prev).bit_length()-1]
            prev=gray;local_visits+=1;choices.setdefault(Q.q(z),z)
        blocks.append(choices)
    B={};suffix=[None]*(k+1);suffix[k]={}
    for i in range(k-1,-1,-1):
        for q in blocks[i]:add(q,B)
        suffix[i]=B.copy()
    if reduce(rhs,suffix[0]):return 'unsat',None,{'local_assignments_examined':local_visits,'linear_infeasible':True}
    allrank=len(B);prefix={};width=[0];table={0:0};peak=1;transitions=0
    for i,choices in enumerate(blocks):
        for q in choices:add(q,prefix)
        width.append(len(prefix)+len(suffix[i+1])-allrank)
        nxt={}
        for a,x in table.items():
            for q,z in choices.items():
                transitions+=1;v=a^q
                if not reduce(v^rhs,suffix[i+1]):nxt.setdefault(v,x^z)
                if len(nxt)>state_cap:return 'budget',None,{'reason':'live states'}
        table=nxt;peak=max(peak,len(table));assert len(table)<=1<<width[-1]
        if not table:break
    x=table.get(rhs);status='sat' if x is not None else 'unsat'
    if x is not None:assert Q.value(x)==target
    return status,x,{'local_assignments_examined':local_visits,'maximum_cut_width':max(width),'peak_live_states':peak,'transitions':transitions,'order':order}

def transport_price(A,k):
    n=len(A);mask=(1<<k)-1
    return rank(a&mask for a in A[k:])+rank(a>>k for a in A[:k])

def explicit_operator_rank(A,k,b):
    n=len(A);mask=(1<<k)-1;rows={}
    for x in range(1<<n):
        y=apply(A,x)^b;r=(x&mask)|((y&mask)<<k);c=(x>>k)|((y>>k)<<(n-k))
        rows[r]=rows.get(r,0)|(1<<c)
    return rank(rows.values())

def blocks_quad(num,kind,rng,couple=False):
    # kind=pair: independent nondegenerate scalar quadratic blocks of 4 inputs.
    # kind=triangle: full vector of pairwise products on three inputs; allows UNSAT.
    d,m=(4,1) if kind=='pair' else (3,3);n=num*d;M=num*m;L=[0]*n;B={};target=0
    for k in range(num):
        p=k*d;w=k*m
        if kind=='pair':
            B[p,p+1]=B[p+2,p+3]=1<<w
            for i in range(d):L[p+i]=(rng.randrange(2)<<w)
            target|=rng.randrange(2)<<w
        else:
            for j,(u,v) in enumerate(combinations(range(d),2)):B[p+u,p+v]=1<<(w+j)
            target|=7<<w
        if couple and k:num_prev=(k-1)*d;L[num_prev]^=1<<w
    return Quad(n,M,tuple(L),B,0),target

def view(Q,target,rng):
    A,D=scramble(Q.n,rng),scramble(Q.m,rng);b=rng.getrandbits(Q.n);c=rng.getrandbits(Q.m)
    return Q.transported(A,D,b,c),apply(D,target)^c,A,D,b,c

def pull_chart(chart,A,D):
    Ai,Di=inv(A),inv(D)
    return {(compose(compose(A,P),Ai),compose(compose(Di,C),D)) for P,C in chart}

def test():
    rng=random.Random(20261214);out={'seed':20261214};start=time.perf_counter();checks=0
    for kind in ('pair','triangle'):
        for _ in range(10):
            Q,t=blocks_quad(2,kind,rng,couple=bool(rng.randrange(2)))
            if kind=='triangle' and rng.randrange(2):t=3
            F,ft,A,D,b,c=view(Q,t,rng);cc=Compiler(F);chart,s=cc.compile();status,x,visits=solve(F,ft,chart)
            expected=any(F.value(x)==ft for x in range(1<<F.n));assert (status=='sat')==expected
            status2,x2,_=solve_glued(F,ft,cc);assert (status2=='sat')==expected
            ch0,_=Compiler(Q).compile();assert pull_chart(chart,A,D)==set(ch0)
            checks+=1
    out['small_bruteforce_and_cross_view_checks']=checks
    runs=[]
    for k in (4,8,12):
        Q,t=blocks_quad(k,'pair',rng);F,ft,A,D,b,c=view(Q,t,rng);chart,stats=Compiler(F).compile();status,x,visits=solve(F,ft,chart)
        assert status=='sat' and stats['chart_dims']==[4]*k
        # independent second view, compare exact transported projectors, not solution labels.
        if k<=8:
            F2,t2,A2,D2,b2,c2=view(Q,t,rng);chart2,s2=Compiler(F2).compile();assert pull_chart(chart,A,D)==pull_chart(chart2,A2,D2)
            stats['independent_second_view_verified']=True
        stats.update(status=status,local_assignments_examined=visits,local_assignments_bound=k*16,ambient_points=str(1<<Q.n),nonzero_cross_terms=len(F.cross),witness_verified=F.value(x)==ft)
        runs.append(stats)
    out['dense_controls']=runs
    # Linear coupling between independent polar blocks must be preserved.
    Q,t=blocks_quad(12,'pair',rng,couple=True);F,ft,*_=view(Q,t,rng);cc=Compiler(F);chart,stats=cc.compile();assert stats['polar_dims']==[4]*12 and stats['chart_dims']==[48]
    t0=time.perf_counter();status,x,g=solve_glued(F,ft,cc);assert status=='sat' and g['maximum_cut_width']==1 and F.value(x)==ft
    out['linear_defect_control']={**stats,**g,'glued_solve_seconds':time.perf_counter()-t0,'status':status,'witness_verified':True}
    # Exact operator-Schmidt price comparisons: explicit reshuffled matrix vs. cross-block ranks.
    count=0
    for n in range(2,9):
        for _ in range(25):
            A=scramble(n,rng);k=rng.randrange(1,n);b=rng.getrandbits(n)
            assert explicit_operator_rank(A,k,b)==1<<transport_price(A,k);count+=1
    out['transport_price_checks']=count
    # Unique easy instance where even maximal centroid chart is indecomposable.
    n=12;Q=Quad(n,n,ident(n),{tuple(sorted((i,(i+1)%n))):1<<i for i in range(n)});target=sum(1<<i for i in range(0,n,2));F,ft,*_=view(Q,target,rng);chart,stats=Compiler(F).compile();assert stats['chart_dims']==[n];pts=[x for x in range(1<<n) if F.value(x)==ft];assert len(pts)==1;out['indecomposable_singleton']={**stats,'actual_solutions':len(pts)}
    # One known unsupported degenerate case; fail explicitly, not UNSAT.
    try:Compiler(Quad(3,1,(0,0,0),{(0,1):1}));raise AssertionError('radical check failed')
    except AtlasError as e:out['degenerate_input_status']=str(e)
    out['seconds']=time.perf_counter()-start;return out

if __name__=='__main__':
    r=test();Path(__file__).with_name('results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
