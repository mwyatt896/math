import YMRange
import YMBochner
import YMPatch
namespace YMAssembly
open scoped RealInnerProductSpace
open Finset
variable {H I P : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [Fintype I] [DecidableEq I] [Fintype P]
theorem gap (Q : I → H →ₗ[ℝ] H) (L : H →ₗ[ℝ] H)
    (total : ∀ x, L x = ∑ i, Q i x)
    (symm : ∀ i, (Q i).IsSymmetric)
    (idem : ∀ i x, Q i (Q i x) = Q i x) (w : P → I → ℝ) (a : P → I → I → ℝ)
    (k δ : ℝ) (hd : 0 ≤ δ) (small : δ*k < 1)
    (cover : ∀ i, ∑ p, w p i ≤ k)
    (pairs : ∀ f i j, i ≠ j → (∑ p, a p i j) * ⟪Q i f,Q j f⟫ ≤ ⟪Q i f,Q j f⟫)
    (patch : ∀ f p, -δ * (∑ i, w p i * ‖Q i f‖^2) ≤
      ∑ i, ∑ j ∈ univ.erase i, a p i j * ⟪Q i f,Q j f⟫)
    (x : H) (hx : x ∈ LinearMap.range L) :
    (1-δ*k)*‖x‖^2 ≤ ∑ i, ‖Q i x‖^2 := by
  have energy (f : H) : ⟪L f,f⟫ = ∑ i, ‖Q i f‖^2 := by
    rw [total, sum_inner]
    apply sum_congr rfl
    intro i _
    rw [← real_inner_self_eq_norm_sq, symm i f (Q i f), idem, symm i f f]
  have sl : L.IsSymmetric := by
    intro f g
    rw [total, total, sum_inner, inner_sum]
    exact sum_congr rfl (fun i _ => symm i f g)
  rw [← energy]
  refine YMRange.range_gap L (sub_pos.mpr small) sl ?_ ?_ hx
  · intro f
    rw [energy]
    exact sum_nonneg (fun i _ => sq_nonneg _)
  · intro f
    rw [total]
    exact YMBochner.coercivity (fun i => Q i) symm idem (δ*k) f
      (YMPatch.assemble (fun i => ‖Q i f‖^2) (fun i j => ⟪Q i f,Q j f⟫)
        w a k δ (fun i => sq_nonneg _) hd cover (pairs f) (patch f))
#print axioms gap
omit [DecidableEq I] [Fintype I] in
theorem distribute (b : P → ℝ) (C : ℝ)
    (missing : (∑ p, b p) = 0 → 0 ≤ C) :
    (∑ p, b p / (∑ r, b r)) * C ≤ C := by
  rw [← sum_div]
  by_cases h : (∑ p, b p) = 0
  · simpa [h] using missing h
  · rw [div_self h, one_mul]
theorem commute (A B : H →ₗ[ℝ] H) (sa : A.IsSymmetric) (sb : B.IsSymmetric)
    (ia : ∀ x, A (A x) = A x) (ib : ∀ x, B (B x) = B x)
    (ab : ∀ x, A (B x) = B (A x)) (x : H) :
    0 ≤ ⟪A x, B x⟫ := by
  have eq : ⟪A (B x), A (B x)⟫ = ⟪A x, B x⟫ := by
    rw [sa, ia, ab, ← sb, ib, ← sa, ab, sb]
  rw [← eq, real_inner_self_eq_norm_sq]
  exact sq_nonneg _
#print axioms distribute
#print axioms commute
omit [DecidableEq I] in
theorem extend (Q : I → H →L[ℝ] H) (S : Set H) (g : ℝ)
    (onS : ∀ x ∈ S, g*‖x‖^2 ≤ ∑ i, ‖Q i x‖^2)
    (x : H) (hx : x ∈ closure S) : g*‖x‖^2 ≤ ∑ i, ‖Q i x‖^2 := by
  have h : IsClosed {y : H | g*‖y‖^2 ≤ ∑ i, ‖Q i y‖^2} :=
    isClosed_le (continuous_const.mul (continuous_norm.pow 2))
      (continuous_finsetSum _ (fun i _ => (Q i).continuous.norm.pow 2))
  exact closure_minimal (fun y hy => onS y hy) h hx
#print axioms extend
end YMAssembly
