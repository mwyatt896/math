import YMReplicaPenalty
import Mathlib.Analysis.Real.Sqrt
open scoped RealInnerProductSpace
noncomputable section
namespace YMReplicaAffine
open YMReplicaResolvent YMReplicaCompression YMReplicaPenalty

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T B : E →L[ℝ] E} {z ε c : ℝ}

theorem parameter (hz : 1 < z) :
    0 ≤ z - Real.sqrt (z^2-1) ∧ 2*z*(z - Real.sqrt (z^2-1)) =
      1 + (z - Real.sqrt (z^2-1))^2 := by
  have h0 : 0 ≤ z^2-1 := by nlinarith
  have hs := Real.sq_sqrt h0
  constructor
  · nlinarith
  · linarith

/-- The affine error is controlled by the loss in the norm of (T−ε)y
under a single application of T. -/
theorem remainder (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hε : 0 ≤ ε) (rel : 2*z*ε = 1 + ε^2) (x y : E) (hy : z • y - T y = x) :
    ‖(z^2-1) • y - ((z-ε) • x + T x)‖ ≤ ε * ‖x‖ := by
  have h (w : E) : ‖T w‖ ≤ ‖w‖ :=
    (T.le_opNorm w).trans (by simpa using mul_le_mul_of_nonneg_right hT (norm_nonneg w))
  have hq := pow_le_pow_left₀ (norm_nonneg _) (h (T y - ε • y)) 2
  have iden : (z^2-1) • y - ((z-ε) • x + T x) =
      ε • x - (y - T (T y)) := by
    subst x
    simp only [map_sub, map_smul, sub_smul, smul_sub, one_smul, sq, mul_smul]
    abel
  rw [iden]
  have v : ‖ε • x - (y - T (T y))‖^2 ≤ (ε * ‖x‖)^2 := by
    rw [norm_sub_sq_real, real_inner_smul_left, norm_smul, Real.norm_eq_abs,
      mul_pow, sq_abs, mul_pow, inner_sub_right, norm_sub_sq_real,
      ← symm y (T y), real_inner_self_eq_norm_sq]
    rw [← hy, inner_sub_left, inner_sub_left, real_inner_smul_left, real_inner_smul_left,
      real_inner_self_eq_norm_sq, ← symm y (T y), real_inner_self_eq_norm_sq]
    rw [map_sub, map_smul, norm_sub_sq_real, norm_sub_sq_real, real_inner_smul_right,
      real_inner_smul_right, norm_smul, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
      mul_pow, sq_abs, real_inner_comm (T y) (T (T y))] at hq
    linarith only [hq, congrArg (fun a : ℝ => a * ‖y‖^2) rel,
      congrArg (fun a : ℝ => a * ‖T y‖^2) rel]
  exact le_of_sq_le_sq v (mul_nonneg hε (norm_nonneg _))

theorem saving (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (hε : 0 ≤ ε) (rel : 2*z*ε = 1 + ε^2) (x y : E) (hy : z • y - T y = x)
    (hB : ‖B‖ ≤ 1) (zero : B x = 0) (detected : c * ‖x‖ ≤ ‖B (T x)‖) :
    (max (c-ε) 0/(z^2-1))^2 * ‖x‖^2 ≤ ‖B y‖^2 := by
  have h (w : E) : ‖B w‖ ≤ ‖w‖ :=
    (B.le_opNorm w).trans (by simpa using mul_le_mul_of_nonneg_right hB (norm_nonneg w))
  have hq := (h _).trans (remainder hT symm hε rel x y hy)
  rw [map_sub, map_smul, map_add, map_smul, zero, smul_zero, zero_add] at hq
  have hp : 0 < z^2-1 := by nlinarith
  have hh := norm_sub_norm_le (B (T x)) ((z^2-1) • B y)
  rw [norm_sub_rev, norm_smul, Real.norm_of_nonneg hp.le] at hh
  rw [← mul_pow]
  apply pow_le_pow_left₀ (by positivity)
  rw [div_mul_eq_mul_div, div_le_iff₀ hp]
  rcases le_total (c-ε) 0 with hn | hp'
  · rw [max_eq_right hn, zero_mul]
    positivity
  · rw [max_eq_left hp']
    linarith only [detected, hh, hq]

variable {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    {S D : G →L[ℝ] G} {β s t m a u ρ : ℝ}

/-- A second Hilbert space models the product reference law of §1019.
Only the retained vectors must preserve their norms. The lower comparison
between the two nonadditive energies is the density minorization input. -/
theorem transported (hS : ‖S‖ ≤ 1) (symm : ∀ x y, ⟪S x,y⟫ = ⟪x,S y⟫)
    (hz : 1 < z) (hε : 0 ≤ ε) (rel : 2*z*ε = 1 + ε^2) (x y : E) (hy : z • y - T y = x)
    (hD : ‖D‖ ≤ 1) (J : E →ₗ[ℝ] G) (commutes : ∀ w, J (T w) = S (J w))
    (same : ‖J x‖ = ‖x‖) (zero : D (J x) = 0) (detected : c * ‖x‖ ≤ ‖D (J (T x))‖)
    (hρ : 0 ≤ ρ) (minor : ρ * ‖D (J y)‖^2 ≤ ‖B y‖^2) :
    (ρ * (max (c-ε) 0/(z^2-1))^2) * ‖x‖^2 ≤ ‖B y‖^2 := by
  have eq : z • J y - S (J y) = J x := by
    rw [← commutes, ← map_smul, ← map_sub, hy]
  rw [commutes, ← same] at detected
  have k := saving hS symm hz hε rel (J x) (J y) eq hD zero detected
  rw [same] at k
  rw [mul_assoc]
  exact (mul_le_mul_of_nonneg_left k hρ).trans minor

/-- Combination of the second-moment majorant, cubic defect, penalty
and the reference-law saving. Analytic inputs are explicit. -/
theorem spatial [CompleteSpace E] (hT : ‖T‖ ≤ 1) (symm : ∀ x y, ⟪T x,y⟫ = ⟪x,T y⟫)
    (hz : 1 < z) (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : u ≤ 0)
    (P : E →L[ℝ] E) (hP : ∀ x, ⟪P x,x⟫ = ‖P x‖^2) (hB : ‖B‖ ≤ 1)
    (first : ∀ x, ⟪T (P x),P x⟫ ≤ m * ‖P x‖^2)
    (second : ∀ x, ‖T (P x)‖^2 ≤ a * ‖P x‖^2)
    (rel : a = m*(1+u)-u)
    (loss : ∀ x, β * ‖P x‖^2 ≤ cubic T u (P x))
    (hS : ‖S‖ ≤ 1) (symmS : ∀ x y, ⟪S x,y⟫ = ⟪x,S y⟫)
    (hD : ‖D‖ ≤ 1) (J : E →ₗ[ℝ] G) (commutes : ∀ w, J (T w) = S (J w))
    (same : ∀ x, ‖J (P x)‖ = ‖P x‖) (zero : ∀ x, D (J (P x)) = 0)
    (detected : ∀ x, c * ‖P x‖ ≤ ‖D (J (T (P x)))‖)
    (hρ : 0 ≤ ρ) (minor : ∀ y, ρ * ‖D (J y)‖^2 ≤ ‖B y‖^2)
    (test : let e := z - Real.sqrt (z^2-1)
            s * (cap z u m β - gain z t * (ρ * (max (c-e) 0/(z^2-1))^2)) ≤ 1) (x : E) :
    ⟪T x,x⟫ - s * ‖x-P x‖^2 - t * ‖B x‖^2 ≤ (z-s)*‖x‖^2 := by
  have hp := parameter hz
  exact comparison hT symm hz hs ht hu P hP hB first second rel loss
    (fun w y hy => transported hS symmS hz hp.1 hp.2 (P w) y hy
      hD J commutes (same w) (zero w) (detected w) hρ (minor y)) test x

#print axioms transported
#print axioms spatial
#print axioms parameter
#print axioms remainder
#print axioms saving
end YMReplicaAffine
