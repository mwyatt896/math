"""Arithmetic audit of DLV--DLVII. This checks inequalities, not the analytic inputs."""
from fractions import Fraction as Q

B, R, zeta = map(Q, ("1.90", ".94", ".01"))
pt = 2*R
assert R*(4 + zeta)<2*B and R*(1+zeta)<1 and pt<B
a = 1 - R/2                       # transformed link exponent
h = 1+a-B                        # rotation error
m = 2-pt                         # deterministic test exponent
assert h<0 and Q("1.5")+m<B
assert max(h/2,h+m)<Q("-.17")
# Y3 after factoring B^-2; logs only on lower-order terms.
G = max(1, 1+a, Q("1.5")+a, 1+a+m+Q(".5"))
assert G==Q("2.15")
# Y5 after removing B^-1.
V = max(G-B, m-Q(".5"))
z = max(1+a-pt, 1+a-B, (a-1+V)/2, 1-B)
assert z==Q("-.11") and z-B<-2
# Exponents in t for the exterior product estimates, maximized over w <= s <= t.
powers={
 "Y9 diagonal":1+a-min(pt,B)-2*B,
 "Y9 derivative remainder":a-1+G-3*B,
 "Y9 strip remainder logarithm":1-3*B,
 "Y9 principal logarithm":max(Q("1.5")-pt-2*B,a-3*B),
 "ZT diagonal":1+a-min(pt,B)-B-2,
 "ZT path":m-Q(".5")-2*B,
 "ZT direct logarithm":a-1-B-2,
 "Hessian": max(1-3*B,-4*B),
 "Hessian logarithm":max(-pt,a-B)-2*B,
 "square remainder":1-2*B+max(-2,-B,1-2*B),
}
for name,power in powers.items():
    print("DLV-DLVII",name,format(float(power),".3f"))
    assert power<=Q("-4.02") and ("logarithm" not in name or power<Q("-4.02"))
assert max(powers.values())<Q("-4.01")
assert 2+z<B and 1+a<B
assert 2*B/Q("3.99")==Q(20,21)
