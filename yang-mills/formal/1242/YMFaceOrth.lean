import YMFaceData
import YMReferenceLink
open YMLiftCost YMRotations MeasureTheory Function Finset
noncomputable section
namespace YMFaceData
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {L P : Type} [DecidableEq L] [Fintype P] [Fintype L]
variable (S : P → Square L) (β : ℝ) (F : Data S)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

omit [Fintype L] in
theorem cancelProbe (i : P) (U : L → Q) :
    probe S β F i U * Real.exp (score A₀ B₀ C₀ D₀ β U) =
      F.val i U * Real.exp (outside A₀ B₀ C₀ D₀ β (S i) U) := by
  rw [probe,mul_assoc,← Real.exp_add,sub_add_cancel]

theorem orth (i : P) (j : L) (hj : j ∈ edges (S i))
    (g : (L → Q) → ℝ) (hg : Continuous g) (blind : ∀ U v, g (update U j v) = g U) :
    (∫ U, probe S β F i U * g U ∂μ A₀ B₀ C₀ D₀ β) = 0 := by
  let H := fun U => probe S β F i U * g U * Real.exp (score A₀ B₀ C₀ D₀ β U)
  have hs := score_cont A₀ B₀ C₀ D₀ β
  have hc : Continuous H := ((continuousProbe S β F i).mul hg).mul hs.rexp
  have hz (U : L → Q) : (∫ v, H (update U j v) ∂YMHaar.normalized Q) = 0 := by
    simp only [H, mul_right_comm (probe S β F i _) (g _), cancelProbe,
      blind, YMLiftCost.blind A₀ B₀ C₀ D₀ β (S i) j hj]
    rw [integral_mul_const,integral_mul_const,F.zero i j hj U,zero_mul,zero_mul]
  change (∫ U, probe S β F i U * g U
    ∂YMMeasure.law (YMHaar.normalized (L → Q)) (score A₀ B₀ C₀ D₀ β)) = 0
  rw [YMLaw.integral_law _ _ hs,resample j H hc]
  simp only [hz,integral_zero,zero_div]

theorem off (i k : P) (hne : edges (S i) ≠ edges (S k)) :
    (∫ U, probe S β F i U * F.val k U ∂μ A₀ B₀ C₀ D₀ β) = 0 := by
  have hn : ¬ edges (S i) ⊆ edges (S k) := by
    intro h
    exact hne (Finset.eq_of_subset_of_card_le h (by rw [four,four]))
  obtain ⟨j,hj,hk⟩ := Finset.not_subset.mp hn
  exact orth S β F i j hj _ (F.cont k) (F.blind k j hk)

#print axioms cancelProbe
#print axioms orth
#print axioms off
end YMFaceData
