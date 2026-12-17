import EuLawLean.Agriculture.CAP.AdjustmentRate2015

/-!
# Regulation (EU) 2015/1146: tests

Worked cases for `AdjustmentRate2015.lean`.
-/

namespace EuLaw.Agriculture.CAP.AdjustmentRate2015Tests

open EuLaw.Time EuLaw.Agriculture.CAP.AdjustmentRate2015

#guard rateMicroPercent == 1393041
#guard 1000000 < rateMicroPercent && rateMicroPercent < 2000000
#guard rateMicroPercent < 2453658
#guard reductionCents 1000000 == 11144
#guard reductionCents 200000 == 0
#guard baseArticles.length == 2
#guard exempt.length == 3
#guard "Romania" ∈ exempt
#guard "France" ∉ exempt
#guard exempt ≠ exempt2013
#guard entryOn publication == (⟨2015, 7, 24⟩ : Date)
#guard (⟨2015, 1, 1⟩ : Date) < entryOn publication

end EuLaw.Agriculture.CAP.AdjustmentRate2015Tests
