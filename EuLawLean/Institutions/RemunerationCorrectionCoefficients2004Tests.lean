import EuLawLean.Institutions.RemunerationCorrectionCoefficients2004

/-!
# Regulation (EC, Euratom) No 857/2004: tests

Worked cases for `RemunerationCorrectionCoefficients2004.lean`. Amounts in euro cents.
-/

namespace EuLaw.Institutions.RemunerationCorrectionCoefficients2004Tests

open EuLaw.Time EuLaw.Institutions.RemunerationCorrectionCoefficients2004

-- Art. 1: the ten figures as printed.
#guard Place.all.map coefficientTenths == [880, 888, 775, 819, 761, 776, 880, 724, 849, 838]
#guard coefficientBp .slovakia == 8380

-- Art. 1 with Staff Regulations Art. 64: EUR 5 000,00 a month paid in Warsaw (72,4 %).
#guard corrected 500000 .poland == 362000
-- The same amount in Prague (88,8 %) and in Nicosia and Valletta (88,0 %).
#guard corrected 500000 .czechRepublic == 444000
#guard corrected 500000 .cyprus == corrected 500000 .malta
-- Rounding down to the cent: EUR 1 234,57 in Riga (76,1 %) gives 939,50 (939,507...).
#guard corrected 123457 .latvia == 93950

-- The mechanism on the current AD 5 step 1 basic salary (2025 table, illustration only).
#guard (correctedBasicSalary ⟨.AD, 5⟩ 1 .poland).isSome
#guard correctedBasicSalary ⟨.AD, 5⟩ 1 .poland ==
  (EuLaw.Institutions.StaffRegulations.basicSalary ⟨.AD, 5⟩ 1).map (corrected · .poland)
-- No step 6 exists, so nothing to correct.
#guard correctedBasicSalary ⟨.AD, 5⟩ 6 .poland == none

-- Art. 2: published 30 April 2004, in force and effective on 1 May 2004.
#guard entryIntoForceDate == (⟨2004, 5, 1⟩ : Date)
#guard appliesAsWritten ⟨2004, 4, 30⟩ == false
#guard appliesAsWritten ⟨2004, 5, 1⟩ == true

-- Period actually governed: an official in Tallinn in April, May, June and July 2004.
#guard governingCoefficient .estonia ⟨2004, 4, 30⟩ == none
#guard governingCoefficient .estonia ⟨2004, 5, 15⟩ == some 775
#guard governingCoefficient .estonia ⟨2004, 6, 30⟩ == some 775
#guard governingCoefficient .estonia ⟨2004, 7, 1⟩ == some 795
-- Bratislava jumped from 83,8 % to 90,9 % on 1 July 2004.
#guard governingCoefficient .slovakia ⟨2004, 7, 1⟩ == some 909
-- Art. 1 as written still reads as applying in December 2026.
#guard appliesAsWritten ⟨2026, 12, 24⟩ == true

end EuLaw.Institutions.RemunerationCorrectionCoefficients2004Tests
