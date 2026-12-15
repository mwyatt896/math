import Std

/-! The finite weighted incidence estimate for an adaptive predictor.
Finite sums use rational weights. All three index sets may be arbitrary. -/
namespace Lookup

variable {α β : Type}

def total (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

private theorem add (xs : List α) (f g : α → Rat) :
    total xs (fun i => f i + g i) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]; grind
  | cons i xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    grind

private theorem scale (xs : List α) (c : Rat) (f : α → Rat) :
    c * total xs f = total xs (fun i => c * f i) := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [Rat.mul_add, ih]

private theorem mono (xs : List α) {f g : α → Rat} (h : ∀ i, f i ≤ g i) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons i xs ih =>
    have := h i
    simp only [total, List.map_cons, List.sum_cons] at *
    grind

private theorem exchange (xs : List α) (ys : List β) (f : α → β → Rat) :
    total xs (fun i => total ys (f i)) = total ys (fun j => total xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    simp only [total, List.map_nil, List.sum_nil]
    induction ys with
    | nil => rfl
    | cons j ys ih => simp only [List.map_cons, List.sum_cons]; grind
  | cons i xs ih =>
    have eq := add ys (f i) (fun j => total xs (fun k => f k j))
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih, eq]

variable {I J Ω : Type}

/-- Index i ranges over data positions, j over witness sets and x over masks.
H i x is the mass of x if i is hit and zero otherwise. U j x indicates that
the full mask contains j. P j is the probability of this event.
The pointwise envelope allows any order and any clipping that lowers a
prediction. Only nonzero weights require the joint estimate. In particular
a witness containing its own target can be excluded by zero weight. -/
theorem adaptive_bound (is : List I) (js : List J) (xs : List Ω)
    (Q B : Rat) (H : I → Ω → Rat) (U : J → Ω → Rat) (P : J → Rat)
    (a : I → Rat) (w : I → J → Rat) (pred : I → Ω → Rat)
    (qpos : 0 ≤ Q) (mass : ∀ i x, 0 ≤ H i x) (ev : ∀ j, 0 ≤ P j)
    (weights : ∀ i j, 0 ≤ w i j)
    (marginal : ∀ i, Q * total xs (H i) = 1)
    (joint : ∀ i j, w i j ≠ 0 → Q * total xs (fun x => H i x * U j x) ≤ P j)
    (budget : ∀ j, total is (fun i => w i j) ≤ B)
    (envelope : ∀ i x, pred i x ≤ a i + total js (fun j => w i j * U j x)) :
    Q * total xs (fun x => total is (fun i => H i x * pred i x)) ≤
      total is a + B * total js P := by
  have row (i : I) :
      Q * total xs (fun x => H i x * pred i x) ≤
        a i + total js (fun j => P j * w i j) := by
    have h (x : Ω) : H i x * pred i x ≤ a i * H i x +
        total js (fun j => w i j * (H i x * U j x)) := by
      have step := Rat.mul_le_mul_of_nonneg_left (envelope i x) (mass i x)
      rw [Rat.mul_add, Rat.mul_comm (H i x) (a i), scale] at step
      apply Rat.le_trans step
      have comp : total js (fun j => H i x * (w i j * U j x)) ≤
          total js (fun j => w i j * (H i x * U j x)) := by
        apply mono
        intro j
        grind
      grind
    apply Rat.le_trans (Rat.mul_le_mul_of_nonneg_left (mono xs h) qpos)
    rw [add, Rat.mul_add, ← scale, exchange xs js (fun x j => w i j * (H i x * U j x))]
    have base : Q * (a i * total xs (H i)) = a i := by
      rw [← Rat.mul_assoc, Rat.mul_comm Q, Rat.mul_assoc, marginal i, Rat.mul_one]
    rw [base, scale]
    have charges : total js (fun j => Q * total xs (fun x => w i j * (H i x * U j x))) ≤
        total js (fun j => P j * w i j) := by
      apply mono
      intro j
      rw [← scale, ← Rat.mul_assoc, Rat.mul_comm Q, Rat.mul_assoc, Rat.mul_comm (P j)]
      by_cases hw : w i j = 0
      · rw [hw, Rat.zero_mul, Rat.zero_mul]
        exact Rat.le_refl
      · exact Rat.mul_le_mul_of_nonneg_left (joint i j hw) (weights i j)
    grind
  rw [exchange xs is (fun x i => H i x * pred i x), scale]
  apply Rat.le_trans (mono is row)
  rw [add, exchange is js (fun i j => P j * w i j), scale]
  have cols : total js (fun j => total is (fun i => P j * w i j)) ≤
      total js (fun j => B * P j) := by
    apply mono
    intro j
    rw [← scale, Rat.mul_comm B]
    exact Rat.mul_le_mul_of_nonneg_left (budget j) (ev j)
  grind

end Lookup
