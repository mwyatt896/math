"""Check the mixed derivative that isolates a single spatial rectangle."""
from itertools import product
from pathlib import Path
for prime,seed in [(1000003,1729),(1000033,9371)]:
    script=Path("StarBase.py").read_text().split("print('prime'")[0]
    exec(script.replace("P=1000003","P="+str(prime)).replace("state=1729","state="+str(seed)))
    far=((2,0,0),1)
    assert all(far not in dict(p) for p in plaquettes)
    rectangles=[loop(x,a,b,2) for x in product(range(-2,1),repeat=3)
                for a,b in product(range(3),repeat=2) if a!=b and
                any(e in idx for e,s in loop(x,a,b,2))]
    assert len(rectangles)==36
    assert [p for p in rectangles if far in dict(p)]==[rect]
    for p in plaquettes:assert append(gradient(p))
    u=U[far]
    for i in range(1,4):
        U[far]=mul(tuple(int(j==i) for j in range(4)),u)
        if append(gradient(rect)):
            break
    assert len(basis)==13
    print(prime,"mixed rank",len(basis),"axis",i,"pivots",sorted(basis))
for L in range(5,10):
    def fold(e):return tuple(a%L for a in e[0]),e[1]
    act=set(map(fold,active))
    hit=[(x,a,b) for x in product(range(L),repeat=3) for a,b in product(range(3),repeat=2) if a!=b and
         (lambda links:far in links and not links.isdisjoint(act))({fold(e) for e,s in loop(x,a,b,2)})]
    assert hit==[((0,0,0),0,1)]
print('checked 36 incident rectangles, periodic sides 5 through 9')
