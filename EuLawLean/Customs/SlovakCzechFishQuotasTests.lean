import EuLawLean.Customs.SlovakCzechFishQuotas

/-! Concrete cases for Regulation 965/97. -/

open EuLaw.Customs.SlovakCzechFishQuotas
open EuLaw.Time

-- Art. 1: origin.
#guard originating .czechRepublic == true
#guard originating .slovakia == true

-- Art. 3: drawings and their order.
#guard draw 100 40 == 40
#guard draw 100 150 == 100
#guard earlier ⟨1997, 2, 1⟩ ⟨1997, 3, 1⟩ == true
#guard earlier ⟨1997, 3, 1⟩ ⟨1997, 2, 1⟩ == false

-- Arts. 4 and 5: access and cooperation.
#guard access 1 == true
#guard access 0 == false

-- Art. 6: entry into force and application.
#guard inForceOn == ⟨1997, 6, 7⟩
#guard appliesFrom.toDays < publishedOn.toDays
