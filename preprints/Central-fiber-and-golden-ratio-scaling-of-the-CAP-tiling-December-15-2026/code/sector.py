"""Exact polygon and ancestor checks for the CAP address calculation."""
from fractions import Fraction as Q
from addresses import (T0, FC, ZERO, times, plus, diff, times2, sign,
                       rotate, rows, EDGE, divide_eta, norm2, inside)
ONE=(1,0,0,0)
UNIT=(1,0)
ETA=(0,1)
NEG=(-1,0)
S=(1,-1)
PHI=(2,-1)
O=(0,0)
H={
    'H':(O,O,O,S,PHI,PHI),
    'T':(S,PHI,PHI,O,(-1,-1),NEG),
    'P':(PHI,UNIT,O,O,O,S),
    'F':(PHI,UNIT,(-1,1),(-1,1),O,PHI)
}

def divide(x, y=T0):
    """Solve y * q = x over the rational basis."""
    cols=[times(y,tuple(int(k==j) for k in range(4))) for j in range(4)]
    mat=[[Q(cols[j][i]) for j in range(4)]+[Q(x[i])] for i in range(4)]
    for j in range(4):
        k=next(i for i in range(j,4) if mat[i][j])
        mat[j],mat[k]=mat[k],mat[j]
        pivot=mat[j][j]
        mat[j]=[a/pivot for a in mat[j]]
        for i in range(4):
            if i!=j:
                c=mat[i][j]
                mat[i]=[a-c*b for a,b in zip(mat[i],mat[j])]
    out=tuple(r[-1] for r in mat)
    assert times(y,out)==x
    return out

def linear(x):
    a,b=x[:2],x[2:]
    return a,plus(a,b),b,diff(O,a),diff(O,plus(a,b)),diff(O,b)

def digits():
    return {(r['parent'],int(r['slot'])):(r['child'],int(r['child_turn']),
                      tuple(int(r[k]) for k in 'ABCD'))
            for r in rows('native-digits.csv') if int(r['parent_turn'])==0}

def verify():
    assert len(digits())==22
    reference = digits()
    for r in rows("native-digits.csv"):
        turn = int(r["parent_turn"])
        typ, orientation, delta = reference[r["parent"], int(r["slot"])]
        assert r["child"] == typ and int(r["child_turn"]) == (turn + orientation) % 6
        assert tuple(int(r[k]) for k in "ABCD") == rotate(delta, turn)
    # BGMM (3.1), expressed in the basis 1, eta, xi, eta*xi.
    basis=(T0,(-1,2,2,-1),(1,0,-2,3),(-2,1,1,1))
    assert tuple(divide(x) for x in basis)==(ONE,(-2,1,0,0),(0,0,1,0),(0,0,-2,1))
    # Both disputed entries have the same rotated digit. The alternative
    # displacement differs by 4 xi, which is outside the return module.
    for kind in ('P','F'):
        assert digits()[kind,0] == ('F',5,(-1,0,2,-3))
        assert rotate(digits()[kind,0][2],4)==(2,-3,-1,3)
    assert divide((0,0,4,0)) == (Q(-16,3),2,Q(2,3),0)
    for child,branches in EDGE.items():
        c,r=child[0],int(child[1])
        for j in range(6):
            target=H[c][(j-r)%6]
            signs=[]
            for parent,d,slot in branches:
                p,k=parent[0],int(parent[1])
                value=plus(linear(divide(d))[j],times2(ETA,H[p][(j-k)%6]))
                signs.append(sign(diff(value,target)))
            assert max(signs)==0
    assert len(EDGE)==24 and sum(map(len,EDGE.values()))==132
    assert divide(FC)==PHI+diff(O,S)
    assert divide((-2,1,1,1))==O+diff(O,PHI)
    assert rotate((-2,1,1,1),4)==(1,1,1,-2)
    # For W_H2, W_T5, W_P0, the b coordinate is >= -s.
    for c,r in [('H',2),('T',5),('P',0)]:
        assert H[c][(5-r)%6]==S
    # The normalized total hexagon contains the unnormalized unit disk.
    assert sign(diff(times2(times2(PHI,PHI),norm2(T0)),(Q(4,3),0)))>0
    print("Support recursion: 792 branch inequalities, 144 maxima. F0 corner and D checked.")

if __name__=="__main__":
    verify()

