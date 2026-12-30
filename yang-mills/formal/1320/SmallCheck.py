"""Exact Jacobian rank certificate for elementary Wilson loops and a 1 by 2 rectangle.
All rational quaternions are represented in their reduction modulo a prime.
The rank test concerns only finite-dimensional local observables.
"""
from itertools import product, combinations
from math import isqrt
P=1000003
assert all(P%i for i in range(2,isqrt(P)+1))
def step(x,a,h=1):
    return tuple(v+h*(i==a) for i,v in enumerate(x))
def loop(x,a,b,n=1):
    path=[]
    for i in range(n):
        path.append(((x,a),1)); x=step(x,a)
    path.append(((x,b),1)); x=step(x,b)
    for i in range(n):
        x=step(x,a,-1); path.append(((x,a),-1))
    x=step(x,b,-1);path.append(((x,b),-1))
    return path
D=4
core=[x for x in product(range(2),repeat=D) if x[3]==0 and not (x[1] and x[2])]
active=sorted({(step(x,a,h),a) for x in core for a in range(D) for h in [-1,0]})
idx={e:3*i for i,e in enumerate(active)}
plaquettes=[loop(x,a,b) for x in product(range(-1,2),repeat=D) for a,b in combinations(range(D),2) if any(e in idx for e,s in loop(x,a,b))]
assert len(active)==41 and len(plaquettes)==104
rect=loop((0,)*D,0,1,2)
all_edges=sorted({e for path in plaquettes+[rect] for e,s in path})
def mul(q,r):
    a,b,c,d=q
    e,f,g,h=r
    return ((a*e-b*f-c*g-d*h)%P,(a*f+b*e+c*h-d*g)%P,(a*g-b*h+c*e+d*f)%P,(a*h+b*g-c*f+d*e)%P)
def conj(q):return (q[0],-q[1],-q[2],-q[3])
state=1729
def draw():
    global state
    state=state*48271%2147483647
    return state%33-16
def quat():
    x,y,z=draw(),draw(),draw()
    s=x*x+y*y+z*z; assert 0<1+s<P
    return tuple((v*pow(1+s,-1,P))%P for v in (1-s,2*x,2*y,2*z))
U={e:quat() for e in all_edges}
one=(1,0,0,0)
assert all(mul(q,conj(q))==one for q in U.values())
def reading(path,var=None):
    v=one
    for e,s in path:
        q=U[e]
        if var and e==var[0]:
            q=mul(tuple(int(i==var[1]+1) for i in range(4)),q)
        v=mul(v,q if s==1 else conj(q))
    return v[0]
def gradient(path):
    assert len(set(e for e,s in path))==len(path)
    return {idx[e]+j:reading(path,(e,j)) for e,s in path if e in idx for j in range(3)}
basis={}
def append(row):
    while row:
        i=min(row)
        c=row[i]
        if c==0: del row[i]; continue
        if i not in basis:
            inv=pow(c,-1,P)
            basis[i]={j:(b*inv)%P for j,b in row.items() if b}
            return True
        for j,b in basis[i].items():
            row[j]=(row.get(j,0)-c*b)%P
    return False
print('prime',P,'active',len(active),'variables',3*len(active),'all edges',len(all_edges))
for path in plaquettes:append(gradient(path))
print('incident plaquette count',len(plaquettes),'rank',len(basis))
print('rectangle independent',append(gradient(rect)),'augmented rank',len(basis))
assert len(basis)==105
selected=[rect]
for x in product(range(-1,2),repeat=4):
    for a in range(4):
        for b in range(4):
            if a==b: continue
            path=loop(x,a,b,2)
            if not all(e in U for e,s in path):continue
            if append(gradient(path)):selected.append(path)
print('independent rectangles',len(selected),'total rank',len(basis))
assert len(basis)==105
