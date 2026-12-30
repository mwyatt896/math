"""Audit Lean's concrete square rows against all even sign lifts and all ordinary monomials.
Use only Python's exact integer and rational arithmetic. A pair records coefficients
in the basis 1, i or 1, sqrt(-5), separately on each orbit.
"""
from itertools import product,permutations
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from math import prod
import re
assert __debug__
src=Path(__file__).with_name("Normalized.lean").read_text()

def rows(k,pattern):
    block=src.split(f"def rows{k} : List (Six Int) := [")[1].split("]")[0]
    ys=[tuple(map(int,z.split(','))) for z in re.findall(r'⟨([^⟩]+)⟩',block)]
    expected={z for z in permutations(pattern) if k==6 or next(t for t in z if t)==1}
    assert len(ys)==len(set(ys)) and set(ys)==expected
    out=Counter()
    for y in ys:
        for s in product((1,-1),repeat=5):
            signs=s+(prod(s),)
            x=tuple((0 if not a else (2 if a<0 else 1)*b) for a,b in zip(y,signs))
            if next(t for t in x if t)<0:x=tuple(-z for z in x)
            assert all((0 if not v else (1 if abs(v)==1 else -5 if k==6 else -1))==z for v,z in zip(x,y))
            if k==6:assert prod(x)==2
            out[x]+=1
    return out

def exps(d,n=6):
    if n==1: yield (d,)
    else:
        for j in range(d+1):
            for z in exps(d-j,n-1):yield (j,)+z

def value(e,x,rad):
    n=0;s=1
    for j,a in zip(e,x):
        if not j: continue
        if not a:return 0,0
        if a<0 and j%2:s=-s
        if abs(a)==2:n+=j
    s*=rad**(n//2)
    return (0,s) if n%2 else (s,0)

groups=[rows(2,(1,-1,0,0,0,0)),rows(4,(1,1,-1,-1,0,0)),rows(6,(1,1,1,1,1,-5))]
assert [(len(z),set(z.values())) for z in groups]==[(30,{16}),(360,{4}),(96,{2})]
print('Projective orbit sizes and multiplicities',[(len(z),next(iter(z.values()))) for z in groups])
for d,wt in [(4,[-54,2,7]),(8,[-162,6,1])]:
    count=0
    for e in exps(d):
        a=b=c=0
        for group,rad,weight in zip(groups,[-1,-1,-5],wt):
            for x,m in group.items():
                u,v=value(e,x,rad)
                a+=weight*m*u
                if rad==-1:b+=weight*m*v
                else:c+=weight*m*v
        assert a==b==c==0,(d,e,a,b,c)
        count+=1
    print('degree',d,'annihilated',count)
    assert count==(126 if d==4 else 1287)
target=sum(m*value((2,)*6,x,-5)[0] for x,m in groups[-1].items())
assert target==-960 and F(target,63*54*32)==F(-5,567)
print('Target with denominators cleared',target,'normalized',F(target,63*54*32))
assert -135*2+15*4+7*630==4200
print('Incorrect untransported readout on p4',4200)
