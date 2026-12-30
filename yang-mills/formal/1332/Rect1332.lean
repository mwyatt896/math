import Dual1320
import Backfill1320
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

theorem rectangleGain1332 {ι κ : Type} (C : Finset κ) (I : κ → Finset ι)
    (D : A.Links1262 N j) (F H : Field A N j) (T : ι → Field A N j) (b : ι → ℝ)
    {B : ℝ} (hB : 0 ≤ B)
    (pair : ∀ i, ⟪T i,F⟫ = b i)
    (old : ∀ i, ⟪T i,H⟫ = 0)
    (invis : ∀ i, A.predict1262 N j D (T i) = 0)
    (orth : ∀ c ∈ C, ∀ i ∈ I c, ∀ j' ∈ I c, i ≠ j' → ⟪T i,T j'⟫ = 0)
    (cost : ∀ i, ‖T i‖^2 ≤ B) :
    (∑ c ∈ C, ∑ i ∈ I c, b i^2) ≤
      C.card * (B * (A.earned1320 N j D F F - A.earned1320 N j D F H)) := by
  let U := fun x => x - A.predict1262 N j D x
  have pm (x : Field A N j) : AEStronglyMeasurable[record g D]
      (A.predict1262 N j D x) (law A N j) :=
    aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) D) x
  have van (x i) : ⟪T i,A.predict1262 N j D x⟫ = 0 := by
    rw [real_inner_comm,A.predictionPairing N j D _ _ (pm x),invis,inner_zero_right]
  have p (i) : ⟪T i,U F-U H⟫ = 1*b i := by
    dsimp [U]
    rw [inner_sub_right,inner_sub_right,inner_sub_right,van,van,pair,old]
    ring
  have zero (x : Field A N j) : ⟪U x,A.predict1262 N j D F⟫ = 0 := by
    unfold U
    rw [inner_sub_left,real_inner_comm _ x,A.predictionPairing N j D x _ (pm F),
      real_inner_comm (A.predict1262 N j D x) _,sub_self]
  have identity : A.earned1320 N j D F F - A.earned1320 N j D F H = ‖U F-U H‖^2 := by
    have a (x : Field A N j) : ⟪U x,F⟫ = ⟪U x,U F⟫ := by
      change _ = ⟪U x,F-A.predict1262 N j D F⟫
      rw [inner_sub_right,zero,sub_zero]
    change 2*⟪U F,F⟫ - ‖U F‖^2 - (2*⟪U H,F⟫ - ‖U H‖^2) = _
    rw [a F,a H,real_inner_self_eq_norm_sq,norm_sub_sq_real (U F) (U H),
      real_inner_comm (U F) (U H)]
    ring
  rw [identity]
  simpa only [one_mul,mul_one] using Backfill1320.colors C I T (U F-U H) b
    (show (0:ℝ)<1 by norm_num) hB p orth (by simpa)
#print axioms rectangleGain1332
end WyattYM.Selection
