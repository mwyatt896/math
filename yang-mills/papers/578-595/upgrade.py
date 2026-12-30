"""XXIV, DLXXXII. Check relaxed slot paths in units of .01 powers of s."""
from collections import deque

# state: counts of ordinary, strip and inactive slots, then a flag
# tracking a prefix of first-order strip creations from the two sources.
def edges(state):
    x, l, u, prefix = state
    if x+l==0:
        return
    d=0 if x else 35
    x-=d==0
    l-=d==35
    yield (x,l,u+1,0),40-d,'defect'
    yield (x+1,l+1,u,min(2,prefix+1) if prefix else 0),20-d,'strip'
    yield (x+2,l,u,0),85-d,'two ordinary'
    # Higher orders cannot give a path below .80 in this prefix search.
    for a in range(2,6):
        yield (x+a+1,l,u,0),85*a-100-d,'higher'
    for i,(count,price) in enumerate([(x,0),(l,35),(u,40)]):
        if not count:
            continue
        new=[x,l,u,0]
        new[i]-=1
        if i==0:
            saved=100 if prefix==2 else 0
        elif i==1:
            saved=65-d
        else:
            saved=260-d
        yield tuple(new),saved,'leading'
        for a in range(1,6):
            yield tuple([new[0]+a]+new[1:]),85*a-d-price,'positive'

start=(2,0,0,1)
best={start:0}
queue=deque([start])
while queue:
    state=queue.popleft()
    for out,cost,kind in edges(state):
        if cost<0:
            assert kind=='strip' and cost==-15 and out[0]==1
            assert min(c for _,c,_ in edges(out))>=20
        # Later gains can have at most one unmatched negative row.
        value=best[state]+cost
        if value<=95 and value<best.get(out,1000):
            best[out]=value
            queue.append(out)
assert best[0,0,2,0]==80
print("Relaxed paths visited:",len(best))
print("Smallest two-survivor saving:",best[0,0,2,0]/100)
