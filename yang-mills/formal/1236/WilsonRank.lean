import Std
namespace WilsonRank
abbrev Tag := BitVec 3
set_option maxHeartbeats 8000000 in
theorem dependent (a b c d : Tag) :
    a = 0 ∨ b = 0 ∨ c = 0 ∨ d = 0 ∨
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d ∨
    a ^^^ b = c ∨ a ^^^ b = d ∨ a ^^^ c = d ∨ b ^^^ c = d ∨
    a ^^^ b ^^^ c = d := by
  decide +revert +kernel
theorem sharp : ¬ ((1:Tag) = 0 ∨ (2:Tag) = 0 ∨ (4:Tag) = 0 ∨
    (1:Tag) = 2 ∨ (1:Tag) = 4 ∨ (2:Tag) = 4 ∨ (1:Tag) ^^^ 2 = 4) ∧
    (1:Tag) ^^^ 2 ^^^ 4 = 7 := by decide
#print axioms dependent
#print axioms sharp
end WilsonRank
