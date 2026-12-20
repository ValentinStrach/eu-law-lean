import EuLawLean.Agriculture.LessFavouredAreasPortugal1986

/-! Concrete cases for Directive 86/467/EEC. -/

open EuLaw.Agriculture.LessFavouredAreasPortugal1986

-- Art. 1: the three categories and the Annex criterion.
#guard categories.length == 3
#guard lessFavoured false == false

-- The Annex levels.
#guard levels.length == 3
#guard finest .freguesia == true
#guard finest .distrito == false

-- Art. 2: the addressee.
#guard addressee == "Portuguese Republic"
