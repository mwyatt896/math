"""Finite checks of the frequency weights on short and nondivisible periods."""
from math import pi, sin, cos, fsum

def verify(H, L):
    # The circle frequency residue j represents 2 pi j / L.
    def tri(n,j):
        if j == 0:
            return n/L
        return (sin(pi*j*n/L) / sin(pi*j/L))**2/(n*L)
    def inv(a,y):
        return fsum(v*cos(2*pi*j*y/L) for j,v in enumerate(a))
    K = [2*tri(2*H,j)-tri(H,j) for j in range(L)]
    low = [j for j in range(L) if 2*pi*min(j,L-j)/L < 0.1/H]
    assert 4*H*len(low)/L <= 0.25
    m = {j:0 for j in low}
    for _ in range(34):
        m = {j: K[j]+fsum(v*K[(j-k)%L] for k,v in m.items()) for j in low}
    assert sum(map(abs,m.values())) <= 1/3
    J = [K[j]+fsum(v*K[(j-k)%L] for k,v in m.items())-m.get(j,0) for j in range(L)]
    assert max(abs(J[j]) for j in low) < 1e-13
    assert abs(fsum(J)-1)<1e-12 and sum(map(abs,J))<=13/3
    for y in range(L//2+1):
        w = inv(J,y)
        assert -1/3-1e-10<=w<=1+1e-10
        if y<=H:
            assert abs(w-1)<1e-10
        if y>=2*H:
            assert abs(w)<=1/3+1e-10
    return len(low)

if __name__=='__main__':
    cases = [(3,260),(4,540),(7,906),(10,1000),(20,1374),(20,1904)]
    levels = [verify(H,L) for H,L in cases]
    print("Q9 full Fourier inversion on", len(cases), "periods. Deleted modes:", levels)
