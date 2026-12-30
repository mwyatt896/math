import WyattColorReflection

/- Nested erasure histories for Draft 23, Appendix I.2 and I.4.
The ambient L² may be infinite dimensional. Only the span of the sites
in a single history is given a standard Gaussian. -/
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped RealInnerProductSpace
namespace WyattColor
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- x i is the prediction after erasing i+1 blocks. The starting prediction
is f. Increments along a nested chain of conditional expectations satisfy
the orthogonality law, which permits repeated observations. -/
structure History (f : E) where
  n : ℕ
  x : ℕ → E
  orth : ∀ i ≤ n, ∀ j ≤ i, ⟪x i, f-x j⟫ = 0

namespace History
variable {f : E} (h : History f)

def last := h.x h.n
def sites : Fin (h.n+1) → E := fun k => f - h.x k
def space := Submodule.span ℝ (Set.range h.sites)

instance finite : FiniteDimensional ℝ h.space :=
  Module.Finite.span_of_finite ℝ (Set.finite_range h.sites)

def path (i : ℕ) : h.space :=
  let j : Fin (h.n+1) := ⟨min i h.n,by omega⟩
  ⟨h.sites j, Submodule.subset_span (Set.mem_range_self j)⟩

theorem stepAt (i : ℕ) (hi : i ≤ h.n) : ((h.path i : h.space) : E) = f - h.x i := by
  change f - h.x (min i h.n) = _
  rw [min_eq_left hi]

/-- Gaussian width after translation and reversal of the prediction sites,
normalized so that the price of a two-site history is its distance. -/
def price :=
  letI : MeasurableSpace h.space := borel _
  letI : BorelSpace h.space := ⟨rfl⟩
  width h.path (h.n+1)

theorem comparison : ‖f-h.last‖ ≤ h.price ∧ h.price ≤ 2*‖f-h.last‖ := by
  letI : MeasurableSpace h.space := borel _
  letI : BorelSpace h.space := ⟨rfl⟩
  have eq : ‖h.path h.n‖ = ‖f-h.last‖ := congrArg norm (h.stepAt h.n le_rfl)
  rw [← eq]
  apply widthBound
  intro i hi j hj
  change ⟪(h.path h.n : E) - (h.path i : E), (h.path j : E)⟫ = 0
  rw [h.stepAt h.n le_rfl,h.stepAt i hi,h.stepAt j (hj.trans hi),sub_sub_sub_cancel_left,
    inner_sub_left,h.orth i hi j hj,h.orth h.n le_rfl j (hj.trans hi),sub_zero]

theorem squared : ‖f-h.last‖^2 ≤ h.price^2 ∧ h.price^2 ≤ 4*‖f-h.last‖^2 := by
  obtain ⟨a,b⟩ := h.comparison
  exact ⟨pow_le_pow_left₀ (norm_nonneg _) a _,
    (pow_le_pow_left₀ ((norm_nonneg _).trans a) b 2).trans (le_of_eq (by ring))⟩

theorem orthLast : ⟪f-h.last,h.last⟫ = 0 := by
  rw [real_inner_comm]
  exact h.orth h.n le_rfl h.n le_rfl

/-- Genuine orthogonal predictions on any nested sequence of record subspaces. -/
def ofNested (f : E) (n : ℕ) (K : ℕ → Submodule ℝ E)
    [∀ i, (K i).HasOrthogonalProjection] (nest : Antitone K) : History f where
  n := n
  x i := (K i).starProjection f
  orth := by
    intro i _ j hj
    exact Submodule.sub_starProjection_mem_orthogonal (K:=K j) f _
      (nest hj ((K i).starProjection_apply_mem f))

end History

theorem visible {f y : E} (h : History f) (hy : ⟪f-h.last,y⟫ = 0) :
    h.price ^ 2 ≤ 4*‖f-y‖^2 := by
  have p : ‖f-y‖^2 = ‖f-h.last‖^2 + ‖h.last-y‖^2 := by
    calc
      _ = ‖(f-h.last)+(h.last-y)‖^2 := by rw [sub_add_sub_cancel]
      _ = _ := by rw [norm_add_sq_real,inner_sub_right,h.orthLast,hy];ring
  rw [p]
  linarith only [h.squared.2,sq_nonneg ‖h.last-y‖]

theorem colors {ι : Type*} [Fintype ι] {f : E} (h : ι → History f) :
    (∑ c, ‖f-(h c).last‖^2) ≤ ∑ c, (h c).price^2 ∧
    (∑ c, (h c).price^2) ≤ 4*∑ c, ‖f-(h c).last‖^2 := by
  rw [Finset.mul_sum]
  exact ⟨Finset.sum_le_sum (fun c _ => (h c).squared.1),
         Finset.sum_le_sum (fun c _ => (h c).squared.2)⟩

theorem eight {f y : E} (h : Fin 8 → History f) (hy : ∀ c, ⟪f-(h c).last,y⟫ = 0) :
    (∑ c, (h c).price^2) ≤ 32*‖f-y‖^2 := by
  apply le_trans (Finset.sum_le_sum (s:=Finset.univ) (fun c _ => visible (h c) (hy c)))
  simp
  ring_nf
  exact le_rfl

#print axioms History.stepAt
#print axioms History.comparison
#print axioms History.squared
#print axioms History.orthLast
#print axioms History.ofNested
#print axioms visible
#print axioms colors
#print axioms eight
end WyattColor
