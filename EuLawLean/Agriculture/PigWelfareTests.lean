import EuLawLean.Agriculture.PigWelfare

/-! Concrete cases for Directive 2008/120/EC. -/

open EuLaw.Agriculture.PigWelfare
open EuLaw.Time

-- Art. 3(1): the space table.
#guard spaceFor 10 == 15
#guard spaceFor 11 == 20
#guard spaceFor 110 == 65
#guard spaceFor 111 == 100
#guard spaceFor 200 == 100

-- Art. 3(1)(b): the group adjustments.
#guard areaFactorPercent 5 == 110
#guard areaFactorPercent 40 == 90
#guard sowArea 5 == 247
#guard sowArea 40 == 202

-- Annex I: openings and widths.
#guard slatOpenings == [11, 14, 18, 20]

-- Art. 3(4) and (9): derogation and dates.
#guard mayKeepIndividually 10 == false
#guard tetherBan.toDays < fullApplication.toDays
