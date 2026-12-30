import YMJointWilson
import YMSwapNonnegative

open MeasureTheory Function Finset YMRotations Metric YMLiftCost YMJointWilson
noncomputable section
namespace WyattHaar
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {E P : Type} [DecidableEq E] [Fintype P]

def char (i : E) (L : List (Square E)) : ℝ :=
  (L.map fun S => if i ∈ edges S then (-1:ℝ) else 1).prod

def raw (L : List (Square E)) (U : E → Q) := (L.map fun S => trace S U).prod

theorem parity (i : E) (L : List (Square E)) (U : E → Q) :
    raw L (move i U) = char i L * raw L U := by
  induction L with
  | nil => simp [raw,char]
  | cons S L ih =>
    change trace S (move i U) * raw L (move i U) =
      ((if i ∈ edges S then (-1:ℝ) else 1) * char i L) * (trace S U * raw L U)
    rw [ih]
    by_cases h : i ∈ edges S
    · rw [if_pos h, show trace S (move i U) = -trace S U from flip S i h U]; ring
    · rw [if_neg h, unchanged S i h]; ring

def avg (j : E) (f : (E → Q) → ℝ) (U : E → Q) :=
  ∫ u, f (update U j u) ∂YMHaar.normalized Q

def trim : List E → ((E → Q) → ℝ) → ((E → Q) → ℝ)
  | [], f => f
  | j::L, f => fun U => trim L f U - avg j (trim L f) U

theorem avgFlip (i j : E) (f : (E → Q) → ℝ) (s : ℝ)
    (hf : ∀ U, f (move i U) = s * f U) (U : E → Q) :
    avg j f (move i U) = s * avg j f U := by
  unfold avg
  rw [← integral_const_mul]
  by_cases h : i = j
  · subst j
    have he := integral_mul_left_eq_self (μ := YMHaar.normalized Q)
      (fun v => f (update U i v)) z
    simp only [move,update_idem]
    rw [← he]
    apply integral_congr_ae
    filter_upwards with v
    simpa only [move,update_self,update_idem] using hf (update U i v)
  apply integral_congr_ae
  filter_upwards with v
  rw [← hf]
  simp only [move,update_of_ne h]
  rw [update_comm (Ne.symm h)]

theorem trimmed (i : E) (J : List E) (L : List (Square E)) (U : E → Q) :
    trim J (raw L) (move i U) = char i L * trim J (raw L) U := by
  induction J generalizing U with
  | nil => exact parity i L U
  | cons j J ih =>
    simp only [trim]
    rw [ih, avgFlip i j (trim J (raw L)) (char i L) (fun V => by
      exact ih V), mul_sub]

variable (a b c d : P → E) (β : ℝ)
theorem flipResidual (i j : E) (h : i ≠ j)
    (far : ∀ p, j ∈ YMColumn.faces a b c d p → i ∉ YMColumn.faces a b c d p)
    (L : List (Square E)) (U : E → Q) :
    r a b c d β j (raw L) (move i U) = char i L * r a b c d β j (raw L) U := by
  unfold r predict
  rw [parity, mul_sub, ← integral_const_mul]
  congr 1
  unfold move
  rw [farLink a b c d β j i far]
  apply integral_congr_ae
  filter_upwards with v
  rw [← parity]
  simp only [move,update_of_ne h]
  rw [update_comm h.symm]

variable [Fintype E]
def witness (out f : (E → Q) → ℝ) (U : E → Q) :=
  f U * Real.exp (out U - score a b c d β U)

omit [DecidableEq E] [Fintype E] in
theorem cancel (out f : (E → Q) → ℝ) (U : E → Q) :
    witness a b c d β out f U * Real.exp (score a b c d β U) = f U * Real.exp (out U) := by
  rw [witness,mul_assoc,← Real.exp_add,sub_add_cancel]

theorem mismatch (i j : E) (h : i ≠ j)
    (far : ∀ p, j ∈ YMColumn.faces a b c d p → i ∉ YMColumn.faces a b c d p)
    (J : List E) (L K : List (Square E)) (sign : char i L * char i K = -1)
    (out : (E → Q) → ℝ) (blind : ∀ U v, out (update U i v) = out U) :
    (∫ U, witness a b c d β out (trim J (raw L)) U * r a b c d β j (raw K) U
      ∂μ a b c d β) = 0 := by
  let W := witness a b c d β out (trim J (raw L))
  let H := fun U => W U * r a b c d β j (raw K) U * Real.exp (score a b c d β U)
  change (∫ U, W U * r a b c d β j (raw K) U
    ∂YMMeasure.law (YMHaar.normalized (E → Q)) (score a b c d β)) = 0
  rw [YMLaw.integral_law _ _ (score_cont a b c d β)]
  have odd (U : E → Q) : H (move i U) = -H U := by
    unfold H W
    rw [mul_right_comm,cancel,trimmed,flipResidual a b c d β i j h far,
      show out (move i U) = out U from blind _ _,mul_right_comm (witness a b c d β out _ U),cancel]
    linear_combination (trim J (raw L) U * Real.exp (out U) * r a b c d β j (raw K) U) * sign
  obtain ⟨hm,he⟩ := invariance i
  have eq := hm.integral_comp he H
  simp only [odd, integral_neg] at eq
  have hz : (∫ U, H U ∂YMHaar.normalized (E → Q)) = 0 := by linarith
  change (∫ U, H U ∂YMHaar.normalized (E → Q)) / _ = 0
  rw [hz,zero_div]

omit [Fintype E] [DecidableEq E] in
theorem rawCont (L : List (Square E)) : Continuous (raw L) := by
  induction L with
  | nil => exact continuous_const (y := (1:ℝ))
  | cons S L ih =>
    have ht : Continuous (trace S) :=
      (continuous_coord 0).comp (YMAction.continuous_plaquette S.a S.b S.c S.d)
    exact ht.mul ih

theorem avgCont (j : E) (f : (E → Q) → ℝ) (hf : Continuous f) :
    Continuous (avg j f) := by
  have hc : Continuous (Function.uncurry (fun (U : E → Q) (v : Q) => f (update U j v))) := hf.comp (continuous_update j)
  unfold avg
  simpa only [Measure.restrict_univ] using
    (continuous_parametric_integral_of_continuous (μ := YMHaar.normalized Q)
      hc isCompact_univ)

theorem trimCont (J : List E) (f : (E → Q) → ℝ) (hf : Continuous f) :
    Continuous (trim J f) := by
  induction J with
  | nil => exact hf
  | cons j J ih => exact ih.sub (avgCont j _ ih)

theorem trimZero (J : List E) (f : (E → Q) → ℝ) (hf : Continuous f)
    (i : E) (hi : i ∈ J) (U : E → Q) : avg i (trim J f) U = 0 := by
  induction J generalizing U with
  | nil => simp at hi
  | cons j J ih =>
    have ht := trimCont J f hf
    have hu : Continuous (fun v : Q => update U i v) := continuous_const.update i continuous_id
    have h1 := YMReference.ic (YMHaar.normalized Q) (ht.comp hu)
    have h2 := YMReference.ic (YMHaar.normalized Q) ((avgCont j _ ht).comp hu)
    simp only [Function.comp_def] at h1 h2
    change (∫ v, trim J f (update U i v) - avg j (trim J f) (update U i v)
      ∂YMHaar.normalized Q) = 0
    rw [integral_sub h1 h2,sub_eq_zero]
    by_cases e : i = j
    · subst j
      simp [avg,update_idem]
    have hi' : i ∈ J := (List.mem_cons.mp hi).resolve_left e
    have hp : Continuous (fun z : Q × Q => update (update U i z.1) j z.2) :=
      (hu.comp continuous_fst).update j continuous_snd
    have hint := YMReference.ic ((YMHaar.normalized Q).prod (YMHaar.normalized Q)) (ht.comp hp)
    simp only [Function.comp_def] at hint
    change avg i (trim J f) U = ∫ v, ∫ w, trim J f (update (update U i v) j w)
      ∂YMHaar.normalized Q ∂YMHaar.normalized Q
    rw [ih hi' U,integral_integral_swap hint]
    symm
    calc
      _ = ∫ w, avg i (trim J f) (update U j w) ∂YMHaar.normalized Q := by
        apply integral_congr_ae
        filter_upwards with w
        unfold avg
        apply integral_congr_ae
        filter_upwards with v
        rw [update_comm (Ne.symm e)]
      _ = 0 := by simp only [ih hi',integral_zero]

theorem missing (J : List E) (L : List (Square E))
    (i : E) (hi : i ∈ J) (out g : (E → Q) → ℝ)
    (ho : Continuous out) (hg : Continuous g)
    (blind : ∀ U v, out (update U i v) = out U)
    (bg : ∀ U v, g (update U i v) = g U) :
    (∫ U, witness a b c d β out (trim J (raw L)) U * g U ∂μ a b c d β) = 0 := by
  let W := witness a b c d β out (trim J (raw L))
  let H := fun U => W U * g U * Real.exp (score a b c d β U)
  have hs := score_cont a b c d β
  have hw : Continuous W := (trimCont J _ (rawCont L)).mul (ho.sub hs).rexp
  have hc : Continuous H := (hw.mul hg).mul hs.rexp
  have hz (U : E → Q) : (∫ v, H (update U i v) ∂YMHaar.normalized Q) = 0 := by
    simp only [H,W,mul_right_comm (witness a b c d β out _ _) (g _),cancel,blind,bg]
    rw [integral_mul_const,integral_mul_const]
    have zz := trimZero J _ (rawCont L) i hi U
    unfold avg at zz
    rw [zz,zero_mul,zero_mul]
  change (∫ U, W U * g U ∂YMMeasure.law (YMHaar.normalized (E → Q)) (score a b c d β)) = 0
  rw [YMLaw.integral_law _ _ hs,resample i H hc]
  simp only [hz,integral_zero,zero_div]
#print axioms parity
#print axioms avgFlip
#print axioms trimmed
#print axioms flipResidual
#print axioms cancel
#print axioms mismatch
#print axioms rawCont
#print axioms avgCont
#print axioms trimCont
#print axioms trimZero
#print axioms missing
end WyattHaar
