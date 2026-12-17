import EuLawLean.Agriculture.PigInvestmentAids

/-!
# Regulation (EEC) No 1945/81: tests

Worked cases for `PigInvestmentAids.lean`: the 550 and 1 000 limits, the 35 % feedingstuffs
share and the entry date.
-/

namespace EuLaw.Agriculture.PigInvestmentAidsTests

open EuLaw.Time EuLaw.Agriculture.PigInvestmentAids

/-! ## Art. 1: limits -/

#guard limitPlaces false == 550
#guard limitPlaces true == 1000
#guard aidAllowed 450 100 false
#guard !aidAllowed 450 101 false
#guard aidAllowed 900 100 true
#guard !aidAllowed 900 101 true
#guard !aidAllowed 900 100 false
-- A new farm with no existing places: 550 places allowed, 551 refused.
#guard aidAllowed 0 550 false
#guard !aidAllowed 0 551 false

/-! ## Art. 2: feedingstuffs -/

#guard feedingstuffsShareOk 35
#guard !feedingstuffsShareOk 34
#guard feedingstuffsShareOk 100

/-! ## Art. 3: entry into force -/

#guard publication == ⟨1981, 7, 20⟩
#guard entryDeadline [] publication == (⟨1981, 7, 23⟩ : Date).toDays
#guard adoptionDate < publication

end EuLaw.Agriculture.PigInvestmentAidsTests
