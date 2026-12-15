"""Independent finite checks. Python 3.10+, standard library only."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import json
assert __debug__

NAMES='ABCDRLUVPQSTEFG'
EDGES='AB BR RL BC CD CE EF EG AU UV DP PQ DS ST'.split()
def block_edges(i):
    return [((i,x),(i,y)) for x,y in EDGES]
def link(G,x,y):
    G[x].add(y)
    G[y].add(x)

def build(n):
    # n whole blocks. In the numbering below block 1 is leftmost.
    W={(i,x) for i in range(1,n+1) for x in NAMES}|{(0,'R'),(0,'L'),(n+1,'A')}
    G={v:set() for v in W}
    for i in range(1,n+1):
        for x,y in block_edges(i):link(G,x,y)
    for i in range(n+1):link(G,(i,'R'),(i+1,'A'))
    link(G,(0,'R'),(0,'L'))
    reached={min(W)}
    queue=list(reached)
    for v in queue:
        d=G[v]-reached
        queue+=sorted(d)
        reached|=d
    assert W==reached and sum(map(len,G.values()))==2*(len(W)-1)
    assert len(W)==15*n+3 and max(map(len,G.values()))==3
    # Each missing edge gets its own infinite binary branch. The first
    # two layers suffice for every collar of a subset of W.
    for _ in range(2):
        for v in sorted(G):
            while len(G[v])<3:
                p=(v[0],v[1]+'.'+str(len(G[v])))
                assert p not in G
                G[p]=set()
                link(G,v,p)
    assert all(len(G[t])==3 for x in W for t in G[x]|{x})
    return W,G

def ball2(G,K):
    one=K.union(*(G[v] for v in K))
    return one.union(*(G[v] for v in one))
def fmt(v):
    return v[1]+'_'+str(v[0])
def upper(n,exhaustive=False):
    W,G=build(n)
    R={(i,x) for i in range(1,n+1) for x in 'ABCD'}
    frozen=W-R
    assert len(frozen)==11*n+3 and len(R)==4*n
    order=[]
    for i in range(n,0,-1):
        for seq in ['BC','D','A']:
            K={(i,x) for x in seq}
            collar=ball2(G,K)-K
            outstanding=collar-frozen
            assert K<=R and len(outstanding)<=2
            order.append(dict(block=i,hole=seq,exceptions=sorted(map(fmt,outstanding)),
                 forced_helpers=sorted(map(fmt,collar&frozen))))
            frozen|=K
            R-=K
    assert frozen==W and not R
    result=dict(blocks=n,sites=len(W),retained=11*n+3,steps=len(order))
    if exhaustive:
        Path('collars-63.json').write_text(json.dumps(order,indent=2)+'\n')
        # Independent of the prescribed recovery order. Even permit
        # every site outside W to differ, maximizing available witnesses.
        hidden=sorted((i,x) for i in range(1,n+1) for x in 'ABCD')
        tests=Counter()
        local=[{(i,x) for x in seq} for i in range(1,n+1) for seq in ('B','C','BC','D','A')]
        exterior=[ball2(G,K)-K for K in local]
        for j in range(1,len(hidden)+1):
            for subset in combinations(hidden,j):
                D=set(subset)
                assert any(K<=D and len((B-W)|(D&B))<=2 for K,B in zip(local,exterior))
                tests[j]+=1
        result['supports_ruled_out']=sum(tests.values())
        assert sum(tests.values())==2**len(hidden)-1
    return result

def lower():
    # Delete both cross-block spine edges, making the test harder.
    # For each nonzero payload difference compute all actual changes
    # in the block and in the first two exterior layers.
    G={x:set() for x in NAMES}
    for a,b in EDGES:link(G,a,b)
    for x in 'LUPSVQTFG':
        for i in range(3-len(G[x])):
            side=x+str(i)
            G[side]=set()
            link(G,x,side)
            for j in range(2):
                kid=side+str(j)
                G[kid]=set()
                link(G,side,kid)
    labels=list(G)
    bit={x:1<<i for i,x in enumerate(labels)}
    core=(1<<15)-1
    near=[sum(bit[y] for y in ball2(G,{x})) for x in NAMES]
    balls=[0]*(1<<15)
    for i in range(1,1<<15):
        lo=i&-i
        balls[i]=balls[i^lo]|near[lo.bit_length()-1]
    hist=Counter()
    for msg in range(1,1<<11):
        z=msg&1
        val={x:z for x in 'ABCDR'}
        for j,x in enumerate('LUVPQSTEFG',1):val[x]=(msg>>j)&1
        for x in labels[15:]:
            a=x[0]
            if a in 'UPS':val[x]=val[a]^z if len(x)==2 else val[a]
            elif a in 'VQT':val[x]=val[a]
            elif a=='L':val[x]=z if len(x)==2 else val[a]
            else:
                assert a in 'FG'
                val[x]=val['E'] if len(x)==2 else val[a]
        diff=sum(bit[x] for x in labels if val[x])
        active=diff&core
        K=active
        while K:
            visible=(balls[K]&diff&~K).bit_count()
            assert visible>=3,(msg,K,visible)
            hist[visible]+=1
            K=(K-1)&active
    return dict(payload_differences=2047,nonempty_sets_tested=sum(hist.values()),minimum=min(hist),
                witness_histogram=dict(sorted(hist.items())))

if __name__=='__main__':
    upper_cases=[upper(n,n==4) for n in (1,2,3,4,5,10,100,1000)]
    results={'upper':upper_cases,'lower':lower()}
    print(results)
    Path('checks.json').write_text(json.dumps(results,indent=2)+'\n')
