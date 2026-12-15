"""Reference decoder for Corollary 5.2. Standard Python 3.9+ only.
Use decode(missing, exterior, tables(enumerate_words())). The exterior maps
each observed site to an integer in -6,...,6 as in local_star.py. This is a
promise decoder. It does not decide extendibility to a tiling of the plane.
"""
from collections import defaultdict, deque
from local_star import STAR, NEIGHBOURS, ORIGIN, enumerate_words

def add(x,y):
    return x[0]+y[0], x[1]+y[1]

def adjacent(site):
    return tuple(add(site,d) for d in NEIGHBOURS)

def tables(words):
    out=[]
    for j in range(6):
        table={}
        for w in words:
            key=w[1:j+1]+w[j+2:]
            assert table.setdefault(key,w[0])==w[0]
        assert len(table)==778
        out.append(table)
    return out

def decode(missing,exterior,lookup):
    remaining=set(missing)
    answer={}
    degree={p:sum(x in remaining for x in adjacent(p)) for p in remaining}
    queue=deque(p for p in remaining if degree[p]<=1)
    while queue:
        p=queue.popleft()
        nbr=adjacent(p)
        j=next((j for j,x in enumerate(nbr) if x in remaining),0)
        try:
            key=tuple(answer[x] if x in answer else exterior[x]
                      for k,x in enumerate(nbr) if k!=j)
            answer[p]=lookup[j][key]
        except KeyError as exc:
            raise ValueError("Missing reading or incompatible local data") from exc
        remaining.remove(p)
        for x in nbr:
            if x in remaining:
                degree[x]-=1
                if degree[x]==1: queue.append(x)
    if remaining: raise ValueError("The remaining graph contains a cycle")
    return answer

def test():
    words=enumerate_words()
    lookup=tables(words)
    for word in words:
        data=dict(zip(STAR,word))
        assert decode([ORIGIN],data,lookup)=={ORIGIN:word[0]}
    print("Single-site inputs:",len(words))
    # Join two local words only on their shared symbols. This superset of
    # genuine two-star patches suffices to exercise each possible decoder step.
    total=0
    for q in NEIGHBOURS:
        sites=[add(q,p) for p in STAR]
        common=sorted(set(sites)&set(STAR))
        right=defaultdict(list)
        for v in words:
            y=dict(zip(sites,v))
            right[tuple(y[i] for i in common)].append(y)
        for u in words:
            x=dict(zip(STAR,u))
            for y in right[tuple(x[i] for i in common)]:
                known={**x,**y}
                expected={p:known.pop(p) for p in (ORIGIN,q)}
                assert decode(expected,known,lookup)==expected
                total+=1
    print("Joined adjacent-site inputs across all six directions:",total)
    # A triangle is outside the promised family.
    try:
        decode(STAR[:3],{},lookup)
    except ValueError as exc:
        assert "cycle" in str(exc)
    else: raise AssertionError("Expected a cycle")
    print("Triangle correctly rejected by forest decoder.")

if __name__=="__main__": test()
