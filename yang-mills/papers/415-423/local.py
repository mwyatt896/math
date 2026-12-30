"""CDXX. Exact series bounds, link incidence and polynomial checks."""
from fractions import Fraction as F
from math import factorial as fac
from itertools import product

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

k, z = F(36,25), F(9,11)
n = 32


def bounds(d, jmax=20):
    # d = order of derivative of the uniform S^3 generating function.
    # For j >= 2, each of the d derivative factors in the ratio grows by <= 2.
    assert d in (0,1,2) and jmax >= 2
    def term(j):
        return ((k*k/4)**j * fac(2*j) /
                (fac(j)*fac(j+1)*fac(2*j-d)*k**d))
    lower = sum(term(j) for j in range((d+1)//2,jmax+1))
    ratio = (k*k/4)*2**d / ((jmax+1)*(jmax+2))
    assert 0 < ratio < 1
    return lower, lower + term(jmax+1)/(1-ratio)


a, b = bounds(0)
m = bounds(1)[0]/b
v = bounds(2)[1]/a
q = 1 - 1/b**2
boundary = (4-2*z)*m*m-z*v
exp_hi = sum((2*k)**j/fac(j) for j in range(31)) + (2*k)**31/fac(31)/(1-2*k/32)
margin = 2*q-z+2*exp_hi*(k*k/3)**n
assert q < F(39211,100000)
assert 2*F(39211,100000)-z+2*exp_hi*(k*k/3)**n < -F(33,1000)
assert boundary > F(9,1000)
print('SU(2) link q upper %.9f, exterior excess lower %.9f, polynomial upper %.9f'
      % (float(q),float(boundary),float(margin)))


def incident(link):
    x, d = link
    periods = (6,6,6,18)
    def step(y, direction, sign=1):
        p = list(y)
        p[direction] = (p[direction]+sign) % periods[direction]
        return tuple(p)
    result=set()
    for j in range(4):
        if j == d:
            continue
        for y in (x,step(x,j,-1)):
            result.add(frozenset(((y,d),(y,j),(step(y,j),d),(step(y,d),j))))
    assert len(result)==6 and all(link in p for p in result)
    return result


def rectangle(t):
    # Use positive representatives for undirected links.
    return {((i,j,0,t),d) for d in (0,1) for i,j in
            (product(range(2),(0,2)) if d == 0 else product((0,2),range(2)))}


u = ((0,0,0,3),0)
w = ((2,0,0,6),1)
minus = ((0,0,0,6),1)
assert u in rectangle(3) and {w,minus} <= rectangle(6)
assert not incident(u)&incident(w)
assert all(minus not in p for p in incident(u)|incident(w))
print('Two rectangle supports and 12 affected plaquettes checked.')


# Polynomials in the real quaternion coordinate t, low coefficients first.
N = n + 4
def zero():
    return [F(0)]*N


def mean(p):
    return sum(p[j]*fac(j)/(4**(j//2)*fac(j//2)*fac(j//2+1))
               for j in range(0,len(p),2))


def center(p):
    a=p[:]
    a[0]-=mean(a)
    return a


def sub(p,q):
    return [x-y for x,y in zip(p,q)]


def norm2(p):
    a=[F(0)]*(2*N-1)
    for i,x in enumerate(p):
        if x:
            for j,y in enumerate(p):
                if y:
                    a[i+j] += x*y
    return mean(a)


def lap(p):
    # Delta = (1-t^2) d^2/dt^2 - 3t d/dt
    out=zero()
    for j in range(1,N):
        out[j] -= j*(j+2)*p[j]
        if j>=2:
            out[j-2] += j*(j-1)*p[j]
    return out


def solve(p):
    assert mean(p)==0
    out=zero()
    residual=p[:]
    for j in range(N-1,0,-1):
        out[j]=-residual[j]/(j*(j+2))
        if j>=2:
            residual[j-2]-=j*(j-1)*out[j]
    assert lap(out)==p
    return center(out)


def drift(p):
    # grad H . grad p = k(1-t^2) p'(t)
    assert p[-1]==0
    out=zero()
    for j in range(1,N-1):
        out[j-1]+=k*j*p[j]
        out[j+1]-=k*j*p[j]
    return out


a=zero()
a[1]=F(1)
p=a[:]
potential=zero()
for count in range(n):
    g=solve(p)
    potential=[x+y for x,y in zip(g,potential)]
    new=[-x for x in center(drift(g))]
    assert norm2(new)<=k*k/3*norm2(p)
    r=center(sub(sub(a,lap(potential)),drift(potential)))
    assert r==new
    p=new
assert norm2(p)<=(k*k/3)**n*norm2(a)
print('All 32 radial divergence identities and Haar norm comparisons passed.')

# Use a large field where even the first raw step increases the residual.
k=F(7)
def apply(p):
    assert mean(p)==0
    return sub(p,[-x for x in center(drift(solve(p)))])


def adjoint(p):
    assert mean(p)==0 and p[-1]==0
    div=drift(p)
    for j in range(N-1):
        div[j+1]-=3*k*p[j]
    return sub(p,solve(div))


def inner(p,q):
    return (norm2(p)+norm2(q)-norm2(sub(p,q)))/2


L,M=6,1+5*3**14
assert norm2(sub(a,apply(a)))>norm2(a)
g=zero()
r=a[:]
for j in range(8):
    w=adjoint(r)
    assert inner(apply(w),r)==norm2(w)
    g=sub(g,[-x/(L*L) for x in w])
    rnext=sub(a,apply(g))
    assert norm2(rnext)<=(1-F(1,(L*M)**2))**2*norm2(r)
    r=rnext
print('Large-field radial residual squared ratio after 8 steps %.9f'%(float(norm2(r)/norm2(a))))
