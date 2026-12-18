import EuLawLean.Agriculture.LessFavouredAreasIreland

/-! Concrete cases for Directive 85/350/EEC. -/

open EuLaw.Agriculture.LessFavouredAreasIreland

-- Recital 4: ploughed area and stocking rate.
#guard infertileLand 779 999 == true
#guard infertileLand 780 999 == false
#guard infertileLand 779 1000 == false

-- Recital 5: income.
#guard lowIncome 8000 == true
#guard lowIncome 8001 == false

-- Recital 6: density and agricultural share.
#guard lowDensity 27 == true
#guard lowDensity 28 == false
#guard agriculturalShare 3000 == true
#guard agriculturalShare 2999 == false

-- Arts. 1 to 3.
#guard onCommunityList true == true
#guard inForce .dir75272 == false
#guard addressee == "Ireland"
