"""Test the necessary period determinant of H462 by exact Taylor jets over Q(b)."""
import sympy as S
from math import prod
from sympy.polys.fields import field
K,b=field('b',S.QQ)
assert __debug__
class Jet:
    def __init__(self, x):
        self.v = ([K(x)] + [K.zero]*4 if not isinstance(x,list)
                  else [K(a) for a in x])
    def __add__(self, other):
        if not isinstance(other,Jet):other=Jet(other)
        return Jet([a+b for a,b in zip(self.v,other.v)])
    __radd__=__add__
    def __neg__(self):return Jet([-a for a in self.v])
    def __sub__(self,other):return self+(-other)
    def __rsub__(self,other):return other+(-self)
    def __mul__(self,other):
        if not isinstance(other,Jet):other=Jet(other)
        return Jet([sum(self.v[i]*other.v[k-i] for i in range(k+1)) for k in range(5)])
    __rmul__=__mul__
    def __truediv__(self,other):
        if not isinstance(other,Jet):other=Jet(other)
        r=[]
        for i in range(5):
            r.append((self.v[i]-sum(r[j]*other.v[i-j] for j in range(i)))/other.v[0])
        return Jet(r)
    def __rtruediv__(self,other):return Jet(other)/self
    def __pow__(self,n):return prod([self]*n)
    def diff(self):return Jet([j*self.v[j] for j in range(1,5)]+[0])

def Da(a,b):
    return [-7/(27*a**2*(a-1)),
     -(197*a**3-340*a**2*b-81*a**2+116*a*b**2+144*a*b-36*b**2)/(135*a**2*(a-1)*(a-b)**2),
     -(11*a**2-9*a*b-8*a+6*b)/(5*a*(a-1)*(a-b)),
     b*(3*a*b-2*a-6*b**2+5*b)/(15*a**2*(a-1)*(a-b)**2),
     b**2*(b-1)/(5*a**2*(a-1)*(a-b))]
def connection(a,b,V):
    # Boundary471.py K matrix acting on a column V.
    p,q,r,s,h = V
    D = Da(a,b)
    X = [5*r*d/2 for d in D]
    X[1]+=p/2
    X[2]+=3*q/2
    U = (s+h/(a-b))/(2*(a-b))
    X[1]+=U
    X[3]-=U
    X[4]-=h/(2*(a-b))
    return X
def determinant(a,b):
    def swap(v):return [v[i] for i in (0,3,4,1,2)]
    V=[Jet(i) for i in (1,0,0,0,0)]
    M=[]
    for k in range(5):
        M.append([j.v[0] for j in V])
        if k==4: break
        Ka=connection(a,b,V)
        L=swap(connection(b,a,swap(V)))
        V=[v.diff()+a.diff()*x+b.diff()*y for v,x,y in zip(V,Ka,L)]
    D=K.one
    for j in range(5):
        k=next((i for i in range(j,5) if M[i][j]),None)
        if k is None: return K.zero
        if j!=k:
            M[j],M[k]=M[k],M[j]
            D=-D
        D*=M[j][j]
        for i in range(j+1,5):
            t=M[i][j]/M[j][j]
            for k in range(j+1,5): M[i][k]-=t*M[j][k]
    return D

def test(j,z):
    X=Jet([z,1,0,0,0])
    r=X**2+1
    f=(X-1)**2*(1+X)**3*(3-X)**3
    g=(X+1)**2*(1-X)**3*(3+X)**3
    if j==0:
        Z=((10-r)*(1+(r-1)*b))**3
    elif j==1:
        Z=((10-r)*(1-(r-1)*7/9))**3*b
    elif j==2:
        Z=(1+(r-10)*5/36+(r-10)**2*7/5184)**3*b
    a=27*f/Z
    c=27*g/Z
    assert f.v[0] and g.v[0] and f.v[0]!=g.v[0]
    d=determinant(a,c)
    bad=Z.v[0]*(Z.v[0]-27*f.v[0])*(Z.v[0]-27*g.v[0])
    assert bad.denom.degree()==0
    return d.numer*bad.numer
def run(j):
    common=K.ring.zero
    for z in (4,5):
        u=test(j,z)
        common=common.gcd(u).monic()
        print('family, X, degree, gcd degree',j,z,u.degree(),common.degree(),flush=True)
    print(S.factor(common.as_expr()),flush=True)
    assert common==[K.ring.gens[0]**2-1, K.ring.gens[0], K.ring.gens[0]][j]
if __name__=='__main__':
    for j in range(3): run(j)
