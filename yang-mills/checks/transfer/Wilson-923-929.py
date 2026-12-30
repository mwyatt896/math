"""Exact finite tests of overlap algebra. No Wilson sampling."""
from fractions import Fraction as F
from itertools import product
def dot(u,v):return sum(x*y for x,y in zip(u,v))
def proj(u,v):return [x*F(dot(u,v),dot(u,u)) for x in u]
def T(u,a,b,v):
    return [b*x+(a-b)*y for x,y in zip(v,proj(u,v))]
def norm(x):return dot(x,x)
u=[1,-1,0];v=[0,1,-1]
count=0
for a,b,x,y in product([F(3,5),F(2,3),F(7,10)],[F(1,5),F(3,10),F(2,5)],range(-4,5),range(-4,5)):
    if not x and not y:continue
    # T on centered functions, uniform three-state Markov extension
    assert F(1-b,3)-(a-b)/2>0
    h=[x,y,-x-y]; f=T(u,a,b,h);g=T(v,a,b,f)
    # artificial generators on each arrival space with eigenvalues t^-2-1
    cut=F(2)
    assert 1/a**2-1<cut<1/b**2-1
    c=a/2
    assert dot(u,T(v,a,b,v))**2==c*c*norm(u)*norm(v)
    low=0
    for prev,now,w in [(h,f,u),(f,g,v)]:
        z=norm(proj(w,now));low+=z
        assert (1/a**2-1)*z+(1/b**2-1)*(norm(now)-z)==norm(prev)-norm(now)
    assert 2*norm(g)-(norm(h)-norm(g))/cut<=low<=(1+c)*norm(h)
    assert norm(g)/norm(h)<=1-(1-c)/(2+1/cut)
    count+=1
print(count,'nonstationary overlap controls passed')
for j in range(1,100):
    t=F(j,100)
    for r in [1,2,4,8]:
        assert (1-t**r)**2<=r*(1-t)
        assert 1-t**(2*r+1)/t**(2*r)==1-t
assert 12*(3+F(153,8))==F(531,2)
print('396 scalar controls and coefficient check passed')
