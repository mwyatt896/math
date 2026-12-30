import YMSwap
import YMProduct

/-! Pull the frozen-pair estimate back to the full Wilson law.
Haar preservation follows from a surjective homomorphism resampling both
links on a product of the full group and the fresh pair. -/
open MeasureTheory Function
noncomputable section
namespace YMSwap

theorem param {U V : Type} [TopologicalSpace U] [CompactSpace U] [FirstCountableTopology U]
    [TopologicalSpace V] [CompactSpace V] [MeasurableSpace V] [BorelSpace V]
    (ν : Measure V) [IsFiniteMeasure ν] (f : U × V → ℝ) (hf : Continuous f) :
    Continuous (fun u => ∫ v, f (u,v) ∂ν) := by
  obtain ⟨C,hC⟩ := (isCompact_univ (X := U × V)).exists_bound_of_continuousOn hf.continuousOn
  refine continuous_of_dominated (F := fun u v => f (u,v)) (bound := fun _ => C)
    (fun u => ?_) (fun u => ae_of_all ν (fun v => hC (u,v) (Set.mem_univ _)))
    (integrable_const C) (ae_of_all ν (fun v => ?_))
  · exact (hf.comp (continuous_const.prodMk continuous_id)).aestronglyMeasurable
  · exact hf.comp (continuous_id.prodMk continuous_const)

variable {E X : Type} [DecidableEq E] [Fintype E] [Group X] [TopologicalSpace X]
    [IsTopologicalGroup X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    [SecondCountableTopology X]
abbrev Config (E X : Type) := E → X
abbrev Source (E X : Type) := Config E X × (X × X)

def put (i j : E) (z : Source E X) := update (update z.1 i z.2.1) j z.2.2
def frozen (i j : E) (f : Config E X → ℝ) (u : Config E X) (v : X × X) := f (put i j (u,v))

omit [Fintype E] [Group X] [IsTopologicalGroup X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X] in
theorem putCont (i j : E) : Continuous (put (X := X) i j) := by
  apply continuous_pi
  intro e
  unfold put
  by_cases he : e = j
  · subst e; simp only [update_self]; fun_prop
  simp only [update_of_ne he]
  by_cases hi : e = i
  · subst e; simp only [update_self]; fun_prop
  simp only [update_of_ne hi]
  fun_prop

omit [Fintype E] [TopologicalSpace X] [IsTopologicalGroup X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X] in
theorem putMul (i j : E) (u v : Source E X) :
    put i j (u*v) = put i j u * put i j v := by
  funext e
  unfold put
  by_cases he : e = j
  · subst e; simp only [Pi.mul_apply, update_self]; rfl
  simp only [Pi.mul_apply, update_of_ne he]
  by_cases hi : e = i
  · subst e; simp only [update_self]; rfl
  simp only [update_of_ne hi]
  rfl

abbrev H (X : Type) [Group X] [TopologicalSpace X] [IsTopologicalGroup X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] := YMHaar.normalized X

theorem putHaar (i j : E) :
    MeasurePreserving (put (X := X) i j) ((H (Config E X)).prod (two (H X))) (H (Config E X)) := by
  let φ : Source E X →* Config E X := MonoidHom.mk' (put i j) (putMul i j)
  have hs : Surjective φ := by
    intro u
    refine ⟨(u,(u i,u j)), ?_⟩
    change update (update u i (u i)) j (u j) = u
    simp only [update_eq_self]
  exact MonoidHom.measurePreserving (f := φ) (putCont i j) hs (by rw [measure_univ, measure_univ])

def partition (i j : E) (S : Config E X → ℝ) (u : Config E X) :=
  ∫ v, Real.exp (frozen i j S u v) ∂two (H X)

theorem partitionCont (i j : E) (S : Config E X → ℝ) (hs : Continuous S) :
    Continuous (partition i j S) :=
  param _ (fun z => Real.exp (S (put i j z))) (hs.comp (putCont i j)).rexp

omit [Fintype E] [Group X] [IsTopologicalGroup X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X] in
theorem frozenCont (i j : E) (f : Config E X → ℝ) (hf : Continuous f) (u : Config E X) :
    Continuous (frozen i j f u) :=
  (hf.comp (putCont i j)).comp (continuous_const.prodMk continuous_id)

omit [Fintype E] in
theorem partitionPos (i j : E) (S : Config E X → ℝ) (hs : Continuous S) (u : Config E X) :
    0 < partition i j S u := YMWeight.partition_pos _ _ (frozenCont i j S hs u)

def localEnergy (i j : E) (S f : Config E X → ℝ) (u : Config E X) :=
  ∫ v, frozen i j f u v ^ 2 * Real.exp (frozen i j S u v) ∂two (H X)

theorem energyCont (i j : E) (S f : Config E X → ℝ) (hs : Continuous S) (hf : Continuous f) :
    Continuous (localEnergy i j S f) :=
  param _ (fun z => f (put i j z) ^ 2 * Real.exp (S (put i j z)))
    (((hf.comp (putCont i j)).pow 2).mul (hs.comp (putCont i j)).rexp)

theorem energy (i j : E) (S f : Config E X → ℝ) (hs : Continuous S) (hf : Continuous f) :
    (∫ u, localEnergy i j S f u ∂H (Config E X)) =
    ∫ u, f u ^ 2 * Real.exp (S u) ∂H (Config E X) := by
  let F := fun u => f u ^ 2 * Real.exp (S u)
  have hF : Continuous F := (hf.pow 2).mul hs.rexp
  have hp := putHaar (X := X) i j
  have hmap := integral_map (μ := (H (Config E X)).prod (two (H X))) hp.measurable.aemeasurable hF.aestronglyMeasurable
  rw [hp.map_eq] at hmap
  have hI : Integrable (fun z => F (put i j z)) ((H (Config E X)).prod (two (H X))) :=
    (hF.comp (putCont i j)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [integral_prod _ hI] at hmap
  exact hmap.symm

def localCost (i j : E) (S r s : Config E X → ℝ) (u : Config E X) :=
  partition i j S u * (∫ z, symm (density (H X) (frozen i j S u)) z *
    curl (frozen i j r u - frozen i j s u) z ^ 2 ∂two (two (H X)))

set_option maxHeartbeats 1000000 in
theorem costCont (i j : E) (S r s : Config E X → ℝ)
    (hs : Continuous S) (hr : Continuous r) (ht : Continuous s) :
    Continuous (localCost i j S r s) := by
  let p := fun z : Source E X => Real.exp (S (put i j z)) / partition i j S z.1
  let h := fun z : Source E X => r (put i j z) - s (put i j z)
  have hp : Continuous p := (hs.comp (putCont i j)).rexp.div
    ((partitionCont i j S hs).comp continuous_fst) (fun z => (partitionPos i j S hs z.1).ne')
  have hh : Continuous h := (hr.comp (putCont i j)).sub (ht.comp (putCont i j))
  refine (partitionCont i j S hs).mul (param _ (fun z : Config E X × Quad X =>
    symm (fun x => p (z.1,x)) z.2 * curl (fun x => h (z.1,x)) z.2 ^ 2) ?_)
  unfold symm pair curl diag first second cross
  fun_prop

omit [Fintype E] in
theorem localBound (i j : E) (S r s : Config E X → ℝ)
    (hs : Continuous S) (hr : Continuous r) (ht : Continuous s) (u : Config E X) :
    localCost i j S r s u ≤ 16 * (localEnergy i j S r u + localEnergy i j S s u) := by
  have hp := partitionPos i j S hs u
  have hh := pairEnergy (H X) _ _ _ (frozenCont i j S hs u)
    (frozenCont i j r hr u) (frozenCont i j s ht u)
  rw [YMLaw.integral_law _ _ (frozenCont i j S hs u) (fun v => frozen i j r u v ^ 2),
      YMLaw.integral_law _ _ (frozenCont i j S hs u) (fun v => frozen i j s u v ^ 2)] at hh
  unfold localCost
  refine (mul_le_mul_of_nonneg_left hh hp.le).trans_eq ?_
  change partition i j S u * (16 * (localEnergy i j S r u / partition i j S u +
    localEnergy i j S s u / partition i j S u)) = _
  field_simp

def penalty (i j : E) (S r s : Config E X → ℝ) :=
  (∫ u, localCost i j S r s u ∂H (Config E X)) / ∫ u, Real.exp (S u) ∂H (Config E X)

theorem globalBound (i j : E) (S r s : Config E X → ℝ)
    (hs : Continuous S) (hr : Continuous r) (ht : Continuous s) :
    penalty i j S r s ≤ 16 * ((∫ u, r u ^ 2 ∂YMMeasure.law (H (Config E X)) S) +
      (∫ u, s u ^ 2 ∂YMMeasure.law (H (Config E X)) S)) := by
  let ν := H (Config E X)
  have hi {f : Config E X → ℝ} (hf : Continuous f) : Integrable f ν :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have ir := hi (energyCont i j S r hs hr)
  have it := hi (energyCont i j S s hs ht)
  have ii : Integrable (fun u => 16 * (localEnergy i j S r u + localEnergy i j S s u)) ν :=
    (ir.add it).const_mul _
  have h := integral_mono (hi (costCont i j S r s hs hr ht)) ii (localBound i j S r s hs hr ht)
  unfold ν at *
  rw [integral_const_mul, integral_add ir it, energy i j S r hs hr, energy i j S s hs ht] at h
  rw [YMLaw.integral_law _ _ hs (fun u => r u ^ 2), YMLaw.integral_law _ _ hs (fun u => s u ^ 2)]
  refine (div_le_div_of_nonneg_right h (YMWeight.partition_pos (H (Config E X)) S hs).le).trans_eq ?_
  ring

#print axioms param
#print axioms putCont
#print axioms putMul
#print axioms putHaar
#print axioms partitionCont
#print axioms frozenCont
#print axioms partitionPos
#print axioms energyCont
#print axioms energy
#print axioms costCont
#print axioms localBound
#print axioms globalBound
end YMSwap
end
