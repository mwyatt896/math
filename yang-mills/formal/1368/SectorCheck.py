from itertools import product
G=range(8)
def parity(x): return bin(x).count("1")%2
for A in range(256):
    s=bin(A).count("1")
    q=[sum((-1)**parity(c&g) for g in G if A>>g&1) for c in G]
    assert q[0]==s and sum(x*x for x in q)==8*s
    for B in range(256):
        t=bin(B).count("1")
        exits=bin(A & ~B).count("1")
        assert int(s>0 and t==0)<=exits
        assert sum(t<j<=s for j in range(1,9))<=exits
print("256 orbit Fourier decompositions and 65536 ordered crossing pairs passed")
for u,v,w in product(G,repeat=3):
    span={a*u^b*v^c*w for a,b,c in product(range(2),repeat=3)}
    dual=[z for z in G if not any(parity(z&h) for h in (u,v,w))]
    for chi in G: assert (chi not in span)==any(parity(z&chi) for z in dual)
print("512 winding generator triples times 8 charges passed")
