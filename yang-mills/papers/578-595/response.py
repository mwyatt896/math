"""Exact power bookkeeping for DLXXXIV. No analytic proof validation."""
from fractions import Fraction as F
B=F("1.90")
lam=F(".53")
point=F("1.88")
rot=F("1.01")
assert F("1.53")+1-B < rot
assert max(1+lam-B,F("1.5") + 2-point-B)<F("-.25")
assert 2+1+lam-2*B < F("-.15")
assert min(1+lam, rot) == rot
# Proof of D5. Inverse B^2 charged after these exponents.
costD1=max(F(".89") + 1 - F(".5"),F("1.5"),rot+F(".62"),2*lam)
costD2=max(rot+2-B,F("1.62"),2+2*lam-B,1+lam)
assert costD1 == F("1.63") and costD2 == F("1.62")
# Proof of D7, including logarithmic powers.
scripts=[2+F(".1")-F(".38")-B,2+F(".1")+costD1-2*B,2+costD2-2*B]
assert max(scripts) < F("-.01")
assert F("1.89") - B == F("-.01")
assert max(1+lam-B,1+F(".6")-B,2-2*B) < F("-.01")
# Disjoint expansion.
assert F(".20") - 5*F(".85") == F("-4.05")
assert F("-14.8")+F(".2")+4 < -10
# Joint expansion, with four original slots.
R=F(".89")
a=2-B
assert R+1-B==F("-.01")
assert 4*a+1500*(R+1-B)+4 < -4
assert 4*a-6*R < -4
assert max(3*a+1+2*(1-B),4*a+1-B,4*a+R+2*(1-B),4*a-R)-4*R<-4
assert max((4+h)*a + h*(1-B) for h in range(2,20))-4*R<-4
assert 2*(2*B-4)==F("-.4")
assert F("1.30")-2*B==F("-2.5")
print("DLXXXIV power bounds passed. Nonlinear derivative exponents before log factors:",[float(x) for x in scripts])
