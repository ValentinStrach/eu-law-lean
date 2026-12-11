import EuLawLean.Consumer.ConsumerCredit

/-!
# Consumer Credit Directive 2023/2225: tests

Realistic credits (a personal loan, a car loan, buy-now-pay-later offers, a renovation loan, an
overdraft) run through `EuLaw.Consumer.ConsumerCredit`. Evaluative findings (thoroughness of the
assessment, justified costs, actual loss) are stated as assumptions of each test. Holidays are
left empty unless stated.
-/

namespace EuLaw.Consumer.ConsumerCreditTests

open EuLaw.Time EuLaw.Consumer.ConsumerCredit

/-! ## Dates and regime (Arts. 2(2)(l), 47 to 49) -/

#guard entryIntoForce == ⟨2023, 11, 19⟩
#guard regime ⟨2026, 6, 1⟩ == .dir2008_48
#guard regime ⟨2026, 11, 19⟩ == .dir2008_48
#guard regime ⟨2026, 11, 20⟩ == .dir2023_2225
#guard regime ⟨2027, 1, 15⟩ == .dir2023_2225
#guard (transitionalProvisions ⟨2024, 5, 2⟩ true).length == 6
#guard (transitionalProvisions ⟨2024, 5, 2⟩ false).isEmpty
#guard (transitionalProvisions ⟨2027, 5, 2⟩ true).isEmpty
#guard evaluationDue 0 == ⟨2029, 11, 20⟩
#guard evaluationDue 1 == ⟨2033, 11, 20⟩

/-! ## Scope (Arts. 2 and 3) -/

/-- A EUR 8 000 personal loan concluded in March 2027. -/
def personalLoan : Credit := { totalAmount := 800000, concluded := ⟨2027, 3, 1⟩ }

#guard inScope {} personalLoan
-- The same loan concluded before 20 November 2026 stays under Directive 2008/48.
#guard !inScope {} { personalLoan with concluded := ⟨2026, 11, 19⟩ }
-- A EUR 150 loan is in scope: there is no lower threshold.
#guard inScope {} { personalLoan with totalAmount := 15000 }
-- A EUR 120 000 loan is out of scope, unless it finances an unsecured residential renovation.
#guard !inScope {} { personalLoan with totalAmount := 12000000 }
#guard inScope {} { personalLoan with totalAmount := 12000000, residentialRenovation := true }
#guard !inScope {} { personalLoan with totalAmount := 12000000, residentialRenovation := true, securedOnImmovable := true }
-- Exactly EUR 100 000 is not "more than" EUR 100 000.
#guard inScope {} { personalLoan with totalAmount := 10000000 }
-- A loan to a sole trader for his business is not a consumer credit agreement.
#guard !inScope {} { personalLoan with consumer := false }
-- A gym subscription paid monthly during its provision is not a credit agreement.
#guard !inScope {} { personalLoan with continuingSupplyInstalments := true }
-- Leasing without purchase option is excluded; pawn credit is excluded.
#guard !inScope {} { personalLoan with leaseWithoutPurchase := true }
#guard !inScope {} { personalLoan with pawn := true }

/-- Buy-now-pay-later: pay in four instalments over six weeks through a BNPL provider. -/
def bnplThirdParty : DeferredPayment :=
  { thirdPartyOffersCredit := true, daysAfterDelivery := 42, supplierIsSME := false, onlineDistanceSale := true }

#guard !bnplThirdParty.excluded
#guard inScope {} { totalAmount := 40000, concluded := ⟨2027, 2, 1⟩, deferred := some bnplThirdParty }

/-- An online shop that is not an SME lets the customer pay 30 days after delivery, free of charge. -/
def invoice30 : DeferredPayment :=
  { thirdPartyOffersCredit := false, daysAfterDelivery := 30, supplierIsSME := false, onlineDistanceSale := true }

#guard !invoice30.excluded
-- The same shop with 14 days is excluded; a local SME craftsman with 30 or 50 days is excluded.
#guard DeferredPayment.excluded { invoice30 with daysAfterDelivery := 14 }
#guard DeferredPayment.excluded { invoice30 with supplierIsSME := true }
#guard DeferredPayment.excluded { invoice30 with supplierIsSME := true, daysAfterDelivery := 50 }
#guard !DeferredPayment.excluded { invoice30 with supplierIsSME := true, daysAfterDelivery := 51 }
-- A large shop selling only in stores (not online) gets the general 50-day rule.
#guard DeferredPayment.excluded { invoice30 with onlineDistanceSale := false }
-- With 14 days but a factoring company purchasing the claim, the large online shop is in scope.
#guard !DeferredPayment.excluded { invoice30 with daysAfterDelivery := 14, thirdPartyPurchasesCredit := true }
-- Interest or a fee removes the exclusion.
#guard !DeferredPayment.excluded { invoice30 with supplierIsSME := true, interestAndChargeFree := false }

/-- Deferred debit card repayable within 30 days, exempted only where the Member State uses Art. 2(5). -/
def debitCard : Credit :=
  { totalAmount := 200000, concluded := ⟨2027, 1, 10⟩, form := .deferredDebitCard true 30 true }

#guard inScope {} debitCard
#guard !inScope { exemptDeferredDebitCards := true } debitCard
#guard inScope { exemptDeferredDebitCards := true } { debitCard with form := .deferredDebitCard true 45 true }

/-- Overrunning: Arts. 17, 18, 25, 31 and 39 to 50 apply, not Arts. 10, 26 or 29. -/
def overrun : Credit := { totalAmount := 50000, concluded := ⟨2027, 1, 10⟩, form := .overrunning }

#guard articleApplies {} overrun 25
#guard articleApplies {} overrun 18
#guard !articleApplies { overrunningWithoutArt18 := true } overrun 18
#guard articleApplies {} overrun 44
#guard !articleApplies {} overrun 10
#guard !articleApplies {} overrun 26
#guard !articleApplies {} overrun 29
#guard articleApplies {} personalLoan 26

-- Credit unions and arrears arrangements (Art. 2(6) and (7)).
#guard creditUnionExtent 21 == .part
#guard creditUnionExtent 39 == .full
#guard arrearsExtent 39 == .none
#guard creditUnionExtent 10 == .none
#guard arrearsExtent 26 == .none
#guard arrearsExtent 29 == .full
#guard creditUnionExemptionPossible true 50000000 10000000000
#guard !creditUnionExemptionPossible true 100000000 10000000000
-- Small credits (Art. 2(8)): EUR 150, or repayable within two months with insignificant charges.
#guard smallCreditOption 15000 false 12 false
#guard smallCreditOption 50000 false 2 true
#guard !smallCreditOption 50000 false 6 true

/-! ## Conversion (Art. 4) -/

#guard roundingAllowed 1234567 1234000
#guard !roundingAllowed 1234567 1230000

/-! ## Advertising (Art. 8) -/

/-- A billboard "0 % interest!" for a car loan with the warning and the full representative example. -/
def billboard : Advert :=
  { warning := true, showsCostFigure := true, items := [.borrowingRate, .totalAmount, .apr, .duration, .totalPayable] }

#guard billboard.compliant
#guard !Advert.compliant { billboard with warning := false }
#guard !Advert.compliant { billboard with items := [.borrowingRate, .totalAmount, .duration, .totalPayable] }
-- A radio spot cannot display points (e) and (f) visually.
#guard Advert.compliant { billboard with visual := false, items := [.borrowingRate, .totalAmount, .apr, .duration] }
-- An image advert with no figure needs only the warning.
#guard Advert.compliant { warning := true, showsCostFigure := false, items := [] }

/-! ## Pre-contractual information (Art. 10) -/

#guard FirstPart.valid true false ⟨KeyInfo.required false, []⟩
#guard !FirstPart.valid true false ⟨KeyInfo.required false |>.take 8, KeyInfo.required false |>.drop 8⟩
#guard FirstPart.valid false true ⟨KeyInfo.all.take 7, KeyInfo.all.drop 7⟩
#guard !FirstPart.valid false true ⟨KeyInfo.all.take 6, KeyInfo.all.drop 6⟩
-- A linked car loan must state the car and its cash price; a personal loan need not.
#guard !FirstPart.valid true true ⟨KeyInfo.required false, []⟩
-- SECCI handed over 3 hours before signing on 1 March 2027: reminder due from 2 to 8 March.
#guard reminderRequired 3
#guard !reminderRequired 48
#guard reminderInTime ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩
#guard reminderInTime ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩
#guard !reminderInTime ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩
#guard !reminderInTime ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩
#guard draftCopyDue true true
#guard !draftCopyDue true false

/-! ## Unsolicited credit and creditworthiness (Arts. 17, 18, 35) -/

#guard !grantingAllowed false true
/-- Thorough, verified assessment based on payslips and bank statements; repayment likely. -/
def payslips : Assessment := { thorough := true, verified := true, likelyToMeetObligations := true }

#guard payslips.mayGrant
#guard !Assessment.mayGrant { payslips with usesSocialNetworks := true }
#guard !Assessment.mayGrant { payslips with usesSpecialCategoryData := true }
#guard !Assessment.mayGrant { payslips with onlyCreditHistory := true }
#guard !Assessment.mayGrant { payslips with likelyToMeetObligations := false }
#guard humanRights false == []
#guard rejectionNotices true true == [.rejection, .debtAdvice, .automatedAndContest]
#guard !mayCancelForIncorrectAssessment false
#guard assessmentRequired .conclusion
#guard !assessmentRequired (.increase false)
#guard assessmentRequired (.increase true)
#guard !assessmentRequired (.forbearance false)

/-! ## Overdraft, overrunning, open-end credit (Arts. 24, 25, 28) -/

#guard earliestReductionEffect ⟨2027, 3, 1⟩ == (⟨2027, 3, 31⟩ : Date).toDays
#guard consumerNoticeValid 1
#guard !consumerNoticeValid 2
#guard creditorNoticeValid 2
#guard !creditorNoticeValid 1

/-! ## Withdrawal (Art. 26) -/

/-- Personal loan signed and documented on Monday 1 March 2027: last day Monday 15 March. -/
def signed : Withdrawal := { concluded := ⟨2027, 3, 1⟩, termsReceived := some ⟨2027, 3, 1⟩ }

#guard signed.deadline [] == some (⟨2027, 3, 15⟩ : Date).toDays
#guard signed.inTime [] ⟨2027, 3, 15⟩
#guard !signed.inTime [] ⟨2027, 3, 16⟩
-- Contract terms received on 10 March: the period runs from then, to 24 March.
#guard Withdrawal.deadline [] { signed with termsReceived := some ⟨2027, 3, 10⟩ } == some (⟨2027, 3, 24⟩ : Date).toDays
-- Signed on Saturday 6 March: the 14th day is Saturday 20 March, extended to Monday 22 March.
#guard Withdrawal.deadline [] { concluded := ⟨2027, 3, 6⟩, termsReceived := some ⟨2027, 3, 6⟩ } == some (⟨2027, 3, 22⟩ : Date).toDays
-- Terms never received: the right expires 12 months and 14 days after conclusion (15 March 2028).
#guard Withdrawal.deadline [] { signed with termsReceived := none } == some (⟨2028, 3, 15⟩ : Date).toDays
-- Terms received after that cap: the right had already expired.
#guard !Withdrawal.inTime [] { signed with termsReceived := some ⟨2028, 6, 1⟩ } ⟨2028, 6, 5⟩
-- Never informed of the right of withdrawal: no expiry.
#guard Withdrawal.inTime [] { signed with termsReceived := none, informedOfRight := false } ⟨2030, 1, 1⟩
-- Linked TV purchase with a 30-day full-refund return policy: 31 March.
#guard Withdrawal.deadline [] { signed with returnPolicyDays := 30 } == some (⟨2027, 3, 31⟩ : Date).toDays
-- Withdrawal sent on 10 March 2027: capital and interest due by 9 April 2027.
#guard repaymentDeadline [] ⟨2027, 3, 10⟩ == (⟨2027, 4, 9⟩ : Date).toDays
-- EUR 5 000 drawn for 20 days at 8 %: EUR 21.91 interest; a EUR 30 stamp duty can be claimed.
#guard withdrawalInterest 500000 800 20 == 2191
#guard withdrawalClaim 500000 2191 3000 == 505191

/-! ## Early repayment (Art. 29) -/

/-- EUR 10 000 repaid on 1 March 2027 under a fixed-rate loan ending on 1 March 2030. -/
def early : EarlyRepayment :=
  { amount := 1000000, repaidInTwelveMonths := 1000000, repaidOn := ⟨2027, 3, 1⟩,
    agreedEnd := ⟨2030, 3, 1⟩, fixedRatePeriod := true, justifiedCosts := 50000,
    actualLoss := 25000, interestForegone := 120000 }

-- 1 % cap: EUR 100 (justified costs EUR 500 are higher).
#guard maxCompensation {} early == 10000
-- Less than a year left: 0.5 %, EUR 50.
#guard maxCompensation {} { early with agreedEnd := ⟨2027, 12, 1⟩ } == 5000
-- Exactly one year left does not exceed one year.
#guard maxCompensation {} { early with agreedEnd := ⟨2028, 3, 1⟩ } == 5000
-- Interest foregone of EUR 30 caps the compensation (Art. 29(5)).
#guard maxCompensation {} { early with interestForegone := 3000 } == 3000
-- Variable rate, insurance repayment, overdraft: nothing.
#guard maxCompensation {} { early with fixedRatePeriod := false } == 0
#guard maxCompensation {} { early with insuranceRepayment := true } == 0
#guard maxCompensation {} { early with overdraftFacility := true } == 0
-- National threshold of EUR 10 000 in 12 months: repaying exactly EUR 10 000 gives nothing.
#guard maxCompensation { threshold := some 1000000 } early == 0
#guard maxCompensation { threshold := some 1000000 } { early with repaidInTwelveMonths := 1200000 } == 10000
#guard RepaymentOptions.valid { threshold := some 1000000 }
#guard !RepaymentOptions.valid { threshold := some 1500000 }
-- Higher compensation option: a proven loss of EUR 250 exceeds the 1 % cap.
#guard maxCompensation { higherCompensation := true } early == 25000

/-! ## APR (Art. 30, Annex III) -/

/-- EUR 1 000 repaid in 12 monthly instalments of EUR 88.85: 12.7 % (about 1 % a month). -/
def loan12 : MortgageCredit.Schedule :=
  { perYear := 12, drawdowns := freeDrawdown 100000, payments := (List.range 12).map (fun i => ⟨i + 1, 8885⟩) }

#guard apr loan12 == some 127

/-- Car loan: EUR 20 000, EUR 300 fee at signing, 48 instalments of EUR 480: 8.2 %. -/
def carLoan : MortgageCredit.Schedule :=
  { perYear := 12, drawdowns := freeDrawdown 2000000, payments := ⟨0, 30000⟩ :: (List.range 48).map (fun i => ⟨i + 1, 48000⟩) }

#guard apr carLoan == some 82

/-- Interest-free BNPL: EUR 400 in four fortnightly payments of EUR 100: 0 %. -/
def bnplSchedule : MortgageCredit.Schedule :=
  { perYear := 52, drawdowns := freeDrawdown 40000, payments := [⟨0, 10000⟩, ⟨2, 10000⟩, ⟨4, 10000⟩, ⟨6, 10000⟩] }

#guard apr bnplSchedule == some 0

/-- Costs: interest EUR 600, compulsory payment protection insurance EUR 120, notary EUR 80,
    late payment fee EUR 15, optional separately priced account EUR 24. -/
def costs : List Cost :=
  [⟨.interest, 60000⟩, ⟨.ancillary true, 12000⟩, ⟨.notarial, 8000⟩, ⟨.defaultCharge, 1500⟩, ⟨.account true, 2400⟩]

#guard totalCost costs == 72000
#guard totalPayable 800000 costs == 872000
#guard totalCost [⟨.account false, 2400⟩] == 2400
#guard overdraftMonths none == 3
#guard overdraftMonths (some 6) == 6
#guard assumedCeiling none == 150000
#guard assumedRate [190, 990, 490] == 990
#guard rateAfterFixed 250 300 == 550

/-! ## Caps (Art. 31) -/

/-- A Member State with no measure under Art. 31(1). -/
def noMeasure : NationalMeasures := {}

#guard !noMeasure.introduced
#guard NationalMeasures.introduced { otherMeasure := true }
-- A total cost cap of 100 % of the credit: EUR 1 000 lent, EUR 1 100 of costs is too much.
#guard !NationalMeasures.respects { totalCostCapBp := some 10000 } 3000 2500 110000 100000
#guard NationalMeasures.respects { totalCostCapBp := some 10000 } 3000 2500 90000 100000

end EuLaw.Consumer.ConsumerCreditTests
