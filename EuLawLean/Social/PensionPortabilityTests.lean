import EuLawLean.Social.PensionPortability

/-!
# Tests: Directive 2014/50/EU, supplementary pension rights of mobile workers

Concrete cases checked at build time. Amounts are in cents, rates in basis points. The schemes
and national thresholds below are hypothetical illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.PensionPortabilityTests

open EuLaw.Time
open EuLaw.Social.PensionPortability

/-! ## Dates (Arts. 8 to 10) -/

#guard entryIntoForce == ⟨2014, 5, 20⟩
#guard transpositionDeadline == ⟨2018, 5, 21⟩

/-! ## Scope (Art. 2) -/

/-- Art. 2(2)(a): closed to new members since 2010 and still closed. -/
def closedLegacy : Scheme := { closedFrom := some ⟨2010, 1, 1⟩ }
#guard !closedLegacy.inScope ⟨2025, 6, 1⟩

/-- Closed only after entry into force: in scope. -/
def closedLater : Scheme := { closedFrom := some ⟨2016, 1, 1⟩ }
#guard closedLater.inScope ⟨2025, 6, 1⟩

/-- Closed in 2010 but reopened in 2020: in scope after reopening. -/
def reopened : Scheme := { closedFrom := some ⟨2010, 1, 1⟩, reopenedOn := some ⟨2020, 1, 1⟩ }
#guard !reopened.inScope ⟨2019, 12, 31⟩
#guard reopened.inScope ⟨2020, 1, 1⟩

/-- Art. 2(2)(b): intervention from 1 March 2022 to 30 June 2023. -/
def restored : Scheme := { intervention := some (⟨2022, 3, 1⟩, some ⟨2023, 6, 30⟩) }
#guard restored.inScope ⟨2022, 2, 28⟩
#guard !restored.inScope ⟨2023, 1, 1⟩
#guard !restored.inScope ⟨2023, 6, 30⟩
#guard restored.inScope ⟨2023, 7, 1⟩

-- Art. 2(1) and 2(2)(c), (d).
#guard !({ arrangement := .socialSecurity883 } : Scheme).inScope ⟨2025, 1, 1⟩
#guard !({ arrangement := .pensionReserveFund } : Scheme).inScope ⟨2025, 1, 1⟩
#guard !({ arrangement := .oneOffPayment } : Scheme).inScope ⟨2025, 1, 1⟩

-- Art. 2(3).
#guard !Benefit.invalidity.governedBy .preservation
#guard Benefit.survivor.governedBy .information
#guard !Benefit.survivor.governedBy .acquisition

/-! ## Outgoing workers (Arts. 2(5) and 3(g)) -/

/-- A member who leaves Brussels for a job in Rotterdam. -/
def toRotterdam : Departure := ⟨true, .other, true⟩
#guard toRotterdam.outgoing
-- Retiring is not leaving as an outgoing worker.
#guard !({ toRotterdam with reason := .pensionEligibility } : Departure).outgoing
-- Moving from Lyon to Paris is not covered (Art. 2(5)).
#guard !({ toRotterdam with movesBetweenMemberStates := false } : Departure).outgoing

/-! ## Acquisition (Art. 4(1)(a) and (b)) -/

/-- One year of waiting and two years of vesting: exactly three years. -/
def oneAndTwo : Rules := { waitingMonths := 12, vestingMonths := 24 }
#guard oneAndTwo.compliant
-- A five-year vesting period is too long.
#guard !({ vestingMonths := 60 } : Rules).compliant
-- A waiting period of 18 months plus 24 months' vesting is too long.
#guard !({ waitingMonths := 18, vestingMonths := 24 } : Rules).compliant
-- A vesting age of 25 is too high; 21 is allowed.
#guard !({ vestingAge := some 25 } : Rules).compliant
#guard ({ vestingAge := some 21 } : Rules).compliant
-- Art. 7(1): one year less of vesting is more favourable, so still compliant.
#guard ({ waitingMonths := 12, vestingMonths := 12 } : Rules).atLeastAsFavourable oneAndTwo

/-- Born 10 June 1995, employed from 1 September 2019. -/
def engineer (last : Date) : Career := ⟨⟨1995, 6, 10⟩, ⟨2019, 9, 1⟩, last⟩

-- Membership from 1 September 2020; three years of employment are complete on 31 August 2022.
#guard oneAndTwo.membershipStart (engineer ⟨2022, 8, 31⟩) == ⟨2020, 9, 1⟩
#guard oneAndTwo.vested (engineer ⟨2022, 8, 31⟩)
#guard !oneAndTwo.vested (engineer ⟨2022, 8, 30⟩)
#guard guaranteeMet transpositionDeadline (engineer ⟨2022, 8, 31⟩)
#guard !guaranteeMet transpositionDeadline (engineer ⟨2022, 8, 30⟩)

-- Month ends: one month then one month from 31 January 2020 ends on 29 March, two months at
-- once on 31 March.
#guard ({ waitingMonths := 1, vestingMonths := 1 } : Rules).vestingDay
    ⟨⟨1990, 1, 1⟩, ⟨2020, 1, 31⟩, ⟨2020, 3, 29⟩⟩ == (Date.toDays ⟨2020, 3, 29⟩)
#guard (Date.addMonths ⟨2020, 1, 31⟩ 2) == ⟨2020, 3, 31⟩

-- Vesting age 21 for a worker born on 29 February 2004: reached on 28 February 2025.
#guard ({ vestingAge := some 21 } : Rules).ageMet ⟨⟨2004, 2, 29⟩, ⟨2022, 1, 1⟩, ⟨2025, 2, 28⟩⟩
#guard !({ vestingAge := some 21 } : Rules).ageMet ⟨⟨2004, 2, 29⟩, ⟨2022, 1, 1⟩, ⟨2025, 2, 27⟩⟩

-- Recital 17: a membership age of 25 is not capped.
#guard lateMembership.compliant && !lateMembership.vested youngMover

/-! ## Outcome on departure (Arts. 4(1)(c) and 5(1)) -/

#guard outcome {} oneAndTwo toRotterdam (engineer ⟨2022, 8, 31⟩) == .dormant
#guard outcome {} oneAndTwo toRotterdam (engineer ⟨2022, 8, 30⟩) == .refund
#guard outcome closedLegacy oneAndTwo toRotterdam (engineer ⟨2022, 9, 1⟩) == .notCovered

/-! ## Refund (Art. 4(1)(c)) -/

/-- Defined benefit scheme: EUR 3,600 of contributions. -/
def dbPot : Contributions := { refundable := 360000 }
#guard refundCompliant dbPot 360000
#guard !refundCompliant dbPot 300000

/-- Defined contribution scheme after a market fall: EUR 3,600 paid, worth EUR 3,100. -/
def dcPot : Contributions := { refundable := 360000, investmentValue := 310000, risk := .worker }
#guard refundCompliant dcPot 310000
#guard refundCompliant dcPot 360000
#guard !refundCompliant dcPot 300000

/-! ## Dormant rights (Art. 5(2)) -/

-- EUR 10,000 kept at its nominal value for five years.
#guard adjustAll .nominal 1000000 5 == 1000000
-- A 2.5 % scheme interest rate over three years, rounded down each year.
#guard adjustAll (.schemeInterest 250) 1000000 3 == 1076890
-- Inflation of 3 % with a proportionate limit of 2 %.
#guard (Treatment.indexed 300 200).adjust 1000000 == 1020000
-- An 8 % investment loss.
#guard (Treatment.investmentReturn true 800).adjust 1000000 == 920000
-- Example (a) only fits nominal-sum schemes.
#guard !Treatment.nominal.admissible .valueChanges

/-! ## Small benefits (Art. 5(3)) -/

/-- A hypothetical national threshold of EUR 2,000. -/
def smallPots : SmallBenefitRule := { allowed := true, threshold := 200000 }
#guard smallPots.mayPayOut 150000 true true
#guard !smallPots.mayPayOut 250000 true true
#guard !smallPots.mayPayOut 150000 true false
#guard !({} : SmallBenefitRule).mayPayOut 100 true true
#guard capitalSum 150000 == 150000

/-! ## Information (Art. 6) -/

-- An assessment of 15 March 2025 is recent enough for a request on 15 March 2026, not on 16.
#guard assessmentRecent ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩
#guard !assessmentRecent ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩

-- Once-a-year option: last answered on 2 May 2025.
#guard !mustAnswer true (some ⟨2025, 5, 2⟩) ⟨2026, 4, 30⟩
#guard mustAnswer true (some ⟨2025, 5, 2⟩) ⟨2026, 5, 2⟩
#guard mustAnswer false (some ⟨2025, 5, 2⟩) ⟨2025, 6, 1⟩

/-- A written reply to an active member of a scheme allowing early capital access. -/
def reply : Reply :=
  { items := [.acquisitionConditions, .vestedValue, .futureDormantTreatment, .adviceStatement]
    assessedOn := ⟨2025, 12, 31⟩, written := true, clear := true,
    withinReasonablePeriod := true }
#guard reply.compliant .activeMember true ⟨2026, 2, 10⟩
-- Without the advice statement the reply falls short.
#guard !({ reply with items := reply.items.take 3 } : Reply).compliant .activeMember true
    ⟨2026, 2, 10⟩
-- The same items do not answer a deferred beneficiary.
#guard !reply.compliant .deferredBeneficiary false ⟨2026, 2, 10⟩

end EuLaw.Social.PensionPortabilityTests
