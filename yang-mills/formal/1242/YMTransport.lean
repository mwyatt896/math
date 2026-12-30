import YMSpinMap
import YMProduct
import Mathlib.Topology.Instances.Matrix
open YMRotations YMSpin MeasureTheory
noncomputable section
namespace YMTransport
abbrev SU := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)
def lift (x : Q) : SU := ⟨spin x, special x⟩

theorem onto : Function.Surjective lift := by
  intro A
  obtain ⟨q,hq⟩ := YMSpinMap.onto A.val A.property.2
    (Matrix.inv_eq_left_inv A.property.1.1).symm
  exact ⟨q, Subtype.ext hq⟩

def equiv : Q ≃* SU where
  toEquiv := Equiv.ofBijective lift ⟨fun _ _ h => YMSpinMap.inj (congrArg Subtype.val h), onto⟩
  map_mul' x y := Subtype.ext (YMSpinMap.mul x y)

theorem cont : Continuous lift := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  have mk (a b : Q → ℝ) (ha : Continuous a) (hb : Continuous b) :
      Continuous (fun x => (⟨a x, b x⟩ : ℂ)) := by
    have e : (fun x => (⟨a x, b x⟩ : ℂ)) = fun x => (a x : ℂ) + (b x : ℂ)*Complex.I := by
      funext x
      exact (Complex.re_add_im ⟨a x,b x⟩).symm
    rw [e]
    exact (Complex.continuous_ofReal.comp ha).add
      ((Complex.continuous_ofReal.comp hb).mul continuous_const)
  fin_cases i <;> fin_cases j <;> simp [spin]
  · exact mk _ _ (continuous_coord 0) (continuous_coord 1)
  · exact mk _ _ (continuous_coord 2) (continuous_coord 3)
  · exact mk _ _ (continuous_coord 2).neg (continuous_coord 3)
  · exact mk _ _ (continuous_coord 0) (continuous_coord 1).neg

local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
local instance : CompactSpace SU := onto.compactSpace cont
local instance : IsTopologicalGroup SU where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.star
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : MeasurableSpace SU := borel SU
local instance : BorelSpace SU := ⟨rfl⟩

def iso : Q ≃ₜ* SU where
  toMulEquiv := equiv
  continuous_toFun := cont
  continuous_invFun := (Continuous.homeoOfEquivCompactToT2 (f := equiv.toEquiv) cont).continuous_invFun

theorem transport : MeasurePreserving lift (YMHaar.normalized Q) (YMHaar.normalized SU) :=
  MonoidHom.measurePreserving (f := equiv.toMonoidHom)
    cont onto (by rw [measure_univ, measure_univ])

#print axioms onto
#print axioms equiv
#print axioms cont
#print axioms iso
#print axioms transport
end YMTransport
