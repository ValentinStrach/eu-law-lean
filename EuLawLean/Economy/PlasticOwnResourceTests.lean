import EuLawLean.Economy.PlasticOwnResource

/-!
# Tests: Regulation (EU, Euratom) 2021/770 on the plastic own resource

Concrete cases for the retention (Art. 2), the statement dates (Art. 5), the twelfths
(Art. 8) and the application date (Art. 16).
-/

namespace EuLaw.Economy.PlasticOwnResource

open EuLaw.Time

#guard (⟨2021, 12, 31⟩ : Date).toDays < (retentionEnd 2021).toDays
#guard transmittedInTime 2 == true
#guard transmittedInTime 3 == false
#guard twoYearsBefore 2021 == 2019
#guard twelfths == 12
#guard appliesFrom.toDays < published.toDays

end EuLaw.Economy.PlasticOwnResource
