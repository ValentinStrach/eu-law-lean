import EuLawLean.Fisheries.BalticMonitoring

/-! Tests for Regulation (EC) No 414/96 on monitoring in the Baltic Sea. -/

namespace EuLaw.Fisheries.BalticMonitoring

open EuLaw.Time

-- Arts. 2 and 3: the list of cod vessels.
#guard oneMonthDays == 30
#guard inTime ⟨2026, 2, 1⟩ ⟨2026, 1, 2⟩ == true
#guard inTime ⟨2026, 2, 1⟩ ⟨2026, 1, 3⟩ == false
#guard fifteenDays == 15
#guard relayInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 16⟩ == true
#guard relayInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 17⟩ == false
#guard authorised true == true
#guard authorised false == false

-- Arts. 4, 5 and 7: landings.
#guard landingBreakdown.length == 3
#guard beforeMonthEnd ⟨2026, 4, 30⟩ ⟨2026, 4, 30⟩ == true
#guard beforeMonthEnd ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ == false
#guard landingsAllowed true == false
#guard landingsAllowed false == true

-- Art. 6: transshipment.
#guard transshipAllowed true true == true
#guard transshipAllowed false true == false
#guard requestInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ == true
#guard requestInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ == false

end EuLaw.Fisheries.BalticMonitoring
