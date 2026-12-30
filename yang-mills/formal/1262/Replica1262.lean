import Purity1254
import YMTraceBoxMinor
open MeasureTheory YMReference YMTraceBox YMTraceBox.Minors
noncomputable section
set_option autoImplicit false
namespace Replica1262
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

def purity (f : X × X → ℝ) := ∫ z, sqK μ f z ^ 2 ∂μ.prod μ

theorem affinity {f : X × X → ℝ} (hf : Continuous f) :
    (∫ z, f z ∂μ.prod μ)^4 ≤ purity μ f := by
  let g := fun y => ∫ x, f (x,y) ∂μ
  have cg : Continuous g := YMTensor.avg μ (fun z : X × X => f z.swap) (hf.comp continuous_swap)
  let W := fun z : (X × X) × X => f (z.1.1,z.2)*f (z.1.2,z.2)
  have hw : Continuous W := by unfold W; fun_prop
  have prod : (∫ z, sqK μ f z ∂μ.prod μ) = ∫ y, (g y)^2 ∂μ := by
    have swap := (integral_prod W (ic ((μ.prod μ).prod μ) hw)).symm.trans (integral_prod_symm W (ic ((μ.prod μ).prod μ) hw))
    change (∫ z, ∫ y, W (z,y) ∂μ ∂μ.prod μ) = _
    rw [swap]
    apply integral_congr_ae
    filter_upwards with y
    unfold g W
    rw [integral_prod_mul (fun x => f (x,y)) (fun x => f (x,y)),sq]
  rw [integral_prod_symm f (ic (μ.prod μ) hf),show (4:ℕ) = 2*2 by decide,pow_mul]
  have h := continuousSecond (μ.prod μ) (sqK μ f) (sqCont μ hf)
  rw [prod] at h
  exact (pow_le_pow_left₀ (sq_nonneg _) (continuousSecond μ g cg) 2).trans h

def info (f : X → ℝ) := ∫ x, f x ^ 2 * Real.log (f x ^ 2) ∂μ

omit [SecondCountableTopology X] [T2Space X] in
theorem relative {f : X → ℝ} (hf : Continuous f) (pos : ∀ x, 0 < f x)
    (norm : (∫ x, f x ^ 2 ∂μ) = 1) (ha : 0 < ∫ x, f x ∂μ) :
    -2 * Real.log (∫ x, f x ∂μ) ≤ info μ f := by
  let a := ∫ x, f x ∂μ
  have hp : 0 < a := ha
  have point (x : X) : -2*Real.log a*f x^2 ≤ f x^2*Real.log (f x^2) + 2*(f x/a - f x^2) := by
    have hx := pos x
    have l := Real.log_le_sub_one_of_pos (by positivity : 0 < (a*f x)⁻¹)
    rw [Real.log_inv,Real.log_mul hp.ne' hx.ne'] at l
    have mul := mul_le_mul_of_nonneg_right l (sq_nonneg (f x))
    rw [sub_mul,one_mul,show (a*f x)⁻¹ * f x^2 = f x/a by field_simp] at mul
    rw [Real.log_pow]
    push_cast
    linarith
  have r := ic μ ((hf.pow 2).mul ((hf.pow 2).log (fun x => (pow_pos (pos x) 2).ne')))
  have m := integral_mono ((ic μ (hf.pow 2)).const_mul (-2*Real.log a))
    (r.add ((((ic μ hf).div_const a).sub (ic μ (hf.pow 2))).const_mul 2)) point
  erw [integral_const_mul,integral_add r ((((ic μ hf).div_const a).sub (ic μ (hf.pow 2))).const_mul 2),
    integral_const_mul,integral_sub ((ic μ hf).div_const a) (ic μ (hf.pow 2)),integral_div,norm,
    show (∫ x, f x ∂μ) / a = 1 from div_self hp.ne'] at m
  unfold info
  change -2*Real.log a ≤ _
  simpa only [Pi.mul_apply, Pi.pow_apply,mul_one,sub_self,mul_zero,add_zero] using m

#print axioms affinity
#print axioms relative
end Replica1262

namespace Replica1262
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

theorem costBound {f : X × X → ℝ} (hf : Continuous f) (pos : ∀ x, 0 < f x)
    (norm : (∫ x, f x ^ 2 ∂μ.prod μ) = 1) (ha : 0 < ∫ x, f x ∂μ.prod μ) :
    -Real.log (purity μ f) ≤ 2 * info (μ.prod μ) f := by
  have h := relative _ hf pos norm ha
  have a := Real.log_le_log (pow_pos ha 4) (affinity μ hf)
  rw [Real.log_pow] at a
  push_cast at a
  linarith

structure Test (s : Spectrum) (n : ℕ) (bound : ℝ) where
  X : Type
  [top : TopologicalSpace X]
  [compact : CompactSpace X]
  [meas : MeasurableSpace X]
  [borel : BorelSpace X]
  [count : SecondCountableTopology X]
  [sep : T2Space X]
  μ : Measure X
  [prob : IsProbabilityMeasure μ]
  f : X × X → ℝ
  cont : Continuous f
  pos : ∀ x, 0 < f x
  norm : (∫ x, f x^2 ∂μ.prod μ) = 1
  affinity_pos : 0 < ∫ x, f x ∂μ.prod μ
  swap : Real.exp (-s.cost n) = purity μ f
  small : info (μ.prod μ) f ≤ bound

theorem seed {s : Spectrum} {n : ℕ} {b : ℝ} (h : Test s n b) : s.cost n ≤ 2*b := by
  obtain ⟨X, μ, f, hf, pos, norm, ha, swap, small⟩ := h
  have h := costBound μ hf pos norm ha
  rw [← swap,Real.log_exp] at h
  linarith

#print axioms costBound
#print axioms seed
end Replica1262

namespace WyattYM.Selection
open YangMills Filter Topology
variable {g : GaugeGroup} (A : Selection g)

structure EntropicInput (R : ℕ+) where
  law : ℕ → ℕ → Law
  available : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
    let p := A.order i
    let n := (R * A.C.denominator N).val
    (law N p).m ≤ n ∧ 0 < n ∧
    Nonempty (Replica1262.Test ((law N p).S (n*2) (n*2) (n*2)) n (1/144)) ∧
    (∀ s : ℕ+, (law N p).m ≤ s.val →
      (law N p).Z s.val s.val s.val s.val = A.pressure N p s)

def entropyBoxes {R : ℕ+} (h : A.EntropicInput R) : A.Boxes (16*R) :=
  A.relaxedBoxes (R:=R) {
    law := h.law
    available := by
      filter_upwards [h.available] with i hi
      filter_upwards [hi] with N hN
      obtain ⟨m,pos,⟨test⟩,eq⟩ := hN
      exact ⟨m,pos,(Replica1262.seed test).trans (by norm_num),eq⟩ }

#print axioms entropyBoxes
end WyattYM.Selection

namespace Replica1262
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

theorem joined {f : X × X → ℝ} (hf : Continuous f) :
    purity μ f = diag μ (sqK μ (sqK μ f)) := by
  unfold purity
  rw [integral_prod (fun z => sqK μ f z ^ 2) (ic (μ.prod μ) ((sqCont μ hf).pow 2))]
  simp only [sq]
  rfl

theorem replicaIdentity {f : X × X → ℝ} (hf : Continuous f)
    (norm : (∫ z, f z ^ 2 ∂μ.prod μ) = 1) :
    (∫ z, minor f z ^ 2 ∂(μ.prod μ).prod (μ.prod μ)) = 2 * (1 - purity μ f) := by
  have e : diag μ (sqK μ f) = 1 := by
    rw [integral_prod (fun z => f z ^ 2) (ic (μ.prod μ) (hf.pow 2))] at norm
    simp only [sq] at norm
    exact norm
  have m : (∫ z, minor f z ^ 2 ∂(μ.prod μ).prod (μ.prod μ)) =
      diag (μ.prod μ) (sqK (μ.prod μ) (minor f)) := by
    rw [integral_prod (fun z => minor f z ^ 2) (ic ((μ.prod μ).prod (μ.prod μ)) ((minorCont hf).pow 2))]
    simp only [sq]
    rfl
  rw [m,squareMinor μ hf,joined μ hf]
  change (∫ x, 2 * minor (sqK μ f) (x,x) ∂μ.prod μ) = _
  rw [integral_const_mul]
  change 2 * diag (μ.prod μ) (minor (sqK μ f)) = _
  rw [diagMinor μ (sqCont μ hf) (sqSym μ f),e,one_pow]

#print axioms joined
#print axioms replicaIdentity
end Replica1262
