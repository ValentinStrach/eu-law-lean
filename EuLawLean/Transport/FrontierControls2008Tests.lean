import EuLawLean.Transport.FrontierControls2008

/-!
# Regulation (EC) No 1100/2008: tests

Worked cases for `FrontierControls2008.lean`.
-/

namespace EuLaw.Transport.FrontierControls2008Tests

open EuLaw.Time EuLaw.Transport.FrontierControls2008

#guard !inScope false
#guard inScope true
#guard controlActions.length == 4
#guard isFrontierControl true true
#guard !isFrontierControl true false
#guard !frontierControlPermitted true
#guard frontierControlPermitted false
#guard !normalProcedure false
#guard annexes.length == 3
#guard entryOn publication == (⟨2008, 12, 4⟩ : Date)

end EuLaw.Transport.FrontierControls2008Tests
