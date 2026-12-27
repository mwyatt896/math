"""Explicit bounded exploration and common vector-valued environment.

Python 3.10+, exact arithmetic. The graph format is explore.py with an
integer replacing a source law when the source reads that environment bit.
Each selector branch is a read-once graph as in quadratic.py, with each
terminal an integer packing ALL the output bits in least-significant order.
Bound the number of exposed vertices, not the number of histories.
"""
from fractions import Fraction as F
from random import Random
import explore as ex
import quadratic as quad


def compose(gates, budget, m, phases, branches, eps):
    n = len(gates)
    if not n or budget < 0 or not 0 < eps < F(1,6):
        raise ValueError('invalid graph, budget or precision')
    external = {}
    simple = []
    for v,(pred,law) in enumerate(gates):
        if isinstance(law,int):
            if pred or law < 0:
                raise ValueError('external bit index at a source required')
            external[v] = law
            law = (F(0),)
        simple.append((pred,law))
    parents, plans = ex.prepare(simple)
    stack = [((n-1,),frozenset([n-1]),{},F(1))]
    total, unknown, err = F(0), F(0), F(0)
    while stack:
        queue,seen,fixed,w = stack.pop()
        if not queue:
            def output(z):
                local = fixed.copy()
                for v,i in external.items():
                    if v in fixed:
                        local[v] = (False,(z>>i)&1)
                return ex.terminal(parents,local)
            relabeled = [[output(z) if isinstance(z,int) else z for z in graph]
                         for graph in branches]
            vote = quad.selector(m,phases,relabeled,eps)
            total += w*vote.value
            err += w*vote.error
        elif len(fixed) == budget:
            unknown += w
        else:
            v=queue[0]
            for active,mask,weight in plans[v]:
                todo,seen2,_=ex.update(queue[1:],seen,parents[v] if active else ())
                stack.append((todo,seen2,fixed | {v:(active,mask)},w*weight))
    return total+unknown/2, unknown/2+err, unknown


def solve(gates,m,phases,branches):
    h,b,p,q = ex.parameters(len(gates))
    if any(max(law)-min(law)>p for _,law in gates if not isinstance(law,int)):
        raise ValueError('outside the activity guarantee')
    estimate,error,remaining=compose(gates,100*(h+5),m,phases,branches,b/1000)
    if not (error<F(1,6) and remaining<F(1,3)-b/180):
        raise ArithmeticError('failed bound')
    return ('HIGH' if estimate>F(1,2) else 'LOW'),estimate,error


def oracle(gates,m,phases,branches):
    """Independent exhaustive evaluation of the entire joint experiment."""
    result=F(0)
    for x in range(1<<m):
        idx=sum(quad._eval_phase(q,x)<<i for i,q in enumerate(phases))
        z=quad._eval_dag(branches[idx],x)
        ordinary=[(pred, (F((z>>law)&1),) if isinstance(law,int) else law)
                  for pred,law in gates]
        result+=ex.forward_oracle(ordinary)
    return result/(1<<m)


def tests():
    if not __debug__:
        raise SystemExit('run without -O')
    rng=Random(5987)
    zero=F(0)
    phases=[quad.Phase(edges=((0,1),(1,2))),quad.Phase(linear=3,edges=((0,2),))]
    trials=low=high=0
    for j in range(32):
        branches=[[(k%3,1,2),rng.randrange(4),rng.randrange(4)] for k in range(4)]
        gates=[((),0),((),1), ((),(F(1,2),)),
               ((0,2),(zero,zero,zero,F(1,2))),
               ((1,2),(zero,F(1,2),F(1,2),zero))]
        flip=j%2
        origin=(F(0),F(1,4),F(1,4),F(9,16))
        gates.append(((3,4),tuple(1-x if flip else x for x in origin)))
        exact=oracle(gates,3,phases,branches)
        for k in range(len(gates)+1):
            est,err,remaining=compose(gates,k,3,phases,branches,F(1,16))
            assert abs(est-exact)<=err
            if k==len(gates):
                assert est==exact and err==remaining==0
            trials+=1
        verdict,est,err=solve(gates,3,phases,branches)
        assert est==exact
        if exact<=F(1,3):
            assert verdict=='LOW'
            low+=1
        if exact>=F(2,3):
            assert verdict=='HIGH'
            high+=1
    assert low and high
    print(f'{trials} joint-environment interval checks, {low} LOW, {high} HIGH')
    # Exercise nonzero uncertainty from both a high-rank selector and truncation.
    k=22
    phases=[quad.Phase(edges=tuple((i,k+i) for i in range(k)))]
    branches=[[0],[3]]
    gates=[((),0),((),1),((0,),(zero,F(1,2))),((1,2),(zero,zero,zero,F(1,2)))]
    truth=(1-F(1,1<<k))/8
    est,err,u=compose(gates,3,2*k,phases,branches,F(1,12))
    assert u>0 and err>u/2 and abs(est-truth)<=err
    assert 3*(est+err)<2
    print('44-bit example with both truncation and cancellation passed.')


if __name__=='__main__':
    tests()
