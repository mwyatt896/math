import Cost1272
import Cost1262
open MeasureTheory Finset
namespace Cost1284

/-- Each removed leaf has conditional absolute overlap mean at most 2/3. -/
theorem leaf {X : Type} [MeasurableSpace X] (μ : Measure X)
    (f h : X → ℝ) (hf : Integrable f μ) (hh : Integrable h μ)
    (keep : ∀ x, |f x| ≤ h x) (B : ℝ)
    (cap : ∫ x, h x ∂μ ≤ (2/3 : ℝ) * B) :
    |∫ x, f x ∂μ| ≤ (2/3 : ℝ)*B := by
  rw [← Real.norm_eq_abs]
  apply (norm_integral_le_integral_norm _).trans
  apply le_trans _ cap
  exact integral_mono hf.norm hh (fun x => by simpa [Real.norm_eq_abs] using keep x)

/-- The averaged real parts of the extreme terms are bounded by a chain
of tree integrals after deleting the non-tree overlaps. -/
theorem treeBound {ι : Type*} (I : Finset ι) (s k : ℕ)
    (size : I.card = 2^s) (c : ι → ℝ) (t : ι → ℕ → ℝ)
    (base : ∀ i ∈ I, t i 0 ≤ (1/2 : ℝ)^k)
    (step : ∀ i ∈ I, ∀ n < s-1, t i (n+1) ≤ (2/3 : ℝ)*t i n)
    (endp : ∀ i ∈ I, |c i| ≤ t i (s-1)) :
    |∑ i ∈ I, c i| ≤ (2:ℝ)^s * ((2/3 : ℝ)^(s-1) * (1/2 : ℝ)^k) := by
  have b (i : ι) (hi : i ∈ I) (n : ℕ) (hn : n ≤ s-1) :
      t i n ≤ (2/3 : ℝ)^n * (1/2 : ℝ)^k := by
    induction n with
    | zero => simpa using base i hi
    | succ n ih =>
      apply (step i hi n hn).trans
      rw [pow_succ',mul_assoc]
      exact mul_le_mul_of_nonneg_left (ih (Nat.le_of_succ_le hn)) (by norm_num)
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply (Finset.sum_le_sum (s:=I) (fun i hi => (endp i hi).trans (b i hi _ le_rfl))).trans
  rw [Finset.sum_const, nsmul_eq_mul, size]
  exact le_of_eq (by push_cast; rfl)

theorem fivePower {ι : Type*} (I : Finset ι) (d : ι → ℕ)
    (mass : ∑ i ∈ I, d i = 20) (K : ι → ℝ)
    (a β : ℝ) (scale : a^2 = 1 + 24*|β|) :
    ∏ i ∈ I, (K i * a^(4*d i)) = (∏ i ∈ I, K i) * (1+24*|β|)^40 := by
  rw [Finset.prod_mul_distrib, Cost1272.cost I d 5 mass a _ scale]

theorem fiveExtract {D R V Z M z C : ℝ}
    (hr : 0 ≤ R) (hz : 0 < z) (hc : 0 ≤ C) (hZ : 0 ≤ Z)
    (gram : M ≤ C*V) (pair : (12:ℝ)^2*Z^2 ≤ (19*1333620)*M*R)
    (coeff : z*V ≤ Z) (count : D ≤ 1333620*16*V) :
    D ≤ (19 * 1333620^2 * 16 * C * R)/(12^2*z^2) := by
  have g : M ≤ C/z*Z := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hz]
    calc
      M*z ≤ C*V*z := mul_le_mul_of_nonneg_right gram hz.le
      _ = C*(z*V) := by ring
      _ ≤ C*Z := mul_le_mul_of_nonneg_left coeff hc
  have e := Cost1262.extract hr hZ (by norm_num : (0:ℝ) ≤ 1333620)
    (by norm_num : (0:ℝ) ≤ 16) (by norm_num : (0:ℝ) < 12) hz
    (div_nonneg hc hz.le) (by norm_num : (0:ℝ) ≤ 19*1333620) g pair coeff count
  rw [← mul_div_assoc, div_mul_eq_mul_div, le_div_iff₀ hz] at e
  rw [le_div_iff₀ (by positivity)]
  linarith only [e]

#print axioms leaf
#print axioms treeBound
#print axioms fivePower
#print axioms fiveExtract
end Cost1284
