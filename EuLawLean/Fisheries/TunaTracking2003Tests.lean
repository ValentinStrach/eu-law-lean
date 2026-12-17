import EuLawLean.Fisheries.TunaTracking2003

/-!
# Regulation (EC) No 882/2003: tests

Worked cases for `TunaTracking2003.lean`.
-/

namespace EuLaw.Fisheries.TunaTracking2003Tests

open EuLaw.Time EuLaw.Fisheries.TunaTracking2003

#guard isTuna true false
#guard !isTuna true true
#guard !isTuna false false
#guard holdFor .dolphinSafe != holdFor .notDolphinSafe
#guard 72 == 3 * 24
#guard 3 < transmissionDays
#guard annexes.length == 2
#guard entryOn publication == (⟨2003, 5, 24⟩ : Date)

end EuLaw.Fisheries.TunaTracking2003Tests
