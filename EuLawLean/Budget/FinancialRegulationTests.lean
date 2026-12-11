import EuLawLean.Budget.FinancialRegulation

/-!
# Regulation (EU, Euratom) 2024/2509: tests with stylised cases

Every case is invented: dates, amounts, creditors and contractors are not those of any real
file. ECB rates are stylised inputs, not the published rates. No holiday list is used except
where stated; weekends are always taken into account.
-/

namespace EuLaw.Budget.FinancialRegulationTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Budget.FinancialRegulation

/-! ## Art. 280: dates -/

#guard entryIntoForce == ⟨2024, 9, 29⟩
#guard applicationDate == ⟨2024, 9, 30⟩
#guard art48_2bUntil == ⟨2027, 12, 31⟩

/-! ## Arts. 6, 9 and 17 -/

#guard principles.length == 9
#guard yearStart 2027 == ⟨2027, 1, 1⟩ && yearEnd 2027 == ⟨2027, 12, 31⟩
#guard financialYear ⟨2026, 12, 31⟩ == 2026
#guard balanced 100 100 && !balanced 100 99

/-! ## Art. 11(2): advance commitments, amounts in cents -/

#guard advanceCommitmentFrom 2026 == ⟨2026, 10, 15⟩
-- EUR 4 million of current administrative appropriations: EUR 1 million in advance.
#guard advanceCap .routineAdministrative 400000000 == 100000000
#guard advanceCap .eagfRoutine 400000000 == 300000000

/-! ## Art. 12: carry-overs -/

#guard CarryOver.commitUntil 2026 (.preparatoryStages false) == some ⟨2027, 3, 31⟩
#guard CarryOver.commitUntil 2026 (.preparatoryStages true) == some ⟨2027, 12, 31⟩
#guard CarryOver.commitUntil 2026 .lateBasicAct == some ⟨2027, 12, 31⟩
#guard CarryOver.commitUntil 2026 .coverCommitments == none
-- A basic act adopted on 20 November 2026 and not committed: point (b) applies.
#guard lateBasicActQualifies 2026 ⟨2026, 11, 20⟩ false
-- Adopted on 30 September: not in the final quarter.
#guard !lateBasicActQualifies 2026 ⟨2026, 9, 30⟩ false
#guard decisionInTime 2026 ⟨2027, 2, 15⟩
#guard !decisionInTime 2026 ⟨2027, 2, 16⟩
#guard informDeadline 2026 == ⟨2027, 3, 15⟩
-- Staff expenditure is never carried over under Art. 12(2).
#guard !nonAutomaticCarryOverAllowed false true
-- Adjustment of EUR 900 million, initial EUR 40 billion: capped at 2 %, EUR 800 million.
#guard agriculturalCarryOverCap 90000000000 4000000000000 == 80000000000
#guard agriculturalCarryOverCap 50000000000 4000000000000 == 50000000000
#guard AutomaticCarryOver.usableUntil 2026 .solidarityReserve == some ⟨2027, 12, 31⟩
#guard AutomaticCarryOver.usableUntil 2026 (.internalAssigned true) == none
#guard nonDifferentiatedPayableUntil 2026 == ⟨2027, 12, 31⟩

/-! ## Art. 16: provisional twelfths -/

-- Chapter of EUR 12 000 last year, EUR 10 000 in the draft; two months elapsed.
#guard commitmentCap 1200000 1000000 2 == 500000
-- Nine months elapsed: the draft caps the amount.
#guard commitmentCap 1200000 1000000 9 == 1000000
#guard monthlyPaymentCap 1200000 600000 == 50000
#guard twelfthsAllowed 4 false && !twelfthsAllowed 5 false && twelfthsAllowed 5 true
-- Council decision of 15 January 2027 without reaction: in force on 14 February.
#guard councilDecisionInForce ⟨2027, 1, 15⟩ .none == some ⟨2027, 2, 14⟩
#guard councilDecisionInForce ⟨2027, 1, 15⟩ (.reduces ⟨2027, 2, 1⟩) == none
/-- Art. 16(4)(b): the Parliament waives on 22 January 2027. -/
def waived : ParliamentReaction := .noReduction ⟨2027, 1, 22⟩
#guard councilDecisionInForce ⟨2027, 1, 15⟩ waived == some ⟨2027, 1, 22⟩

/-! ## Arts. 98, 99 and 104 -/

-- Debt claimable from 10 March 2021; debit note on 9 March 2026: in time.
#guard debitNoteInTime [] ⟨2021, 3, 10⟩ ⟨2026, 3, 9⟩ false
-- Sent in 2027: late, unless the delay was the debtor's.
#guard !debitNoteInTime [] ⟨2021, 3, 10⟩ ⟨2027, 1, 4⟩ false
#guard debitNoteInTime [] ⟨2021, 3, 10⟩ ⟨2027, 1, 4⟩ true
-- ECB rate of 2.15 %: 10.15 % for a service contract, 5.65 % otherwise.
#guard defaultRate 215 .supplyOrServiceContract == 1015
#guard defaultRate 215 .other == 565
#guard defaultRate 215 .fine == 565
-- Art. 99(5): a negative total is set at zero.
#guard defaultRate (-500) .other == 0
-- EUR 100 000 at 10.15 % for 30 days: EUR 834.24.
#guard interest 10000000 1015 30 == 83424
/-- Art. 104: a reasoned request with a bank guarantee. -/
def guaranteed : AdditionalTimeRequest :=
  { writtenReasonedRequest := true, interestUndertaking := true, guarantee := true }
/-- Art. 104: the same request without any guarantee. -/
def unguaranteed : AdditionalTimeRequest := { guaranteed with guarantee := false }
#guard guaranteed.allowed
#guard !unguaranteed.allowed

/-! ## Art. 105: limitation -/

/-- Art. 105(2): the debit-note deadline expired on Monday 16 March 2020. -/
def debt : Entitlement := { start := ⟨2020, 3, 16⟩ }

-- Five years end on Sunday 16 March 2025, extended to Monday 17 March (Art. 4).
#guard debt.recoverable [] ⟨2025, 3, 17⟩
#guard !debt.recoverable [] ⟨2025, 3, 18⟩
/-- Art. 105(3): a reminder notified on Sunday 10 June 2024 restarts the period. -/
def debtReminded : Entitlement := { debt with restarts := [.interruption ⟨2024, 6, 10⟩] }
#guard debtReminded.recoverable [] ⟨2029, 6, 11⟩
#guard !debtReminded.recoverable [] ⟨2029, 6, 12⟩
-- A reminder after expiry revives nothing.
/-- Art. 105(3): a reminder after expiry. -/
def debtLate : Entitlement := { debt with restarts := [.interruption ⟨2025, 6, 2⟩] }
/-- Art. 105(5): an action filed in 2024, judgment on 3 May 2027. -/
def debtSued : Entitlement :=
  { debt with restarts := [.legalAction ⟨2024, 1, 10⟩ ⟨2027, 5, 3⟩] }
/-- Art. 105(6): additional time until 30 June 2025, granted in 2024. -/
def debtExtended : Entitlement :=
  { debt with restarts := [.additionalTime ⟨2024, 9, 2⟩ ⟨2025, 6, 30⟩] }
-- A reminder after expiry revives nothing.
#guard !debtLate.recoverable [] ⟨2026, 1, 5⟩
#guard debtSued.recoverable [] ⟨2031, 1, 6⟩
#guard debtExtended.recoverable [] ⟨2030, 6, 28⟩

/-! ## Art. 116: payments -/

-- Received on Monday 2 March 2026; 30 days end on Wednesday 1 April; paid on 1 May.
#guard witnessCase.deadline [] == (⟨2026, 4, 1⟩ : Date).toDays
#guard witnessCase.daysLate [] ⟨2026, 5, 1⟩ == 30
#guard witnessCase.lateInterest [] ⟨2026, 5, 1⟩ == 83424
-- Paid on the last day: no interest.
#guard witnessCase.lateInterest [] ⟨2026, 4, 1⟩ == 0
/-- Art. 116(5): the same payment to a Member State. -/
def toMemberState : PaymentCase := { witnessCase with creditor := .memberState }
/-- Art. 116(1)(b) and (4): a report-based grant, suspended 20 days for missing documents. -/
def reportSuspended : PaymentCase := { witnessCase with category := .report, suspendedDays := 20 }
#guard toMemberState.lateInterest [] ⟨2026, 5, 1⟩ == 0
#guard reportSuspended.deadline [] == (⟨2026, 5, 21⟩ : Date).toDays
#guard ({ notDue := false, documentsMissing := true } : SuspensionGrounds).any

/-- Art. 116(5), second subparagraph: EUR 10 000 paid 10 days late at 5.65 %. -/
def smallCase : PaymentCase :=
  { received := ⟨2026, 3, 2⟩, category := .other, ecbBp := 215, amount := 1000000 }

#guard smallCase.lateInterest [] ⟨2026, 4, 11⟩ == 1547
-- EUR 15.47 is due only on a request within two months of the late payment.
#guard smallCase.interestPaid [] ⟨2026, 4, 11⟩ none == 0
#guard smallCase.interestPaid [] ⟨2026, 4, 11⟩ (some ⟨2026, 6, 1⟩) == 1547
#guard smallCase.interestPaid [] ⟨2026, 4, 11⟩ (some ⟨2026, 6, 30⟩) == 0
-- Above EUR 200, no request needed.
#guard witnessCase.interestPaid [] ⟨2026, 5, 1⟩ none == 83424
-- A request without a currency is rejected, within 30 days.
/-- Art. 116(3): a request without a currency. -/
def noCurrency : PaymentRequest :=
  { creditorIdentification := true, amount := true, currency := false, date := true }
#guard noCurrency.rejected
#guard rejectionDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 4, 1⟩ : Date).toDays

/-! ## Arts. 138 to 141: exclusion -/

#guard maxDuration .criminalOffence none == .years 5
#guard maxDuration .resistingInvestigation none == .years 5
#guard maxDuration .graveMisconduct none == .years 3
#guard maxDuration .circumventionEntity none == .years 3
#guard maxDuration .bankruptcy (some 2) == .whileInSituation
-- A final national judgment for corruption setting seven years.
#guard maxDuration .criminalOffence (some 7) == .years 7
#guard !lawfulDuration (maxDuration .graveMisconduct none) 48
#guard lawfulDuration (maxDuration .graveMisconduct none) 36
#guard imposedMonths (maxDuration .significantDeficiencies none) 60 == 36
#guard exclusionEnds ⟨2026, 1, 15⟩ 36 == ⟨2029, 1, 15⟩
-- Art. 140(2): contract of EUR 500 000: penalty up to EUR 50 000.
#guard penaltyCap 50000000 == 5000000
#guard penaltyAllowed .significantDeficiencies false false false 5000000 50000000
#guard !penaltyAllowed .significantDeficiencies false false false 5000001 50000000
#guard !penaltyAllowed .bankruptcy false false false 100 50000000
#guard !penaltyAllowed .graveMisconduct true false false 100 50000000
-- In addition to an exclusion: only (c) to (e), and only for systemic conduct.
#guard penaltyAllowed .criminalOffence false true true 100 50000000
#guard !penaltyAllowed .criminalOffence false true false 100 50000000
#guard !penaltyAllowed .resistingInvestigation false true true 100 50000000
-- Art. 138(7): recommendation received on Friday 4 December 2026: decision by 18 December.
#guard provisionalDecisionDeadline [] ⟨2026, 12, 4⟩ == (⟨2026, 12, 18⟩ : Date).toDays
-- Art. 139: a declaration of 1 December 2025 is reusable until 1 December 2026.
#guard reusable ⟨2025, 12, 1⟩ ⟨2026, 12, 1⟩ true
#guard !reusable ⟨2025, 12, 1⟩ ⟨2026, 12, 2⟩ true
#guard !reusable ⟨2025, 12, 1⟩ ⟨2026, 6, 1⟩ false

/-- Art. 138(1)(f): an unjustified expense claimed by an operator. -/
def overclaim : FinancialInterests.Conduct :=
  { infringesEULaw := true, byEconomicOperator := true, prejudice := some .unjustifiedExpenditure }

#guard irregularityGround overclaim true
#guard !irregularityGround overclaim false

/-- Art. 141(2): misconduct on 2 May 2019. -/
def misconduct : FinancialInterests.Irregularity := { conduct := ⟨2019, 5, 2⟩ }

-- Without a judgment, barred in 2026.
#guard exclusionTimeBarred [] .graveMisconduct misconduct none [] ⟨2026, 1, 5⟩
-- With a final judgment of 1 March 2023, the period runs from the judgment.
/-- Art. 141(2)(b): a final judgment of 1 March 2023. -/
def judgment : Option Date := some ⟨2023, 3, 1⟩
#guard !exclusionTimeBarred [] .graveMisconduct misconduct judgment [] ⟨2026, 1, 5⟩
-- The interruption keeps the period running.
/-- Art. 141(2): a notified investigation act of 15 April 2024. -/
def acts : List Date := [⟨2024, 4, 15⟩]
#guard !exclusionTimeBarred [] .significantDeficiencies misconduct none acts ⟨2026, 1, 5⟩
-- Point (f): four years under Regulation 2988/95.
/-- Art. 138(1)(f): an irregularity committed on 11 January 2021. -/
def overclaimDates : FinancialInterests.Irregularity := { conduct := ⟨2021, 1, 11⟩ }
#guard exclusionTimeBarred [] .irregularity overclaimDates none [] ⟨2025, 1, 14⟩
#guard !exclusionTimeBarred [] .irregularity overclaimDates none [] ⟨2025, 1, 10⟩
#guard !exclusionTimeBarred [] .bankruptcy misconduct none [] ⟨2040, 1, 2⟩

/-! ## Art. 178 and Annex I: own-account procurement, values in cents -/

open EuLaw.Procurement (thresholds2026)

-- Services for EUR 100 000 at headquarters: middle value (threshold EUR 140 000 in 2026).
#guard valueClass thresholds2026 { type := .services, value := 10000000 } == some .middle
#guard valueClass thresholds2026 { type := .services, value := 15000000 } == some .aboveThreshold
#guard valueClass thresholds2026 { type := .supplies, value := 4000000 } == some .low
#guard valueClass thresholds2026 { type := .supplies, value := 1500000 } == some .veryLow
-- A delegation: services for EUR 250 000 are middle value, EUR 300 000 above.
/-- Annex I, point 14.2: delegation services for EUR 250 000. -/
def delegationServices : OwnContract := { type := .services, delegation := true, value := 25000000 }
/-- Art. 178(1): delegation works for EUR 1 million. -/
def delegationWorks : OwnContract := { type := .works, delegation := true, value := 100000000 }
#guard valueClass thresholds2026 delegationServices == some .middle
/-- Art. 178(1): delegation services for EUR 300 000. -/
def delegationLarge : OwnContract := { delegationServices with value := 30000000 }
#guard valueClass thresholds2026 delegationLarge == some .aboveThreshold
#guard valueClass thresholds2026 { delegationServices with value := 2000000 } == some .veryLow
-- Works for EUR 1 million by a delegation: no class in the text.
#guard valueClass thresholds2026 delegationWorks == none
#guard paymentAgainstInvoice false 100000 && !paymentAgainstInvoice false 100001
#guard paymentAgainstInvoice true 2000000
-- Standstill: not at exactly the threshold, required above.
#guard !standstillRequired thresholds2026 { type := .services, value := 14000000 }
#guard standstillRequired thresholds2026 { type := .services, value := 14000001 }
-- Annex I, point 36.2(a): a single tender, no standstill.
/-- Art. 178(2): services just above the 2026 threshold. -/
def justAbove : OwnContract := { type := .services, value := 14000001 }
#guard !standstillRequired thresholds2026 justAbove (some .singleTender)
-- Notified electronically on Friday 4 December 2026: 10 days end Monday 14 December.
#guard !mayBeSigned [] ⟨2026, 12, 4⟩ ⟨2026, 12, 14⟩ true
#guard mayBeSigned [] ⟨2026, 12, 4⟩ ⟨2026, 12, 15⟩ true
#guard !mayBeSigned [] ⟨2026, 12, 4⟩ ⟨2026, 12, 15⟩ false
-- Annex I, point 24.
#guard TimeLimit.openTenders.minDays false false == 37
#guard TimeLimit.openTenders.minDays false true == 32
#guard TimeLimit.openTenders.minDays true true == 37
#guard TimeLimit.restrictedTenders.minDays false true == 25
#guard TimeLimit.requestsToParticipate.minDays false true == 32
#guard TimeLimit.negotiatedTenders.minDays false true == 30
#guard TimeLimit.dpsTenders.minDays true false == 15
#guard closingDateLawful .openTenders ⟨2026, 1, 5⟩ ⟨2026, 2, 11⟩ false false
#guard !closingDateLawful .openTenders ⟨2026, 1, 5⟩ ⟨2026, 2, 10⟩ false false

end EuLaw.Budget.FinancialRegulationTests
