"""Exact affine/radical descent before atlas synthesis. All maps explicit."""
from atlas import *

def extend(B,n):return basis(list(B)+list(ident(n)))
def linear_solve(rows,rhs,n):
    B={}
    for i,row in enumerate(rows):
        r=(rhs>>i)&1
        while row:
            p=row.bit_length()-1
            if p not in B:break
            a,b=B[p];row^=a;r^=b
        if row:B[row.bit_length()-1]=(row,r)
        elif r:return None,None
    x=0
    for p,(row,r) in sorted(B.items()):
        if ((row&x).bit_count()&1)^r:x^=1<<p
    return x,kernel([row for row,r in B.values()],n)

def common_radical(Q):
    B=Q.table();n=Q.n
    return kernel((sum(((B[i][j]>>k)&1)<<i for i in range(n)) for j in range(n) for k in range(Q.m)),n)

def preprocess(Q,y):
    """Return (residual,target,backmap,ledger). None residual means contradiction."""
    maps=[];ledger=[]
    while Q.m:
        n,m=Q.n,Q.m;W=basis(Q.cross.values());r=len(W)
        if r<m:
            D=inv(extend(W,m));mask=(1<<r)-1
            rhs=apply(D,y^Q.constant)>>r
            L=[apply(D,v)>>r for v in Q.linear];rows=[sum(((v>>i)&1)<<j for j,v in enumerate(L)) for i in range(m-r)]
            a,U=linear_solve(rows,rhs,n)
            if a is None:return None,None,None,ledger+[{'kind':'linear contradiction','before':[n,m]}]
            old=Q;Q=Quad.from_evaluation(len(U),r,lambda x:apply(D,old.value(a^apply(U,x)))&mask);y=apply(D,y)&mask
            maps.append(lambda x,a=a,U=U:a^apply(U,x));ledger.append({'kind':'linear output quotient','before':[n,m],'after':[Q.n,Q.m]});continue
        R=common_radical(Q)
        if not R:break
        U=extend(R,n)[len(R):];L=[Q.q(v) for v in R];I=basis(L);s=len(I);D=inv(extend(I,m));old=Q;oldy=y
        def lift(x,U=U,R=R,L=L,Q=old,y=oldy):
            a=apply(U,x);rhs=y^Q.value(a);rows=[sum(((v>>i)&1)<<j for j,v in enumerate(L)) for i in range(Q.m)]
            b,_=linear_solve(rows,rhs,len(R));assert b is not None
            return a^apply(R,b)
        maps.append(lift);Q=Quad.from_evaluation(len(U),m-s,lambda x:apply(D,old.value(apply(U,x)))>>s);y=apply(D,y)>>s
        ledger.append({'kind':'radical fiber quotient','before':[n,m],'after':[Q.n,Q.m],'radical':len(R),'image':s})
    def back(x):
        for f in reversed(maps):x=f(x)
        return x
    return Q,y,back,ledger

def solve_general(Q,y,cap=20):
    R,t,back,ledger=preprocess(Q,y)
    if R is None:return 'unsat',None,ledger
    if R.m==0:status,x='sat',0
    else:
        C=Compiler(R);C.compile();status,x,_=solve_glued(R,t,C,cap)
    if status=='sat':x=back(x);assert Q.value(x)==y
    return status,x,ledger

def cnf_lift(n,clauses):
    def f(x):
        out=0
        for j,C in enumerate(clauses):
            a,b,c=[((x>>(abs(l)-1))&1)^(l>0) for l in C];u=(x>>(n+j))&1
            out|=((u^(a&b))<<(2*j))|((u&c)<<(2*j+1))
        return out
    return Quad.from_evaluation(n+len(clauses),2*len(clauses),f)

def test():
    rng=random.Random(883821);runs=steps=unsat=0;types={};start=time.perf_counter()
    for n in range(1,9):
        for _ in range(24):
            m=rng.randrange(1,9);Q=Quad(n,m,tuple(rng.getrandbits(m) for _ in range(n)),{(i,j):rng.getrandbits(m) if rng.randrange(3)==0 else 0 for i,j in combinations(range(n),2)},rng.getrandbits(m));y=rng.getrandbits(m)
            expected=any(Q.value(x)==y for x in range(1<<n));s,x,log=solve_general(Q,y);assert s in ('sat','unsat') and (s=='sat')==expected
            runs+=1;unsat+=not expected;steps+=len(log)
            for step in log:types[step['kind']]=types.get(step['kind'],0)+1
    cnfs=0;cnf_unsat=0
    for _ in range(40):
        n=rng.randrange(3,7);clauses=[tuple(i*rng.choice((-1,1)) for i in rng.sample(range(1,n+1),3)) for j in range(rng.randrange(1,8))]
        def valid(x):return all(any(bool((x>>(abs(l)-1))&1)==(l>0) for l in C) for C in clauses)
        Q=cnf_lift(n,clauses);expected=any(valid(x) for x in range(1<<n));s,x,log=solve_general(Q,0);assert (s=='sat')==expected
        if x is not None:assert valid(x)
        cnfs+=1;cnf_unsat+=not expected
    # Force an UNSAT example (all possible signed 3-clauses on 3 variables).
    cs=[tuple((i+1)*(1 if s>>i&1 else -1) for i in range(3)) for s in range(8)]
    assert solve_general(cnf_lift(3,cs),0)[0]=='unsat';cnfs+=1;cnf_unsat+=1
    out={'random_quadratic_checks':runs,'random_quadratic_unsat':unsat,'preprocessing_steps':steps,'step_types':types,'lifted_cnf_checks':cnfs,'lifted_cnf_unsat':cnf_unsat,'seconds':time.perf_counter()-start}
    Path(__file__).with_name('preprocess_results.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':test()
