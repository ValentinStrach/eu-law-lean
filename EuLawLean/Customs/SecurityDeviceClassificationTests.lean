import EuLawLean.Customs.SecurityDeviceClassification

/-! Concrete cases for Regulation 888/2006. -/

open EuLaw.Customs.SecurityDeviceClassification
open EuLaw.Time

-- Art. 1: the classification.
#guard securityDeviceCode == "8543 89 97"
#guard in8470 false false == false
#guard in8471 false false == false
#guard in8543 true == true
#guard in8470 true false == true
#guard in8471 true true == true

-- Art. 2: binding tariff information.
#guard btiValid 3 == true
#guard btiValid 4 == false

-- Art. 3: entry into force.
#guard inForceOn == ⟨2006, 7, 7⟩
#guard publishedOn.toDays < inForceOn.toDays
