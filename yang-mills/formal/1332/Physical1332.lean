import Physical1320
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Reconstruction MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def star1332 (w : A.Word) : A.Word :=
  w.reverse.map (fun r => (A.T.theory.adjointLabel r.1,conjugateTest r.2))

def shift1332 (t : Spacetime) (w : A.Word) : A.Word :=
  w.map (fun r => (r.1,A.T.theory.poincare.onTests
    (A.T.theory.poincare.pureTranslation t) r.2))

theorem adjoint1332 (w u : A.Word) (x : A.T.Character) :
    ⟪A.word w x,A.word u x⟫_ℂ = ⟪A.word [] x,A.word (A.star1332 w ++ u) x⟫_ℂ := by
  induction w generalizing u with
  | nil => rfl
  | cons r w ih =>
    unfold word
    simp only [FieldSystem.vector]
    rw [(A.sectorAxioms x).w1.adjoint,
      (A.sectors.source x).commonAdjoint]
    simpa only [word,star1332,List.reverse_cons,List.map_append,List.map_singleton,
      List.append_assoc,List.singleton_append,FieldSystem.vector] using
      ih ((A.T.theory.adjointLabel r.1,conjugateTest r.2)::u)

theorem translate1332 (w : A.Word) (x : A.T.Character) (t : Spacetime) :
    (A.sectors.phaseTheory x).2.translations.operator t (A.word w x) =
    A.word (A.shift1332 t w) x := by
  let V := (A.sectors.phaseTheory x).2
  have eq (f : TestFunction) :
      V.poincare.onTests (V.poincare.pureTranslation t) f =
        A.T.theory.poincare.onTests (A.T.theory.poincare.pureTranslation t) f := by
    ext y
    rw [V.poincare.pullback,A.T.theory.poincare.pullback,
      (V.poincare.translationCoordinates t).1,(V.poincare.translationCoordinates t).2,
      (A.T.theory.poincare.translationCoordinates t).1,(A.T.theory.poincare.translationCoordinates t).2]
  rw [← V.translationCompatibility]
  induction w with
  | nil => exact (A.sectorAxioms x).w2.vacuumInvariant _
  | cons r w ih =>
    unfold word shift1332 at *
    rw [FieldSystem.vector,(A.sectorAxioms x).w2.fieldCovariance,
      (A.sectors.source x).translations,eq,List.map_cons,FieldSystem.vector]
    congr 2
    exact Subtype.ext ih

theorem boundary1332 (w : A.Word) (t : Spacetime) :
    let u := A.star1332 w ++ A.shift1332 t w
    ∃ f : JointTest u.length, ∀ x : A.T.Character,
      (A.sectors.source x).surface u.length (fun i => (u.get i).1) f =
        charFun ((A.measure x).diagonal (A.word w x)) t := by
  intro u
  let labels := fun i => (u.get i).1
  let tests := fun i => (u.get i).2
  obtain ⟨f,hf,_⟩ := (A.sectors.source A.T.selected).tensor _ labels tests
  refine ⟨f,fun x => ?_⟩
  obtain ⟨p,hp,e⟩ := (A.sectors.source x).tensor _ labels tests
  have ep : f = p := by ext y; exact (hf y).trans (hp y).symm
  rw [ep,e,(A.sectorAxioms x).w0.spectralRepresentation,A.translate1332,
    A.adjoint1332]
  unfold FieldSystem.vacuumExpectation
  have id : List.ofFn (fun i => (labels i,tests i)) = u := List.ofFn_get u
  rw [id]
  rfl

theorem charCont1332 (w : A.Word) (t : Spacetime) :
    Continuous (fun x => charFun ((A.measure x).diagonal (A.word w x)) t) := by
  obtain ⟨f,h⟩ := A.boundary1332 w t
  exact (A.sectors.characterContinuity _ _ f).congr h

theorem normCont1332 (w : A.Word) : Continuous (fun x => ‖A.word w x‖^2) := by
  apply (Complex.continuous_re.comp (A.charCont1332 w 0)).congr
  intro x
  simp only [Function.comp_apply]
  rw [(A.sectorAxioms x).w0.spectralRepresentation,
    (A.sectors.phaseTheory x).2.translations.identity,ContinuousLinearMap.id_apply]
  exact (norm_sq_eq_re_inner (𝕜:=ℂ) _).symm

#print axioms charCont1332
#print axioms normCont1332
#print axioms adjoint1332
#print axioms translate1332
#print axioms boundary1332
end WyattYM.Selection
