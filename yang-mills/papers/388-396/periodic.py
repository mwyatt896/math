"""Nonbinary finite controls for conditional propagation and closed-ring bounds.
Python 3 and NumPy. Only endpoint indices are summed; no long path enumeration.
"""
import os
for key in ("OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS", "OMP_NUM_THREADS"):
    os.environ[key] = "1"
import numpy as np

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def le(a, b):
    assert a <= b + 4.e-12*max(1.,abs(b)), (a,b)

def mcorr(J):
    D = J/np.sqrt(np.outer(J.sum(1),J.sum(0)))
    sv = np.linalg.svd(D,compute_uv=False)
    np.testing.assert_allclose(sv[0],1.,atol=1.e-13)
    return sv[1]

def variance_ratio(J):
    # Joint law J of X1,X2,X3. E[f(X1)|X2] has coefficient columns F[:,y].
    yz = J.sum(0)
    F = J.sum(2)/yz.sum(1)
    G = J.sum(1)/yz.sum(0)
    H = F[:,:,None]-G[:,None,:]
    numerator = np.einsum("yz,iyz,jyz->ij",yz,H,H)
    denominator = np.diag(J.sum((1,2)))-(G*yz.sum(0))@G.T
    # Quotient by constants by setting the last reading to zero.
    inv = np.linalg.inv(np.linalg.cholesky(denominator[:-1,:-1]))
    return np.linalg.eigvalsh(inv@numerator[:-1,:-1]@inv.T)[-1]

def pinned(H,m,x,nmax):
    K = H[1]
    U,R = {},{}
    for n in range(3,nmax+1):
        U[n],R[n] = 0.,0.
        for a,b in np.ndindex(K.shape):
            J = K[a,:,None]*K*H[n-2][None,:,b]/H[n][a,b]
            pair = mcorr(J)**2
            U[n] = max(U[n],pair)
            if n >= 4:
                P = (K[a,:,None,None]*K[:,:,None]*K[None,:,:]*
                     H[n-3][None,None,:,b]/H[n][a,b])
                np.testing.assert_allclose(P.sum(2),J,rtol=2.e-13)
                local = variance_ratio(P)
                le(pair*(1-U[n-1]),local)
                R[n] = max(R[n],local)
        if n >= 5:
            le(R[n],R[n-1])
    print("  U3=%.8g  U[m-1]=%.8g  R[m]=%.8g  x=%.8g"%(U[3],U[m-1],R[m],x))
    le(U[m-1],x)
    le(R[m],x*(1-x))
    le(max(U[n] for n in range(m-1,nmax+1)),x)
    theta = np.sqrt(x/(1-x))
    count = 0
    for n in range(m,nmax+1):
        for j in range(1,n-m+3):
            for k in range(j+1,n-m+4):
                for a,b in np.ndindex(K.shape):
                    J = H[j][a,:,None]*H[k-j]*H[n-k][None,:,b]
                    # The summed geometric tails give a slightly sharper cap.
                    cap = theta**(k-j)*np.sqrt((1-theta**(2*j))/(1-theta**(2*k)))
                    le(mcorr(J),cap)
                    count += 1
    print("  %d interior pin comparisons through length %d"%(count,nmax))
    # Check the bound for BOTH neighbors of a pin simultaneously against
    # an inner pair (or the antipode) as used in the information test.
    n = 2*m + 4
    pairs = list(np.ndindex(K.shape))
    for L in range(m,n//2+1):
        z = theta**(2*(L-1))
        targets = pairs if 2*L<n else [(i,i) for i in range(len(K))]
        for a in range(len(K)):
            J = np.array([[K[a,i]*H[L-1][i,j]*H[n-2*L][j,k]*H[L-1][k,r]*K[r,a]
                           for j,k in targets] for i,r in pairs])
            le(mcorr(J)**2,z*(2-z))
    return theta

def ring(H,w,v,arcs,theta):
    # I=(i,l), J=(j,r) retain end slices of each block; A=a is one slice.
    # Interiors are conditionally independent once both endpoints are fixed.
    p,q,t = arcs
    size = len(H[1])
    P = w+v+p+q+t
    J = np.einsum("il,lj,jr,ra,ai->iljra",H[w],H[p],H[v],H[q],H[t])
    J = J.reshape(size**2,size**2,size)
    np.testing.assert_allclose(J.sum(),H[P].trace(),rtol=2.e-13)
    J /= J.sum()
    free,cond = [],[]
    for axis in range(3):
        B = np.moveaxis(J,axis,0)
        free.append(mcorr(B.sum(axis=0)))
        cond.append(max(mcorr(joint) for joint in B))
    alpha,delta = max(free),theta**min(arcs)
    le(max(cond),delta)
    le(alpha,delta+(1-delta)*alpha**2)
    le(alpha,delta/(1-delta))
    print("  P=%d blocks=(%d,%d,0)  conditional=%.8g  alpha=%.8g  cap=%.8g"%
          (P,w,v,max(cond),alpha,delta/(1-delta)))
    return mcorr(J.sum(2)),P

def reflection(H,P,w,s,corr,rng):
    # Arbitrary complex, generally non-Hermitian, reflected with the adjoint.
    # Endpoint reading B/H[w] and its reflection are separated by s steps.
    Z = H[P].trace()
    M = P-2*w
    p = H[w]*H[P-w].T/Z
    lam,V = np.linalg.eigh(H[1])
    lam = np.maximum(lam,0.)
    for trial in range(8):
        B = rng.normal(size=p.shape)+1j*rng.normal(size=p.shape)
        mu = np.trace(B@H[P-w])/Z
        A = B-mu*H[w]
        np.testing.assert_allclose(np.trace(A@H[P-w]),0.,atol=5.e-14)
        F = A/H[w]
        cost = (p*abs(F)**2).sum()
        eig = abs(V.T@A@V)**2
        C = []
        for j in range(M+1):
            value = np.trace(A.conj().T@H[j]@A@H[M-j])/Z
            predicted = (lam**j)@eig@(lam**(M-j))/Z
            np.testing.assert_allclose(value,predicted,rtol=3.e-11,atol=4.e-13)
            le(0.,value.real)
            C.append(max(value.real,0.))
        le(C[0],cost)
        le(C[s],corr*cost)
        for left in range(M-1):
            for right in range(left+2,M+1):
                for j in range(left+1,right):
                    t = (j-left)/(right-left)
                    le(C[j],C[left]**(1-t)*C[right]**t)
    print("  Eight centered complex insertions, all Holder triples over 0..%d"%M)

def main():
    rng = np.random.default_rng(49941)
    A = rng.uniform(.25,1.15,size=(4,4))+1.7*np.eye(4)
    v = np.sqrt([.001,.370,.629])
    raw = [('rare ternary',.1*np.eye(3)+.9*np.outer(v,v),6,.16),
           ('four-state random Gram',A@A.T,5,.054),
           ('rank-two Gram',np.array([[25.,5.,5.],[5.,2.,5.],[5.,5.,17.]]),7,.365)]
    for name,K,m,x in raw:
        print(name)
        ev = np.linalg.eigvalsh(K)
        assert K.min()>0 and ev.min()>-1.e-12 and 0<x<.5
        H = [np.linalg.matrix_power(K/ev[-1],j) for j in range(50)]
        theta = pinned(H,m,x,16)
        ring(H,2,3,(m+2,m,m+1),theta)
        s = m+1
        corr,P = ring(H,2,2,(s,s,s),theta)
        reflection(H,P,2,s,corr,rng)

if __name__ == "__main__":
    main()
