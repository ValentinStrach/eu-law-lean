import EuLawLean.Finance.PaymentServices

/-!
# Tests for the payment services module (Directive (EU) 2015/2366, PSD2)

Realistic cases: scope and the electronic communications exclusion, the initial capital of a
money remitter and of a payment initiation provider, authorisation and notification deadlines,
a stolen card, a grossly negligent payer, contactless payments without strong customer
authentication, direct debit refunds, execution times around a weekend and complaints over
Christmas.
-/

namespace EuLaw.Finance.PaymentServices.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Finance.PaymentServices

-- Day numbers and dates.
def day (x : Date) : Nat := x.toDays
def date (n : Nat) : Date := Date.ofDays n

/-! ## Dates (Arts. 115 and 116) -/

#guard inForce == ⟨2016, 1, 12⟩
#guard scaApplication == ⟨2019, 9, 14⟩
#guard !applies ⟨2018, 1, 12⟩
#guard applies ⟨2026, 12, 11⟩
#guard !scaApplies ⟨2019, 9, 13⟩
#guard scaApplies ⟨2019, 9, 14⟩

/-! ## Scope (Arts. 2 and 3) -/

-- A euro credit transfer between two Union banks: full regime.
#guard regime .eur .allInUnion == .full
-- A US dollar transfer between two Union banks: Art. 2(3), no Art. 83(1), but Art. 87 applies.
#guard regime .nonUnion .allInUnion == .otherCurrency
#guard !Rule.appliesIn .otherCurrency .art83_1
#guard Rule.appliesIn .otherCurrency .art87
-- A transfer to a bank in the United States: Art. 2(4), liability rules but no refunds.
#guard regime .eur .oneInUnion == .oneLeg
#guard Rule.appliesIn .oneLeg .art74
#guard !Rule.appliesIn .oneLeg .art77
#guard !Rule.appliesIn .outside .art74

-- Art. 3: cash payments are excluded; a card payment with no ground is in scope.
#guard !inScope [.cash]
#guard inScope []

-- Art. 3(l): a EUR 4.99 app bought on the phone bill, EUR 120 this month: excluded.
#guard ({ purpose := .digitalContentOrVoice, amount := 499, monthlyCumulative := 12000 } : ECPayment).excluded
-- A EUR 60 concert ticket: above EUR 50, in scope.
#guard !({ purpose := .tickets, amount := 6000, monthlyCumulative := 6000 } : ECPayment).excluded
-- A EUR 20 donation that brings the month to EUR 310: in scope.
#guard !({ purpose := .charity, amount := 2000, monthlyCumulative := 31000 } : ECPayment).excluded
-- Exactly EUR 50 and EUR 300: still excluded.
#guard ({ purpose := .tickets, amount := 5000, monthlyCumulative := 30000 } : ECPayment).excluded
-- Physical goods charged to the bill: not within point (l).
#guard !({ purpose := .other, amount := 1000, monthlyCumulative := 1000 } : ECPayment).excluded

/-! ## Initial capital (Art. 7) -/

-- A money remitter: EUR 20 000.
#guard initialCapital [.moneyRemittance] == 2_000_000
-- A payment initiation provider that also remits money: EUR 50 000.
#guard initialCapital [.moneyRemittance, .paymentInitiation] == 5_000_000
-- A card acquirer: EUR 125 000.
#guard initialCapital [.issuingAcquiring, .paymentInitiation] == 12_500_000
-- An account information provider only (Art. 33): no initial capital.
#guard initialCapital [.accountInformation] == 0
#guard initialCapital [.execution, .accountInformation] == 12_500_000

/-! ## Authorisation (Art. 12) -/

-- Complete application received on Thursday 15 January 2026: decision by 15 April 2026.
#guard decisionDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩

/-! ## Notification (Art. 71) -/

def consumer : Contract := { consumer := true }
def business : Contract := { consumer := false, agreedNotificationMonths := some 2 }

-- Debit on 10 November 2025: a consumer may notify until Thursday 10 December 2026.
#guard notificationDeadline [] consumer ⟨2025, 11, 10⟩ true == some ⟨2026, 12, 10⟩
#guard rectificationAvailable [] consumer ⟨2025, 11, 10⟩ ⟨2026, 12, 9⟩ true true
#guard !rectificationAvailable [] consumer ⟨2025, 11, 10⟩ ⟨2026, 12, 11⟩ true true
-- Without the Title III information there is no time limit.
#guard rectificationAvailable [] consumer ⟨2025, 11, 10⟩ ⟨2027, 6, 1⟩ false true
-- A business with an agreed two-month period: 10 January 2026 is a Saturday, so Monday 12.
#guard notificationDeadline [] business ⟨2025, 11, 10⟩ true == some ⟨2026, 1, 12⟩

/-! ## Refund of unauthorised transactions (Art. 73) -/

-- Noted on Friday 11 December 2026: refund by the end of Monday 14 December.
#guard isWeekend (day ⟨2026, 12, 12⟩)
#guard (refundDeadline [] (day ⟨2026, 12, 11⟩) false).map date == some ⟨2026, 12, 14⟩
-- Fraud suspicion reported in writing: no fixed refund deadline.
#guard refundDeadline [] (day ⟨2026, 12, 11⟩) true == none

/-! ## Payer's liability (Art. 74) -/

-- Stolen wallet, EUR 300 spent with the card before notification: the payer bears EUR 50.
def stolen : Unauthorised := { loss := 30000, cause := .lostOrStolen }
#guard art74Liability stolen == 5000
#guard providerBears stolen == 25000
-- Only EUR 30 spent: the payer bears EUR 30.
#guard art74Liability { stolen with loss := 3000 } == 3000
-- PIN written on the card (gross negligence), EUR 800 withdrawn: the payer bears it all.
def pinOnCard : Unauthorised := { loss := 80000, cause := .lostOrStolen, grossNegligence := true }
#guard art74Liability pinOnCard == 80000
-- Same, but the bank did not require strong customer authentication: nothing (Art. 74(2)).
def pinOnCardNoSca : Unauthorised := { pinOnCard with scaRequired := false }
#guard art74Liability pinOnCardNoSca == 0
-- A fraudulent payer bears everything even without strong customer authentication.
def fraudNoSca : Unauthorised := { pinOnCardNoSca with fraud := true }
#guard art74Liability fraudNoSca == 80000
-- Losses after the card was blocked by phone: nothing (Art. 74(3)).
#guard art74Liability { stolen with afterNotification := true } == 0
-- Card skimmed without the payer being able to notice: nothing (Art. 74(1)(a)).
#guard art74Liability { stolen with detectable := false } == 0
-- Bank employee leaked the card data: nothing (Art. 74(1)(b)).
#guard art74Liability { stolen with pspSideCause := true } == 0
-- No means to notify at all times: nothing (Art. 74(3), second subparagraph).
#guard art74Liability { stolen with notificationMeansProvided := false } == 0

-- Art. 61(1): a company that contracted out of Art. 74.
#guard payerLiability { consumer := false, art74Excluded := true } stolen == none
-- The same clause is ineffective for a consumer.
#guard payerLiability { consumer := true, art74Excluded := true } stolen == some 5000
-- Art. 63(1)(b): anonymous contactless use (C-287/19) without strong customer authentication.
def contactless : Contract := { consumer := true, lowValueAnonymous := true }
def contactlessLoss : Unauthorised := { loss := 2500, cause := .lostOrStolen, scaRequired := false }
#guard payerLiability contactless contactlessLoss == some 0
#guard payerLiability contactless { contactlessLoss with scaRequired := true } == none
-- Art. 63(1): a card limited to EUR 50 per payment but with a EUR 150 limit is low-value.
#guard lowValueInstrument 5000 15000
#guard !lowValueInstrument 5000 20000

/-! ## Refunds of payee-initiated transactions (Arts. 76 and 77) -/

-- SEPA direct debit of a gym: unconditional refund.
def gym : RefundCase :=
  { regime := .full, directDebit := true, exactAmountAuthorised := true, exceedsExpectation := false }
#guard gym.entitled
#guard !gym.mayRefuse
-- Hotel card pre-authorisation without exact amount, charge well above the stay: refund.
def hotel : RefundCase :=
  { regime := .full, directDebit := false, exactAmountAuthorised := false, exceedsExpectation := true }
#guard hotel.entitled
#guard hotel.mayRefuse
-- Exact amount authorised: no refund under Art. 76(1).
#guard !({ hotel with exactAmountAuthorised := true } : RefundCase).entitled
-- Art. 76(3): consent to the bank, information 30 days before the due date.
#guard !({ gym with art76_3Agreed := true, consentToProvider := true, infoDaysBeforeDue := some 30 } : RefundCase).entitled
-- Information only 20 days before: the exclusion does not operate.
#guard ({ gym with art76_3Agreed := true, consentToProvider := true, infoDaysBeforeDue := some 20 } : RefundCase).entitled
-- Art. 2(4): payee's provider outside the Union.
#guard !({ gym with regime := .oneLeg } : RefundCase).entitled

-- Art. 77(1): debit on Friday 30 October 2026; 8 weeks end on Christmas Day, so Monday 28.
#guard refundRequestDeadline [⟨2026, 12, 25⟩] ⟨2026, 10, 30⟩ == ⟨2026, 12, 28⟩
-- Art. 77(2): request on Monday 7 December 2026, answer by Monday 21 December.
#guard date (refundAnswerDeadline [] (day ⟨2026, 12, 7⟩)) == ⟨2026, 12, 21⟩

/-! ## Execution time (Arts. 78, 82 and 83) -/

-- Order on Saturday 12 December 2026: received Monday 14.
#guard date (timeOfReceipt [] (day ⟨2026, 12, 12⟩) false) == ⟨2026, 12, 14⟩
-- Friday after the cut-off: Monday; before the cut-off: Friday.
#guard date (timeOfReceipt [] (day ⟨2026, 12, 11⟩) true) == ⟨2026, 12, 14⟩
#guard date (timeOfReceipt [] (day ⟨2026, 12, 11⟩) false) == ⟨2026, 12, 11⟩
-- Standing order agreed for Sunday 3 January 2027: received Monday 4.
#guard date (agreedReceipt [] (day ⟨2027, 1, 3⟩)) == ⟨2027, 1, 4⟩

def sepa : Transfer := { currency := .eur, location := .allInUnion, national := false }
-- Euro credit transfer received on Friday: credited to the payee's bank by Monday.
#guard (creditDeadline [] sepa (timeOfReceipt [] (day ⟨2026, 12, 11⟩) false)).map date == some ⟨2026, 12, 14⟩
-- Paper order: Tuesday.
#guard (creditDeadline [] { sepa with paper := true } (day ⟨2026, 12, 11⟩)).map date == some ⟨2026, 12, 15⟩
-- Order on Saturday: received Monday, credited by Tuesday (not Monday).
#guard (creditDeadline [] sepa (timeOfReceipt [] (day ⟨2026, 12, 12⟩) false)).map date == some ⟨2026, 12, 15⟩
-- An agreed longer period does not help for euro transfers (Art. 82(1)).
#guard ({ sepa with agreedBusinessDays := some 3 } : Transfer).executionDays == some 1
-- A national transfer in zloty: Art. 82(1)(b).
#guard ({ currency := .pln, location := .allInUnion, national := true } : Transfer).executionDays == some 1
-- Zloty to Sweden with an agreed 6 days: capped at 4 (Art. 82(2)).
#guard ({ currency := .pln, location := .allInUnion, national := false, agreedBusinessDays := some 6 } : Transfer).executionDays == some 4
-- US dollars between Union banks (Art. 2(3)) or a payment to a US bank (Art. 2(4)): no Art. 83(1).
#guard ({ currency := .nonUnion, location := .allInUnion, national := true } : Transfer).executionDays == none
#guard ({ sepa with location := .oneInUnion } : Transfer).executionDays == none

/-! ## Value date (Art. 87) -/

#guard creditValueDateOk (day ⟨2026, 12, 14⟩) (day ⟨2026, 12, 14⟩)
#guard !creditValueDateOk (day ⟨2026, 12, 14⟩) (day ⟨2026, 12, 15⟩)
#guard debitValueDateOk (day ⟨2026, 12, 11⟩) (day ⟨2026, 12, 11⟩)
#guard !debitValueDateOk (day ⟨2026, 12, 11⟩) (day ⟨2026, 12, 10⟩)
#guard immediateAvailability .unionCurrencies
#guard !immediateAvailability .other

/-! ## Strong customer authentication (Art. 97) -/

-- Online card payment: authentication with dynamic linking.
#guard ({ initiatesElectronic := true, remote := true } : Access).scaRequired
#guard ({ initiatesElectronic := true, remote := true } : Access).dynamicLinking
-- Logging in to online banking: authentication, no dynamic linking.
#guard ({ onlineAccountAccess := true } : Access).scaRequired
#guard !({ onlineAccountAccess := true } : Access).dynamicLinking
-- Contactless card payment at a shop: authentication (before the RTS exemptions), not remote.
#guard ({ initiatesElectronic := true } : Access).scaRequired
#guard !({ initiatesElectronic := true } : Access).dynamicLinking

/-! ## Complaints (Art. 101) -/

-- Complaint received on Monday 7 December 2026: reply by Monday 28 December.
#guard date (complaintDeadline [] (day ⟨2026, 12, 7⟩) false) == ⟨2026, 12, 28⟩
-- Christmas Day closed: Tuesday 29 December.
#guard date (complaintDeadline [⟨2026, 12, 25⟩] (day ⟨2026, 12, 7⟩) false) == ⟨2026, 12, 29⟩
-- Exceptional case with a holding reply: final reply by Monday 25 January 2027.
#guard date (complaintDeadline [] (day ⟨2026, 12, 7⟩) true) == ⟨2027, 1, 25⟩

end EuLaw.Finance.PaymentServices.Tests
