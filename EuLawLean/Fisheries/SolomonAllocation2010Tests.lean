import EuLawLean.Fisheries.SolomonAllocation2010

/-!
# Regulation (EU) No 621/2010: tests

Worked cases for `SolomonAllocation2010.lean`.
-/

namespace EuLaw.Fisheries.SolomonAllocation2010Tests

open EuLaw.Time EuLaw.Fisheries.SolomonAllocation2010

#guard spainPct + francePct == 100
#guard spainPct == 3 * francePct
#guard share 100 spainPct + share 100 francePct == 100
#guard entryOn publication == entryDate
#guard appliesFrom < entryOn publication
#guard entryDate.toDays - appliesFrom.toDays == 287

end EuLaw.Fisheries.SolomonAllocation2010Tests
