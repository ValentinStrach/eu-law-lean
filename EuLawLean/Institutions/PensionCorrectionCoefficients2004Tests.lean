import EuLawLean.Institutions.PensionCorrectionCoefficients2004

/-!
# Tests for Regulation (EC, Euratom) No 856/2004: transfer and pension coefficients

Worked cases: the two tables (Art. 1(1) and 1(2)), the Annex XIII Art. 20(2) average and its
floor, pensions paid in May 2004 to pensioners in several States, transfers under Annex VII
Art. 17(3) and the dates (Art. 2, and the replacement by Regulation 31/2005).
-/

namespace EuLaw.Institutions.PensionCorrectionCoefficients2004Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.MemberState
open EuLaw.Institutions.PensionCorrectionCoefficients2004

-- Art. 1(1): sample transfer coefficients.
#guard transferCoefficient (.state denmark) == some 1301
#guard transferCoefficient .unitedKingdom == some 1126
#guard transferCoefficient (.state latvia) == some 593
#guard transferCoefficient (.state belgium) == none

-- Art. 1(2): sample pension coefficients.
#guard pensionCoefficient (.state france) == some 1165
#guard pensionCoefficient (.state greece) == some 1000
#guard pensionCoefficient (.state poland) == some 1000
#guard pensionCoefficient (.state luxembourg) == none

-- Art. 1: the order of the act ends with the ten acceding States.
#guard listed.drop 13 == acceding2004

-- Annex XIII Art. 20(2): Ireland, 80 % of 123,3 and 20 % of 112,1 gives 121,1.
#guard averageCoefficient 80 1233 1121 == 1211
-- Annex XIII Art. 20(1): Portugal, 80 % of 95,0 and 20 % of 89,8 gives 94,0, raised to 100.
#guard averageCoefficient 80 950 898 == 1000
-- Annex XIII Art. 20(2): the same Irish figures under the 60/40 band of 1 May 2005.
#guard averageCoefficient 60 1233 1121 == 1188
-- Annex XIII Art. 20(2): from 1 May 2008 only point (b) counts.
#guard averageCoefficient 0 1233 1121 == 1121
#guard remunerationWeight ⟨2004, 6, 15⟩ == some 80
#guard remunerationWeight ⟨2007, 9, 1⟩ == some 20
#guard remunerationWeight ⟨2004, 4, 30⟩ == none

-- A retired official in London with a pension of EUR 3 000,00 in May 2004: EUR 4 026,00.
#guard adjustedPension 300000 .unitedKingdom == 402600
-- The same pension in Athens stays at EUR 3 000,00 (floor of 100).
#guard adjustedPension 300000 (.state greece) == 300000
-- And in Brussels, where no coefficient applies.
#guard adjustedPension 300000 (.state belgium) == 300000
-- A pension of EUR 2 345,67 in Copenhagen: x 134,6 %, rounded down.
#guard adjustedPension 234567 (.state denmark) == 315727

-- Annex VII Art. 17(3): EUR 500,00 for a child at school in Warsaw, sent by an official in
-- Brussels (no coefficient, so 100): EUR 298,00.
#guard transferredAmount 50000 1000 (.state poland) == some 29800
-- The same transfer to Stockholm: EUR 545,00.
#guard transferredAmount 50000 1000 (.state sweden) == some 54500
-- An official serving in Copenhagen (remuneration coefficient taken as 135,7) sending
-- EUR 500,00 to Germany: 102,1 / 135,7, EUR 376,19.
#guard transferredAmount 50000 1357 (.state germany) == some 37619
-- No coefficient is given for a transfer to Luxembourg.
#guard transferredAmount 50000 1000 (.state luxembourg) == none

-- Art. 2: entry into force on 1 May 2004.
#guard entryIntoForceDate == ⟨2004, 5, 1⟩
-- Periods in which the tables governed.
#guard art1_2Governs ⟨2004, 6, 30⟩ == true
#guard art1_2Governs ⟨2004, 7, 1⟩ == false
#guard art1_1Governs ⟨2004, 12, 31⟩ == true
#guard art1_1Governs ⟨2005, 1, 1⟩ == false
#guard art1_1Governs ⟨2004, 4, 30⟩ == false

end EuLaw.Institutions.PensionCorrectionCoefficients2004Tests
