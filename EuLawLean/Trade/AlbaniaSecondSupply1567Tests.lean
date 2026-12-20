import EuLawLean.Trade.AlbaniaSecondSupply1567

/-!
# Tests for the second emergency supply to Albania

Concrete cases for Council Regulation (EEC) No 1567/92, checked with `#guard`.
-/

namespace EuLaw.Trade.AlbaniaSecondSupply1567

open EuLaw.Time

-- Art. 5: entry into force on the publication day, 20 June 1992.
#guard entryDate == ⟨1992, 6, 20⟩

-- Art. 1: the 45 million ECU limit at its boundary, ten million above the first measure.
#guard withinBudget 45000000 == true
#guard withinBudget 45000001 == false
#guard maxEcu == firstMeasureEcu + 10000000

-- Art. 2(3): direct agreement only when urgent.
#guard procedureAllowed false .directAgreement == false
#guard procedureAllowed true .directAgreement == true

end EuLaw.Trade.AlbaniaSecondSupply1567
