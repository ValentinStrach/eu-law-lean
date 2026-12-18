import EuLawLean.Transport.PassengerShipRegistration1998

namespace EuLaw.Transport.PassengerShipRegistration1998Tests

open EuLaw.Transport.PassengerShipRegistration1998
open EuLaw.Time

/-! Concrete cases for Council Directive 98/41/EC. -/

/-! ### Art. 2 and Art. 7 -/

#guard isPassengerShip 12 == false
#guard isPassengerShip 13 == true
#guard headcount [0, 5, 40] == 3
#guard mayDepart 100 100 == true
#guard mayDepart 101 100 == false

/-! ### Art. 5 and Art. 9: the twenty-mile threshold -/

#guard needsReporting 20 == false
#guard needsReporting 21 == true
#guard loweredThreshold 10 20 == true
#guard loweredThreshold 25 20 == false

/-! ### Art. 5, 15 and 16: dates -/

#guard transitionalEnd == ⟨2023, 12, 20⟩
#guard complianceDate == ⟨1999, 1, 1⟩
#guard art5ApplicationDate == ⟨2000, 1, 1⟩
-- 2 July 1998 (a Thursday) plus 20 days is Wednesday 22 July 1998.
#guard entryDay == (⟨1998, 7, 22⟩ : Date).toDays
#guard entryDay < complianceDate.toDays

end EuLaw.Transport.PassengerShipRegistration1998Tests
