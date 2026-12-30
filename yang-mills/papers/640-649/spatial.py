"""O5 under the spatial swap. Numerical diagonalization on every local binary boundary type."""
import numpy as np
from itertools import product
from functools import lru_cache
P=.15*np.eye(2)+.85*np.array([.98,.02])[None,:]
@lru_cache(None)
def rho(x,y,l,r):
    W=(P[x,:]*[1,np.exp(l)])[:,None]*P*(P[:,y]*[1,np.exp(r)])[None,:]
    return abs(np.linalg.det(W))/np.sqrt(W.sum(0).prod()*W.sum(1).prod())
@lru_cache(None)
def Q(x,y,t):
    p=P[x,:]*P[:,y]*[1,np.exp(t)]
    v=np.sqrt(p/p.sum())
    return np.eye(2)-np.outer(v,v)
assert 1-2*rho(1,1,0,0)<-.035
mn=1
count=0
for x,y,z,v in product((0,1),repeat=4):
    for a,b,c,d,e in product((-.01,0,.01),repeat=5):
        # Fixed neighbors x,y,z,v at -3,-1,1,3 respectively.
        W=[1-.005-rho(i,z,b,c)-rho(y,j,c,d) for i,j in product((0,1),repeat=2)]
        B=np.diag(W)+np.kron(Q(x,y,a),np.eye(2))+np.kron(np.eye(2),Q(z,v,e))
        mn=min(mn,np.linalg.eigvalsh(B)[0])
        count+=1
assert count==3888 and mn>.042
print('Spatial test,',count,'four-state conditional matrices passed. Minimum %.8f'%mn)
