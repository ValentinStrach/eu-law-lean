import EuLawLean.Customs.CnClassification2004

/-! Concrete cases for Regulation 384/2004. -/

open EuLaw.Customs.CnClassification2004
open EuLaw.Time

-- Art. 1: the Annex structure.
#guard annexColumns.length == 2
#guard (⟨"goods", "1234"⟩ : Row).code == "1234"

-- Art. 2: binding tariff information.
#guard btiValid 3 == true
#guard btiValid 4 == false

-- Art. 3: entry into force.
#guard inForceOn == ⟨2004, 3, 22⟩
#guard publishedOn.toDays < inForceOn.toDays
