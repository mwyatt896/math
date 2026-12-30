import Std
namespace WilsonLength
variable {E : Type}

def budget : List (List E) → Nat
  | [] => 0
  | w :: ws => w.length + budget ws

/-- Both skein branches, with the inverse word formed by reversing
    edge order and changing every orientation. -/
def leaves (flip : E → E) (a : List E) : List (List E) → List (List E)
  | [] => [a]
  | b :: bs => leaves flip (a ++ b) bs ++
      leaves flip (a ++ b.reverse.map flip) bs

theorem conserved (flip : E → E) (a : List E) (bs : List (List E))
    (w : List E) (hw : w ∈ leaves flip a bs) :
    w.length = a.length + budget bs := by
  induction bs generalizing a with
  | nil =>
    simp [leaves] at hw
    simp [hw, budget]
  | cons b bs ih =>
    rw [leaves, List.mem_append] at hw
    rcases hw with h | h
    · simpa [budget, Nat.add_assoc] using ih _ h
    · simpa [budget, Nat.add_assoc] using ih _ h

theorem atMostTwelve (flip : E → E) (a : List E) (bs : List (List E))
    (bound : budget (a :: bs) ≤ 12) (w : List E) (hw : w ∈ leaves flip a bs) :
    w.length ≤ 12 := by
  rw [conserved flip a bs w hw]
  exact bound

theorem threePlaquettes (flip : E → E) (a b c w : List E)
    (ha : a.length ≤ 4) (hb : b.length ≤ 4) (hc : c.length ≤ 4)
    (hw : w ∈ leaves flip a [b,c]) : w.length ≤ 12 := by
  apply atMostTwelve flip a [b,c] _ w hw
  simp only [budget]
  omega

#print axioms conserved
#print axioms atMostTwelve
#print axioms threePlaquettes
end WilsonLength
namespace WilsonLength
theorem fourTriples {E : Type} (flip : E → E) (a b c d w : List E)
    (ha : a.length ≤ 3) (hb : b.length ≤ 3) (hc : c.length ≤ 3) (hd : d.length ≤ 3)
    (hw : w ∈ leaves flip a [b,c,d]) : w.length ≤ 12 := by
  apply atMostTwelve flip a [b,c,d] _ w hw
  simp only [budget]
  omega
#print axioms fourTriples
end WilsonLength
