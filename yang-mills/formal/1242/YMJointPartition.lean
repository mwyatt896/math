import YMJointSplit
import YMWitness18Remote

/-! Block decomposition by geometric separation in the finite Wilson law. -/
open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

theorem absent (S T : Square E) (j : E) (own : j ∈ edges S) (other : j ∉ edges T)
    (alone : ∀ k, j ∈ YMColumn.faces a b c d k → Disjoint (YMColumn.faces a b c d k) (edges T)) :
    entry a b c d β S T = 0 := by
  have blindT (U : E → Q) (u : Q) :
      test a b c d β T (update U j u) = test a b c d β T U := by
    have hn := other
    simp only [edges,mem_insert,mem_singleton,not_or] at hn
    have hz : trace T (update U j u) = trace T U := by
      simp only [trace, YMProbeGauge.probe, update_of_ne (Ne.symm hn.1),
        update_of_ne (Ne.symm hn.2.1), update_of_ne (Ne.symm hn.2.2.1),
        update_of_ne (Ne.symm hn.2.2.2)]
    have hd : score a b c d β (update U j u) - outside a b c d β T (update U j u) =
        score a b c d β U - outside a b c d β T U := by
      rw [diff, diff]
      congr 1
      refine sum_congr rfl fun k hk => ?_
      have hnk : j ∉ YMColumn.faces a b c d k := fun hj => (mem_filter.mp hk).2 (alone k hj)
      simp only [YMColumn.faces,mem_insert,mem_singleton,not_or] at hnk
      simp only [YMProbeGauge.probe,update_of_ne (Ne.symm hnk.1),
        update_of_ne (Ne.symm hnk.2.1), update_of_ne (Ne.symm hnk.2.2.1),
        update_of_ne (Ne.symm hnk.2.2.2)]
    rw [test, test, hz, show outside a b c d β T (update U j u) - score a b c d β (update U j u) =
      outside a b c d β T U - score a b c d β U by linarith]
  simp only [entry, v, div_mul_div_comm, integral_div,
    orthogonal a b c d β S j own _ blindT, zero_div]

variable {I C : Type} [Fintype I] [Fintype C] [DecidableEq C]

theorem maskedPSD (S : I → Square E) (color : I → C) (x : I → ℝ) :
    0 ≤ ∑ i, ∑ j, x i * x j * (if color i = color j then small a b c d β (S i) (S j) else 0) := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let B := fun i j => small a b c d β (S i) (S j)
  let X := fun (l : C) (i : I) => if color i = l then x i else 0
  have psd (l : C) : 0 ≤ ∑ i, ∑ j, X l i * X l j * B i j :=
    YMGram.psd (μ a b c d β) (fun i => w a b c d β (S i))
      (fun i => w_cont a b c d β (S i)) (X l)
  refine le_trans (sum_nonneg (s := (univ : Finset C)) fun l _ => psd l) ?_
  rw [sum_comm (f := fun l i => ∑ j, X l i * X l j * B i j)]
  refine sum_le_sum fun i _ => ?_
  rw [sum_comm (f := fun l j => X l i * X l j * B i j)]
  refine sum_le_sum fun j _ => ?_
  rw [sum_eq_single (color i)]
  · by_cases h : color i = color j
    · simp [X,B,h]
    · simp [X,h, Ne.symm h]
  · intro l _ hl
    simp [X, Ne.symm hl]
  · simp

theorem partitionLower (S : I → Square E) (color : I → C)
    (far : ∀ i j, color i ≠ color j → entry a b c d β (S i) (S j) = 0)
    (near : ∀ i j, i ≠ j → color i = color j → ∃ k p, Private a b c d (S i) (S j) k p)
    (x : I → ℝ) :
    (1 - tanh |β| ^ 2) * (∑ i, x i ^ 2) ≤
    ∫ U, (∑ i, x i * v a b c d β (S i) U)^2 ∂μ a b c d β := by
  classical
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let A := fun i j => entry a b c d β (S i) (S j)
  let B := fun i j => if color i = color j then small a b c d β (S i) (S j) else 0
  have psd : 0 ≤ ∑ i, ∑ j, x i * x j * B i j := maskedPSD a b c d β S color x
  rw [← YMGram.quadratic (μ a b c d β) (fun i => v a b c d β (S i))
    (fun i => v_cont a b c d β (S i)) x]
  change _ ≤ ∑ i, ∑ j, x i * x j * A i j
  refine le_trans (le_add_of_nonneg_right psd) ?_
  rw [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  have hm (j : I) : (if i = j then (1 - tanh |β| ^ 2) * x i ^ 2 else 0) +
      x i * x j * B i j ≤ x i * x j * A i j := by
    by_cases h : i = j
    · subst j
      simp only [if_true, A, B, diagonal]
      linarith [mul_le_mul_of_nonneg_left (smallDiag a b c d β (S i)) (sq_nonneg (x i))]
    · by_cases hi : color i = color j
      · obtain ⟨k,p,hk⟩ := near i j h hi
        obtain ⟨r,q,hr⟩ := near j i (Ne.symm h) hi.symm
        have ha : A i j = B i j := by
          simp only [A, B, hi, if_true]
          exact equalOff a b c d β (S i) (S j) k r p q hk hr
        simp [h,ha]
      · simp [h,A,B,hi,far i j hi]
  simpa only [sum_add_distrib, sum_ite_eq, mem_univ, if_true] using
    sum_le_sum (s := (univ : Finset I)) (fun j _ => hm j)

#print axioms absent
#print axioms maskedPSD
#print axioms partitionLower
end YMJointWilson

namespace YMJointWilson
open YMWitness18 YMFlip
set_option maxHeartbeats 7000000
set_option maxRecDepth 10000

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

def label (i : Link) : Bool × Option Link :=
  (backward i, if i.2 = 0 then some i else none)

def color (i : I) : Bool × Option I :=
  (backward i.val, if i.val.2 = 0 then some i else none)

theorem colorLabel (i k : I) : color i = color k ↔ label i.val = label k.val := by
  by_cases hi : i.val.2 = 0 <;> by_cases hk : k.val.2 = 0 <;>
    simp only [color,label,hi,hk,if_pos,if_false,Prod.mk.injEq,Option.some.injEq,Subtype.ext_iff,
      reduceCtorEq]

def pairCheck (i k : Link) : Bool :=
  (label i == label k || (common i k).isEmpty) &&
    (i == k || label i != label k || (outer i).any (outer k).contains)

theorem tested : ∀ i ∈ neighbors, neighbors.all (pairCheck i) = true := by
  decide +kernel

theorem colorTable : ∀ i ∈ neighbors, ∀ k ∈ neighbors,
    (label i ≠ label k → common i k = []) ∧
    (i ≠ k → label i = label k → (outer i).any (outer k).contains = true) := by
  intro i hi k hk
  have h := List.all_eq_true.mp (tested _ hi) k hk
  simp only [pairCheck, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.isEmpty_iff,
    bne_iff_ne] at h
  exact ⟨fun hn => h.1.resolve_left hn, fun hn he =>
    h.2.resolve_left (fun hor => hor.elim hn (fun hne => hne he))⟩

variable {L P : Type} [DecidableEq L] [Fintype P] [Fintype L]
variable (e : E ↪ L) (A B C D : P → L) (β : ℝ)

theorem separated18 (reg : Regular e A B C D) (i k : I) (h : color i ≠ color k) :
    entry A B C D β (embedded e i) (embedded e k) = 0 := by
  have he := (colorTable i.val (List.mem_toFinset.mp i.property)
    k.val (List.mem_toFinset.mp k.property)).1 (fun hh => h ((colorLabel i k).mpr hh))
  have hd : Disjoint (edges (embedded e i)) (edges (embedded e k)) := by
    apply Finset.disjoint_left.mpr
    intro x hi hk
    obtain ⟨y,rfl,hm⟩ := edgeSource e x i hi
    have hz : y.val ∈ common i.val k.val :=
      List.mem_filter.mpr ⟨hm,List.contains_iff_mem.mpr ((edgeBoundary e y k).mp hk)⟩
    simp [he] at hz
  obtain ⟨j,hj,hs⟩ := remote e A B C D reg i k hd
  exact absent A B C D β _ _ j hj (Finset.disjoint_left.mp hd hj) hs

theorem lower18 (reg : Regular e A B C D) (x : I → ℝ) :
    (1 - tanh |β| ^ 2) * (∑ i, x i ^ 2) ≤
    ∫ U, (∑ i, x i * v A B C D β (embedded e i) U)^2 ∂μ A B C D β := by
  classical
  apply partitionLower A B C D β (embedded e) color (separated18 e A B C D β reg) _ x
  intro i k hi h
  have he := (colorTable i.val (List.mem_toFinset.mp i.property)
    k.val (List.mem_toFinset.mp k.property)).2 (fun hh => hi (Subtype.ext hh)) ((colorLabel i k).mp h)
  obtain ⟨j,hj,hk⟩ := List.any_eq_true.mp he
  have hm : j ∈ supports := List.mem_flatMap.mpr ⟨i.val,List.mem_toFinset.mp i.property,hj⟩
  exact localPrivate e A B C D reg ⟨j,List.mem_toFinset.mpr hm⟩ i k hj
    (List.contains_iff_mem.mp hk) hi

#print axioms colorLabel
#print axioms tested
#print axioms colorTable
#print axioms separated18
#print axioms lower18
end YMJointWilson
