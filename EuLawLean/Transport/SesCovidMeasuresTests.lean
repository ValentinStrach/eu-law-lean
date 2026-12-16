import EuLawLean.Transport.SesCovidMeasures

/-!
# Tests: Regulation (EU) 2020/1627 on the RP3 COVID-19 measures

Concrete cases for the dates (Art. 2), the incentive years (Art. 3), the adjustments
(Art. 5) and entry into force (Art. 7).
-/

namespace EuLaw.Transport.SesCovidMeasures

open EuLaw.Time

#guard rp3Years == 5
#guard applicableRule true true false == false
#guard applicableRule false true false == true
#guard incentiveYears.length == 3
#guard (2021 ∈ incentiveYears) == false
#guard spreadYears < maxSpreadYears
#guard maxSpreadYears - spreadYears == 2
#guard inForce.toDays == (⟨2020, 11, 5⟩ : Date).toDays
#guard inForce.toDays < dataDeadline.toDays

end EuLaw.Transport.SesCovidMeasures
