import EuLawLean.Institutions.EuropeanAgencyForCooperation

/-! Tests for Regulation (EEC) No 3245/81 on the European Agency for Cooperation. -/

namespace EuLaw.Institutions.EuropeanAgencyForCooperation

open EuLaw.Time

-- Arts. 4 to 6: organs and board.
#guard organs.length == 2
#guard boardSizeValid 5 == true
#guard boardSizeValid 13 == true
#guard boardSizeValid 4 == false
#guard boardSizeValid 14 == false
#guard meetingsValid 0 == false
#guard meetingsValid 1 == true

-- Arts. 8 and 9: director.
#guard appointedFromList true == true
#guard appointedFromList false == false
#guard represents "director" == true

-- Arts. 10 and 15: dates.
#guard reportLimit 2026 == ⟨2026, 3, 31⟩
#guard observationsLimit 2026 == ⟨2026, 7, 15⟩
#guard precedingYear 2026 == 2025

-- Other provisions.
#guard nonProfitmaking == true
#guard assistsCommission "recruitment" == true
#guard boardDecides "legacy" == true
#guard boundBySecrecy true == true
#guard mayRefer "Member State" == true

end EuLaw.Institutions.EuropeanAgencyForCooperation
