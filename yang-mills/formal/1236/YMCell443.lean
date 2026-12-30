import YMCell
set_option maxHeartbeats 80000000
set_option maxRecDepth 32000
namespace YMCell
theorem validated443 : audit (443/1000) YMFit.cells443 = true := by decide +kernel
#print axioms validated443
end YMCell
