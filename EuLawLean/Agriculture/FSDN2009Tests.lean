import EuLawLean.Agriculture.FSDN2009

/-!
# Regulation (EC) No 1217/2009: tests

Worked cases for `FSDN2009.lean`.
-/

namespace EuLaw.Agriculture.FSDN2009Tests

open EuLaw.Time EuLaw.Agriculture.FSDN2009

#guard networkAcronym == "FSDN"
#guard !topicAllowed ⟨2026, 12, 19⟩
#guard topicAllowed ⟨2026, 12, 20⟩
#guard retrievalDate < noNewTopicsUntil
#guard definitionNumbers.length == 13
#guard committeeCount 27 == 27
#guard allUnique [101, 102, 103]
#guard !allUnique [101, 102, 102]
#guard reportingYearStart.addMonths 12 == (⟨2024, 1, 1⟩ : Date)

end EuLaw.Agriculture.FSDN2009Tests
