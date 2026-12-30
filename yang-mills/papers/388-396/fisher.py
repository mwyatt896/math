#!/usr/bin/env python3
"""Checks of the finite spectral-defect and information estimates.

Run with Python 3 + NumPy. The examples are controls, not Wilson estimates.
The circle checks use quadrature, the matrix checks use finite laws.
"""
import os
for key in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS"):
    os.environ[key] = "1"
import numpy as np

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def finite_checks():
    rng = np.random.default_rng(388)
    count = 0
    for d in range(3, 14):
        for _ in range(10):
            N = 5
            A = rng.uniform(0,1,(d,d))
            raw = A @ A.T + 0.5*np.eye(d)
            p,U = np.linalg.eigh(raw)
            p,U = p[::-1]/p[-1],U[:,::-1]
            pi = U[:,0]**2
            a = (U**2 @ p**N)/pi
            Z = sum(p**N)
            tau = pi*a/Z
            Phi = U[:,1:] * p[1:]**(N/2) / np.sqrt((pi*a)[:,None])
            F = tau[:,None]**0.5 * Phi
            mass = 1-1/Z
            cap = p[1]**N/Z
            np.testing.assert_allclose(F.T @ F,np.diag(p[1:]**N/Z),atol=1e-14)
            # Any auxiliary reversible chain. Keep 2 exactly closed sectors.
            labels = np.arange(d)%2
            W = rng.uniform(0,1,(d,d))
            W = (W+W.T)*(labels[:,None]==labels)
            np.fill_diagonal(W,0.)
            H = np.diag(W.sum(axis=0))-W
            H /= np.sqrt(tau[:,None]*tau[None,:])
            lam,V = np.linalg.eigh(H)
            H /= lam[2]
            lam = np.maximum(0,lam/lam[2])
            for t in (.03,.3,1.,2.):
                price = t*np.sum(F*(H @ F))
                defect = np.maximum(0,1-t*lam).sum()
                assert mass <= price + cap*defect + 5e-13
                # Reversible smoothing for time t/2.
                T = (V*np.exp(-t*lam/2)) @ V.T
                joint = T * np.sqrt(tau[:,None]*tau[None,:])
                independent = tau[:,None]*tau[None,:]
                positive = joint>0
                I = np.sum(joint[positive]*np.log(joint[positive]/independent[positive]))
                m = np.sum((T @ F)**2)
                assert mass <= price + m + 5e-13
                assert m*np.log(1/cap) <= I+np.log(2)+5e-13
                if m>cap:
                    KL = m*np.log(m/cap)+(1-m)*np.log((1-m)/(1-cap))
                    assert KL <= I+5e-13
                count += 1
    print(f"Spectral defect and information checks on finite laws: {count} passed")


def circle(m, samples):
    # C1 test functions suffice. The smooth version can use a flat switch.
    eps = m**-4
    dx = 2/samples
    x = (np.arange(samples)+.5)*dx
    w = np.maximum(0,1-2*np.minimum(x,2-x))**2 + eps
    w /= 2*w.sum()
    in_neck = abs(x-1)<.5
    t = np.clip(x-.5,0,1)
    phase = np.pi*(2*m+1)*t
    y = np.cos(phase)
    derivative = -(2*m+1)*np.pi*np.sin(phase)*in_neck
    norm = np.sqrt(2*w @ y**2)
    assert norm>.5
    y /= norm
    derivative /= norm
    # On the second half-period both y and its derivative change sign.
    # The test h rises by total variation of y on one neck and
    # falls by exactly the same amount on the opposite neck.
    h = np.cumsum(abs(derivative))*dx - abs(derivative)*dx/2
    h -= h[-1]/2
    # h is antisymmetric after extending by two units, to quadrature error.
    var_h = 2*w @ h**2
    price = 2*w @ derivative**2
    np.testing.assert_allclose(price,eps*np.pi**2*(2*m+1)**2/(2*norm**2*(1/3+2*eps)),rtol=1e-8)
    np.testing.assert_allclose(var_h/(2*m+1)**2,1,rtol=0.02)
    return var_h,price


if __name__ == "__main__":
    finite_checks()
    print("Circle quadrature, m, Var_pi h, integral_pi |f'|^2")
    for m in (8,16,32,64,128):
        a = circle(m,4096*m)
        b = circle(m,8192*m)
        np.testing.assert_allclose(a,b,rtol=1e-6)
        print(f"{m:3d} {b[0]:13.5g} {b[1]:13.5g}")
