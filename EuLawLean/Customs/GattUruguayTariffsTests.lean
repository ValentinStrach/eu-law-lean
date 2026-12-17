import EuLawLean.Customs.GattUruguayTariffs

/-!
# Regulation (EC) No 3231/94: tests

Worked cases for `GattUruguayTariffs.lean`.
-/

namespace EuLaw.Customs.GattUruguayTariffsTests

open EuLaw.Time EuLaw.Customs.GattUruguayTariffs

#guard halfPointTenths == 5
#guard totalReductionTenths == 10
#guard 2 * halfPointTenths == totalReductionTenths
#guard reducedRate 6 == 1
#guard reducedRate 3 == 0
#guard reducedRate 5 == 0
#guard reducedRate (reducedRate 12) == 2
#guard firstReduction.addMonths 24 == secondReduction
#guard agriculturalEnd.addDays 1 == ⟨1995, 7, 1⟩
#guard entryOn publication == ⟨1994, 12, 28⟩
#guard entryOn publication < firstReduction

end EuLaw.Customs.GattUruguayTariffsTests
