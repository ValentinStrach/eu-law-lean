import EuLawLean.Customs.ProcessedAgriculturalProducts

/-! Concrete cases for Regulation 510/2014. -/

open EuLaw.Customs.ProcessedAgriculturalProducts

-- Art. 2: definitions and product groups.
#guard definedTerms.length == 12
#guard group2MaxFatBp < group3FatBp && group3FatBp < group6FatBp

-- Art. 3: the components of each table.
#guard (components .table1).length == 2
#guard Component.agricultural ∈ components .table2
#guard Component.adValorem ∉ components .table1
#guard agriculturalPart .table2 true == .adValorem
#guard agriculturalPart .table2 false == .specific

-- Art. 5: the triggers and the additional duty.
#guard triggerExceeded false true == true
#guard additionalDuty true false false == true
#guard additionalDuty true false true == false
