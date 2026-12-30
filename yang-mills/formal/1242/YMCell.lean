import Std
import YMFitData

/-! Direct exact-rational checks on the cell end points from §§1126-1129.
The proposed costs are data. All inequalities, radical roundings and
finite Taylor polynomials below are recomputed in the Lean kernel. -/
namespace YMCell
set_option maxRecDepth 12000
set_option maxHeartbeats 40000000

def unit : Rat := 1/1000000000
def ceil9 (x : Rat) : Rat :=
  let n := x.num.toNat * 1000000000 / x.den
  (n+1 : Nat) * unit

def newton (n : Nat) : Nat → Nat
  | 0 => 10000000000
  | k+1 => let a := newton n k; (a + n / a)/2

def up (x : Rat) : Rat :=
  let n := newton (x.num.toNat * 1000000000000000000 / x.den) 12
  (n+1 : Nat) * unit

def rounded (x : Rat) : Bool :=
  let u := up x
  decide ((u-unit)^2 ≤ x ∧ x < u^2)

def F (t : Rat) : Rat := t*(48+t*t)/(192+12*t*t)
def G (t : Rat) : Rat :=
  let u := t*t
  t/(4+u/(6+u/(8+u/(10+u/12))))
def H (t : Rat) : Rat :=
  let u := t*t
  t/(6+u/(8+u/(10+u/(12+u/14))))
def horner (x : Rat) : Nat → Rat
  | 0 => 1
  | i+1 => 1 + x * horner x i / ((16-i:Nat):Rat)
def expup (x : Rat) := horner x 16 + x^17 / (20922789888000 * (17-x))
def A (b : Rat) : Nat → Rat
  | 0 => G (6*b)
  | i+1 => ceil9 (G (b*up (26+10*A b i)))

def hidden (b : Rat) :=
  let X := b*up (26+10*A b 4)
  b*b*(26-2/(6+36*b*b/8)+10*H X)
def rho (b : Rat) : Rat :=
  let U := 36*b*b
  let c := (80+U)/(480+16*U)
  (4+U*c)*c
def err (b : Rat) : Rat :=
  let l := hidden b
  b*b*(1-2/(6+36*b*b/8))/24 + (1-2/(3*rho b))*l/(24+l)
def side (b : Rat) := 1/(4+25*b*b/6)
def ax (b : Rat) := 1 - 3*(48+25*b*b)/(192+12*25*b*b)-F (5*b)^2
def lower (b : Rat) := 12*side b^2-6*side b*(side b-ax b)
def root (b : Rat) := up (lower b)-unit
def factor (b : Rat) : Rat :=
  let q := min 1 (1/(2*root b))
  let t := ((1+q)*expup b+(1-q)/horner b 16)/2
  let h := 5*b
  let norm := 1/16+3*(h/24)^2+6*(h/4*(1/4-1/(6+h*h/8)))^2
  let q1 := (norm+4*(1-2*ax b)^3/27)/lower b
  let tilt := min t (1+b*q1+(expup b-1-b)*q*q)
  tilt*expup (b*F h^2+b*b/8*(1+F h^2))

def globalOK (b : Rat) : Bool :=
  (List.range 5).all (fun i => rounded (26+10*A b i)) &&
  rounded (lower b) && rounded (1-2/(3+5*b*b)) &&
  decide (0 < b ∧ b ≤ 45/100 ∧ 2/3 < rho b ∧ 0 < ax b ∧ ax b ≤ side b ∧
    (4+25*b*b/6)^2 ≤ 24 ∧ 0 < root b ∧ 0 < factor b)

def good (b a eta s t m : Rat) (val : Nat) : Bool :=
  let w : Rat := val / (2^25:Rat)
  let z := s+w
  let u := (m-a)/(1-m)
  let rem := eta*((u+3/4)^2+3/16)/((z-u)^2*(z*z-1))
  let eps := 1/(z+up (z*z-1)-unit)
  let n := (1-3*side b)^2+3*side b^2
  let h := min eps (n*(z+up (1-2/(3+5*b*b)))/(z*z-1))
  let rad := h*(2*eps-h)
  let gain := (max 0 (root b-up rad))^2/((z*z-1)^2*factor b)
  let m0 := 1/(z-1)
  let den := 1+t*m0-t*gain/(m0-1/(z+1))
  rounded (z*z-1) && rounded rad &&
  decide (-1 < u ∧ u < 0 ∧ m*m < a ∧ a < 1 ∧ s > 1 ∧ den > 0 ∧
    0 < w ∧ w ≤ 1 ∧ s*((z-1-u+m)/((z-1)*(z-u))-rem-t/den*gain) ≤ 1)

def cell (b : Rat) (i : Nat) (x : Nat × Nat) : Bool :=
  let y : Rat := (i+1:Nat)/(60:Rat)
  let L := b*b*(y*y+1+2*y*A b 4)
  let a := 1-1/(4+L/(6+L/(8+36*b*b/10)))
  let star := up L
  let h := star/(6+L/(8+L/(10+L/(12+L/14))))
  let d := 6+b*b*(y+1)^2/8
  let ell := b*b*(26-2/d+10*h)
  let p := G (up ell)
  let eta := 1/expup (star+L/8)
  let xx := (max 0 ((i:Rat)/60-1))^2*b*b
  let g := 3+119/1000*xx
  let u := (48+xx)/((192+12*xx)*g)
  let r := b * up u
  let s := g*(1-r)/(2*b)
  let t := g*(1+r)/(2*b)
  let den := 4+b*b*(y*y+1+2*y*p)/d
  let ma := b*(y*p+1)/den
  let mo := b*p*(y+2*p/3)/den+b*err b/4
  rounded L && rounded ell && rounded u &&
  decide (b/2 ≤ p ∧ p < 11/20 ∧ 0 < star+L/8 ∧ star+L/8 < 17) &&
  good b a eta s t ma x.1 && good b a eta s t mo x.2

def audit (b : Rat) (xs : List (Nat × Nat)) :=
  globalOK b && (xs.mapIdx (cell b)).all id

end YMCell
