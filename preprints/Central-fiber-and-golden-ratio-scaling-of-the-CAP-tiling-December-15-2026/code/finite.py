"""Quotient arithmetic for coordinates in the basis 1, eta, pi, eta*pi."""
from fractions import Fraction
ZERO=(0,0,0,0)
ONE=(1,0,0,0)


def qprod(x,y,z,w):
    return (x*z-y*w, x*w+y*z+3*y*w)


class Ring:
    def __init__(self, n):
        self.n = n
        self.m = 3**((n+1)//2)
        self.d = 3**(n//2)

    def red(self, a,b,c,d):
        return a%self.m, b%self.m, c%self.d, d%self.d

    def embed(self, x):
        a,b,c,d=map(Fraction,x)
        def reduce(q,m):
            return q.numerator*pow(q.denominator,-1,m)%m
        return (reduce(a+c/2,self.m),reduce(b+d/2,self.m),
                reduce(c/2,self.d),reduce(d/2,self.d))

    def add(self,x,y):
        return self.red(*(a+b for a,b in zip(x,y)))

    def sub(self,x,y):
        return self.red(*(a-b for a,b in zip(x,y)))

    def mul(self,x,y):
        a,b,c,d=x
        e,f,g,h=y
        ac,bc=qprod(a,b,e,f)
        ad,bd=qprod(c,d,g,h)
        ae,be=qprod(a,b,g,h)
        af,bf=qprod(c,d,e,f)
        return self.red(ac-3*ad,bc-3*bd,ae+af,be+bf)

    def sigma(self,x,sign):
        a,b,c,d=x
        return self.red(a+3*b,-b,sign*(c+3*d),-sign*d)

    def power(self,x,k):
        result=ONE
        while k:
            if k%2:
                result=self.mul(result,x)
            x=self.mul(x,x)
            k//=2
        return result

