"""Mixed endpoint derivative bounds on a smooth two-dimensional torus.
Python 3 and NumPy. Periodic quadrature is an independent numerical check.
The Gaussian checks use the exact scalar formulas.
"""
import numpy as np
from numpy.testing import assert_allclose

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def torus(grid, N):
    # K = 1 + sum lambda_k f_k(x)f_k(y). Wave vectors are not parallel.
    xy = 2*np.pi*np.indices((grid,grid)).reshape(2,-1).T/grid
    size = len(xy)
    waves = np.array([[1,0],[0,1],[1,1]])
    lam = np.array([.12,.065,.03])
    theta = xy@waves.T + np.array([.2,.3,-.6])
    f = np.sqrt(2)*np.cos(theta)
    df = -np.sqrt(2)*np.sin(theta)[:,:,None]*waves
    assert_allclose(f.T@f/size, np.eye(3), atol=1.e-13)
    # Compare the normalized bridge matrix to K on Haar L^2.
    eps = 2*sum(lam)
    r = max(lam)*(1+eps)/(1-2*sum(lam**2))
    assert 0 < r < .5
    a = np.arccosh(.5/r)
    p = np.exp(-a)
    rr = lambda j: r*np.sinh(a)/np.sinh(j*a)
    # Uniform slice Poincare by density comparison. Add a rotating
    # anisotropy to D^1/2 to exercise noncommuting matrix products.
    v = np.stack([np.cos(xy[:,0]), np.sin(xy[:,0])], axis=-1)
    Dhalf = (1+eps)/(1-eps)*(np.eye(2) + .4*v[:,:,None]*v[:,None,:])
    h = df@Dhalf
    K = {j:1+(f*lam**j)@f.T for j in range(1,N+1)}
    Z = 1+sum(lam**N)
    ind = np.arange(size)
    assert_allclose(K[N].trace()/size, Z)
    dK, G, sv = {}, {}, {}
    for j in range(1,N+1):
        dK[j] = np.einsum('xka,yk->xya', h*lam[None,:,None]**j, f, optimize=True)
        mixed = np.einsum('xka,ykb->xyab', h*lam[None,:,None]**j, h, optimize=True)
        t = dK[j]/K[j][:,:,None]
        G[j] = mixed/K[j][:,:,None,None] - t[:,:,:,None]*t.swapaxes(0,1)[:,:,None,:]
        if j <= N//2:
            sv[j] = np.linalg.svd(G[j],compute_uv=False)

    def moment(j,q):
        weights = K[j]*K[N-j]/(size*size*Z)
        assert_allclose(weights.sum(), 1.)
        return (weights*(sv[j]**q).sum(axis=-1)).sum()

    def gram(i,j):
        # Conditional expectation given both endpoints of the pinned interval.
        B = G[i]@G[i].swapaxes(-2,-1)
        A = np.einsum('xzab,zy->xyab',K[i][:,:,None,None]*B,K[j],optimize=True)
        return A/(size*K[i+j][:,:,None,None])

    nsplit = 0
    for n in range(2,N//2+1):
        for i in range(1,n):
            j = n-i
            d = np.sinh(i*a)*np.sinh(j*a)/(r*np.sinh(a)*np.sinh(n*a))
            assert_allclose(d*rr(i)*rr(j),rr(n))
            # Compute pinned covariance independently from endpoint scores.
            second = np.einsum('xza,yzb->xyab',dK[i],dK[j],optimize=True)
            left = np.einsum('xza,zy->xya',dK[i],K[j],optimize=True)
            right = np.einsum('xz,yzb->xyb',K[i],dK[j],optimize=True)
            divisor = size*K[n][:,:,None,None]
            cov = second/divisor - (left[:,:,:,None]*right[:,:,None,:])/divisor**2
            assert_allclose(cov,G[n],atol=2.e-14)
            # Block PSD tests the contraction factorization, even at singular pins.
            block = np.block([[d*gram(i,j),G[n]],
                              [G[n].swapaxes(-2,-1),d*gram(j,i).swapaxes(0,1)]])
            assert np.linalg.eigvalsh(block).min() >= -1.e-12
            for q in (2.,2.5,4.):
                u,w = q*n/i, q*n/j
                assert moment(n,q)**(1/q) <= d*moment(i,u)**(1/u)*moment(j,w)**(1/w)
            nsplit += 1
    tau = K[N][ind,ind]/(size*Z)
    diagonal = tau @ np.trace(G[N][ind,ind],axis1=-2,axis2=-1)
    ring = 1/(np.tanh(a)*np.tanh(N*a/2))
    assert 1-1/Z <= ring*diagonal
    for m in range(1,N//2+1):
        cross = np.sinh(m*a)**2/(r*np.sinh(a)*np.sinh(N*a))
        iterated = p**N/(1-p**N)**2*moment(1,2*m)/r**(2*m)
        assert diagonal <= cross*moment(m,2)
        assert ring*cross*moment(m,2) <= iterated*(1+1.e-12)
    print(f"Torus grid {grid}x{grid}, N={N}, {nsplit} splits, "
          f"{nsplit*size**2} pinned PSD checks, {N//2} trace bounds")
    return moment(1,4)


def gaussian():
    for p in [.1,.45,.92]:
        r = p/(1+p*p)
        a = -np.log(p)
        D = (1-p*p)/(1+p*p)
        G = lambda j: D*p**j/(1-p**(2*j))
        for N in [5,6,9,10]:
            ring = 1/(np.tanh(a)*np.tanh(N*a/2))
            for m in range(1,N//2+1):
                cross = np.sinh(m*a)**2/(r*np.sinh(a)*np.sinh(N*a))
                assert_allclose(cross*G(m)**2,G(N))
                assert_allclose(ring*cross*G(m)**2,p**N/(1-p**N)**2)
    print("Gaussian scalar equalities and weak spectator modes")
    print("    modes      raw J     fourth moment    log Z (N=6)")
    for count in [10,1000,100000]:
        pj = .5/np.sqrt(np.arange(1,count+1))
        rj = pj/(1+pj**2)
        J = sum(rj*rj)
        fourth = np.sum((rj/rj[0])**4)
        logZ = -np.log1p(-pj**6).sum()
        assert J >= .4**2*np.log(count+1)
        assert fourth <= (.5/.4)**4*np.pi**2/6
        assert -np.expm1(-logZ) <= .5**6/(1-.5**6)**2*fourth
        print(f"{count:9d} {J:11.6f} {fourth:15.7f} {logZ:15.8f}")


if __name__ == '__main__':
    torus(10,7)
    low,high = torus(12,8),torus(16,8)
    print(f"Fourth moment at grid sizes 12,16: {low:.8g}, {high:.8g}")
    gaussian()
