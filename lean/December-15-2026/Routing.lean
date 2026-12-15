import Std

/-!
# Binary routing with an optional review cap

The nonnegative rational weights `u` and `v` may already include continuation
factors. The first branch is uncapped. The second receives probability `q`
at most `ρ`. All arithmetic is exact.

This file verifies a single optimization step and its composition on a
three-leaf tree. Leaf weights are supplied as inputs. The general induction
over arbitrary action trees is outside the scope of this file.
-/

namespace Routing

/-- Both action weights are covered by the scaled routing probabilities. -/
def Covers (u v ρ K q : Rat) : Prop :=
  0 ≤ K ∧ 0 ≤ q ∧ q ≤ 1 ∧ q ≤ ρ ∧ u ≤ (1 - q) * K ∧ v ≤ q * K

/-- The objective for a positive cap. -/
def value (u v ρ : Rat) : Rat :=
  max (u + v) (v / ρ)

/-- Summing both requirements and applying the cap separately yield
the two necessary lower bounds on any feasible factor. -/
theorem lower_bound {u v ρ K q : Rat} (hρ : 0 < ρ)
    (h : Covers u v ρ K q) : value u v ρ ≤ K := by
  obtain ⟨hK, _, _, hq, hu, hv⟩ := h
  have htotal : u + v ≤ K := by grind
  have hreview : v / ρ ≤ K := by
    apply Rat.le_of_mul_le_mul_right _ hρ
    rw [Rat.div_mul_cancel (Rat.ne_of_gt hρ), Rat.mul_comm K ρ]
    exact Rat.le_trans hv (Rat.mul_le_mul_of_nonneg_right hq hK)
  unfold value
  grind

/-- Allocate the smallest sufficient review probability. If both weights
vanish and the factor is zero, the all-routine policy works. -/
theorem feasible {u v ρ K : Rat} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hρ : 0 < ρ) (hcap : ρ ≤ 1) (h : value u v ρ ≤ K) :
    ∃ q, Covers u v ρ K q := by
  unfold value at h
  have htotal : u + v ≤ K := by grind
  have hreview : v / ρ ≤ K := by grind
  have hK : 0 ≤ K := by grind
  by_cases hz : K = 0
  · exact ⟨0, by unfold Covers; grind⟩
  have hpos : 0 < K := by grind
  have hmass : v / K * K = v := Rat.div_mul_cancel hz
  have hnonneg : 0 ≤ v / K := by
    apply Rat.le_of_mul_le_mul_right _ hpos
    rwa [Rat.zero_mul, hmass]
  have hlimit : v / K ≤ ρ := by
    apply Rat.le_of_mul_le_mul_right _ hpos
    rw [hmass, Rat.mul_comm ρ K]
    have hmul := Rat.mul_le_mul_of_nonneg_right hreview (Rat.le_of_lt hρ)
    rwa [Rat.div_mul_cancel (Rat.ne_of_gt hρ)] at hmul
  exact ⟨v / K, hK, hnonneg, Rat.le_trans hlimit hcap, hlimit, by grind, by grind⟩

/-- Exact feasibility threshold over all rational routing policies. -/
theorem threshold {u v ρ : Rat} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hρ : 0 < ρ) (hcap : ρ ≤ 1) (K : Rat) :
    (∃ q, Covers u v ρ K q) ↔ value u v ρ ≤ K := by
  constructor
  · rintro ⟨q, h⟩
    exact lower_bound hρ h
  · exact feasible hu hv hρ hcap

/-- Two disjoint exits with unit weights require a factor of two. -/
theorem disjoint_exits (K : Rat) :
    (∃ q, Covers 1 1 1 K q) ↔ 2 ≤ K := by
  rw [threshold (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel), show value 1 1 1 = 2 by decide +kernel]

/-- A fair initial proposal followed by two disjoint exits on the review branch. -/
theorem uncapped_root (K : Rat) :
    (∃ q, Covers (1 / 2) 1 1 K q) ↔ 3 / 2 ≤ K := by
  rw [threshold (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel), show value (1 / 2) 1 1 = 3 / 2 by decide +kernel]

/-- The same initial proposal with review probability at most three fifths. -/
theorem capped_root (K : Rat) :
    (∃ q, Covers (1 / 2) 1 (3 / 5) K q) ↔ 5 / 3 ≤ K := by
  rw [threshold (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel), show value (1 / 2) 1 (3 / 5) = 5 / 3 by decide +kernel]

/-- The left action ends the path. The right action, selected with
probability `q`, leads to a second decision with probability `r` on its
own right action. The required leaf masses are `u`, `v` and `w`. -/
def TreeCovers (u v w ρ σ K q r : Rat) : Prop :=
  0 ≤ K ∧ 0 ≤ q ∧ q ≤ 1 ∧ q ≤ ρ ∧ u ≤ (1 - q) * K ∧ Covers v w σ (q * K) r

/-- Eliminate the downstream decision, then optimize at the root. -/
theorem two_stage {u v w ρ σ : Rat} (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (hρ : 0 < ρ) (hcap : ρ ≤ 1) (hσ : 0 < σ) (hsub : σ ≤ 1) (K : Rat) :
    (∃ q r, TreeCovers u v w ρ σ K q r) ↔ value u (value v w σ) ρ ≤ K := by
  have hchild : 0 ≤ value v w σ := by unfold value; grind
  rw [← threshold hu hchild hρ hcap K]
  constructor
  · rintro ⟨q, r, hK, hq, h1, h2, hleft, hright⟩
    exact ⟨q, hK, hq, h1, h2, hleft, lower_bound hσ hright⟩
  · rintro ⟨q, hK, hq, h1, h2, hleft, hright⟩
    obtain ⟨r, hr⟩ := feasible hv hw hσ hsub hright
    exact ⟨q, r, hK, hq, h1, h2, hleft, hr⟩

/-- For three leaf weights of one half, the exact root threshold under
any positive review cap is the larger of three halves and the
reciprocal of the cap. -/
theorem three_leaves {ρ : Rat} (hρ : 0 < ρ) (hcap : ρ ≤ 1) (K : Rat) :
    (∃ q r, TreeCovers (1 / 2) (1 / 2) (1 / 2) ρ 1 K q r) ↔
      max (3 / 2) (1 / ρ) ≤ K := by
  have hhalf : (0 : Rat) ≤ 1 / 2 := by decide +kernel
  rw [two_stage hhalf hhalf hhalf hρ hcap (by decide +kernel) (by decide +kernel),
    show value (1 / 2) (1 / 2) 1 = 1 by decide +kernel]
  unfold value
  rw [show (1 : Rat) / 2 + 1 = 3 / 2 by decide +kernel]

/-- Fixing the root at one half still leaves the second decision free.
Even with this freedom the exact factor is two. -/
theorem fair_root (K : Rat) :
    (∃ r, TreeCovers (1 / 2) (1 / 2) (1 / 2) 1 1 K (1 / 2) r) ↔
      2 ≤ K := by
  have hhalf : (0 : Rat) ≤ 1 / 2 := by decide +kernel
  have hvalue : value (1 / 2) (1 / 2) 1 = 1 := by decide +kernel
  constructor
  · rintro ⟨r, _, _, _, _, _, hr⟩
    have h := lower_bound (by decide +kernel) hr
    rw [hvalue] at h
    grind
  · intro h
    have hright : value (1 / 2) (1 / 2) 1 ≤ (1 / 2) * K := by rw [hvalue]; grind
    obtain ⟨r, hr⟩ := feasible hhalf hhalf (by decide +kernel) (by decide +kernel) hright
    exact ⟨r, by grind, hhalf, by decide +kernel, by decide +kernel, by grind, hr⟩

end Routing
