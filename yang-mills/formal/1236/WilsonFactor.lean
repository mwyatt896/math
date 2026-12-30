import Std
namespace WilsonFactor
abbrev Tag := BitVec 3
variable {α : Type} (tag : α → Tag)

def charge : List α → Tag
  | [] => 0
  | x :: xs => tag x ^^^ charge xs

theorem chargeAppend (xs ys : List α) :
    charge tag (xs ++ ys) = charge tag xs ^^^ charge tag ys := by
  induction xs with
  | nil => simp [charge]
  | cons x xs ih => simp [charge, ih, BitVec.xor_assoc]

theorem chargePerm {xs ys : List α} (p : xs.Perm ys) :
    charge tag xs = charge tag ys := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp [charge, ih]
  | swap x y xs => simp only [charge, ← BitVec.xor_assoc]; rw [BitVec.xor_comm (tag y) (tag x)]
  | trans _ _ ih jh => exact ih.trans jh

/-- Only lists of length at least four need the short extraction lemma. -/
def ShortExtraction : Prop :=
  ∀ xs : List α, 4 ≤ xs.length → ∃ b rest : List α,
    xs.Perm (b ++ rest) ∧ 0 < b.length ∧ b.length ≤ 4 ∧ charge tag b = 0

theorem factor (extract : ShortExtraction tag) (xs : List α)
    (hz : charge tag xs = 0) :
    ∃ blocks : List (List α), xs.Perm blocks.flatten ∧
      ∀ b ∈ blocks, 0 < b.length ∧ b.length ≤ 4 ∧ charge tag b = 0 := by
  by_cases h : 4 ≤ xs.length
  · obtain ⟨b, rest, hp, hb, hu, hzero⟩ := extract xs h
    have hr : charge tag rest = 0 := by
      rw [chargePerm tag hp, chargeAppend, hzero] at hz
      simpa using hz
    have hlt : rest.length < xs.length := by
      have he := hp.length_eq
      rw [List.length_append] at he
      omega
    obtain ⟨bs, pp, ok⟩ := factor extract rest hr
    refine ⟨b :: bs, hp.trans (pp.append_left b), ?_⟩
    intro c hc
    rcases List.mem_cons.mp hc with rfl | hc
    · exact ⟨hb, hu, hzero⟩
    · exact ok c hc
  · cases xs with
    | nil => exact ⟨[], List.Perm.refl [], by simp⟩
    | cons x ys =>
      refine ⟨[x :: ys], by simp, ?_⟩
      intro c hc
      have he : c = x :: ys := by simpa using hc
      subst c
      exact ⟨by simp, by omega, hz⟩
termination_by xs.length

#print axioms chargeAppend
#print axioms chargePerm
#print axioms factor
set_option maxHeartbeats 8000000 in
theorem dependent (a b c d : Tag) :
    a = 0 ∨ b = 0 ∨ c = 0 ∨ d = 0 ∨
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d ∨
    a ^^^ b = c ∨ a ^^^ b = d ∨ a ^^^ c = d ∨ b ^^^ c = d ∨
    a ^^^ b ^^^ c = d := by
  decide +revert +kernel

#print axioms dependent
theorem extraction : ShortExtraction tag := by
  intro xs h
  match xs with
  | a::b::c::d::ts =>
    rcases dependent (tag a) (tag b) (tag c) (tag d) with e | e | e | e | e | e | e | e | e | e | e | e | e | e | e
    · refine ⟨[a], b::c::d::ts, (List.Perm.refl _), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[b], a::c::d::ts, (List.Perm.trans (List.Perm.swap b a (c::d::ts)) (List.Perm.refl _)), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[c], a::b::d::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.swap c b (d::ts))) (List.Perm.trans (List.Perm.swap c a (b::d::ts)) (List.Perm.refl _))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[d], a::b::c::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.cons b (List.Perm.swap d c (ts)))) (List.Perm.trans (List.Perm.cons a (List.Perm.swap d b (c::ts))) (List.Perm.trans (List.Perm.swap d a (b::c::ts)) (List.Perm.refl _)))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,b], c::d::ts, (List.Perm.refl _), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,c], b::d::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.swap c b (d::ts))) (List.Perm.refl _)), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,d], b::c::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.cons b (List.Perm.swap d c (ts)))) (List.Perm.trans (List.Perm.cons a (List.Perm.swap d b (c::ts))) (List.Perm.refl _))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[b,c], a::d::ts, (List.Perm.trans (List.Perm.swap b a (c::d::ts)) (List.Perm.trans (List.Perm.cons b (List.Perm.swap c a (d::ts))) (List.Perm.refl _))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[b,d], a::c::ts, (List.Perm.trans (List.Perm.swap b a (c::d::ts)) (List.Perm.trans (List.Perm.cons b (List.Perm.cons a (List.Perm.swap d c (ts)))) (List.Perm.trans (List.Perm.cons b (List.Perm.swap d a (c::ts))) (List.Perm.refl _)))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[c,d], a::b::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.swap c b (d::ts))) (List.Perm.trans (List.Perm.swap c a (b::d::ts)) (List.Perm.trans (List.Perm.cons c (List.Perm.cons a (List.Perm.swap d b (ts)))) (List.Perm.trans (List.Perm.cons c (List.Perm.swap d a (b::ts))) (List.Perm.refl _))))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,b,c], d::ts, (List.Perm.refl _), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,b,d], c::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.cons b (List.Perm.swap d c (ts)))) (List.Perm.refl _)), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,c,d], b::ts, (List.Perm.trans (List.Perm.cons a (List.Perm.swap c b (d::ts))) (List.Perm.trans (List.Perm.cons a (List.Perm.cons c (List.Perm.swap d b (ts)))) (List.Perm.refl _))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[b,c,d], a::ts, (List.Perm.trans (List.Perm.swap b a (c::d::ts)) (List.Perm.trans (List.Perm.cons b (List.Perm.swap c a (d::ts))) (List.Perm.trans (List.Perm.cons b (List.Perm.cons c (List.Perm.swap d a (ts)))) (List.Perm.refl _)))), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
    · refine ⟨[a,b,c,d], ts, (List.Perm.refl _), by simp, by simp, ?_⟩
      simp only [charge]; try simp only [← BitVec.xor_assoc]
      simp [e]
  | [] | [_] | [_,_] | [_,_,_] => simp at h
theorem completeFactor (xs : List α) (hz : charge tag xs = 0) :
    ∃ blocks : List (List α), xs.Perm blocks.flatten ∧
      ∀ b ∈ blocks, 0 < b.length ∧ b.length ≤ 4 ∧ charge tag b = 0 :=
  factor tag (extraction tag) xs hz
#print axioms extraction
#print axioms completeFactor
end WilsonFactor
