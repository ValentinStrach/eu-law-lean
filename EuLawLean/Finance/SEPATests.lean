import EuLawLean.Finance.SEPA

/-!
# Tests for the SEPA Regulation module (Regulation (EU) No 260/2012, consolidated 8 April 2024)

Realistic cases: application dates of the instant payments rules in Germany, Croatia, Bulgaria
(euro since 1 January 2026) and Poland, the 10 seconds rule, user limits, the non-euro
derogation, charges parity, verification of the payee, daily sanctions screening, the
Deutsche Bahn residence clause (C-28/18), scheme interoperability, the Annex limits, interchange
fees and the Art. 11(1b) fines.
-/

namespace EuLaw.Finance.SEPA.Tests

open EuLaw.Time EuLaw.Finance.SEPA

/-! ## Dates (Arts. 14, 15, 18) -/

-- Published 30 March 2012, in force the next day.
#guard inForce == ⟨2012, 3, 31⟩
-- Art. 14(2): first delegation period ends on 31 March 2017.
#guard delegationEnd 0 == ⟨2017, 3, 31⟩
-- Art. 14(5): a delegated act notified on 15 May 2026, objection period extended: 15 November.
#guard objectionEnd ⟨2026, 5, 15⟩ true == ⟨2026, 11, 15⟩
-- Art. 15(3): second PSP report on 9 April 2026.
#guard pspReportDue 1 == ⟨2026, 4, 9⟩

/-! ## Scope (Art. 1) and definitions (Art. 2) -/

/-- Test fixture (Art. 1): a SEPA credit transfer in euro between two Union banks. -/
def sct : Transaction := ⟨true, true, false, false, false, .creditTransfer, false⟩
/-- Test fixture (Art. 1(2)(c)): a card payment at a shop, not generating a direct debit. -/
def cardPayment : Transaction := { sct with instrument := .card }
/-- Test fixture (Art. 1(2)(b)): a direct debit routed via a large-value system on the
    creditor bank's initiative. -/
def ddViaLvps : Transaction := { sct with instrument := .directDebit, viaLargeValue := true }

#guard sct.inScope
#guard !cardPayment.inScope
-- The same card used only to generate a SEPA direct debit (electronic cash with mandate).
#guard ({ cardPayment with resultsInAccountTransfer := true } : Transaction).inScope
#guard ddViaLvps.inScope
#guard !({ ddViaLvps with payerRequestedLargeValue := true } : Transaction).inScope
-- A transfer in Swedish krona is outside the Regulation.
#guard !({ sct with euro := false } : Transaction).inScope
-- Vienna to Berlin is cross-border, Munich to Berlin national.
#guard isCrossBorder .austria .germany
#guard isNational .germany .germany

/-! ## Application dates of the instant payments rules (Arts. 5a(8), 5b(3), 5c(9), 16(9)) -/

-- Germany: receive from 9 January 2025, send from 9 October 2025.
#guard art5aDate .general .receive .germany == ⟨2025, 1, 9⟩
#guard art5aDate .general .send .germany == ⟨2025, 10, 9⟩
-- German payment institutions: 9 April 2027 for both.
#guard art5aDate .emiOrPI .send .germany == ⟨2027, 4, 9⟩
-- Croatia (euro since 2023): the euro area dates.
#guard art5aDate .general .receive .croatia == ⟨2025, 1, 9⟩
-- Poland: receive from 9 January 2027, send from 9 July 2027.
#guard art5aDate .general .receive .poland == ⟨2027, 1, 9⟩
#guard art5aDate .general .send .poland == ⟨2027, 7, 9⟩
#guard art5aDate .emiOrPI .receive .poland == ⟨2027, 4, 9⟩
-- Bulgaria (euro since 1 January 2026), Art. 16(9): one year after adoption, 1 January 2027.
#guard art5aDate .general .receive .bulgaria == ⟨2027, 1, 1⟩
#guard art5aDate .general .send .bulgaria == ⟨2027, 1, 1⟩
#guard art5bDate .bulgaria == ⟨2027, 1, 1⟩
#guard art5cDate .bulgaria == ⟨2027, 1, 1⟩
-- Bulgarian payment institutions: not earlier than the euro area date of 9 April 2027.
#guard art5aDate .emiOrPI .receive .bulgaria == ⟨2027, 4, 9⟩
-- Verification of the payee: 9 October 2025 in France, 9 July 2027 in Sweden.
#guard art5cDate .france == ⟨2025, 10, 9⟩
#guard art5cDate .sweden == ⟨2027, 7, 9⟩
-- On 11 December 2026 a German bank must send instant transfers; a Bulgarian bank need not yet
-- receive them.
#guard mustOfferInstant .general .send .germany ⟨2026, 12, 11⟩ false false
#guard !mustOfferInstant .general .receive .bulgaria ⟨2026, 12, 11⟩ false false
-- A Polish bank without euro credit transfers on its zloty accounts: no duty to send from them
-- in August 2027 (third subparagraph), but from 9 June 2028.
#guard !mustOfferInstant .general .send .poland ⟨2027, 8, 1⟩ true true
#guard mustOfferInstant .general .send .poland ⟨2027, 8, 1⟩ true false
#guard mustOfferInstant .general .send .poland ⟨2028, 6, 9⟩ true true
-- Hypothetical: a Member State adopting the euro on 1 January 2027 would apply the Art. 16(9)
-- cap, i.e. the non-euro dates.
#guard art16_9 (art5aEuroDate .general .send) (art5aNonEuroDate .general .send)
  (some ⟨2027, 1, 1⟩) == ⟨2027, 7, 9⟩

/-! ## The 10 seconds rule (Art. 5a(3) to (5)) -/

-- An order placed at 21:00:00 on a Sunday (time of receipt in ms on a continuous clock).
/-- Test fixture (Art. 5a(3)): Sunday 21:00:00, in milliseconds since midnight Saturday. -/
def sundayNine : Nat := (24 + 21) * 3600 * 1000
#guard (Order.electronic sundayNine).timeOfReceipt == sundayNine
-- A standing order agreed for that moment has the same time of receipt.
#guard (Order.agreed sundayNine).timeOfReceipt == sundayNine

/-- Test fixture (Art. 5a(4)(c)): credited after 1,8 s, confirmed after 2,1 s. -/
def fast : Execution := ⟨sundayNine, some (sundayNine + 1800), some (sundayNine + 2100)⟩
/-- Test fixture (Art. 5a(5)): the payee's bank never answers. -/
def silent : Execution := ⟨sundayNine, none, none⟩
/-- Test fixture (Art. 5a(4)(c)): credited after 9,9 s, confirmed after 10,4 s. -/
def tooLate : Execution := ⟨sundayNine, some (sundayNine + 9900), some (sundayNine + 10400)⟩

#guard fast.payeePSPCompliant
#guard !fast.mustRestore
#guard fast.informBy == sundayNine + 2100
#guard silent.mustRestore
#guard silent.informBy == sundayNine + 10000
#guard !tooLate.payeePSPCompliant
#guard tooLate.mustRestore
-- Exactly 10 seconds is still in time.
#guard !(Execution.mk 0 (some 10000) (some 10000)).mustRestore

/-! ## User limits, non-euro derogation and the offer (Art. 5a(1), (2), (6), (7)) -/

/-- Test fixture (Art. 5a(6)): EUR 1 000 per day. -/
def dailyThousand : UserLimit := ⟨.perDay, 100000⟩
-- EUR 800 already sent today: a further EUR 300 is refused, EUR 200 goes through.
#guard !executes (some dailyThousand) 30000 80000
#guard executes (some dailyThousand) 20000 80000
#guard executes (some ⟨.perTransaction, 50000⟩) 50000 900000
#guard executes none 99999999999 0

/-- Test fixture (Art. 5a(2)): a Hungarian bank allowed a EUR 25 000 limit from 9 July 2027. -/
def huPermission : Permission := ⟨⟨2027, 7, 9⟩, 2500000⟩
#guard huPermission.lawful
#guard !mustSendDespitePermission (some huPermission) ⟨2027, 9, 1⟩ true 3000000
#guard mustSendDespitePermission (some huPermission) ⟨2027, 9, 1⟩ true 2000000
-- After one year without extension the limit lapses.
#guard mustSendDespitePermission (some huPermission) ⟨2028, 7, 10⟩ true 3000000
-- A EUR 10 000 limit is unlawful and does not relieve the bank.
#guard mustSendDespitePermission (some ⟨⟨2027, 7, 9⟩, 1000000⟩) ⟨2027, 9, 1⟩ true 2000000

/-- Test fixture (Art. 5a(1), (4)(a), (7)): a bank offering instant transfers everywhere. -/
def goodBank : Offer := ⟨true, true, 0, 0, some 5000, some 5000⟩
#guard goodBank.compliant
-- Instant transfers not available at the branch counter.
#guard !({ goodBank with channelsWithoutInstant := 1 } : Offer).compliant
-- Packages of instant transfers limited to 100 orders against 5 000 for others.
#guard !({ goodBank with instantPackageLimit := some 100 } : Offer).compliant
-- A bank offering no credit transfers at all has no instant duty.
#guard ({ goodBank with offersCT := false, offersInstantToAll := false } : Offer).compliant

/-! ## Charges (Art. 5b) -/

/-- Test fixture (Art. 5b(1)): regular transfers free online, EUR 3 at the branch. -/
def regular : Schedule := fun k => if k.channel == .branch then 300 else 0
/-- Test fixture (Art. 5b(1)): same prices for instant transfers. -/
def instantSame : Schedule := regular
/-- Test fixture (Art. 5b(1)): EUR 0,50 surcharge for online instant transfers. -/
def instantDearer : Schedule := fun k => if k.channel == .online then 50 else regular k

#guard art5bOk instantSame regular
#guard !art5bOk instantDearer regular
-- In Poland the parity applies from 9 January 2027, not on 11 December 2026.
#guard chargesCompliant .poland ⟨2026, 12, 11⟩ instantDearer regular 0
#guard !chargesCompliant .poland ⟨2027, 1, 9⟩ instantDearer regular 0
-- A EUR 0,10 fee for the verification of the payee breaches Art. 5b(2).
#guard !chargesCompliant .germany ⟨2026, 12, 11⟩ instantSame regular 10

/-! ## Verification of the payee (Art. 5c) -/

-- "Jon Smith" for an account held by "John Smith": the actual name is shown.
#guard (vopAction .closeMatch).showName
#guard (vopAction .noMatch).warn && (vopAction .noMatch).mayAuthorise
#guard mayOptOut false true
#guard !mayOptOut true true
#guard !mayOptOut false false
-- The payee's bank answered "match" wrongly and the money went to a fraudster.
/-- Test fixture (Art. 5c(8)): failure of the payee's PSP. -/
def payeeBankFailed : VoPFailure := ⟨false, true, false, true⟩
#guard payeeBankFailed.refund && payeeBankFailed.payeePSPCompensates
#guard !payeeBankFailed.pispCompensates
-- Payer ignored a correct "no match" warning: no refund under Art. 5c(8).
#guard !(VoPFailure.mk false false false true).refund

/-! ## Screening (Art. 5d) -/

/-- Test fixture (Art. 5d(1)): day numbers of 1 to 4 March 2026. -/
def march (d : Nat) : Nat := (Date.mk 2026 3 d).toDays
#guard screeningOk [march 1, march 2, march 3, march 4] [march 3] (march 1) (march 4)
-- No screening on Sunday 1 March: breach.
#guard !screeningOk [march 2, march 3, march 4] [] (march 1) (march 4)
#guard !mayScreenDuringExecution .targetedFinancial
#guard mayScreenDuringExecution .antiMoneyLaundering

/-! ## Payment accessibility (Art. 9) and C-28/18 -/

/-- Test fixture (Art. 3): an Austrian bank reachable for SEPA core direct debits. -/
def austrianBank : Reach := ⟨true, true, true⟩
/-- Test fixture (C-28/18): SEPA direct debit only for payers resident in Germany, cards
    accepted. -/
def railTerms : PayeeTerms := ⟨true, .none, true, .residenceIn [.germany], true⟩
#guard art9_2Breach railTerms austrianBank
-- Removing the residence clause cures the breach.
#guard !art9_2Breach { railTerms with ddClause := .none } austrianBank
-- An online shop accepting transfers only to and from German accounts.
#guard art9_2Breach ⟨true, .accountIn [.germany], false, .none, true⟩ austrianBank
-- A payer insisting that a supplier's account be in France breaches Art. 9(1).
#guard art9_1Breach (.accountIn [.france]) austrianBank
-- Not reachable under Art. 3 (B2B-only direct debit scheme): Art. 9(2) not engaged.
#guard !art9_2Breach railTerms ⟨true, true, false⟩

/-! ## Interoperability (Art. 4) -/

/-- Test fixture (Art. 4(1)(b)): a business-to-business scheme, offered in three Member
    States only. -/
def threeStates : List StateCount := [⟨100, 80⟩, ⟨50, 30⟩, ⟨40, 10⟩]
#guard art4_1Ok true true threeStates
#guard !art4_1Ok false true threeStates
-- The same participation in a consumer scheme: 2 of 27 Member States is no majority.
#guard !art4_1Ok true false threeStates
/-- Test fixture (Art. 4(1)(b)): a consumer scheme with a majority of PSPs in 14 Member
    States and nobody elsewhere. -/
def fourteen : List StateCount := List.replicate 14 ⟨10, 6⟩ ++ List.replicate 13 ⟨1, 0⟩
#guard art4_1Ok true false fourteen
#guard !art4_1Ok true false (List.replicate 13 ⟨10, 6⟩ ++ List.replicate 14 ⟨1, 0⟩)
#guard art4_4ExemptionOk 8 36
#guard !art4_4ExemptionOk 7 12
#guard !art4_4ExemptionOk 9 48

/-! ## Technical requirements (Art. 5, Annex) -/

#guard !bicMayBeRequired false false ⟨2014, 3, 1⟩
#guard bicMayBeRequired false true ⟨2014, 3, 1⟩
#guard bicMayBeRequired true false ⟨2015, 5, 4⟩
#guard !bicMayBeRequired true false ⟨2016, 2, 2⟩
#guard accountIdOk .bban ⟨2015, 6, 1⟩ true true true
#guard !accountIdOk .bban ⟨2016, 3, 1⟩ true true true
#guard accountIdOk .iban ⟨2026, 12, 11⟩ false false false
#guard !schemeMustProcess 0
#guard schemeMustProcess 99999999999
#guard !schemeMustProcess 100000000000
#guard remittanceFieldOk 140 none
#guard !remittanceFieldOk 100 none
#guard remittanceFieldOk 80 (some 80)
#guard !ddRightsRequired false false
#guard ddRightsRequired true false
#guard !ddMayBeDebited false 4999 4900 30 30
#guard ddMayBeDebited true 4999 4900 30 30
#guard !readOutChargeOk 5

/-! ## Interchange fees (Art. 8), legacy mandates (Art. 7), migration (Arts. 6, 16) -/

#guard mifBanFrom true == ⟨2012, 11, 1⟩
#guard mifBanFrom false == ⟨2017, 2, 1⟩
/-- Test fixture (Art. 8(2)): conditions all met. -/
def rOk : RConditions := ⟨true, true, true, true⟩
-- EUR 0,85 fee for an unpaid direct debit against a benchmark cost of EUR 0,90.
#guard interchangeFeeAllowed .bilateral true rOk 85 90
#guard !interchangeFeeAllowed .bilateral true rOk 95 90
#guard !interchangeFeeAllowed .multilateral false rOk 0 90
#guard legacyMandateValid ⟨2010, 5, 3⟩ true
#guard !legacyMandateValid ⟨2014, 3, 1⟩ true
#guard nicheWaiverPossible 800 ⟨2015, 1, 1⟩
#guard !nicheWaiverPossible 1200 ⟨2015, 1, 1⟩
#guard art3Date false == ⟨2016, 10, 31⟩
#guard art3Date true == ⟨2012, 3, 31⟩

/-! ## Penalties (Art. 11) -/

-- A bank with EUR 2 billion turnover: a maximum of EUR 200 million meets Art. 11(1b)(a).
#guard art11_1bOk true 200000000000 20000000000
#guard !art11_1bOk true 200000000000 15000000000
#guard art11_1bOk false 0 500000000
#guard !art11_1bOk false 0 400000000
#guard !penaltyApplicable true false false
#guard !penaltyApplicable false true true
#guard penaltyApplicable false true false

end EuLaw.Finance.SEPA.Tests
