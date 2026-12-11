import EuLawLean.Finance.CrossBorderPayments

/-!
# Tests for the Cross-border Payments Regulation 2021/1230

Scope (Arts. 1, 2 and 13), equal charges and the instant credit transfer exception (Art. 3),
currency conversion mark-ups and messages (Art. 4), online credit transfers (Art. 5), IBAN
charges (Art. 6), reporting (Art. 7), redress (Arts. 8 to 12), the correlation table (Art. 15)
and the dates (Arts. 14 and 16).

Exchange rates in the tests are illustrative values in the ECB format (units per euro, four
decimals, times 10 000), not the reference rates of any given day. The Art. 13 notification by
Hungary, published in 2030, is hypothetical (whether any Member State has notified is not
encoded; see assumption 8 of the model).
-/

namespace EuLaw.Finance.CrossBorderPayments.Tests

open EuLaw.Time EuLaw.Finance.CrossBorderPayments

/-! ## Dates (Arts. 14 and 16) -/

#guard inForce == ⟨2021, 8, 19⟩
#guard amendInForce == ⟨2024, 4, 8⟩
-- Regulation 924/2009 was in force the day before and is repealed from 19 August 2021 (Art. 15).
#guard !reg924Repealed ⟨2021, 8, 18⟩
#guard reg924Repealed ⟨2021, 8, 19⟩

/-! ## Scope (Arts. 1, 2 and 13) -/

/-- A Swedish payer paying a German payee in euro. -/
def seToDe : Payment := { payerPSP := .sweden, payeePSP := .germany, currency := .eur }
/-- A Hungarian payer paying an Austrian payee in forints. -/
def huToAt : Payment := { payerPSP := .hungary, payeePSP := .austria, currency := .huf }
/-- A hypothetical Art. 13 notification by Hungary, published on 1 March 2030. -/
def huNotice : Notification := ⟨.hungary, ⟨2030, 3, 1⟩⟩

#guard seToDe.isCrossBorder
#guard inScope [] ⟨2026, 12, 11⟩ seToDe
-- A payment in forints is out of scope without a notification...
#guard !inScope [] ⟨2030, 6, 1⟩ huToAt
-- ...and in scope 14 days after publication of the notification, not the day before.
#guard huNotice.effective == ⟨2030, 3, 15⟩
#guard !inScope [huNotice] ⟨2030, 3, 14⟩ huToAt
#guard inScope [huNotice] ⟨2030, 3, 15⟩ huToAt
-- The notification covers forints only.
#guard !extendedTo [huNotice] ⟨2030, 6, 1⟩ .czk
-- A notification by a euro-area Member State extends nothing (Art. 13: only Member States
-- without the euro notify).
#guard !extendedTo [⟨.bulgaria, ⟨2026, 1, 2⟩⟩] ⟨2027, 1, 1⟩ .ron
-- Bulgaria uses the euro since 1 January 2026: a Bulgarian payment in euro to Greece is covered.
#guard inScope [] ⟨2026, 12, 11⟩ { payerPSP := .bulgaria, payeePSP := .greece, currency := .eur }
-- A bank paying another bank on its own account is excluded (Art. 1(3)).
#guard !inScope [] ⟨2026, 12, 11⟩ { seToDe with pspOwnAccount := true }
-- A waived institution is not a payment service provider (Art. 2, point (5)).
#guard !inScope [] ⟨2026, 12, 11⟩ { seToDe with providerKind := .waivedInstitution }
#guard inScope [] ⟨2026, 12, 11⟩ { seToDe with providerKind := .art32Person }
-- A national card payment in euro by a Swedish cardholder in Sweden with conversion: Arts. 4 and
-- 5 apply (Art. 1(2), second subparagraph), Art. 3 does not.
/-- A national card payment in euro in Sweden, with conversion. -/
def seNational : Payment :=
  { payerPSP := .sweden, payeePSP := .sweden, currency := .eur, conversion := true }

#guard inConversionScope seNational
#guard !inScope [] ⟨2026, 12, 11⟩ seNational
-- A payment in US dollars is never in the conversion scope.
#guard !inConversionScope { seToDe with currency := .nonUnion, conversion := true }

-- Micro-enterprise (Art. 2, point (12)): 8 persons, EUR 2.5 million turnover, EUR 1.8 million
-- balance sheet; a 12-person firm is not one.
#guard isMicroEnterprise 8 250000000 180000000
#guard !isMicroEnterprise 8 250000000 250000000
#guard !isMicroEnterprise 12 100000 100000

/-! ## Equal charges (Art. 3) -/

/-- Charges of an illustrative Swedish bank for national credit transfers in kronor (öre):
    free non-instant transfers, SEK 5 for instant ones. -/
def seCharges : NationalCharges := ⟨500, 0⟩

-- Non-instant cross-border euro credit transfer: free, as the national one (Art. 3(1)).
#guard compliant ⟨.sweden, false, ⟨2026, 12, 11⟩⟩ seCharges 0
#guard !compliant ⟨.sweden, false, ⟨2026, 12, 11⟩⟩ seCharges 300
-- Instant, December 2026: Art. 5b does not yet bind Swedish banks, so Art. 3(1) requires the
-- SEK 5 charge of a national instant transfer.
#guard compliant ⟨.sweden, true, ⟨2026, 12, 11⟩⟩ seCharges 500
#guard !compliant ⟨.sweden, true, ⟨2026, 12, 11⟩⟩ seCharges 0
-- Instant, February 2027: Art. 3(5) disapplies Art. 3(1); Art. 5b(1) caps the charge at that of
-- a non-instant transfer (zero).
#guard art35Disapplies ⟨.sweden, true, ⟨2027, 2, 1⟩⟩ seCharges
#guard compliant ⟨.sweden, true, ⟨2027, 2, 1⟩⟩ seCharges 0
#guard !compliant ⟨.sweden, true, ⟨2027, 2, 1⟩⟩ seCharges 500
-- The exact date: 8 January 2027 still under Art. 3(1), 9 January 2027 under Art. 3(5).
#guard !art35Disapplies ⟨.sweden, true, ⟨2027, 1, 8⟩⟩ seCharges
#guard art35Disapplies ⟨.sweden, true, ⟨2027, 1, 9⟩⟩ seCharges
-- A Danish bank whose instant transfers cost no more than its other transfers: Art. 3(1) applies.
#guard !art35Disapplies ⟨.denmark, true, ⟨2027, 2, 1⟩⟩ ⟨200, 200⟩
#guard compliant ⟨.denmark, true, ⟨2027, 2, 1⟩⟩ ⟨200, 200⟩ 200
-- A French bank: Art. 3(5) never applies.
#guard !art35Disapplies ⟨.france, true, ⟨2027, 2, 1⟩⟩ ⟨100, 0⟩
-- Art. 3(4): a conversion charge on top does not change compliance.
#guard compliantCharge ⟨.sweden, false, ⟨2026, 12, 11⟩⟩ seCharges ⟨0, 2500⟩

-- Art. 3(2): a bank in Austria that charges EUR 1 for national euro payments and EUR 2 for
-- national payments in lei must charge EUR 2 for a cross-border payment in lei.
#guard art3Level (fun c _ => if c = .ron then 200 else 100) .austria .ron 50000 == 200
#guard art3Level (fun c _ => if c = .ron then 200 else 100) .austria .eur 50000 == 100

/-! ## Currency conversion mark-up (Art. 4(1)) -/

-- A Swedish cardholder pays EUR 100.00 in a Paris shop; illustrative rate SEK 11.0850 per euro.
-- Dynamic currency conversion at the terminal: SEK 1 163.93 charged, mark-up 5.00 %.
#guard markUpBps 116393 10000 110850 euroRate == 500
#guard disclosureCorrect 500 116393 10000 110850 euroRate
-- The same purchase converted by the card issuer at 1.50 %: SEK 1 125.12 (rounded down).
#guard quote 10000 110850 euroRate 150 == 112512
#guard markUpBps 112512 10000 110850 euroRate == 149
-- A cardholder with a euro account withdraws SEK 1 000 at a Stockholm ATM and is debited EUR 94.
#guard markUpBps 9400 100000 euroRate 110850 == 419
-- A Polish cardholder pays CZK 1 000 in Prague (PLN 4.2365, CZK 25.1150 per euro) and is
-- debited PLN 172: cross rate through the euro, mark-up 1.96 %.
#guard markUpBps 17200 100000 42365 251150 == 196
-- Paying exactly at the reference rate: zero mark-up.
#guard markUpBps 110850 10000 110850 euroRate == 0
-- Paying in the shop's currency and letting the issuer convert is cheaper here than accepting
-- the terminal's offer (Art. 4(4) information).
#guard quote 10000 110850 euroRate 150 < 116393

-- Disclosure at the terminal (Art. 4(1), (3), (4), (7)).
def fullPos : PointOfSaleDisclosure := ⟨true, true, true, true, true, true, true⟩
#guard fullPos.compliant
#guard !{ fullPos with payeeCurrencyOptionShown := false }.compliant
#guard !{ fullPos with durableMedium := false }.compliant
#guard (ProviderDisclosure.mk true true true true).compliant
#guard !(ProviderDisclosure.mk true false true true).compliant

/-! ## Electronic messages (Art. 4(5) and (6)) -/

/-- A Swedish consumer's card on a krona account. -/
def seCard : Card := { accountCurrency := .sek }

/-- A trip: euro purchases in January (two), a Danish ATM withdrawal, a dollar purchase, a
    krona purchase, and a euro purchase in February. -/
def trip : List Order :=
  [⟨⟨2027, 1, 3⟩, .eur, .pointOfSale⟩, ⟨⟨2027, 1, 10⟩, .eur, .atm⟩,
   ⟨⟨2027, 1, 15⟩, .dkk, .atm⟩, ⟨⟨2027, 1, 20⟩, .nonUnion, .pointOfSale⟩,
   ⟨⟨2027, 1, 25⟩, .sek, .pointOfSale⟩, ⟨⟨2027, 2, 2⟩, .eur, .pointOfSale⟩]

-- Three messages: first euro order in January, the Danish withdrawal, first euro order in
-- February. Nothing for dollars or kronor.
#guard (messages seCard trip).map (·.date) == [⟨2027, 1, 3⟩, ⟨2027, 1, 15⟩, ⟨2027, 2, 2⟩]
-- Same month of another year is a new month.
#guard (messages seCard [⟨⟨2027, 1, 3⟩, .eur, .atm⟩, ⟨⟨2028, 1, 3⟩, .eur, .atm⟩]).length == 2
-- Opt-out (Art. 4(6), second subparagraph): no message.
#guard messages { seCard with optedOut := true } trip == []
-- Waiver: ineffective for a consumer, effective for a company (Art. 4(6), third subparagraph).
#guard (messages { seCard with waiver := true } trip).length == 3
#guard messages { seCard with waiver := true, user := .other } trip == []

/-! ## Online credit transfers (Art. 5) -/

/-- A Polish customer sends EUR 500 from a złoty account through the banking app: PLN 2 118.25
    at the reference rate, PLN 30 conversion charges, PLN 5 fee. -/
def plTransfer : OnlineTransfer := ⟨true, true, 211825, 3000, 500⟩

#guard plTransfer.estimatedTotal == 215325
#guard art5Compliant plTransfer ⟨some 3000, some 215325, some 50000, true⟩
-- Omitting the fee from the total is a breach of Art. 5(2).
#guard !art5Compliant plTransfer ⟨some 3000, some 214825, some 50000, true⟩
-- At a branch counter, Art. 5 does not apply.
#guard art5Compliant { plTransfer with online := false } ⟨none, none, none, false⟩

/-! ## IBAN and BIC (Art. 6) -/

#guard art61Compliant true true 0
#guard !art61Compliant true true 200
-- Without IBAN: EUR 3 agreed and announced in good time, cost EUR 4: allowed; EUR 5: not.
#guard additionalChargeAllowed ⟨false, true, true, true, 400⟩ 300
#guard !additionalChargeAllowed ⟨false, true, true, true, 400⟩ 500
-- IBAN given but a required BIC missing: an agreed extra charge is allowed.
#guard additionalChargeAllowed ⟨true, false, true, true, 400⟩ 300
-- Not agreed beforehand: not allowed. With IBAN and BIC: never allowed.
#guard !additionalChargeAllowed ⟨false, true, false, true, 400⟩ 300
#guard !additionalChargeAllowed ⟨true, true, true, true, 400⟩ 300
#guard art63Compliant true true true
#guard !art63Compliant true true false

/-! ## Reporting and redress (Arts. 7 to 12) -/

#guard !bopAllowed .settlementBased
#guard bopAllowed (.aggregated true true)
#guard !bopAllowed (.aggregated false true)

/-- A Member State that limits out-of-court redress to consumers and micro-enterprises. -/
def limited : NationalFramework :=
  ⟨true, true, true, true, true, true, true, true, true, ⟨true, true, true, true⟩⟩

#guard limited.compliant
#guard adrAvailable limited .consumer
#guard adrAvailable limited .microEnterprise
#guard !adrAvailable limited .other
-- Limiting without telling the Commission, or penalties that are not dissuasive: breach.
#guard !{ limited with limitationNotified := false }.compliant
#guard !{ limited with penalties := ⟨true, true, true, false⟩ }.compliant

/-! ## Correlation table (Art. 15, Annex II) -/

#guard construeReference "Article 3a" == some "Article 4"
#guard construeReference "Article 4(3)" == some "Article 6(2)"
#guard construeReference "Article 14(1)" == some "Article 13"
#guard construeReference "Article 6" == none
#guard correlation.length == 31

end EuLaw.Finance.CrossBorderPayments.Tests
