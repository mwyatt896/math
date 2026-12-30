import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
namespace YMTemporal

/-- Two coarse groups of the 500 cells. Bounds on the cell data are inputs. -/
theorem temporal (k d v : ℝ)
    (cells : (6.70 ≤ k ∧ 0.1838 ≤ d) ∨ (7.18 ≤ k ∧ 0.17977 ≤ d))
    (hv : 0.19786 ≤ v) (hu : v ≤ 0.198) :
    0 < (0.163 : ℝ) ∧ 0.163 < k ∧ (k+2-0.163)*d ≥ 2*v ∧
    0.163*(k+2-v/d-0.163) ≤ k*d := by
  have hk : 6.70 ≤ k := by rcases cells with h|h <;> linarith
  have hd : 0.17977 ≤ d := by rcases cells with h|h <;> linarith
  refine ⟨by norm_num, by linarith, ?_, ?_⟩
  · nlinarith [mul_nonneg (show 0 ≤ k-6.70 by linarith) (show 0 ≤ d-0.17977 by linarith)]
  have tangent : 2.197 - 6.1*d ≤ v/d := by
    apply (le_div_iff₀ (by linarith : 0 < d)).mpr
    nlinarith [sq_nonneg (d-2197/12200)]
  rcases cells with h|h
  · nlinarith [mul_nonneg (show 0 ≤ k-6.70 by linarith) (show 0 ≤ d-0.163 by linarith)]
  · nlinarith [mul_nonneg (show 0 ≤ k-7.18 by linarith) (show 0 ≤ d-0.163 by linarith)]

theorem weighted (S x : ℝ) (hs : S ≤ 2.250618) (hx : x ≤ 0.44721) :
    S + 2*x*(1-0.163) < 3 := by linarith

theorem normal447 :
    let u : ℝ := 36 * (0.447)^2
    let v := 1/(4+u/(6+u/(8+u/10)))
    0.19786 ≤ v ∧ v ≤ 0.198 := by norm_num

#print axioms normal447
#print axioms temporal
#print axioms weighted
end YMTemporal
