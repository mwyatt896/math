import WyattWordSites
import Mathlib.Data.List.OfFn

/- Arbitrary finite trains eventually have separated sites. Each unshifted
cluster needs only distinguish its sites, not their individual times. -/
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases Filter
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def mirroredSite (x : Spacetime) : Spacetime :=
  WithLp.toLp 2 fun b => if b = timeAxis then -x b else x b

theorem reflectedSeparated (w : SeparatedWord A.C) :
    ((reflected A.lattice w.val).map Prod.fst).Nodup := by
  have inv : Function.Involutive mirroredSite := by
    intro x
    ext b
    by_cases h : b = timeAxis <;> simp [mirroredSite,h]
  have h := List.nodup_reverse.mpr (w.property.map inv.injective)
  simpa only [List.map_reverse, List.map_map, Function.comp_def, mirroredSite, reflected] using h

def moveSite (i n : ℕ) (x : Spacetime) : Spacetime :=
  x + EuclideanSpace.single timeAxis ((i : ℝ) * n)

theorem moveTime (i n : ℕ) (x : Spacetime) :
    time (moveSite i n x) = time x + (i : ℝ) * n := by
  simp [moveSite,time]

theorem moveAway {i j : ℕ} (lt : i < j) (x y : Spacetime) :
    ∀ᶠ n : ℕ in atTop, moveSite i n x ≠ moveSite j n y := by
  have h : (i : ℝ) + 1 ≤ j := by exact_mod_cast lt
  filter_upwards [tendsto_natCast_atTop_atTop.eventually
    (eventually_gt_atTop (time x - time y))] with n hn
  intro e
  have he := congrArg time e
  rw [moveTime,moveTime] at he
  have hn' : time x - time y < n := hn
  linarith [mul_le_mul_of_nonneg_right h (Nat.cast_nonneg (α:=ℝ) n)]

theorem clustersDisjoint {i j : ℕ} (lt : i < j) (x y : List Spacetime) :
    ∀ᶠ n : ℕ in atTop, List.Disjoint (x.map (moveSite i n)) (y.map (moveSite j n)) := by
  have h : ∀ᶠ n : ℕ in atTop, ∀ u : Fin x.length, ∀ v : Fin y.length,
      moveSite i n (x.get u) ≠ moveSite j n (y.get v) :=
    eventually_all.mpr fun u => eventually_all.mpr fun v => moveAway lt _ _
  filter_upwards [h] with n hn
  intro z hz hw
  obtain ⟨a,ha,ea⟩ := List.mem_map.mp hz
  obtain ⟨b,hb,eb⟩ := List.mem_map.mp hw
  obtain ⟨u,rfl⟩ := List.mem_iff_get.mp ha
  obtain ⟨v,rfl⟩ := List.mem_iff_get.mp hb
  exact hn u v (ea.trans eb.symm)

theorem movingClusters {k : ℕ} (L : Fin k → List Spacetime) (h : ∀ i, (L i).Nodup) :
    ∀ᶠ n : ℕ in atTop, (List.ofFn (fun i : Fin k => (L i).map (moveSite i.val n))).flatten.Nodup := by
  have disj : ∀ᶠ n : ℕ in atTop, ∀ i j : Fin k, i < j →
      List.Disjoint ((L i).map (moveSite i.val n)) ((L j).map (moveSite j.val n)) := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun j => ?_
    by_cases lt : i < j
    · exact (clustersDisjoint lt (L i) (L j)).mono fun _ he _ => he
    · exact Eventually.of_forall fun _ he => (lt he).elim
  filter_upwards [disj] with n hn
  rw [List.nodup_flatten,List.forall_mem_ofFn_iff,List.pairwise_ofFn]
  refine ⟨fun i => (h i).map ?_,fun i j => hn i j⟩
  intro x y hxy
  exact add_right_cancel hxy

theorem trainSeparated {k : ℕ} (w : Fin k → SeparatedWord A.C) (a : Fin k → Bool) :
    ∀ᶠ n : ℕ in atTop, ((train A.lattice w a n).map Prod.fst).Nodup := by
  let L := fun j : Fin k =>
    (if a j then reflected A.lattice (w j).val else (w j).val).map Prod.fst
  have h : ∀ j, (L j).Nodup := by
    intro j
    unfold L
    split
    · exact A.reflectedSeparated (w j)
    · exact (w j).property
  filter_upwards [movingClusters L h] with n hn
  simpa only [train,List.map_flatten,List.map_ofFn,Function.comp_def,List.map_map,L,moveSite]
    using hn

#print axioms reflectedSeparated
#print axioms moveTime
#print axioms moveAway
#print axioms clustersDisjoint
#print axioms movingClusters
#print axioms trainSeparated
end WyattYM.Selection
