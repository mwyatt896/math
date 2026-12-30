import Physical1308
import Two1308
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def Pair1308 (w : SeparatedWord A.C) (n : ℕ) (u : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧
    ∀ X Y, A.lifted1308 w n r X → A.lifted1308 w (n+1) r Y →
      ∀ j₀ : ℕ, ∃ j, j₀ ≤ j ∧ ∀ N₀ : ℕ, ∃ N, N₀ ≤ N ∧ X N j - Y N j ≤ u+ε

theorem transferPair1308 (w : SeparatedWord A.C) :
    ∀ᶠ n in atTop, ∀ u, A.Pair1308 w n u →
      A.value1308 w n - A.value1308 w (n+1) ≤ u := by
  obtain ⟨b,hb⟩ := eventually_atTop.mp (A.prepare1308 w)
  filter_upwards [eventually_ge_atTop b] with n hn
  intro u f
  apply le_of_forall_pos_le_add
  intro δ hd
  have h : 0 < δ/3 := by positivity
  obtain ⟨r,hr,rows⟩ := f _ h
  obtain ⟨X,hX,x⟩ := hb n hn _ _ hr h
  obtain ⟨Y,hY,y⟩ := hb (n+1) (by omega) _ _ hr h
  obtain ⟨m,hm⟩ := eventually_atTop.mp (x.and y)
  obtain ⟨j,hj,row⟩ := rows _ _ hX hY m
  obtain ⟨k,hk⟩ := eventually_atTop.mp (hm j hj).1
  obtain ⟨l,hl⟩ := eventually_atTop.mp (hm j hj).2
  obtain ⟨N,hN,bnd⟩ := row (max k l)
  linarith only [bnd,(abs_lt.mp (hk N (le_of_max_le_left hN))).1,
    (abs_lt.mp (hl N (le_of_max_le_right hN))).2]
theorem pairBridge1308 {S : A.Family} (pos : ∀ x, (S x).IsPositive)
    (z : ∀ x, A.space x) (w : SeparatedWord A.C)
    (hc : ∀ d : ℕ, Continuous (fun x => (⟪(S x ^ d) (z x),z x⟫_ℂ).re))

    {q : ℝ}
    (tests : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧
      ∃ c : ℝ, 0 < c ∧ A.Pair1308 w n (c*((C+ε*n)*(q^2)^n)) ∧
      c*(A.avg1272 S z (2*n)-A.avg1272 S z (2*(n+1))) ≤
        A.value1308 w n - A.value1308 w (n+1)) :
    A.Two1308 S z q := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  have centered (d : ℕ) : Continuous (fun x =>
      (⟪(S x ^ d) (z x - S x (z x)),z x - S x (z x)⟫_ℂ).re) := by
    apply ((hc d |>.sub (continuous_const.mul (hc (d+1))) |>.add (hc (d+2))) :
      Continuous (fun x => (⟪(S x ^ d) (z x),z x⟫_ℂ).re -
        2*(⟪(S x ^ (d+1)) (z x),z x⟫_ℂ).re + (⟪(S x ^ (d+2)) (z x),z x⟫_ℂ).re)).congr
    intro x
    have t := A.centered1284 pos z x d
    dsimp only at t
    rw [t]
    simp [Complex.mul_re]
  refine ⟨?_,fun j => centered _,?_,?_⟩
  · apply (centered 0).congr
    intro x
    rw [pow_zero,one_apply_eq_self]
    exact (norm_sq_eq_re_inner (𝕜:=ℂ) _).symm
  · intro n
    exact ((hc (n+n)).congr (g:=fun x => ‖(S x ^ n) (z x)‖^2)
      (fun x => YMReconstruct.doubled (pos x) (z x) n)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)

  · intro ε he
    obtain ⟨C,hC⟩ := tests ε he
    refine ⟨C, fun k => ?_⟩
    obtain ⟨m,hm⟩ := eventually_atTop.mp (A.transferPair1308 w)
    obtain ⟨n,hn,c,hc',f,hf⟩ := hC (max k m)
    refine ⟨n,le_of_max_le_left hn,?_⟩
    exact le_of_mul_le_mul_left (hf.trans (hm n (le_of_max_le_right hn) _ f)) hc'
#print axioms transferPair1308
#print axioms pairBridge1308
end WyattYM.Selection
