import EuLawLean.Finance.CaspApplication

/-!
# Tests: Regulation (EU) 2025/305 on crypto-asset service provider authorisation

Concrete cases for the MiCA point mapping (Arts. 2 to 17), the general information (Art. 1),
the programme (Art. 2), the prudential horizons (Art. 3) and entry into force (Art. 18).
-/

namespace EuLaw.Finance.CaspApplication

open EuLaw.Time

#guard micaPoint 2 == some 3
#guard micaPoint 5 == some 8
#guard micaPoint 18 == none
#guard coveredPoints.length == 15
#guard generalInfoItems.length == 12
#guard programmeItems.length == 14
#guard safeguardsCovered false false == false
#guard inForce.toDays == (⟨2025, 4, 20⟩ : Date).toDays

end EuLaw.Finance.CaspApplication
