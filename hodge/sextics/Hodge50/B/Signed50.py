"""Independent exact B checks, with only the Python standard library.
The degree-six polynomial is real-scaled, in the order of increasing powers.
Discriminant from the norm of the derivative in its quotient algebra.
"""
from itertools import permutations

if not __debug__:
    raise RuntimeError("Enable assertions")


class Poly(dict):
    """Integer polynomials in the three letters a,b,c, or s,b,0."""

    def __add__(self, y):
        d = Poly(self)
        for key, val in const(y).items():
            d[key] = d.get(key, 0) + val
            if not d[key]:
                del d[key]
        return d

    __radd__ = __add__

    def __neg__(self):
        return Poly({k: -v for k, v in self.items()})

    def __sub__(self, y):
        return self + -const(y)

    def __rsub__(self, y):
        return const(y) + -self

    def __mul__(self, y):
        d = Poly()
        y = const(y)
        for (i,j,k), u in self.items():
            for (x,z,w), v in y.items():
                key = (i+x,j+z,k+w)
                d[key] = d.get(key, 0) + u*v
                if not d[key]:
                    del d[key]
        return d

    __rmul__ = __mul__

    def __pow__(self, n):
        assert n >= 0
        d = const(1)
        for _ in range(n):
            d = d * self
        return d


def const(v):
    return v if isinstance(v, Poly) else Poly({(0,0,0):v} if v else {})


a,b,c = [Poly({tuple(int(i == j) for i in range(3)):1}) for j in range(3)]
p = list(map(const, [-1,8,c,-b,-a,8,1]))
columns = [[i * p[i] for i in range(1,7)]]
for _ in range(5):
    x = columns[-1]
    columns.append([w - x[-1]*v for w,v in zip([const(0)]+x[:-1],p)])
disc = const(0)
for pi in permutations(range(6)):
    parity = sum(x > y for j,x in enumerate(pi) for y in pi[j+1:])
    term = const((-1)**(1+parity))
    for j,x in enumerate(pi):
        term = term * columns[j][x]
    disc += term
assert all(disc[(k,j,i)] == u for (i,j,k),u in disc.items())
assert max(i for i,j,k in disc) == 6

# Reduction by the relation a^2 = s*a - N/D via multiplying by D.
s = a
D = b + 4*s + 20
N = (b-64)*s**2 + (16*b-1420)*s + 9*b**2 - 160*b - 7900
# Multiply all terms a^i c^k by D^6. Factor out (a c)^min(i,k),
# then use (D a)^m and (D c)^m in the basis 1,a.
Ap,Cp = [(const(1),const(0))],[(const(1),const(0))]
for _ in range(6):
    x,y = Ap[-1]
    Ap.append((-N*y,D*(x+s*y)))
    x,y = Cp[-1]
    Cp.append((D*s*x+N*y,-D*x))
out = [const(0),const(0)]
for (i,j,k),val in disc.items():
    f = val*b**j * N**min(i,k) * D**(6-max(i,k))
    powers = Ap[i-k] if i >= k else Cp[k-i]
    for t in range(2):
        out[t] += f * powers[t]
# Candidate taken from the H49 signed cubic, rows indexed by s exponent.
rows = [
    [13785600000,2128960000,108508000,1023400,-87380,-2902,-27],
    [7028480000,810880000,25608800,-228320,-23884,-306],
    [1293568000,104422400,1528000,-54352,-1244],
    [111308800,5857280,4544,-2400,-4],
    [5447680,154112,-2080,-24],
    [161792,1024,-32],
    [2048],
]
R = Poly({(i,j,0):value for i,line in enumerate(rows) for j,value in enumerate(line)})
assert len(R) == 31 and out[0] == R**2 and not out[1]
print("Multiplication by derivative: scaled sextic D^6 disc = R^2,",len(disc),"terms before substitution")

# Quadratic extension Z[w]/(w^2+w-1). Pairs are encoded by N and I.
class Quad(tuple):
    def __new__(cls, x, y=0):
        return super().__new__(cls,(const(x),const(y)))
    def __add__(x,y):
        z,t = q(y)
        return Quad(x[0]+z, x[1]+t)
    __radd__ = __add__
    def __neg__(x):
        return Quad(-x[0],-x[1])
    def __sub__(x,y):
        return x+-q(y)
    def __rsub__(x,y):
        return -x+q(y)
    def __mul__(x,y):
        u,v = x
        z,t = q(y)
        return Quad(u*z+v*t,u*t+v*z-v*t)
    __rmul__ = __mul__
    def __pow__(x,n):
        u = Quad(1)
        for _ in range(n):
            u = u*x
        return u


def q(y):
    return y if isinstance(y, Quad) else Quad(y)


w = Quad(0,1)
A,B,C = Quad(a),Quad(b),Quad(c)
aa,bb,cc = 15+25*w-A,-40-B+2*w*A,-10-25*w+w**2*A-w*B+C
ss = aa+cc
S = (bb-64)*ss**2+(16*bb-1420)*ss+9*bb**2-160*bb-7900 - (bb+4*ss+20)*aa*cc
def low(u):
    return Poly({(i,j,k):v for (i,j,k),v in u.items() if 3*i+4*j+5*k <= 8})
assert low(S[0]) == 50*a*c - 80*b**2 and not low(S[1])
print("Five coincident roots: weight through eight is 50 AC - 80 B^2")
# Ray I, k=|I|. The largest pole order for the section p2 is 2k.
orders = [2*k + (6-k) - 1 - 2*k for k in range(1,6)]
assert min(orders) >= 0
print("Orders for the individual terms of p2 bounded below by",orders)

# The G polynomial gives an actual equation separating the exceptional curves.
tt = aa*cc
W = (8*tt**2+(4000+1600*ss+16*ss**2)*tt + 2055000+34900*bb-1930*bb**2
     -27*bb**3+495200*ss-8140*ss*bb+18*ss*bb**2+30000*ss**2
     -452*ss**2*bb+288*ss**3-4*ss**3*bb)


def wt10(u):
    return Poly({(i,j,k):v for (i,j,k), v in u.items() if 3*i+4*j+5*k <= 10})


H = W + 400*S
assert Quad(*(wt10(u) for u in H)) == (10000+5000*w)*C**2+(-108+324*w)*A**2*B
h = 6*w+8
assert 25*(2*w+1)*h**3*w**4 == 10000+5000*w
assert 27*(2*w+1)*h**2*w**6 == 5*(-108+324*w)
print("Regular root on the fivefold collision: coefficients 25 and 27/5 times 2w+1")
