import EuLawLean.Agriculture.LessFavouredAreasAustria1995

/-! Concrete cases for Directive 95/212/EC. -/

open EuLaw.Agriculture.LessFavouredAreasAustria1995

-- Art. 1: the three categories and Annexes.
#guard categories.length == 3
#guard annexes.length == 3
#guard annexFor .hill == "I"
#guard annexFor .specificHandicap == "III"

-- Art. 2: the addressee.
#guard addressee == "Republic of Austria"
