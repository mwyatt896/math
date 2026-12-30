"""Supplement XV. Small finite checks of the four-dimensional anchored mesh.
These are algebraic checks, not a test of a continuum mass gap.
"""
from collections import Counter
from itertools import permutations, product
import numpy as np
rng = np.random.default_rng(484)

# Coordinates in order x,y,z,t. A width of 0 represents only the final cap.
def advance(x, j):
    return x[:j] + (x[j]+1,) + x[j+1:]

def word(x, order):
    return [i for i in order for _ in range(x[i])]

def filling(x, i, H, order):
    """Lift the link and both anchoring words in the box of its tail.
    The data for each interchange are prefix word, base site, and axes.
    """
    u = word(x, order) + [i]
    cross = x[i]+1 == H[i]
    y = list(advance(x, i))
    if cross:
        y[i] = 0
    target = ([i]*H[i] if cross else []) + word(y, order)
    # First move the final i past later axes, then slide the entire run
    # of i to the front for crossing links.
    seen=set()
    def swap(j):
        a,b=u[j:j+2]
        assert a!=b and i in (a,b)
        p=u[:j]
        z=tuple(p.count(k) for k in range(4))
        assert cross or z[i]==x[i]
        f=(z,min(a,b),max(a,b))
        assert f not in seen
        seen.add(f)
        u[j:j+2]=[b,a]
        return p,z,a,b
    j=len(u)-1
    while j and order.index(u[j-1])>order.index(i):
        yield swap(j-1)
        j-=1
    if cross:
        start=j-x[i]
        for k in range(H[i]):
            for l in range(start+k,k,-1):
                yield swap(l-1)
    assert u==target

def edge_type(x,i,H,order):
    # Within a lifted box, coordinates at the far boundary belong to the
    # next box. At t=d the same rule starts the terminal spatial layer.
    residue=tuple(0 if x[j]==H[j] else x[j] for j in range(4))
    if x[i]+1==H[i]:
        return 'anchor' if sum(residue)==residue[i] else 'free'
    return 'forest' if not any(residue[j] for j in order[order.index(i)+1:]) else 'free'

def geometry(H,order,h):
    counts=Counter()
    n=0
    for x in product(*(range(max(1,t)) for t in H)):
        for i in range(4 if H[3] else 3):
            n+=1
            faces=list(filling(x,i,H,order))
            assert bool(faces)==(edge_type(x,i,H,order)=='free')
            assert len(faces)<=16*h**2
            for _,z,a,b in faces:
                counts[(z,min(a,b),max(a,b))]+=1
                assert all(z[k]+(k in (a,b))<=H[k] for k in range(4))
    # For each of the two axes and each of crossing/staying, at most
    # (2h)^3 choices of the other coordinates.
    assert max(counts.values())<=4*(2*h)**3
    return n

ne=0
for h in (2,3,4):
    for order in permutations(range(4)):
        ne+=geometry((h,h+1,h,h+1),order,h)
        ne+=geometry((h,h+1,h,0),order,h)
    for H in product((h,2*h),repeat=4):
        ne+=geometry(H,(3,0,1,2),h)
print("four-dimensional box and terminal-cap edges:",ne)

# Noncommuting ordered products with exact first and second matrix
# derivatives along one-parameter subgroups in exponential coordinates.
I=np.eye(2,dtype=complex)
O=np.zeros_like(I)
identity=(I,O,O)
def mul(U,V):
    a,b,c=U; x,y,z=V
    return a@x, a@y+b@x, c@x+2*b@y+a@z
def adj(U):
    return tuple(a.conj().T for a in U)
def norm(A):
    return np.linalg.norm(A,'fro')/np.sqrt(2)
def axis():
    z=rng.standard_normal(3)
    a,b,c=z/np.linalg.norm(z)
    return np.array([[1j*a,b+1j*c],[-b+1j*c,-1j*a]])
def su(H,s):
    return np.cos(s)*I+np.sin(s)*H
def jet(x,i):
    if (x,i) in cache:
        return cache[x,i]
    typ=edge_type(x,i,shape,order)
    base=I
    if x[i]+1==shape[i]:
        if i not in anchored:
            anchored[i]=su(axis(),rng.uniform(-eps,eps))
        base=anchored[i]
    if typ=='forest':
        out=identity
    elif typ=='anchor':
        out=base,O,O
    else:
        L=axis()
        r=rng.uniform(-eps,eps)
        # On spatial cap links freeze the variation.
        v=0.0 if (x[3] in caps and i!=3) else rng.uniform(-1.,1.)
        U=su(L,r)@base
        out=U,v*L@U,-v*v*U
    cache[x,i]=out
    return out
def transport(p):
    z=(0,0,0,0)
    Q=identity
    for i in p:
        Q=mul(Q,jet(z,i)); z=advance(z,i)
    return Q,z


nfaces=npaths=rotating=0
eps=.001
for perm in permutations(range(3)):
    order=(3,)+perm
    for shape,caps in [((3,2,3,2),{0}),((2,3,2,3),{3}),((3,2,2,0),{0})]:
        cache={}
        anchored={}
        for x in product(*(range(max(1,t)) for t in shape)):
            for i in range(4 if shape[3] else 3):
                prod=identity
                rhs=0.
                for p,z,a,b in filling(x,i,shape,order):
                    nfaces+=1
                    P,start=transport(p)
                    assert start==z
                    e1,e2=jet(z,a),jet(advance(z,a),b)
                    e3,e4=jet(z,b),jet(advance(z,b),a)
                    F=mul(mul(e1,e2),adj(mul(e3,e4)))
                    C=mul(mul(P,F),adj(P))
                    prod=mul(prod,C)
                    # The conjugation rotation matters and costs only a
                    # prefix derivative times distance of F from I.
                    rotation=norm(C[1]-P[0]@F[1]@P[0].conj().T)
                    rotating+=int(rotation>1e-8)
                    fee=2*norm(P[1])*norm(F[0]-I)
                    assert rotation<=fee+1.e-11
                    rhs+=norm(F[1])+fee
                    # Wilson Hessian along the same variation.
                    hess=-np.trace(F[2]).real/2
                    quad=norm(F[1])**2
                    corr=np.vdot(F[0]-I,F[2]).real/2
                    assert abs(hess-quad-corr)<1.e-11
                    size=sum(norm(t[1])**2 for t in (e1,e2,e3,e4))
                    assert hess>=quad-4*norm(F[0]-I)*size-1.e-11
                lhs=jet(x,i)
                if x[i]+1==shape[i]:
                    lhs=mul(lhs,(anchored[i].conj().T,O,O))
                assert all(norm(m-n)<1.e-10 for m,n in zip(lhs,prod))
                assert norm(lhs[1])<=rhs+1.e-10
                npaths+=1
assert rotating>0
print("SU(2) filling jets:",npaths,"plaquette Hessians:",nfaces,
      "nonzero prefix rotations:",rotating)

# KL symmetrization with fixed random one-sided weights and two factors.
from scipy.special import logsumexp
for _ in range(96):
    X,Y=rng.integers(2,7,size=2)
    L=rng.normal(size=(2,X,Y))
    H=L.sum(0)
    logP=H+rng.normal(size=(X,1))+rng.normal(size=(Y,))
    logP-=logsumexp(logP)
    P=np.exp(logP)
    Q=np.outer(P.sum(1),P.sum(0))
    sym=((P-Q)*(logP-np.log(Q))).sum()
    direct=0.
    for i,j,k,l in product(range(X),range(Y),range(X),range(Y)):
        direct+=P[i,j]*P[k,l]*(H[i,j]+H[k,l]-H[i,l]-H[k,j])/2
    assert abs(sym-direct)<1.e-11
print("two-collar symmetric KL identities: 96")

