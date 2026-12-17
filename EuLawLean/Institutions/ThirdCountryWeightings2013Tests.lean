import EuLawLean.Institutions.ThirdCountryWeightings2013

/-!
# Regulation (EU) No 1414/2013: tests

Worked cases for `ThirdCountryWeightings2013.lean`.
-/

namespace EuLaw.Institutions.ThirdCountryWeightings2013Tests

open EuLaw.Time EuLaw.Institutions.ThirdCountryWeightings2013

#guard weightings.length == 143
#guard weightingOf "Norway" == some 13170
#guard weightingOf "Switzerland (Geneva)" == some 12460
#guard weightingOf "Switzerland (Berne)" == some 12330
#guard weightingOf "Jordan" == some 10000
#guard weightingOf "Burundi" == some 6260
#guard weightingOf "Croatia" == some 7810
#guard weightingOf "Afghanistan" == some 0
#guard weightingOf "Zimbabwe" == some 0
#guard weightingOf "France" == none
#guard unavailable.length == 8
#guard "Syria" ∈ unavailable
#guard "France" ∉ unavailable
#guard (weightings.filter (·.2 == 0)).map (·.1) == unavailable
#guard (weightings.map (·.2)).foldl max 0 == 14920
#guard ((weightings.filter (·.2 != 0)).map (·.2)).foldl min 100000 == 5000
#guard (weightings.filter (·.2 > 10000)).length == 29
#guard (weightings.filter (·.2 == 10000)).length == 1
#guard appliesFrom == ⟨2013, 7, 1⟩
#guard croatiaAccession.addMonths 18 == ⟨2015, 1, 1⟩
#guard backPaymentsOwed 9000 10000
#guard !backPaymentsOwed 10000 9000
#guard downwardAdjustment 10000 9000
#guard !downwardAdjustment 9000 10000
#guard !backPaymentsOwed 10000 10000
#guard !(backPaymentsOwed 9000 10000 && downwardAdjustment 9000 10000)
#guard recoveryWindowStart.addMonths 6 == ⟨2013, 12, 28⟩
#guard (⟨2013, 12, 28⟩ : Date).addMonths 12 == spreadLimit
#guard publication == ⟨2013, 12, 28⟩
#guard entryOn publication == ⟨2013, 12, 28⟩
#guard appliesFrom.toDays < (entryOn publication).toDays

end EuLaw.Institutions.ThirdCountryWeightings2013Tests
