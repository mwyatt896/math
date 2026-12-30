"""Finite checks of CDLVIII. The discrete plaquette example uses its exact
r in place of the compact connected group geodesic estimate."""
from itertools import product
from math import exp, tanh
import numpy as np
from scipy.special import expit, ive

rng = np.random.default_rng(452458)
eq = np.testing.assert_allclose


def criterion(beta_s, r, u):
    c = 12 * tanh(u / 2)
    assert c < 1
    return 12 * beta_s + 6 * r + 24 * u + 108 * u * exp(4*u)/(1-c)


# SU(2) radial density bounds. Normalized character coefficients are
# I_{l+1}(beta)/I_1(beta), with degeneracy (l+1)^2.
for beta in [2, 5, 20, 80, 320, 1280]:
    for multiple in [0.4, 0.8, 1.2, 2, 6]:
        m = int(np.ceil(multiple * np.pi**2 * beta))
        r = np.pi**2 * beta / (2*m)
        n = np.arange(2, 150)
        tail = (n**2 * (ive(n, beta)/ive(1, beta))**m).sum()
        assert tail < 1 and np.log1p(2*tail/(1-tail)) <= r + 1.e-10
assert criterion(0, 1/12, 0.0012) < 0.661
print('R1: 30 SU(2) truncated character comparisons and asymptotic constant passed.')


# Check the mixed-prior cavity estimate on three plaquettes with shared edges.
# Columns take two states. Every prior is allowed to be replaced independently.
ns = 10
paths = np.array(list(product([0, 1], repeat=ns)))
plaquettes = [[0, 1, 2, 3], [0, 4, 5, 6], [4, 7, 8, 9]]
N = np.zeros((ns, ns))
for face in plaquettes:
    N[np.ix_(face, face)] += 1
np.fill_diagonal(N, 0)
for trial in range(16):
    u = rng.uniform(.003, .14)
    C = N * tanh(u/2)
    assert C.sum(axis=1).max() < 1
    L = 2 * u * exp(4*u) * N @ np.linalg.inv(np.eye(ns)-C)
    phi = np.ones(len(paths))
    for face in plaquettes:
        phi *= np.exp(-u * rng.random((2,)*4)[tuple(paths[:,face].T)])
    prior = rng.uniform(.04, .96, ns)
    alt = rng.uniform(.04, .96, ns)

    def logB(indices):
        p = prior.copy()
        p[list(indices)] = alt[list(indices)]
        return np.log(phi @ np.prod(np.where(paths, p, 1-p), axis=1))

    a = logB([])
    b = [logB([i]) for i in range(ns)]
    for i in range(ns):
        for j in range(i):
            mixed = abs(a + logB([i,j]) - b[i] - b[j])
            assert mixed <= L[i,j] + 1.e-12
print('R1: 720 mixed-prior checks on interacting bridge columns passed.')


# Z/2 gauge ring on a single square with spatial potential at every slice.
# Four binary links per anchor, with 4 anchors including the fixed R.
# Gauge-fixing retains all 4 vertex rotations at the seam.
spin = np.array(list(product([-1.,1.],repeat=4)))
parity = (np.prod(spin,axis=1)>0).astype(int)
twist = spin*np.roll(spin,-1,axis=1)
index = lambda field: ((field+1)/2 @ (2**np.arange(3,-1,-1))).astype(int)
rotated = index(spin[:,None,:]*twist[None,:,:])
gauge = np.eye(16)[rotated].mean(axis=1)
eq(gauge @ gauge, gauge)
num = 0
for m, r, u in [(2,.11,.001), (4,.10,.0015), (11,.07,.002), (25,.08,.001)]:
    beta = np.arctanh(tanh(r/2)**(1/m))
    beta_s = u/(2*(m-1))
    gamma = criterion(beta_s,r,u)
    assert gamma < 1
    K = np.exp(beta*(spin @ spin.T))
    K /= K.sum(axis=1,keepdims=True)
    V = np.exp(2*beta_s*(parity-1))
    P = np.sqrt(V[:,None]*V[None,:])*K
    eq(P @ gauge, gauge @ P, atol=1.e-13)
    # Compare coarse transfer before and after integrating gauge rotations.
    B = np.linalg.matrix_power(P,m)
    physical = np.linalg.matrix_power(P @ gauge,m)
    eq(B @ gauge, physical, atol=1.e-13)
    for R in [0,1]:
        mass = (B[R,:,None,None,None] * B[:,:,None,None]
                * B[None,:,:,None]*B[:,rotated[R]][None,None,:,:])
        mass /= mass.sum()
        # All 65,536 gauge-fixed tuples. Check local conditionals directly.
        log_joint = np.log(mass.reshape([2]*16))
        for i in range(16):
            lp = np.diff(log_joint,axis=i).squeeze(i)
            prob = expit(lp)
            row = 0
            for j in range(16):
                if j == i:
                    continue
                dj = j - int(j>i)
                tv = abs(np.diff(prob,axis=dj)).max()
                lim = tanh(abs(np.diff(lp,axis=dj)).max()/4)
                assert tv <= lim+1.e-12
                if abs(j//4-i//4)>1:
                    assert tv <= 1.e-12
                row += lim
            assert row < gamma
        slices = mass.sum(axis=3)
        raw = (physical[R,:,None,None]*physical[:,:,None]
               * physical[None,:,:]*physical[:,R][None,None,:])
        raw /= raw.sum()
        def parity_law(w):
            F = np.eye(2)[parity]
            return np.einsum('ijk,ia,jb,kc->abc', w, F, F, F)
        eq(parity_law(raw), parity_law(slices), atol=1.e-13)
        for i,j in [(0,1),(0,2),(1,2)]:
            M = slices.sum(axis=3-i-j)
            l = M.sum(axis=1)
            y = M.sum(axis=0)
            corr = np.linalg.svd(M/np.sqrt(l[:,None]*y[None,:]),compute_uv=False)[1]
            assert corr <= gamma**(j-i)+1.e-12
            for bit in [parity,*rng.integers(2,size=(10,16))]:
                p = l @ bit
                error = np.minimum(bit @ M,(1-bit) @ M).sum()
                assert error >= p*(1-p)*(1-gamma**(2*(j-i)))-1.e-12
                num += 1
print('R2: 8 pinned discrete square rings, 24 correlations and %d binary errors passed.'%num)

