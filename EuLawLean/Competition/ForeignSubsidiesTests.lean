import EuLawLean.Competition.ForeignSubsidies

/-!
# Foreign Subsidies Regulation 2022/2560: tests

Cases follow the structure of real cases (e&/PPF Telecom, ADNOC/Covestro, the CRRC rolling
stock tender in Bulgaria) but figures and dates are illustrative unless stated otherwise.
Holidays: the Commission holidays 2026 and 2027 of `MergerProcedure`.
-/

namespace EuLaw.Competition.ForeignSubsidiesTests

open EuLaw.Time EuLaw.Competition.ForeignSubsidies EuLaw.Competition.MergerProcedure

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-! ## Art. 3 -/

def stateLoan : Contribution :=
  { provider := .publicAuthority, financialContribution := true, benefit := true, limited := true }

#guard stateLoan.isForeignSubsidy
#guard !{ stateLoan with provider := .notAttributable }.isForeignSubsidy
#guard !{ stateLoan with limited := false }.isForeignSubsidy
-- Art. 16(3): no evidence of a benefit, but the information was withheld.
#guard { stateLoan with benefit := false, benefitInformationWithheld := true }.isForeignSubsidy

/-! ## Art. 4(2) and (3): rolling three-year periods -/

/-- 21 third countries, EUR 200 000 each on the same day: EUR 4.2 million in total. -/
def manyCountries : List Grant :=
  (List.range 21).map fun c => ⟨c, ⟨2025, 3, 1⟩, 200000⟩

#guard maxWindow manyCountries == 4200000
-- Art. 4(3) applies per third country, so the total above EUR 4 million does not matter.
#guard presumption manyCountries == .notDistortive

/-- Two grants from one country, three years and one day apart: never in the same period. -/
def spread : List Grant := [⟨1, ⟨2020, 1, 1⟩, 3000000⟩, ⟨1, ⟨2023, 1, 2⟩, 3000000⟩]
#guard maxWindow spread == 3000000
#guard presumption spread == .unlikely

/-- The same grants one day closer: within one period, EUR 6 million. -/
def close : List Grant := [⟨1, ⟨2020, 1, 1⟩, 3000000⟩, ⟨1, ⟨2022, 12, 31⟩, 3000000⟩]
#guard maxWindow close == 6000000
#guard presumption close == .caseByCase

-- 150 000 from one country plus 100 000 from another: each under EUR 200 000.
#guard presumption [⟨1, ⟨2024, 5, 1⟩, 150000⟩, ⟨2, ⟨2024, 6, 1⟩, 100000⟩] == .notDistortive
-- 250 000 from one country: not de minimis, but under EUR 4 million.
#guard presumption [⟨1, ⟨2024, 5, 1⟩, 250000⟩] == .unlikely

/-! ## Art. 5 and the decisions -/

/-- An unlimited State guarantee (structure of e&/PPF and ADNOC/Covestro). -/
def unlimitedGuarantee : Features :=
  { guarantee := true, guaranteeUnlimitedInAmount := true, guaranteeUnlimitedInDuration := true }

#guard unlimitedGuarantee.mostLikely
-- Capped in amount: outside Art. 5(1)(b) on the model's reading.
#guard !{ unlimitedGuarantee with guaranteeUnlimitedInAmount := false }.mostLikely
#guard ({ ailing := true } : Features).mostLikely
#guard !({ ailing := true, viableRestructuringPlan := true } : Features).mostLikely

def guaranteeCase : Assessment :=
  { subsidy := true, grants := [⟨7, ⟨2022, 1, 1⟩, 5000000000⟩], features := unlimitedGuarantee }

#guard guaranteeCase.distorts
#guard guaranteeCase.concentration == .prohibition
-- Removing the guarantee as a commitment (e&/PPF, ADNOC/Covestro): decision with commitments.
#guard { guaranteeCase with commitmentsSufficient := true }.concentration == .commitments
-- Art. 5(2) rebuttal.
#guard { guaranteeCase with rebutted := true }.concentration == .noObjection
-- Art. 6 balancing.
#guard { guaranteeCase with positiveEffectsOutweigh := true }.exOfficio == .noObjection
#guard guaranteeCase.exOfficio == .redressiveMeasures
#guard guaranteeCase.procurement == .prohibitionOfAward
-- The same features with only de minimis amounts: never distortive.
#guard !{ guaranteeCase with grants := [⟨7, ⟨2022, 1, 1⟩, 150000⟩] }.distorts

/-! ## Chapter 3: notifiability -/

def bigAcquirer : Undertaking := ⟨false, 0, 2000000000⟩
def euTarget : Undertaking := ⟨true, 600000000, 0⟩
def smallTarget : Undertaking := ⟨true, 499999999, 0⟩

def acquisition : Concentration := { kind := .acquisition, parties := [bigAcquirer], target := euTarget }
#guard acquisition.notifiable
#guard !{ acquisition with target := smallTarget }.notifiable
-- A huge EU acquirer does not make a small target notifiable.
#guard !{ acquisition with parties := [⟨true, 50000000000, 2000000000⟩], target := smallTarget }.notifiable
-- Exactly EUR 50 million of contributions: not "more than".
#guard !{ acquisition with parties := [⟨false, 0, 50000000⟩] }.notifiable
#guard { acquisition with parties := [⟨false, 0, 50000001⟩] }.notifiable
-- A target not established in the Union does not count.
#guard !{ acquisition with target := some ⟨false, 600000000, 0⟩ }.notifiable
-- Art. 20(4) exceptions.
#guard !{ acquisition with excepted := true }.notifiable
-- Joint venture: only the JV's turnover counts, the parents' contributions are added.
def jv : Concentration :=
  { kind := .jointVenture, parties := [⟨true, 9000000000, 30000000⟩, ⟨false, 0, 30000000⟩],
    target := some ⟨true, 100000000, 0⟩ }
#guard !jv.notifiable
#guard { jv with target := some ⟨true, 500000000, 0⟩ }.notifiable
-- Merger: any merging undertaking.
#guard ({ kind := .merger, parties := [⟨true, 700000000, 0⟩, ⟨false, 0, 60000000⟩] } : Concentration).notifiable
-- Call-in (Art. 21(5)) only before implementation.
#guard { acquisition with target := smallTarget }.mustNotify true false
#guard !{ acquisition with target := smallTarget }.mustNotify true true
-- Delegated act range (Art. 49(1)).
#guard admissibleThreshold 500000000 400000000
#guard !admissibleThreshold 500000000 399999999
#guard { acquisition with target := smallTarget }.notifiableAt 450000000
#guard thresholdDelegationActive ⟨2026, 12, 10⟩
#guard !thresholdDelegationActive ⟨2030, 1, 12⟩

/-! ## Chapter 3: time limits (complete notification Monday 2 March 2026) -/

def notified : ConcCase := { receipt := ⟨2026, 3, 2⟩ }

-- 25 working days, with the Easter holidays 2, 3 and 6 April 2026: Thursday 9 April.
#guard notified.preliminaryEnd commissionHolidays == day 2026 4 9
#guard !notified.mayImplement commissionHolidays (day 2026 4 9)
#guard notified.mayImplement commissionHolidays (day 2026 4 10)

def inDepthCase : ConcCase := { notified with opening := some (day 2026 4 8) }
#guard inDepthCase.standstillEnd commissionHolidays == addWorkingDays commissionHolidays (day 2026 4 8) 90
-- An opening after the 25 working days is ineffective (Art. 25(2)).
#guard { notified with opening := some (day 2026 4 10) }.standstillEnd commissionHolidays
  == day 2026 4 9
-- Commitments: 105 working days; plus a 20-day extension: 125.
#guard ({ commitments := true, partiesRequest := some (10, 20) } : ConcInDepth).workingDays == 125
-- A request after working day 15 does not count.
#guard ({ partiesRequest := some (16, 20) } : ConcInDepth).workingDays == 90
-- Prohibition decision: implementation barred for good.
#guard !{ inDepthCase with decision := some (day 2026 8 1, .prohibition) }.mayImplement
  commissionHolidays (day 2027 1 1)
-- Derogation (Art. 24(3)).
#guard { notified with derogation := true }.mayImplement commissionHolidays (day 2026 3 3)

/-! ## Chapter 4: public procurement -/

/-- Rolling stock tender (structure of the CRRC Bulgarian case, 2024): EUR 610 million. -/
def rollingStock : Tender := { estimatedValue := 610000000, ffcPerCountry := [1500000000] }
#guard rollingStock.notifiable
#guard rollingStock.submission == .notification
-- Same tender, contributions below EUR 4 million per country: declaration.
#guard { rollingStock with ffcPerCountry := [3999999, 3999999] }.submission == .declaration
-- Below the value threshold: nothing to submit.
#guard { rollingStock with estimatedValue := 200000000 }.submission == .nothing
-- Lots: EUR 300 million in total, bidding for one lot of EUR 125 million.
#guard { rollingStock with estimatedValue := 300000000, lots := true, lotsAppliedValue := 125000000 }.notifiable
#guard !{ rollingStock with estimatedValue := 300000000, lots := true, lotsAppliedValue := 124999999 }.notifiable
-- Defence and extreme urgency are outside Chapter 4; single operator: information only.
#guard { rollingStock with defence := true }.submission == .nothing
#guard { rollingStock with singleOperator := true }.submission == .information
-- Main subcontractor: more than 20 % of the tender value.
#guard isMain false 21 100
#guard !isMain false 20 100
#guard isMain true 1 100
#guard submissions true == 2

/-! ### Procurement time limits (complete notification Monday 7 September 2026) -/

def ppReceipt : Date := ⟨2026, 9, 7⟩
-- 20 working days: Monday 5 October 2026.
#guard ({} : PPReview).deadline commissionHolidays ppReceipt == day 2026 10 5
-- Extended by 10: Monday 19 October 2026.
#guard ({ preliminaryExtended := true } : PPReview).deadline commissionHolidays ppReceipt == day 2026 10 19
-- In-depth: 110 working days from receipt, with 2 November and 24-31 December 2026 off:
-- Thursday 18 February 2027.
#guard ({ inDepth := true } : PPReview).deadline commissionHolidays ppReceipt == day 2027 2 18
#guard ({ inDepth := true } : PPReview).deadline commissionHolidays ppReceipt ==
  addWorkingDays commissionHolidays ppReceipt.toDays 110
#guard !mayAwardToNotifier commissionHolidays {} ppReceipt none (day 2026 10 5)
#guard mayAwardToNotifier commissionHolidays {} ppReceipt none (day 2026 10 6)
#guard !mayAwardToNotifier commissionHolidays { inDepth := true } ppReceipt
  (some (day 2027 1 20, .prohibitionOfAward)) (day 2027 3 1)
#guard mayAwardToNotifier commissionHolidays { inDepth := true } ppReceipt
  (some (day 2027 1 20, .commitments)) (day 2027 1 20)
#guard mayAwardToDeclarant false

/-! ## Fines -/

def turnover : Nat := 20000000000
#guard fineCap .failureToNotify turnover == 2000000000
#guard fineCap .incorrectNotification turnover == 200000000
#guard fineCap .gunJumping turnover == 2000000000
-- 10 working days of delay, 365-day year: 5 % of EUR 54.79 million per day.
#guard periodicCap turnover 365 10 == 27397260
#guard periodicCap turnover 365 365 == 1000000000

/-! ## Limitation (Art. 38) -/

/-- A subsidy granted 1 March 2019, a request for information on 1 February 2029, no decision. -/
def review : Limitation :=
  { power := .review, start := ⟨2019, 3, 1⟩, interruptions := [⟨2029, 2, 1⟩] }
#guard review.expiry == day 2039 2 1
#guard !review.timeBarred ⟨2039, 2, 1⟩
#guard review.timeBarred ⟨2039, 2, 2⟩
-- A late interruption (after expiry) does not revive the period.
#guard ({ power := .review, start := ⟨2010, 3, 1⟩, interruptions := [⟨2020, 3, 2⟩] } : Limitation).timeBarred ⟨2021, 1, 1⟩
-- Repeated interruptions: capped at 20 years without a decision, uncapped after one.
def chain : Limitation :=
  { power := .review, start := ⟨2019, 3, 1⟩,
    interruptions := [⟨2028, 1, 1⟩, ⟨2037, 1, 1⟩] }
#guard chain.expiry == day 2039 3 1
#guard { chain with decisionTaken := true }.expiry == day 2047 1 1
-- Fines: 3 years.
#guard ({ power := .fines, start := ⟨2025, 6, 30⟩ } : Limitation).expiry == day 2028 6 30

/-! ## Dates -/

#guard subsidyInTime ⟨2018, 7, 12⟩
#guard !subsidyInTime ⟨2018, 7, 11⟩
#guard !concentrationInTime ⟨2023, 7, 11⟩
#guard guidelinesAdopted ≤ guidelinesDeadline
-- The first Art. 52(2) report is dated one day after the deadline.
#guard reviewDue 0 < firstReviewReport
#guard reviewDue 1 == ⟨2029, 7, 13⟩

end EuLaw.Competition.ForeignSubsidiesTests
