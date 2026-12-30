"""One-sided variance defects and connected second differences for two signs.

Use T_p tensor T_q with p=exp(-1/b) and q=.3. Endpoints of an n-step
interval have their N-ring law. The pin-conditioned prediction operator
is a tensor product. In the orthonormal basis of the constant, standardized
frozen sign, standardized live sign, and product, its squared singular
values are 1, R(p), R(q), R(p)R(q). Only the frozen coefficient can give a
positive variance defect. Its largest possible square for |g|<=1 equals
Var(Y_frozen), attained by g=Y_frozen. Thus the exact defect is at most
4*(1/2-x)*Pr(Y_frozen != a_frozen | a,c). Python 3 and NumPy.
"""
from itertools import product
import numpy as np
from numpy.testing import assert_allclose
from numpy.linalg import matrix_power as power

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

x, q = .16, .3
signs = np.array([-1.,1.])
states = np.array(list(product(signs,repeat=2)))
corners = np.array(list(product(signs,repeat=4)))
probes = np.vstack((corners, np.random.default_rng(388).uniform(-1,1,(20,4))))


def T(t):
    return (1+t*np.outer(signs,signs))/2


def R(t,n):
    # Squared correlation of the first two signs given both pins.
    return t*t/(1+t*t)*(1-t**(2*n-4))/(1-t**(2*n-2))


def close(u,v):
    assert_allclose(u,v,atol=2.e-12,rtol=1.e-9)


def check_interval(p,K,N,n):
    rf,rl = R(p,n),R(q,n)
    assert rl < x and rf < .5
    left,tail,other = power(K,n),power(K,n-2),power(K,N-n)
    law = left*other.T/np.trace(power(K,N))
    close(law.sum(),1.)
    mean,flip = 0.,0.
    for a,c in product(range(4),repeat=2):
        joint = K[a,:,None]*K*tail[None,:,c]/left[a,c]
        px,py = joint.sum(1),joint.sum(0)
        close(joint.sum(),1.)
        # Directly diagonalize the conditional variance quadratic form.
        norm = joint/np.sqrt(np.outer(px,py))
        centered = states-py@states
        centered /= np.sqrt(py@(centered**2))
        basis = np.column_stack((np.ones(4),centered,centered.prod(axis=1)))
        U = np.sqrt(py[:,None])*basis
        close(U.T@U,np.eye(4))
        close(U.T@norm.T@norm@U,np.diag([1.,rf,rl,rf*rl]))
        bad = py @ (states[:,0]!=states[a,0])
        exact = max(rf-x,0.)*4*bad*(1-bad)
        g = probes.T
        pred = (joint/px[:,None])@g
        values = px@((pred-py@g)**2) - x*(py@((g-py@g)**2))
        close(max(values),exact)
        assert exact <= 4*(.5-x)*bad + 1.e-14
        mean += law[a,c]*exact
        flip += law[a,c]*bad
    close(flip,(1-p**2)*(1-p**(N-2))/(2*(1+p**N)))
    averaged_var = ((1-p**4)*(1-p**(2*n-4))/(1-p**(2*n))
                    *(1-p**N)/(1+p**N))
    close(mean,max(rf-x,0.)*averaged_var)
    assert mean <= 4*(.5-x)*flip + 1.e-13
    return mean,flip


def spectral(p,K,N):
    # F=frozen+live has mean zero. Check both stationary and periodic laws.
    F = states.sum(axis=1)
    Z = np.trace(power(K,N))
    C = np.array([F@power(K,j)@F/4 for j in range(N+1)])
    ring = np.array([F@(power(K,j)*power(K,N-j).T)@F/Z for j in range(N+1)])
    j = np.arange(N-1)
    close(np.diff(C,n=2),sum((1-t)**2*t**j for t in (p,q)))
    close(np.diff(ring,n=2),
          sum((1-t)**2*(t**j+t**(N-j-2))/(1+t**N) for t in (p,q)))
    assert np.min(np.diff(ring,n=2)) >= -1.e-13
    return C[0]-2*C[1]+C[2]


if __name__ == '__main__':
    print("     b    mean d_7    flip bound   stationary second difference at 0")
    count = 0
    for b in (1,2,4,16,64,256,1024):
        p = np.exp(-1/b)
        K = np.kron(T(p),T(q))
        for N in (12,31):
            second = spectral(p,K,N)
            for n in (3,4,7,N-1):
                mean,flip = check_interval(p,K,N,n)
                count += 16
                if N==12 and n==7:
                    print(f"{b:6d}  {mean:10.4e}  {4*(.5-x)*flip:10.4e}  {second:15.10f}")
    print(f"{count} pinned operator checks and 14 stationary and ring spectral tests")
