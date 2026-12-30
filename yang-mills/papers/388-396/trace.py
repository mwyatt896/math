"""Opposite-slice information from fixed-length pinned bridges. Python + NumPy.

The joint probability arrays have real, positive entries. All logarithms
are natural. The tests use finite controls; no Wilson limit is simulated.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"
import numpy as np

def normalized(a):
    return a / a.sum()

def mi(joint):
    a = normalized(joint)
    return np.sum(a * np.log(a / np.outer(a.sum(axis=1), a.sum(axis=0))))

def rho(joint):
    if min(joint.shape) == 1:
        return 0.
    m = joint / np.sqrt(np.outer(joint.sum(axis=1), joint.sum(axis=0)))
    return np.linalg.svd(m, compute_uv=False)[1]

def gram(joint):
    # Projected variance operator on X in Euclidean coordinates.
    m = joint / np.sqrt(np.outer(joint.sum(axis=1), joint.sum(axis=0)))
    v = np.sqrt(normalized(joint.sum(axis=1)))
    return m @ m.T - np.outer(v, v)

def ordered(a, b):
    if np.ndim(a) == 0:
        assert a <= b + 2e-12, (a,b)
    else:
        assert np.linalg.eigvalsh(b-a).min() >= -2e-12

def check(K, title, L=4, m=7):
    # Symmetric positive semidefinite raw transfer with equal counting weights.
    K = K / np.linalg.eigvalsh(K)[-1]
    assert K.min() > 0 and np.linalg.eigvalsh(K)[0] > -1e-14
    d = len(K)
    pairs = [(i,j) for i in range(d) for j in range(d)]
    N = 2*m
    H = [np.linalg.matrix_power(K,j) for j in range(N+1)]
    r = max(rho(K[i,:,None]*K*K[None,:,j]) for i,j in pairs)
    assert 0 < r < .5
    alpha = np.arccosh(.5/r)
    # Row inverse on the chain pinned at anchor zero.
    def eta(j):
        cols = 1 if j == m else 2
        return cols*np.cosh((m-j)*alpha)/(r*np.cosh(m*alpha))
    a,b = eta(L)**2, eta(m)**2
    assert a < 1 and b < 1
    # Joints with X of its neighbors B, boundary W at distance L and antipode Y.
    def sides(j):
        return normalized(np.array([H[j][:,s]*H[j][:,t]*H[N-2*j][s,t]
                                    for s,t in pairs]).T)
    B,W,Y = sides(1), sides(L), normalized(H[m]**2)
    for p in [B,W]:
        np.testing.assert_allclose(p.sum(axis=1),Y.sum(axis=1))
    # X,B given W in the original bridge with lengths L-1,1,1,L-1.
    windows = []
    for s,t in pairs:
        J = normalized(np.array([H[L-1][s,i]*K[i,:]*K[:,j]*H[L-1][j,t]
                                 for i,j in pairs]).T)
        windows.append(J)
    for i,J in enumerate(windows):
        np.testing.assert_allclose(J.sum(axis=1),normalized(W[:,i]))
    np.testing.assert_allclose(sum(z*J for z,J in zip(W.sum(axis=0), windows)), B)
    price = sum(z*mi(J) for z,J in zip(W.sum(axis=0), windows))
    np.testing.assert_allclose(price,mi(B)-mi(W),atol=2e-14)
    cells = [[i for i in range(d) if mask & (1<<i)] for mask in range(1,1<<d)]
    delta = 1-max(rho(J[C])**2 for J in windows for C in cells)
    assert delta > a
    kappa = delta*(1-a)/(delta-a)**2
    for C in cells:
        I = np.eye(len(C))
        R, S, T = (gram(p[C]) for p in (B,W,Y))
        ordered(delta*(I-S),I-R)
        ordered(R, (1-delta)/(1-a)*I)
        ordered(S, a*R@np.linalg.inv(I-(1-a)*R))
        ordered(T, b*R@np.linalg.inv(I-(1-b)*R))
        ordered(T, b*kappa*(R-S))
    # Binary splitting with arbitrary unequal cell masses. Each split's
    # conditional Bernoulli chain uses 1/[2p(1-p)] instead of 2.
    tree = [list(range(d))]
    minpq = .25
    while tree:
        C = tree.pop()
        if len(C)==1:
            continue
        div = len(C)//2
        A,D = C[:div],C[div:]
        p = B[A].sum()/B[C].sum()
        minpq = min(minpq,p*(1-p))
        def bitmi(J):
            return mi(np.array([J[A].sum(0), J[D].sum(0)]))
        ordered(bitmi(Y), b*kappa*(bitmi(B)-bitmi(W))/(2*p*(1-p)))
        tree += [A,D]
    Z = np.trace(H[N])
    upper = b*kappa*price/(2*minpq)
    ordered(np.log(Z),mi(Y))
    ordered(mi(Y),upper)
    print('%s  r=%.7g  delta=%.7g  etaL^2=%.7g  etaM^2=%.7g' %
          (title, r, delta, a, b))
    print('    logZ=%.8g  I(X;Y)=%.8g  bound=%.8g  local I=%.8g  max I=%.8g' %
          (np.log(Z),mi(Y),upper,price,max(map(mi, windows))))
    return np.log(Z), mi(Y), upper, price, mi(B), np.trace(gram(B))

def controls():
    p = .35
    K = np.array([[1+p,1-p],[1-p,1+p]])/2
    logZ, opposite, upper, price, near, chisq = check(K, 'fair sign')
    n = 10000
    print('signs n=%d  logZ=%.8g  information bound=%.8g  near I=%.8g  log(1+near chi^2)=%.8g'%
          (n,n*logZ,n*upper,n*near,n*np.log1p(chisq)))
    u = np.array([[3,0,1,1],[1,2,1,1],[1,1,2,1],[1,1,1,3]],dtype=float)
    check(u@u.T,'four-state Gram')
    # In the rare jump control, the two intermediate positions in the
    # unperturbed crossing law are sums along a tridiagonal birth-death path.
    # Evaluate by a Taylor expansion of the shifted nonnegative generator.
    for n in (16,48,96):
        t = np.sqrt(n)
        C = np.eye(n+1,k=1)+np.eye(n+1,k=-1)
        M = n**(-2.)*C
        M[0,0], M[-1,-1] = t,t-.4
        # Similarity scaling avoids underflow on the full 0 -> n crossing.
        scale = float(n)**3/3
        M += n**(-2.)*((scale-1)*np.eye(n+1,k=1)+(1/scale-1)*np.eye(n+1,k=-1))
        A = F = np.eye(n+1)
        for j in range(1,n+150):
            F = F @ M / j
            A = A + F
        J = normalized(A[0,:,None]*A*A[None,:,-1])
        x = np.arange(n+1)
        v,w = x-x@J.sum(1),x-x@J.sum(0)
        corr = (v@J@w)/np.sqrt(v**2@J.sum(1)*(w**2@J.sum(0)))
        ordered(corr,rho(J))
        print('unperturbed rare path n=%d  corr=%.8g  rho=%.8g'%(n,corr,rho(J)))

if __name__ == '__main__':
    controls()
