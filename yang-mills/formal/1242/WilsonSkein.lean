import Std

namespace WilsonSkein
open Lean.Grind

structure Quat (R : Type) where
  re : R
  i : R
  j : R
  k : R

variable {R : Type} [CommRing R]

def mul (a b : Quat R) : Quat R :=
  ⟨a.re*b.re - a.i*b.i - a.j*b.j - a.k*b.k,
   a.re*b.i + a.i*b.re + a.j*b.k - a.k*b.j,
   a.re*b.j - a.i*b.k + a.j*b.re + a.k*b.i,
   a.re*b.k + a.i*b.j - a.j*b.i + a.k*b.re⟩

def conjQ (a : Quat R) : Quat R := ⟨a.re,-a.i,-a.j,-a.k⟩
def oneQ : Quat R := ⟨1,0,0,0⟩
def normSq (a : Quat R) : R := a.re^2 + a.i^2 + a.j^2 + a.k^2
def tr (a : Quat R) : R := 2*a.re

theorem inverseUnit (b : Quat R) (hb : normSq b = 1) :
    mul b (conjQ b) = oneQ ∧ mul (conjQ b) b = oneQ := by
  unfold normSq at hb
  simp only [mul, conjQ, oneQ, Quat.mk.injEq]
  grind

/-- The normalized trace is the real coordinate. -/
theorem normalized (a b : Quat R) :
    2*a.re*b.re = (mul a b).re + (mul a (conjQ b)).re := by
  simp only [mul, conjQ]
  grind

theorem skein (a b : Quat R) :
    tr a * tr b = tr (mul a b) + tr (mul a (conjQ b)) := by
  unfold tr
  have h := normalized a b
  grind

#print axioms inverseUnit
#print axioms normalized
#print axioms skein
end WilsonSkein
