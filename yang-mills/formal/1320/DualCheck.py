"""Exact finite check with a persistent component and noisy binary transport."""
from fractions import Fraction as Q
from itertools import product
for delta in (Q(0),Q(1,8),Q(1,2),Q(1)):
    for rho in (Q(0),Q(1,3),Q(15,16),Q(1)):
        score=Q(0)
        for x,y,z in product((-1,1),repeat=3):
            p=(1+rho*x*y)/8
            F=10*z+x
            H=x
            U=H-rho*y
            score+=p*(2*F*U-U*U)
        assert score==1-rho**2
        # Replace H by (1-delta)H
        trial=(1-delta**2)*score
        assert trial==sum((1+rho*x*y)/8*(2*(10*z+x)*(1-delta)*(x-rho*y)-(1-delta)**2*(x-rho*y)**2) for x,y,z in product((-1,1),repeat=3))
        print(delta,rho,score,trial)
