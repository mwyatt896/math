import Comparators.Existence.Solution
import WyattJoined

/- The actual proof from the pinned upstream solution. The selected run is
fixed once per group before choosing any volume sequence or observable. -/
set_option autoImplicit false
noncomputable section
open YangMills
namespace WyattYM

theorem realized (g : GaugeGroup) (simple : g.IsSimple) : Nonempty (Run g) :=
  fromJoint YangMills.jointExistence g simple

def useRun (g : GaugeGroup) (simple : g.IsSimple) (p : ℕ → ℕ)
    (hp : StrictMono p) : Selection g := selectRun (realized g simple) p hp

theorem constructed (g : GaugeGroup) (simple : g.IsSimple) (p : ℕ → ℕ)
    (hp : StrictMono p) : (useRun g simple p hp).Outcome :=
  integrate YangMills.jointExistence g simple p hp

#print axioms YangMills.jointExistence
#print axioms realized
#print axioms constructed
end WyattYM
