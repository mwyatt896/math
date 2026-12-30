"""Exact comparisons for recursively conditioning the variance at the next anchor.
Run with Python 3 and NumPy. The interval claims are decided by 2x2 rational
determinants. Floating arithmetic is used only for display and product checks.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import numpy as np

if not __debug__:
    raise RuntimeError('Enable assertions.')

def positive(A):
    assert A.shape == (2,2) and A[0,1]==A[1,0]
    return A[0,0]>0 and A[0,0]*A[1,1] > A[1,0]**2

def value(A,B):
    i=np.linalg.inv(np.linalg.cholesky(np.array(B,float)))
    return float(np.linalg.eigvalsh(i@np.array(A,float)@i.T)[-1])

def cap(forms,L,H):
    # Test lower and upper bounds for a maximum of generalized eigenvalues.
    assert all(positive(B) for A,B in forms)
    assert all(positive(H*B-A) for A,B in forms)
    assert any(not positive(L*B-A) for A,B in forms)
    return max(value(A,B) for A,B in forms)

def variance(p):
    return np.diag(p)-np.outer(p,p)

def bridge(shift):
    K=np.array([[F(17,2),F(5,2),F(5)],
                [F(5,2),F(1355,38),F(1)],
                [F(5),F(1),F(50,3)]],dtype=object)-shift*np.eye(3,dtype=int)
    w=np.array([F(4),F(38),F(3)])
    assert np.all(K>0) and np.all(K@w==(36-shift)*w)
    assert positive(K[:2,:2]) and sum(
        K[0,i]*(K[1,(i+1)%3]*K[2,(i+2)%3]-K[1,(i+2)%3]*K[2,(i+1)%3])
        for i in range(3))>0
    H=[np.linalg.matrix_power(K,i) for i in range(25)]
    T=K[:,None,:]*K[None,:,:]/H[2][:,:,None]
    assert np.all(T.sum(2)==1)
    def law(a,b,n,j):
        right=H[n-j][:,b] if b>=0 else w
        unnormalized=H[j][a]*right
        return unnormalized/sum(unnormalized)
    @lru_cache(None)
    def A(i,a,b,n):
        if i==1:
            y=law(a,b,n,2)
            form=sum(y[k]*variance(T[a,k]) for k in range(3))
        else:
            x=law(a,b,n,1)
            form=T[a].T@sum(x[k]*A(i-1,k,b,n-1) for k in range(3))@T[a]
        assert all(sum(r)==0 for r in form)
        return form
    def start(n,lo,hi):
        forms=[]
        for a,b in np.ndindex(3,3):
            total=variance(law(a,b,n,1))
            forms.append(((total-A(1,a,b,n))[:-1,:-1],total[:-1,:-1]))
        return cap(forms,F(lo,100000),F(hi,100000))
    def stationary():
        # A positive right Perron boundary gives a mixture of all length-m pins.
        # Since C, A1, A2 depend only on the first three anchors and their
        # backwards conditional laws, a lower bound here applies to every m.
        formsR,formsA=[],[]
        for a in range(3):
            z=law(a,-1,3,3)
            Q=H[2][a,:,None]*K/H[3][a,None,:]
            C=T[a].T@sum(z[k]*variance(Q[:,k]) for k in range(3))@T[a]
            den=A(1,a,-1,3)
            formsR.append((C[:2,:2],(den+C)[:2,:2]))
            formsA.append((A(2,a,-1,3)[:2,:2],den[:2,:2]))
        rv=cap(formsR,F(255 if not shift else 259,1000),F(256 if not shift else 260,1000))
        av=cap(formsA,F(2491 if not shift else 2522,10000),F(2492 if not shift else 2524,10000))
        print('shift %d  Perron lower bounds R=%.10f alpha=%.10f'%(shift,rv,av))
    stationary()
    if shift==0:
        m=11
        print('U10=%.10f'%start(10,45951,45952))
        alpha=cap([(A(2,a,b,m)[:2,:2],A(1,a,b,m)[:2,:2])
                   for a,b in np.ndindex(3,3)],F(2491,10000),F(2496,10000))
        print('m=11  alpha=%.10f < .48*(1-.48)'%alpha)
    else:
        u,m=F(45,100),13
        print('U11=%.10f  U12=%.10f'%(start(11,42074,42075),start(12,40345,40346)))
        cost=cap([((A(2,a,b,m)+A(3,a,b,m)/(1-u)**2)[:2,:2],A(1,a,b,m)[:2,:2])
                  for a,b in np.ndindex(3,3)],F(43985,100000),F(43986,100000))
        print('m=13  second test=%.10f < .45'%cost)
    for n in range(m,25):
        for a,b in np.ndindex(3,3):
            den=variance(law(a,b,n,1))
            u=F(45 if shift else 48,100)
            assert positive((A(1,a,b,n)-(1-u)*den)[:2,:2])
    # Independent direct prefix enumeration for A1-A3, no recursion on forms.
    for a,b in np.ndindex(3,3):
        s=[np.zeros((3,3),dtype=object) for _ in range(3)]
        for x,y,z,t in product(range(3),repeat=4):
            wt=K[a,x]*K[x,y]*K[y,z]*K[z,t]*H[m-4][t,b]/H[m][a,b]
            t2=T[x]@T[a]
            t3=T[y]@t2
            diffs=[np.eye(3,dtype=int)[x]-T[a,y],T[a,y]-t2[z],t2[z]-t3[t]]
            for j,diff in enumerate(diffs):
                s[j]+=wt*np.outer(diff,diff)
        assert all(np.all(mat==A(j+1,a,b,m)) for j,mat in enumerate(s))
    return [np.array(A(j,0,1,m),float) for j in (1,2,3)],np.diag(np.array(law(0,1,m,1),float))

def product_check(data):
    a,Q=data
    w=(1.,1./.55**2)
    def price(a,Q,d):
        cur=Q.copy()
        terms=[]
        for i in range(3):
            def power(x):
                r=x
                for _ in range(1,d):
                    r=np.kron(r,x)
                return r
            terms.append(power(cur)-power(cur-a[i]))
            cur-=a[i]
        return value((terms[1]*w[0]+terms[2]*w[1])[:-1,:-1],terms[0][:-1,:-1])
    for d in (2,3,4):
        np.testing.assert_allclose(price(a,Q,d),price(a,Q,1),rtol=1.e-9)
    print('Product prices agree through four copies.')

if __name__=='__main__':
    bridge(0)
    product_check(bridge(1))
    print('Exact pin, Perron and direct enumeration checks passed.')
