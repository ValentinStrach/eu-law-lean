import EuLawLean.Social.RoadTransportEnforcement

/-!
# Tests: Directive 2006/22/EC, enforcement of the road transport social legislation

Concrete cases checked at build time. The Member State figures, undertakings and logs are
invented illustrations, not data of any Member State.
-/

namespace EuLaw.Social.RoadTransportEnforcementTests

open EuLaw.Time
open EuLaw.Social
open EuLaw.Social.RoadTransportEnforcement

/-! ## Dates (Arts. 2(2), 16, 18) -/

-- Art. 18: published 11 April 2006, in force on 1 May 2006.
#guard inForce == ⟨2006, 5, 1⟩
-- Art. 16(1): transposition after entry into force.
#guard decide (inForce < transpositionDeadline)

/-! ## Minimum checks (Art. 2(3)) -/

-- A Member State with 2 000 000 days worked must check at least 60 000 (3 %).
#guard requiredDays 2000000 baseShareBp == 60000
-- Rounded up: 3 % of 1 001 days is 30.03, so 31 days.
#guard requiredDays 1001 baseShareBp == 31
-- With a 4 % implementing act: 80 000 days.
#guard requiredDays 2000000 (minShareBp true) == 80000

-- 70 000 days checked: 25 000 roadside (35.7 %) and 45 000 at premises (64.3 %).
def planA : CheckPlan := ⟨2000000, 25000, 45000⟩
#guard planA.wellFormed
#guard compliant ⟨2026, 6, 1⟩ false planA
-- Not enough if the Commission had raised the minimum to 4 %.
#guard !compliant ⟨2026, 6, 1⟩ true planA

-- 60 000 days: 10 000 roadside (16.7 %), 50 000 at premises: fine in 2007, not from 2008.
def planB : CheckPlan := ⟨2000000, 10000, 50000⟩
#guard compliant ⟨2007, 6, 1⟩ false planB
#guard !compliant ⟨2008, 1, 1⟩ false planB
#guard !splitOk ⟨2026, 6, 1⟩ planB

-- All checks at the roadside: share met, premises minimum failed.
def planC : CheckPlan := ⟨2000000, 60000, 0⟩
#guard shareOk planC baseShareBp
#guard !splitOk ⟨2026, 6, 1⟩ planC

-- Exactly 30 % roadside and 50 % premises (20 % free, here at premises).
def planD : CheckPlan := ⟨1000000, 9000, 21000⟩
#guard compliant ⟨2026, 6, 1⟩ false planD
-- One roadside day fewer breaks the 30 % (8 999 of 29 999 is below 30 %).
#guard !splitOk ⟨2026, 6, 1⟩ ⟨1000000, 8999, 21000⟩

-- Art. 2(3), second subparagraph: conditions for raising the share.
#guard mayRaise ⟨2026, 1, 1⟩ 9500
#guard !mayRaise ⟨2011, 12, 31⟩ 9500
-- "More than 90 %": exactly 90 % is not enough.
#guard !mayRaise ⟨2026, 1, 1⟩ 9000

-- Arts. 2(1) and 6(5): authority premises count as premises.
#guard comprehensiveWorkingTimeCheckAllowed .authorityPremises
#guard !comprehensiveWorkingTimeCheckAllowed .roadside

/-! ## Statistics (Art. 3) and Annex I -/

-- Art. 3: documents kept by the undertaking for one year.
#guard retentionUntil ⟨2026, 3, 10⟩ == ⟨2027, 3, 10⟩
-- Annex I: six roadside points, eleven at premises.
#guard (itemsFor .roadside).length == 6
#guard (itemsFor .undertakingPremises).length == 11
#guard (itemsFor .authorityPremises).contains .averageWorkingTime
#guard !(itemsFor .roadside).contains .averageWorkingTime
-- Annex I, Part A(2): a lorry (N3) at 95 km/h for 90 seconds; a coach (M3) at 100 km/h.
#guard speedExceedance .n3 95 90
#guard !speedExceedance .n3 95 60
#guard !speedExceedance .m3 100 600
#guard speedExceedance .m3 110 61
-- Annex II: three items of equipment.
#guard standardEquipment.length == 3
-- Art. 4(4): selection by country of registration is unlawful.
#guard !Selection.lawful (.ground .registrationCountry)
#guard Selection.lawful .random

/-! ## Concerted checks (Art. 5) -/

def joint : ConcertedCheck := ⟨3, true, true⟩
def premisesJoint : ConcertedCheck := ⟨2, true, false⟩
def notSimultaneous : ConcertedCheck := ⟨2, false, true⟩
#guard concertedOk (List.replicate 6 joint)
#guard !concertedOk (List.replicate 5 joint)
-- Joint premises checks and non-simultaneous checks do not count towards the six.
#guard !concertedOk (List.replicate 5 joint ++ [premisesJoint, notSimultaneous])

/-! ## Exchange of information (Art. 8) -/

-- A request received on Friday 19 December 2025, with 25 and 26 December and 1 January as
-- holidays of the requested Member State.
def hol : List Date := Reg1182_71.christmas2025
def received : Date := ⟨2025, 12, 19⟩
#guard received.weekday == .friday
-- Urgent: three working days, Wednesday 24 December 2025.
#guard Date.ofDays (replyDeadline hol received .urgent none) == ⟨2025, 12, 24⟩
#guard Date.ofDays (replyDeadline hol received .simpleRegister none) == ⟨2025, 12, 24⟩
-- Notice of insufficient reasoning: ten working days, Wednesday 7 January 2026.
#guard Date.ofDays (noticeDeadline hol received) == ⟨2026, 1, 7⟩
-- Standard reply: 25 working days, Wednesday 28 January 2026.
#guard Date.ofDays (replyDeadline hol received .standard none) == ⟨2026, 1, 28⟩
-- A mutually agreed limit of 15 working days applies; one of 30 does not.
#guard replyDays .standard (some 15) == 15
#guard replyDays .standard (some 30) == 25
-- Rejection only after notice and failure to substantiate.
#guard mayReject true true false
#guard !mayReject true true true
-- Art. 8(1)(a): periodic exchange at least every six months.
#guard periodicExchangeOk ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
#guard !periodicExchangeOk ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩
-- Art. 8(3): IMI or national registers only.
#guard Channel.allowed .imi && !Channel.allowed .other

/-! ## Annex III: banded rows -/

-- B1 to B4 (no extension allowed): 9h30 MI, 10h SI, 11h30 VSI, 13h30 MSI, 9h none.
#guard dailyDrivingSeriousness false 570 == some .minor
#guard dailyDrivingSeriousness false 600 == some .serious
#guard dailyDrivingSeriousness false 690 == some .verySerious
#guard dailyDrivingSeriousness false 809 == some .verySerious
#guard dailyDrivingSeriousness false 810 == some .mostSerious
#guard dailyDrivingSeriousness false 540 == none
-- B5 to B8 (extension allowed): 10h none, 10h30 MI, 11h SI, 12h VSI, 15h MSI.
#guard dailyDrivingSeriousness true 600 == none
#guard dailyDrivingSeriousness true 630 == some .minor
#guard dailyDrivingSeriousness true 660 == some .serious
#guard dailyDrivingSeriousness true 720 == some .verySerious
#guard dailyDrivingSeriousness true 900 == some .mostSerious
-- B9 to B16: weekly and fortnightly driving.
#guard weeklyBands.grade 3400 == some .minor
#guard weeklyBands.grade 3900 == some .verySerious
#guard weeklyBands.grade 4200 == some .mostSerious
#guard fortnightBands.grade 6749 == some .verySerious
#guard fortnightBands.grade 6750 == some .mostSerious
-- C1 to C3: 4h40, 5h, 6h of uninterrupted driving.
#guard breakBands.grade 280 == some .minor
#guard breakBands.grade 300 == some .serious
#guard breakBands.grade 360 == some .verySerious
-- D1 to D3: daily rest of 10h20, 10h, 9h59, 8h30, 8h29, 11h.
#guard dailyRestSeriousness .regular 620 == some .minor
#guard dailyRestSeriousness .regular 600 == some .minor
#guard dailyRestSeriousness .regular 599 == some .serious
#guard dailyRestSeriousness .regular 510 == some .serious
#guard dailyRestSeriousness .regular 509 == some .verySerious
#guard dailyRestSeriousness .regular 660 == none
-- D4 to D12: 8h MI, 7h59 SI, 7h SI, 6h59 VSI.
#guard dailyRestSeriousness .reduced 480 == some .minor
#guard dailyRestSeriousness .splitSecondPart 479 == some .serious
#guard dailyRestSeriousness .multiManning 420 == some .serious
#guard dailyRestSeriousness .reduced 419 == some .verySerious
-- D13 to D18: weekly rests.
#guard weeklyRestSeriousness true 1380 == some .minor
#guard weeklyRestSeriousness true 1200 == some .serious
#guard weeklyRestSeriousness true 1199 == some .verySerious
#guard weeklyRestSeriousness true 1440 == none
#guard weeklyRestSeriousness false 2520 == some .minor
#guard weeklyRestSeriousness false 2519 == some .serious
#guard weeklyRestSeriousness false 2159 == some .verySerious
-- D19 to D21 and E1 to E3: weekly rest started 2h, 3h, 12h late.
#guard lateWeeklyRestSeriousness 120 == some .minor
#guard lateWeeklyRestSeriousness 180 == some .serious
#guard lateWeeklyRestSeriousness 720 == some .verySerious
-- E4 to E6: 68h MI, 67h SI, 66h SI, 65h VSI, 69h none.
#guard twelveDayRestSeriousness 4080 == some .minor
#guard twelveDayRestSeriousness 4020 == some .serious
#guard twelveDayRestSeriousness 3960 == some .serious
#guard twelveDayRestSeriousness 3900 == some .verySerious
#guard twelveDayRestSeriousness 4140 == none
-- E7 and E8: night driving before the break, single-manned.
#guard nightDrivingSeriousness false 180 == none
#guard nightDrivingSeriousness false 200 == some .serious
#guard nightDrivingSeriousness false 270 == some .verySerious
#guard nightDrivingSeriousness true 300 == none

/-! ## Annex III: other rows -/

-- 35 non-banded rows: 7 in section 1 and 28 in section 2.
#guard allCodes.length == 35
#guard (allCodes.filter (fun c => c.annexSection == 2)).length == 28
-- Section 2: six MSI (G1, H3, H4, H5, H8, H9), four SI (H17, I1, I3, I4), the rest VSI.
#guard (allCodes.filter (fun c => c.annexSection == 2 && c.seriousness == .mostSerious)).length == 6
#guard (allCodes.filter (fun c => c.annexSection == 2 && c.seriousness == .serious)).length == 4
#guard (allCodes.filter (fun c => c.annexSection == 2 && c.seriousness == .verySerious)).length == 18
#guard Code.h8.seriousness == .mostSerious
#guard Code.d24.seriousness == .serious
#guard Code.i5.seriousness == .verySerious

/-! ## Link with Regulation 561/2006 -/

-- A day with 11 hours of driving, with the breaks of Art. 7, then a 12-hour rest.
def log11 : DrivingTime.Log :=
  { intervals := [DrivingTime.drive 270, DrivingTime.rest 45, DrivingTime.drive 270,
      DrivingTime.rest 45, DrivingTime.drive 120, DrivingTime.rest 720] }
#guard DrivingTime.drivingInfringements log11 == [.dailyDriving 0 660]
-- B3 where the extension is not allowed (VSI), B6 where it is (SI).
#guard (DrivingTime.drivingInfringements log11).map (classify false) == [some .verySerious]
#guard (DrivingTime.drivingInfringements log11).map (classify true) == [some .serious]
#guard classify true (.weeklyDriving 0 4300) == some .mostSerious
#guard classify true (.weeklyRestInVehicle 0) == some .verySerious

/-! ## Risk rating and premises checks (Arts. 6(1), 9) -/

-- Illustrative weights (not those of the common formula).
def w : Seriousness → Nat
  | .minor => 1
  | .serious => 3
  | .verySerious => 10
  | .mostSerious => 30
#guard riskScore w [.minor, .minor, .verySerious] == 12
#guard highRisk 30 (riskScore w [.mostSerious])
#guard !highRisk 30 (riskScore w [.minor, .serious])
-- Art. 6(1): only minor findings at the roadside do not trigger a premises check.
#guard !premisesCheckRequired [.minor, .minor]
#guard premisesCheckRequired [.minor, Code.h8.seriousness]

/-! ## Delegated acts (Art. 15a) -/

#guard delegationReportDue 0 == ⟨2024, 11, 1⟩
#guard oppositionDeadline 0 == ⟨2025, 5, 1⟩
#guard delegationPeriodEnd 1 == ⟨2030, 8, 1⟩
#guard objectionPeriodEnd ⟨2026, 1, 31⟩ false == ⟨2026, 3, 31⟩
#guard objectionPeriodEnd ⟨2026, 1, 31⟩ true == ⟨2026, 5, 31⟩

end EuLaw.Social.RoadTransportEnforcementTests
