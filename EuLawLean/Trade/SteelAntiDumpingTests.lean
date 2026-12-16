import EuLawLean.Trade.SteelAntiDumping

/-!
# Tests: Regulation (EU) 2022/2068 on the steel anti-dumping duty

Concrete cases for the duty rates and the invoice condition (Art. 1), the interaction with the
safeguard duty (Art. 2) and entry into force (Art. 3).
-/

namespace EuLaw.Trade.SteelAntiDumping

open EuLaw.Time

#guard individualRates.length == 4
#guard 197 < residualPrc
#guard residualPrc != residualRussia
#guard applicableRate 197 221 true == 197
#guard applicableRate 197 221 false == 221
#guard collected 197 300 == 300
#guard collected 300 200 == 300
#guard inForce.toDays == (⟨2022, 10, 28⟩ : Date).toDays

end EuLaw.Trade.SteelAntiDumping
