"""Check exponents in DLXXII using fractions. Does not check the analytic inputs."""
from fractions import Fraction as Q
B,R,k,lam=map(Q,("1.90",".85","1.88",".53"))
assert max(1+lam-B,Q("1.62")-B) < Q("-.25")
assert 1+lam-2*B < -2
assert 2+1+lam-B-min(B,2)==Q("-.27")
assert 2+1+lam-B-min(B,k)==Q("-.25")
assert 1+lam-B==Q("-.37")
assert 2-B-Q(".25")<0
assert 2-B==Q(".10") and 1+R-B==Q("-.05")
assert 2*(2-B)+300*(1+R-B)==Q("-14.80")
assert 1+20*(1-B)==-17
assert max(1-B,1+2*(1-B))+2*(2-B)-4*R<=-4
assert 2*(2-B)-R-4*R==Q("-4.05")
assert 2*(2-B)-6*R<-4
assert max((2-q)*B+q*(2-B)-4*R for q in range(4,20))<-4
assert 2*B-4<0 and 4*B-4>0
print('DLXXII arithmetic checks passed, first contraction power -4.05')
