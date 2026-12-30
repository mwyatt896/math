import YMSameBox
import YMTorusLimit
open Filter MeasureTheory YMBoxPilot YMTraceBox
open scoped Topology InnerProductSpace
noncomputable section
namespace YMSameBox

/-- A common finite-volume expansion with a positive first reading and a
separated four-point bound. No decay of the later reading is assumed. -/
def Data (h R F : ℝ) (d j : ℕ) (first later : ℝ) : Prop :=
  ∃ (L : Law) (n s k b g : ℕ) (a : ℝ) (w : ℕ → ℝ) (B : YMTorus.Pair → ℂ),
    L.m ≤ n ∧ 13 ≤ n ∧ delta (L.box n) ≤ 1/1120 ∧ 2^(j+1)*(8*n) ≤ s ∧
    0 < a ∧ (n:ℝ)*a ≤ R ∧ h ≤ (k:ℝ)*a ∧ 0 < b ∧ 0 < g ∧
    (∀ i, 0 ≤ w i) ∧ Summable w ∧ (∑' i, w i) ≤ first ∧
    let M := L.S s s s
    let t := b+k*d
    2*t+g ≤ s ∧ Summable (four M s t g B) ∧ (∑' p, four M s t g B p) ≤ F ∧
    later ≤ (∑' i, w i * (M.ratio i ^ k)^d) + ∑' i, rest M s t B i

theorem reduce {h R F : ℝ} {d j : ℕ} {u v : ℝ} (cert : Data h R F d j u v) :
    YMAnchor.Comparison h R d u v ((1/2:ℝ)^j * (1+F)) := by
  obtain ⟨L,n,s,k,b,g,a,w,B,hn,big,seed,side,ha,size,time,hb,hg,hw,summ,first,
    room,finite,bound,later⟩ := cert
  have length : 8*n ≤ s :=
    (Nat.le_mul_of_pos_left _ (by positivity)).trans side
  have he : 0 < (1/2:ℝ)^j := by positivity
  have m := thermal (by omega : 0 < s) room B he (tail L hn big seed side) finite
  refine ⟨L,n,s,k,a,w,hn,big,seed,length,ha,size,time,hw,summ,first,?_⟩
  exact later.trans (add_le_add_right (m.2.trans
    (mul_le_mul_of_nonneg_left (add_le_add_right bound 1) he.le)) _)

/-- A single box family suffices. For each fixed separation the fourth
moment bound F is allowed to be different. The first reading converges. -/
def Readings (h R : ℝ) (d : ℕ) (first later : ℝ) : Prop :=
  ∃ (order : ℕ → ℕ) (good : ℕ → Prop) (A B : ℕ → ℕ → ℂ) (u v : ℂ)
    (F : ℝ) (j : ℕ → ℕ), u.re = first ∧ v.re = later ∧
    YMCutoff.Ordered order good A u ∧ YMCutoff.Ordered order good B v ∧
    Tendsto (fun i => j (order i)) atTop atTop ∧
    ∀ᶠ i in atTop, ∀ᶠ N in atTop, Data h R F d (j (order i))
      (A N (order i)).re (B N (order i)).re

theorem limit {h R : ℝ} (hh : 0 < h) {d : ℕ} {first later : ℝ}
    (read : Readings h R d first later) : later ≤ first * YMAnchor.rate h R ^ d := by
  obtain ⟨order,good,A,B,u,v,F,j,rfl,rfl,init,fin,grow,tests⟩ := read
  refine YMAnchor.transport hh init fin ⟨fun p => (1/2:ℝ)^(j p) * (1+F), fun _ _ => 0,?_,?_,?_⟩
  · have pow := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)
    simpa only [Function.comp_def, zero_mul] using (pow.comp grow).mul_const (1+F)
  · exact fun _ _ => tendsto_const_nhds
  · filter_upwards [tests] with i hi
    filter_upwards [hi] with N hN
    simpa only [add_zero] using reduce hN

variable {X W P : Type*} [TopologicalSpace X] [MeasurableSpace X] [MeasurableSpace P]
    (μ : Measure X) [Measure.IsOpenPosMeasure μ]
    {H : X → Type*} [∀ x, NormedAddCommGroup (H x)] [∀ x, InnerProductSpace ℂ (H x)]
    [∀ x, CompleteSpace (H x)]

structure Inputs (S : ∀ x, H x →L[ℂ] H x) (h R : ℝ) (v : ∀ x, H x) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  normInt : Integrable (fun x => ‖v x‖^2) μ
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  momentInt : ∀ j : ℕ, Integrable (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re) μ
  anchor : ∃ C : ℝ, ∀ j : ℕ, Readings h R (2^j) C
     (∫ x, (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re ∂μ)

omit [Measure.IsOpenPosMeasure μ] [∀ x, CompleteSpace (H x)] in
theorem words {h R : ℝ} (hh : 0 < h) {S : ∀ x, H x →L[ℂ] H x} {v : ∀ x, H x}
    (b : Inputs μ S h R v) : YMReconstruct.WordBounds μ S (YMAnchor.rate h R) v := by
  obtain ⟨C,hC⟩ := b.anchor
  exact ⟨b.normCont,b.normInt,b.momentCont,b.momentInt,C,fun j => limit hh (hC j)⟩

/-- Conditional composition. The PVM data, density, regularity, matching of
the limiting moments, initial box test and same-box readings remain inputs. -/
theorem exclusion (D : ∀ x, YMSectorPVM.Data P (H x))
    (cone : Set P) (hc : MeasurableSet cone) (pos : ∀ x, (D x).projection coneᶜ = 0)
    (energy : P → ℝ) (he : Measurable energy) (hp : ∀ p ∈ cone, 0 ≤ energy p)
    {h R : ℝ} (hh : 0 < h) (hr : 0 < R) :
    ∃ S : ∀ x, H x →L[ℂ] H x, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-h * energy p)^n ∂(D x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ word : W → ∀ x, H x,
      (∀ w, Inputs μ S h R (fun y => word w y - S y (word w y))) →
      ∀ x, Dense (Submodule.span ℂ (Set.range (fun w => word w x)) : Set (H x)) →
       0 < Real.log 2 / (16*R) ∧
         (D x).projection {p | energy p ∈ Set.Ioo 0 (Real.log 2 / (16*R))} = 0 := by
  obtain ⟨S,sp,sc,law,crit⟩ := YMContinuumGap.criterion (W:=W) μ D cone hc pos energy he hp hh
  refine ⟨S,sp,sc,law,?_⟩
  intro word tests x span
  obtain ⟨lo,hi,rate⟩ := YMAnchor.rateFacts hh hr
  rw [← rate]
  exact crit _ lo hi word (fun w => words μ hh (tests w)) x span


#print axioms words
#print axioms exclusion
#print axioms reduce
#print axioms limit
end YMSameBox
