import EuLawLean.Finance.InterchangeFees

/-!
# Tests for the Interchange Fee Regulation 2015/751

Card payments in shops and online (domestic and cross-border, debit, prepaid, credit, commercial,
universal cards), three party schemes with and without co-branding (C-304/16), the domestic
options of Art. 3(2) and 3(3), net compensation under Art. 5, the business rules of Arts. 6 to
12 and the dates of Arts. 13 to 18. Amounts in euro cents; the schemes, brands and Member State
choices are stylised.
-/

namespace EuLaw.Finance.InterchangeFees.Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Finance.InterchangeFees

/-! ## Places -/

/-- A Berlin supermarket with a fixed place of business in Germany. -/
def supermarket : Merchant := ⟨some .germany, some .germany, .germany⟩
/-- A web shop established in Ireland. -/
def webShop : Merchant := ⟨some .ireland, some .ireland, .ireland⟩
/-- A market trader with no fixed place of business, licensed in Belgium, taxed in France. -/
def trader : Merchant := ⟨none, some .belgium, .france⟩

-- Art. 2(29): premises; distance sale at the fixed place of business; licence; tax address.
#guard pointOfSale supermarket (.premises .germany) == .germany
#guard pointOfSale webShop .distance == .ireland
#guard pointOfSale trader (.premises .netherlands) == .belgium
#guard pointOfSale ⟨none, none, .france⟩ .distance == .france

-- A German card at a German acquirer in a German shop: domestic.
def deDomestic : Places := ⟨some .germany, some .germany, .germany⟩
#guard deDomestic.domestic
-- A French card in the same shop: cross-border (Art. 2(8), issuer and point of sale differ).
def frCardInDe : Places := ⟨some .france, some .germany, .germany⟩
#guard frCardInDe.crossBorder
-- A German card, German shop, acquirer in the Netherlands (cross-border acquiring): cross-border.
#guard (Places.mk (some .germany) (some .netherlands) .germany).crossBorder
-- A card issued outside the Union: outside the Regulation (Art. 1(1)).
#guard !(Places.mk none (some .germany) .germany).inUnion

/-! ## Scope and kinds of transaction -/

def consumer : Holder := ⟨false, false, false⟩
def corporate : Holder := ⟨true, true, true⟩
/-- A company card also usable for private expenses (Art. 2(6) not met). -/
def mixedUse : Holder := ⟨true, false, true⟩

def debitCard : Card := { brand := 1, category := .debit, holder := consumer }
def prepaidCard : Card := { brand := 1, category := .prepaid, holder := consumer }
def creditCard : Card := { brand := 2, category := .credit, holder := consumer }
def corporateCard : Card := { brand := 2, category := .credit, holder := corporate }
def universalCard : Card := { brand := 3, category := .credit, holder := consumer, universal := true }

def tx (p : Places) (c : Card) (v : Nat) (s : Scheme := .fourParty)
    (op : Operation := .purchase) : Transaction :=
  { places := p, card := c, scheme := s, operation := op, value := v }

def today : Date := ⟨2026, 12, 11⟩

-- EUR 50 groceries with a consumer debit card: capped.
#guard (tx deDomestic debitCard 5000).chapterII noExemption today
#guard (tx deDomestic debitCard 5000).kind == .debit
-- A prepaid card transaction is a debit card transaction (Art. 2(4)).
#guard (tx deDomestic prepaidCard 5000).kind == .debit
-- A corporate card: not capped (Art. 1(3)(a)); a mixed-use company card is capped.
#guard !(tx deDomestic corporateCard 5000).chapterII noExemption today
#guard (tx deDomestic { creditCard with holder := mixedUse } 5000).chapterII noExemption today
-- An ATM withdrawal: not capped (Art. 1(3)(b)).
#guard !(tx deDomestic debitCard 20000 .fourParty .atmWithdrawal).chapterII noExemption today
-- A gift card usable only in one chain: outside the Regulation (Art. 1(2)(a)).
#guard !({ tx deDomestic prepaidCard 2500 with limitedUse := some .limitedNetwork }).inScope
-- A universal card: domestic use follows the debit rules (Art. 16(1)), cross-border use does not.
#guard (tx deDomestic universalCard 5000).kind == .debit
#guard (tx frCardInDe universalCard 5000).kind == .credit

/-! ## Three party schemes (Art. 1(3)(c), 1(5), C-304/16) -/

def pureThree : Scheme := .threeParty false [] []
def coBrandedThree : Scheme := .threeParty false [.notIssuer] []
def licensingThree : Scheme := .threeParty true [] []

#guard !(tx deDomestic creditCard 10000 pureThree).chapterII noExemption today
-- An airline co-branded card of a three party scheme, the airline issuing nothing: capped.
#guard (tx deDomestic creditCard 10000 coBrandedThree).chapterII noExemption today
#guard (tx deDomestic creditCard 10000 licensingThree).chapterII noExemption today

-- Art. 1(5) second sentence: a licensing three party scheme with 2.5 % of card payments in the
-- Member State, exempted by that Member State, in 2017: not capped domestically.
def smallShare : ThreePartyExemption := ⟨true, 25, 1000⟩
#guard !(tx deDomestic creditCard 10000 licensingThree).chapterII smallShare ⟨2017, 6, 1⟩
-- The same in 2019: capped. With 3.5 % in 2017: capped. Cross-border: capped.
#guard (tx deDomestic creditCard 10000 licensingThree).chapterII smallShare ⟨2019, 1, 1⟩
#guard (tx deDomestic creditCard 10000 licensingThree).chapterII ⟨true, 35, 1000⟩ ⟨2017, 6, 1⟩
#guard (tx frCardInDe creditCard 10000 licensingThree).chapterII smallShare ⟨2017, 6, 1⟩
-- Exactly 3 % still qualifies ("do not exceed").
#guard !(tx deDomestic creditCard 10000 licensingThree).chapterII ⟨true, 30, 1000⟩ ⟨2017, 6, 1⟩

/-! ## Caps -/

def none_ : NationalChoices := {}

-- EUR 50 debit: at most 10 cents; 11 cents breaches Art. 3(1).
#guard maxFee debitCapBp 5000 == 10
#guard perTransactionOk none_ (tx deDomestic debitCard 5000) 10
#guard !perTransactionOk none_ (tx deDomestic debitCard 5000) 11
-- EUR 120 credit: at most 36 cents (Art. 4).
#guard maxFee creditCapBp 12000 == 36
#guard perTransactionOk none_ (tx deDomestic creditCard 12000) 36
#guard !perTransactionOk none_ (tx deDomestic creditCard 12000) 37

-- Art. 3(2)(a): a Member State caps domestic debit at 0.1 % and at most 4 cents.
def lowCap : NationalChoices := { debit := .lowerPercent 10 (some 4) }
#guard lowCap.valid today
#guard perTransactionOk lowCap (tx deDomestic debitCard 3000) 3
#guard !perTransactionOk lowCap (tx deDomestic debitCard 3000) 4
-- On EUR 80, 0.1 % would allow 8 cents but the fixed maximum is 4.
#guard !perTransactionOk lowCap (tx deDomestic debitCard 8000) 5
-- The national cap does not reach cross-border transactions: 0.2 % there.
#guard perTransactionOk lowCap (tx frCardInDe debitCard 8000) 16

-- Art. 3(2)(b): 5 cents flat for a EUR 2 coffee, allowed although it is 2.5 %.
def flatFee : NationalChoices := { debit := .flat 5 0 }
#guard flatFee.valid today
#guard perTransactionOk flatFee (tx deDomestic debitCard 200) 5
#guard !perTransactionOk flatFee (tx deDomestic debitCard 200) 6
-- 6 cents flat is above EUR 0.05: invalid; in a non-euro Member State whose equivalent is 22
-- minor units (stylised), 22 is valid.
#guard !({ debit := .flat 6 0 } : NationalChoices).valid today
#guard ({ debit := .flat 22 0, flatCeiling := 22 } : NationalChoices).valid today
-- Flat 2 cents plus 0.1 %: per transaction and the 0.2 % scheme-wide proviso.
def combined : NationalChoices := { debit := .flat 2 10 }
#guard perTransactionOk combined (tx deDomestic debitCard 5000) 7
#guard !perTransactionOk combined (tx deDomestic debitCard 5000) 8
#guard combined.debit.aggregate 70000 50000000
#guard !combined.debit.aggregate 120000 50000000

-- Art. 3(3): weighted average 0.2 %, available in 2019, not in 2026.
def weighted : NationalChoices := { debit := .weightedAverage 20 }
#guard weighted.valid ⟨2019, 1, 1⟩
#guard weighted.valid ⟨2020, 12, 9⟩
#guard !weighted.valid today
#guard weighted.debit.aggregate (totalFees [(10, 1000), (0, 9000)]) (totalValue [(10, 1000), (0, 9000)])
#guard !weighted.debit.aggregate (totalFees [(10, 1000), (11, 9000)]) (totalValue [(10, 1000), (11, 9000)])

-- Art. 4: a Member State's domestic credit cap of 0.25 %; 0.35 % is not allowed.
def lowCredit : NationalChoices := { creditBp := 25 }
#guard lowCredit.valid today
#guard !perTransactionOk lowCredit (tx deDomestic creditCard 10000) 30
#guard perTransactionOk lowCredit (tx frCardInDe creditCard 10000) 30
#guard !({ creditBp := 35 } : NationalChoices).valid today

-- Art. 16(2): 30 % of universal card value treated as credit, in 2016 only.
#guard ({ universalShare := 30 } : NationalChoices).valid ⟨2016, 6, 1⟩
#guard !({ universalShare := 30 } : NationalChoices).valid ⟨2017, 1, 1⟩
#guard !({ universalShare := 31 } : NationalChoices).valid ⟨2016, 6, 1⟩
-- EUR 10 million of universal card payments: fees up to EUR 23 000 with the 30 % share.
#guard universalOk 30 2300000 1000000000
#guard !universalOk 30 2300001 1000000000
#guard !universalOk 0 2300000 1000000000

/-! ## Net compensation (Art. 5) -/

-- EUR 10 million of debit card payments in a year; explicit fees EUR 20 000 (0.2 %).
#guard withinBp debitCapBp 2000000 1000000000
-- A marketing incentive of EUR 8 000 net of EUR 3 000 scheme fees: effective 0.25 %, breach.
#guard (IssuerFlows.mk 2000000 800000 300000).netCompensation == 500000
#guard !art5Ok debitCapBp ⟨2000000, 800000, 300000⟩ 1000000000
-- Scheme fees above incentives do not create room above the explicit cap.
#guard (IssuerFlows.mk 2000000 100000 300000).effectiveFee == 2000000
#guard art5Ok debitCapBp ⟨2000000, 100000, 300000⟩ 1000000000

/-! ## Business rules (Arts. 6 to 12) -/

-- Art. 6: licence limited to Germany and Austria; Union-wide licence.
#guard (LicensingRule.mk (some [.germany, .austria]) false).prohibited
#guard (LicensingRule.mk none true).prohibited
#guard !(LicensingRule.mk none false).prohibited

-- Art. 7: applies to a co-branding three party scheme from 9 June 2016, not to a pure one.
#guard art7Applies coBrandedThree today
#guard !art7Applies coBrandedThree ⟨2016, 6, 8⟩
#guard !art7Applies pureThree today
def wellSeparated : Separation := ⟨true, true, true, false, false, false, false, true, false, true, false⟩
#guard wellSeparated.compliant
#guard !({ wellSeparated with tying := true }).compliant
#guard !({ wellSeparated with splitProcessingAllowed := false }).compliant
#guard art7ReportAuthority .belgium == .belgium

-- Art. 8: brands 1 (national scheme) and 2 (international) on one card, both accepted.
#guard selectBrand [1, 2] (some 1) none == some 1
#guard selectBrand [1, 2] (some 1) (some 2) == some 2
#guard selectBrand [1, 2] none none == some 1
#guard !mayChargeFor 2 1
#guard (CoBadging.mk false false false false).compliant
#guard !(CoBadging.mk false false false true).compliant
#guard art8_2Ok true true true true
#guard !art8_2Ok true true false true

-- Art. 9: different brands with different fees need separate charges unless blended in writing.
#guard separateChargesRequired 1 2 .debit .debit 20 15 false
#guard !separateChargesRequired 1 2 .debit .debit 20 15 true
#guard !separateChargesRequired 1 2 .debit .debit 20 20 false
#guard agreementDetailRequired false

-- Art. 10: products.
def debitBankA : Product := ⟨100, 1, .debit, true, true⟩
def debitBankB : Product := ⟨200, 1, .debit, true, true⟩
def creditBankA : Product := ⟨100, 1, .credit, true, true⟩
def commercialA : Product := ⟨100, 1, .credit, false, false⟩
def commercialB : Product := ⟨200, 1, .credit, false, false⟩
#guard honourRuleAllowed debitBankA debitBankB
#guard !honourRuleAllowed debitBankA creditBankA
#guard !honourRuleAllowed creditBankA commercialA
-- Honour all issuers also for commercial cards (Art. 10(3)).
#guard honourRuleAllowed commercialA commercialB
#guard art10_4Ok false true true false false
#guard !art10_4Ok false true false false false
#guard art10_4Ok true false false true true
#guard art10_5Ok ⟨2015, 1, 1⟩ true false
#guard !art10_5Ok ⟨2020, 1, 1⟩ true false

-- Art. 11.
#guard SteeringRule.noSteering.prohibited && SteeringRule.noFeeInformation.prohibited
#guard !SteeringRule.other.prohibited

-- Art. 12: a statement that blends the merchant service charge with the interchange fee.
#guard (PayeeInfo.mk true true true false false).ok
#guard !(PayeeInfo.mk true true false false false).ok
#guard !(PayeeInfo.mk true true true true false).ok
#guard periodicOk 1 true

/-! ## Enforcement and dates (Arts. 13 to 18) -/

def onTime : Enforcement :=
  { authorities := [1], powers := true, resources := true, monitoring := true,
    authoritiesNotified := some ⟨2016, 6, 1⟩, penalties := true,
    penaltiesNotified := some ⟨2016, 6, 9⟩, redressBodies := [7], redressIndependent := true,
    redressNotified := some ⟨2017, 5, 30⟩ }
#guard onTime.compliant
#guard !({ onTime with penaltiesNotified := some ⟨2016, 6, 10⟩ }).compliant
#guard !({ onTime with redressIndependent := false }).compliant
#guard Dispute.payeeVsProvider.inArt15 && !Dispute.payerVsProvider.inArt15

#guard appliesFrom 1 == ⟨2015, 6, 8⟩
#guard appliesFrom 4 == ⟨2015, 12, 9⟩
#guard appliesFrom 10 == ⟨2016, 6, 9⟩
#guard !applies 3 ⟨2015, 12, 8⟩ && applies 3 ⟨2015, 12, 9⟩
#guard valuesApplyFrom 2025 == ⟨2026, 4, 1⟩
#guard informationDeadline 2025 == ⟨2026, 3, 1⟩
#guard art17kCap 2000 == 4 && art17kCap 50000 == 7

end EuLaw.Finance.InterchangeFees.Tests
