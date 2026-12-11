import EuLawLean.Aviation.AviationWorkingTime

/-!
# Directive 2000/79/EC: concrete cases

Crew members, rosters and figures are hypothetical but realistic. Times in minutes, amounts in
euro cents.
-/

namespace EuLaw.Aviation.AviationWorkingTime.Tests

open EuLaw.Time
open EuLaw.Aviation.AviationWorkingTime

-- Art. 4: entry into force on the day of publication; Art. 3 and Clause 10: deadline and review.
#guard inForce == ⟨2000, 12, 1⟩
#guard transpositionDeadline == ⟨2003, 12, 1⟩
#guard reviewDate == ⟨2005, 12, 1⟩
#guard decide (agreementConcluded < adopted) && decide (adopted < inForce)

-- Art. 5: addressed to the Member States.
#guard addressees == [.memberStates]

-- Art. 3: transposition by law on 28 November 2003, with every formality.
def lawOnTime : Transposition := ⟨some .legislation, ⟨2003, 11, 28⟩, true, true, true⟩
#guard lawOnTime.compliant

-- Art. 3: a social partner agreement in force only in March 2004 is late.
def lateAgreement : Transposition := ⟨some .socialPartnerAgreement, ⟨2004, 3, 1⟩, true, true, true⟩
#guard !lateAgreement.timely

-- Art. 3, C-46/05 Commission v Ireland: no measure adopted at all.
def noMeasure : Transposition := ⟨none, ⟨2005, 1, 1⟩, false, false, false⟩
#guard !noMeasure.compliant

-- Art. 3: no reference to the Directive.
def noReference : Transposition := ⟨some .legislation, ⟨2003, 6, 1⟩, true, false, true⟩
#guard !noReference.compliant

-- Clause 2(2): a cabin crew member of an airline established in a Member State is covered.
def cabinCrew : Worker := ⟨true, true, true⟩
#guard cabinCrew.isMobileStaff
-- Clause 2(2): a ground engineer is not a crew member.
def groundEngineer : Worker := ⟨false, true, true⟩
#guard !groundEngineer.isMobileStaff
-- Clause 2(2): crew of an undertaking established outside the Member States.
def thirdCountryCrew : Worker := ⟨true, true, false⟩
#guard !thirdCountryCrew.isMobileStaff
-- Clause 2(2): crew of a State (non-civil) aircraft.
def militaryCrew : Worker := ⟨true, false, true⟩
#guard !militaryCrew.isMobileStaff

-- Clause 2(3): off block at 06:00, on the stand at 08:15, engines stopped at 08:18.
def morningSector : Sector := ⟨true, 360, 495, 498⟩
#guard morningSector.blockTime == 138
-- Clause 2(3): engines shut down on the taxiway at 08:10, on stand at 08:15.
def towedIn : Sector := ⟨true, 360, 495, 490⟩
#guard towedIn.blockTime == 135
-- Clause 2(3): a tow to the hangar is not for the purpose of taking off.
def hangarTow : Sector := ⟨false, 600, 640, 600⟩
#guard hangarTow.blockTime == 0

-- Clause 2(3): a four-sector short-haul day: 138 + 95 + 102 + 90 minutes.
def shortHaulDay : List Sector :=
  [morningSector, ⟨true, 540, 635, 633⟩, ⟨true, 700, 800, 802⟩, ⟨true, 860, 950, 948⟩]
#guard blockTotal shortHaulDay == 425

-- Clause 8(2): long-haul captain, 1 850 duty hours with 880 block hours, 100 hours of standby
-- counted by national law: 1 950 hours in all.
def longHaulCaptain : AnnualRecord := ⟨hours 1850, hours 880, hours 100, true⟩
#guard longHaulCaptain.wellFormed
#guard longHaulCaptain.workingTime == hours 1950
#guard clause8Compliant directive longHaulCaptain
#guard longHaulCaptain.otherWorking == hours 1070

-- Clause 8(2): short-haul first officer, 920 block hours within 1 700 hours: over the block cap.
def busyFirstOfficer : AnnualRecord := ⟨hours 1700, hours 920, 0, true⟩
#guard withinWorkingCap directive busyFirstOfficer
#guard !withinBlockCap directive busyFirstOfficer
#guard !clause8Compliant directive busyFirstOfficer

-- Clause 8(2): a cabin crew member at 1 920 duty hours with 150 hours of counted standby.
def standbyHeavy : AnnualRecord := ⟨hours 1920, hours 700, hours 150, true⟩
#guard !withinWorkingCap directive standbyHeavy
#guard withinBlockCap directive standbyHeavy

-- Clause 8(3): within both caps but crammed into the summer season.
def summerPeak : AnnualRecord := ⟨hours 1600, hours 850, 0, false⟩
#guard !clause8Compliant directive summerPeak

-- Clause 8(2): exactly 2 000 and 900 hours complies.
#guard clause8Compliant directive atBothCaps
-- One more minute of block time does not.
def oneMinuteOver : AnnualRecord := ⟨hours 2000, hours 900 + 1, 0, true⟩
#guard !clause8Compliant directive oneMinuteOver

-- Comparison with Directive 2003/88: 48 h over 48 weeks is 2 304 h.
#guard EuLaw.Social.WorkingTime.weeklyMax * 48 == hours 2304

-- Clause 9(b): local days that may carry duty or standby.
#guard maxDutyDays 2026 == 269
#guard maxDutyDays 2028 == 270

-- Clause 9: a 2027 roster with days 1 to 8 of each month off, notified in advance.
def offDay (y m d : Nat) : FreeDay := ⟨⟨y, m, d⟩, true, true, true, false⟩
def eightPerMonth : List FreeDay :=
  (List.range 12).flatMap (fun i => (List.range 8).map (fun j => offDay 2027 (i + 1) (j + 1)))
#guard monthlyCounts eightPerMonth 2027 == List.replicate 12 8
#guard freeInYear eightPerMonth 2027 == 96
#guard clause9Compliant directive eightPerMonth 2027

-- Clause 9: seven days in every month meet (a) but not (b), 84 < 96.
def sevenPerMonth : List FreeDay :=
  (List.range 12).flatMap (fun i => (List.range 7).map (fun j => offDay 2027 (i + 1) (j + 1)))
#guard limbA directive (monthlyCounts sevenPerMonth 2027)
#guard freeInYear sevenPerMonth 2027 == 84
#guard !clause9Compliant directive sevenPerMonth 2027

-- Clause 9: the same roster checked against 2026 counts nothing.
#guard freeInYear eightPerMonth 2026 == 0

-- Clause 9: a day on home standby is not free of all standby.
def standbyDay : FreeDay := ⟨⟨2027, 2, 20⟩, true, false, true, false⟩
#guard !standbyDay.counts
-- Clause 9: a day off not notified in advance does not count.
def shortNotice : FreeDay := ⟨⟨2027, 2, 21⟩, true, true, false, false⟩
#guard !shortNotice.counts
-- Clause 9 and Clause 3 (Assumption): a day of annual leave does not count.
def leaveDay : FreeDay := ⟨⟨2027, 2, 22⟩, true, true, true, true⟩
#guard !leaveDay.counts
-- An invalid date (30 February) does not count.
def bogus : FreeDay := ⟨⟨2027, 2, 30⟩, true, true, true, false⟩
#guard !bogus.counts

-- Clause 9: in the eight-a-month roster, February loses one day to standby: still 7 in February
-- but the year falls to 95.
def februaryStandby : List FreeDay :=
  eightPerMonth.map (fun f => if f.date == ⟨2027, 2, 8⟩ then { f with freeOfStandby := false } else f)
#guard freeInMonth februaryStandby 2027 2 == 7
#guard freeInYear februaryStandby 2027 == 95
#guard !clause9Compliant directive februaryStandby 2027

-- Clause 9: the same day entered twice counts once.
#guard freeInMonth (offDay 2027 3 1 :: eightPerMonth) 2027 3 == 8

-- Clause 3: four weeks for a five-day week, as under Art. 7 of Directive 2003/88.
#guard minimumLeaveDays directive 5 == 20
#guard minimumLeaveDays directive 5 == EuLaw.Social.WorkingTime.minimumLeaveDays 5
#guard leaveCompliant directive 5 20
#guard !leaveCompliant directive 5 18
-- Clause 3(2): allowance in lieu only on termination.
#guard allowanceInLieuAllowed true && !allowanceInLieuAllowed false

-- C-155/10: monthly averages over a representative period: basic salary 6 000 EUR, flying pay
-- 1 500 EUR, seniority supplement 200 EUR, time-away-from-base allowance 300 EUR.
def pilotPay : List (PayComponent × Nat) :=
  [(.basicSalary, 600000), (.intrinsicallyLinked, 150000), (.professionalStatus, 20000),
    (.ancillaryCosts, 30000)]
#guard minimumHolidayPay pilotPay == 770000
#guard totalPay pilotPay == 800000
-- C-155/10, operative part: the basic salary alone is not enough.
#guard minimumHolidayPay pilotPay > 600000

-- Clause 4(1)(a): free and confidential assessment on 15 January 2026 before an assignment on
-- 1 February 2026; with a 12-month national interval it covers 1 January 2027 but not 1 March
-- 2027.
def initialCheck : HealthAssessment := ⟨⟨2026, 1, 15⟩, true, true, true⟩
#guard initialAssessmentOk ⟨2026, 2, 1⟩ [initialCheck]
#guard periodicAssessmentOk 12 ⟨2027, 1, 1⟩ [initialCheck]
#guard !periodicAssessmentOk 12 ⟨2027, 3, 1⟩ [initialCheck]
-- Clause 4(1)(a): an assessment charged to the worker does not qualify.
def paidCheck : HealthAssessment := ⟨⟨2026, 1, 15⟩, false, true, false⟩
#guard !initialAssessmentOk ⟨2026, 2, 1⟩ [paidCheck]
-- Clause 4(2): results disclosed to the employer's managers do not qualify.
def leakedCheck : HealthAssessment := ⟨⟨2026, 1, 15⟩, true, false, false⟩
#guard !initialAssessmentOk ⟨2026, 2, 1⟩ [leakedCheck]

-- Clause 4(1)(b): a night-rotation flight attendant with a recognised sleep disorder.
#guard mustTransferToDayWork true true true
#guard !mustTransferToDayWork true true false

-- Clauses 5 to 7.
#guard (EmployerDuties.mk true true true).compliant
#guard !(EmployerDuties.mk true false true).compliant
#guard informationDue true && !informationDue false

-- Art. 2(1): a national regime of 1 800 hours, 850 block hours, 8 and 104 free days, 5 weeks.
def stricter : Limits := ⟨hours 1800, hours 850, 8, 104, 5⟩
#guard art2Permitted stricter
-- Art. 2(1): 2 100 hours is below the minimum protection.
def laxer : Limits := ⟨hours 2100, hours 900, 7, 96, 4⟩
#guard !art2Permitted laxer

-- Art. 2(2): raising the cap from 1 800 to 1 900 hours (lowering protection) on the ground
-- that the Directive allows 2 000.
def reductionByImplementation : NationalChange := ⟨stricter, { stricter with annualWorking := hours 1900 }, true⟩
#guard reductionByImplementation.reduces
#guard !reductionByImplementation.allowed
-- Art. 2(2): the same change later, on other grounds, within the minimum.
def laterReduction : NationalChange := ⟨stricter, { stricter with annualWorking := hours 1900 }, false⟩
#guard laterReduction.allowed
-- Art. 2(2): no change can go below the minimum.
def belowMinimum : NationalChange := ⟨stricter, laxer, false⟩
#guard !belowMinimum.allowed

-- A whole year: the long-haul captain with the eight-a-month roster and 25 days of leave.
def captainYear : CrewYear := ⟨2027, longHaulCaptain, eightPerMonth, 5, 25⟩
#guard captainYear.compliant directive
-- Under the stricter national regime the 1 950 hours and 96 days are too many and too few.
#guard !captainYear.compliant stricter

end EuLaw.Aviation.AviationWorkingTime.Tests
