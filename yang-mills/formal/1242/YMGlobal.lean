import YMPatch
import YMWeight
open Finset MeasureTheory
namespace YMGlobal

variable {E P X : Type} [DecidableEq E] [Fintype E] [Fintype P]
    [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (ν : Measure X) [IsFiniteMeasure ν]

omit [Fintype E] in
theorem expansion (v : E → X → ℝ) (hv : ∀ i, Continuous (v i)) (s : Finset E) :
    (∫ x, (∑ i ∈ s, v i x)^2 ∂ν) =
      (∑ i ∈ s, ∫ x, v i x ^ 2 ∂ν) +
      ∑ i ∈ s, ∑ j ∈ s.erase i, ∫ x, v i x * v j x ∂ν := by
  let A := fun i j x => v i x * v j x
  have hi (i j : E) : Integrable (A i j) ν :=
    ((hv i).mul (hv j)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hex (x : X) : (∑ i ∈ s, v i x)^2 = ∑ i ∈ s, ∑ j ∈ s, A i j x := by
    rw [sq, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
  simp_rw [hex]
  rw [integral_finsetSum _ (fun i _ => integrable_finsetSum _ (fun j _ => hi i j)),
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i h => ?_
  rw [integral_finsetSum _ (fun j _ => hi i j), ← add_sum_erase s _ h]
  simp only [A, sq]

theorem mask (s : Finset E) (C : E → E → ℝ) :
    (∑ i, ∑ j ∈ univ.erase i, (if i ∈ s ∧ j ∈ s then (1:ℝ) else 0) * C i j) =
      ∑ i ∈ s, ∑ j ∈ s.erase i, C i j := by
  have hs : univ.filter (fun i => i ∈ s) = s := by ext; simp
  calc
    _ = ∑ i, if i ∈ s then ∑ j ∈ s.erase i, C i j else 0 := by
      refine sum_congr rfl fun i _ => ?_
      by_cases hi : i ∈ s
      · have he : (univ.erase i).filter (fun j => j ∈ s) = s.erase i := by ext; simp
        simp only [hi, true_and, if_true, ite_mul, one_mul, zero_mul, ← sum_filter, he]
      · simp [hi]
    _ = _ := by rw [← sum_filter, hs]

/-- Integrate the quadratic estimate over each face. Every off-diagonal
term is charged once or can be discarded by its sign. -/
theorem assemble (F : P → Finset E) (β : ℝ)
    (v : E → X → ℝ) (hv : ∀ i, Continuous (v i))
    (degree : ∀ i, (univ.filter fun p => i ∈ F p).card ≤ 6)
    (unique : ∀ i j, i ≠ j → (univ.filter fun p => i ∈ F p ∧ j ∈ F p).card ≤ 1)
    (face : ∀ p, Real.exp (-2*|β|) * (∑ i ∈ F p, ∫ x, v i x ^ 2 ∂ν) ≤
        ∫ x, (∑ i ∈ F p, v i x)^2 ∂ν)
    (far : ∀ i j, i ≠ j → (∀ p, i ∈ F p → j ∉ F p) →
        0 ≤ ∫ x, v i x * v j x ∂ν) :
    (6*Real.exp (-2*|β|) - 5) * (∑ i, ∫ x, v i x ^ 2 ∂ν) ≤
      ∫ x, (∑ i, v i x)^2 ∂ν := by
  let u := fun i => ∫ x, v i x ^ 2 ∂ν
  let C := fun i j => ∫ x, v i x * v j x ∂ν
  let w := fun p i => if i ∈ F p then (1:ℝ) else 0
  let a := fun p i j => if i ∈ F p ∧ j ∈ F p then (1:ℝ) else 0
  let δ := 1 - Real.exp (-2*|β|)
  have hd : 0 ≤ δ := sub_nonneg.mpr (Real.exp_le_one_iff.mpr
    (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (abs_nonneg β)))
  have cover (i : E) : (∑ p, w p i) ≤ 6 := by
    unfold w
    rw [← sum_filter, sum_const, nsmul_eq_mul, mul_one]
    exact_mod_cast degree i
  have pairs (i j : E) (hne : i ≠ j) : (∑ p, a p i j) * C i j ≤ C i j := by
    unfold a
    rw [← sum_filter, sum_const, nsmul_eq_mul, mul_one]
    by_cases h : ∃ p, i ∈ F p ∧ j ∈ F p
    · obtain ⟨p,hp⟩ := h
      have hp' : 0 < (univ.filter fun p => i ∈ F p ∧ j ∈ F p).card :=
        card_pos.mpr ⟨p,mem_filter.mpr ⟨mem_univ _, hp⟩⟩
      have eq := Nat.le_antisymm (unique i j hne) hp'
      rw [eq,Nat.cast_one,one_mul]
    · have he : (univ.filter fun p => i ∈ F p ∧ j ∈ F p) = ∅ := by
        ext p
        simp [show ¬(i ∈ F p ∧ j ∈ F p) from fun t => h ⟨p,t⟩]
      rw [he,card_empty,Nat.cast_zero,zero_mul]
      exact far i j hne (fun p hi hj => h ⟨p,hi,hj⟩)
  have patch (p : P) : -δ * (∑ i, w p i * u i) ≤
      ∑ i, ∑ j ∈ univ.erase i, a p i j * C i j := by
    have hs : (∑ i, w p i * u i) = ∑ i ∈ F p, u i := by
      have he : univ.filter (fun i => i ∈ F p) = F p := by ext; simp
      simp only [w,ite_mul,one_mul,zero_mul,← sum_filter,he]
    rw [hs, show (∑ i, ∑ j ∈ univ.erase i, a p i j * C i j) = _ from mask (F p) C]
    have h := face p
    rw [expansion ν v hv (F p)] at h
    unfold δ u C
    linarith
  have hh := YMPatch.assemble u C w a 6 δ (fun _ => integral_nonneg (fun _ => sq_nonneg _))
    hd cover pairs patch
  rw [expansion ν v hv univ]
  unfold δ u C at hh
  linarith

#print axioms expansion
#print axioms mask
#print axioms assemble
end YMGlobal
