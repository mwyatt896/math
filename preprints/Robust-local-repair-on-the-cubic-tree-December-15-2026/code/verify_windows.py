"""Reproduce checks for the window bounds with Python 3.10+. No third party imports."""
from collections import Counter
from fractions import Fraction
from pathlib import Path
from itertools import product
import random, json
import inspect_code as F
assert __debug__
stats=Counter()
worst={}
def add(H,parent):
    G=[s.copy() for s in H]
    G[parent].add(len(H))
    G.append({parent})
    return G
def key(H):
    def f(x,p):
        return '('+''.join(sorted(f(u,x) for u in H[x] if u!=p))+')'
    return min(f(x,-1) for x in range(len(H)))
def trees(n):
    wave=[[set()]]
    for i in range(n):
        yield from wave
        nxt={}
        for H in wave:
            for x in range(i+1):
                if len(H[x])<3:
                    G=add(H,x)
                    nxt[key(G)]=G
        wave=list(nxt.values())
def masks(seq):
    seq=sorted(seq)
    for mask in range(1<<len(seq)):
        yield {u for i,u in enumerate(seq) if (mask>>i)&1}
def check_group(H,weights,sites):
    # Each unit is one separate exterior witness for its anchor.
    from itertools import combinations
    adj={v:((H[v] | set().union(*(H[u] for u in H[v]))) & sites)-{v} for v in sites}
    for v,w in weights.items():
        for i in range(w):
            aux=(v,i)
            adj[v].add(aux)
            adj[aux]={v}
    stats['groups_checked']+=1
    for j in range(3):
        for cut in combinations(adj,j):
            seen=set(adj)-sites-set(cut)
            todo=list(seen)
            for v in todo:
                nxt=adj[v]-seen-set(cut)
                seen.update(nxt)
                todo.extend(nxt)
            assert sites<=seen|set(cut),(sites,weights,cut)
            stats['group_cuts']+=1

def route(H,W,full=True):
    n=len(W)
    V=set(range(len(H)))
    leaves={x for x in V if len(H[x])<=1}
    B={x for x in W if len(H[x])==2}
    C={x for x in V if len(H[x])==3}
    e,b,h=len(leaves),len(B),len(C-W)
    assert leaves<=W
    if len(C)<2:
        assert 10*(3*n-2*len(C))>=21*n
        return (0,{},b,h,0)
    assert n==2*e+b-h-2
    S={x:{} for x in C}
    arms=Counter()
    for x in C:
        for i in H[x]:
            prev=x
            path=[]
            while i not in C|leaves:
                path.append(i)
                prev,i=i,next(iter(H[i]-{prev}))
            if i in C:S[x][i]=path
            elif B.intersection(path):arms[x]+=1
    ends={x for x in C if len(S[x])==1}
    deg2={x for x in C if len(S[x])==2}
    L=len(ends)
    U=ends-W
    F2={x for x in ends&W if arms[x]==2}
    A=(ends&W)-F2
    M={x for x in deg2&W if arms[x]==0}
    P=(deg2&W)-M
    a,f,u,m,w,v,y=map(len,(A,F2,U,M,P,deg2-W,C-W-ends-deg2))
    assert (L,e,h)==(a+f+u,2*L+m+w+v,u+v+y)
    strong=M|F2
    weak=P|U
    marks=strong|weak
    root=min(ends)
    seen={root}
    order=[root]
    children={x:[] for x in V}
    roots=[root]
    k=0
    charged={}
    for x in order:
        for i,path in S[x].items():
            if i in seen:continue
            seen.add(i)
            order.append(i)
            if B.intersection(path):
                roots.append(i)
                continue
            if path and x not in U and i not in U:
                k+=1
                if i in W:charged[i]=path[-1]
            j=x
            for nxt in path+[i]:
                children[j].append(nxt)
                j=nxt
    d,p=len(charged),len(roots)
    assert k<=d+v+y and p<=1+b-2*f-w
    T=L-2+v+2*k
    groups=[]
    def close(ms,path,pair=False):
        sites=path.copy()
        if pair:sites=ms.copy()
        else:
            while True:
                extra={i for i in sites-ms if len(H[i]&sites)<=1}
                if not extra:break
                sites-=extra
        weights={i:(2 if i in strong else 1) for i in ms}
        if not sites&W:
            assert ms<=U and len(sites & (C-W-ends-deg2))>=len(ms)-2
            stats['unseen_groups']+=1
            return
        stats['group_of_'+str(len(ms))]+=1
        groups.append((weights,sites))
    for start in roots:
        wave=[start]
        for i in wave:wave.extend(children[i])
        rem={}
        for i in reversed(wave):
            ms=marks&{i}
            path=ms.copy()
            for j in children[i]:
                jm,jp=rem[j]
                if jm:
                    ms.update(jm)
                    path.update(jp)
                    path.add(i)
            assert len(ms)<=4
            pair=False
            if len(ms)==2 and ms<=strong:
                l,r=ms
                pair=(l in H[r] or bool(H[l]&H[r]))
            if pair or len(ms)>=3:
                close(ms,path,pair)
                ms,path=set(),set()
            rem[i]=ms,path
        ms,path=rem[start]
        if start!=root and len(ms)==2 and ms&strong:
            if start in strong:
                assert start in ms
                groups.append(({start:3},{start}))
                stats['bonus_single']+=1
            elif start in weak:
                assert start in P and start in ms
                other=next(iter(ms-{start}))
                if other in H[start] or H[start]&H[other]:
                    groups.append(({start:2,other:2},ms.copy()))
                    stats['bonus_pair']+=1
                else:stats['remaining_far_pair']+=1
            else:
                weights={i:(2 if i in strong else 1) for i in ms}
                weights[start]=1
                groups.append((weights,path.copy()))
                stats['bonus_triple']+=1
    used=set()
    for weights,sites in groups:
        assert not (sites & (used | A | leaves | B))
        assert sites&W
        used.update(sites)
        if full:check_group(H,weights,sites)
    g=len(groups)
    R=e+b+a+g
    assert 3*(m+f)+w+u<=7*g+T+3*p+1+3*y,(H,W,locals())
    assert 7*(3*R-2*n)>=n+24-3*(b+h+2*d)+6*f+3*w+3*y
    assert max(10*3*R,10*(2*n+b+2+h+2*d))>=21*n
    stats['weak_arms']+=w
    stats['double_blocked']+=f
    stats['unobserved_tips']+=u
    return R,charged,b,h,k

def dimensions(H,W,charged):
    # Each feasible local assignment on H extends through its free edges.
    # Build a pivot minor first and then independently eliminate all hidden sites.
    col={}
    stack=[(0,None)]
    for v,w in stack:
        cs=iter(sorted(set(range(3))-({col[v,w]} if w!=None else set())))
        for u in sorted(H[v]):
            if u!=w:
                col[v,u]=col[u,v]=next(cs)
                stack.append((u,v))
    targets={v:i for i,v in enumerate(sorted(set(range(len(H)))-W))}
    branch=[v for v in range(len(H)) if len(H[v])==3]
    hidden=[v for v in branch if v not in W]
    # In order of increasing rooted depth, take the two pivot rows
    # at each charged junction and columns at its selected connector.
    # Connector columns can be selected independently per edge.
    pivots={}
    for v,u in charged.items():
        mat=F.M[col[v,u]]
        for j,k in ((0,1),(0,2),(1,2)):
            if (mat[0][j]*mat[1][k]-mat[0][k]*mat[1][j])%F.p:
                pivots[v]=(u,(j,k))
                break
    for v in hidden:pivots[v]=(v,(0,1))
    assert len(pivots)==len(hidden)+len(charged)
    assert len({i for i,js in pivots.values()})==len(pivots)
    lam={v:F.MODES[0] for v in branch}
    def block(rows,v):
        terms=[(targets.get(v),F.D(lam[v]))]+[(targets.get(u),F.M[col[v,u]]) for u in H[v]]
        F.push(rows,3*len(targets),terms)
    def minor(ordered):
        rows=[]
        keep=[]
        for v in ordered:
            block(rows,v)
            u,js=pivots[v]
            keep.extend(3*targets[u]+j for j in js)
        return F.rank([[r[i] for i in keep] for r in rows])==len(keep)
    order=list(charged)
    assert minor(order)
    for v in hidden:
        order.append(v)
        for q in F.MODES:
            lam[v]=q
            if minor(order):break
        else:raise AssertionError('no allowable diagonal found')
        stats['chosen_'+str(lam[v])]+=1
    rows=[]
    for v in branch:block(rows,v)
    return 3*len(W)-len(rows)+F.rank(rows)

def run(H,W,label):
    stats[label+'_windows']+=1
    n=len(W)
    R,charged,b,h,k=route(H,W,True)
    Ds=[dimensions(H,W,charged)]
    d=len(charged)
    delta=max(Ds)-2*n
    assert delta>=b+2+h+2*d or len(H)==1
    assert 10*max(max(Ds),3*R)>=21*n
    assert max(max(Ds),3*R)<=3*n
    f=Fraction(max(max(Ds),3*R),3*n)
    if label not in worst or f<worst[label][0]:
        worst[label]=[f,dict(rate=str(f),sites=n,hull=len(H),R=R,dimensions=Ds,
                         edges=[[i,j] for i in range(len(H)) for j in sorted(H[i]) if j>i],window=sorted(W))]
    stats['windows_with_gap_link']+=int(k>0)
    stats['windows_charging_present_junction']+=int(d>0)
    stats['windows_with_absent_junction']+=int(h>0)

def tags():
    for x,y,a,b in product(range(3),repeat=4):
        fits=[]
        for i,j,k,l in product(range(3),repeat=4):
            if (x-i-k)%3==(y-j+l)%3==(a-i-j)%3==(b-k-l)%3==0:
                fits.append((i,j,k,l))
        assert len(fits)==1
        stats['tag_problems']+=1

def main():
    random.seed(4927)
    tags()
    data={'field':F.p,'endpoint_tests':F.checks()}
    shapes=Counter()
    for H in trees(12):
        shapes[len(H)]+=1
        leaf={u for u in range(len(H)) if len(H[u])<=1}
        for sub in masks(set(range(len(H)))-leaf):
            run(H,leaf|sub,'exhaustive')
    for i in range(900):
        size=random.randrange(13,93)
        H=[set()]
        for j in range(1,size):
            H=add(H,random.choice([u for u in range(j) if len(H[u])<3]))
        density=random.random()
        W={v for v in range(size) if len(H[v])<=1 or random.random()<density}
        run(H,W,'random')
    # Trees with many degree-three vertices and no subdivision.
    for i in range(400):
        H=[{1},{0}]
        for _ in range(random.randrange(5,47)):
            v=random.choice([w for w in range(len(H)) if len(H[w])==1])
            H=add(add(H,v),v)
        W={v for v in range(len(H)) if len(H[v])==1 or random.random()>.05}
        run(H,W,'branching')
    data.update(shapes=dict(shapes),counts=dict(stats),lowest={label:v[1] for label,v in worst.items()})
    print(shapes,stats,{k:v[0] for k,v in worst.items()},sep='\n')
    Path('results.json').write_text(json.dumps(data,indent=2)+'\n')
if __name__=='__main__':main()
