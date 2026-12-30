"""Recreate YMSectorCosts.lean from exact rational witness choices.
The kernel checks every witness. This script does not fill in any Lean proof."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path

def up(x,scale=10**9):
    return Q(1+isqrt(x.numerator*scale**2//x.denominator),scale)
def G(t):
    u=t*t
    return t/(4+u/(6+u/(8+u/(10+u/12))))
def H(t):
    u=t*t
    return t/(6+u/(8+u/(10+u/(12+u/14))))
def dec(x):
    d,r=divmod(x*10**9,1)
    assert r==0
    return f'{d//10**9}.{d%10**9:09}'.rstrip('0').rstrip('.')
def ceil9(x):
    return Q(1+int(x*10**9),10**9)

parts=['''import YMSectorTime

/-! Kernel-checked rational witnesses for the temporal term in the Wilson
scripts 1070–1076, 1119–1125 and 1126–1132. The spatial bounds remain inputs.
The symmetric exponential error bound replaces the original cosh tail. -/
noncomputable section
namespace YMSectorTime
set_option maxHeartbeats 1200000
''']
for n,ceiling,alpha,wceil in [(443,225627,145,224829),(444,225440,0,0),(445,225253,130,224609),(446,225066,140,224317)]:
    b=Q(n,1000)
    bs=dec(b)
    a=G(6*b)
    witnesses=[]
    for _ in range(4):
        s=up(26+10*a)
        a=ceil9(G(b*s))
        witnesses.extend([s,a])
    s=up(26+10*a)
    y=up(b*b*(26-2/(6+36*b*b/8)+10*H(b*s)))
    witnesses.extend([s,y])
    p=G(y)
    parts.append(f'''theorem mean{n} : Chain {bs} (G {dec(y)}) := by
  refine ⟨{", ".join(map(dec,witnesses))}, ?_⟩
  norm_num [Next, Round, G, H]

#print axioms mean{n}
''')
    for alnum,cap in ([(0,ceiling),(alpha,wceil)] if alpha else [(0,ceiling)]):
        alpha=Q(alnum,1000)
        atext=dec(alpha)
        X=b
        if alpha:
            total=term=Q(1)
            for j in range(1,13):
                term*=alpha**2/((2*j-1)*(2*j))
                total+=term
            rtail=alpha**2/(25*26)
            X=ceil9(b*(total+term*rtail/(1-rtail)))
            parts.append(f'''theorem weight{n} : {bs} * Real.cosh {atext} ≤ {dec(X)} := by
  have h := (abs_le.mp (Real.exp_bound (x := {atext}) (n := 7) (by norm_num) (by decide))).2
  have g := (abs_le.mp (Real.exp_bound (x := -{atext}) (n := 7) (by norm_num) (by decide))).2
  norm_num [Finset.sum_range_succ, Nat.factorial] at h g
  rw [Real.cosh_eq]
  linarith

#print axioms weight{n}
''')
        k=3/X
        u=b*b*(26+10*p)
        d=(1-Q(289,1000)*b)/(4+u/(6+u/(8+36*b*b/10)))
        v=1/(4+36*b*b/(6+36*b*b/(8+36*b*b/10)))
        w=k+2-v/d
        c=Q(int(((w-up(w*w-4*k*d))/2)*10**8),10**8)
        assert c*(k+2-v/d-c)<=k*d and (k+2-c)*d>=2*v and c<=d and c<k
        floor=Q(cap,100000)
        assert floor+2*X*(1-c)<3
        upper=f'weight{n}' if alpha else '(by norm_num)'
        label=('weighted' if alpha else 'base')+str(n)
        parts.append(f'''theorem {label} (S : ℝ) (hs : S ≤ {dec(floor)}) : Pass {bs} {atext} S := by
  apply certify (c := {dec(c)}) (X := {dec(X)}) (mean{n}) {upper} _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms {label}
''')
parts.append('end YMSectorTime\n')
Path(__file__).with_name('YMSectorCosts.lean').write_text('\n'.join(parts))
