import Three1296
import Physical1284
import WyattTrainSites
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def sites1308 (w : SeparatedWord A.C) (n : ℕ) :=
  train A.lattice (fun _ : Fin 2 => w) (fun i => decide (i.val = 0)) (2*n)

def value1308 (w : SeparatedWord A.C) (n : ℕ) :=
  (read A.T none (A.sites1308 w n)).re

abbrev Sample1308 := ℕ → ℕ → ℝ

def lifted1308 (w : SeparatedWord A.C) (n : ℕ) (r : ℝ) (X : Sample1308) : Prop :=
  let v := A.sites1308 w n
  let x : Points v.length := WithLp.toLp 2 (fun i : Fin v.length => (v.get i).1)
  let tags := A.T.project ∘ (fun i : Fin v.length => (v.get i).2)
  ∃ t : SeparatedTest v.length, normalized t ∧ tsupport t ⊆ Metric.ball x r ∧
    X = fun N j => (A.C.smear N (A.order j) (A.lift ∘ tags) t).re

theorem prepare1308 (w : SeparatedWord A.C) :
    ∀ᶠ n in atTop, ∀ r ε : ℝ, 0 < r → 0 < ε →
      ∃ X, A.lifted1308 w n r X ∧
        ∀ᶠ j in atTop, ∀ᶠ N in atTop, |X N j - A.value1308 w n| < ε := by
  obtain ⟨b,hb⟩ := eventually_atTop.mp
    (A.trainSeparated (fun _ : Fin 2 => w) (fun i => decide (i.val = 0)))
  filter_upwards [eventually_ge_atTop b] with n hn
  intro r ε hr he
  have sep : ((A.sites1308 w n).map Prod.fst).Nodup := hb (2*n) (by omega)
  let v : SeparatedWord A.C := ⟨A.sites1308 w n,sep⟩
  obtain ⟨t,u,ht,sub,p,near⟩ := A.point1284 v (half_pos he) (Metric.ball_mem_nhds _ hr)
  refine ⟨_,⟨t,ht,sub,rfl⟩,?_⟩
  have h := A.probeNear1272 p (half_pos he)
  have e := (Complex.abs_re_le_norm _).trans_lt near
  rw [Complex.sub_re] at e
  filter_upwards [h] with j hj
  filter_upwards [hj] with N hN
  exact (abs_sub_le _ u.re _).trans_lt ((add_lt_add hN e).trans_eq (add_halves _))

def delta1308 (a x y z : ℝ) := y-z-a*(x-y)

def finite1308 (w : SeparatedWord A.C) (n : ℕ) (a : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ r : ℝ, 0 < r ∧
    ∀ X Y Z, A.lifted1308 w n r X → A.lifted1308 w (n+1) r Y →
      A.lifted1308 w (n+2) r Z →
      ∀ j₀ : ℕ, ∃ j, j₀ ≤ j ∧ ∀ N₀ : ℕ, ∃ N, N₀ ≤ N ∧
        delta1308 a (X N j) (Y N j) (Z N j) ≤ ε

theorem transfer1308 (w : SeparatedWord A.C) {a : ℝ} (ha : 0 ≤ a) (hb : a ≤ 1) :
    ∀ᶠ n in atTop, A.finite1308 w n a →
      delta1308 a (A.value1308 w n) (A.value1308 w (n+1)) (A.value1308 w (n+2)) ≤ 0 := by
  obtain ⟨b,hb'⟩ := eventually_atTop.mp (A.prepare1308 w)
  filter_upwards [eventually_ge_atTop b] with n hn
  intro f
  apply le_of_forall_pos_le_add
  intro δ hd
  have h : 0 < δ/5 := by positivity
  obtain ⟨r,hr,rows⟩ := f _ h
  obtain ⟨X,hX,x⟩ := hb' n hn _ _ hr h
  obtain ⟨Y,hY,y⟩ := hb' (n+1) (by omega) _ _ hr h
  obtain ⟨Z,hZ,z⟩ := hb' (n+2) (by omega) _ _ hr h
  obtain ⟨m,hm⟩ := eventually_atTop.mp (x.and (y.and z))
  obtain ⟨j,hj,row⟩ := rows _ _ _ hX hY hZ m
  obtain ⟨x',y',z'⟩ := hm j hj
  obtain ⟨k,hk⟩ := eventually_atTop.mp (x'.and (y'.and z'))
  obtain ⟨N,hN,sgn⟩ := row k
  obtain ⟨u,v,l⟩ := hk N hN
  unfold delta1308 at sgn ⊢
  linarith only [sgn,(abs_lt.mp v).1,(abs_lt.mp l).2,
    mul_le_mul_of_nonneg_left (abs_lt.mp u).2.le ha,
    mul_le_mul_of_nonneg_left (abs_lt.mp v).1.le ha,
    mul_le_mul_of_nonneg_right hb hd.le]

theorem bridge1308 {S : A.Family} (pos : ∀ x, (S x).IsPositive)
    (z : ∀ x, A.space x) (w : SeparatedWord A.C)
    (hc : ∀ d : ℕ, Continuous (fun x => (⟪(S x ^ d) (z x),z x⟫_ℂ).re))
    {q : ℝ} (hq : 0 < q) (hu : q < 1)
    (tests : ∀ k : ℕ, ∃ n, k ≤ n ∧ A.finite1308 w n (q^2) ∧
      ∃ c b : ℝ, 0 < c ∧ ∀ i : ℕ, i ≤ 2 →
        A.value1308 w (n+i) = c*A.avg1272 S z (2*(n+i))+b) :
    A.Three1296 S z q := by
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
  · intro k
    obtain ⟨m,hm⟩ := eventually_atTop.mp (A.transfer1308 w (sq_nonneg q)
      (show q^2 ≤ 1 by nlinarith))
    obtain ⟨n,hn,f,c,b,hc',hw⟩ := tests (max k m)
    refine ⟨n,le_of_max_le_left hn,?_⟩
    have t := hm n (le_of_max_le_right hn) f
    unfold delta1308 at t
    have h0 := hw 0 (by decide)
    rw [Nat.add_zero] at h0
    rw [hw 2 (by decide),hw 1 (by decide),h0] at t
    apply le_of_mul_le_mul_left _ hc'
    linarith only [t]

#print axioms prepare1308
#print axioms transfer1308
#print axioms bridge1308
end WyattYM.Selection
