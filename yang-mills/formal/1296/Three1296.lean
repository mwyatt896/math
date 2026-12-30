import Sparse1284
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)
section
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {T : E →L[ℂ] E}
def drop1296 (T : E →L[ℂ] E) (z : E) (n : ℕ) : ℝ :=
    ‖(T^n) z‖^2 - ‖(T^(n+1)) z‖^2

theorem square1296 (ht : T.IsPositive) (x : E) (a : ℝ) :
    ‖T (T x) - (a : ℂ) • x‖^2 =
    ‖T (T x)‖^2 - 2*a*‖T x‖^2 + a^2*‖x‖^2 := by
  rw [norm_sub_sq (𝕜 := ℂ), inner_smul_right, ht.inner_left_eq_inner_right,
    norm_smul,mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs,
    (show ∀ w : ℂ, RCLike.re w = w.re from fun _ => rfl), Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, (show (⟪T x,T x⟫_ℂ).re = ‖T x‖^2 from (norm_sq_eq_re_inner (𝕜:=ℂ) _).symm)]
  ring

theorem dropTangent1296 (ht : T.IsPositive) (hc : ∀ z, ‖T z‖ ≤ ‖z‖)
    (z : E) (a : ℝ) (n : ℕ) :
    2*a*drop1296 T z (n+1) ≤ drop1296 T z (n+2) + a^2*drop1296 T z n := by
  let x := (T^n) z
  have p := pow_le_pow_left₀ (norm_nonneg _) (hc (T (T x) - (a : ℂ) • x)) 2
  rw [map_sub,map_smul,square1296 ht,square1296 ht] at p
  unfold drop1296
  rw [pow_succ' T (n+2), pow_succ' T (n+1), pow_succ' T n]
  simp only [mul_apply_eq_comp]
  dsimp [x] at p
  linarith only [p]

theorem dropDominates1296 (ht : T.IsPositive) (hc : ∀ z, ‖T z‖ ≤ ‖z‖)
    (z : E) (n : ℕ) :
    (⟪(T^(2*n)) (z - T z), z - T z⟫_ℂ).re ≤ drop1296 T z n := by
  rw [two_mul, YMReconstruct.doubled ht, map_sub]
  have hm : (T^n) (T z) = T ((T^n) z) := by
    change (T^n*T) z = (T*T^n) z
    rw [← pow_succ,← pow_succ']
  rw [hm,drop1296,pow_succ' T n,mul_apply_eq_comp]
  let x := (T^n) z
  have p := norm_add_sq (𝕜 := ℂ) (T (x-T x)) (x-T x)
  have h := ht.re_inner_nonneg_left (x-T x)
  have e : T (x-T x)+(x-T x)=x-T (T x) := by rw [map_sub]; abel
  have t := square1296 ht x 1
  simp only [Complex.ofReal_one, one_smul] at t
  rw [e,norm_sub_rev,t] at p
  change ‖x-T x‖^2 ≤ ‖x‖^2-‖T x‖^2
  linarith only [p,h,sq_nonneg ‖T (x-T x)‖,pow_le_pow_left₀ (norm_nonneg _) (hc (T x)) 2]
end

def dAvg1296 (S : A.Family) (w : ∀ x, A.space x) (n : ℕ) :=
  ∫ x, drop1296 (S x) (w x) n ∂A.T.phaseMeasure

variable {S : A.Family} {w : ∀ x, A.space x} {q : ℝ}
theorem propagate1296 (pos : ∀ x, (S x).IsPositive) (hc : ∀ x z, ‖S x z‖ ≤ ‖z‖)
    (hq : 0 < q)
    (hi : ∀ n : ℕ, Integrable (fun x => drop1296 (S x) (w x) n) A.T.phaseMeasure)
    (hs : ∀ k : ℕ, ∃ n, k ≤ n ∧ A.dAvg1296 S w (n+1) ≤ q^2 * A.dAvg1296 S w n)
    (k : ℕ) : A.dAvg1296 S w (k+1) ≤ q^2 * A.dAvg1296 S w k := by
  apply backward1284 (A.dAvg1296 S w) (sq_pos_of_pos hq) _ hs
  intro n
  have p := integral_mono ((hi (n+1)).const_mul (2*q^2))
    ((hi (n+2)).add ((hi n).const_mul ((q^2)^2)))
    (fun x => dropTangent1296 (pos x) (hc x) (w x) (q^2) n)
  simp only [Pi.add_apply] at p
  rw [integral_add (hi (n+2)) ((hi n).const_mul ((q^2)^2)),integral_const_mul,
    integral_const_mul] at p
  exact p

theorem rawDrop1296 (pos : ∀ x, (S x).IsPositive)
    (hi : ∀ n : ℕ, Integrable (fun x => ‖((S x)^n) (w x)‖^2) A.T.phaseMeasure)
    (n : ℕ) : A.dAvg1296 S w n =
      A.avg1272 S w (2*n) - A.avg1272 S w (2*(n+1)) := by
  unfold dAvg1296 drop1296 avg1272
  rw [integral_sub (hi n) (hi (n+1))]
  simp only [two_mul, YMReconstruct.doubled (pos _)]

structure Three1296 (S : A.Family) (w : ∀ x, A.space x) (q : ℝ) : Prop where
  normCont : Continuous (fun x => ‖w x - S x (w x)‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x =>
    (⟪((S x)^(2^j : ℕ)) (w x - S x (w x)), w x - S x (w x)⟫_ℂ).re)
  hi : ∀ n : ℕ, Integrable (fun x => ‖((S x)^n) (w x)‖^2) A.T.phaseMeasure
  hs : ∀ k : ℕ, ∃ n, k ≤ n ∧
    A.avg1272 S w (2*(n+1)) - A.avg1272 S w (2*(n+2)) ≤
      q^2 * (A.avg1272 S w (2*n) - A.avg1272 S w (2*(n+1)))

theorem threeDecay1296 (pos : ∀ x, (S x).IsPositive) (hc : ∀ x z, ‖S x z‖ ≤ ‖z‖)
    (hq : 0 < q) (h : A.Three1296 S w q) :
    YMReconstruct.WordBounds A.T.phaseMeasure S q (fun x => w x - S x (w x)) := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  let v := fun x => w x - S x (w x)
  let C := max (A.avg1272 S v 1 / q) (A.dAvg1296 S w 0)
  have hi : ∀ n : ℕ, Integrable (fun x => drop1296 (S x) (w x) n) A.T.phaseMeasure :=
    fun n => (h.hi n).sub (h.hi (n+1))
  have hs : ∀ k : ℕ, ∃ n, k ≤ n ∧ A.dAvg1296 S w (n+1) ≤ q^2 * A.dAvg1296 S w n := by
    intro k
    obtain ⟨n,hn,hg⟩ := h.hs k
    refine ⟨n,hn,?_⟩
    rw [A.rawDrop1296 pos h.hi, A.rawDrop1296 pos h.hi]
    exact hg
  have all : ∀ n : ℕ, A.dAvg1296 S w n ≤ C * q^(2*n) := by
    intro n
    induction n with
    | zero =>
      rw [Nat.mul_zero,pow_zero,mul_one]
      exact le_max_right _ _
    | succ n ih =>
      calc
        _ ≤ q^2 * A.dAvg1296 S w n := A.propagate1296 pos hc hq hi hs n
        _ ≤ q^2 * (C * q^(2*n)) := mul_le_mul_of_nonneg_left ih (sq_nonneg _)
        _ = _ := by rw [Nat.mul_succ,pow_add]; ring
  refine ⟨h.normCont,h.normCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _),
    h.momentCont,fun j => (h.momentCont j).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _),C,?_⟩
  intro j
  have hj := (h.momentCont j).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    (μ:=A.T.phaseMeasure)
  change A.avg1272 S v (2^j) ≤ C * q^(2^j : ℕ)
  cases j with
  | zero =>
    rw [pow_zero,pow_one]
    exact (div_le_iff₀ hq).mp (le_max_left _ _)
  | succ j =>
    rw [pow_succ'] at hj ⊢
    exact (integral_mono hj (hi (2^j)) (fun x =>
      dropDominates1296 (pos x) (hc x) (w x) (2^j))).trans (all _)

theorem threeRun1296 :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 →
      (∀ w, A.Three1296 S (A.word w) q) →
        A.excluded (-Real.log q) := by
  obtain ⟨S,hS,contract,law,step⟩ := A.physical (W:=A.Word) (by norm_num : (0:ℝ)<1)
  refine ⟨S,hS,contract,law,?_⟩
  intro q hq hq1 hs
  obtain ⟨pos,cut⟩ := step _ hq hq1 A.word (fun w => A.threeDecay1296 hS contract hq (hs w)) A.T.selected
    (A.dense A.T.selected)
  unfold excluded
  rw [← div_one (-Real.log q)]
  exact ⟨pos,A.toSelected cut⟩

#print axioms square1296
#print axioms dropTangent1296
#print axioms dropDominates1296
#print axioms propagate1296
#print axioms rawDrop1296
#print axioms threeDecay1296
#print axioms threeRun1296
end WyattYM.Selection
