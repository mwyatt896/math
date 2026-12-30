"""Direct four-section pairing over a split prime, with no character blocks."""
from itertools import product,combinations_with_replacement
from math import prod
assert __debug__
p=61
iv=lambda a:pow(a,-1,p)
i=next(a for a in range(1,p) if a*a%p==p-1)
w=next(a for a in range(1,p) if a*a%p==p-5)
z=next(a for a in range(2,p) if a**3%p==1)
t=(-20*iv(w))%p
assert (t*t+80)%p==0 and pow(t,6,p)!=1
print('Field, i, W0, cube root, t:',p,i,w,z,t,flush=True)
nodes=[]; lam=[]; T=[]
for xs in product([0,1,-1,i,-i],repeat=6):
    k=sum(x!=0 for x in xs)
    if k not in (2,4) or sum(x*x for x in xs)%p or next(x for x in xs if x)!=1: continue
    nodes.append(xs);lam.append(iv(3));T.append((-45*iv(30) if k==2 else 5*iv(360))%p)
assert len(nodes)==390
for j in range(6):
    for signs in product((1,-1),repeat=5):
        if prod(signs)!=1:continue
        nodes.append(tuple(a*(w if b==j else 1) for b,a in enumerate((1,)+signs)))
        lam.append(iv(63));T.append(iv(9*96))
assert len(set(nodes))==len(nodes)==486
powers=[(0,*v,(-sum(v))%3) for v in product(range(3),repeat=4)]
mon=[m for m in combinations_with_replacement(range(6),6) if max(m.count(a) for a in m)<=4]
assert len(mon)==426
D=[3402*a*b%p for a,b in zip(T,lam)]
# Cubes on translated coefficients are one. Source points x map to y_j=z^(2u_j) x_j.
# At y the image quadric is f_u=Σ z^(-4u_j)y_j² and the multiplier is unchanged.
B=[[0]*426 for _ in mon]
for k,mult in ((0,1),(27,1),(46,1),(5,4)):
    u=powers[k]; g=[pow(z,2*r,p) for r in u]
    coeff=[iv(a*a) for a in g]
    pts=[tuple(a*b%p for a,b in zip(y,g)) for y in nodes]
    for y,l in zip(pts,lam):
        assert (sum(x**6 for x in y)-6*t*prod(y))%p==0
        assert sum(a*x*x for a,x in zip(coeff,y))%p==0
        for j,x in enumerate(y):
            assert (2*coeff[j]*x-6*l*(x**5-t*prod(y[:j]+y[j+1:])))%p==0
    # Full 426 x 486 evaluation, re-evaluated on each translated node list.
    ev=[[prod(y[j] for j in a)%p for y in pts] for a in mon]
    for a,r in enumerate(ev):
        terms=[(j,mult*x*D[j]%p) for j,x in enumerate(r) if x]
        for b,s in enumerate(ev[:a+1]):
            B[a][b]=(B[a][b]+sum(wt*s[j] for j,wt in terms))%p
            B[b][a]=B[a][b]
    print('translate',k,u,'weight',mult,'checked',len(pts),'points',flush=True)
det=1
for j in range(len(B)):
    k=next((i for i in range(j,len(B)) if B[i][j]),None)
    assert k is not None,('singular',j)
    if k!=j:
        B[k],B[j]=B[j],B[k]
        det=-det
    det=det*B[j][j]%p
    row=[x*iv(B[j][j])%p for x in B[j][j:]]
    for l in range(j+1,len(B)):
        a=B[l][j]
        if a:
            B[l][j:]=[(x-a*y)%p for x,y in zip(B[l][j:],row)]
print('determinant modulo',p,'=',det,'rank',len(B))
assert det==31
