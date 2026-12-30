"""Finite tests of (D1)-(D3),(D6) and limits of defect transport.
No tests of Wilson asymptotics or uniform analytic bounds."""
import numpy as np
from itertools import product
from numpy.linalg import norm,matrix_power
J=np.ones((2,2))/2
I=np.eye(2)
rng=np.random.default_rng(490493)
tests=paths=obs=0
for N,q in [(3,.06),(4,.11),(5,.2),(6,.05)]:
    t=(1-q)**N
    K=(1-t)*I+t*J
    masks=[];values=[];masses=[];caps=[]
    for flags in product([0,1],repeat=N):
        p=q**sum(flags)*(1-q)**(N-sum(flags))
        for bit in ([0,1] if sum(flags) else [-1]):
            masks.append(flags);values.append(bit)
            masses.append(p/(2 if sum(flags) else 1))
            caps.append(I[bit] if sum(flags) else J[0])
    masks=np.array(masks,bool)
    values=np.asarray(values)
    omega=np.array(masses)
    Vstar=np.array(caps)
    U=2*Vstar.T*omega
    C=Vstar@K@U
    Kh=J+np.sqrt(1-t)*(I-J)
    def P(A): return U[:,A]@Vstar[A,:]
    def S(A): return Kh@P(A)@Kh
    def exit_rate(A): return 1-omega[A]@C[A][:,A].sum(1)/omega[A].sum()
    assert np.allclose(U@Vstar,K)
    assert np.allclose(C.sum(1),1.)
    assert np.allclose(omega@C,omega)
    for req in product([0,1],repeat=N):
        if sum(req):
            B=masks[:,np.array(req,bool)].all(1)
            np.testing.assert_allclose(P(B),q**sum(req)*I)
            obs+=1
    for _ in range(48):
        A=rng.random(len(omega))<.4
        G=rng.random(len(omega))<.5
        a=omega[A].sum()
        if not a: continue
        s=norm(S(A),2)
        assert 1-2*exit_rate(A)<=s+1.e-12
        assert s**2<=1-t+t*a+1.e-12
        mismatch=norm(P(A^G),2)
        assert norm(S(A)-S(G),2)<=mismatch+1.e-12
        assert abs(a-omega[G].sum())<=mismatch+1.e-12
        if a<=.5 and mismatch<=1/6:
            assert omega[G].sum()<=2/3+1.e-12
            assert exit_rate(A)>=(1-norm(S(G),2)-mismatch)/2-1.e-12
        tests+=1
    A=values==1
    np.testing.assert_allclose(exit_rate(A),1-(1-t)*(1-t/2))
    a=omega[A].sum()
    # Tag by first active label, allow self or next label.
    tag=np.argmax(masks,axis=1)
    E=[A&(tag==i) for i in range(N)]
    def moves(i): return [i,(i+1)%N]
    escaped=sum(omega[E[i]]@C[E[i]][:,E[j]].sum(1)
                for i in range(N) for j in range(N) if j not in moves(i))/a
    assert exit_rate(A)+escaped >=(1-4*q)/2-1.e-12
    for n in range(2,6):
        messages=np.array([omega*event for event in E])
        for k in range(n):
            trans=messages@C
            messages=trans+np.roll(trans,1,axis=0)
            messages*=masks.T if k<n-1 else np.stack(E)
        assert messages.sum()<=a*2**n*q**(n-1)+1.e-12
        paths+=1
print("Defect comparisons:",tests,"joint label kernels:",obs,"path bounds:",paths)

