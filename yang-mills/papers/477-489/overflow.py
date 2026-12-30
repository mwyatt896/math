"""Rare-record deletion tests on the marked two-bit chain of latent.py."""
import contextlib
import io
from pathlib import Path
import runpy
import numpy as np
from numpy.linalg import matrix_power,norm

with contextlib.redirect_stdout(io.StringIO()):
    model=runpy.run_path(str(Path(__file__).with_name("latent.py")))
K,pi,omega,U,Vs,C,d,joint_z,unit,equal=(model[t] for t in
    "K pi omega U Vs C d joint_z unit equal".split())
rng=np.random.default_rng(477488)
J=omega[:,None]*C
def exit_rate(A):
    return J[A][:,~A].sum()/omega[A].sum()

# Direct periodic enumeration on the fine chain, with fresh auxiliary coins
# on each slab. Reflection reverses both cap positions before marking.
rings=[]
for k in (1,2):
    path=np.indices((len(K),)*(2*k*d),dtype=np.int16).reshape(2*k*d,-1)
    weight=K[path,np.roll(path,-1,axis=0)].prod(axis=0)
    denominator=matrix_power(K,2*k*d).trace()
    equal(weight.sum(),denominator)
    rings.append((k,path[::d],weight/denominator,denominator))

n=len(omega)
# Include exceptionally rare, one-sided and common events.
Bs=[np.arange(n)==i for i in np.argsort(omega)[:3]]
Bs.extend([omega<1.e-3,omega<1.e-2,omega>.01,
           np.arange(n)%2==0,np.arange(n)%5==1,
           rng.random(n)<.25,np.ones(n,bool),np.zeros(n,bool)])
tests=deleted=0
for B in Bs:
    PB=U[:,B]@Vs[B]
    Q=joint_z[B].sum(axis=0)/joint_z.sum(axis=0)
    equal(PB,matrix_power(K,d)*Q)
    G=unit(PB,pi)
    eta=norm(G,2)
    assert norm(unit(C[:,B]@C[B],omega),2)<=eta+1.e-12
    for k,cap,weight,denom in rings:
        marks=np.ones(len(weight))
        for i in range(2*k):
            x,y=cap[i],cap[(i+1)%(2*k)]
            marks*=Q[y,x] if i%2 else Q[x,y]
        observed=marks@weight
        predicted=matrix_power(G@G.T,k).trace()/denom
        np.testing.assert_allclose(observed,predicted,rtol=1.e-10,atol=1.e-100)
    As=[np.ones(n,bool),B,~B,omega>.005]
    As.extend(rng.random(n)<t for t in np.linspace(.025,.995,40))
    for A in As:
        p=omega[A].sum()
        if p==0: continue
        e=exit_rate(A)
        middle=omega[A&B].sum()
        endpoints=J[A][:,B].sum(axis=0)@C[B][:,A].sum(axis=1)
        assert middle<=endpoints+2*p*e+1.e-13
        assert endpoints<=p*eta+1.e-13
        assert middle<=p*(eta+2*e)+1.e-13
        tests+=1
        if 1-eta-2*e>1.e-12:
            assert omega[A&~B].sum()>0
            assert exit_rate(A&~B)<=(eta+2*e)/(1-eta-2*e)+1.e-12
            deleted+=1
assert deleted>20
print('Alternating abutting collars:',len(Bs)*len(rings),'ring laws,',
      len(Bs),'operator bounds,',tests,'exit comparisons,',deleted,'deletion bounds.')

# F5-F7. Test fitting-only kernels in open, unnormalized coordinates,
# and the excursion expansion independently in stationary coordinates.
left,right,mu,bare,b,m,lam,lam0,Chat=(model[t] for t in
    "left right mu bare b m lam lam0 Chat".split())
assert m % 2==0
gap=matrix_power(K,m//2)
tests=truncations=0
for B in Bs:
    if B.all(): continue
    F=~B
    PB=U[:,B]@Vs[B]
    eta=norm(unit(PB,pi),2)
    S=unit(gap@(U[:,F]@Vs[F])@gap,pi)
    singular=np.linalg.svd(S,compute_uv=False)
    assert np.max(abs(singular-lam**b))<=eta+2e-12
    # Full weighted matrix products, providing an independent test
    # of the normalization and cap ordering in the formula.
    DL=left[F]@matrix_power(bare,m)@left[F].T*mu[None,F]
    DR=right[F]@matrix_power(bare,m)@right[F].T*mu[None,F]
    nu=np.linalg.eigvals(DL@DR)/lam0**(2*b)
    assert np.max(abs(nu.imag))<1e-11 and np.min(nu.real)>-1e-11
    sq=np.sort(np.r_[nu.real,np.zeros(len(K))])[::-1]
    equal(sq[:len(K)],singular**2)
    equal(sq[len(K):],0.)
    assert np.max(abs(np.sqrt(sq[:len(K)]/sq[0])-lam**b))<=2*eta+1.e-7
    tests+=1
    if not B.any(): continue
    ff=Chat[np.ix_(F,F)]
    fb=Chat[np.ix_(F,B)]
    bf=Chat[np.ix_(B,F)]
    bb=Chat[np.ix_(B,B)]
    z=1.16+0.21j
    correction=fb@np.linalg.solve(z*np.eye(len(bb))-bb,bf)
    equal(np.linalg.inv(z*np.eye(n)-Chat)[np.ix_(F,F)],
          np.linalg.inv(z*np.eye(len(ff))-ff-correction))
    estimate=np.zeros_like(correction)
    for j in range(1,9):
        term=fb@matrix_power(bb,j-1)@bf
        assert norm(term,2)<=eta**j+1.e-12
        estimate+=term/z**j
        q=eta/abs(z)
        assert norm(estimate-correction,2)<=q**(j+1)/(1-q)+1.e-12
        truncations+=1
print("Fitting-only spectral products:",tests,"complex excursion tails:",truncations)

