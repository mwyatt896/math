import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace YMCorrelated
noncomputable section

/-- A binary table stores ++, +-, -+, -- in this order. -/
structure Table where
  pp : ℝ
  pm : ℝ
  mp : ℝ
  mm : ℝ

def law (e : ℝ) : Table := ⟨(1-e)/2,e/2,e/2,(1-e)/2⟩

def positive (p : Table) : Prop :=
  0 < p.pp ∧ 0 < p.pm ∧ 0 < p.mp ∧ 0 < p.mm ∧ p.pp+p.pm+p.mp+p.mm = 1

/-- f(X,Y) = X+Y has values 2,0,0,-2. -/
def variance (p : Table) := 4*p.pp + 4*p.mm - (2*p.pp - 2*p.mm)^2

/-- Unnormalized contribution of a fiber with weights a,b and values ±2,0. -/
def fiber (a b : ℝ) := 4*a - (2*a)^2/(a+b)

def varyX (p : Table) := fiber p.pp p.mp + fiber p.mm p.pm
def varyY (p : Table) := fiber p.pp p.pm + fiber p.mm p.mp

theorem fullSupport (e : ℝ) (lo : 0 < e) (hi : e < 1) : positive (law e) := by
  simp only [positive, law]
  constructor <;> repeat' first | constructor | linarith

theorem total (e : ℝ) : variance (law e) = 4*(1-e) := by
  simp only [variance, law]
  ring

theorem conditional (e : ℝ) :
    varyX (law e) = 4*e*(1-e) ∧ varyY (law e) = 4*e*(1-e) := by
  simp only [varyX, varyY, fiber, law, show (1-e)/2 + e/2 = 1/2 by ring]
  constructor <;> ring

theorem ratio (e : ℝ) (hi : e < 1) :
    (varyX (law e) + varyY (law e))/variance (law e) = 2*e := by
  rw [(conditional e).1, (conditional e).2, total]
  apply (div_eq_iff (by linarith : 4*(1-e) ≠ 0)).mpr
  ring

theorem obstruction (c : ℝ) (hc : 0 < c) :
    ∃ p : Table, positive p ∧ 0 < variance p ∧
      varyX p + varyY p < c * variance p := by
  let e := min (c/4) (1/2)
  have lo : 0 < e := lt_min (by linarith) (by norm_num)
  have hi : e < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have small : 2*e < c := by linarith [show e ≤ c/4 from min_le_left _ _]
  have hv : 0 < variance (law e) := by rw [total]; linarith
  exact ⟨law e, fullSupport e lo hi, hv, (div_lt_iff₀ hv).mp ((ratio e hi).trans_lt small)⟩

#print axioms fullSupport
#print axioms total
#print axioms conditional
#print axioms ratio
#print axioms obstruction
end
end YMCorrelated
