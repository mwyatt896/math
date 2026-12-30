"""Exact symmetric sign tests. No Wilson sampling."""
from fractions import Fraction as F
from math import comb
def run(n,t):
    p=(1+t)/2
    w=[(p**j*(1-p)**(n-j)+p**(n-j)*(1-p)**j)/2 for j in range(n+1)]
    mu=[comb(n,j)*w[j] for j in range(n+1)]
    assert sum(mu)==1 and min(mu)>0
    def dot(v,z): return sum(a*b*c for a,b,c in zip(mu,v,z))
    def T(v):
        return [sum(F(k,n)*w[l]*(v[j]-v[l])/(w[j]+w[l])
                    for k,l in [(j,j-1),(n-j,j+1)] if k) for j in range(n+1)]
    f=[F(2*j-n) for j in range(n+1)]
    I=dot(f,f)
    assert I==n+n*(n-1)*t*t
    v=f; basis=[]; loss=F(0); out=[]
    for step in range(n//2):
        v=T(v)
        z=v[:]
        for h in basis:
            c=dot(z,h)/dot(h,h)
            z=[a-c*b for a,b in zip(z,h)]
        if not dot(z,z): break
        basis.append(z)
        loss+=dot(f,z)**2/dot(z,z)
        assert 0<loss<=I
        out.append(float(loss/I))
    assert loss==I
    print(n,t,[round(x,8) for x in out])
for n in (6,12,18):
    for t in (F(2,3),F(19,20)): run(n,t)
# Fraction recovered by regressing the sum on a subset sum, independent Y.
for n in (6,12,18):
    for t in (F(2,3),F(19,20)):
        k=3
        I=n+n*(n-1)*t*t
        V=k+k*(k-1)*t*t
        cov=k+k*(n-1)*t*t
        fraction=cov**2/(V*I)
        assert fraction==F(k,n)*(1+(n-1)*t*t)/(1+(k-1)*t*t)
        print('subset',n,t,float(fraction))
