import EuLawLean.Agriculture.CAP.AdjustmentRate2013

/-!
# Regulation (EU) No 1181/2013: tests

Worked cases for `AdjustmentRate2013.lean`.
-/

namespace EuLaw.Agriculture.CAP.AdjustmentRate2013Tests

open EuLaw.Time EuLaw.Agriculture.CAP.AdjustmentRate2013

#guard thresholdCents == 200000
#guard excessCents 200000 == 0
#guard excessCents 200001 == 1
#guard excessCents 100 == 0
#guard rateMicroPercent == 2453658
#guard reductionCents 200000 == 0
#guard reductionCents 150000 == 0
#guard reductionCents 1000000 == 19629
#guard reductionCents 1000000 < excessCents 1000000
#guard exempt.length == 3
#guard "Bulgaria" ∈ exempt
#guard "France" ∉ exempt
#guard publication == (⟨2013, 11, 22⟩ : Date)
#guard entryOn publication == publication
#guard (entryOn publication).toDays < appliesFrom.toDays

end EuLaw.Agriculture.CAP.AdjustmentRate2013Tests
