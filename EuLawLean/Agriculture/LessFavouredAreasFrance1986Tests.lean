import EuLawLean.Agriculture.LessFavouredAreasFrance1986

/-! Concrete cases for Directive 86/655/EEC. -/

open EuLaw.Agriculture.LessFavouredAreasFrance1986

-- Art. 1: the two categories and the addition rule.
#guard categories.length == 2
#guard onList false true == true
#guard onList false false == false

-- The Annex units.
#guard annexUnits.length == 3

-- Art. 2: the addressee.
#guard addressee == "French Republic"
