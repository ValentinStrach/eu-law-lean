import EuLawLean.Customs.CanaryIndustrial

/-!
# Tests for Regulation (EU) 2021/2048: suspension of CCT duties on industrial imports into
the Canary Islands

Concrete cases: the 2022-2031 period, the 24-month use condition, the Annex code list,
the withdrawal limit of Art. 4 and the dates of Art. 6.
-/

namespace EuLaw.Customs.CanaryIndustrial

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 6: the application period.
#guard inApplicationPeriod ⟨2022, 1, 1⟩ == true
#guard inApplicationPeriod ⟨2031, 12, 31⟩ == true
#guard inApplicationPeriod ⟨2021, 12, 31⟩ == false
#guard inApplicationPeriod ⟨2032, 1, 1⟩ == false

-- Art. 1: the use condition.
#guard capitalUseOk 24 == true
#guard capitalUseOk 23 == false

-- Annexes: the code list.
#guard suspensionCodes.length == 58
#guard inAnnex "84186100" == true
#guard inAnnex "40112084" == false

-- Art. 4: withdrawal and guarantees.
#guard withdrawalOk 12 == true
#guard withdrawalOk 13 == false
#guard guaranteeFate true true == .collected
#guard guaranteeFate false true == .released
#guard guaranteeFate true false == .released

-- Art. 6: entry into force on the third day after publication of 25 November 2021.
#guard entryDate == ⟨2021, 11, 28⟩

end EuLaw.Customs.CanaryIndustrial
