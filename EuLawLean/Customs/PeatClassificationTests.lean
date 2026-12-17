import EuLawLean.Customs.PeatClassification

/-!
# Regulation (EEC) No 3541/85: tests

Worked cases for `PeatClassification.lean`.
-/

namespace EuLaw.Customs.PeatClassificationTests

open EuLaw.Time EuLaw.Customs.PeatClassification

#guard classifiedAsPeat 7500 300
#guard !classifiedAsPeat 7499 300
#guard !classifiedAsPeat 7500 301
#guard classifiedAsPeat 10000 0
#guard classifiedAsPeat 8000 150
#guard !classifiedAsPeat 0 0
#guard entryDeadline [] publication == (⟨1986, 1, 7⟩ : Date).toDays

end EuLaw.Customs.PeatClassificationTests
