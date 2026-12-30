import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace YMStatic

def K (d : ℝ) (x y : Bool) : ℝ := if x = y then 1 - d / 2 else d / 2
def T (d : ℝ) (f : Bool → ℝ) (x : Bool) := K d x false * f false + K d x true * f true
def gram (f g : Bool → ℝ) := (f false * g false + f true * g true) / 2

theorem reversible (d : ℝ) (hd : 0 < d) (hu : d < 1) :
    (∀ x y, 0 < K d x y) ∧ (∀ x, K d x false + K d x true = 1) ∧
    (∀ x y, (1/2 : ℝ) * K d x y = (1/2 : ℝ) * K d y x) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y
    unfold K
    split <;> linarith
  · intro x
    cases x <;> simp [K]
  · intro x y
    simp [K, eq_comm]

theorem centered (d : ℝ) (f : Bool → ℝ) (hf : f false + f true = 0) :
    ∀ x, T d f x = (1-d) * f x := by
  have h : f true = -f false := by linarith
  intro x
  cases x <;> simp [T,K,h] <;> ring

theorem gap (d : ℝ) (f : Bool → ℝ) (hf : f false + f true = 0) :
    gram f (fun x => f x - T d f x) = d * gram f f := by
  simp [gram, centered d f hf]
  ring

def spin (x : Bool) : ℝ := if x then 1 else -1

theorem obstruction (c : ℝ) (hc : 0 < c) :
    ∃ d : ℝ, 0 < d ∧ d < 1 ∧ d < c ∧ gram spin spin = 1 ∧
      gram spin (fun x => spin x - T d spin x) = d := by
  have hs : gram spin spin = 1 := by norm_num [gram, spin]
  refine ⟨min c 1 / 2, half_pos (lt_min hc zero_lt_one), ?_, ?_, hs, ?_⟩
  · linarith [min_le_right c (1 : ℝ)]
  · linarith [min_le_left c (1 : ℝ)]
  · rw [gap _ spin (by norm_num [spin]), hs, mul_one]

#print axioms reversible
#print axioms centered
#print axioms gap
#print axioms obstruction
end YMStatic
