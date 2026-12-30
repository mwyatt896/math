import Persist1308
import Join1284
set_option autoImplicit false
noncomputable section
namespace Scale1320
open Finset

/-- Pass from the lower and upper coefficient inequalities to a norm rate. -/
theorem relative {B V r χ c h : ℝ} (hχ : 0 < χ) (hh : 0 ≤ h)
    (lo : 16*r^2*B ≤ 13*h^2) (hi : V^2 ≤ χ*B)
    (rate : 13*χ*c^2 ≤ 16*r^2) : c*V ≤ h := by
  have bd : (c*V)^2 ≤ h^2 := by
    apply le_of_mul_le_mul_left _ (show 0 < 13*χ by positivity)
    linarith only [mul_le_mul_of_nonneg_right rate (sq_nonneg V),
      mul_le_mul_of_nonneg_left hi (show 0 ≤ 16*r^2 by positivity),
      mul_le_mul_of_nonneg_left lo hχ.le]
  nlinarith only [bd,hh]

theorem approximation {u v e h c t ℓ z : ℝ}
    (hc : 0 ≤ c) (hu : 0 ≤ u) (he : e ≤ t*u)
    (tri : u ≤ v + e) (loss : c*v ≤ h + e)
    (cut : ℓ ≤ c-(1+c)*t) (hl : 0 ≤ ℓ)
    (next : h^2 ≤ u^2-z) :
    z ≤ (1-ℓ^2)*u^2 := by
  have l := Persist1308.robust hc tri loss
  have b : ℓ*u ≤ h := by
    linarith only [l,mul_le_mul_of_nonneg_right cut hu,
      mul_le_mul_of_nonneg_left he (show 0 ≤ 1+c by positivity)]
  linarith only [next,show (ℓ*u)^2 ≤ h^2 from pow_le_pow_left₀ (mul_nonneg hl hu) b 2,
    show (ℓ*u)^2 = ℓ^2*u^2 by ring]

theorem budget (z r : ℕ → ℝ) (n : ℕ)
    (pos : ∀ i < n, 0 < 1-r i)
    (non : ∀ i < n, 0 ≤ z i)
    (step : ∀ i < n, z (i+1) ≤ (1-r i)*z i) :
    z n ≤ Real.exp (∑ i ∈ range n, Real.log (1-r i)) * z 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, Real.exp_add, Real.exp_log (pos n (by omega)), mul_comm _ (1-r n), mul_assoc]
    exact (step n (by omega)).trans (mul_le_mul_of_nonneg_left
      (ih (fun i h => pos i (by omega)) (fun i h => non i (by omega))
      (fun i h => step i (by omega))) (pos n (by omega)).le)

theorem occupation (z : ℕ → ℝ) (n : ℕ) (I : Finset ℕ) (hI : I ⊆ range n)
    {δ b : ℝ} (hd : δ < 1) (hb : 0 < b) (hz : 0 < z 0)
    (non : ∀ i < n, 0 ≤ z i)
    (step : ∀ i < n, z (i+1) ≤ z i)
    (good : ∀ i ∈ I, z (i+1) ≤ (1-δ)*z i)
    (survive : b*z 0 ≤ z n) :
    (I.card:ℝ) * (-Real.log (1-δ)) ≤ -Real.log b := by
  let r := fun i => if i ∈ I then δ else 0
  have p : ∀ i < n, 0 < 1-r i := by
    intro i hi
    dsimp [r]
    split <;> linarith
  have s : ∀ i < n, z (i+1) ≤ (1-r i)*z i := by
    intro i hi
    by_cases h : i ∈ I
    · simpa [r,h] using good i h
    · simpa [r,h] using step i hi
  have bnd := le_of_mul_le_mul_right (survive.trans (budget z r n p non s)) hz
  have e := Real.log_le_log hb bnd
  rw [Real.log_exp] at e
  have eq : ∑ i ∈ range n, Real.log (1-r i) = ∑ _i ∈ I, Real.log (1-δ) := by
    rw [← Finset.sum_subset hI (f:=fun i => Real.log (1-r i))
      (by intros i hi hn; simp [r,hn])]
    exact sum_congr rfl (fun i hi => by simp [r,hi])
  rw [eq, sum_const, nsmul_eq_mul] at e
  linarith only [e]

#print axioms relative
#print axioms approximation
#print axioms budget
#print axioms occupation
end Scale1320
