import Std

/-! The elementary matrix swaps for one ordinary letter of either sign.
The matrices have integer entries. Nonnegativity is proved for each factor. -/
namespace SignedSwap

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int

def mul (X Y : Mat) : Mat :=
  ⟨X.a * Y.a + X.b * Y.c, X.a * Y.b + X.b * Y.d,
   X.c * Y.a + X.d * Y.c, X.c * Y.b + X.d * Y.d⟩

def nonneg (X : Mat) : Prop := 0 ≤ X.a ∧ 0 ≤ X.b ∧ 0 ≤ X.c ∧ 0 ≤ X.d

def A (m x : Int) : Mat := ⟨x-1, m+1-x, x, m-x⟩
def B (p k : Int) : Mat := A p k
def C (h l : Int) : Mat := ⟨1+l, h-1-l, l, h-l⟩

/-- Both products and an exact witness for p y ≡ −x modulo m + 1. -/
theorem swap (p h k l : Int) :
    mul (B p k) (C h l) = A (p*h) (k+p*l) ∧
    mul (C h l) (B p k) = A (p*h) (h*k-l) ∧
    p*(h*k-l) + (k+p*l) = k*(p*h+1) := by
  simp [mul, A, B, C]
  grind

/-- Every admissible input label has a nonnegative swap. The output label
is also admissible, including the possible zero diagonal endpoints. -/
theorem every_label (p h x : Int) (hp : 1 < p) (hx : 1 ≤ x) (hx' : x ≤ p*h) :
    ∃ (U V : Mat) (y : Int), nonneg U ∧ nonneg V ∧ 1 ≤ y ∧ y ≤ p*h ∧
       mul U V = A (p*h) x ∧ mul V U = A (p*h) y ∧ (p*h+1) ∣ p*y+x := by
  let k := (x-1) % p + 1
  let l := (x-1) / p
  have hk : 1 ≤ k ∧ k ≤ p := by
    have := Int.emod_nonneg (x-1) (show p ≠ 0 by omega)
    have := Int.emod_lt_of_pos (x-1) (show 0 < p by omega)
    unfold k
    omega
  have hl : 0 ≤ l ∧ l < h :=
    ⟨Int.ediv_nonneg (by omega) (by omega),
      Int.ediv_lt_of_lt_mul (by omega) (by rw [Int.mul_comm h p]; omega)⟩
  have rep : k + p*l = x := by
    have := Int.emod_add_mul_ediv (x-1) p
    unfold k l
    omega
  have hy := Int.mul_le_mul_of_nonneg_left hk.1 (show 0 ≤ h by omega)
  have hy' := Int.mul_le_mul_of_nonneg_left hk.2 (show 0 ≤ h by omega)
  rw [Int.mul_one] at hy
  rw [Int.mul_comm h p] at hy'
  obtain ⟨bc, cb, eq⟩ := swap p h k l
  rw [rep] at bc eq
  refine ⟨B p k, C h l, h*k-l, ?_, ?_, by omega, by omega, bc, cb, k, ?_⟩
  · simp [nonneg, B, A]; omega
  · simp [nonneg, C]; omega
  · rw [eq, Int.mul_comm k]

/-- In the positive case the normal form itself is C. -/
theorem positive_swap (p h k l : Int) :
    mul (C p k) (C h l) = C (p*h) (k+p*l) ∧
    mul (C h l) (C p k) = C (p*h) (h*k+l) ∧
    p*(h*k+l) - (k+p*l) = k*(p*h-1) := by
  simp [mul, C]
  grind

theorem every_positive_label (p h x : Int)
    (hp : 1 < p) (hx : 0 < x) (hx' : x < p*h-1) :
    ∃ (U V : Mat) (y : Int), nonneg U ∧ nonneg V ∧ 0 < y ∧ y < p*h-1 ∧
       mul U V = C (p*h) x ∧ mul V U = C (p*h) y ∧ (p*h-1) ∣ p*y-x := by
  let k := x % p
  let l := x / p
  have hk : 0 ≤ k ∧ k < p :=
    ⟨Int.emod_nonneg x (by omega), Int.emod_lt_of_pos x (by omega)⟩
  have hl : 0 ≤ l ∧ l < h :=
    ⟨Int.ediv_nonneg (by omega) (by omega),
      Int.ediv_lt_of_lt_mul (by omega) (by rw [Int.mul_comm h p]; omega)⟩
  have rep : k + p*l = x := Int.emod_add_mul_ediv x p
  have hpos : 0 ≤ h := by omega
  have lo : 0 < h*k+l := by
    by_cases h0 : k = 0
    · have hl0 : l ≠ 0 := by intro e; rw [e, Int.mul_zero] at rep; omega
      rw [h0, Int.mul_zero]
      omega
    · have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) hpos
      rw [Int.mul_one] at this
      omega
  have up : h*k+l < p*h-1 := by
    by_cases last : k = p-1
    · have lt : l ≠ h-1 := by
        intro e
        rw [e, last, Int.mul_sub, Int.mul_one] at rep
        omega
      rw [last, Int.mul_sub, Int.mul_one, Int.mul_comm h p]
      omega
    · have := Int.mul_le_mul_of_nonneg_left (show k ≤ p-2 by omega) hpos
      rw [Int.mul_sub, Int.mul_comm h p] at this
      omega
  obtain ⟨bc, cb, eq⟩ := positive_swap p h k l
  rw [rep] at bc eq
  refine ⟨C p k, C h l, h*k+l, ?_, ?_, lo, up, bc, cb, k, ?_⟩
  · simp [nonneg, C]; omega
  · simp [nonneg, C]; omega
  · rw [eq, Int.mul_comm k]

end SignedSwap
