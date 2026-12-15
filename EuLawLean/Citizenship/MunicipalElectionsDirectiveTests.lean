import EuLawLean.Citizenship.MunicipalElectionsDirective

/-! Tests for Directive (EU) 2026/1194 on municipal elections. -/

namespace EuLaw.Citizenship.MunicipalElectionsDirective

open EuLaw.Time

-- Arts. 3, 4, 7 and 10: conditions and means.
#guard entitled true true == true
#guard entitled false true == false
#guard residenceAllowed 5 5 == true
#guard residenceAllowed 5 6 == false
#guard votesInResidence true == true
#guard meanAvailable true == true

-- Arts. 8, 9 and 11: roll, registration and remedies.
#guard onRoll true == true
#guard mayBeRemoved true == true
#guard declaration ["nationality"] == true
#guard informed true == true
#guard remedyAvailable "appeal" == true

-- Art. 13: the 20 % threshold.
#guard thresholdBp == 2000
#guard derogationPossible 2001 == true
#guard derogationPossible 2000 == false
#guard derogationPossible 1900 == false

-- Arts. 14 and 15: reports and evaluation.
#guard reportYear 1 == 2032
#guard reportYear 2 == 2038

-- Arts. 18 and 19: repeal and entry into force.
#guard repealDate == ⟨2028, 6, 26⟩
#guard entryDate == ⟨2026, 6, 24⟩

end EuLaw.Citizenship.MunicipalElectionsDirective
