import YMOrbit
import YMLaw
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-! §1107. Weighted integration by parts and the mixed Hessian identity on a
compact group. Use the product of the link groups as G and put a rotation in
one coordinate at a time. Mixed partials are specified explicitly. -/
open MeasureTheory
noncomputable section
namespace YMStripIBP

variable {G : Type} [Group G] [TopologicalSpace G]

structure Along (r : ℝ → G) (u du : G → ℝ) : Prop where
  value : Continuous u
  slope : Continuous du
  diff : ∀ x t, HasDerivAt (fun s => u (r s * x)) (du (r t * x)) t

variable {r : ℝ → G} {f df g dg : G → ℝ}

theorem Along.mul (hf : Along r f df) (hg : Along r g dg) :
    Along r (fun x => f x * g x) (fun x => df x * g x + f x * dg x) :=
  ⟨hf.value.mul hg.value, (hf.slope.mul hg.value).add (hf.value.mul hg.slope),
   fun x t => (hf.diff x t).mul (hg.diff x t)⟩

theorem Along.negSub (hf : Along r f df) (hg : Along r g dg) :
    Along r (fun x => -f x - g x) (fun x => -df x - dg x) :=
  ⟨hf.value.neg.sub hg.value, hf.slope.neg.sub hg.slope,
   fun x t => (hf.diff x t).neg.sub (hg.diff x t)⟩

theorem Along.exp (hf : Along r f df) :
    Along r (fun x => Real.exp (f x)) (fun x => Real.exp (f x) * df x) :=
  ⟨hf.value.rexp, hf.value.rexp.mul hf.slope, fun x t => (hf.diff x t).exp⟩

variable [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

/-- The logarithmic density is S. The generator in one direction is
D*D = −D² − (DS)D with respect to this probability measure. -/
theorem ibp (cr : Continuous r) (origin : r 0 = 1)
    {S dS : G → ℝ} (hs : Along r S dS) (hf : Along r f df) (hg : Along r g dg) :
    (∫ x, (-df x - dS x * f x) * g x ∂(YMMeasure.law (YMHaar.normalized G) S)) =
      ∫ x, f x * dg x ∂(YMMeasure.law (YMHaar.normalized G) S) := by
  let u := fun x => f x * g x * Real.exp (S x)
  let du := fun x => (df x * g x + f x * dg x) * Real.exp (S x) +
    f x * g x * (Real.exp (S x) * dS x)
  have h : Along r u du := (hf.mul hg).mul hs.exp
  have zero : (∫ x, du x ∂(YMHaar.normalized G)) = 0 := by
    have v := YMOrbit.compactDiff (YMHaar.normalized G)
      (fun t x => u (r t * x)) (fun t x => du (r t * x))
      (fun t => h.value.comp (continuous_const.mul continuous_id))
      (h.slope.comp ((cr.comp continuous_fst).mul continuous_snd))
      (fun t x => h.diff x t) _ (fun t => YMQuaternion.translated (r t) u h.value)
    simpa only [origin, one_mul] using v
  have ic (p : G → ℝ) (hp : Continuous p) : Integrable p (YMHaar.normalized G) :=
    hp.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [YMLaw.integral_law _ _ hs.value, YMLaw.integral_law _ _ hs.value]
  apply congrArg (fun z => z / _)
  apply sub_eq_zero.mp
  rw [← integral_sub
    (ic (fun x => (-df x - dS x*f x)*g x*Real.exp (S x)) (((hf.slope.neg.sub (hs.slope.mul hf.value)).mul hg.value).mul hs.value.rexp))
    (ic (fun x => f x*dg x*Real.exp (S x)) ((hf.value.mul hg.slope).mul hs.value.rexp))]
  have id (x) : (-df x - dS x*f x)*g x*Real.exp (S x) - f x*dg x*Real.exp (S x) = -du x := by
    unfold du
    ring
  simp_rw [id]
  rw [integral_neg, zero, neg_zero]

/-- The two derivatives of u commute in different link directions when
expressed by the common inputs M and N. No integration by parts is assumed. -/
theorem cross {s : ℝ → G} (cr : Continuous r) (cs : Continuous s)
    (hr : r 0 = 1) (hs : s 0 = 1)
    {S Si Sj Sij Ui Uj Uii Ujj M N : G → ℝ}
    (ri : Along r S Si) (sj : Along s S Sj) (rij : Along r Sj Sij)
    (ii : Along r Ui Uii) (ij : Along r Uj M) (ji : Along s Ui M)
    (ijj : Along r Ujj N) (jij : Along s M N) :
    (∫ x, (-Uii x - Si x * Ui x) * (-Ujj x - Sj x * Uj x)
      ∂(YMMeasure.law (YMHaar.normalized G) S)) =
    (∫ x, (M x)^2 ∂(YMMeasure.law (YMHaar.normalized G) S)) -
    (∫ x, Sij x * Ui x * Uj x ∂(YMMeasure.law (YMHaar.normalized G) S)) := by
  let ν := YMMeasure.law (YMHaar.normalized G) S
  letI : IsProbabilityMeasure ν := YMMeasure.probability _ S ri.value
  have ic (p : G → ℝ) (hp : Continuous p) : Integrable p ν :=
    hp.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have h1 := ibp cr hr ri ii (ijj.negSub (rij.mul ij))
  have h2 := ibp cs hs sj jij ji
  rw [h1]
  simp only [pow_two]
  rw [← h2]
  rw [← integral_sub (ic (fun x => (-N x - Sj x * M x) * Ui x) ((jij.slope.neg.sub (sj.slope.mul jij.value)).mul ii.value))
    (ic (fun x => Sij x * Ui x * Uj x) ((rij.slope.mul ii.value).mul ij.value))]
  apply integral_congr_ae
  filter_upwards with x
  ring

#print axioms Along.mul
#print axioms Along.negSub
#print axioms Along.exp
#print axioms ibp
#print axioms cross
end YMStripIBP
