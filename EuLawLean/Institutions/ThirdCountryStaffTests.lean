import EuLawLean.Institutions.ThirdCountryStaff

/-!
# Tests for Regulation No 3019/87: officials in third countries

Concrete cases: the weighted value, the living-conditions scale, the additional
allowance, the leave and the retraining limits.
-/

namespace EuLaw.Institutions.ThirdCountryStaff

-- Annex X, Art. 10(1): the weighted value.
#guard doubledValue 4 4 4 4 4 == 32
#guard doubledValue 0 0 0 0 0 == 0
#guard doubledValue 0 0 0 4 0 == 4

-- Annex X, Art. 10(1): the scale.
#guard livingConditionsPct 0 == 10
#guard livingConditionsPct 4 == 15
#guard livingConditionsPct 5 == 20
#guard livingConditionsPct 11 == 25
#guard livingConditionsPct 32 == 35

-- Annex X, Art. 10(2): the additional allowance.
#guard additionalPct false false false == 0
#guard additionalPct true true false == 5
#guard additionalPct true true true == 10

-- Annex X, Arts. 6, 7 and 9: the leave.
#guard incompleteMonthHalves 15 == 5
#guard incompleteMonthHalves 16 == 10
#guard maxRestLeave < minConsecutive

-- Annex X, Arts. 3 and 13: the limits.
#guard retrainingMaxYears == 4
#guard councilDeadlineMonths false == 1
#guard councilDeadlineMonths true == 2

end EuLaw.Institutions.ThirdCountryStaff
