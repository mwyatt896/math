import Init

/-!
# Finite one-in-three gadgets

These local equivalences use exhaustive kernel reduction on Boolean inputs.
The activation rows have no yA port. Their conclusion only concerns yB and yC.
-/

namespace Gates

/-- Exactly one of the three entries is true. -/
abbrev one (a b c : Bool) : Prop := a.toNat + b.toNat + c.toNat = 1

abbrev copies (a0 a1 a2 b0 b1 b2 c0 c1 c2 : Bool) : Prop :=
  one a0 b2 c2 ∧ one a1 b1 c1 ∧ one a1 b2 c0 ∧
  one a2 b0 c2 ∧ one a2 b1 c2 ∧ one a2 b2 c1

/-- The six clauses impose one logical one-in-three row and equal copies. -/
theorem copies_iff : ∀ a0 a1 a2 b0 b1 b2 c0 c1 c2 : Bool,
    copies a0 a1 a2 b0 b1 b2 c0 c1 c2 ↔
      a0 = a1 ∧ a1 = a2 ∧ b0 = b1 ∧ b1 = b2 ∧ c0 = c1 ∧ c1 = c2 ∧
      one a0 b0 c0 := by
  decide +kernel

abbrev activate (xA xB xC yB yC zA zB zC : Bool) : Prop :=
  one xA zB yC ∧ one zA xB yC ∧ one xA yB zC ∧ one zA yB xC

/-- Under zero controls, choose one bit freely. The other visible bits follow. -/
theorem activate_zero_iff : ∀ xA xB xC yB yC : Bool,
    activate xA xB xC yB yC false false false ↔
      xA = xB ∧ xB = xC ∧ yB = (!xA) ∧ yC = (!xA) := by
  decide +kernel

/-- Under one-hot controls, the unique assignment on the five remaining ports
is the corresponding control bit at each port. -/
theorem activate_one_iff : ∀ xA xB xC yB yC zA zB zC : Bool,
    one zA zB zC →
      (activate xA xB xC yB yC zA zB zC ↔
        xA = zA ∧ xB = zB ∧ xC = zC ∧ yB = zB ∧ yC = zC) := by
  decide +kernel

end Gates

#print axioms Gates.copies_iff
#print axioms Gates.activate_zero_iff
#print axioms Gates.activate_one_iff
