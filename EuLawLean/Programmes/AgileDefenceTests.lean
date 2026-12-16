import EuLawLean.Programmes.AgileDefence

/-!
# Tests: Regulation (EU) 2026/2387 on the AGILE defence programme

Concrete cases for the budget (Art. 4), combined funding (Art. 6), award (Art. 12), funding
rate (Art. 14), ownership of results (Art. 15), the committee (Art. 17) and entry into force
(Art. 25).
-/

namespace EuLaw.Programmes.AgileDefence

open EuLaw.Time

/-! ## Arts. 4 and 6: budget and funding -/

#guard withinEnvelope 115000000 == true
#guard withinEnvelope 115000001 == false
#guard mayCombine true == false
#guard mayCombine false == true

/-! ## Arts. 12, 14 and 15: award, rate, ownership -/

#guard awarded true false == false
#guard fundingRateOk 100 == true
#guard fundingRateOk 101 == false
#guard thirdCountryControlAllowed true == false
#guard notificationRequired 3 == true
#guard notificationRequired 4 == false

/-! ## Arts. 17 and 25: observers, entry into force -/

#guard votingMember true == false
#guard inForce.toDays == (⟨2026, 11, 4⟩ : Date).toDays
#guard inForce.toDays < programmeStart.toDays

end EuLaw.Programmes.AgileDefence
