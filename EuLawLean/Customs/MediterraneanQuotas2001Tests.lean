import EuLawLean.Customs.MediterraneanQuotas2001

/-! Concrete cases for Regulation 747/2001. -/

open EuLaw.Customs.MediterraneanQuotas2001
open EuLaw.Time

-- Art. 1: countries and Annexes.
#guard beneficiaries.length == 10
#guard beneficiaries.eraseDups.length == 10

-- Art. 1a: the ten-year suspension.
#guard suspensionEnd == ⟨2022, 1, 1⟩
#guard extensionConsideration.toDays < suspensionEnd.toDays

-- Art. 3a: the Moroccan tomatoes.
#guard monthlyLimitT == 8400
#guard monthlyLimitT < additionalVolumeT

-- Arts. 4 to 6: management and powers.
#guard mayAdopt "carry-over" == false
#guard mayAdopt "technical adjustment" == true
#guard councilMonths == 3
