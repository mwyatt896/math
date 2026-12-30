"""Rational checks of the boost matrices and null directions only. Coordinates (x,y,z,t)."""
from fractions import Fraction as Q
from itertools import permutations
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
def det(B):
    ans=0
    for p in permutations(range(4)):
        v=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
        for i in range(4):
            v*=B[i][p[i]]
        ans+=v
    return ans
for k in range(3):
    B=[[Q(i==j) for j in range(4)] for i in range(4)]
    B[k][k]=B[3][3]=Q(5,4)
    B[k][3]=B[3][k]=Q(3,4)
    assert det(B)==1
    for i in range(4):
        for j in range(4):
            assert sum(B[i][m]*B[m][j]*(-1 if m<3 else 1) for m in range(4)) == (i==j)*(-1 if i<3 else 1)
    for sign in [1,-1]:
        v=[Q(i==3)+sign*Q(i==k) for i in range(4)]
        assert [dot(row,v) for row in B]==[(Q(2)**sign)*x for x in v]
print('3 proper boosts and 6 null eigenvectors verified over the rationals')
