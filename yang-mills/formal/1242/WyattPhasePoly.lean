import WyattWordSites
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.Algebra.Group.Submonoid.Membership

/- Phase train observables generate a uniformly dense algebra.
The induction theorem only needs actual products and their finite
complex linear combinations. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases
open scoped Pointwise
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def sig (w : SeparatedWord A.C) : C(A.T.Character, ℂ) :=
  ⟨fun χ => signature A.T χ w, A.signatureCont w⟩

def polys : StarSubalgebra ℂ C(A.T.Character, ℂ) :=
  StarAlgebra.adjoin ℂ (Set.range A.sig)

theorem sigMem (w : SeparatedWord A.C) : A.sig w ∈ A.polys :=
  StarAlgebra.subset_adjoin ℂ _ (Set.mem_range_self w)

theorem sigSeparates : A.polys.SeparatesPoints := by
  intro x y h
  have witness : ∃ w : SeparatedWord A.C, signature A.T x w ≠ signature A.T y w := by
    by_contra! all
    exact h (A.limit.phaseCorrelations.separates (funext all))
  obtain ⟨w,hw⟩ := witness
  exact ⟨_,⟨A.sig w,A.sigMem w,rfl⟩,hw⟩

theorem polyDense (f : C(A.T.Character, ℂ)) (ε : ℝ) (he : 0 < ε) :
    ∃ p ∈ A.polys, ‖p - f‖ < ε := by
  have dense := ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints
    A.polys A.sigSeparates
  have hf : f ∈ closure (A.polys : Set C(A.T.Character, ℂ)) := by
    change f ∈ A.polys.topologicalClosure
    rw [dense]
    exact trivial
  obtain ⟨p,hp,dist⟩ := Metric.mem_closure_iff.mp hf ε he
  rw [dist_comm,dist_eq_norm] at dist
  exact ⟨p,hp,dist⟩

/-- Expand every product of generators as one adjointed train, allowing
the zero-length train to supply the unit function. -/
theorem productTrain (p : C(A.T.Character, ℂ))
    (hp : p ∈ Submonoid.closure (Set.range A.sig ∪ star (Set.range A.sig))) :
    ∃ (k : ℕ) (w : Fin k → SeparatedWord A.C) (a : Fin k → Bool),
      p = ∏ j : Fin k, if a j then star (A.sig (w j)) else A.sig (w j) := by
  induction hp using Submonoid.closure_induction_left with
  | one => exact ⟨0,Fin.elim0,Fin.elim0,by simp⟩
  | mul_left x hx y _ ih =>
    obtain ⟨k,w,a,rfl⟩ := ih
    have term : ∃ (u : SeparatedWord A.C) (b : Bool),
        x = if b then star (A.sig u) else A.sig u := by
      rcases hx with ⟨u,hu⟩ | hs
      · exact ⟨u,false,hu.symm⟩
      · change star x ∈ Set.range A.sig at hs
        obtain ⟨u,hu⟩ := hs
        exact ⟨u,true,by simp [hu]⟩
    obtain ⟨u,b,hx⟩ := term
    exact ⟨k+1,Fin.cons u w,Fin.cons b a,by rw [Fin.prod_univ_succ]; simp [hx]⟩

/-- Finite linear combinations of phase train monomials account
for every element of the generated star subalgebra. -/
theorem polyInduction {P : C(A.T.Character, ℂ) → Prop}
    (mono : ∀ (k : ℕ) (w : Fin k → SeparatedWord A.C) (adjoint : Fin k → Bool),
      P (∏ j : Fin k, if adjoint j then star (A.sig (w j)) else A.sig (w j)))
    (add : ∀ f h, P f → P h → P (f+h))
    (smul : ∀ (c : ℂ) f, P f → P (c • f))
    (p : C(A.T.Character, ℂ)) (hp : p ∈ A.polys) : P p := by
  change p ∈ (StarAlgebra.adjoin ℂ (Set.range A.sig)).toSubalgebra.toSubmodule at hp
  rw [StarAlgebra.adjoin_eq_span] at hp
  refine Submodule.span_induction (p:=fun x _ => P x) ?_ ?_
    (fun x y _ _ => add x y) (fun c x _ => smul c x) hp
  · intro q hq
    obtain ⟨k,w,a,rfl⟩ := A.productTrain q hq
    exact mono k w a
  · simpa using smul 0 _ (mono 0 Fin.elim0 Fin.elim0)

#print axioms sigMem
#print axioms sigSeparates
#print axioms polyDense
#print axioms productTrain
#print axioms polyInduction
end WyattYM.Selection
