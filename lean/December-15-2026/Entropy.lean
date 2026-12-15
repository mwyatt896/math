import Std

/-! Certificate recovery for double flips and the second-moment estimate. -/
namespace Pivotal

variable {ι : Type} [DecidableEq ι]

abbrev Input (ι : Type) := ι → Bool

def flip (x : Input ι) (i : ι) : Input ι :=
  fun k => if k = i then !(x k) else x k

theorem undo (x : Input ι) (i : ι) : flip (flip x i) i = x := by
  funext k
  by_cases h : k = i <;> simp [flip, h]

theorem commute (x : Input ι) (i j : ι) : flip (flip x i) j = flip (flip x j) i := by
  funext k
  by_cases h : k = i <;> by_cases g : k = j <;> simp [flip, h, g] <;> grind

/-- For a DNF one may take the variables in the first satisfied term. -/
def certifies (f : Input ι → Bool) (x : Input ι) (L : List ι) : Prop :=
  ∀ y : Input ι, (∀ k ∈ L, y k = x k) → f y = true

theorem omitted (f : Input ι → Bool) (x : Input ι) (L : List ι) (j : ι)
    (h : certifies f x L) (hj : j ∉ L) : f (flip x j) = true := by
  apply h
  intro k hk
  have ne : k ≠ j := by intro e; exact hj (e ▸ hk)
  simp [flip, ne]

/-- The successful image y and two successive certificate positions recover
the failed input and the unordered pair. The two intermediate inputs succeed. -/
theorem recover (f : Input ι → Bool) (C : Input ι → List ι)
    (valid : ∀ z, f z = true → certifies f z (C z))
    (x : Input ι) (i j : ι) (hx : f x = false)
    (hi : f (flip x i) = true) (hj : f (flip x j) = true)
    (y : Input ι) (image : y = flip (flip x i) j) (hy : f y = true) :
    ∃ u v : ι, ((u = i ∧ v = j) ∨ (u = j ∧ v = i)) ∧
      u ∈ C y ∧ v ∈ C (flip y u) ∧ flip (flip y u) v = x := by
  have yi : flip y i = flip x j := by rw [image, commute x, undo]
  have yj : flip y j = flip x i := by rw [image, undo]
  have recover_one (z : Input ι) (k : ι) (hz : f z = true) (hz' : flip z k = x) :
      k ∈ C z := by
    by_cases h : k ∈ C z
    · exact h
    · have bad := omitted f z (C z) k (valid z hz) h
      rw [hz', hx] at bad
      contradiction
  by_cases h : i ∈ C y
  · refine ⟨i, j, Or.inl ⟨rfl,rfl⟩, h, ?_, by rw [yi, undo]⟩
    rw [yi]
    exact recover_one _ j hj (undo _ _)
  · have h' : j ∈ C y := by
      by_cases g : j ∈ C y
      · exact g
      · have bad : f x = true := by
          apply valid y hy
          intro k hk
          have ki : k ≠ i := by intro e; exact h (e ▸ hk)
          have kj : k ≠ j := by intro e; exact g (e ▸ hk)
          simp [image, flip, ki, kj]
        rw [hx] at bad
        contradiction
    refine ⟨j, i, Or.inr ⟨rfl,rfl⟩, h', ?_, by rw [yj, undo]⟩
    rw [yj]
    exact recover_one _ i hi (undo _ _)

/-- Unnormalized sums of sensitivities, their squares, and an ordered-pair
lower bound after charging the pairs blocked by a chosen certificate. -/
def edges (xs : List Nat) : Int := (xs.map fun (s : Nat) => (s : Int)).sum
def second (xs : List Nat) : Int := (xs.map fun (s : Nat) => (s : Int)*s).sum
def pairs (L : Int) (xs : List Nat) : Int :=
  (xs.map fun (s : Nat) => (s : Int)*((s : Int)-1) - 2*(s : Int)*(L-1)).sum

private theorem pair_identity (L : Int) (xs : List Nat) :
    second xs = pairs L xs + (2*L-1)*edges xs := by
  induction xs with
  | nil => simp [second, pairs, edges]
  | cons s xs ih =>
    simp only [second, pairs, edges, List.map_cons, List.sum_cons] at *
    grind

private theorem success (L : Int) (xs : List Nat) (width : ∀ s ∈ xs, (s : Int) ≤ L) :
    second xs ≤ L*edges xs ∧ edges xs ≤ L*xs.length := by
  induction xs with
  | nil => simp [edges, second]
  | cons s xs ih =>
    have hs := width s (by simp)
    have hmul := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ (s : Int) by omega)
    have ⟨h1,h2⟩ := ih (fun t ht => width t (by simp [ht]))
    simp only [second, edges, List.map_cons, List.sum_cons, List.length_cons,
               Int.natCast_add, Int.natCast_one] at *
    grind

/-- Assuming edge balance and the aggregate pair charge, derive the constant
five before normalization. The lists include one entry for each input. -/
theorem second_moment (L : Int) (good bad : List Nat) (hL : 1 ≤ L)
    (width : ∀ s ∈ good, (s : Int) ≤ L) (balance : edges bad = edges good)
    (charge : pairs L bad ≤ 2*L*L*good.length) :
    second good + second bad ≤ 5*L*L*good.length := by
  have ⟨hs, he⟩ := success L good width
  have h1 := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ L by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left he (show 0 ≤ 2*L-1 by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ L by omega) (show 0 ≤ (good.length : Int) by omega)
  rw [pair_identity L bad, balance]
  grind

end Pivotal
