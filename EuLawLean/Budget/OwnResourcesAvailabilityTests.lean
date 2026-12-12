import EuLawLean.Budget.OwnResourcesAvailability

/-!
# Regulation (EU, Euratom) No 609/2014: tests with stylised cases

Every case is invented: dates, amounts and reference rates are not those of any real Member
State or proceedings. Amounts are in cents, rates in basis points. Without a holiday list only
Saturdays and Sundays are non-working days.
-/

namespace EuLaw.Budget.OwnResourcesAvailabilityTests

open EuLaw.Time EuLaw.Budget.OwnResourcesAvailability

/-! ## Art. 2: establishment -/

def customsDuty : EstablishmentFacts :=
  { kind := .customs, ledgerEntry := ⟨2026, 3, 10⟩, sugarNotification := ⟨2026, 3, 1⟩,
    memberStateEstablishment := ⟨2026, 3, 2⟩ }
#guard establishmentDate customsDuty == ⟨2026, 3, 10⟩
#guard establishmentDate { customsDuty with kind := .sugarNotified } == ⟨2026, 3, 1⟩
#guard establishmentDate { customsDuty with kind := .sugarOther } == ⟨2026, 3, 2⟩
#guard established true true
#guard !established true false
-- Art. 2(3): proceedings brought before the first decision: the later calculation governs.
#guard disputedEstablishment ⟨some ⟨2026, 5, 4⟩, some ⟨2026, 4, 1⟩, ⟨2026, 6, 15⟩⟩ == some ⟨2026, 6, 15⟩
-- The first decision came first: its date governs.
#guard disputedEstablishment ⟨some ⟨2026, 3, 4⟩, some ⟨2026, 4, 1⟩, ⟨2026, 6, 15⟩⟩ == some ⟨2026, 3, 4⟩

/-! ## Art. 3: supporting documents -/

#guard keepUntil 2026 == ⟨2029, 12, 31⟩
#guard keepStatisticalUntil 2026 == ⟨2030, 11, 30⟩
#guard followUpDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩

/-! ## Art. 6: accounts -/

-- Unrecovered, unsecured duty: B account (C-213/19).
#guard account ⟨false, false, false, false, false⟩ == .b
-- Secured and challenged, the Member State opts for the separate account.
#guard account ⟨false, true, true, true, false⟩ == .b
-- Secured, not challenged: A account.
#guard account ⟨false, true, false, true, false⟩ == .a
-- Recovered: A account.
#guard account ⟨true, false, false, false, false⟩ == .a
#guard Account.b.statement == .quarterly

-- Art. 6(2): June 2026 ends on Tuesday 30 June; the month may not close before 1 p.m.
#guard !mayCloseMonth [] ⟨2026, 6⟩ ⟨2026, 6, 30⟩ 12
#guard mayCloseMonth [] ⟨2026, 6⟩ ⟨2026, 6, 30⟩ 13
-- May 2026 ends on a Sunday: the last working day is Friday 29 May.
#guard lastWorkingDay [] ⟨2026, 5⟩ == (⟨2026, 5, 29⟩ : Date).toDays
#guard mayCloseMonth [] ⟨2026, 5⟩ ⟨2026, 5, 29⟩ 14
#guard !mayCloseMonth [] ⟨2026, 5⟩ ⟨2026, 5, 28⟩ 18

/-! ## Art. 7: accounting corrections -/

#guard correctionAllowed 2022 ⟨2025, 12, 31⟩ false
#guard !correctionAllowed 2022 ⟨2026, 1, 2⟩ false
#guard correctionAllowed 2022 ⟨2026, 1, 2⟩ true

/-! ## Art. 8 -/

#guard correctedTotal 500000 [20000, -5000] == 515000

/-! ## Art. 10: traditional own resources -/

-- Established on 10 March 2026: 19 May 2026 is a Tuesday, due on Wednesday 20 May.
#guard secondMonthDeadline [] ⟨2026, 3, 10⟩ == ⟨2026, 5, 20⟩
-- Established on 30 November 2026: due on Wednesday 20 January 2027.
#guard secondMonthDeadline [] ⟨2026, 11, 30⟩ == ⟨2027, 1, 20⟩
-- Established in April 2026: 20 June 2026 is a Saturday, due on Monday 22 June.
#guard secondMonthDeadline [] ⟨2026, 4, 1⟩ == ⟨2026, 6, 22⟩
-- A (fictional) public holiday on 22 June moves it to Tuesday 23 June.
#guard secondMonthDeadline [⟨2026, 6, 22⟩] ⟨2026, 4, 1⟩ == ⟨2026, 6, 23⟩
-- B account: established in January 2026, recovered on 15 September: due on 20 November 2026.
#guard torDeadline [] .b ⟨2026, 1, 10⟩ ⟨2026, 9, 15⟩ == ⟨2026, 11, 20⟩
#guard torDeadline [] .a ⟨2026, 1, 10⟩ ⟨2026, 9, 15⟩ == ⟨2026, 3, 20⟩
-- Art. 8: a correction made on 2 July 2026 is due with the entries of September.
#guard correctionDeadline [] ⟨2026, 7, 2⟩ == ⟨2026, 9, 21⟩

-- Collection costs at a rate of 25 % given as a parameter (EUR 10 000 gross).
#guard collectionCosts 1000000 2500 == 250000
#guard netTraditional 1000000 2500 == 750000
-- Art. 10(2): an advance of EUR 4 000 is offset in the following month.
#guard entryAfterAdvance 500000 400000 == 100000
#guard advanceAllowedFor .traditional
#guard !advanceAllowedFor .gni

/-! ## Art. 9: treasury arrangements -/

-- Negative interest applied on 15 March 2026: compensation by 1 May 2026.
#guard negativeInterestDeadline [] ⟨2026, 3, 15⟩ == ⟨2026, 5, 1⟩
-- With 1 May a public holiday: Monday 4 May.
#guard negativeInterestDeadline [⟨2026, 5, 1⟩] ⟨2026, 3, 15⟩ == ⟨2026, 5, 4⟩
-- Credited on Friday 29 May 2026: statement by Tuesday 2 June.
#guard statementDeadline [] ⟨2026, 5, 29⟩ == ⟨2026, 6, 2⟩
#guard !CreditAccount.central.freeOfCharge

/-! ## Art. 10a: twelfths -/

#guard twelfth 1200000000 == 100000000
-- February 2026 begins on a Sunday: due on Monday 2 February.
#guard twelfthDueDate [] ⟨2026, 2⟩ == ⟨2026, 2, 2⟩
-- 1 January 2026 is a holiday: due on Friday 2 January.
#guard twelfthDueDate Reg1182_71.christmas2025 ⟨2026, 1⟩ == ⟨2026, 1, 2⟩
#guard toNational 100000 7460000 == 746000

-- Advances: two twelfths in February for EAGF needs.
def febAdvance : AdvanceRequest := ⟨2, 1000000, 2000000, 0⟩
#guard febAdvance.withinLimits
#guard febAdvance.entry == 3000000
-- Half a twelfth in May for ESIF needs.
#guard (AdvanceRequest.mk 5 1000000 0 500000).withinLimits
-- More than half a twelfth for ESIF is refused.
#guard !(AdvanceRequest.mk 5 1000000 0 500001).withinLimits
-- An ESIF advance in September is refused.
#guard !(AdvanceRequest.mk 9 1000000 0 100000).withinLimits
-- 1.5 twelfths EAGF plus half a twelfth ESIF in March: exactly two additional twelfths.
#guard (AdvanceRequest.mk 3 1000000 1500000 500000).withinLimits
#guard withinBudget [3000000, 1000000] 12000000

#guard advanceNoticeOk ⟨2026, 1, 16⟩ ⟨2026, 2, 2⟩
#guard !advanceNoticeOk ⟨2026, 1, 20⟩ ⟨2026, 2, 2⟩
#guard esifIntentionOk ⟨2026, 3, 20⟩ ⟨2026, 5, 1⟩
#guard !esifIntentionOk ⟨2026, 4, 1⟩ ⟨2026, 5, 1⟩
-- Member State advance: notice on Monday 2 November 2026, seventh working day 11 November.
#guard memberStateAdvanceOk [] ⟨2026, 11, 2⟩ ⟨2026, 11, 11⟩ true
#guard !memberStateAdvanceOk [] ⟨2026, 11, 2⟩ ⟨2026, 11, 10⟩ true

-- Art. 10a(3): amending budget adopted on 10 June 2026: readjusted with the July entry.
#guard readjustmentMonth [] ⟨2026, 6, 10⟩ == ⟨2026, 7⟩
-- Adopted on 20 June 2026: readjusted with the August entry.
#guard readjustmentMonth [] ⟨2026, 6, 20⟩ == ⟨2026, 8⟩
-- Adopted on Sunday 1 February 2026, before the entry of Monday 2 February: that entry.
#guard readjustmentMonth [] ⟨2026, 2, 1⟩ == ⟨2026, 2⟩
#guard januaryAdjustmentMonth 2027 == ⟨2027, 2⟩

-- Art. 10a(5): the January 2027 entry is due on Friday 1 January 2027 (no holidays given).
#guard !provisionalTwelfths [] 2027 (some ⟨2026, 11, 27⟩)
#guard provisionalTwelfths [] 2027 (some ⟨2026, 12, 20⟩)

/-! ## Art. 10b: adjustments -/

#guard cappedVatBase 6000000 10000000 5000 == 5000000
#guard cappedVatBase 4000000 10000000 5000 == 4000000
-- Rate 0.3 % (3000 millionths) on a capped base of EUR 50 000, twelve payments of EUR 140.
#guard vatBalance 6000000 10000000 5000 3000 14000 == 1000
#guard gniBalance 100000000 7000 650000 == 50000
#guard generalAdjustmentYear ⟨2026, 7, 31⟩ == 2027
#guard generalAdjustmentYear ⟨2026, 8, 1⟩ == 2028
#guard gniChangeCounts 2021 ⟨2025, 11, 30⟩ false
#guard !gniChangeCounts 2021 ⟨2025, 12, 1⟩ false
#guard gniChangeCounts 2021 ⟨2026, 6, 1⟩ true
-- Net amounts of two Member States (adjustment, GNI) cancel out.
#guard netScaled 200 400 (300, 100) == 100000
#guard netScaled 200 400 (-100, 300) == -100000
#guard netInformationDeadline 2026 == ⟨2027, 2, 1⟩
-- Informed in January 2027: entered on Wednesday 1 March 2028.
#guard netEntryDate [] 2027 == ⟨2028, 3, 1⟩

/-! ## Art. 11: opt-out -/

#guard optOutAdjustment 100000000 10000000 50 1000 == 4500000
#guard optOutFinancing 4500000 300 900 == 1500000
-- Financial year 2025: credited on Tuesday 1 December 2026.
#guard optOutCreditDate [] 2025 == ⟨2026, 12, 1⟩

/-! ## Art. 12: interest -/

#guard increaseBp 0 == 250
#guard increaseBp 3 == 325
#guard increaseBp 45 == 1375
#guard increaseBp 46 == 1400
#guard increaseBp 120 == 1400
-- Reference rate 2.15 %, three months of delay: 5.40 %.
#guard rateBp 215 3 == 540
-- Negative reference rate counts as 0 %.
#guard rateBp (-50) 3 == 325
#guard applicableRateBp 215 3 none == some 540
#guard applicableRateBp 215 3 (some ⟨2022, 5, 3⟩) == some 540
#guard applicableRateBp 215 3 (some ⟨2022, 4, 1⟩) == none

-- Due on 20 May 2026, paid on 20 August 2026: 92 days.
#guard interestDays ⟨2026, 5, 20⟩ ⟨2026, 8, 20⟩ none none == 92
-- Paid under reservation on 19 June 2026: interest stops after 30 days.
#guard interestDays ⟨2026, 5, 20⟩ ⟨2026, 8, 20⟩ (some ⟨2026, 6, 19⟩) none == 30
-- EUR 100 000 at 5.40 % for 92 days on a 365-day basis: EUR 1 361.09, recovered.
#guard interestAmount 10000000 540 92 365 == 136109
#guard interestRecovered 136109
-- EUR 10 000: EUR 136.10 is below EUR 1 000 and waived.
#guard !interestRecovered (interestAmount 1000000 540 92 365)
#guard VatGniDelay.twelfths.bearsInterest
#guard !VatGniDelay.other.bearsInterest
#guard gniCorrectionInterestStart [] ⟨2026, 9, 30⟩ == ⟨2027, 6, 1⟩
#guard oldRateApplies ⟨2004, 11, 30⟩
#guard !oldRateApplies ⟨2004, 12, 1⟩

-- Art. 12(1) third subparagraph: B-account amount established on 10 March 2020.
#guard interestFreeEnd ⟨2020, 3, 10⟩ none none == ⟨2025, 3, 10⟩
-- Interest only after the free period: due 20 May 2020, paid 9 April 2025: 30 days.
#guard interestDays ⟨2020, 5, 20⟩ ⟨2025, 4, 9⟩ none (some ⟨2025, 3, 10⟩) == 30

/-! ## Art. 13: irrecoverable amounts -/

#guard ReleaseGround.forceMajeure.release == .mandatory
#guard ReleaseGround.criminalInvestigation.release == .discretionary
#guard ReleaseGround.other.release == .none
#guard deemedIrrecoverable ⟨2020, 3, 10⟩ none none == ⟨2025, 3, 10⟩
#guard deemedIrrecoverable ⟨2020, 3, 10⟩ (some ⟨2022, 6, 30⟩) none == ⟨2027, 6, 30⟩
#guard deemedIrrecoverable ⟨2020, 3, 10⟩ (some ⟨2022, 6, 30⟩) (some ⟨2023, 1, 15⟩) == ⟨2028, 1, 15⟩
#guard reportRequired 10000001
#guard !reportRequired 10000000
#guard reportDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard commentDeadline ⟨2026, 1, 31⟩ false == ⟨2026, 4, 30⟩
#guard commentDeadline ⟨2026, 1, 31⟩ true == ⟨2026, 7, 31⟩

/-! ## Arts. 13a and 13b -/

#guard reservationPossible .traditional false
#guard reservationPossible .vat true
#guard !reservationPossible .gni true
#guard nextPaymentAfterResolution 900000 200000 true == 700000
#guard informationNoteDeadline 2026 == ⟨2026, 9, 30⟩
#guard reviewRequestDeadline ⟨2026, 3, 31⟩ == ⟨2026, 9, 30⟩
#guard reviewEnd ⟨2026, 3, 31⟩ == ⟨2028, 3, 31⟩

/-! ## Arts. 14 and 15 -/

#guard drawingAllowed 500 800 false false false
#guard drawingAllowed 900 800 true true false
#guard !drawingAllowed 900 800 true false false
#guard drawingAllowed 900 800 false false true
#guard cashShare 1000000 25 100 == 250000
-- Payment order received on Thursday 10 December 2026: executed by Tuesday 15 December.
#guard paymentOrderDeadline [] ⟨2026, 12, 10⟩ == ⟨2026, 12, 15⟩
#guard transactionStatementDeadline [] ⟨2026, 12, 10⟩ == ⟨2026, 12, 14⟩

/-! ## Art. 19 -/

#guard applies ⟨2014, 1, 1⟩
#guard !applies ⟨2013, 12, 31⟩

end EuLaw.Budget.OwnResourcesAvailabilityTests
