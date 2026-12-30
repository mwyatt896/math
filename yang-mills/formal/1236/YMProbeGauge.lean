import YMGauge
import YMRotations

open YMRotations YMGauge Metric
open scoped Quaternion
namespace YMProbeGauge
noncomputable section
variable {V E : Type*} {src dst : E → V} {a b c d : E}

theorem cyclic (x y : Q) : coord 0 (x*y) = coord 0 (y*x) := by
  change (x.val*y.val).re = (y.val*x.val).re
  rw [Quaternion.re_mul, Quaternion.re_mul]
  ring

theorem invariantTrace (x y : Q) : coord 0 (x*y*x⁻¹) = coord 0 y := by
  rw [cyclic, ← mul_assoc, inv_mul_cancel, one_mul]

theorem openFailure (hne : src a ≠ dst a) :
    ¬ ∀ (g : V → Q) (U : E → Q), coord 0 (gauge src dst g U a) = coord 0 (U a) := by
  classical
  let z : Q := ⟨-1, mem_sphere_zero_iff_norm.mpr (by simp)⟩
  intro h
  have bad := h (fun v => if v = src a then z else 1) (fun _ => 1)
  simp only [gauge, if_neg hne.symm, inv_one, mul_one] at bad
  change (-1 : ℍ).re = (1 : ℍ).re at bad
  norm_num at bad

def probe (a b c d : E) (U : E → Q) :=
  coord 0 (U a * U b * (U c)⁻¹ * (U d)⁻¹)

theorem closed (h : Face src dst a b c d) (g : V → Q) (U : E → Q) :
    probe a b c d (gauge src dst g U) = probe a b c d U :=
  plaquette_invariant h g U (coord 0) invariantTrace

theorem recover (U : E → Q) (hb : U b = 1) (hc : U c = 1) (hd : U d = 1) :
    probe a b c d U = coord 0 (U a) := by
  simp [probe, hb, hc, hd]

#print axioms cyclic
#print axioms invariantTrace
#print axioms openFailure
#print axioms closed
#print axioms recover
end
end YMProbeGauge
