from itertools import product, combinations
from collections import Counter
from fractions import Fraction as F
for L in (4,6,8):
    counts=Counter()
    for x in product(range(L),repeat=3):
        def shift(i):
            return tuple((a+(j==i))%L for j,a in enumerate(x))
        for i,j in combinations(range(3),2):
            face=[(x,i),(shift(j),i),(x,j),(shift(i),j)]
            for u in face:
                for y,b in face:
                    if u==(y,b): continue
                    a=u[1]
                    for refined in (0,1):
                        def color(z,d):
                            t=tuple(v%2 for k,v in enumerate(z) if k!=d)
                            return d,t if refined else sum(t)%2
                        assert color(*u)!=color(y,b)
                        counts[refined,u,color(y,b)]+=1
    print(L,max(v for (r,u,c),v in counts.items() if r or u[1]!=c[0]))
    assert all(v<= (2 if r or u[1]!=c[0] else 4) for (r,u,c),v in counts.items())
# Binary analogue. Three correlated pairs and one shared hidden variable.
X=list(product((-1,1),repeat=6))
pairs=[(0,2),(1,4),(3,5)]
W={(x,h): (2+h)*__import__('math').prod((3+x[i]*x[j])*(2+h*x[i])*(2+h*x[j]) for i,j in pairs) for x in X for h in (-1,1)}
def update(f,B,pin=True):
    groups={}
    def key(x,h):return tuple(v for i,v in enumerate(x) if i not in B)+(h*pin,)
    for (x,h),w in W.items():
        s,t=groups.get(key(x,h),(0,0))
        groups[key(x,h)]=s+w*f[x],t+w
    means={k:F(s,t) for k,(s,t) in groups.items()}
    return {x:sum(W[x,h]*means[key(x,h)] for h in (-1,1))/(W[x,1]+W[x,-1]) for x in X}
def loss(f,g):
    return sum(w*f[x]*(f[x]-g[x]) for (x,h),w in W.items())
for n in range(1,64):
    f={x:sum((n>>i&1)*v for i,v in enumerate(x))**2+sum(x)*(n%5) for x in X}
    e=[loss(f,update(f,[i])) for i in range(6)]
    for i,j in pairs:
        a=loss(f,update(f,[i,j]))
        b=loss(f,update(f,[i,j],False))
        # Conditional binary pair correlation <= 1/3 (odds ratio 4).
        assert F(2,3)*a<=e[i]+e[j]<=2*a and a<=b
    g=f
    for r in range(1,4):
        for i in [0,1,2,3,4,5,5,4,3,2,1,0]:
            g=update(g,[i])
        assert 0<=loss(f,g)<=4*r*sum(e)
print("189 paired comparisons and 189 sweep inequalities passed")
