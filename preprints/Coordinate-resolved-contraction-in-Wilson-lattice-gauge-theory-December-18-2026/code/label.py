"""DCXLVII. Direct two-site projection matrices, product and critical scores."""
import numpy as np
from itertools import product
from fractions import Fraction as Q
def E(mass, cells):
    # conditional expectation in square-root coordinates
    same=np.all(cells[:,None,:]==cells[None,:,:],axis=2)
    return same*np.sqrt(mass[:,None]*mass[None,:])/(same@mass)[:,None]
def chain(s,p):
    return s*np.eye(2)+(1-s)*np.array([1-p,p])[None,:]
def check(d):
    states=np.array(list(product(range(2),repeat=2*d)))
    U,V=states[:,:d],states[:,d:]
    laws=[chain(.15,.02),chain(.5,.18),chain(.135,.005)][:d]
    ct=0
    for xz in product(range(2),repeat=2*d):
        mass=np.ones(len(states)); scores=[]
        for a,P in enumerate(laws):
            x,z=xz[a],xz[a+d]
            W=P[x,:,None]*P*P[None,:,z]
            mass*=W[U[:,a],V[:,a]]
            scores.append(abs(np.linalg.det(W))/np.sqrt(np.prod(W.sum(axis=0))*np.prod(W.sum(axis=1))))
        q=[]
        for A,B in ((U,V),(V,U)):
            seq=[E(mass,np.column_stack((B,A[:,:j]))) for j in range(d+1)]
            q.append(np.diff(seq,axis=0))
        H,J=(l.sum(axis=0) for l in q)
        terms=q[0]+q[1]
        M=H@J+J@H+sum(t*a for t,a in zip(scores,terms))
        assert np.linalg.eigvalsh(M)[0]>-1e-10
        for term in terms:
            assert np.linalg.eigvalsh(M-.001*term)[0]<-1e-6
        ct+=1
    return ct
print('L1 and sharpness, direct product pairs:',sum(map(check,[1,2,3])))
p=Q(1,50);s=Q(3,20)
P=[[s*(i==j)+(1-s)*[1-p,p][j] for j in range(2)] for i in range(2)]
G=[[Q('1.738'),Q('1.479')],[Q('1.479'),Q('.963')]]
for x,y,v in product(range(2),repeat=3):
    w=[P[y][j]*P[j][v] for j in range(2)]
    assert sum(w[j]/(G[x][j]+2-Q('1.08')) for j in range(2))<sum(w)/2
print('L4 one-factor inverse trial passes, threshold 1.08.')
