import YMFitMath

/-! Rational arithmetic in the terminal portion of Wilson-1126-1132.py.
The continued fractions and angular bounds are numerical expressions.
Their use as bounds for the physical fields is a separate step. -/
namespace YMFit
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

def up (x : Rat) : Rat :=
  ((Nat.sqrt (x.num.natAbs * 10^18 / x.den) + 1 : Nat) : Rat) / 10^9

def iterateA (b : Rat) : Nat → Rat
  | 0 => G (6*b)
  | i+1 =>
    let A := G (b * up (26+10*iterateA b i))
    ((1 + (A*10^9).floor : Int) : Rat)/10^9

def lengthSq (b : Rat) : Rat :=
  let X := b*up (26+10*iterateA b 4)
  let u := X*X
  let h := X/(6+u/(8+u/(10+u/(12+u/14))))
  b*b*(26-2/(6+36*b*b/8)+10*h)

def globalMean (b : Rat) := G (up (lengthSq b))
def meanVariance (b : Rat) :=
  let lu := b*b*(26+10*globalMean b)
  1/(4+lu/(6+lu/(8+36*b*b/10)))
def v (b : Rat) :=
  let z := 36*b*b
  1/(4+z/(6+z/(8+z/10)))

def atan (q : Rat) : Nat → Rat
  | 0 => 0
  | i+1 => atan q i + (-1)^i / (q^(2*i+1)*((2*i+1 : Nat):Rat))

def piLo : Rat := 314159/100000
def piHi : Rat := 314160/100000
theorem machin : piLo < 16*atan 5 6 - 4*atan 239 3 ∧
    16*atan 5 7 - 4*atan 239 2 < piHi := by decide +kernel

structure Partial where
  even : Rat
  den : Rat
  odd : Rat
  num : Rat

def series (z : Rat) : Nat → Partial
  | 0 => ⟨1,1,4/(3*piLo),4/(3*piLo)⟩
  | k+1 =>
    let prev := series z k
    let i : Rat := ((k+1:Nat) : Rat)
    let e := prev.even*z/(4*i*(i+1))
    let o := prev.odd*z/((2*i+3)*(2*i-1))
    ⟨e,prev.den+e,o,prev.num+o⟩

def angular (b : Rat) : Rat × Rat :=
  let z := (6*b)^2
  let S := series z 13
  let r := z/(27*28)
  let L := 1-(S.num+S.odd*r/(1-r))/S.den
  let zlo := S.num*piLo/piHi/(S.den+S.even*r/(1-r))
  let zhi := 1-3/(4+z/6)
  (L,(zlo-zhi)/(1-zlo))

def costIter (k L shift : Rat) : Nat → Rat
  | 0 => 0
  | i+1 =>
    let c := k*L/(3*(k-costIter k L shift i + 1-shift))
    (((c*10^10).floor:Int):Rat)/10^10

def delta (b : Rat) := (1-289/1000*b)*meanVariance b

def rad (b x : Rat) :=
  let k := 3/x
  let h := k + 2 - v b / delta b
  h*h-4*k*delta b

def cSecond (b x : Rat) :=
  (3/x + 2 - v b / delta b - up (rad b x))/2

def cFirst (b x : Rat) := costIter (3/x) (angular b).1 (angular b).2 5

def bond (b x : Rat) := x * (1-larger (cFirst b x) (cSecond b x))

def safe (b x : Rat) : Prop :=
  let k := 3/x
  let C := cFirst b x
  let z := cSecond b x
  let u := up (rad b x)
  0 < x ∧ b/2 ≤ globalMean b ∧ globalMean b < 11/20 ∧ b ≤ 45/100 ∧
  0 < (angular b).1 ∧ (angular b).1 < 1 ∧
  0 < (angular b).2 ∧ (angular b).2 < 1 ∧
  0 ≤ C ∧ 2 ≤ k-C ∧ 0 < delta b ∧ 0 ≤ rad b x ∧
  (u-1/10^9)^2 ≤ rad b x ∧ rad b x < u^2 ∧
  0 < z ∧ z < k ∧ 2 * v b ≤ (k+2-z)*delta b ∧
  C ≤ z ∧ 0 < bond b x

def cosSeries (x : Rat) : Nat → Rat × Rat
  | 0 => (1,1)
  | i+1 =>
    let q := cosSeries x i
    let j : Rat := ((i+1:Nat) : Rat)
    let t := q.1*x^2 / ((2*j-1)*(2*j))
    (t,q.2+t)

def weighted (b : Rat) :=
  let α : Rat := 14/100
  let z := cosSeries α 12
  let r := α^2/(25*26)
  b*(z.2+z.1*r/(1-r))

def budget (b : Rat) (i j k : Nat) (xs : Cells) :=
  spatial b i j k xs + 2*bond b b

def left (b : Rat) (i j k : Nat) (xs : Cells) := 3 - budget b i j k xs
def right (b : Rat) (xs : Cells) := 3 - pin b xs - bond b b
def quotient (b : Rat) (i j k : Nat) (xs : Cells) :=
  b*b/(b*b + left b i j k xs * right b xs)

#print axioms machin
end YMFit
