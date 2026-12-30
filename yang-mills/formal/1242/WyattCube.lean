import WyattProbe
import WyattPhysical
import YMSameTrace
open YangMills MeasureTheory Filter YMTraceBox YMTorus YMSameBox
open scoped Topology InnerProductSpace
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def pressure (N p : ℕ) (s : ℕ+) : ℝ :=
  Real.log (∫ U : Configuration g s, Real.exp (-(A.C.beta N p) * wilsonEnergy U)
    ∂(Measure.pi (fun _ => A.C.haar)))

def firstBox (R : ℕ+) (N p : ℕ) : Prop :=
  let n := R * A.C.denominator N
  16 * A.pressure N p n - A.pressure N p (n*2) ≤ 1/1120

structure Boxes (R : ℕ+) where
  law : ℕ → ℕ → Law
  available : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
    let p := A.order i
    let n := R * A.C.denominator N
    (law N p).m ≤ n.val ∧ 13 ≤ n.val ∧ A.firstBox R N p ∧
    (∀ s : ℕ+, (law N p).m ≤ s.val →
      (law N p).Z s.val s.val s.val s.val = A.pressure N p s)

def sideLength (N p : ℕ) := (A.C.period p * A.C.denominator N).val

def Match {R : ℕ+} (D : A.Boxes R) (d N p : ℕ) (u v w : ℝ) : Prop :=
  let s := A.sideLength N p
  let k := (A.C.denominator N).val
  let M := (D.law N p).S s s s
  ∃ (b gap : ℕ) (x B : Pair → ℂ),
    let c := difference M x k
    let t := b+k*d
    0 < b ∧ 0 < gap ∧ 2*t+gap ≤ s ∧
    Summable (term M c s b) ∧ Summable (term M c s t) ∧ Summable (four M s t gap B) ∧
    (∀ i, ‖B (diag i)‖ = (∑' l, c (some i,l) * r M l ^ t) / (1 + M.tail s)) ∧
    (∑' q, four M s t gap B q) ≤ w ∧ u = corr M c s b ∧ v = corr M c s t

theorem enough (R : ℕ+) (j : ℕ) :
    ∀ᶠ i in atTop, ∀ N : ℕ, 2^(j+1) * (8*(R * A.C.denominator N).val) ≤
      A.sideLength N (A.order i) := by
  have up := (A.C.periodStrict.comp A.strict).tendsto_atTop
  filter_upwards [up.eventually (eventually_ge_atTop (2^(j+1)*(8*R.val)))] with i hi
  intro N
  change 2^(j+1)*(8*(R.val*(A.C.denominator N).val)) ≤ ((A.C.period (A.order i)).val * (A.C.denominator N).val)
  simpa only [Function.comp_apply,mul_assoc] using
    Nat.mul_le_mul_right (A.C.denominator N).val hi

theorem atMesh {R : ℕ+} (D : A.Boxes R) (d j : ℕ) :
    ∀ᶠ i in atTop, ∀ᶠ N in atTop, ∀ u v w F,
      A.Match D d N (A.order i) u v w → w ≤ F → Data 1 R.val F d j u v := by
  filter_upwards [D.available,A.enough R j] with i known large
  filter_upwards [known] with N ok
  let p := A.order i
  let n := R * A.C.denominator N
  let k := (A.C.denominator N).val
  let L := D.law N p
  obtain ⟨mn,big,box,eq⟩ := ok
  change L.m ≤ n.val at mn
  have eq1 := eq n mn
  have eq2 := eq (n*2) (by change L.m ≤ n.val*2; omega)
  have seed : YMBoxPilot.delta (L.box n.val) ≤ 1/1120 := by
    change 16 * L.Z n.val n.val n.val n.val -
      L.Z (n*2).val (n*2).val (n*2).val (n*2).val ≤ _
    rw [show L.Z n.val n.val n.val n.val = _ from eq1,
        show L.Z (n*2).val (n*2).val (n*2).val (n*2).val = _ from eq2]
    exact box
  have hk : 0 < (k:ℝ) := by exact_mod_cast (A.C.denominator N).property
  have unit : (k:ℝ) * A.C.mesh N = 1 := mul_inv_cancel₀ hk.ne'
  have size : (n.val : ℝ) * A.C.mesh N ≤ R.val := by
    change ((R.val * k : ℕ) : ℝ) * _ ≤ _
    rw [Nat.cast_mul,mul_assoc,unit,mul_one]
  intro u v w F m bound
  obtain ⟨b,gap,x,B,hb,hg,space,init,fin,sum,mat,fourth,rfl,rfl⟩ := m
  exact fromTrace L n.val _ k b gap (A.C.mesh N) x B mn big seed (large N)
    (inv_pos.mpr hk) size unit.ge hb hg space init fin sum mat F (fourth.trans bound)

#print axioms enough
#print axioms atMesh
end WyattYM.Selection
