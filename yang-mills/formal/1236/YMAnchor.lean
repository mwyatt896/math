import YMCutoffLimit
import YMPhysicalUnits

/- Compare the same insertion at two positive separations. A finite periodic
trace can have additional terms. They must be controlled in the stated
order of limits. No uniform zero-time norm is required. -/
open Filter YMTraceBox YMBoxPilot
open scoped Topology
noncomputable section
namespace YMAnchor

def rate (h R : ℝ) := Real.exp (-(Real.log 2 * h) / (16*R))

theorem rateFacts {h R : ℝ} (hh : 0 < h) (hr : 0 < R) :
    0 < rate h R ∧ rate h R < 1 ∧ -Real.log (rate h R) / h = Real.log 2 / (16*R) := by
  have hl := Real.log_pos (by norm_num : (1:ℝ) < 2)
  unfold rate
  refine ⟨Real.exp_pos _, Real.exp_lt_one_iff.mpr
    (div_neg_of_neg_of_pos (neg_lt_zero.mpr (by positivity)) (by positivity)), ?_⟩
  rw [Real.log_exp]
  field_simp

/-- w is measured after the first step. It can vary with both cutoffs.
The discrepancy e includes all corrections for closing the time circle. -/
def Comparison (h R : ℝ) (d : ℕ) (first later e : ℝ) : Prop :=
  ∃ (L : Law) (n s k : ℕ) (a : ℝ) (w : ℕ → ℝ),
    L.m ≤ n ∧ 13 ≤ n ∧ delta (L.box n) ≤ 1/1120 ∧ 8*n ≤ s ∧ 0 < a ∧
    (n:ℝ)*a ≤ R ∧ h ≤ (k:ℝ)*a ∧ (∀ i, 0 ≤ w i) ∧ Summable w ∧
    (∑' i, w i) ≤ first ∧
    later ≤ (∑' i, w i * ((L.S s s s).ratio i ^ k) ^ d) + e

theorem compare {h R : ℝ} (hh : 0 < h) {d : ℕ} {first later e : ℝ}
    (test : Comparison h R d first later e) :
    later ≤ first * rate h R ^ d + e := by
  obtain ⟨L,n,s,k,a,w,hn,big,seed,side,ha,size,time,hw,hs,init,fin⟩ := test
  have top := hs.mul_right (rate h R ^ d)
  have mono : ∀ i, w i * ((L.S s s s).ratio i ^ k) ^ d ≤ w i * rate h R ^ d := by
    intro i
    have step := L.physicalStep hn big seed side ha hh size time i
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀
      (pow_nonneg ((L.S s s s).ratioPos i) k) step.2.2.1 d) (hw i)
  have bot := Summable.of_nonneg_of_le (fun i => mul_nonneg (hw i)
    (pow_nonneg (pow_nonneg ((L.S s s s).ratioPos i) k) d)) mono top
  refine fin.trans (add_le_add_left ?_ _)
  refine (bot.tsum_le_tsum mono top).trans ?_
  rw [tsum_mul_right]
  exact mul_le_mul_of_nonneg_right init (pow_nonneg (Real.exp_pos _).le _)

/-- The margin allowed for closing the time circle may depend on d.
The mesh error may also depend on the chosen period. -/
def AtCutoffs (order : ℕ → ℕ) (good : ℕ → Prop) (h R : ℝ) (d : ℕ)
    (A B : ℕ → ℕ → ℂ) : Prop :=
  ∃ (vol : ℕ → ℝ) (mesh : ℕ → ℕ → ℝ),
    Tendsto (fun j => vol (order j)) atTop (𝓝 0) ∧
    (∀ p, good p → Tendsto (fun N => mesh N p) atTop (𝓝 0)) ∧
    ∀ᶠ j in atTop, ∀ᶠ N in atTop, Comparison h R d (A N (order j)).re
      (B N (order j)).re (vol (order j) + mesh N (order j))

theorem transport {order : ℕ → ℕ} {good : ℕ → Prop} {h R : ℝ} (hh : 0 < h)
    {d : ℕ} {A B : ℕ → ℕ → ℂ} {u v : ℂ}
    (first : YMCutoff.Ordered order good A u) (later : YMCutoff.Ordered order good B v)
    (cmp : AtCutoffs order good h R d A B) : v.re ≤ u.re * rate h R ^ d := by
  obtain ⟨hg,a,ha,hu⟩ := first
  obtain ⟨_,b,hb,hv⟩ := later
  obtain ⟨vol,mesh,tvol,tmesh,tests⟩ := cmp
  have bound : ∀ᶠ j in atTop, (b (order j)).re ≤ (a (order j)).re * rate h R ^ d + vol (order j) := by
    filter_upwards [hg,tests] with j hj test
    have low := Complex.continuous_re.continuousAt.tendsto.comp (hb (order j) hj)
    have top := (Complex.continuous_re.continuousAt.tendsto.comp
      (ha (order j) hj)).mul_const (rate h R ^ d)
    have x := le_of_tendsto_of_tendsto low
      (top.add ((tmesh (order j) hj).const_add (vol (order j)))) (test.mono (fun _ hx => compare hh hx))
    simpa only [add_zero] using x
  have y := le_of_tendsto_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp hv)
    (((Complex.continuous_re.continuousAt.tendsto.comp hu).mul_const (rate h R ^ d)).add tvol) bound
  simpa only [add_zero] using y

#print axioms rateFacts
#print axioms compare
#print axioms transport
end YMAnchor
