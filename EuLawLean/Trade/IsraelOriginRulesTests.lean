import EuLawLean.Trade.IsraelOriginRules

/-!
# Tests for Regulation (EEC) No 2229/91: EEC-Israel origin rules

Concrete cases: the heading rule, the insufficient operations, the value percentages, the
vessel thresholds and the application date.
-/

namespace EuLaw.Trade.IsraelOriginRules

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Decision, Art. 3: the heading rule and the insufficient operations.
#guard differentHeading 7208 7207 == true
#guard differentHeading 7208 7208 == false
#guard insufficientOperations.length == 8
#guard insufficient "slaughter of animals" == true
#guard confersOrigin true true == false
#guard confersOrigin true false == true

-- Decision, Art. 4: the value percentages.
#guard withinMax (nonOriginatingPercent 40 100) 40 == true
#guard withinMax (nonOriginatingPercent 41 100) 40 == false
#guard withinMax (nonOriginatingPercent 15 100) 15 == true
#guard withinMax (nonOriginatingPercent 16 100) 15 == false

-- Decision, Art. 5: the vessel thresholds.
#guard ownershipThreshold == 50
#guard crewThreshold == 75

-- Regulation, Art. 2: the dates.
#guard entryDate == ⟨1991, 8, 1⟩
#guard appliesFrom == ⟨1992, 1, 1⟩

end EuLaw.Trade.IsraelOriginRules
