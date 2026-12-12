import EuLawLean.Digital.ShortTermRentals

/-!
# Short-term rental data: concrete checks for Regulation (EU) 2024/1028

All codes below are fictitious. The examples distinguish publication on a platform,
attribution of a contract and successful delivery of the resulting data.
-/

namespace EuLaw.Digital.ShortTermRentals.Tests

open EuLaw.Time

/-- Art. 2(1), Art. 3(1) to (6). A paid, furnished room in France offered to a guest
by a non-professional host through a small platform established outside the Union. -/
private def room : Offer where
  service := { hosting := true, onlinePlatform := true, marketplace := false,
               searchEngine := false, designated := false, size := .small }
  establishment := none
  location := some .france
  accommodation := .furnished
  remunerated := true
  shortTermUnderNationalLaw := true
  guestHostDistanceContracts := true

#guard room.inScope
#guard { room with establishment := some .ireland }.inScope
#guard !{ room with location := none }.inScope
#guard !{ room with accommodation := .hotelOrSimilar }.inScope
#guard !{ room with accommodation := .hostel }.inScope
#guard !{ room with accommodation := .campsiteOrPark }.inScope
#guard !{ room with accommodation := .unfurnished }.inScope
#guard !{ room with remunerated := false }.inScope
#guard !{ room with shortTermUnderNationalLaw := false }.inScope
#guard !{ room with guestHostDistanceContracts := false }.inScope
#guard !{ room with service := { room.service with onlinePlatform := false } }.inScope

/-- Art. 4(2), Art. 13(1). The State requires reports and the authority requested data. -/
private def city : Area := ⟨true, 1, true, true, true⟩

/-- Art. 4(1), Art. 10(1) as corrected, Art. 13(1)(a). A voluntary local scheme
from the State's perspective, with no platform transmission mandate or request. -/
private def registrationOnly : Area := ⟨false, 1, false, true, false⟩

#guard city.registrationCompliant
#guard !{ city with procedures := 0 }.registrationCompliant
#guard !{ city with procedures := 2 }.registrationCompliant
#guard !entryPointRequired [registrationOnly]
#guard entryPointRequired [registrationOnly, city]
#guard listsCompliant [registrationOnly, city] true true true
#guard !listsCompliant [city] true true false
#guard !{ registrationOnly with onRequestList := true }.listsAccurate
#guard !{ city with onRegistrationList := false }.listsAccurate

/-- Art. 4(3)(b), Art. 5(1) to (3). A complete natural-person filing with supporting
evidence. The absence of further national material does not delay registration. -/
private def filing : Filing where
  host := .natural true true
  address := true
  phone := true
  electronicContact := true
  preciseUnitAddress := true
  unitType := true
  extentAndUse := true
  maxBeds := true
  maxGuests := true
  authorisationAnswerRequired := false
  authorisationAnswered := false
  evidenceRequired := true
  evidenceSupplied := true
  furtherNationalMaterial := false

#guard filing.issueDue
#guard { filing with host := .legal true true true }.issueDue
#guard !{ filing with host := .legal true true false }.issueDue
#guard !{ filing with authorisationAnswerRequired := true }.issueDue
#guard !{ filing with evidenceSupplied := false, furtherNationalMaterial := true }.issueDue
#guard { filing with evidenceRequired := false, evidenceSupplied := false }.issueDue
#guard !{ filing with maxGuests := false }.issueDue

-- Art. 6(1) to (4) and (8). No prior verification. Later doubts can ground suspension.
#guard !suspensionGround false false true
#guard suspensionGround true false true
#guard suspensionGround true true false
#guard !reinstateDue true true false
#guard reinstateDue true true true

/-- Art. 7(1)(a) and (b), Art. 8. A false denial passes the declaration-dependent
interface test while leaving the host in breach and checks outstanding. -/
private def denial : Declaration := ⟨some false, false, false, false⟩

#guard denial.designSatisfied
#guard !denial.hostCompliant city
#guard denial.assessmentDue true
#guard !denial.assessmentDue false
#guard denial.preAccess false false
#guard !denial.preAccess true false
#guard denial.preAccess true true
#guard !{ denial with answer := none }.preAccess false false
#guard !{ denial with answer := none }.designSatisfied
#guard !{ denial with answer := none }.assessmentDue true
#guard !{ denial with answer := some true }.designSatisfied
#guard (Declaration.mk (some true) true true true).designSatisfied

/-- Art. 7(1)(c) and (2). The platform has alerted the host alone about a false denial. -/
private def adverse : Checks := ⟨true, true, true, false, false, false, true, true⟩

#guard !adverse.compliant city
#guard { adverse with authoritiesInformedPromptly := true }.compliant city
#guard { adverse with incorrectDeclaration := false, misuse := true }.noticeDue
#guard { adverse with incorrectDeclaration := false, invalidNumber := true }.noticeDue
#guard !{ adverse with numberEfforts := false, incorrectDeclaration := false }.compliant city

/-- Art. 9(1). One published listing for a completed transaction, with a national point. -/
private def stay : Listing := ⟨room, city, true, true, true⟩

/-- Art. 9(2). A low-volume platform until December 2026 with a sharp January increase.
The last quarter of 2026 totals 12 749. The first quarter of 2027 totals 60 000. -/
private def history (i : Nat) : Nat :=
  if i ≥ 12 * 2027 then 20000
  else if i = 12 * 2026 + 9 then 3900
  else if i = 12 * 2026 + 10 then 4350
  else if i = 12 * 2026 + 11 then 4499
  else 800

/-- Art. 9(2). A stay in the middle of the first calendar quarter. -/
private def feb : Date := ⟨2027, 2, 14⟩

-- Art. 19. Application, rather than entry into force, starts reporting.
#guard stay.duty ⟨2026, 5, 19⟩ history = none
#guard stay.duty application history = some .quarterEnd

-- Arts. 9 and 13. Only the data-request list is the express territorial trigger.
#guard { stay with area := registrationOnly }.duty feb history = none
#guard { stay with area := { city with onRegistrationList := false } }.listTrigger feb
#guard { stay with area := { city with onRequestList := false } }.duty feb history = none
#guard { stay with published := false }.duty feb history = none
#guard { stay with offer := { room with remunerated := false } }.duty feb history = none
#guard { stay with offer := { room with location := none } }.duty feb history = none

-- Art. 9(1), recitals 17 and 20. Separate the express and contextual readings.
#guard { stay with contractedHere := false }.listTrigger feb
#guard { stay with contractedHere := false }.duty feb history = none
#guard { stay with nationalPointEstablished := false }.listTrigger feb
#guard { stay with nationalPointEstablished := false }.duty feb history = none
#guard { stay with area := { city with procedures := 0 } }.duty feb history = none

-- Art. 9(2). Two months over the threshold, but a mean of 4 249 and two thirds.
#guard previousQuarter feb history = ⟨3900, 4350, 4499⟩
#guard previousQuarter ⟨2027, 1, 1⟩ history = previousQuarter ⟨2027, 3, 31⟩ history
#guard stay.duty feb history = some .quarterEnd
#guard stay.duty ⟨2027, 3, 31⟩ history = some .quarterEnd
#guard stay.duty ⟨2027, 4, 1⟩ history = some .monthly
#guard cadence .micro ⟨3900, 4350, 4499⟩ = .quarterEnd
#guard cadence .small ⟨3900, 4350, 4500⟩ = .monthly
#guard cadence .micro ⟨4250, 4250, 4250⟩ = .monthly
#guard cadence .small ⟨4250, 4250, 4251⟩ = .monthly
#guard cadence .small ⟨0, 0, 12749⟩ = .quarterEnd
#guard cadence .medium ⟨0, 0, 0⟩ = .monthly
#guard cadence .large ⟨2, 3, 4⟩ = .monthly

/-- Art. 3(6), Art. 9(2). Loss of small status three months ago. -/
private def grown : DSA.Service := { room.service with size := .medium, monthsSinceLoss := some 3 }

#guard grown.smallStatus
#guard { stay with offer := { room with service := grown } }.duty feb history = some .monthly

/-- Art. 3(12), Art. 9(3). A third guest joined for just one of two nights.
Two guests share a country of residence. Codes are opaque test values. -/
private def actual : Source := ⟨some 28, 17, 81, [[1, 1], [1, 1, 2]]⟩

/-- Art. 9(2). Transmission at quarter close to the French entry point. -/
private def report : Transmission where
  destination := .france
  batch := .atQuarterEnd ⟨2027, 3, 31⟩
  channel := .manual
  data := ⟨28, 17, 81, 2, [2, 3], [[1, 1], [1, 1, 2]]⟩

#guard report.discharges stay feb history true actual
#guard !report.discharges stay feb history false actual
#guard { report with channel := .machine }.discharges stay feb history false actual
#guard !{ report with batch := .atQuarterEnd ⟨2027, 3, 30⟩ }.discharges stay feb history true actual
#guard !{ report with destination := .ireland }.discharges stay feb history true actual
#guard !report.discharges stay feb history true { actual with hostNumber := none }
#guard !report.discharges stay feb history true { actual with hostNumber := some 29 }
#guard !report.discharges stay feb history true { actual with url := 82 }
#guard !report.discharges stay feb history true { actual with address := 71 }
#guard !{ report with data := { report.data with nightCount := 3 } }.discharges
  stay feb history true actual
#guard !{ report with data := { report.data with guestsPerNight := [2, 2] } }.discharges
  stay feb history true actual
#guard !{ report with data := { report.data with countries := [[1, 1], [1, 2]] } }.discharges
  stay feb history true actual

/-- Art. 9(1). Same stay, but a platform averaging exactly 4 250 listings. -/
private def monthly : Transmission :=
  { report with batch := .month 2027 2, channel := .machine }

#guard monthly.discharges stay feb (fun _ => 4250) false actual
#guard !{ monthly with batch := .month 2027 1 }.discharges stay feb (fun _ => 4250) false actual
#guard !{ monthly with batch := .month 2026 2 }.discharges stay feb (fun _ => 4250) false actual
#guard !monthly.discharges stay feb history true actual
#guard !report.discharges stay feb (fun _ => 4250) true actual
#guard !{ monthly with channel := .manual }.discharges stay feb (fun _ => 4250) true actual
#guard quarterClose ⟨2028, 2, 29⟩ = ⟨2028, 3, 31⟩
#guard quarterClose ⟨2026, 4, 17⟩ = ⟨2026, 6, 30⟩
#guard quarterClose ⟨2026, 8, 16⟩ = ⟨2026, 9, 30⟩
#guard quarterClose ⟨2026, 10, 8⟩ = ⟨2026, 12, 31⟩

-- Art. 10(2)(c) and Art. 12(1) and (2). Competence, territory and purpose.
#guard accessAllowed true true false .registrationCompliance
#guard !accessAllowed false true true .registrationCompliance
#guard !accessAllowed true false true .rentalRules
#guard !accessAllowed true true false .rentalRules
#guard accessAllowed true true true .rentalRules
#guard !accessAllowed true true true .other

-- Art. 5(5) and Art. 12(3). Receipt in August 2026, removal requested a month later.
-- The activity cap falls on leap day. Necessity and security can end retention earlier.
#guard keepActivity ⟨2026, 8, 31⟩ ⟨2028, 2, 29⟩ true true
#guard !keepActivity ⟨2026, 8, 31⟩ ⟨2028, 3, 1⟩ true true
#guard !keepActivity ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩ true false
#guard !keepActivity ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩ false true
#guard keepRegistration (some ⟨2026, 9, 30⟩) ⟨2028, 3, 1⟩ true true
#guard !keepRegistration (some ⟨2026, 9, 30⟩) ⟨2028, 3, 31⟩ true true
#guard keepRegistration none ⟨2028, 3, 31⟩ true true
#guard !keepRegistration none ⟨2028, 3, 31⟩ true false
#guard onwardAllowed .ruleMaker true false true true false
#guard !onwardAllowed .ruleMaker true false true false false
#guard !onwardAllowed .ruleMaker true true true true true
#guard onwardAllowed .researchAnalysisOrBusiness true false false false true
#guard !onwardAllowed .researchAnalysisOrBusiness true false false true false
#guard !onwardAllowed .researchAnalysisOrBusiness true false true true true

/-- Art. 12(4). The designated entity's monthly record includes municipality and capacity.
This example has no relevant regional office. -/
private def statistics : StatisticalReturn :=
  ⟨.month 2027 2, actual.nights, 28, 302, 4, true, false, true, true⟩

#guard statistics.compliant feb actual 302 4 false
#guard !statistics.compliant feb actual 302 4 true
#guard { statistics with toRegionalOffice := true }.compliant feb actual 302 4 true
#guard !{ statistics with batch := report.batch }.compliant feb actual 302 4 false
#guard !{ statistics with availableToEurostat := false }.compliant feb actual 302 4 false
#guard !{ statistics with officeSafeguards := false }.compliant feb actual 302 4 false
#guard !statistics.compliant feb actual 302 3 false
#guard !statistics.compliant feb actual 303 4 false

-- Art. 15. Different routes within Art. 7 and an inclusive publication deadline.
#guard dsaEnforcement .art7_1
#guard nationalEnforcement .art7_2
#guard nationalEnforcement .art9
#guard penaltyRulesTimely ⟨2026, 5, 19⟩ application true
#guard !penaltyRulesTimely application ⟨2026, 5, 21⟩ true
#guard !penaltyRulesTimely application application false

end EuLaw.Digital.ShortTermRentals.Tests
