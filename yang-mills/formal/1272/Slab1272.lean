import Replica1262
open MeasureTheory YMReference YMTraceBox YMTraceBox.Minors Replica1262
noncomputable section
set_option autoImplicit false
namespace Slab1272
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (ν μ : Measure X) [IsProbabilityMeasure ν] [IsProbabilityMeasure μ]

def reweight (p : X → ℝ) (a : ℝ) (K : X × X → ℝ) (z : X × X) :=
  K z / (a * p z.1 * p z.2)

variable {p : X → ℝ} {a : ℝ} {K : X × X → ℝ}
    (cp : Continuous p) (hp : ∀ x, 0 < p x)
    (changeμ : ∀ g : X → ℝ, Continuous g → (∫ x, g x ∂μ) = ∫ x, g x * p x ^ 2 ∂ν)
    (ha : 0 < a) (hc : Continuous K)

omit [CompactSpace X] [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X] [T2Space X] in
include cp hp ha hc in
theorem cont : Continuous (reweight p a K) :=
  hc.div (by fun_prop) (fun z => (mul_pos (mul_pos ha (hp z.1)) (hp z.2)).ne')

omit [IsProbabilityMeasure ν] [IsProbabilityMeasure μ] [CompactSpace X] [BorelSpace X] [SecondCountableTopology X] [T2Space X] in
include cp hp changeμ ha hc in
theorem kernel :
    sqK μ (reweight p a K) = reweight p (a^2) (sqK ν K) := by
  funext z
  have h := cont cp hp ha hc
  change (∫ y, reweight p a K (z.1,y) * reweight p a K (z.2,y) ∂μ) =
    (∫ y, K (z.1,y) * K (z.2,y) ∂ν) / (a^2*p z.1*p z.2)
  rw [changeμ _ (by fun_prop), ← integral_div]
  apply integral_congr_ae
  filter_upwards with y
  simp only [reweight]
  have h₁ := hp z.1
  have h₂ := hp z.2
  have h₃ := hp y
  field_simp

include cp hp changeμ ha hc in
theorem second :
    (∫ z, reweight p a K z ^ 2 ∂μ.prod μ) = (∫ z, K z ^ 2 ∂ν.prod ν) / a^2 := by
  have h := cont cp hp ha hc
  rw [integral_prod (fun z => reweight p a K z ^ 2) (ic (μ.prod μ) (h.pow 2)), integral_prod (fun z => K z ^ 2) (ic (ν.prod ν) (hc.pow 2)),
      changeμ _ (YMTensor.avg μ (fun z => reweight p a K z ^ 2) (h.pow 2)), ← integral_div]
  apply integral_congr_ae
  filter_upwards with x
  rw [changeμ _ (by fun_prop), ← integral_mul_const, ← integral_div]
  apply integral_congr_ae
  filter_upwards with y
  simp only [reweight]
  have h₁ := hp x
  have h₂ := hp y
  field_simp

include cp hp changeμ ha hc in
theorem swap :
    purity μ (reweight p a K) = purity ν K / (a^2)^2 := by
  unfold purity
  rw [kernel ν μ cp hp changeμ ha hc]
  exact second ν μ cp hp changeμ (pow_pos ha 2) (sqCont ν hc)

#print axioms swap

omit [SecondCountableTopology X] [T2Space X] in
theorem posInt {g : X → ℝ} (cg : Continuous g) (hg : ∀ x, 0 < g x) :
    0 < ∫ x, g x ∂μ := by
  apply (integral_pos_iff_support_of_nonneg (fun x => (hg x).le) (ic μ cg)).mpr
  have hs : Function.support g = Set.univ := by
    ext x
    simp [Function.mem_support, (hg x).ne']
  rw [hs, measure_univ]
  exact zero_lt_one

include cp hp changeμ hc in
theorem certify {u v : ℝ}
    (first : Real.exp u = diag ν (sqK ν K))
    (next : Real.exp v = diag ν (sqK ν (sqK ν K))) :
    let F := reweight p (Real.exp (u/2)) K
    (∫ z, F z ^ 2 ∂μ.prod μ) = 1 ∧
    purity μ F = Real.exp (-(2*u-v)) ∧
    (∫ z, minor F z ^ 2 ∂(μ.prod μ).prod (μ.prod μ)) = 2 * (1 - Real.exp (-(2*u-v))) := by
  let F := reweight p (Real.exp (u/2)) K
  have h := Real.exp_pos (u/2)
  have e : Real.exp (u/2)^2 = Real.exp u := by
    rw [sq, ← Real.exp_add, add_halves]
  have d : (∫ z, K z ^ 2 ∂ν.prod ν) = Real.exp u := by
    rw [first, integral_prod (fun z => K z ^ 2) (ic (ν.prod ν) (hc.pow 2))]
    simp only [sq]
    rfl
  have norm : (∫ z, F z ^ 2 ∂μ.prod μ) = 1 := by
    unfold F
    rw [second ν μ cp hp changeμ h hc, e, d, div_self (Real.exp_pos u).ne']
  have purity_eq : purity μ F = Real.exp (-(2*u-v)) := by
    unfold F
    rw [swap ν μ cp hp changeμ h hc,e,joined ν hc, ← next,sq, ← Real.exp_add, ← Real.exp_sub]
    congr 1
    ring
  exact ⟨norm, purity_eq, (replicaIdentity μ (cont cp hp h hc) norm).trans
    (by rw [show purity μ (reweight p (Real.exp (u/2)) K) = _ from purity_eq])⟩

include cp hp changeμ hc in
theorem directional (L : Law) {n x y z : ℕ}
    (hn : L.m ≤ n) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z)
    (hk : ∀ w, 0 < K w)
    (first : Real.exp (L.Z n x y z) = diag ν (sqK ν K))
    (next : Real.exp (L.Z (n*2) x y z) = diag ν (sqK ν (sqK ν K))) :
    (L.S x y z).cost n ≤ 2 * info (μ.prod μ) (reweight p (Real.exp (L.Z n x y z/2)) K) := by
  have c := certify ν μ cp hp changeμ hc first next
  have h := Real.exp_pos (L.Z n x y z/2)
  have hf := cont cp hp h hc
  have pos : ∀ w, 0 < reweight p (Real.exp (L.Z n x y z/2)) K w :=
    fun w => div_pos (hk w) (mul_pos (mul_pos h (hp w.1)) (hp w.2))
  have b := costBound μ hf pos c.1 (posInt (μ.prod μ) hf pos)
  rw [c.2.1,Real.log_exp,neg_neg,L.cycle (n*2) x y z (by omega) hx hy hz,
    L.pair hn hx hy hz] at b
  exact b

#print axioms certify
#print axioms directional

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
    [BorelSpace Y] [SecondCountableTopology Y] [T2Space Y]
    (ρ : Measure Y) [IsProbabilityMeasure ρ]
    {S : (X × X) × Y → ℝ}

def amplitude (S : (X × X) × Y → ℝ) (z : X × X) := ∫ y, Real.exp (S (z,y)) ∂ρ

omit [SecondCountableTopology Y] [T2Space Y] [MeasurableSpace X] [BorelSpace X] in
theorem regular (hS : Continuous S) :
    Continuous (amplitude ρ S) ∧ ∀ z, 0 < amplitude ρ S z :=
  ⟨YMTensor.avg ρ _ hS.rexp, fun z => posInt ρ (by fun_prop) (fun y => Real.exp_pos (S (z,y)))⟩

omit [T2Space Y] in
theorem glue (hS : Continuous S) :
    (∫ w : (X × X) × (Y × Y), Real.exp (S (w.1,w.2.1) + S (w.1,w.2.2))
        ∂(ν.prod ν).prod (ρ.prod ρ)) = diag ν (sqK ν (amplitude ρ S)) := by
  let H := fun w : (X × X) × (Y × Y) => Real.exp (S (w.1,w.2.1) + S (w.1,w.2.2))
  have hh : Continuous H := by unfold H; fun_prop
  have e : (∫ z, amplitude ρ S z ^ 2 ∂ν.prod ν) = diag ν (sqK ν (amplitude ρ S)) := by
    rw [integral_prod (fun z => amplitude ρ S z ^ 2) (ic (ν.prod ν) ((regular ρ hS).1.pow 2))]
    simp only [sq]
    rfl
  rw [← e,integral_prod H (ic _ hh)]
  apply integral_congr_ae
  filter_upwards with z
  simp only [H, Real.exp_add, sq, amplitude]
  exact integral_prod_mul (fun y => Real.exp (S (z,y))) (fun y => Real.exp (S (z,y)))

#print axioms regular
#print axioms glue

def pairAction (S : (X × X) × Y → ℝ) (w : (X × X) × (X × (Y × Y))) :=
  S ((w.1.1,w.2.1),w.2.2.1) + S ((w.1.2,w.2.1),w.2.2.2)

omit [T2Space Y] in
theorem glueFour (hS : Continuous S) :
    let σ := ν.prod (ρ.prod ρ)
    (∫ w : (X × X) × ((X × Y × Y) × (X × Y × Y)),
      Real.exp (pairAction S (w.1,w.2.1) + pairAction S (w.1,w.2.2))
      ∂(ν.prod ν).prod (σ.prod σ)) = diag ν (sqK ν (sqK ν (amplitude ρ S))) := by
  have hP : Continuous (pairAction S) := by unfold pairAction; fun_prop
  have e : amplitude (ν.prod (ρ.prod ρ)) (pairAction S) = sqK ν (amplitude ρ S) := by
    funext z
    let H := fun y : X × Y × Y => Real.exp (pairAction S (z,y))
    have hh : Continuous H := by unfold H; fun_prop
    change (∫ y, H y ∂ν.prod (ρ.prod ρ)) = ∫ y, amplitude ρ S (z.1,y) * amplitude ρ S (z.2,y) ∂ν
    rw [integral_prod H (ic _ hh)]
    apply integral_congr_ae
    filter_upwards with y
    simp only [H, pairAction, Real.exp_add, amplitude]
    exact integral_prod_mul (fun j => Real.exp (S ((z.1,y),j))) (fun j => Real.exp (S ((z.2,y),j)))
  exact (glue ν (ν.prod (ρ.prod ρ)) hP).trans (by rw [e])

#print axioms glueFour
end Slab1272
