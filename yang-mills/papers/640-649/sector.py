"""DCXLV. Exact checks of the constants and orientation signal."""
from fractions import Fraction as F
from itertools import product

c = F(1, 64)
# Taylor, convolution, two-path product and triple remainders.
assert F(8, 3) + F(1, 4)*(F(1, 4)+F(4,3)*4*c) < 3
assert 96 + (1+48*c)**2 <= 100
assert 2+100*c < 4
assert 100*(4**2+2*4+2**2)==2800
assert 12+48*c+64*c*c < 13
assert 1-12*c-48*c*c-64*c**3 > F(4,5)
assert 26/F(4,5) < 33
assert (5600+F(33,2)+F(13,4))/F(4,5) < 8000
assert F(8000, 4*512**2) <= F(1,32*4)
b,q,d = F(1,10),F(1,4),6
D = 1-q-2*d*b*b/(1-d*b)
assert D>0 and b*b/((1-q)*D) < F(18,100)**2
# A symmetric finite design on S^3. Test the tensor calculation under
# four different weights depending only on Q. The computation uses
# independent signed-permutation symmetries and exact integer arithmetic.
# Coordinates multiplied by 2, and Q multiplied by 4.
pts = list(product([-1,1],repeat=4))
for j in range(4):
    for sg in [-2,2]:
        pts.append(tuple(sg*(k==j) for k in range(4)))
assert len(set(pts))==24 and all(sum(x*x for x in u)==4 for u in pts)
axes=range(4)
count=0
for weight in [lambda Q: 1, lambda Q: 5+Q, lambda Q: (5+Q)**3,
               lambda Q: 2**(Q+4)]:
    Z=J=K=0
    A=[[[0]*4 for _ in axes] for _ in [0,1]]
    B=[[[0]*4 for _ in axes] for _ in [0,1]]
    for u,v in product(pts,repeat=2):
        Q=sum(x*y for x,y in zip(u,v))
        w=weight(Q)
        Z+=w; J+=w*Q; K+=w*Q*Q
        for i,r in enumerate((u,v)):
            for a,z in product(axes,repeat=2):
                p=w*(u[a]+v[a])*r[z]
                A[i][a][z]+=p
                B[i][a][z]+=Q*p
    m=F(J,4*Z); var=F(K,16*Z)-m*m
    for a,t in product(axes,repeat=2):
        norm=F(sum(A[i][a][z]*A[i][t][z] for i in [0,1] for z in axes),16*Z*Z)
        ins=F(sum(B[i][a][z]*A[i][t][z] for i in [0,1] for z in axes),64*Z*Z)
        assert norm == (1+m)**2*(a==t)/8
        assert ins-m*norm == (1+m)*var*(a==t)/8
        count+=2
print('DCXLV:',count,'rational orientation contractions, Taylor bounds and cubic gauge estimate passed.')
