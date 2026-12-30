import YMRightInverse
import YMSwapTouch
import YMWitness18Upper
import YMLiftCostRegular

open MeasureTheory YMRotations YMWitness18 YMLiftCost
noncomputable section
namespace YMRightInverse
set_option maxRecDepth 12000
set_option maxHeartbeats 1500000
variable {L P V : Type} [DecidableEq L] [Fintype L] [Fintype P]
    (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def lift (q : I → ℝ) := combo e (scale e A B C D β q)

theorem right (q : I → ℝ) :
    realizes e A B C D β q (lift e A B C D β q) := by
  intro i
  rw [lift, diagonal, scale, div_mul_cancel₀ _ (lead_pos e A B C D β i).ne',
    mul_div_cancel_right₀ _ (Real.sqrt_pos.mpr (mass_pos A B C D β (embedded e i))).ne']

theorem upper (deg : ∀ j, (Finset.univ.filter fun p =>
    j ∈ YMColumn.faces A B C D p).card ≤ 6) (q : I → ℝ) :
    (∑ j, energy A B C D β j (lift e A B C D β q)) ≤
     9 * Real.cosh (24 * |β|) ^ 2 * ∑ i, q i ^ 2 := by
  rw [mul_assoc, Finset.mul_sum (s := Finset.univ) (f := fun i => q i ^ 2)]
  refine le_trans (comboUpper e A B C D β (scale e A B C D β q)) ?_
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  refine Finset.sum_le_sum fun i _ => ?_
  exact scaled e A B C D β q i _ (YMSwapTouch.bound A B C D β (embedded e i) deg)

/-- The lower bound applies to every continuous lift. The explicit simultaneous
gauge-invariant lift has an upper bound independent of the total volume. -/
theorem twoSided (s t : L → V)
    (hs : ∀ i, YMGauge.Face s t (embedded e i).a (embedded e i).b
      (embedded e i).c (embedded e i).d)
    (deg : ∀ j, (Finset.univ.filter fun p => j ∈ YMColumn.faces A B C D p).card ≤ 6)
    (reg : Regular e A B C D) (q : I → ℝ) :
    (∃ f : (L → Q) → ℝ, Continuous f ∧
      (∀ (g : V → Q) (U : L → Q), f (YMGauge.gauge s t g U) = f U) ∧
      realizes e A B C D β q f ∧
      (∑ j, energy A B C D β j f) ≤ 9 * Real.cosh (24 * |β|) ^ 2 * ∑ i, q i ^ 2) ∧
    (∀ f : (L → Q) → ℝ, Continuous f → realizes e A B C D β q f →
      (3 + 1 / rho β) * (∑ i, q i ^ 2) ≤ ∑ j, energy A B C D β j f) := by
  refine ⟨⟨lift e A B C D β q, combo_cont _ _, combo_gauge e s t hs _,
      right e A B C D β q, upper e A B C D β deg q⟩, ?_⟩
  intro f hf hr
  have h := (regular18 e A B C D β reg f hf).2
  have hq (i : I) : coeffSq A B C D β (embedded e i) f = q i ^ 2 := by
    rw [← hr i, div_pow, Real.sq_sqrt (mass_pos _ _ _ _ _ _).le]
    rfl
  simp_rw [hq] at h
  have hp : 0 < rho β := by linarith [rho_lower β]
  rw [div_mul_eq_mul_div,le_div_iff₀ (by linarith : 0 < 3*rho β + 1)] at h
  rw [add_mul, div_mul_eq_mul_div, one_mul, ← le_sub_iff_add_le', div_le_iff₀ hp]
  linarith

#print axioms right
#print axioms upper
#print axioms twoSided
end YMRightInverse
