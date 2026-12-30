import YMFitTail

/- Exact standalone numerical checks in the Wilson script's main block. -/
namespace YMFit
def F (t : Rat) := t*(48+t*t)/(192+12*t*t)

def tiltTest (h : Rat) : Prop :=
  let d : Rat := 24/1000
  let e := (1-2*h)*d/7
  18*e ≤ 3*d ∧ 119/1000 ≤ h*(1-h)-d-(1-2*h)*e*9-(3*d)^2

theorem constants :
    let T : Rat := 27/10
    let j : Rat := 12/100
    let v0 : Rat := 19/100
    10^6 < 12*(289:Nat)^2 ∧ tiltTest (1/5) ∧ tiltTest (2/5) ∧
    12/100 < 1-3*F T/T-F T^2 ∧ 19/100 < 1/(4+T*T/6) ∧
    15*(95/100) < 4*j*20+40*(2*v0*v0+2*v0*j) ∧
    16/100 < 40*(v0-j)^2*(10/11)^2 ∧
    15*(964/1000) < 4*j*20+40*(2*v0*v0+2*v0*j)+16/100 ∧
    0 < 1/((324:Rat)/100)-119/3000-32/768 := by
  dsimp only [tiltTest]
  decide +kernel

#print axioms constants
end YMFit
