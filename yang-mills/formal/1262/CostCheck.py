"""Exact Cayley interpolation check on all numerator monomials."""
from fractions import Fraction as Q
from math import prod
count=0
for d in range(1,7):
    for a in (1,7,61):
        delta=Q(1,4*d*a)
        nodes=[j*delta for j in range(2*d+1)]
        for t in [Q(-10),Q(-1,7),Q(0),Q(3,2),Q(10**8),None]:
            weights=[]
            for j,x in enumerate(nodes):
                val=(1+x*x)**d*prod((1 if t is None else t-y)/(x-y)
                                    for k,y in enumerate(nodes) if j!=k)
                if t is not None: val/=(1+t*t)**d
                assert abs(val)<=(2/delta)**(2*d)
                weights.append(val)
            for m in range(2*d+1):
                actual=sum(w*x**m/(1+x*x)**d for w,x in zip(weights,nodes))
                expected=t**m/(1+t*t)**d if t is not None else int(m==2*d)
                assert actual==expected
                count+=1
print(count, 'exact Cayley polynomial reproduction checks')
