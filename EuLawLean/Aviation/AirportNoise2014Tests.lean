import EuLawLean.Aviation.AirportNoise2014

namespace EuLaw.Aviation.AirportNoise2014Tests

open EuLaw.Aviation.AirportNoise2014
open EuLaw.Time

/-! Concrete cases for Regulation (EU) No 598/2014. -/

/-! ### Art. 2(1) and (2): the thresholds -/

#guard aircraftCovered 34000 0 == true
#guard aircraftCovered 33999 0 == false
#guard aircraftCovered 0 19 == true
#guard aircraftCovered 0 18 == false
#guard aircraftCovered 33999 19 == true
#guard isAirport 50000 == false
#guard isAirport 50001 == true
#guard averageOfThree 30000 60000 90000 == 60000

/-! ### Art. 2(3) and (4): Balanced Approach and margins -/

#guard balancedApproachMeasures.length == 4
#guard marginThreshold true == 8
#guard marginThreshold false == 10
#guard marginallyCompliant true 7 == true
#guard marginallyCompliant true 8 == false
#guard marginallyCompliant false 9 == true
#guard marginallyCompliant false 10 == false

/-! ### Art. 6, 8, 16 and 17: periods and dates -/

#guard noticeMonths == 6
#guard minimumSlotLeadMonths == 2
#guard entryDate == ⟨2016, 6, 13⟩
#guard transitionalEnd == ⟨2017, 6, 13⟩
#guard transitionEnd == ⟨2020, 6, 14⟩

end EuLaw.Aviation.AirportNoise2014Tests
