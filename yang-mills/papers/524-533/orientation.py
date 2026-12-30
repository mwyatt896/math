"""Exact finite checks of the central sheet, four-cell weights and silent sum."""
from fractions import Fraction as Q
from itertools import combinations,product
import numpy as np

def centers(h):
    # Unit-cell index and choice of one of its four parallel faces.
    law={}
    for a,b in product(range(h),repeat=2):
        for i,j in product(range(2),repeat=2):
            z=(a+i,b+j)
            law[z]=law.get(z,Q())+Q(1,4*h*h)
    for z,w in law.items():
        assert w==Q(1,h*h)*Q(1,2**sum(x in (0,h) for x in z))
    assert sum(law.values())==1
    for k in (0,1):
        assert sum(w*z[k] for z,w in law.items())==Q(h,2)
    return len(law)
def unit_cells():
    spin=np.array([[1 if i in J else -1 for i in range(6)]
                   for J in combinations(range(6),3)])
    assert np.all(spin.sum(axis=1)==0)
    assert np.all(spin.T@spin==24*np.eye(6)-4)
    assert sum((spin[:,0]-spin[:,1])**2)==48
    for J in (.5,2,6):
        T=np.eye(20)*(1-np.exp(-J))+np.exp(-J)
        T=T/T.sum(axis=1,keepdims=True)
        p=(1-np.exp(-J))/(1+19*np.exp(-J))
        for lag in (1,2,10):
            B=spin.T@np.linalg.matrix_power(T,lag)@spin/20
            np.testing.assert_allclose(B,p**lag*(1.2*np.eye(6)-.2),atol=1e-13)
            assert abs(B.sum())<1e-13
    return len(spin)
if __name__=='__main__':
    print("Transverse weights:",sum(centers(h) for h in range(2,42,2)))
    print("Balanced spins:",unit_cells(),"transfer powers:",9)
