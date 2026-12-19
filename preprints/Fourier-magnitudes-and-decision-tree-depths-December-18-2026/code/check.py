"""Exact certificate for the 21-input example. Python 3.10+, no dependencies."""
from collections import Counter
from itertools import product

def require(test):
    if not test:
        raise ValueError("invalid certificate")

addresses = list(product((0, 1), repeat=5))
def free(box, x):
    t,a,b,c,d = x
    if box == 'F':
        return ('b' if c else 'a') if not t else ('d' if a else 'c')
    if (c,d) == (0,0): return 'b'
    if (b,d) == (0,1): return 'c'
    if (b,c) == (1,1): return 'd'
    return 'a'

def matching(box):
    edges = set()
    for x in addresses:
        v=free(box,x)
        i='tabcd'.index(v)
        other = x[:i]+(1-x[i],)+x[i+1:]
        require(free(box,other)==v)
        edges.add((v,tuple(sorted((x,other)))))
    require(Counter(v for v,e in edges)==dict.fromkeys("abcd",4))
    require(Counter(x for v,e in edges for x in e)==Counter(addresses))
    return [edge for _,edge in sorted(edges)]

def spectrum(edges,t=None):
    # Each term is one data sign times one address indicator.
    # Coefficients below are multiplied by the size of the address cube.
    out={}
    coords="tabcd" if t is None else "abcd"
    for j,edge in enumerate(edges):
        for mask in product((0,1),repeat=len(coords)):
            label=frozenset([f"y{j}"]+[v for v,m in zip(coords,mask) if m])
            coefficient=sum((-1)**sum(x['tabcd'.index(c)] for c,m in zip(coords,mask) if m)
                            for x in edge if t is None or x[0]==t)
            if coefficient: out[label]=coefficient
    return out

def top(spec):
    degree=max(map(len,spec))
    common=set.intersection(*(set(s) for s in spec if len(s)==degree))
    return degree,common

f,g=matching('F'),matching('G')
sf,sg=map(spectrum,(f,g))
require({k:abs(v) for k,v in sf.items()} == {k:abs(v) for k,v in sg.items()})
require(len(sf)==256 and all(abs(v)==2 for v in sf.values()))
require(top(sf)[0]==5 and top(sg)==(5,{'t'}))
for t in [0,1]:
    require(top(spectrum(g,t))==(4,set()))
# F tree tests t, then c or a, and both other non-free address coordinates.
for x in addresses:
    t,a,b,c,d=x
    skip=(2 if c else 1) if not t else (4 if a else 3)
    observed=set(range(5))-{skip}
    require({0,1 if t else 3}<=observed)
    consistent={j for j,e in enumerate(f) for y in e if all(y[i]==x[i] for i in observed)}
    require(len(consistent)==1)
print("Two perfect matchings. All 256 nonzero labeled magnitudes equal 1/16.")
print("Counts by degree:",[sum(len(s)==i for s in sf) for i in range(1,6)])
print("F has a five-query tree. G has only root t at depth five, then no valid root.")
