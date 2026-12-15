"""One-sided random readout for ANY number of supplied tensor-tree layouts.
Uses a degree O(log n) unramified extension ring. No uniform SAT compression.
"""
from layout_readout import *


def poly_mod(p,m):
    while p and p.bit_length()>=m.bit_length():p^=m<<(p.bit_length()-m.bit_length())
    return p

def gf_mul(a,b,m):
    r=0
    while b:
        if b&1:r^=a
        a<<=1;b>>=1
    return poly_mod(r,m)

def gcd(a,b):
    while b:a,b=b,poly_mod(a,b)
    return a

def irreducible(d):
    # Test x^(2^d)=x and gcd(x^(2^j)-x,p)=1, j<=d/2.
    # Degree d=O(log n): deterministic enumeration polynomial in n.
    for p in range((1<<d)|1,1<<(d+1),2):
        x=poly_mod(2,p);y=x;ok=True
        for j in range(1,d+1):
            y=gf_mul(y,y,p)
            if j<=d//2 and gcd(y^x,p)!=1:ok=False;break
        if ok and y==x:return p
    raise AssertionError('no irreducible polynomial')

class Extension:
    def __init__(self,d,h):self.d=d;self.q=1<<h;self.mod=irreducible(d);self.ones=(1,)+(0,)*(d-1);self.zero=(0,)*d
    def add(self,a,b):return tuple((x+y)%self.q for x,y in zip(a,b))
    def scale(self,a,c):return tuple(x*c%self.q for x in a)
    def mul(self,a,b):
        d=self.d;q=self.q;v=[0]*(2*d-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):v[i+j]=(v[i+j]+x*y)%q
        for i in range(2*d-2,d-1,-1):
            if v[i]:
                for j in range(d):
                    if self.mod>>j&1:v[i-d+j]=(v[i-d+j]-v[i])%q
        return tuple(v[:d])
    def lift(self,a):return tuple((a>>j)&1 for j in range(self.d))


def polynomial_eval(T,R,z,pins):
    """Evaluation of coefficient-tag polynomial on unpinned variables.
    At pinned variables keep the corresponding coefficient, without tag factor.
    """
    if T.var>=0:
        i=T.var
        if i in pins:return [R.scale(R.ones,c)for c in T.table[pins[i]]]
        return [R.add(R.scale(R.ones,a),R.scale(z[i],b))for a,b in zip(*T.table)]
    a=polynomial_eval(T.left,R,z,pins);b=polynomial_eval(T.right,R,z,pins);out=[R.zero]*T.d
    for i,x in enumerate(a):
        if not any(x):continue
        for j,y in enumerate(b):
            if not any(y):continue
            w=R.mul(x,y)
            for k,c in enumerate(T.table[i][j]):
                if c:out[k]=R.add(out[k],R.scale(w,c))
    return out


def readout(trees,n,h,rng,attempts=4):
    R=Extension(max(1,(2*max(1,n)).bit_length()),h)
    def eval_sum(z,pins):
        out=R.zero
        for T in trees:out=R.add(out,polynomial_eval(T,R,z,pins)[0])
        return out
    for j in range(attempts):
        z=[R.lift(rng.randrange(1<<R.d))for i in range(n)]
        if not any(eval_sum(z,{})):continue
        pins={}
        for i in range(n):
            pins[i]=0
            if not any(eval_sum(z,pins)):
                pins[i]=1
                # Parent nonzero -> at least one child nonzero, even over ring.
                assert any(eval_sum(z,pins))
        w=[pins[i]for i in range(n)];assert sum(value(T,w,R.q)for T in trees)%R.q
        return w,j+1,R.d
    return None,attempts,R.d


def certify_soundness(trees,n,h,clauses):
    """Deterministic exact when number of distinct layouts is fixed.
    Return counterexample or None. Does not certify support completeness.
    Clauses are tuples of signed 1-indexed variable IDs.
    """
    for C in clauses:
        p={};bad=False
        for lit in C:
            i=abs(lit)-1;b=int(lit<0)
            if i in p and p[i]!=b:bad=True;break
            p[i]=b
        if bad:continue # tautological clause has no violated subcube
        sub=[combine_pinned(T,[(1,p)],h)for T in trees];w=nonzero(sub,n,h)
        if w is not None:
            w=[p.get(i,b)for i,b in enumerate(w)];assert sum(value(T,w,1<<h)for T in trees)%(1<<h)
            assert not any(w[abs(l)-1]==int(l>0)for l in C)
            return w
    return None


def test():
    rng=random.Random(18118);start=time.perf_counter();checks=0;failures=0;zeros=0
    for i in range(80):
        n=rng.randrange(1,7);h=rng.randrange(1,6);q=1<<h
        trees=[random_tree(n,rng.randrange(1,3),h,rng)for _ in range(rng.randrange(1,7))]
        if i%5==0:
            A=parity_tree(list(range(n)),h);B=parity_tree(rng.sample(range(n),n),h,rng);trees=[A,combine_same([B],[-1],h)]
        exists=any(sum(value(T,w,q)for T in trees)%q for w in product(range(2),repeat=n));w,_,_=readout(trees,n,h,rng,attempts=10)
        if not exists:assert w is None;zeros+=1
        elif w is None:failures+=1
        else:assert sum(value(T,w,q)for T in trees)%q
        checks+=1
    # Many independently arranged parity charts cancel in pairs. Keep one
    # singleton at a high valuation; no common layout supplied.
    n=40;h=100;target=[rng.randrange(2)for _ in range(n)];trees=[]
    for i in range(8):
        A=parity_tree(rng.sample(range(n),n),h,rng);B=parity_tree(rng.sample(range(n),n),h,rng)
        trees += [A,combine_same([B],[-1],h)]
    trees.append(combine_same([delta_tree(rng.sample(range(n),n),target,rng)],[1<<79],h))
    t=time.perf_counter();w,tries,d=readout(trees,n,h,rng,attempts=10);elapsed=time.perf_counter()-t;assert w==target
    # Support safety with arbitrary tautological/empty clauses, and a
    # different-layout singleton error outside a unit-constrained target.
    n2=8;h2=4;x=[rng.randrange(2)for _ in range(n2)];y=x.copy();y[2]^=1
    A=parity_tree(list(range(n2)),h2);B=parity_tree(rng.sample(range(n2),n2),h2,rng);B=combine_same([B,same_shape_delta(B,x)],[-1,8],h2)
    C=[((i+1) if a else -(i+1),)for i,a in enumerate(x)]+[(1,-1)]
    assert certify_soundness([A,B],n2,h2,C) is None
    B2=combine_same([B,same_shape_delta(B,y)],[1,4],h2);assert certify_soundness([A,B2],n2,h2,C)==y
    assert certify_soundness([A,B],n2,h2,[()])==x
    return {'random_checks':checks,'zero_cases':zeros,'false_negative_runs':failures,'soundness_controls':3,'many_layouts_control':{'n':n,'h':h,'trees':len(trees),'valuation':79,'extension_degree':d,'attempts':tries,'seconds':elapsed},'total_seconds':time.perf_counter()-start}

if __name__=='__main__':
    r=test();Path(__file__).with_name('randomized_results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
