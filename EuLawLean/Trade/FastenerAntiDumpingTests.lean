import EuLawLean.Trade.FastenerAntiDumping

/-!
# Tests: Regulation (EU) 2022/191 on the fastener anti-dumping duty

Concrete cases for the rates and the invoice condition (Art. 1), the investigation period
(Art. 2), the registration (Art. 3) and entry into force (Art. 4).
-/

namespace EuLaw.Trade.FastenerAntiDumping

open EuLaw.Time

#guard individualRates.length == 3
#guard cooperatingRate < residualRate
#guard applicableRate 221 865 true == 221
#guard applicableRate 221 865 false == 865
#guard investigationStart.toDays < investigationEnd.toDays
#guard registrationActive true == false
#guard retroactiveDuty == false
#guard inForce.toDays == (⟨2022, 2, 18⟩ : Date).toDays

end EuLaw.Trade.FastenerAntiDumping
