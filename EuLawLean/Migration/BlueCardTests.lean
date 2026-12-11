import EuLawLean.Migration.BlueCard

/-!
# Directive (EU) 2021/1883 (EU Blue Card): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 25 to 32), national salary
thresholds (Art. 5(3) to (5)), admission and rejection (Arts. 5 and 7), validity (Art. 9(2)),
unemployment and withdrawal (Art. 8), procedure (Arts. 11 and 15), family members (Art. 17),
EU long-term residence (Art. 18), business stays (Art. 20) and long-term mobility (Arts. 21
and 22).
-/

namespace EuLaw.Migration.BlueCard.Tests

open EuLaw.Time EuLaw.Migration.BlueCard
open EuLaw.Migration.SchengenBorders (Stay)

/-! ## Dates (Arts. 25 to 32) -/

#guard entryIntoForce == ⟨2021, 11, 17⟩
#guard entryIntoForce < transpositionDeadline
#guard !applies ⟨2023, 11, 18⟩ && applies ⟨2023, 11, 19⟩
#guard statisticsDue 0 == ⟨2025, 11, 18⟩ && statisticsDue 1 == ⟨2026, 11, 18⟩
#guard reportDue 1 == ⟨2030, 11, 18⟩ && annexReportDue 1 == ⟨2028, 11, 18⟩

/-! ## National salary thresholds (Art. 5(3) to (5)) -/

-- Average gross annual salary of 50 000 euro; threshold at 1.2 times; lower threshold of
-- 50 000 euro for shortage occupations and recent graduates.
def stateA : NationalLaw :=
  { averageCents := 5000000, thresholdCents := 6000000, lowerThresholdCents := some 5000000 }

-- The same average with a threshold at 1.6 times and a labour market test.
def stateB : NationalLaw :=
  { averageCents := 5000000, thresholdCents := 8000000, labourMarketTest := true }

#guard stateA.compliant && stateB.compliant
-- A threshold of 1.7 times the average breaches Art. 5(3).
#guard !({ stateA with thresholdCents := 8500000 } : NationalLaw).compliant
-- A lower threshold below 80 % of the standard one breaches Art. 5(4).
#guard !({ stateB with lowerThresholdCents := some 6000000 } : NationalLaw).compliant
-- A lower threshold below the average breaches Art. 5(4).
#guard !({ stateA with lowerThresholdCents := some 4900000 } : NationalLaw).compliant
-- A minimum contract of nine months breaches Art. 5(1)(a).
#guard !({ stateA with minContractMonths := 9 } : NationalLaw).compliant
-- A standard validity of 12 months breaches Art. 9(2).
#guard !({ stateA with standardValidityMonths := 12 } : NationalLaw).compliant

#guard stateA.applicable none == 6000000
#guard stateA.applicable (some .shortage) == 5000000
-- stateB has no lower threshold: the standard one applies to everyone.
#guard stateB.applicable (some .recentGraduate) == 8000000

-- Art. 5(5): on renewal, either period still running is enough.
#guard recentGraduateRenewalOk 40 20 && recentGraduateRenewalOk 30 30
#guard !recentGraduateRenewalOk 36 24

/-! ## Admission and rejection (Arts. 5 and 7) -/

-- An engineer with a 12-month contract at 55 000 euro, recent graduate.
def engineer : Applicant :=
  { contractMonths := 12, salaryCents := 5500000, lowerBasis := some .recentGraduate }

#guard criteriaMet stateA engineer
-- Without the lower threshold, 55 000 euro is below 60 000.
#guard !criteriaMet stateA { engineer with lowerBasis := none }
#guard !criteriaMet stateB engineer
-- A four-month contract is too short.
#guard !criteriaMet stateA { engineer with contractMonths := 4 }

#guard entitled stateA engineer {}
#guard !entitled stateA { engineer with exclusions := [.posted] } {}
#guard mustReject stateA engineer { fraud := true }
#guard !mustReject stateA engineer { employerSanctioned := true }
#guard mayReject stateA engineer { employerSanctioned := true }
-- A fillable vacancy matters only where the Member State tests the labour market.
#guard !mayReject stateA engineer { vacancyFillable := true }
#guard mayReject { stateA with labourMarketTest := true } engineer { vacancyFillable := true }

/-! ## Validity (Art. 9(2)) -/

-- 12-month contract: at least 15 months.
#guard minValidity stateA 12 60 == 15
-- 22-month contract: capped at the standard 24 months.
#guard minValidity stateA 22 60 == 24
-- Open-ended contract but a passport valid for 10 more months.
#guard minValidity stateA 120 10 == 10
#guard validityOk stateA 12 60 15 && !validityOk stateA 12 60 14 && !validityOk stateA 12 60 30
#guard validityOk stateA 120 60 48

/-! ## Unemployment and withdrawal (Art. 8) -/

#guard unemploymentAllowed stateA 10 == 3 && unemploymentAllowed stateA 30 == 6
#guard unemploymentBreach stateA 10 4 && !unemploymentBreach stateA 30 4
#guard !unemploymentBreach { stateA with extraUnemploymentMonths := 3 } 10 5
#guard jobSearchMonths 12 == 3 && jobSearchMonths 24 == 6

#guard mustWithdraw stateA { monthsHeld := 6, fraud := true }
#guard !mustWithdraw stateA { monthsHeld := 18, employedAtThreshold := false, monthsUnemployed := 2 }
#guard mustWithdraw stateA { monthsHeld := 18, employedAtThreshold := false, monthsUnemployed := 4 }
-- Paid below the threshold for eight months of parental leave: tolerated only if the Member
-- State uses Art. 8(4), and never beyond 12 months.
def onLeave (months : Nat) : Holder :=
  { monthsHeld := 18, employedAtThreshold := false, protectedLeave := some months }

#guard mustWithdraw stateA (onLeave 8)
#guard !mustWithdraw stateA (onLeave 8) (tolerate := true)
#guard mustWithdraw stateA (onLeave 14) (tolerate := true)

/-! ## Procedure (Arts. 11, 9(5) and 15) -/

-- Complete application on Friday 1 March 2024: decision by 30 May 2024, or for a recognised
-- employer by Monday 1 April 2024 (30 days end on Sunday 31 March, Art. 3(4) of Regulation
-- 1182/71).
#guard decisionDeadline [] ⟨2024, 3, 1⟩ false == (⟨2024, 5, 30⟩ : Date).toDays
#guard decisionDeadline [] ⟨2024, 3, 1⟩ true == (⟨2024, 4, 1⟩ : Date).toDays
#guard decisionDeadline [] ⟨2024, 3, 1⟩ true 10 == (⟨2024, 4, 10⟩ : Date).toDays
#guard remarkReplyDeadline [] ⟨2024, 1, 31⟩ == (⟨2024, 2, 29⟩ : Date).toDays

-- Renewal: national law requires the application 60 days before expiry.
def stateC : NationalLaw := { stateA with renewalDaysBefore := some 60 }
#guard stateC.compliant
#guard !({ stateA with renewalDaysBefore := some 120 } : NationalLaw).compliant
#guard renewalTimely stateC ⟨2025, 1, 10⟩ ⟨2025, 3, 31⟩
#guard !renewalTimely stateC ⟨2025, 2, 10⟩ ⟨2025, 3, 31⟩
#guard renewalTimely stateA ⟨2025, 3, 30⟩ ⟨2025, 3, 31⟩
#guard mayStayDuringRenewal true false && !mayStayDuringRenewal false false

#guard maxSuspensionDays 6 == 30 && maxSuspensionDays 12 == 0

/-! ## Family members and EU long-term residence (Arts. 17 and 18) -/

#guard familyDecisionDeadline [] ⟨2024, 3, 1⟩ == (⟨2024, 5, 30⟩ : Date).toDays
#guard familyMinResidenceMonths == 0 && familyLabourWaitMonths == 0
-- Three years in Germany, then two years in France as a card holder.
#guard ltrDurationMet 60 24 && !ltrDurationMet 60 18
#guard absencesOk 6 15 && !absencesOk 12 12 && !absencesOk 10 20

/-! ## Business stays (Art. 20) -/

-- Two business trips of 40 days each in a second Member State.
#guard businessStaysOk [⟨⟨2025, 1, 1⟩, ⟨2025, 2, 9⟩, false⟩, ⟨⟨2025, 3, 1⟩, ⟨2025, 4, 9⟩, false⟩]
-- A third trip of 20 days in the same 180-day window breaches the rule.
#guard !businessStaysOk [⟨⟨2025, 1, 1⟩, ⟨2025, 2, 9⟩, false⟩, ⟨⟨2025, 3, 1⟩, ⟨2025, 4, 9⟩, false⟩,
  ⟨⟨2025, 5, 1⟩, ⟨2025, 5, 20⟩, false⟩]

/-! ## Long-term mobility (Arts. 21 and 22) -/

#guard mayMove false 12 && !mayMove false 11 && mayMove true 6
#guard mobilityApplicationDeadline [] ⟨2024, 1, 31⟩ == (⟨2024, 2, 29⟩ : Date).toDays
#guard workStartLatest [] ⟨2024, 3, 1⟩ == (⟨2024, 4, 1⟩ : Date).toDays
#guard mobilityDecisionDeadline [] ⟨2024, 3, 1⟩ false == (⟨2024, 4, 1⟩ : Date).toDays
#guard mobilityDecisionDeadline [] ⟨2024, 3, 1⟩ true == (⟨2024, 4, 30⟩ : Date).toDays
#guard mobilityMustReject true false false false && !mobilityMustReject true false true false
#guard !mobilityLabourTestAllowed stateA && mobilityLabourTestAllowed stateB
#guard familyMobilityDecisionDeadline [] ⟨2024, 3, 1⟩ false == (⟨2024, 4, 1⟩ : Date).toDays
#guard !firstStateMayWithdraw true && mustReadmit true false

end EuLaw.Migration.BlueCard.Tests
