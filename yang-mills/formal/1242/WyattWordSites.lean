import WyattRun
import Mathlib.Data.List.Nodup

open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases Filter
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem wordSeparated (w : SeparatedWord A.C) :
    (WithLp.toLp 2 (fun i : Fin w.val.length => (w.val.get i).1) : Points w.val.length)
      ∈ separated w.val.length := by
  change Function.Injective (fun i : Fin w.val.length => (w.val.get i).1)
  intro i j e
  have h : (w.val.map Prod.fst).get ⟨i.val,by simp⟩ =
      (w.val.map Prod.fst).get ⟨j.val,by simp⟩ := by simpa using e
  have hv := congrArg Fin.val (w.property.get_inj_iff.mp h)
  exact Fin.ext hv

theorem signatureCont (w : SeparatedWord A.C) :
    Continuous (fun i => signature A.T i w) :=
  A.limit.reconstruction.characterContinuity _ _ (A.wordSeparated w)

#print axioms wordSeparated
#print axioms signatureCont
end WyattYM.Selection
