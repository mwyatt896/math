import YMSwapFreeze

/-! Exact annihilation and the global energy bound for the Wilson law.
A pair is charged with its shared-face multiplicity. The factor 1/2
averages over both orientations. -/
open Finset Function MeasureTheory
noncomputable section
namespace YMSwap
variable {E P : Type} [DecidableEq E] [Fintype E] [Fintype P]

def weight (F : P → Finset E) (i j : E) : ℝ :=
  if i = j then 0 else ((univ.filter fun p => i ∈ F p ∧ j ∈ F p).card : ℝ)

omit [Fintype E] in
theorem symmetric (F : P → Finset E) (i j : E) : weight F i j = weight F j i := by
  unfold weight
  by_cases h : i = j
  · subst i; rfl
  simp [h,Ne.symm h,and_comm]

theorem columns (F : P → Finset E) (size : ∀ p, (F p).card ≤ 4)
    (degree : ∀ j, (univ.filter fun p => j ∈ F p).card ≤ 6) (j : E) :
    (∑ i, weight F i j) ≤ 18 := by
  rw [← sum_erase_add univ _ (mem_univ j), show weight F j j = 0 by simp [weight], add_zero]
  refine le_trans (le_of_eq (sum_congr rfl ?_)) (YMIncidence.column F size degree j)
  intro i hi
  simp [weight,(mem_erase.mp hi).1]

theorem assembly (F : P → Finset E) (size : ∀ p, (F p).card ≤ 4)
    (degree : ∀ j, (univ.filter fun p => j ∈ F p).card ≤ 6)
    (d : E → ℝ) (hd : ∀ i, 0 ≤ d i) (C : E → E → ℝ)
    (hc : ∀ i j, C i j ≤ 16 * (d i + d j)) :
    (∑ i, ∑ j, weight F i j * C i j) / 2 ≤ 288 * ∑ i, d i := by
  have col : (∑ j, ∑ i, weight F i j * d j) ≤ 18 * ∑ j, d j := by
    rw [Finset.mul_sum]
    refine sum_le_sum fun j _ => ?_
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (columns F size degree j) (hd j)
  have row : (∑ i, ∑ j, weight F i j * d i) ≤ 18 * ∑ i, d i := by
    refine le_trans (le_of_eq (sum_congr rfl ?_)) col
    intro i _
    refine sum_congr rfl fun j _ => ?_
    rw [symmetric F i j]
  rw [sum_comm] at col
  have h : (∑ i, ∑ j, weight F i j * C i j) ≤
      ∑ i, ∑ j, 16 * (weight F i j * d i + weight F i j * d j) := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have h0 : 0 ≤ weight F i j := by unfold weight; split <;> positivity
    refine (mul_le_mul_of_nonneg_left (hc i j) h0).trans_eq ?_
    ring
  simp only [← Finset.mul_sum, Finset.sum_add_distrib] at h
  linarith

variable {X : Type} [Group X] [TopologicalSpace X]
    [IsTopologicalGroup X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    [SecondCountableTopology X]

def score (a b c d : P → E) (tr : X → ℝ) (β : ℝ) (u : Config E X) :=
  β * ∑ p, tr (u (a p)*u (b p)*(u (c p))⁻¹*(u (d p))⁻¹)

def total (F : P → Finset E) (S : Config E X → ℝ) (r : E → Config E X → ℝ) :=
  (∑ i, ∑ j, weight F i j * penalty i j S (r i) (r j)) / 2

theorem wilson (a b c d : P → E) (tr : X → ℝ) (ht : Continuous tr) (β : ℝ)
    (degree : ∀ j, (univ.filter fun p => j ∈ YMColumn.faces a b c d p).card ≤ 6)
    (r : E → Config E X → ℝ) (hr : ∀ i, Continuous (r i)) :
    total (YMColumn.faces a b c d) (score a b c d tr β) r ≤
      288 * ∑ i, ∫ u, r i u ^ 2 ∂YMMeasure.wilson a b c d tr β := by
  have sz (p : P) : (YMColumn.faces a b c d p).card ≤ 4 := by
    unfold YMColumn.faces
    exact (card_insert_le _ _).trans (Nat.succ_le_succ
      ((card_insert_le _ _).trans (Nat.succ_le_succ
        ((card_insert_le _ _).trans (Nat.succ_le_succ (card_singleton _).le)))))
  have hs : Continuous (score a b c d tr β) :=
    continuous_const.mul (YMAction.continuous_action a b c d tr ht)
  exact assembly _ sz degree (fun i => ∫ u, r i u ^ 2 ∂YMMeasure.wilson a b c d tr β)
    (fun _ => integral_nonneg (fun _ => sq_nonneg _))
    (fun i j => penalty i j (score a b c d tr β) (r i) (r j))
    (fun i j => globalBound i j _ _ _ hs (hr i) (hr j))

def pred (a b c d : P → E) (tr : X → ℝ) (β : ℝ)
    (f : Config E X → ℝ) (i : E) (u : Config E X) :=
  ∫ v, f (update u i v) ∂YMColumn.link a b c d tr β i u

omit [Fintype E] [SecondCountableTopology X] in
theorem blind (a b c d : P → E) (tr : X → ℝ) (β : ℝ)
    (f : Config E X → ℝ) (i : E) (u : Config E X) (v : X) :
    pred a b c d tr β f i (update u i v) = pred a b c d tr β f i u := by
  simp only [pred, YMColumn.link, update_idem]

omit [Fintype E] [SecondCountableTopology X] in
theorem vanish (a b c d : P → E) (tr : X → ℝ) (β : ℝ)
    (f : Config E X → ℝ) (i j : E) (hne : i ≠ j) (u : Config E X) (z : Quad X) :
    curl (frozen i j (f - pred a b c d tr β f i) u -
      frozen i j (f - pred a b c d tr β f j) u) z = 0 := by
  let p := fun v => pred a b c d tr β f i (update u j v)
  let q := fun v => pred a b c d tr β f j (update u i v)
  refine Eq.trans ?_ (zero (frozen i j f u) p q z)
  congr 2
  · funext x
    simp only [Pi.sub_apply, frozen, put, p]
    rw [update_comm hne, blind]
  · funext x
    simp only [Pi.sub_apply, frozen, put, q, blind]

theorem annihilate (a b c d : P → E) (tr : X → ℝ) (β : ℝ)
    (f : Config E X → ℝ) (S : Config E X → ℝ) (F : P → Finset E) :
    total F S (fun i => f - pred a b c d tr β f i) = 0 := by
  unfold total
  rw [sum_eq_zero (fun i _ => sum_eq_zero (fun j _ => ?_)), zero_div]
  by_cases h : i = j
  · simp [weight,h]
  simp [penalty, localCost, vanish a b c d tr β f i j h]

theorem totalNonneg (F : P → Finset E) (S : Config E X → ℝ) (r : E → Config E X → ℝ) :
    0 ≤ total F S r := by
  have hz (f : X × X → ℝ) : 0 ≤ ∫ x, Real.exp (f x) ∂two (H X) :=
    integral_nonneg (fun x => (Real.exp_pos _).le)
  have hp (f : X × X → ℝ) (z : Quad X) : 0 ≤ pair (density (H X) f) z :=
    mul_nonneg (div_nonneg (Real.exp_pos _).le (hz f)) (div_nonneg (Real.exp_pos _).le (hz f))
  unfold total
  refine div_nonneg (sum_nonneg (fun i _ => sum_nonneg (fun j _ => ?_))) (by norm_num)
  refine mul_nonneg (by unfold weight; split <;> positivity) ?_
  unfold penalty
  refine div_nonneg (integral_nonneg fun u => ?_) (integral_nonneg fun x => (Real.exp_pos _).le)
  exact mul_nonneg (hz _) (integral_nonneg fun z =>
    mul_nonneg (le_min (hp _ _) (hp _ _)) (sq_nonneg _))

#print axioms totalNonneg
#print axioms symmetric
#print axioms columns
#print axioms assembly
#print axioms wilson
#print axioms blind
#print axioms vanish
#print axioms annihilate
end YMSwap
end
