import WyattTraceTrain
import WyattTraceSmear

open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem orderedTrain (r : ℝ) (hr : 0 < r) (n : ℕ) (hn : r < n) :
    (A.repeated (A.traceWord r hr) n).length = 4 ∧
    ((A.repeated (A.traceWord r hr) n).map (fun p => time p.1)).Pairwise (· < ·) := by
  have h0 : Hierarchy.timePair r 0 timeAxis = - (r/2) := leftTime r
  have h1 : Hierarchy.timePair r 1 timeAxis = r/2 := rightTime r
  have hn' : 0 < n := by exact_mod_cast hr.trans hn
  simp [hn',hr,hn,repeated,train,List.ofFn_succ,traceWord,reflected,time,h0,h1]
  grind

theorem separatedTrain (r : ℝ) (hr : 0 < r) (n : ℕ) (hn : r < n) :
    let w := A.repeated (A.traceWord r hr) n
    (WithLp.toLp 2 (fun i : Fin w.length => (w.get i).1) : Points w.length) ∈ separated w.length := by
  let w := A.repeated (A.traceWord r hr) n
  have hd : (w.map (fun p => time p.1)).Nodup :=
    (A.orderedTrain r hr n hn).2.imp (fun h => ne_of_lt h)
  change Function.Injective (fun i : Fin w.length => (w.get i).1)
  intro i j e
  have eq := congrArg time e
  have e' : (w.map (fun p => time p.1)).get ⟨i.val,by simp⟩ =
      (w.map (fun p => time p.1)).get ⟨j.val,by simp⟩ := by simpa using eq
  exact Fin.ext (congrArg Fin.val (hd.get_inj_iff.mp e'))

#print axioms orderedTrain
#print axioms separatedTrain
end WyattYM.Selection
