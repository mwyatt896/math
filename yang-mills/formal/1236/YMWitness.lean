import YMFlip
import YMMoment
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List.Basic
open YMFlip YMMoment
namespace YMWitness
theorem joint (m : Int → ℕ → ℝ) (ha : Valid 2.682 (m 6)) (hb : Valid 1.788 (m 4)) :
    let response := (neighbors.map fun e =>
      |m (score (fun _ => 1) e) 1 / 2 - m (score flip e) 1 / 2|).sum
    1.20119 < response ∧ response < 1.20120 := by
  intro response
  have h := obstruction _ _ ha hb
  have he : response = 9 * (m 6 1 - m 4 1) := by
    have aux (l : List Link) (hl : ∀ e ∈ l, e ∈ neighbors) :
        (l.map fun e => |m (score (fun _ => 1) e) 1 / 2 - m (score flip e) 1 / 2|).sum =
        (l.length : ℝ) * (m 6 1 / 2 - m 4 1 / 2) := by
      induction l with
      | nil => simp
      | cons a l ih =>
        obtain ⟨h1,h2⟩ := coefficients a (hl a (by simp))
        rw [List.map_cons, List.sum_cons, h1, h2, abs_of_pos (by linarith : 0 < m 6 1 / 2 - m 4 1 / 2),
          ih (fun e h' => hl e (List.mem_cons_of_mem _ h')), List.length_cons, Nat.cast_add, Nat.cast_one]
        ring
    unfold response
    rw [aux neighbors (fun _ h' => h'), geometry.2.1]
    norm_num
    ring
  rw [he]
  exact h
#print axioms joint
end YMWitness
