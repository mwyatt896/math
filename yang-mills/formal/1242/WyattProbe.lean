import WyattRun
import YMCutoffLimit
open YangMills MeasureTheory Filter
open scoped Topology
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

inductive Probe : (ℕ → ℕ → ℂ) → ℂ → Prop where
  | field {n : ℕ} (v : Fin n → A.T.Tag) (t : SeparatedTest n) :
      Probe (fun N p => A.C.smear N p (A.lift ∘ v) t)
        (∫ x, t x * A.T.correlation none v x)
  | add {X Y u v} : Probe X u → Probe Y v → Probe (fun N p => X N p + Y N p) (u+v)
  | mul (c : ℂ) {X u} : Probe X u → Probe (fun N p => c * X N p) (c*u)
  | conj {X u} : Probe X u → Probe (fun N p => star (X N p)) (star u)

theorem ordered {X u} (p : A.Probe X u) :
    ∃ row : ℕ → ℂ, (∀ᶠ i in atTop, Tendsto (fun N => X N (A.order i)) atTop (𝓝 (row (A.order i)))) ∧
      Tendsto (fun i => row (A.order i)) atTop (𝓝 u) := by
  induction p with
  | field v t =>
    obtain ⟨s,row,lim,outer⟩ := A.common v t
    exact ⟨row,s.mono fun i hi => lim _ hi,outer⟩
  | add _ _ ih ik =>
    obtain ⟨r,hr,h⟩ := ih
    obtain ⟨s,hs,k⟩ := ik
    refine ⟨fun p => r p + s p, ?_, h.add k⟩
    filter_upwards [hr,hs] with i hi hj
    exact hi.add hj
  | mul c _ ih =>
    obtain ⟨r,hr,h⟩ := ih
    exact ⟨fun p => c*r p,hr.mono fun i hi => hi.const_mul c,h.const_mul c⟩
  | conj _ ih =>
    obtain ⟨r,hr,h⟩ := ih
    exact ⟨fun p => star (r p),hr.mono fun i hi => hi.star,h.star⟩

theorem simultaneous {X Y u v} (x : A.Probe X u) (y : A.Probe Y v) :
    ∃ ok, YMCutoff.Ordered A.order ok X u ∧ YMCutoff.Ordered A.order ok Y v := by
  obtain ⟨r,hr,h⟩ := A.ordered x
  obtain ⟨s,hs,k⟩ := A.ordered y
  let ok := fun p => Tendsto (fun N => X N p) atTop (𝓝 (r p)) ∧
    Tendsto (fun N => Y N p) atTop (𝓝 (s p))
  have both : ∀ᶠ i in atTop, ok (A.order i) := hr.and hs
  exact ⟨ok,⟨both,r,fun _ h => h.1,h⟩,both,s,fun _ h => h.2,k⟩

theorem bounded {X u} (x : A.Probe X u) :
    ∀ᶠ i in atTop, ∀ᶠ N in atTop, ‖X N (A.order i)‖ ≤ ‖u‖ + 2 := by
  obtain ⟨r,hr,h⟩ := A.ordered x
  filter_upwards [hr,h.norm.eventually (gt_mem_nhds (show ‖u‖ < ‖u‖ + 1 by linarith))] with i hi hu
  filter_upwards [hi.norm.eventually
    (gt_mem_nhds (show ‖r (A.order i)‖ < ‖u‖ + 2 by linarith))] with N hN
  exact le_of_lt hN

#print axioms ordered
#print axioms simultaneous
#print axioms bounded
end WyattYM.Selection
