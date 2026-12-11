import EuLawLean.Social.Tachographs

/-!
# Tests: Regulation (EU) No 165/2014, tachographs

Concrete cases checked at build time. The vehicles, drivers and dates are invented illustrations.
-/

namespace EuLaw.Social.TachographsTests

open EuLaw.Time
open EuLaw.Social.Tachographs
open EuLaw.Social.DrivingTime (drive work avail rest)

-- Key dates (Arts. 3, 8, 11)
#guard detailedProvisionsInForce == ⟨2021, 8, 19⟩
#guard art3_4Deadline == ⟨2024, 12, 31⟩
#guard art3_4aDeadline == ⟨2025, 8, 18⟩
#guard version2RegistrationFrom == ⟨2023, 8, 19⟩

-- Fixtures: vehicles (Art. 3)
def truck40t : Vehicle := { massKg := 40000, operatesAbroad := true, fitted := some .analogue }
def truckSmartV1 : Vehicle := { massKg := 18000, operatesAbroad := true, fitted := some .smartV1 }
def truckDomestic : Vehicle := { massKg := 18000, fitted := some .digitalFrom2012 }
def van3t : Vehicle :=
  { in561Core := false, internationalGoods := true, massKg := 3000, operatesAbroad := true,
    fitted := some .smartV2 }
def van3tDomestic : Vehicle := { in561Core := false, massKg := 3000 }
def farmTractor : Vehicle := { massKg := 12000, art13Vehicle := true, memberStateExempts := true }
def farmTractorNational : Vehicle :=
  { massKg := 12000, art13Vehicle := true, memberStateExempts := true, nationalRequirement := true }
def unregistered : Vehicle := { registeredInMS := false, massKg := 20000 }

-- Art. 3(1): heavy vehicles need a tachograph
#guard tachographRequired truck40t ⟨2026, 3, 2⟩
#guard !tachographRequired unregistered ⟨2026, 3, 2⟩
-- Art. 3(2): Member State exemption under Art. 13 of 561/2006; Art. 3(5): national requirement
#guard !tachographRequired farmTractor ⟨2026, 3, 2⟩
#guard tachographRequired farmTractorNational ⟨2026, 3, 2⟩
-- Art. 3(1) with 561/2006 Art. 2(1)(aa): international vans over 2,5 t from 1 July 2026
#guard !tachographRequired van3t ⟨2026, 6, 30⟩
#guard tachographRequired van3t ⟨2026, 7, 1⟩
#guard !tachographRequired van3tDomestic ⟨2026, 7, 1⟩
#guard missingTachograph { van3t with fitted := none } ⟨2026, 7, 1⟩

-- Art. 3(4): analogue truck abroad, overdue after 31 December 2024
#guard !retrofitOverdue truck40t ⟨2024, 12, 31⟩
#guard retrofitOverdue truck40t ⟨2025, 1, 1⟩
-- Art. 3(4a): version 1 smart tachograph abroad, overdue after 18 August 2025
#guard !retrofitOverdue truckSmartV1 ⟨2025, 8, 18⟩
#guard retrofitOverdue truckSmartV1 ⟨2025, 8, 19⟩
-- Art. 3(4): domestic operations are not affected
#guard !retrofitOverdue truckDomestic ⟨2026, 1, 1⟩
-- Version 2 never overdue
#guard !retrofitOverdue van3t ⟨2027, 1, 1⟩

-- Art. 8(1): a working day with 9 h driving (540 min): start, end, three 3-hour points
def day9h := [drive 270, rest 45, drive 270, work 60, avail 30]
#guard positionsRecorded .smartV1 day9h 2 1 == 5
#guard positionsRecorded .smartV2 day9h 2 1 == 8
#guard positionsRecorded .digitalFrom2012 day9h 2 1 == 0
-- 2 h 59 min driving gives no 3-hour point
#guard positionsRecorded .smartV2 [drive 179] 0 0 == 2

-- Art. 34(6)(f), (7): manual country symbol after a border
#guard manualBorderEntry .analogue ⟨2020, 1, 1⟩
#guard !manualBorderEntry .smartV1 ⟨2022, 2, 1⟩
#guard manualBorderEntry .smartV1 ⟨2022, 2, 2⟩
#guard !manualBorderEntry .smartV2 ⟨2026, 1, 1⟩

-- Art. 23(1): inspections every two years
#guard inspectionDue ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩
#guard inspectionsOk ⟨2020, 5, 4⟩ [⟨2022, 4, 30⟩, ⟨2024, 4, 15⟩] ⟨2026, 3, 1⟩
#guard !inspectionsOk ⟨2020, 5, 4⟩ [⟨2022, 5, 5⟩] ⟨2023, 1, 1⟩
#guard !inspectionsOk ⟨2020, 5, 4⟩ [⟨2022, 4, 30⟩] ⟨2024, 5, 1⟩
-- Art. 23(4) and 22(5)
#guard reportRetainedUntil ⟨2025, 6, 10⟩ == ⟨2027, 6, 10⟩
#guard sealReplacementDeadline ⟨2026, 3, 30⟩ == ⟨2026, 4, 6⟩

-- Arts. 26, 27: driver cards
def card1 : DriverCard := ⟨7, ⟨2022, 3, 1⟩, ⟨2027, 2, 28⟩, false, false⟩
def card1TooLong : DriverCard := ⟨7, ⟨2022, 3, 1⟩, ⟨2027, 3, 2⟩, false, false⟩
def tempCard : DriverCard := ⟨8, ⟨2026, 1, 1⟩, ⟨2026, 7, 5⟩, true, false⟩
def tempCardTooLong : DriverCard := ⟨8, ⟨2026, 1, 1⟩, ⟨2026, 7, 6⟩, true, false⟩
def card1Broken : DriverCard := { card1 with defective := true }
#guard card1.validityOk
#guard !card1TooLong.validityOk
#guard tempCard.validityOk
#guard !tempCardTooLong.validityOk
#guard mayUse card1 7 ⟨2026, 3, 2⟩
#guard !mayUse card1 8 ⟨2026, 3, 2⟩
#guard !mayUse card1 7 ⟨2027, 3, 1⟩
#guard !mayUse card1Broken 7 ⟨2026, 3, 2⟩
-- Art. 26(5): no second card while one is valid; allowed after expiry
#guard !mayIssue [card1] 7 ⟨2026, 3, 2⟩
#guard mayIssue [card1] 7 ⟨2027, 3, 1⟩
#guard mayIssue [card1] 9 ⟨2026, 3, 2⟩
#guard !oneValidCard [card1, card1] 7 ⟨2026, 3, 2⟩
#guard oneValidCard [card1, tempCard] 7 ⟨2026, 3, 2⟩
#guard issueDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩

-- Art. 29(4), (5) and Art. 35(2): card lost on 25 December 2025
#guard replacementApplicationDeadline ⟨2025, 12, 25⟩ == ⟨2026, 1, 1⟩
#guard driveWithoutCardUntil ⟨2025, 12, 25⟩ == ⟨2026, 1, 9⟩
#guard cardFailureJourneyOk true true
#guard !cardFailureJourneyOk true false

-- Art. 34: signs and manual entries
#guard Sign.ofActivity .rest == .breakOrRest
#guard manualEntryPermitted .availability
#guard !manualEntryPermitted .driving
#guard !dailyUseOk true false
#guard dailyUseOk false false

-- Art. 33(2): retention for a year
#guard retentionUntil ⟨2025, 3, 10⟩ == ⟨2026, 3, 10⟩
#guard retentionOk ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩
#guard !retentionOk ⟨2025, 3, 10⟩ ⟨2026, 3, 9⟩

-- Art. 36: 28 days before 31 December 2024, 56 days from then
#guard lookBack ⟨2024, 12, 30⟩ == 28
#guard lookBack ⟨2024, 12, 31⟩ == 56
#guard mustProduce ⟨2024, 6, 29⟩ ⟨2024, 6, 1⟩
#guard !mustProduce ⟨2024, 6, 30⟩ ⟨2024, 6, 1⟩
#guard mustProduce ⟨2026, 3, 2⟩ ⟨2026, 1, 5⟩
#guard !mustProduce ⟨2026, 3, 2⟩ ⟨2026, 1, 4⟩
#guard !mustProduce ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩
#guard mustProduceCard .smartV2 false
#guard !mustProduceCard .analogue false

end EuLaw.Social.TachographsTests
