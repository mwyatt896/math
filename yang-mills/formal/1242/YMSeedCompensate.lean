import YMSeedIncident
open MeasureTheory Finset Function YMRotations YMLiftCost
noncomputable section
namespace YMSeed.Haar
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
  (S : P → Square L)
local notation "H" => YMHaar.normalized (L → Q)
local notation "A" => energy S univ

def exterior (i : P) (β : ℝ) (U : L → Q) :=
  Real.exp (β * (A U - energy S (active S i) U))

omit [Fintype L] in
theorem contExt (i : P) (β : ℝ) : Continuous (exterior S i β) :=
  (continuous_const.mul ((contEnergy S _).sub (contEnergy S _))).rexp

omit [Fintype L] in
theorem exteriorBlind (i : P) (β : ℝ) (j : L) (hj : j ∈ edges (S i)) (U : L → Q) (v : Q) :
    exterior S i β (update U j v) = exterior S i β U := by
  classical
  have h (V : L → Q) : A V - energy S (active S i) V =
      ∑ k ∈ univ \ active S i, trace (S k) V :=
    (sum_sdiff_eq_sub (f := fun k => trace (S k) V) (subset_univ (active S i))).symm
  unfold exterior
  rw [h,h]
  congr 2
  apply sum_congr rfl
  intro k hk
  have hn : j ∉ edges (S k) := fun he => (mem_sdiff.mp hk).2
    (mem_filter.mpr ⟨mem_univ _,not_disjoint_iff.mpr ⟨j,hj,he⟩⟩)
  exact YMFaceRead.blind S (fun _ => coord 0) k j hn U v

theorem activeCancel (i : P) (β : ℝ) :
    (∫ U, energy S (active S i) U * exterior S i β U ∂H) = 0 := by
  simp only [energy, sum_mul]
  erw [integral_finsetSum _ (fun k _ => YMReference.ic _
    ((traceContinuous (S k)).mul (contExt S i β)))]
  apply sum_eq_zero
  intro k hk
  obtain ⟨j,hj,hk'⟩ := not_disjoint_iff.mp (mem_filter.mp hk).2
  exact cancel S k j hk' _ (contExt S i β) (exteriorBlind S i β j hj)

theorem cancelLinear (inj : Injective (fun i => edges (S i))) (i : P) (β : ℝ) :
    (∫ U, (trace (S i) U - β/4) * (1 + β * energy S (active S i) U) *
      exterior S i β U ∂H) = 0 := by
  let K := exterior S i β
  let f := trace (S i)
  let t := energy S (active S i)
  have ck := contExt S i β
  have cf := traceContinuous (S i)
  have ct := contEnergy S (active S i)
  have hz : (∫ U, f U * K U ∂H) = 0 :=
    cancel S i (S i).a (by simp [edges]) K ck
      (exteriorBlind S i β _ (by simp [edges]))
  have hd : (∫ U, f U * t U * K U ∂H) = 1/4 * ∫ U, K U ∂H :=
    diagonalSum S inj i (active S i) (member S i) K ck (exteriorBlind S i β)
  have ht : (∫ U, t U * K U ∂H) = 0 := activeCancel S i β
  have e (U : L → Q) : (f U - β/4) * (1 + β * t U) * K U =
      f U * K U + β * (f U * t U * K U) - (β/4) * K U - (β^2/4) * (t U * K U) := by
    ring
  have hk : Integrable K H := YMReference.ic _ ck
  have hf : Integrable (fun U => f U * K U) H := YMReference.ic _ (cf.mul ck)
  have hf' : Integrable (fun U => f U * t U * K U) H := YMReference.ic _ ((cf.mul ct).mul ck)
  have ht' : Integrable (fun U => t U * K U) H := YMReference.ic _ (ct.mul ck)
  change (∫ U, (f U - β/4) * (1 + β * t U) * K U ∂H) = 0
  simp_rw [e]
  erw [integral_sub ((hf.add (hf'.const_mul _)).sub (hk.const_mul _)) (ht'.const_mul _),
    integral_sub (hf.add (hf'.const_mul _)) (hk.const_mul _), integral_add hf (hf'.const_mul _),
    integral_const_mul, integral_const_mul, integral_const_mul, hz, hd, ht]
  ring

def correction (i : P) (β : ℝ) (U : L → Q) :=
  (trace (S i) U - β/4) * (1 + β * energy S (active S i) U) *
    Real.exp (-(β * energy S (active S i) U))

theorem exactCorrection (inj : Injective (fun i => edges (S i))) (i : P) (β : ℝ) :
    (∫ U, correction S i β U ∂YMMeasure.law H (fun U => β * A U)) = 0 := by
  rw [YMLaw.integral_law H (fun U => β * A U) (continuous_const.mul (contEnergy S _))]
  have he (U : L → Q) :
      correction S i β U * Real.exp (β * A U) =
      (trace (S i) U - β/4) * (1 + β * energy S (active S i) U) * exterior S i β U := by
    rw [correction, mul_assoc _ (Real.exp _), ← Real.exp_add, exterior, mul_sub, sub_eq_neg_add (β * A U)]
  simp_rw [he]
  rw [cancelLinear S inj, zero_div]

#print axioms contExt
#print axioms exteriorBlind
#print axioms activeCancel
#print axioms cancelLinear
#print axioms exactCorrection
end YMSeed.Haar
