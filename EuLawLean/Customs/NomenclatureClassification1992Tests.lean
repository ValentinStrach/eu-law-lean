import EuLawLean.Customs.NomenclatureClassification1992

/-!
# Regulation (EEC) No 3513/92: tests

Worked cases for `NomenclatureClassification1992.lean`.
-/

namespace EuLaw.Customs.NomenclatureClassification1992Tests

open EuLaw.Time EuLaw.Customs.NomenclatureClassification1992

#guard classifiedGoods.length == 3
#guard classifiedGoods.all (fun g => decide (g.code.length = 8))
#guard chapterOf ⟨1, "15179099"⟩ == "15"
#guard chapterOf ⟨3, "22029010"⟩ == "22"
#guard publication.addMonths 3 == (⟨1993, 3, 5⟩ : Date)
#guard entryOn publication == (⟨1992, 12, 28⟩ : Date)
#guard entryOn publication < (⟨1993, 3, 5⟩ : Date)

end EuLaw.Customs.NomenclatureClassification1992Tests
