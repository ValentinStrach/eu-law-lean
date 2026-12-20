import EuLawLean.Customs.BalticTariffQuotas

/-! Concrete cases for Regulation 2178/95. -/

open EuLaw.Customs.BalticTariffQuotas
open EuLaw.Time

-- Art. 1: the annual period and the data lists.
#guard periodStart 1995 == ⟨1995, 1, 1⟩
#guard periodEnd 1995 == ⟨1995, 12, 31⟩
#guard beneficiaryCountries.length == 3
#guard quotaAnnexes.length == 8

-- Art. 2: drawings.
#guard draw 100 40 == 40
#guard draw 100 150 == 100
#guard draw 0 10 == 0

-- Art. 5: access.
#guard access 5 == true
#guard access 0 == false

-- Art. 6: forbidden measures.
#guard mayAdopt .carryOver == false
#guard mayAdopt .technicalAdaptation == true

-- Art. 7: deferral.
#guard deferMonths false == 3

-- Art. 9: entry on publication, retroactive application.
#guard inForceOn == ⟨1995, 9, 20⟩
#guard publishedOn.toDays - appliesFrom.toDays == 262
