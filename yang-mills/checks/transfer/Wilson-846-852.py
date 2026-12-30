"""Exact six-bit tests. The hidden sign is integrated out."""
from fractions import Fraction as F
from itertools import product
from math import prod
def test(t,u):
    rows=list(product((-1,1),repeat=7))
    w=[sum(prod(1+t*z*x for x in r[:6]) for z in (-1,1))*(1+u*r[0]*r[-1])/256 for r in rows]
    assert sum(w)==1
    def sub(a,b): return [x-y for x,y in zip(a,b)]
    def norm(a): return sum(p*x*x for p,x in zip(w,a))
    def proj(a,keep):
        keys=[tuple(r[i] for i in keep) for r in rows]
        m={}; n={}
        for k,p,x in zip(keys,w,a):
            m[k]=m.get(k,0)+p
            n[k]=n.get(k,0)+p*x
        return [n[k]/m[k] for k in keys]
    f=[sum(r[:6]) for r in rows]
    y=proj(f,[6]); I=norm(f); loss=norm(sub(f,y))
    gs=[]; v=f; acc=0
    for i in range(6):
        keep=[j for j in range(7) if j!=i]
        gs.append(proj(f,keep))
        new=proj(v,keep)
        acc+=norm(sub(v,new)); v=new
        assert acc+norm(sub(v,y))==loss
    avg=[sum(col)/6 for col in zip(*gs)]
    a=sum(norm(sub(f,g)) for g in gs)/6
    b=norm(sub(f,avg))
    assert a+sum(norm(sub(g,avg)) for g in gs)/6+norm(sub(avg,y))==loss
    assert 0<a<=a*a/b<=loss
    print(t,u,*[round(float(x/I),7) for x in (a,a*a/b,acc,loss)])
print("bias channel one ratio sweep loss (normalized)")
for t,u in product([F(0),F(2,3),F(19,20)],[F(0),F(3,4)]): test(t,u)
