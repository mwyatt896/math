import Pair1272
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)
variable {S : A.Family} {v : ∀ x, A.space x} {q : ℝ}
theorem tangent1284 {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {T : E →L[ℂ] E} (ht : T.IsPositive) (z : E) (a : ℝ) (ha : 0 ≤ a) (n : ℕ) :
    let f := fun k : ℕ => (⟪(T^(2*k)) z,z⟫_ℂ).re
    2*a*f (n+1) ≤ f (n+2) + a^2 * f n := by
  dsimp only
  simp only [two_mul (n+1), two_mul (n+2), two_mul n, YMReconstruct.doubled ht]
  let x := (T^n) z
  have h := re_inner_le_norm (𝕜 := ℂ) (T (T x)) x
  rw [ht.inner_left_eq_inner_right, ← norm_sq_eq_re_inner] at h
  rw [pow_succ' T (n+1), pow_succ' T n, mul_apply_eq_comp, mul_apply_eq_comp]
  change 2*a*‖T x‖^2 ≤ ‖T (T x)‖^2 + a^2*‖x‖^2
  linarith only [mul_le_mul_of_nonneg_left h ha, sq_nonneg (‖T (T x)‖ - a*‖x‖)]

theorem backward1284 (f : ℕ → ℝ) {a : ℝ} (ha : 0 < a)
    (ht : ∀ n, 2*a*f (n+1) ≤ f (n+2)+a^2*f n)
    (hs : ∀ k, ∃ n, k ≤ n ∧ f (n+1) ≤ a*f n) (k : ℕ) :
    f (k+1) ≤ a*f k := by
  by_contra! bad
  have h : ∀ n, k ≤ n → a*f n < f (n+1) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => exact bad
    | succ m _ ih =>
      change a*f (m+1) < f (m+2)
      linarith only [ht m,mul_lt_mul_of_pos_left ih ha]
  obtain ⟨n,hn,hf⟩ := hs k
  exact (h n hn).not_ge hf

theorem allShifts1284 (pos : ∀ x, (S x).IsPositive) (hq : 0 < q)
    (hi : ∀ n : ℕ, Integrable (fun x => (⟪((S x)^(2*n)) (v x),v x⟫_ℂ).re) A.T.phaseMeasure)
    (hs : ∀ k : ℕ, ∃ n, k ≤ n ∧ A.avg1272 S v (2*n+2) ≤ q^2 * A.avg1272 S v (2*n))
    (k : ℕ) : A.avg1272 S v (2*k+2) ≤ q^2 * A.avg1272 S v (2*k) := by
  simp only [← Nat.mul_succ] at hs ⊢
  apply backward1284 (fun n => A.avg1272 S v (2*n)) (sq_pos_of_pos hq) _ hs
  intro n
  have p := integral_mono ((hi (n+1)).const_mul (2*q^2))
    ((hi (n+2)).add ((hi n).const_mul ((q^2)^2)))
    (fun x => tangent1284 (pos x) (v x) _ (sq_nonneg q) n)
  simp only [Pi.add_apply] at p
  rw [integral_add (hi (n+2)) ((hi n).const_mul ((q^2)^2)),integral_const_mul,
    integral_const_mul] at p
  exact p

structure Sparse1284 (S : A.Family) (v : ∀ x, A.space x) (q : ℝ) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  hi : ∀ n : ℕ, Integrable (fun x => (⟪((S x)^(2*n)) (v x),v x⟫_ℂ).re) A.T.phaseMeasure
  hs : ∀ k : ℕ, ∃ n, k ≤ n ∧ A.avg1272 S v (2*n+2) ≤ q^2 * A.avg1272 S v (2*n)

theorem sparseDecay1284 (pos : ∀ x, (S x).IsPositive) (hq : 0 < q) (h : A.Sparse1284 S v q) :
    YMReconstruct.WordBounds A.T.phaseMeasure S q v := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  let C := max (A.avg1272 S v 1 / q) (A.avg1272 S v 2 / q^2)
  refine ⟨h.normCont,h.normCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _),
    h.momentCont,fun j => (h.momentCont j).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _),C,?_⟩
  have all : ∀ n : ℕ, 1 ≤ n → A.avg1272 S v (2*n) ≤ C * q^(2*n) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base =>
      rw [Nat.mul_one]
      exact (div_le_iff₀ (by positivity : 0 < q^2)).mp (le_max_right _ _)
    | succ n hn ih =>
      rw [Nat.mul_succ]
      calc
        _ ≤ q^2 * A.avg1272 S v (2*n) := A.allShifts1284 pos hq h.hi h.hs n
        _ ≤ q^2 * (C * q^(2*n)) := mul_le_mul_of_nonneg_left ih (sq_nonneg _)
        _ = _ := by rw [pow_add]; ring
  intro j
  change A.avg1272 S v (2^j) ≤ C * q^(2^j : ℕ)
  cases j with
  | zero =>
    rw [pow_zero,pow_one]
    exact (div_le_iff₀ hq).mp (le_max_left _ _)
  | succ j =>
    rw [pow_succ']
    exact all _ (Nat.one_le_iff_ne_zero.mpr (by positivity))

theorem sparseRun1284 :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 →
      (∀ w, A.Sparse1284 S (fun x => A.word w x - S x (A.word w x)) q) →
        A.excluded (-Real.log q) := by
  obtain ⟨S,hS,contract,law,step⟩ := A.physical (W:=A.Word) (by norm_num : (0:ℝ)<1)
  refine ⟨S,hS,contract,law,?_⟩
  intro q hq hq1 hs
  obtain ⟨pos,cut⟩ := step _ hq hq1 A.word (fun w => A.sparseDecay1284 hS hq (hs w)) A.T.selected
    (A.dense A.T.selected)
  unfold excluded
  rw [← div_one (-Real.log q)]
  exact ⟨pos,A.toSelected cut⟩

#print axioms tangent1284
#print axioms backward1284
#print axioms allShifts1284
#print axioms sparseDecay1284
#print axioms sparseRun1284
end WyattYM.Selection
