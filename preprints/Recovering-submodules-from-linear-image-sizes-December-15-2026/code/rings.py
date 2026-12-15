#!/usr/bin/env python3
"""Exhaustive finite checks for Recovering submodules from linear images.
Python 3.10+ standard library. Entries are small integers, low digit first.
The routines enumerate modules and are intended for small examples.
"""
from functools import lru_cache
from itertools import product
import json
if not __debug__: raise SystemExit("Run without -O")

class Ring:
    # Z/p^m, F_p[T]/T^m, or F_4[T]/T^m with w^2=w+1.
    def __init__(self,kind,q,m,h):
        assert (kind=='Z' and q in (2,3,5)) or (kind=='T' and q in (2,3,4))
        self.kind,self.q,self.m,self.h=kind,q,m,h
        self.n=n=q**m
        self.U=tuple(product(range(n),repeat=h))
        self.zero=(0,)*h
        self.E=[tuple(int(i==j) for i in range(h)) for j in range(h)]
        def mul0(x,y):
            if kind=='Z':return x*y%n
            d=0
            for i in range(m):
                for j in range(m-i):
                    a=x//q**i%q
                    b=y//q**j%q
                    if q==4:
                        c=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))[a][b]
                        d^=c*q**(i+j)
                    else:
                        k=q**(i+j)
                        d+=((d//k+a*b)%q-d//k%q)*k
            return d
        def add0(x,y):
            if kind=='Z':return (x+y)%n
            if q==4:return x^y
            return sum(((x//q**i+y//q**i)%q)*q**i for i in range(m))
        self.plus=[[add0(x,y) for y in range(n)] for x in range(n)]
        self.times=[[mul0(x,y) for y in range(n)] for x in range(n)]
        self.valu=[next(i for i in range(m+1) if x==0 and i==m or x%q**(i+1)!=0) for x in range(n)]
    def shift(self,x):return tuple(self.q*t%self.n for t in x)
    def axpy(self,u,c,v):
        return tuple(self.plus[a][self.times[c][b]] for a,b in zip(u,v))
    def dot(self,x,y):
        a=0
        for s,t in zip(x,y):a=self.plus[a][self.times[s][t]]
        return a
    def depth(self,x,gens):
        return min((self.valu[self.dot(x,y)] for y in gens),default=self.m)
    def span(self,gens):
        B={self.zero}
        for v in gens:
            if v not in B:
                B={self.axpy(x,c,v) for x in B for c in range(self.n)}
        return frozenset(B)
    def modules(self):
        # Extend any known module by one fresh element. One generator list per set.
        base=frozenset([self.zero])
        reps={base:()}
        queue=[base]
        lines={x:self.span([x]) for x in self.U}
        for S in queue:
            for v,L in lines.items():
                if v in S:continue
                T=frozenset(self.axpy(x,1,y) for x in S for y in L)
                if T not in reps:
                    reps[T]=reps[S]+(v,)
                    queue.append(T)
        return reps
    def directions(self):
        for v in self.U:
            if next((i for i in v if i%self.q),0)==1:
                yield v

def recover(R,oracle,d=0,e=0):
    """Input oracle returns log_q of the cardinality. Outputs annihilator generators,
    query transcript, and residue ranks. Local computation uses only ring operations.
    First d coordinates jointly, and next e individually, have full projections.
    """
    h,q,m=R.h,R.q,R.m
    assert d+e<=h
    active=[(v,None) for v in R.E]
    neg=[]
    trace=[]
    ranks=[]
    for s in range(1,m+1):
        good=[]
        for i,(v,old) in enumerate(active):
            # A nonpivot contributes to all later searches in this layer.
            for coefs in product(range(q),repeat=len(neg)):
                x=v
                for c,w in zip(coefs,neg):
                    if c:x=R.axpy(x,c,w)
                if s==1 and (i<d or i<d+e and not any(coefs)):
                    val=0
                elif s>1 and not any(coefs):
                    val=old
                else:
                    answer=oracle(x)
                    val=m-answer
                    trace.append((s,x,answer))
                if val>=s:
                    good.append((x,val))
                    break
            else:neg.append(v)
        ranks.append(len(good))
        neg=[R.shift(v) for v in neg]
        active=good
    return [x for x,_ in active]+neg,trace,ranks

def exact_tree(rows):
    """Independent Bellman decision tree. Each row contains all probe answers on
    one target. Equal replies form the child subproblems. No conjectured bound used."""
    assert len(rows)==len(set(rows))
    n=len(rows)
    cuts=[]
    for col in zip(*rows):
        cells={}
        for i,x in enumerate(col):cells[x]=cells.get(x,0)|(1<<i)
        cuts.append(tuple(cells.values()))
    @lru_cache(None)
    def opt(S):
        if S.bit_count()<=1:return 0
        best=S.bit_count()-1
        for cut in cuts:
            parts=sorted([C&S for C in cut if C&S],key=int.bit_count,reverse=True)
            if len(parts)<2:continue
            cost=1
            for part in parts:
                cost=max(cost,1+opt(part))
                if cost>=best:break
            best=min(best,cost)
        return best
    return opt((1<<n)-1)

def run(kind,q,m,h):
    R=Ring(kind,q,m,h)
    P=lambda i:(q**i-1)//(q-1)
    b=q**(h-1)
    sets=R.modules()
    directions=list(R.directions())
    assert len(directions)==P(h)*b**(m-1)
    dual={}
    rows={}
    for S,gens in sets.items():
        K=frozenset(x for x in R.U if R.depth(x,gens)==m)
        assert K in sets and len(S)*len(K)==len(R.U)
        dual[S]=K
        rows[S]=tuple(m-R.depth(x,gens) for x in directions)
    assert all(dual[dual[S]]==S for S in sets)
    assert len(set(rows.values()))==len(sets)
    # Each direction is essential even for computing the index.
    for j,x in enumerate(directions):
        a=dual[R.span([x])]
        z=dual[R.span([R.shift(x)])]
        assert len(a)!=len(z)
        assert [k for k,(u,v) in enumerate(zip(rows[a],rows[z])) if u!=v]==[j]
    results=[]
    for d,e in sorted({(0,0),(0,h),(max(0,h-1),0),(1,h-1),(1,0)}):
        if d+e>h:continue
        L=P(h)-P(d)-e
        Q=L+(m-1)*(b-1) if L else 0
        allowed={}
        for S,gens in sets.items():
            if len({x[:d] for x in S})!=R.n**d:continue
            if any(len({x[i] for x in S})!=R.n for i in range(d,d+e)):continue
            K,trace,ranks=recover(R,lambda x:m-R.depth(x,gens),d,e)
            assert R.span(K)==dual[S]
            cost=P(h-ranks[-1])+ranks[-1]*q**(h-ranks[-1])-P(d)-e
            cost+=sum(r*(q**(h-r)-1) for r in ranks[:-1])
            assert len(trace)<=cost<=Q,(d,e,trace,cost,Q)
            allowed[S]=len(trace)
        assert max(allowed.values())==Q
        essentials=0
        for x in directions:
            if dual[R.span([x])] in allowed:
                assert dual[R.span([R.shift(x)])] in allowed
                essentials+=1
        assert essentials==L*b**(m-1)
        z=dict(d=d,e=e,modules=len(allowed),adaptive=Q,fixed=essentials)
        z['independent_tree']=exact_tree([rows[S] for S in allowed])
        assert z['independent_tree']==Q
        results.append(z)
    return dict(ring=kind,q=q,m=m,h=h,tests=results)

def example():
    R=Ring('Z',2,8,2)
    # Relation y=173x mod 2^7. This is not a graph modulo 256.
    A=((1,173),(0,128))
    K,trace,ranks=recover(R,lambda x:R.m-R.depth(x,A),0,2)
    assert len(trace)<=8 and len(R.span(K))==128
    return dict(transcript=trace,annihilator=K,ranks=ranks)

if __name__=='__main__':
    configs=[('Z',2,1,3),('Z',2,2,2),('Z',2,3,2),('Z',2,4,2),('Z',2,2,3),
             ('Z',3,2,2),('T',2,3,2),('T',2,2,3),('T',3,2,2),('T',4,2,2),('Z',2,3,1)]
    res=[run(*t) for t in configs]
    print(json.dumps(dict(cases=res,example=example()),indent=2))
