import YMGlobal
import YMReferenceFaceCost
import YMSwapNonnegative
import YMTriangularRange
import YMWindow
open MeasureTheory Finset YMRotations YMLiftCost
noncomputable section
namespace YMGlobalWilson
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P]
theorem once (F : P → Finset L)
    (single : ∀ p q, q ≠ p → (F p ∩ F q).card ≤ 1) (i j : L) (hne : i ≠ j) :
    (univ.filter fun p => i ∈ F p ∧ j ∈ F p).card ≤ 1 := by
  apply Finset.card_le_one.mpr
  intro p hp q hq
  by_contra h
  have hi := (mem_filter.mp hp).2
  have hj := (mem_filter.mp hq).2
  exact hne (Finset.card_le_one.mp (single p q (Ne.symm h))
    i (mem_inter.mpr ⟨hi.1,hj.1⟩) j (mem_inter.mpr ⟨hi.2,hj.2⟩))

variable [Fintype L] (A B C D : P → L) (β : ℝ)
variable (distinct : ∀ p, A p ≠ B p ∧ A p ≠ C p ∧ A p ≠ D p ∧
      B p ≠ C p ∧ B p ≠ D p ∧ C p ≠ D p)
    (single : ∀ p q, q ≠ p →
      (YMColumn.faces A B C D p ∩ YMColumn.faces A B C D q).card ≤ 1)
    (deg : ∀ j, (univ.filter fun p => j ∈ YMColumn.faces A B C D p).card ≤ 6)

include distinct single deg in
theorem bochner (f : (L → Q) → ℝ) (hf : Continuous f) :
    (6*Real.exp (-2*|β|) - 5) * (∑ j, energy A B C D β j f) ≤
      ∫ U, (∑ j, r A B C D β j f U)^2 ∂μ A B C D β := by
  letI : IsProbabilityMeasure (μ A B C D β) :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  exact YMGlobal.assemble (μ A B C D β) (YMColumn.faces A B C D) β
    (fun j => r A B C D β j f)
    (fun j => hf.sub (predict_cont A B C D β j f hf)) deg (once _ single)
    (fun p => YMReferenceFace.faceCost A B C D β p (distinct p) (single p) f hf)
    (fun i j hn h => farNonnegative A B C D β i j hn h f hf)

theorem window : 0 < 6*Real.exp (-2*|β|)-5 ↔ |β| < Real.log (6/5) / 2 := by
  rw [show -2*|β| = -(2*|β|) by ring, Real.exp_neg, ← one_div,
    ← mul_div_assoc, mul_one, sub_pos, lt_div_iff₀ (Real.exp_pos _),
    lt_div_iff₀ (by norm_num : (0:ℝ)<2), Real.lt_log_iff_exp_lt (by norm_num : (0:ℝ)<6/5),
    mul_comm |β|]
  constructor <;> intro h <;> linarith

include distinct single deg in
theorem poincare (small : |β| < Real.log (6/5) / 2)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    (6*Real.exp (-2*|β|)-5) * YMTensor.variance (μ A B C D β) f ≤
      ∑ j, energy A B C D β j f :=
  YMTriangularRange.poincare A B C D β ((window β).mpr small)
    (bochner A B C D β distinct single deg) f hf

#print axioms once
#print axioms bochner
#print axioms window
#print axioms poincare
end YMGlobalWilson
