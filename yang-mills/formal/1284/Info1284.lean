import Info1272
noncomputable section
set_option autoImplicit false
open MeasureTheory YMReference
namespace Info1284
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def mean (h r : X → ℝ) := ∫ x, h x * r x ∂μ
def variance (h r : X → ℝ) := ∫ x, (h x - mean μ h r)^2 * r x ∂μ

theorem centered {h r s : X → ℝ} (ch : Continuous h) (cr : Continuous r)
    (cs : Continuous s) (pr : ∀ x, 0 < r x)
    (nr : (∫ x, r x ∂μ) = 1) (ns : (∫ x, s x ∂μ) = 1) :
    (mean μ h s - mean μ h r)^2 ≤ variance μ h r * Info1272.chi μ r s := by
  have a := Info1272.weighted μ cr (ch.sub (continuous_const (y:=mean μ h r))) (cs.sub cr) pr
  have e : (∫ x, (h x - mean μ h r) * (s x - r x) ∂μ) =
      mean μ h s - mean μ h r := by
    simp_rw [sub_mul, mul_sub]
    erw [integral_sub ((ic μ (ch.mul cs)).sub (ic μ (ch.mul cr)))
        (((ic μ cs).const_mul (mean μ h r)).sub ((ic μ cr).const_mul (mean μ h r))),
        integral_sub (ic μ (ch.mul cs)) (ic μ (ch.mul cr)),
        integral_sub ((ic μ cs).const_mul _) ((ic μ cr).const_mul _),
        integral_const_mul,integral_const_mul,nr,ns,sub_self,sub_zero]
    rfl
  rw [← e]
  exact a

def energy (m : X → ℝ) := ∫ x, m x ^ 2 ∂μ
def gain (m : ℕ → X → ℝ) (i : ℕ) := ∫ x, (m (i+1) x - m i x)^2 ∂μ

theorem step (m : ℕ → X → ℝ) (i : ℕ) (cm : ∀ j, Continuous (m j))
    (orth : (∫ x, m i x * (m (i+1) x - m i x) ∂μ) = 0) :
    energy μ (m (i+1)) = energy μ (m i) + gain μ m i := by
  let d := fun x => m (i+1) x - m i x
  have cd : Continuous d := (cm _).sub (cm _)
  have e : (fun x => m (i+1) x ^2) =
      (fun x => (m i x ^2 + d x ^2) + 2*(m i x*d x)) := by
    funext x
    unfold d
    ring
  unfold energy
  rw [e]
  erw [integral_add ((ic μ ((cm i).pow 2)).add (ic μ (cd.pow 2)))
      ((ic μ ((cm i).mul cd)).const_mul 2),
      integral_add (ic μ ((cm i).pow 2)) (ic μ (cd.pow 2)),integral_const_mul]
  change (energy μ (m i) + gain μ m i) + 2*(∫ x, m i x * (m (i+1) x - m i x) ∂μ) = _
  rw [orth,mul_zero,add_zero]
  rfl

theorem capture (m : ℕ → X → ℝ) (n : ℕ) (cm : ∀ j, Continuous (m j))
    (init : ∀ x, m 0 x = 0)
    (orth : ∀ i, (∫ x, m i x * (m (i+1) x - m i x) ∂μ) = 0)
    (b : ℕ → ℝ) (cap : ∀ i, b i ≤ 1) (H : ℝ)
    (localGain : ∀ i, gain μ m i ≤ b i * (H - energy μ (m i))) :
    energy μ (m n) = ∑ i ∈ Finset.range n, gain μ m i ∧
    H * (∏ i ∈ Finset.range n, (1-b i)) ≤ H - energy μ (m n) := by
  induction n with
  | zero => simp [energy,init]
  | succ i ih =>
    rw [Finset.sum_range_succ, Finset.prod_range_succ,step μ m i cm (orth i),ih.1.symm]
    refine ⟨rfl, ?_⟩
    rw [← mul_assoc]
    apply (mul_le_mul_of_nonneg_right ih.2 (sub_nonneg.mpr (cap i))).trans
    linarith only [localGain i]

#print axioms centered
#print axioms step
#print axioms capture

theorem lowerRisk {h r : X → ℝ} (ch : Continuous h) (cr : Continuous r)
    (nr : (∫ x, r x ∂μ) = 1) (a : ℝ) :
    variance μ h r ≤ ∫ x, (h x-a)^2*r x ∂μ := by
  let b := mean μ h r
  have aux : (fun x => (h x-a)^2*r x) =
      (fun x => ((h x-b)^2*r x + (2*(b-a))*(h x*r x)) + (a^2-b^2)*r x) := by
    funext x
    ring
  have icb : Integrable (fun x => (h x-b)^2*r x) μ :=
    ic μ (((ch.sub continuous_const).pow 2).mul cr)
  rw [aux]
  erw [integral_add (icb.add ((ic μ (ch.mul cr)).const_mul (2*(b-a))))
      ((ic μ cr).const_mul (a^2-b^2)),
      integral_add icb ((ic μ (ch.mul cr)).const_mul _),
      integral_const_mul, integral_const_mul,nr]
  change variance μ h r ≤ variance μ h r + 2*(b-a)*b + (a^2-b^2)*1
  linarith only [sq_nonneg (a-b)]

theorem minorize {h r k : X → ℝ} (ch : Continuous h) (cr : Continuous r)
    (ck : Continuous k) (nr : (∫ x, r x ∂μ) = 1) (pr : ∀ x, 0 ≤ r x)
    {δ : ℝ} (hd : 0 ≤ δ) (hk : ∀ x, δ ≤ k x) (a : ℝ) :
    δ * variance μ h r ≤ ∫ x, (h x-a)^2*r x*k x ∂μ := by
  apply (mul_le_mul_of_nonneg_left (lowerRisk μ ch cr nr a) hd).trans
  rw [← integral_const_mul]
  have c : Continuous (fun x => (h x-a)^2*r x) := ((ch.sub continuous_const).pow 2).mul cr
  apply integral_mono ((ic μ c).const_mul _) (ic μ (c.mul ck))
  intro x
  change δ * ((h x-a)^2*r x) ≤ (h x-a)^2*r x*k x
  rw [mul_comm δ]
  exact mul_le_mul_of_nonneg_left (hk x) (mul_nonneg (sq_nonneg _) (pr x))

#print axioms lowerRisk
#print axioms minorize

theorem shells (E : ℕ → ℝ) (d : ℕ) {δ : ℝ} (hδ : δ ≤ 1)
    (risk : ∀ i < d, δ * E i ≤ E i - E (i+1)) :
    E d ≤ (1-δ)^d * E 0 := by
  induction d with
  | zero => simp
  | succ i ih =>
    have a := ih (fun j hj => risk j (Nat.lt_succ_of_lt hj))
    rw [pow_succ,mul_comm ((1-δ)^i),mul_assoc]
    apply le_trans _ (mul_le_mul_of_nonneg_left a (sub_nonneg.mpr hδ))
    linarith only [risk i (Nat.lt_succ_self i)]

#print axioms shells
end Info1284
