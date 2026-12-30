"""Finite rational tests of the conditional projection formulae in DLXXXI."""
from fractions import Fraction as F
from math import factorial
import sympy as sp

def average(first,second,weights):
    return sum(first[i,j]*second[i,j]*weights[i,j] for i in range(3) for j in range(3))/3

I=sp.eye(3)
U=sp.ones(3)/3
C=sp.Matrix([[0,1,-1],[-1,0,1],[1,-1,0]])
gradient=sp.Matrix(3,3,lambda i,j:j-i)
checks=0
for num in range(1,11):
    theta=sp.Rational(num,11)
    K=theta*I+(1-theta)*U
    for n in range(1,7):
        outer=K**(2*n+1)
        for Y in (C,gradient,gradient+2*C):
            V=K.multiply_elementwise(Y)
            nume=(K**n)*V*(K**n)
            H=sp.Matrix(3,3,lambda i,j:nume[i,j]/outer[i,j])
            g=V.T*sp.ones(3,1)
            h=(I-outer+U).inv()*K**n*g
            A=sp.Matrix(3,3,lambda i,j:h[j]-h[i])
            diff=outer.multiply_elementwise(H-A)
            assert diff*sp.ones(3,1)==sp.zeros(3,1)==diff.T*sp.ones(3,1)
            assert average(A,A,outer)==2*(h.T*K**n*g)[0]/3
            assert average(H,H,outer)==average(H-A,H-A,outer)+average(A,A,outer)
            if Y==C:
                assert g==sp.zeros(3,1)
                assert average(H,H,outer)/average(C,C,K)==theta**(4*n)*(1-theta)/(1-theta**(2*n+1))
            checks+=1
assert F(2*factorial(4),64*2**5)==F(3,128)
print('DLXXXI: %d exact finite additive and two-boundary projections, including 60 currents. Coefficient 3/128 checked.'%checks)
