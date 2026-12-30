"""Finite diagnostics for the spatial defects and the temporal test (Q1)--(Q7)."""
from fractions import Fraction as F
from math import cos, pi, sin
from itertools import product

def main():
    mask_tests = 0
    for t in (F(i,40) for i in range(-40,41)):
        c3,c5 = 4*t**3-3*t,16*t**5-20*t**3+5*t
        f = (150*t-25*c3+3*c5)/128
        assert -1 <= f <= 1
        assert 1-f == (1-t)**3*(8+9*t+3*t*t)/8
        mask_tests += 1

    def divided_difference(data,nodes):
        if len(nodes) == 1:
            return data(nodes[0])
        return (divided_difference(data,nodes[1:])-divided_difference(data,nodes[:-1]))/(nodes[-1]-nodes[0])

    algebra = 0
    for l,b,nodes in product([F(i,17) for i in range(17)], [1,3,7,19],
                               [(F(1,8),1,2,3),(0,F(1,3),F(1,2),F(3,4))]):
        def denominator(a):
            return (1-l)**2+l*F(a,b*b)
        def data(a):
            return (2*(1-l)-F(a,b*b))/denominator(a)
        d = divided_difference(data,nodes)
        for a in nodes:
            d *= denominator(a)
        assert d == -l**2*(1-l**2)/b**6
        algebra += 1
    count=4096
    angles = [pi*(i+0.5)/count for i in range(count)]
    rel = 0
    for l,b in product([0.001,0.2,0.5,0.93,0.991], [1,2,17,101]):
        factor = 2*l*l*(1-l*l)/(b*((1-l)**2+l/b**2)**3)
        approx = factor*sum(1/((1-l)**2+2*l*(1-cos(t))) for t in angles)/count
        exact = 2*b**5/l/(1+b*b*(1-l)**2/l)**3
        rel = max(rel,abs(approx/exact-1))
    assert rel < 1e-10
    # Substitution u = tan t in the limiting integral (Q7).
    assert abs(sum(sin(t/2)**4 for t in angles)*pi/(2*count)-3*pi/16)<1e-10

    print("Q1 mask identities:", mask_tests)
    print("Q5 exact rational third differences:", algebra)
    print("Q6 temporal averages: 20, relative error < 1e-10")
    print("Q7 coefficient checked by a transformed integral")

if __name__ == "__main__":
    main()
