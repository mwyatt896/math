import Replica1262

noncomputable section
set_option autoImplicit false
open MeasureTheory YMReference
namespace Info1272
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def ent (r : X → ℝ) := ∫ x, r x * Real.log (r x) ∂μ
def stepKL (r s : X → ℝ) := ∫ x, s x * (Real.log (s x) - Real.log (r x)) ∂μ
def chi (r s : X → ℝ) := ∫ x, (s x - r x)^2 / r x ∂μ

theorem increment {r s : X → ℝ} (cr : Continuous r) (cs : Continuous s)
    (pr : ∀ x, 0 < r x) (ps : ∀ x, 0 < s x)
    (nr : (∫ x, r x ∂μ) = 1) (ns : (∫ x, s x ∂μ) = 1)
    (pref : (∫ x, s x * Real.log (r x) ∂μ) = ent μ r) :
    ent μ s - ent μ r = stepKL μ r s ∧ stepKL μ r s ≤ chi μ r s := by
  have a := cr.log (fun x => (pr x).ne')
  have b := cs.log (fun x => (ps x).ne')
  constructor
  · unfold stepKL
    simp_rw [mul_sub]
    erw [integral_sub (ic μ (cs.mul b)) (ic μ (cs.mul a)),pref]
    rfl
  have pt (x : X) : s x * (Real.log (s x) - Real.log (r x)) ≤
      (s x-r x)^2 / r x + (s x-r x) := by
    have h := Real.log_le_sub_one_of_pos (div_pos (ps x) (pr x))
    rw [Real.log_div (ps x).ne' (pr x).ne'] at h
    refine (mul_le_mul_of_nonneg_left h (ps x).le).trans_eq ?_
    have := pr x
    field_simp
    ring
  have i := ic μ (((cs.sub cr).pow 2).div cr (fun x => (pr x).ne'))
  have h := integral_mono (ic μ (cs.mul (b.sub a))) (i.add (ic μ (cs.sub cr))) pt
  erw [integral_add i (ic μ (cs.sub cr)), integral_sub (ic μ cs) (ic μ cr),ns,nr,
    sub_self,add_zero] at h
  exact h

theorem chain (r : ℕ → X → ℝ) (n : ℕ)
    (cont : ∀ i, Continuous (r i)) (pos : ∀ i x, 0 < r i x)
    (unit : ∀ i, (∫ x, r i x ∂μ) = 1) (init : ∀ x, r 0 x = 1)
    (pref : ∀ i, (∫ x, r (i+1) x * Real.log (r i x) ∂μ) = ent μ (r i)) :
    ent μ (r n) = ∑ i ∈ Finset.range n, stepKL μ (r i) (r (i+1)) ∧
    ent μ (r n) ≤ ∑ i ∈ Finset.range n, chi μ (r i) (r (i+1)) := by
  induction n with
  | zero => simp [ent,init]
  | succ i ih =>
    obtain ⟨e,h⟩ := increment μ (cont i) (cont _) (pos i) (pos _) (unit i) (unit _) (pref i)
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    constructor
    · linarith [ih.1]
    · linarith [ih.2]

#print axioms increment
#print axioms chain
end Info1272

namespace Info1272
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem weighted {r h t : X → ℝ} (cr : Continuous r) (ch : Continuous h)
    (ct : Continuous t) (pr : ∀ x, 0 < r x) :
    (∫ x, h x * t x ∂μ)^2 ≤ (∫ x, h x ^ 2 * r x ∂μ) * (∫ x, t x ^ 2 / r x ∂μ) := by
  have aux (a : ℝ) : 2*a*(∫ x, h x*t x ∂μ) ≤
      a^2*(∫ x, h x ^ 2 * r x ∂μ) + (∫ x, t x ^ 2 / r x ∂μ) := by
    have pt (x : X) : 2*a*(h x*t x) ≤ a^2*(h x ^ 2 * r x) + t x ^ 2 / r x := by
      have := pr x
      field_simp
      nlinarith [sq_nonneg (a*h x*r x - t x)]
    have i : Integrable (fun x => a^2*(h x ^ 2 * r x)) μ :=
      (ic μ ((ch.pow 2).mul cr)).const_mul _
    have j : Integrable (fun x => t x ^ 2 / r x) μ :=
      ic μ ((ct.pow 2).div cr (fun x => (pr x).ne'))
    rw [← integral_const_mul, ← integral_const_mul, ← integral_add i j]
    exact integral_mono ((ic μ (ch.mul ct)).const_mul _) (i.add j) pt
  generalize (∫ x, h x*t x ∂μ) = B at *
  have nn : 0 ≤ ∫ x, h x ^ 2 * r x ∂μ :=
    integral_nonneg (fun x => mul_nonneg (sq_nonneg _) (pr x).le)
  generalize (∫ x, h x ^ 2 * r x ∂μ) = C at *
  generalize (∫ x, t x ^ 2 / r x ∂μ) = D at *
  rcases nn.eq_or_lt with he | hp
  · subst C
    by_cases hb : B = 0
    · simp [hb]
    have z := aux ((D+1)/(2*B))
    simp only [mul_zero,zero_add] at z
    field_simp at z
    linarith
  have z := aux (B/C)
  field_simp at z
  nlinarith
#print axioms weighted
end Info1272
