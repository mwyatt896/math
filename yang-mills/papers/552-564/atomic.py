"""Synthetic discrete spectral test of isolated-mode changes. No gauge simulation."""
import math
from fractions import Fraction as Q
from itertools import product
import numpy as np
# Pole distributions need not be uniform. Work with scaled Stieltjes masses.
A=[[Q(1),Q(5,4),Q(2)],[Q(4),Q(9,2),Q(5)],[Q(8),Q(33,4),Q(9)]]
weights=[[Q(1,3),Q(1,9),Q(1,7)], [Q(1,4),Q(7,12),Q(2)], [Q(1,20),Q(3,4),Q(1)]]
eps=Q(1,24)
initial={a:wt for vals,w in zip(A,weights) for a,wt in zip(vals,w)}
final=initial.copy()
for atoms in product(*A):
    law=math.prod(initial[a]/sum(w) for a,w in zip(atoms,weights))
    for a in atoms:
        final[a]+=eps*law*(-a)/math.prod(z-a for z in atoms if z!=a)
assert min(final.values())>0
assert sum(final.values())==sum(initial.values())
def pole(w,x): return sum(c/(a+x) for a,c in w.items())
assert pole(final,0)==pole(initial,0)
for i in range(1,101):
    x=Q(i,20)
    cost=eps*x*math.prod(sum(initial[z]/(z+x) for z in values)/sum(w) for values,w in zip(A,weights))
    assert pole(final,x)-pole(initial,x)==cost>0
for b in (16,32,64,128):
    def band(w):
        return sum(2/b*float(c)/math.expm1(2*math.acosh(1+float(a)/b**2)) for a,c in w.items() if 2.7 < b*math.acosh(1+float(a)/b**2)<3.3)
    assert band(final)-band(initial)>1e-4
# Momentum polynomials f_s and f_s^2 cancel denominator at all large displacements.
for L,s in ((120,7),(160,12),(224,18),(320,25)):
    x=2-2*np.cos(np.arange(L)*2*np.pi/L)
    u=x+0.043
    theta=np.arccos(1-u/9)
    f=(np.sin(s*theta/2)/s/np.sin(theta/2))**4
    P=x/u
    for j in (1,2):
        p=np.fft.ifft(P*(1-f**j))
        assert np.max(abs(p[4*s:L-4*s+1]))<1e-11
print("Isolated spatial mode: 100 discrete pole evaluations, 4 band changes and 8 finite-range checks.")
