from itertools import product,combinations
from collections import Counter
from fractions import Fraction as Q
from math import factorial as fact,comb
def calc(sizes,periodic=False):
    links=set();faces=set();cubes=[]
    def step(x,i):
        y=list(x); y[i]=(y[i]+1)%sizes[i];return tuple(y)
    def face(x,i,j):
        return frozenset([(x,i),(x,j),(step(x,i),j),(step(x,j),i)])
    for x in product(*map(range,sizes)):
        axes=[i for i in range(3) if periodic or x[i]+1<sizes[i]]
        links.update((x,i) for i in axes)
        faces.update(face(x,i,j) for i,j in combinations(axes,2))
        if len(axes)==3:
            cubes.append(set(face(y,i,j) for i,j,k in [(0,1,2),(1,2,0),(2,0,1)] for y in [x,step(x,k)]))
    pairs=Counter();deg=Counter();inc=Counter()
    for a,b in combinations(faces,2):
        if a&b:
            assert len(a^b)==6
            pairs[a^b]+=1;deg.update([a,b])
    assert max(pairs.values())<=1
    for cube in cubes:
        assert len(cube)==6
        inc.update(cube)
    rows=Counter(2*deg[a]+5*inc[a] for a in faces)
    print(sizes,periodic,len(links),len(faces),len(pairs),len(cubes),dict(rows))
    if periodic:assert set(rows)=={34} and len(pairs)==6*len(faces)
for sizes in [(4,2,1),(3,3,1),(2,2,2)]:calc(sizes)
calc((8,8,8),True)
# Exact total Taylor cutoffs m=l=4, beta=1
def mul(a,b):
    return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(5)]
def moment(j):
    return Q(0) if j%2 else Q(comb(j,j//2),1+j//2)
def series(j):
    return [moment(i+j)/(2**i*fact(i)) for i in range(5)]
def base(n):
    return [Q(n**j,fact(j)) for j in range(5)]
def pw(n):
    if not n:return base(0)
    z=pw(n//2);z=mul(z,z)
    return z if n%2==0 else mul(z,series(0))
def matrix(n,p,inc):
    def spatial(*js):
        z=mul(base(p),pw(p-len(js)))
        for j in js:z=mul(z,series(j))
        return sum(z)
    t0=sum(mul(base(n),pw(n)));t4=Q(1,256)
    a=t0*spatial(); b2=t0*t4*spatial(1)**2
    o=spatial(1,1);d=spatial(2)
    h=t4*(d+(p-1)*o+5*inc*Q(1,256))
    assert h<a/2
    # Constant-to-face block norm is sqrt(p*b2), other offdiagonal is regular.
    assert o>0 and b2>0 and d>0
    residual=h-t4*d
    assert 0<residual<h<a
    from math import isqrt
    scale=10**24
    upper=Q(1+isqrt(int(scale**2*p*b2/a**2)),scale)+residual/a
    assert upper<1
    print('faces',p,'diameter',1,'relative discarded norm <=',upper,'approx',float(upper),'pivot >=',float(1-h/a))
for case in [(10,3,0),(12,4,0),(12,6,1),(1536,1536,2)]:
    matrix(*case)
