import EuLawLean.Energy.GasTariffNetworkCode2017

/-!
# Regulation (EU) 2017/460: tests

Worked cases for `GasTariffNetworkCode2017.lean`.
-/

namespace EuLaw.Energy.GasTariffNetworkCode2017Tests

open EuLaw.Time EuLaw.Energy.GasTariffNetworkCode2017

#guard quarterlyRange 10 && quarterlyRange 15 && !quarterlyRange 16
#guard dailyRange 10 && dailyRange 30 && !dailyRange 31
#guard dailyRange 12
#guard 8760 == 365 * 24
#guard reservePrice 1 365 365 == 365
#guard bundledPrice 10 20 == 30
#guard clearingPrice 10 0 == 10
#guard entryOn publication == (⟨2017, 4, 6⟩ : Date)

end EuLaw.Energy.GasTariffNetworkCode2017Tests
