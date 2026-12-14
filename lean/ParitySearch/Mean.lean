import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Conditioning an integer Walsh sum toward a fixed witness.
The hypotheses supply a regrouped orthogonal expansion on each allowed
domain. No algorithm for discovering the witness is assumed. -/
namespace Mean
variable {X I : Type} {f : X → ℤ} {χ : I → X → ℤ} {D : Finset X} {m : ℤ} {w : X}

def HasMean (f : X → ℤ) (D : Finset X) (m : ℤ) : Prop :=
  (∑ x ∈ D, f x) = (D.card : ℤ) * m

def slice (χ : I → X → ℤ) (w : X) (D : Finset X) (i : I) : Finset X :=
  D.filter (fun x => χ i x = χ i w)

structure Expansion (χ : I → X → ℤ) (f : X → ℤ) (D : Finset X) (m : ℤ) where
  active : Finset I
  c : I → ℤ
  sign : ∀ i ∈ active, ∀ x ∈ D, χ i x = 1 ∨ χ i x = -1
  zero : ∀ i ∈ active, ∑ x ∈ D, χ i x = 0
  orth : ∀ i ∈ active, ∀ j ∈ active, j ≠ i → ∑ x ∈ D, χ i x * χ j x = 0
  value : ∀ x ∈ D, f x = m + ∑ i ∈ active, c i * χ i x

theorem average (e : Expansion χ f D m) : HasMean f D m := by
  unfold HasMean
  rw [Finset.sum_congr rfl e.value, Finset.sum_add_distrib, Finset.sum_const,
      nsmul_eq_mul, Finset.sum_comm]
  have h : (∑ i ∈ e.active, ∑ x ∈ D, e.c i * χ i x) = 0 :=
    Finset.sum_eq_zero fun i hi => by rw [← Finset.mul_sum, e.zero i hi, mul_zero]
  rw [h, add_zero]

theorem correlation (e : Expansion χ f D m) {i : I} (hi : i ∈ e.active) :
    ∑ x ∈ D, χ i x * f x = (D.card : ℤ) * e.c i := by
  have point : ∀ x ∈ D, χ i x * f x =
      χ i x * m + ∑ j ∈ e.active, e.c j * (χ i x * χ j x) := by
    intro x hx
    rw [e.value x hx, mul_add, Finset.mul_sum]
    congr 1
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [Finset.sum_congr rfl point, Finset.sum_add_distrib, ← Finset.sum_mul,
      e.zero i hi, zero_mul, zero_add, Finset.sum_comm]
  rw [Finset.sum_eq_single_of_mem i hi]
  · have one : ∀ x ∈ D, e.c i * (χ i x * χ i x) = e.c i := by
      intro x hx
      rcases e.sign i hi x hx with h | h <;> rw [h] <;> ring
    rw [Finset.sum_congr rfl one, Finset.sum_const, nsmul_eq_mul]
  · intro j hj h
    rw [← Finset.mul_sum, e.orth i hi j hj h, mul_zero]

theorem doubled (e : Expansion χ f D m) (hw : w ∈ D) {i : I} (hi : i ∈ e.active)
    (g : X → ℤ) :
    2 * (∑ x ∈ slice χ w D i, g x) =
    (∑ x ∈ D, g x) + χ i w * (∑ x ∈ D, χ i x * g x) := by
  unfold slice
  rw [Finset.sum_filter, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x hx
  rcases e.sign i hi w hw with a | a <;> rcases e.sign i hi x hx with b | b <;>
    rw [a, b] <;> simp <;> ring

theorem conditioned (e : Expansion χ f D m) (hw : w ∈ D) {i : I} (hi : i ∈ e.active) :
    HasMean f (slice χ w D i) (m + e.c i * χ i w) := by
  have half := doubled e hw hi (fun _ => 1)
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one, e.zero i hi, mul_zero, add_zero] at half
  have eq := doubled e hw hi f
  rw [correlation e hi, show (∑ x ∈ D, f x) = (D.card : ℤ) * m from average e, ← half] at eq
  unfold HasMean
  linarith only [eq]

theorem improvement (e : Expansion χ f D m) (hw : w ∈ D) (low : m < f w) :
    ∃ i ∈ e.active, 1 ≤ e.c i * χ i w := by
  by_contra! bad
  have nonpos : ∑ i ∈ e.active, e.c i * χ i w ≤ 0 := by
    apply Finset.sum_nonpos
    intro i hi
    have := bad i hi
    omega
  have := e.value w hw
  omega

/-- Each link fixes one test to its value at w and gains at least one.
    The length is the first index. -/
inductive Walk (χ : I → X → ℤ) (f : X → ℤ) (w : X) :
    ℕ → Finset X → ℤ → Finset X → ℤ → Prop
  | done {D : Finset X} {m : ℤ} (hw : w ∈ D) (h : HasMean f D m) : Walk χ f w 0 D m D m
  | step {n : ℕ} {D E : Finset X} {m b a : ℤ} (i : I) (hw : w ∈ D) (h : HasMean f D m)
      (gain : m + 1 ≤ a) (tail : Walk χ f w n (slice χ w D i) a E b) :
      Walk χ f w (n + 1) D m E b

/-- Explicit hypotheses on which domains are allowed and how to expand on
    each. The last condition requires the expansion at a known integer mean. -/
structure Regroup (χ : I → X → ℤ) (f : X → ℤ) (w : X) (allowed : Finset X → Prop) : Prop where
  closed : ∀ D, allowed D → ∀ i, allowed (slice χ w D i)
  expand : ∀ D m, allowed D → w ∈ D → HasMean f D m → Nonempty (Expansion χ f D m)

variable {allowed : Finset X → Prop}

theorem climb (r : Regroup χ f w allowed) {goal : ℤ} (target : goal ≤ f w)
    (start : allowed D) (hw : w ∈ D) (hm : HasMean f D m)
    (k : ℕ) (budget : goal ≤ m + k) :
    ∃ n E b, n ≤ k ∧ Walk χ f w n D m E b ∧ w ∈ E ∧ HasMean f E b ∧ goal ≤ b := by
  induction k generalizing D m with
  | zero =>
    exact ⟨0,D,m,le_rfl,.done hw hm,hw,hm,by omega⟩
  | succ k ih =>
    by_cases achieved : goal ≤ m
    · exact ⟨0,D,m,Nat.zero_le _,.done hw hm,hw,hm,achieved⟩
    · obtain ⟨e⟩ := r.expand D m start hw hm
      obtain ⟨i,hi,gain⟩ := improvement e hw (by omega)
      have member : w ∈ slice χ w D i := Finset.mem_filter.mpr ⟨hw,rfl⟩
      obtain ⟨n,E,b,small,tail,he,hb,hgoal⟩ :=
        ih (r.closed D start i) member (conditioned e hw hi) (by omega)
      exact ⟨n+1,E,b,Nat.succ_le_succ small,.step i hw hm (by omega) tail,he,hb,hgoal⟩

theorem from_zero (r : Regroup χ f w allowed) (K : ℕ) (target : (K : ℤ) ≤ f w)
    (start : allowed D) (hw : w ∈ D) (hm : HasMean f D 0) :
    ∃ n E b, n ≤ K ∧ Walk χ f w n D 0 E b ∧ w ∈ E ∧ HasMean f E b ∧ (K : ℤ) ≤ b :=
  climb r target start hw hm K (by omega)

theorem point_above (ne : D.Nonempty) (hm : HasMean f D m) :
    ∃ x ∈ D, m ≤ f x := by
  by_contra! bad
  have h := Finset.sum_lt_sum_of_nonempty ne bad
  rw [Finset.sum_const, nsmul_eq_mul] at h
  exact (ne_of_lt h) hm

#print axioms average
#print axioms correlation
#print axioms doubled
#print axioms conditioned
#print axioms improvement
#print axioms climb
#print axioms from_zero
#print axioms point_above
end Mean
