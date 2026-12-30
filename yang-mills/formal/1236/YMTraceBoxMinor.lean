import YMReference
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! A second proof of a doubling certificate uses paired copies of the
transfer kernel and avoids choosing any eigenbasis. -/
open MeasureTheory YMReference
noncomputable section
namespace YMTraceBox.Minors
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

def alt (f g : X → ℝ) (p : X × X) := f p.1 * g p.2 - g p.1 * f p.2
def bil (f g : X → ℝ) := ∫ z, f z * g z ∂μ

omit [CompactSpace X] [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X]
    [T2Space X] in
theorem altCont {f g : X → ℝ} (hf : Continuous f) (hg : Continuous g) :
    Continuous (alt f g) := by unfold alt; fun_prop

omit [T2Space X] in
theorem altPair {f g h k : X → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hh : Continuous h) (hk : Continuous k) :
    bil (μ.prod μ) (alt f g) (alt h k) =
      2 * (bil μ f h * bil μ g k - bil μ g h * bil μ f k) := by
  let box := fun (a b c d : X → ℝ) (z : X × X) => (a z.1 * b z.1) * (c z.2 * d z.2)
  have ctr {a b c d : X → ℝ} (ha : Continuous a) (hb : Continuous b)
      (hc : Continuous c) (hd : Continuous d) : Integrable (box a b c d) (μ.prod μ) :=
    ic _ (((ha.mul hb).comp continuous_fst).mul ((hc.mul hd).comp continuous_snd))
  have fac (a b c d : X → ℝ) :
      (∫ z, box a b c d z ∂μ.prod μ) = bil μ a b * bil μ c d :=
    integral_prod_mul (fun x => a x*b x) (fun y => c y*d y)
  have e (z : X × X) : alt f g z * alt h k z =
      (box f h g k z - box g h f k z) + (box g k f h z - box f k g h z) := by
    unfold box alt; ring
  unfold bil at *
  simp_rw [e]
  erw [integral_add ((ctr hf hh hg hk).sub (ctr hg hh hf hk))
    ((ctr hg hk hf hh).sub (ctr hf hk hg hh)), integral_sub (ctr hf hh hg hk) (ctr hg hh hf hk),
    integral_sub (ctr hg hk hf hh) (ctr hf hk hg hh)]
  simp_rw [fac]
  ring

def sqK (K : X × X → ℝ) (x : X × X) := bil μ (fun z => K (x.1,z)) (fun z => K (x.2,z))
def diag (K : X × X → ℝ) := ∫ x, K (x,x) ∂μ
def minor (K : X × X → ℝ) (p : (X × X) × (X × X)) :=
  K (p.1.1,p.2.1) * K (p.1.2,p.2.2) - K (p.1.2,p.2.1) * K (p.1.1,p.2.2)

theorem sqCont {K : X × X → ℝ} (hc : Continuous K) : Continuous (sqK μ K) :=
  YMTensor.avg μ (fun p : (X × X) × X => K (p.1.1,p.2) * K (p.1.2,p.2)) (by fun_prop)

omit [CompactSpace X] [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X]
    [T2Space X] in
theorem minorCont {K : X × X → ℝ} (hc : Continuous K) : Continuous (minor K) := by
  unfold minor; fun_prop

omit [TopologicalSpace X] [CompactSpace X] [BorelSpace X] [SecondCountableTopology X]
    [T2Space X] [IsProbabilityMeasure μ] in
theorem sqSym (K : X × X → ℝ) (x y : X) : sqK μ K (x,y) = sqK μ K (y,x) := by
  simp [sqK, bil, mul_comm]

omit [T2Space X] in
theorem squareMinor {K : X × X → ℝ} (hc : Continuous K) :
    sqK (μ.prod μ) (minor K) = fun p => 2 * minor (sqK μ K) p := by
  have row (x : X) : Continuous (fun y => K (x,y)) := hc.comp (continuous_const.prodMk continuous_id)
  funext p
  exact altPair μ (row p.1.1) (row p.1.2) (row p.2.1) (row p.2.2)

omit [T2Space X] in
theorem diagMinor {K : X × X → ℝ} (hc : Continuous K) (sym : ∀ x y, K (x,y) = K (y,x)) :
    diag (μ.prod μ) (minor K) = (diag μ K)^2 - diag μ (sqK μ K) := by
  have row : Continuous (fun x => K (x,x)) := hc.comp (continuous_id.prodMk continuous_id)
  have e (z : X × X) : minor K (z,z) =
      K (z.1,z.1) * K (z.2,z.2) - K z * K z := by
    change _ - K (z.2,z.1) * K (z.1,z.2) = _
    rw [sym z.2 z.1]
  unfold diag
  simp_rw [e]
  erw [integral_sub (ic _ ((row.comp continuous_fst).mul (row.comp continuous_snd)))
    (ic _ (hc.mul hc)), integral_prod_mul (fun x => K (x,x)) (fun x => K (x,x)),
    integral_prod (fun z => K z * K z) (ic _ (hc.mul hc)), sq]
  rfl

omit [T2Space X] in
theorem first {K : X × X → ℝ} (hc : Continuous K) (x : X × X) :
    0 ≤ minor (sqK μ K) (x,x) := by
  have e := congrFun (squareMinor μ hc) (x,x)
  have p : 0 ≤ sqK (μ.prod μ) (minor K) (x,x) :=
    integral_nonneg (fun _ => mul_self_nonneg _)
  change _ = 2 * minor (sqK μ K) (x,x) at e
  linarith

theorem traceBound {K : X × X → ℝ} (hc : Continuous K) :
    diag μ (sqK μ (sqK μ K)) ≤ (diag μ (sqK μ K))^2 := by
  rw [← sub_nonneg, ← diagMinor μ (sqCont μ hc) (sqSym μ K)]
  exact integral_nonneg (first μ hc)

theorem minorDoubled {K : X × X → ℝ} (hc : Continuous K) :
    2 * ((diag μ (sqK μ (sqK μ K)))^2 - diag μ (sqK μ (sqK μ (sqK μ K)))) ≤
      ((diag μ (sqK μ K))^2 - diag μ (sqK μ (sqK μ K)))^2 := by
  let T := sqK μ K
  let D := sqK μ T
  let M := minor K
  let ν := μ.prod μ
  have e1 : diag ν (sqK ν M) = 2 * diag ν (minor T) := by
    rw [show sqK ν M = fun p => 2 * minor T p from squareMinor μ hc]
    unfold diag
    rw [integral_const_mul]
  have he : sqK ν (sqK ν M) = fun p => 8 * minor D p := by
    rw [show sqK ν M = fun p => 2 * minor T p from squareMinor μ hc]
    funext p
    have hh := congrFun (squareMinor μ (sqCont μ hc)) p
    change sqK ν (minor T) p = 2 * minor D p at hh
    have q : sqK ν (fun p => 2 * minor T p) p = 4 * sqK ν (minor T) p := by
      unfold sqK bil
      rw [← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with z
      ring
    linarith
  have e2 : diag ν (sqK ν (sqK ν M)) = 8 * diag ν (minor D) := by
    rw [he]
    unfold diag
    rw [integral_const_mul]
  have h : diag ν (sqK ν (sqK ν M)) ≤ (diag ν (sqK ν M))^2 :=
    traceBound ν (minorCont hc)
  rw [e1,e2] at h
  rw [← diagMinor μ (sqCont μ (sqCont μ hc)) (sqSym μ T), ← diagMinor μ (sqCont μ hc) (sqSym μ K)]
  change 2 * diag ν (minor D) ≤ (diag ν (minor T))^2
  linarith only [h]

#print axioms altCont
#print axioms altPair
#print axioms sqCont
#print axioms minorCont
#print axioms sqSym
#print axioms squareMinor
#print axioms diagMinor
#print axioms first
#print axioms traceBound
#print axioms minorDoubled
end YMTraceBox.Minors

