"""Check moving pin lengths, capped variance loss and the shifted spectral
Cauchy bound on nonbinary finite transfers. Requires Python 3 and NumPy.
"""
from itertools import product
import numpy as np

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def le(u,v):
    assert u <= v + 8.e-12, (u,v)

def box(Q):
    # Maximize g'Qg over real |g_i|<=1. On each face an interior maximum
    # is stationary. A singular stationary set reaches a smaller face.
    best = 0.
    for s in product((-1.,0.,1.),repeat=len(Q)):
        g = np.array(s)
        free = (g==0)
        if free.all():
            continue
        if free.any():
            try:
                g[free] = np.linalg.solve(Q[free][:,free],-(Q@g)[free])
            except np.linalg.LinAlgError:
                continue
        if np.max(abs(g))<=1.+1.e-12:
            best = max(best,g@Q@g)
    return best

def check(K,h,L,W,j,x,rng):
    K = K/np.linalg.eigvalsh(K)[-1]
    a = L+W+j
    N = 2*a+2*h+3*W+13
    n = N-h
    H = [np.linalg.matrix_power(K,r) for r in range(N+1)]
    Z = np.trace(H[N])
    lam,V = np.linalg.eigh(K)
    lam = np.maximum(lam,0.)
    defects = []
    for i in range(1,a):
        r = n-i+1
        mass = H[r]*H[h+i-1].T/Z
        mean = 0.
        for u,v in np.ndindex(K.shape):
            J = K[u,:,None]*K*H[r-2][None,:,v]/H[r][u,v]
            px,py = J.sum(1),J.sum(0)
            Q = J.T@(J/px[:,None])-x*np.diag(py)-(1-x)*np.outer(py,py)
            mean += mass[u,v]*box(Q)
        defects.append(mean)
    cap = np.array(defects)
    z = x/(1-x)
    for complex_data in (False,True):
        def sample():
            f = rng.uniform(-1.,1.,size=K.shape)
            if complex_data:
                f = f*np.exp(2j*np.pi*rng.random(K.shape))
            return H[W]*f
        A,B = sample(),sample()
        # g_i is the prediction of B from the path through i and the right pin.
        moments = []
        for i in range(a+1):
            g = (H[a-i]@B@H[n-a-W])/H[n-i]
            le(np.max(abs(g)),1.)
            moments.append(np.sum(H[n-i]*H[h+i].T*abs(g)**2)/Z)
        v = np.diff(moments)
        le(0.,v.min())
        err = (2 if complex_data else 1)*cap/(1-x)
        le(np.max(v[:-1]-z*v[1:]-err),0.)
        bound = v[-1]
        for i in reversed(range(a-1)):
            bound = z*bound + err[i]
            le(v[i],bound)
        # F is fixed before shifting G. The predictor lives on the other arc.
        predictor = (H[L]@A@H[n-L-W])/H[n]
        U = H[h]*predictor.T
        u,b = V.T@U@V,V.T@B@V
        def D(t):
            return np.trace(U@H[t]@B@H[n-W-t])/Z
        actual = np.trace(H[L]@A@H[j]@B@H[n-a-W]@H[h])/Z
        le(abs(actual-D(a))**2,v[:L+W].sum())
        for t in (a+1-L,a,a+1,a+2,a+1+L):
            c = n-W-t
            assert c>=abs(W-h)
            weight = np.outer(lam**c,lam**t)
            value = np.sum(u*b.T*weight)/Z
            le(abs(value-D(t)),0.)
            cost = np.sum(abs(u*b.T)*weight)/Z
            p = np.sum(abs(u)**2*np.outer(lam**(c+W-h),lam**t))/Z
            q = np.sum(abs(b.T)**2*np.outer(lam**(c+h-W),lam**t))/Z
            le(cost**2,p*q)
            le(max(p,q),1.)
        # (r-1)^2 <= r*(r^L+r^-L-2)/L^2 for r>0.
        le(abs(D(a+2)-2*D(a+1)+D(a)),2./L**2)
    print("h=%d L=%d W=%d j=%d x=%.3g max mean defect=%.8g"%
          (h,L,W,j,x,cap.max()))

if __name__=="__main__":
    rng = np.random.default_rng(395)
    v = np.sqrt([.03,.33,.64])
    for K in (.48*np.eye(3)+.52*np.outer(v,v),
              np.array([[25.,5.,5.],[5.,2.,5.],[5.,5.,17.]])):
        for params in ((1,4,3,2,.11),(3,8,3,4,.23),(7,12,2,6,.39)):
            check(K,*params,rng)
    print("Real and complex martingale comparisons and shifted Cauchy bounds passed.")
