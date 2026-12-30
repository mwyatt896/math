import Three1296
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace Topology
namespace WyattYM.Selection

theorem sparseConvex1308 (g : ℕ → ℝ) (h : ∀ n, 2*g (n+1) ≤ g (n+2)+g n)
    (upper : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧ g n ≤ C+ε*n)
    (k : ℕ) : g (k+1) ≤ g k := by
  by_contra! bad
  let d := g (k+1)-g k
  have hd : 0 < d := sub_pos.mpr bad
  have slope : ∀ n, k ≤ n → d ≤ g (n+1)-g n := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => exact le_rfl
    | succ m _ ih => linarith only [h m,ih]
  have line : ∀ n, k ≤ n → g k + ((n:ℝ)-k)*d ≤ g n := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => simp
    | succ m hm ih =>
      rw [Nat.cast_succ]
      linarith only [ih,slope m hm]
  obtain ⟨C,hC⟩ := upper (d/2) (half_pos hd)
  obtain ⟨j,hj⟩ := exists_nat_gt ((C-g k + k*d)/(d/2))
  obtain ⟨n,hn,p⟩ := hC (max k j)
  have hn' : (j:ℝ) ≤ n := Nat.cast_le.mpr (le_of_max_le_right hn)
  have t := (div_lt_iff₀ (half_pos hd)).mp (hj.trans_le hn')
  linarith only [p,t,line n (le_of_max_le_left hn)]

theorem twoSlope1308 (f : ℕ → ℝ) {a : ℝ} (ha : 0 < a)
    (ht : ∀ n, 2*a*f (n+1) ≤ f (n+2)+a^2*f n)
    (upper : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧ f n ≤ (C+ε*n)*a^n)
    (k : ℕ) : f (k+1) ≤ a*f k := by
  let g := fun n => f n / a^n
  have u : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ i : ℕ, ∃ n, i ≤ n ∧ g n ≤ C+ε*n := by
    intro ε he
    obtain ⟨C,hC⟩ := upper ε he
    refine ⟨C,fun i => ?_⟩
    obtain ⟨n,hn,p⟩ := hC i
    exact ⟨n,hn,(div_le_iff₀ (pow_pos ha n)).mpr p⟩
  have h : ∀ n, 2*g (n+1) ≤ g (n+2)+g n := by
    intro n
    dsimp [g]
    rw [pow_add a n 2,pow_succ a n]
    field_simp
    linarith only [ht n]
  have p := sparseConvex1308 g h u k
  dsimp [g] at p
  rw [pow_succ] at p
  field_simp at p
  linarith only [p]

variable {g : GaugeGroup} (A : Selection g)
variable {S : A.Family} {w : ∀ x, A.space x} {q : ℝ}
structure Two1308 (S : A.Family) (w : ∀ x, A.space x) (q : ℝ) : Prop where
  normCont : Continuous (fun x => ‖w x - S x (w x)‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x =>
    (⟪((S x)^(2^j : ℕ)) (w x - S x (w x)), w x - S x (w x)⟫_ℂ).re)
  hi : ∀ n : ℕ, Integrable (fun x => ‖((S x)^n) (w x)‖^2) A.T.phaseMeasure
  upper : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧
    A.avg1272 S w (2*n) - A.avg1272 S w (2*(n+1)) ≤ (C+ε*n)*(q^2)^n

theorem twoToThree1308 (pos : ∀ x, (S x).IsPositive) (hc : ∀ x z, ‖S x z‖ ≤ ‖z‖)
    (hq : 0 < q) (h : A.Two1308 S w q) : A.Three1296 S w q := by
  refine ⟨h.normCont,h.momentCont,h.hi,?_⟩
  have hi : ∀ n : ℕ, Integrable (fun x => drop1296 (S x) (w x) n) A.T.phaseMeasure :=
    fun n => (h.hi n).sub (h.hi (n+1))
  have upper : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧
      A.dAvg1296 S w n ≤ (C+ε*n)*(q^2)^n := by
    simp only [A.rawDrop1296 pos h.hi]
    exact h.upper
  intro k
  refine ⟨k,le_rfl,?_⟩
  rw [← A.rawDrop1296 pos h.hi (k+1),← A.rawDrop1296 pos h.hi k]
  apply twoSlope1308 (A.dAvg1296 S w) (sq_pos_of_pos hq) _ upper
  intro n
  have p := integral_mono ((hi (n+1)).const_mul (2*q^2))
    ((hi (n+2)).add ((hi n).const_mul ((q^2)^2)))
    (fun x => dropTangent1296 (pos x) (hc x) (w x) (q^2) n)
  simp only [Pi.add_apply] at p
  rw [integral_add (hi (n+2)) ((hi n).const_mul ((q^2)^2)),integral_const_mul,
    integral_const_mul] at p
  exact p

theorem twoRun1308 :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 →
      (∀ w, A.Two1308 S (A.word w) q) →
        A.excluded (-Real.log q) := by

  obtain ⟨S,hS,hc,law,step⟩ := A.threeRun1296
  exact ⟨S,hS,hc,law,fun q hq hq1 hs =>
    step q hq hq1 (fun w => A.twoToThree1308 hS hc hq (hs w))⟩
#print axioms sparseConvex1308
#print axioms twoSlope1308
#print axioms twoToThree1308
#print axioms twoRun1308
end WyattYM.Selection
