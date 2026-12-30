import YMFitMath
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace YMFit

/- The fitted bound on the left endpoint extends to every real location in the cell.
The hypothesis hd is the analytic bound on the spatial quantity for that cell. -/
theorem realEnvelope (b : Rat) (n slope : Nat) (adj : Bool) (xs : Cells)
    (i : Nat) (hi : i < xs.length) (had : admissible b n slope)
    (x d : ℝ) (hx : (i : ℝ) / 60 ≤ x)
    (hd : d ≤ (D (numerator adj xs[i]) : ℝ)) :
    let K : ℝ := (3/((n:Rat)*b) : Rat)
    let s : ℝ := (slope : ℝ)/100000
    d - K + K / (1-s*(M b:ℝ)+s*x^2) ≤
      (fit b n slope adj xs : ℝ) + (gain b n slope : ℝ) := by
  dsimp only [admissible] at had
  obtain ⟨_,hK,hs,ha,_⟩ := had
  have hk : 0 < ((3/((n:Rat)*b) : Rat) : ℝ) := by exact_mod_cast hK
  have hs' : 0 < (((slope:Rat)/100000 : Rat) : ℝ) := by exact_mod_cast hs
  push_cast at hs'
  have ha' : 0 < ((1-(slope:Rat)/100000*M b : Rat) : ℝ) := by exact_mod_cast ha
  push_cast at ha'
  have h0 : 0 ≤ (i:ℝ)/60 := by positivity
  have hsq := pow_le_pow_left₀ h0 hx 2
  have hbase : 0 < 1-(slope:ℝ)/100000*(M b:ℝ)+(slope:ℝ)/100000*((i:ℝ)/60)^2 :=
    add_pos_of_pos_of_nonneg ha' (by positivity)
  have hdiv := div_le_div_of_nonneg_left hk.le hbase
    (add_le_add_right (mul_le_mul_of_nonneg_left hsq hs'.le) _)
  have h := allCells b n slope adj xs i hi
  unfold axis at h
  have hreal : (D (numerator adj xs[i]) : ℝ) - ((3/((n:Rat)*b) : Rat) : ℝ) +
      ((3/((n:Rat)*b) : Rat) : ℝ) / (1-(slope:ℝ)/100000*(M b:ℝ)+(slope:ℝ)/100000*((i:ℝ)/60)^2)
      ≤ (fit b n slope adj xs : ℝ) + (gain b n slope : ℝ) := by
    have H := (Rat.cast_le (K := ℝ)).mpr h
    push_cast at H ⊢
    exact H
  exact le_trans (add_le_add (sub_le_sub_right hd _) hdiv) hreal

#print axioms realEnvelope
end YMFit
