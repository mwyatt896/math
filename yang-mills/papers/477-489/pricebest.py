"""Finite checks for the coarse-link density and short-rectangle estimates."""
import numpy as np
rng=np.random.default_rng(481)
def quat(q):
    a,b,c,d=q
    return np.array([[a+1j*b,c+1j*d],[-c+1j*d,a-1j*b]])
def haar():
    q=rng.normal(size=4)
    return quat(q/np.linalg.norm(q))
def rot(v):
    a=np.linalg.norm(v)
    return quat([np.cos(a),*list(v*np.sinc(a/np.pi))])
I=np.eye(2,dtype=complex)
for m in range(1,17):
    for _ in range(12):
        U=[haar() for j in range(m)]
        C=[sum(haar() for _ in range(6)) for j in range(m)]
        def action(g):
            return -sum(.5*np.trace(x@y).real for x,y in zip(g,C))
        v=rng.normal(size=3)
        val=[]
        for sign in (-1,1):
            V=[]; P=I; Q=I
            for i,g in enumerate(U):
                a=P.conj().T@rot(sign*v/m)@P@g
                V.append(a); P=P@g; Q=Q@a
                assert np.allclose(Q,rot(sign*v*(i+1)/m)@P,atol=1e-12)
            val.append(action(V))
        assert np.mean(val)-action(U)<=3*(v@v)/m+1e-10
print('coarse SU(2) link products and symmetric Hessian bounds: 192 cases')
# Exact nonabelian product identity in a frame with vertical links trivial.
for a in range(1,13):
    for b in range(1,8):
        edges=[[I]+[haar() for j in range(b)] for i in range(a)]
        Z=I; R=I
        for i in reversed(range(a)):
            R=R@edges[i][-1].conj().T
            for j in range(b):
                Z=Z@edges[i][j]@edges[i][j+1].conj().T
        assert np.allclose(R,Z,atol=1e-12)
print('noncommuting column telescoping: 84 rectangles')
# Finite torus covariance of a sum of elementary faces from the projector
# and, separately, the Green pairing with its edge boundary.
for L in (12,16,24):
    fr=np.fft.fftfreq(L)
    e=np.exp(2j*np.pi*fr)-1
    q=np.abs(e)**2
    q1=q[:,None,None,None]; q2=q[None,:,None,None]
    den=q1+q2+q[None,None,:,None]+q[None,None,None,:]
    Green=np.divide(1,den,out=np.zeros_like(den),where=den>0)
    for a in range(1,7):
        b=max(1,a-1)
        f=np.zeros((L,L)); f[:a,:b]=1
        fhat=np.fft.fftn(f)[:,:,None,None]
        proj=np.mean((q1+q2)*Green*abs(fhat)**2)
        boundary=0.
        for j in (0,1):
            edge=np.roll(f,1,axis=j)-f
            edgehat=np.fft.fftn(edge)[:,:,None,None]
            boundary+=np.mean(Green*abs(edgehat)**2)
        assert abs(boundary-proj)<1e-10 and 0<proj<=2*(a+b)
print('finite boundary Green and projection comparisons: 18 rectangles')

# Reflected difference used by the shorter cutoff. Compare the sign
# and the exact dipole Green norm in a periodic free-field benchmark.
for L in (14,18,24):
    u=2*np.pi*np.arange(L)/L
    q=2-2*np.cos(u)
    q1=q[:,None,None,None]; q2=q[None,:,None,None]
    den=q1+q2+q[None,None,:,None]+q[None,None,None,:]
    Green=np.divide(1,den,out=np.zeros_like(den),where=den>0)
    proj=((q1+q2)*Green).mean(axis=(2,3))
    for a in range(1,7):
        f=np.zeros((L,L)); f[:a,:a]=1
        g=f[:,::-1]
        A,B=map(np.fft.fftn,(f,g))
        sign=np.mean((A.conj()*B).real*proj)
        assert sign<1e-10
        norm=np.mean(abs(A-B)**2*proj)
        assert norm>=2*np.mean(abs(A)**2*proj)-1e-10
        grad=sum(abs(np.fft.fftn(np.roll(f-g,1,axis=j)-(f-g)))**2 for j in (0,1))
        assert abs(norm-(grad*Green.mean(axis=(2,3))).mean())<1e-10
print("reflected dipole comparisons: 18 rectangles")

