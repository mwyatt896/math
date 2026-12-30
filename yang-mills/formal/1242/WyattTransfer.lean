import WyattPhysical

/-! A two-step polynomial test proves Appendix I.6 on all states.
The loss is the squared residual, or a quarter squared history price. -/
open scoped InnerProductSpace
noncomputable section
namespace WyattTransfer

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

def Center (T : E →L[ℂ] E) (x : E) : Prop :=
  ∀ y : E, T y = y → ⟪y,x⟫_ℂ = 0

def err (T : E →L[ℂ] E) (x y : E) : ℝ :=
  ‖x‖^2 - 4 * (⟪T x,y⟫_ℂ).re + 2*(‖y‖^2 + ‖T y‖^2)

def ratio (η : ℝ) : ℝ := (8-η)/(8+η)
def rate (η : ℝ) : ℝ := Real.sqrt (ratio η)

theorem valid {η : ℝ} (h : 0 < η) (hb : η < 8) :
    0 < rate η ∧ rate η < 1 := by
  have hp : 0 < ratio η := div_pos (by linarith) (by linarith)
  have hu : ratio η < 1 := (div_lt_one (by linarith : 0 < 8+η)).mpr (by linarith)
  exact ⟨Real.sqrt_pos.2 hp, (Real.sqrt_lt' (by norm_num : (0:ℝ)<1)).mpr (by simpa using hu)⟩

variable {T : E →L[ℂ] E}

theorem Center.step {x : E} (hx : Center T x) (hT : T.IsPositive) : Center T (T x) := by
  intro y hy
  rw [← hT.inner_left_eq_inner_right,hy,hx y hy]

theorem Center.test {z : E} (hz : Center T z) (hT : T.IsPositive) :
    Center T (z+T (T z)) := by
  intro y hy
  rw [inner_add_right,hz y hy,((hz.step hT).step hT) y hy,add_zero]

theorem expand (hT : T.IsPositive) (z : E) :
    ‖z + T (T z)‖^2 = ‖z‖^2 + 2 * ‖T z‖^2 + ‖T (T z)‖^2 := by
  rw [norm_add_sq (𝕜 := ℂ), ← hT.inner_left_eq_inner_right]
  rw [norm_sq_eq_re_inner (𝕜 := ℂ) (T z)]

theorem errorIdentity (hT : T.IsPositive) (z : E) :
    err T (z+T (T z)) (T z) = ‖z‖^2 - ‖T (T z)‖^2 := by
  unfold err
  rw [expand hT, hT.inner_left_eq_inner_right, inner_add_left,
    ← hT.inner_left_eq_inner_right z (T z), Complex.add_re]
  have id (x : E) : (⟪x,x⟫_ℂ).re = ‖x‖^2 := (norm_sq_eq_re_inner (𝕜 := ℂ) x).symm
  rw [id,id]
  ring

theorem moment (hT : T.IsPositive) (z : E) (r : ℝ) (hr : 0 ≤ r) :
    2 * r * ‖T z‖^2 ≤ ‖T (T z)‖^2 + r^2 * ‖z‖^2 := by
  have b := re_inner_le_norm (𝕜 := ℂ) (T (T z)) z
  rw [hT.inner_left_eq_inner_right] at b
  have a : ‖T z‖^2 ≤ ‖T (T z)‖ * ‖z‖ :=
    (norm_sq_eq_re_inner (𝕜 := ℂ) (T z)).le.trans b
  linarith only [mul_le_mul_of_nonneg_left a hr, sq_nonneg (‖T (T z)‖ - r * ‖z‖)]

theorem scalar {a b c η : ℝ} (h : 0 < η)
    (gain : η * (a + 2*b + c) ≤ 8*(a-c))
    (cs : 2 * ratio η * b ≤ c + ratio η ^ 2 * a) :
    b ≤ ratio η * a := by
  have den : 0 < 8+η := by linarith
  have eq : (8+η)*ratio η = 8-η := mul_div_cancel₀ _ den.ne'
  have l := mul_le_mul_of_nonneg_left cs den.le
  linarith only [gain,l,congrArg (fun x => x*b) eq,congrArg (fun x => x*ratio η*a) eq,
    congrArg (fun x => x*a) eq]

/-- Only one specific competitor per centered z is needed. -/
theorem bound (hT : T.IsPositive) {η : ℝ} (h : 0 < η) (hb : η < 8)
    (z : E) (test : η * ‖z+T (T z)‖^2 ≤ 8 * err T (z+T (T z)) (T z)) :
    ‖T z‖^2 ≤ ratio η * ‖z‖^2 := by
  rw [expand hT,errorIdentity hT] at test
  have hr : 0 ≤ ratio η := div_nonneg (by linarith) (by linarith)
  exact scalar h test (moment hT z _ hr)

theorem step (hT : T.IsPositive) {η : ℝ} (h : 0 < η) (hb : η < 8)
    (loss : Fin 8 → E → ℝ)
    (detect : ∀ x, Center T x → η * ‖x‖^2 ≤ ∑ i, loss i x)
    (visible : ∀ (i : Fin 8) (x y : E), Center T x → Center T y → loss i x ≤ err T x y)
    (z : E) (hz : Center T z) :
    (⟪T z,z⟫_ℂ).re ≤ rate η * ‖z‖^2 := by
  have agg := (detect _ (hz.test hT)).trans (Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => visible i _ _ (hz.test hT) (hz.step hT)))
  have norm := bound hT h hb z (by simpa using agg)
  have r : 0 ≤ ratio η := div_nonneg (by linarith) (by linarith)
  have s : ‖T z‖ ≤ rate η * ‖z‖ := by
    apply le_of_sq_le_sq _ (mul_nonneg (valid h hb).1.le (norm_nonneg _))
    rw [mul_pow,rate,Real.sq_sqrt r]
    exact norm
  refine (re_inner_le_norm (𝕜 := ℂ) _ _).trans ?_
  rw [sq,← mul_assoc]
  exact mul_le_mul_of_nonneg_right s (norm_nonneg _)

#print axioms valid
#print axioms Center.step
#print axioms Center.test
#print axioms expand
#print axioms errorIdentity
#print axioms moment
#print axioms scalar
#print axioms bound
#print axioms step
end WyattTransfer
