import EuLawLean.Trade.StainlessSteelProvisional

/-!
# Tests: Regulation (EU) 2020/508 on the provisional stainless steel duty

Concrete cases for the rates (Art. 1), the deadlines (Art. 2) and the duration (Art. 3).
-/

namespace EuLaw.Trade.StainlessSteelProvisional

open EuLaw.Time

#guard prcRates.all (fun r => decide (r.rateTenths ≤ prcResidual)) == true
#guard taiwanRates.all (fun r => decide (r ≤ taiwanResidual)) == true
#guard taiwanResidual < prcResidual
#guard applicableRate 145 189 true == 145
#guard applicableRate 145 189 false == 189
#guard hearingDays < commentDays
#guard inForce.toDays == (⟨2020, 4, 9⟩ : Date).toDays
#guard (⟨2020, 10, 9⟩ : Date).toDays == (⟨2020, 4, 9⟩ : Date).toDays + 183

end EuLaw.Trade.StainlessSteelProvisional
