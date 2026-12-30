import YMSameLimit

/- Split a normalized positive periodic trace into the term originating at
the top state and the remaining rows. The diagonal identities below are
the specific matching conditions required of a folded insertion. -/
open YMTraceBox YMTorus YMBoxPilot
noncomputable section
namespace YMSameBox
set_option maxHeartbeats 700000

def enumerate : ℕ ≃ Option ℕ where
  toFun n := match n with | 0 => none | j+1 => some j
  invFun i := match i with | none => 0 | some j => j+1
  left_inv n := by cases n <;> rfl
  right_inv i := by cases i <;> rfl

theorem split {f : Option ℕ → ℝ} (sum : Summable f) :
    ∑' p, f p = f none + ∑' i, f (some i) := by
  rw [← enumerate.tsum_eq f]
  exact (enumerate.summable_iff.mpr sum).tsum_eq_zero_add

def row (M : Spectrum) (c : Pair → ℝ) (s t : ℕ) (i : Option ℕ) :=
  (∑' j, term M c s t (i,j)) / (1 + M.tail s)

def weight (M : Spectrum) (c : Pair → ℝ) (s b : ℕ) (j : ℕ) :=
  term M c s b (none, some j) / (1 + M.tail s)

theorem rows (M : Spectrum) (c : Pair → ℝ) (s t : ℕ) (h : Summable (term M c s t)) :
    corr M c s t = row M c s t none + ∑' i, row M c s t (some i) := by
  unfold corr
  rw [h.tsum_prod,split h.prod,add_div]
  unfold row
  rw [tsum_div_const]

theorem firstRow (M : Spectrum) (c : Pair → ℝ) (s b k d : ℕ)
    (hv : c (none,none) = 0) (h : Summable (term M c s (b+k*d))) :
    row M c s (b+k*d) none = ∑' j, weight M c s b j * (M.ratio j ^ k)^d := by
  unfold row
  rw [split (h.prod_factor none), show term M c s (b+k*d) (none,none) = 0 by
    simp [term,hv], zero_add, ← tsum_div_const]
  apply tsum_congr
  intro j
  simp only [term, weight, r, one_pow, mul_one, pow_add, pow_mul]
  ring

theorem weightBound (M : Spectrum) (c : Pair → ℝ) (s b : ℕ)
    (hp : ∀ p, 0 ≤ c p) (h : Summable (term M c s b)) :
    (∀ j, 0 ≤ weight M c s b j) ∧ Summable (weight M c s b) ∧
    (∑' j, weight M c s b j) ≤ corr M c s b := by
  have he : Function.Injective (fun j : ℕ => ((none:Option ℕ),some j)) := by
    intro i j eq
    simpa using congrArg Prod.snd eq
  have hn := M.tailPos s
  have sum : Summable (fun j => term M c s b (none,some j)) := h.comp_injective he
  refine ⟨fun j => div_nonneg (termPos M hp _ _ _) (by positivity),sum.div_const _,?_⟩
  unfold weight corr
  rw [tsum_div_const]
  exact div_le_div_of_nonneg_right (sum.tsum_le_tsum_of_inj _ he
    (fun p _ => termPos M hp _ _ p) (fun _ => le_rfl) h) (by positivity)

theorem folded (M : Spectrum) (c : Pair → ℝ) (s t : ℕ) (B : Pair → ℂ)
    (matchDiag : ∀ i, ‖B (diag i)‖ =
      (∑' j, c (some i,j) * r M j ^ t) / (1 + M.tail s)) (i : ℕ) :
    row M c s t (some i) = rest M s t B i := by
  unfold rest row
  rw [matchDiag,mul_div_assoc', ← tsum_mul_left]
  congr 1
  apply tsum_congr
  intro j
  simp only [term,r]
  ring

theorem fromTrace {h R : ℝ} {d j : ℕ} (L : Law) (n s k b g : ℕ) (a : ℝ)
    (A B : Pair → ℂ) (hn : L.m ≤ n) (big : 13 ≤ n) (seed : delta (L.box n) ≤ 1/1120)
    (large : 2^(j+1)*(8*n) ≤ s) (ha : 0 < a) (size : (n:ℝ)*a ≤ R) (time : h ≤ (k:ℝ)*a)
    (hb : 0 < b) (hg : 0 < g) (room : 2*(b+k*d)+g ≤ s) :
    let M := L.S s s s
    let c := difference M A k
    let t := b+k*d
    Summable (term M c s b) → Summable (term M c s t) → Summable (four M s t g B) →
    (∀ i, ‖B (diag i)‖ = (∑' l, c (some i,l) * r M l ^ t) / (1 + M.tail s)) →
    ∀ F, (∑' p, four M s t g B p) ≤ F → Data h R F d j (corr M c s b) (corr M c s t) := by
  intro M c t init fin sum mat F bound
  have hp : ∀ p, 0 ≤ c p := by intro p; unfold c difference; positivity
  have vac : c (none,none) = 0 := by simp [c,difference]
  obtain ⟨pos,hw,le⟩ := weightBound M c s b hp init
  refine ⟨L,n,s,k,b,g,a,weight M c s b,B,hn,big,seed,large,ha,size,time,hb,hg,
    pos,hw,le,room,sum,bound,?_⟩
  apply le_of_eq
  rw [rows M c s t fin, firstRow M c s b k d vac fin]
  exact congrArg (_ + ·) (tsum_congr (folded M c s t B mat))

#print axioms split
#print axioms rows
#print axioms firstRow
#print axioms weightBound
#print axioms folded
#print axioms fromTrace
end YMSameBox
