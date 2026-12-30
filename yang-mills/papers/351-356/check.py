"""Finite checks for CCCLI to CCCLVI. Python 3 with NumPy. No physical limit is certified."""
import math
from fractions import Fraction as Q
from itertools import product
import numpy as np
from numpy.linalg import matrix_power as power
rng=np.random.default_rng(351)

def check(flag,label):
    if not flag:
        raise ArithmeticError(label)
def near(a,b):
    np.testing.assert_allclose(a,b,atol=1e-10,rtol=1e-9)

def ring():
    count=0
    for n in (2,3,4):
        for rep in range(6):
            R=rng.uniform(.05,1,(n,n))
            A=R.T@R+np.diag(rng.uniform(0,8,n))
            A/=np.linalg.eigvalsh(A)[-1]
            H=power(A,4)
            Z=np.trace(H)
            mu=np.diag(H)/Z
            def L(d):
                return power(A,d)/np.sqrt(np.outer(mu,mu))
            for gaps in [(7,7,7,7),(6,8,6,8)]:
                z=np.trace(power(A,sum(gaps)))
                K=[L(i) for i in gaps]
                check(max(C.max() for C in K)<=Z+1e-11,"kernel bound")
                pair=np.zeros((n,n))
                for x in product(range(n),repeat=4):
                    val=math.prod(mu[x[i]]*K[i][x[i],x[(i+1)%4]] for i in range(4))/z
                    direct=math.prod(power(A,gaps[i])[x[i],x[(i+1)%4]] for i in range(4))/z
                    near(val,direct)
                    pair[x[0],x[2]]+=val
                    count+=1
                near(pair.sum(),1)
                near(pair,np.outer(mu,mu)*L(sum(gaps[:2]))*L(sum(gaps[2:]))/z)
            for h in [1,2,8]:
                K=power(A,h)
                K/=np.linalg.norm(K)
                root=np.linalg.norm(K,axis=0)
                p0=np.linalg.eigvalsh(K)[-1]**2
                check(p0**1.5-1e-11<=root@K@root<=math.sqrt(p0)+1e-11,"affinity")
    print("Cyclic density terms",count,"and 54 half-ring affinity tests passed.")

def filters():
    u=np.linspace(0.,1.,5001)
    x=np.sqrt(u)
    for h in range(8,141):
        l=h//4;J=l*l;r=h-2*(l-1)
        a=np.ones_like(x); b=2*x
        for _ in range(l-2):
            a,b=b,2*x*b-a
        val=x**r*(b/l)**2
        G=np.ones_like(u)
        G[:-1]=(1-u[:-1]**J)/(J*(1-u[:-1]))
        check(np.max(val**2-u**r*(G/(1-math.exp(-1)))**2)<2e-11,"filter")
        near(val[-1],1)
    print("Shifted filter grid",133*len(u),"points passed.")
    a=(Q(-1,2),Q(-1,2)); c=(Q(1,2),Q(-1,4))
    b=(0,Q(-3,8)); d=(Q(-3,4),Q(-9,16))
    check(all((a[i]+c[i])/2==b[i] and (2*d[i]+b[i])/3==a[i] for i in (0,1)),"exponents")
    print("Two likelihood exponent identities passed exactly.")

def swap():
    for it in range(100):
        w=rng.lognormal(0,1.7,(3,4,2))
        f=rng.uniform(size=w.shape)
        p=w/w.sum()
        px=p.sum(axis=(1,2)); py=p.sum(axis=(0,2))
        x=(f*p).sum(axis=(1,2))/px;y=(f*p).sum(axis=(0,2))/py
        dA=((f-y[None,:,None])**2*p).sum()
        dB=((f-x[:,None,None])**2*p).sum()
        dU=((f-(f*p).sum())**2*p).sum()
        mu=p.sum(axis=2)/px[:,None]
        aff=np.sqrt(mu)@np.sqrt(mu).T
        for h in (0.2,0.6,0.9,0.99):
            rhs=dB+4*(dA+dB)/h**2+0.5*np.outer(px,px)[aff<h].sum()
            check(dU<=rhs+1e-10,"loss")
        for i,j in product(range(3),repeat=2):
            W=np.outer(mu[i],mu[j])
            D=np.log(W/W.T)
            near((W*np.exp(-D/2)).sum(),aff[i,j]**2)
            for C in (0.3,3,6):
                pc=W[np.abs(D)<=C].sum()
                check(math.exp(-C/2)*pc-1e-12<=aff[i,j]**2<=pc+2*math.exp(-C/2)+1e-12,"swap tails")
    print("100 finite wing laws, 900 swap identities, 2700 tail checks passed.")

def grid():
    for m in (16,17,64,79):
        r=m//2; N=math.lcm(12,2*r)*2
        for P in range(3*N,4*N):
            b=P//N
            c=lambda i:i*P//N
            tau=2*((r-2)*b//2)
            for i in range(0,N,2*r):
                for t in (0,b):
                    check(min(c(i+r)-c(i)-t,c(i+2*r)+t-c(i+r))>tau,"interval")
                for j in (i,i+r):
                    check(c(j-1)<c(j) and c(j+2*r)<=c(j+m),"bridge")
    print("All fine remainders at stride 3 passed for m = 16, 17, 64, 79.")

def hidden():
    J=np.array([[0.,1.],[1.,0.]])
    mu=.30;L=12;s=3
    exact=(math.exp(-mu*s)+math.exp(-mu*(L-s)))/(1+math.exp(-mu*L))
    old=math.inf
    for k in (10,30,100,300,1000):
        a=1/k;P=L*k
        A=np.array([[1.,a*a],[a*a,math.exp(-mu*a)]])
        z=np.trace(power(A,P))
        val=np.trace(J@power(A,s*k-1)@J@power(A,P-s*k-1))/z
        bad=1-(1+math.exp(-mu*L))/z
        err=abs(val-exact)
        if k>=100: check(err<old,"switch convergence")
        old=err
        print(f"Switch P={P:5d}, nonconstant={bad:.7f}, insertion={val:.7f}, limit={exact:.7f}")
    check(bad<5e-5 and err<.001,"switch limit")

def gaussian():
    for l in (4,6,8):
        s=l-1
        I=np.eye(s);D=2*I-np.eye(s,k=1)-np.eye(s,k=-1)
        kron=lambda a,b,c:np.kron(a,np.kron(b,c))
        K=kron(D,I,I)+kron(I,D,I)+kron(I,I,D)
        z=kron(np.ones(s),np.ones(s),I[l//2-1])
        val=z@np.linalg.solve(K,z)/l**3
        j=np.arange(1,l,2)
        w=2/l**2/np.tan(j*np.pi/(2*l))**2
        eig=4*np.sin(j*np.pi/(2*l))**2
        spectral=sum(w[i]*w[k]*w[h]*eig[h]/((4-eig[h])*(eig[i]+eig[k]+eig[h]))
                     for i,k,h in product(range(len(j)),repeat=3))
        near(val,spectral)
        check(val<=1/12+1/(4*l),"block bound")
    print("Direct Green matrix inversions and sine expansion agree.")
    # 355/113 exceeds pi. Taylor lower bound through -x^6/720.
    hi=Q(355,113)
    C=lambda x:1-x*x/2+x**4/24-x**6/720
    U=hi**8/(128*C(hi/34)**2*C(hi/18)*Q(63,64))
    n=17
    L=5*Q(n*n,n*n+1)*(2-Q(5,n*n+1))**3*Q(6,5)**4
    check(U<Q(7713,100)<Q(8053,100)<L,"strict scaled margins")
    print(f"Rational upper bound {float(U):.8f} < 77.13 < 80.53 < {float(L):.8f}.")
    m=64;n=m+1;t=1-Q(5,n*n+1)
    c=Q(5*n*(n+1),6*(n*n+1))**4
    A=t*(1+t)**3/8
    B=(1-t)*(1+t)**3+Q((n-3)*(n-2)*(n-1)*(n*n+6*n+5),n*(n**4-1))-t**4
    gamma=(c*Q(1,50)-B)/A
    check(gamma>Q(1,1500),"illustrative gamma")
    print(f"m=64 threshold {float(B/c):.12f}, trial Gamma {float(gamma):.12f}, alpha {math.asinh(math.sqrt(gamma)/59):.12f}.")

if __name__=="__main__":
    ring();filters();swap();grid();hidden();gaussian()
    print("Finite checks complete. No physical scaling estimate is certified.")
