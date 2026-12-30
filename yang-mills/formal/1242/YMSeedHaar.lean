import YMSeedGeometry
import YMFaceRead
import YMOrbitLaw

open MeasureTheory Finset Function YMRotations YMLiftCost
noncomputable section
namespace YMSeed.Haar
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {L P : Type} [DecidableEq L] [Fintype L]
  (S : P → Square L)
local notation "H" => YMHaar.normalized (L → Q)

omit [DecidableEq L] [Fintype L] in
theorem traceBound (i : P) (U : L → Q) : |trace (S i) U| ≤ 1 :=
  abs_le.mpr (YMOrbitLaw.bounds _)

theorem cancel (i : P) (j : L) (hji : j ∈ edges (S i))
    (K : (L → Q) → ℝ) (hc : Continuous K) (hb : ∀ U v, K (update U j v) = K U) :
    (∫ U, trace (S i) U * K U ∂H) = 0 := by
  have h (U : L → Q) : (∫ v, trace (S i) (update U j v) ∂YMHaar.normalized Q) = 0 :=
    (YMFaceRead.average S (fun _ => coord 0) (fun _ => continuous_coord 0) i j hji U).trans
      YMRotations.mean
  rw [resample j (fun U => trace (S i) U * K U) ((traceContinuous (S i)).mul hc)]
  simp only [hb,integral_mul_const,h,zero_mul,integral_zero]

theorem diagonal (i : P) (j : L) (hji : j ∈ edges (S i))
    (K : (L → Q) → ℝ) (hc : Continuous K) (hb : ∀ U v, K (update U j v) = K U) :
    (∫ U, trace (S i) U * trace (S i) U * K U ∂H) = (1/4:ℝ) * ∫ U, K U ∂H := by
  have h (U : L → Q) : (∫ v, trace (S i) (update U j v) ^ 2 ∂YMHaar.normalized Q) = 1/4 :=
    (YMFaceRead.average S (fun _ q => (coord 0 q)^2) (fun _ => (continuous_coord 0).pow 2)
      i j hji U).trans YMRotations.quarter
  simp_rw [← sq]
  rw [resample j (fun U => trace (S i) U ^ 2 * K U) (((traceContinuous (S i)).pow 2).mul hc)]
  simp only [hb,integral_mul_const,h,integral_const_mul]

theorem off (inj : Injective (fun i => edges (S i))) (i k : P) (hne : i ≠ k)
    (K : (L → Q) → ℝ) (hc : Continuous K)
    (hb : ∀ j ∈ edges (S i), ∀ U v, K (update U j v) = K U) :
    (∫ U, trace (S i) U * trace (S k) U * K U ∂H) = 0 := by
  have ns : ¬edges (S i) ⊆ edges (S k) := by
    intro h
    exact hne (inj (eq_of_subset_of_card_le h (by rw [four,four])))
  obtain ⟨j,hj,hk⟩ := not_subset.mp ns
  have ht (U : L → Q) (v : Q) : trace (S k) (update U j v) = trace (S k) U :=
    YMFaceRead.blind S (fun _ => coord 0) k j hk U v
  simp_rw [mul_assoc]
  apply cancel S i j hj _ ((traceContinuous (S k)).mul hc)
  intro U v
  simp only [Pi.mul_apply,ht, hb j hj]

def energy (t : Finset P) (U : L → Q) := ∑ p ∈ t, trace (S p) U

omit [DecidableEq L] [Fintype L] in
theorem contEnergy (t : Finset P) : Continuous (energy S t) :=
  continuous_finsetSum _ fun p _ => traceContinuous (S p)

theorem diagonalSum (inj : Injective (fun i => edges (S i))) (i : P)
    (t : Finset P) (hi : i ∈ t)
    (K : (L → Q) → ℝ) (hc : Continuous K)
    (hb : ∀ j ∈ edges (S i), ∀ U v, K (update U j v) = K U) :
    (∫ U, trace (S i) U * energy S t U * K U ∂H) = (1/4:ℝ) * ∫ U, K U ∂H := by
  simp only [energy,mul_sum,sum_mul]
  erw [integral_finsetSum _ (fun p _ => YMReference.ic _
    (((traceContinuous (S i)).mul (traceContinuous (S p))).mul hc))]
  simp only [Pi.mul_apply]
  rw [sum_eq_single_of_mem i hi (fun k _ hk => off S inj i k hk.symm K hc hb)]
  exact diagonal S i (S i).a (by simp [edges]) K hc (hb _ (by simp [edges]))

theorem first (t : Finset P) : (∫ U, energy S t U ∂H) = 0 := by
  unfold energy
  erw [integral_finsetSum _ (fun p _ => YMReference.ic _ (traceContinuous (S p)))]
  apply sum_eq_zero
  intro p _
  simpa only [mul_one] using cancel S p (S p).a (by simp [edges]) (fun _ => 1)
    continuous_const (fun _ _ => rfl)

theorem second (inj : Injective (fun i => edges (S i))) (t : Finset P) :
    (∫ U, energy S t U * energy S t U ∂H) = (t.card:ℝ) / 4 := by
  have he (U : L → Q) : energy S t U * energy S t U =
      ∑ p ∈ t, trace (S p) U * energy S t U := sum_mul t (fun p => trace (S p) U) _
  simp_rw [he]
  erw [integral_finsetSum _ (fun p _ => YMReference.ic _
    ((traceContinuous (S p)).mul (contEnergy S t)))]
  simp only [Pi.mul_apply]
  have aux (p) (hp : p ∈ t) : (∫ U, trace (S p) U * energy S t U ∂H) = 1/4 := by
    simpa using diagonalSum S inj p t hp (fun _ => 1) continuous_const (fun _ _ _ _ => rfl)
  rw [sum_congr rfl aux, sum_const, nsmul_eq_mul]
  ring

#print axioms traceBound
#print axioms cancel
#print axioms diagonal
#print axioms off
#print axioms contEnergy
#print axioms diagonalSum
#print axioms first
#print axioms second
end YMSeed.Haar
