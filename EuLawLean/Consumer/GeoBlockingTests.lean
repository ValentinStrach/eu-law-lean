import EuLawLean.Consumer.GeoBlocking

/-!
# Geo-blocking Regulation 2018/302: tests

Realistic online shops, services and payments run through `EuLaw.Consumer.GeoBlocking`, and the
facts of Verein für Konsumenteninformation v Deutsche Bahn (C-28/18, para. 36: transport is
excluded and the Regulation applies only from 3 December 2018). The reason for each measure
(nationality, residence, establishment, payment location) is an assumption of each test.
-/

namespace EuLaw.Consumer.GeoBlockingTests

open EuLaw.Time EuLaw.Consumer.GeoBlocking
open EuLaw.InternalMarket.ServicesDirective (Field)

/-! ## Dates (Arts. 9 and 11) -/

#guard inForceDate == ⟨2018, 3, 22⟩
#guard !applies ⟨2018, 12, 2⟩
#guard applies ⟨2018, 12, 3⟩
#guard reviewDate 0 == ⟨2020, 3, 23⟩
#guard reviewDate 1 == ⟨2025, 3, 23⟩
#guard reviewDate 2 == ⟨2030, 3, 23⟩

/-! ## Customers and scope (Arts. 1 and 2) -/

/-- Art. 2(12): a consumer resident in a Member State. -/
def consumer : Customer := { naturalPerson := true, actsForTrade := false }

/-- Art. 2(13): a company buying for its own use. -/
def endUser : Customer := { naturalPerson := false, actsForTrade := true }

/-- Art. 2(13): a company buying for resale is not a customer. -/
def reseller : Customer := { naturalPerson := false, actsForTrade := true, endUseOnly := false }

#guard consumer.isCustomer
#guard endUser.isCustomer
#guard !reseller.isCustomer
#guard cpcCovered consumer
#guard !cpcCovered endUser
#guard injunctionsListed endUser

/-- Art. 1: a cross-border purchase of goods by a consumer in December 2026. -/
def goodsCtx : Context := { customer := consumer, subject := .goods }

/-- Art. 1: the same purchase by a reseller. -/
def resellerCtx : Context := { customer := reseller, subject := .goods }

/-- Art. 1(2): a purely internal sale. -/
def internalCtx : Context := { customer := consumer, subject := .goods, purelyInternal := true }

/-- Art. 11(1): a sale in June 2018, before application. -/
def earlyCtx : Context := { customer := consumer, subject := .goods, date := ⟨2018, 6, 1⟩ }

/-- Art. 1(3): a video-on-demand service (audiovisual, Art. 2(2)(g) of Directive 2006/123/EC). -/
def vodCtx : Context := { customer := consumer, subject := .service .audiovisual }

/-- Art. 1(3): a rail ticket (transport, Art. 2(2)(d) of Directive 2006/123/EC). -/
def railCtx : Context := { customer := consumer, subject := .service .transport }

/-- Art. 1(3): an online betting service (Art. 2(2)(h) of Directive 2006/123/EC). -/
def bettingCtx : Context := { customer := consumer, subject := .service .gambling }

/-- Art. 1: an e-book or music download service (not audiovisual), in scope. -/
def ebookCtx : Context := { customer := consumer, subject := .service .other }

/-- Art. 1: cloud hosting for a business customer, in scope. -/
def cloudCtx : Context := { customer := endUser, subject := .service .businessServices }

/-- Art. 1: a theme park visit (leisure), in scope. -/
def parkCtx : Context := { customer := consumer, subject := .service .tourism }

#guard goodsCtx.inScope
#guard !resellerCtx.inScope
#guard !internalCtx.inScope
#guard !earlyCtx.inScope
#guard !vodCtx.inScope
#guard !railCtx.inScope
#guard !bettingCtx.inScope
#guard !(({ customer := consumer, subject := .service .financial } : Context)).inScope
#guard !(({ customer := consumer, subject := .service .healthcare } : Context)).inScope
#guard ebookCtx.inScope
#guard cloudCtx.inScope
#guard parkCtx.inScope
-- Art. 1(6): compliance alone is not directing activities.
#guard !directsActivities false true
-- Art. 1(7): residual Services Directive test.
#guard residualDifferenceLawful true
#guard !residualDifferenceLawful false

/-! ## Art. 3: online interfaces -/

/-- Art. 3(1): a French electronics shop blocks visitors with a Belgian IP address. -/
def blockBelgians : InterfaceCase :=
  { ctx := goodsCtx, conduct := .blockOrLimit, reason := .residence }

/-- Art. 3(2): automatic redirection to the Belgian version without consent. -/
def redirectNoConsent : InterfaceCase :=
  { ctx := goodsCtx, conduct := .redirect false true, reason := .residence }

/-- Art. 3(2): redirection with explicit consent, the French version one click away. -/
def redirectConsent : InterfaceCase :=
  { ctx := goodsCtx, conduct := .redirect true true, reason := .residence }

/-- Art. 3(2), second subparagraph: redirection with consent, but the French version is hidden. -/
def redirectHidden : InterfaceCase :=
  { ctx := goodsCtx, conduct := .redirect true false, reason := .residence }

/-- Art. 3(3): blocking required by a national ban on a product, explained in French. -/
def legalBlock : InterfaceCase :=
  { ctx := goodsCtx, conduct := .blockOrLimit, reason := .residence, legalRequirement := true,
    explanationGiven := true, explanationInOriginalLanguage := true }

/-- Art. 3(3): the same blocking, explained only in English on a French interface. -/
def legalBlockWrongLanguage : InterfaceCase :=
  { legalBlock with explanationInOriginalLanguage := false }

/-- Art. 1(3): a video-on-demand platform blocks visitors from other Member States. -/
def vodBlock : InterfaceCase := { ctx := vodCtx, conduct := .blockOrLimit, reason := .residence }

/-- Art. 3: an e-book shop blocks foreign visitors; copyright content is not excluded from Art. 3. -/
def ebookBlock : InterfaceCase :=
  { ctx := ebookCtx, conduct := .blockOrLimit, reason := .residence }

#guard blockBelgians.prohibited
#guard !blockBelgians.compliant
#guard redirectNoConsent.prohibited
#guard redirectConsent.compliant
#guard !redirectHidden.prohibited
#guard redirectHidden.originalAccessBreach
#guard legalBlock.compliant
#guard !legalBlockWrongLanguage.prohibited
#guard legalBlockWrongLanguage.explanationBreach
#guard vodBlock.compliant
#guard ebookBlock.prohibited
-- A reason not linked to nationality, residence or establishment is not caught.
#guard ({ blockBelgians with reason := .neutral } : InterfaceCase).compliant

/-! ## Art. 4: access to goods and services -/

/-- Art. 4(1)(a): a Belgian consumer buys a fridge from a German shop that delivers only in
    Germany, collecting it at the German address offered; the shop charges him more. -/
def fridgeSurcharge : AccessCase :=
  { ctx := goodsCtx, situation := .goodsDelivery true false, treatment := .different true,
    reason := .residence }

/-- Art. 4(1)(a) and recital 28: the same consumer insists on delivery to Belgium, which the
    shop does not offer, and is refused. -/
def fridgeDeliveryRefused : AccessCase :=
  { ctx := goodsCtx, situation := .goodsDelivery false false, treatment := .different false,
    reason := .residence }

/-- Art. 4(2): the shop runs a German-only promotion that any customer may use. -/
def fridgePromotion : AccessCase :=
  { fridgeSurcharge with treatment := .openTerritorialOffer }

/-- Art. 4(1)(b): a cloud hosting provider charges Belgian firms a higher price. -/
def cloudPrice : AccessCase :=
  { ctx := cloudCtx, situation := .electronicService false, treatment := .different true,
    reason := .establishment }

/-- Art. 4(4): the same provider is a small enterprise exempt from VAT. -/
def cloudPriceSme : AccessCase := { cloudPrice with vatSmeExempt := true }

/-- Art. 4(4): a VAT-exempt small enterprise selling goods is still caught by point (a). -/
def smeGoods : AccessCase := { fridgeSurcharge with vatSmeExempt := true }

/-- Art. 4(1)(b): an e-book shop refuses to sell to Belgian residents. -/
def ebookRefusal : AccessCase :=
  { ctx := ebookCtx, situation := .electronicService true, treatment := .different false,
    reason := .residence }

/-- Art. 4(1)(c): a theme park charges non-residents a higher entry price. -/
def parkPrice : AccessCase :=
  { ctx := parkCtx, situation := .onSiteService true, treatment := .different true,
    reason := .residence }

/-- Art. 4(5), first subparagraph: a national ban prevents the sale of the product abroad. -/
def bannedProduct : AccessCase := { fridgeSurcharge with lawPreventsSale := true }

/-- Art. 4(5), second subparagraph: a fixed book price law requires a different price. -/
def bookPrice : AccessCase := { fridgeSurcharge with bookPriceLaw := true }

/-- Art. 4(5), second subparagraph: the book price law does not allow a refusal to sell. -/
def bookRefusal : AccessCase := { bookPrice with treatment := .different false }

#guard fridgeSurcharge.breach
#guard !fridgeDeliveryRefused.breach
#guard !fridgePromotion.breach
#guard cloudPrice.breach
#guard !cloudPriceSme.breach
#guard smeGoods.breach
#guard !ebookRefusal.breach
#guard parkPrice.breach
#guard !bannedProduct.breach
#guard !bookPrice.breach
#guard bookRefusal.breach
-- A reseller has no claim under Art. 4.
#guard !({ fridgeSurcharge with ctx := resellerCtx } : AccessCase).breach
-- A payment-location reason does not trigger Art. 4.
#guard !({ fridgeSurcharge with reason := .instrumentIssue } : AccessCase).breach
#guard !mustMeetCustomerStateRules true

/-! ## Art. 5: payment -/

/-- Art. 5(1): the shop refuses a Visa debit card (a brand and category it accepts) because it
    was issued in Poland. -/
def polishCard : PaymentCase :=
  { ctx := goodsCtx, method := .card true, reason := .instrumentIssue, condition := .different }

/-- Art. 5(1): a card of a brand the shop does not accept. -/
def otherBrand : PaymentCase := { polishCard with method := .card false }

/-- Art. 5(1): a SEPA direct debit refused because the account is in Austria. -/
def austrianAccount : PaymentCase :=
  { ctx := goodsCtx, method := .directDebit, reason := .accountLocation, condition := .different }

/-- Art. 5(1): the card was issued outside the Union. -/
def nonUnionCard : PaymentCase := { polishCard with locationInUnion := false }

/-- Art. 5(2): the shop waits for confirmation of the direct debit, for objective credit-risk
    reasons (recital 33). -/
def withholdJustified : PaymentCase :=
  { austrianAccount with condition := .withholdUntilConfirmed true }

/-- Art. 5(2): the same, without objective justification. -/
def withholdUnjustified : PaymentCase :=
  { austrianAccount with condition := .withholdUntilConfirmed false }

/-- Art. 5(3): EUR 1.50 charged on a commercial card with unregulated interchange fees, against a
    direct cost of EUR 2.00. -/
def commercialCardCharge : PaymentCase :=
  { polishCard with condition := .charge 150 200 .unregulatedCard false }

/-- Art. 5(3): the same charge at EUR 2.50, above the direct cost. -/
def commercialCardOvercharge : PaymentCase :=
  { polishCard with condition := .charge 250 200 .unregulatedCard false }

/-- Art. 5(3): the same charge where national law bans charges under Art. 62(5) PSD2. -/
def bannedCharge : PaymentCase :=
  { polishCard with condition := .charge 150 200 .unregulatedCard true }

/-- Art. 5(3): the unregulated-card limb does not cover a direct debit. -/
def debitCharge : PaymentCase :=
  { austrianAccount with condition := .charge 50 100 .unregulatedCard false }

/-- Art. 5(3): a commercial card with a direct cost of EUR 2 and a hypothetical national
    ceiling for this transaction, all amounts in cents. -/
def limitedCharge (amount limit : Nat) : PaymentCase :=
  { commercialCardCharge with condition := .charge amount 200 .unregulatedCard false (some limit) }

/-- Art. 5(3): a merchant tries to justify a fee on an ordinary regulated debit card
    solely because the card payment falls outside Regulation 260/2012. -/
def regulatedCardCharge : PaymentCase :=
  { polishCard with condition := .charge 50 100 .outsideReg260 false }

/-- Art. 5(3): the trader accepts a transfer in Swedish kronor, outside Art. 1(1) of
    Regulation 260/2012. The charge is at the direct-cost ceiling. -/
def kronaTransfer : PaymentCase :=
  { austrianAccount with method := .creditTransfer, condition := .charge 100 100 .outsideReg260 false }

/-- Art. 1(3) and C-28/18, para. 36: Deutsche Bahn refuses SEPA direct debit to payers not resident
    in Germany; transport is excluded, and in 2017 the Regulation did not yet apply. -/
def deutscheBahn : PaymentCase :=
  { ctx := { railCtx with date := ⟨2017, 6, 1⟩ }, method := .directDebit,
    reason := .residence, condition := .different }

#guard polishCard.breach
#guard !otherBrand.breach
#guard austrianAccount.breach
#guard !nonUnionCard.breach
#guard !withholdJustified.breach
#guard withholdUnjustified.breach
#guard !commercialCardCharge.breach
#guard commercialCardOvercharge.breach
#guard bannedCharge.breach
#guard !(limitedCharge 100 100).breach
#guard (limitedCharge 101 100).breach
#guard !(limitedCharge 200 300).breach
#guard (limitedCharge 201 300).breach
#guard (limitedCharge 1 0).breach
#guard regulatedCardCharge.breach
#guard !kronaTransfer.breach
#guard !({ kronaTransfer with method := .directDebit } : PaymentCase).breach
-- Art. 5(1): the loss of the exception does not itself supply a prohibited ground.
#guard !({ regulatedCardCharge with reason := .neutral } : PaymentCase).breach
#guard debitCharge.breach
#guard !deutscheBahn.breach
#guard !({ deutscheBahn with ctx := railCtx } : PaymentCase).breach
-- Copyright content: Art. 5 still applies to an e-book purchase.
#guard ({ polishCard with ctx := ebookCtx } : PaymentCase).breach
-- Art. 5(1)(c): a currency the trader does not accept.
#guard !({ polishCard with currencyAccepted := false } : PaymentCase).breach

/-! ## Art. 6: passive sales -/

/-- Art. 6(2): a 2017 distribution agreement, compliant with Art. 101 TFEU, forbidding the
    distributor to answer unsolicited orders from customers in other Member States. -/
def oldPassive : Provision :=
  { restriction := .passive, requiresBreachOfArts3to5 := true, concluded := ⟨2017, 6, 1⟩,
    competitionCompliant := true }

/-- Art. 6(2): the same clause in an agreement concluded on 2 March 2018. -/
def newPassive : Provision := { oldPassive with concluded := ⟨2018, 3, 2⟩ }

/-- Art. 11(2): an old clause not compliant with Art. 101 TFEU is not grandfathered. -/
def oldNonCompliant : Provision := { oldPassive with competitionCompliant := false }

/-- Art. 6(1): an active sales restriction. -/
def activeClause : Provision := { oldPassive with restriction := .active }

#guard oldPassive.art6Start == ⟨2020, 3, 23⟩
#guard !oldPassive.voidArt6_2 ⟨2020, 3, 22⟩
#guard oldPassive.voidArt6_2 ⟨2020, 3, 23⟩
#guard newPassive.art6Start == ⟨2018, 12, 3⟩
#guard !newPassive.voidArt6_2 ⟨2018, 12, 2⟩
#guard newPassive.voidArt6_2 ⟨2018, 12, 3⟩
#guard oldNonCompliant.voidArt6_2 ⟨2018, 12, 3⟩
#guard !activeClause.voidArt6_2 ⟨2026, 12, 11⟩
#guard !({ oldPassive with requiresBreachOfArts3to5 := false } : Provision).voidArt6_2 ⟨2026, 12, 11⟩

/-! ## Arts. 7 and 8 -/

/-- Arts. 7 and 8: a Member State that has designated both bodies and notified its penalties. -/
def fullMeasures : MemberStateMeasures := ⟨true, true, true, true⟩

#guard fullMeasures.compliant
#guard !({ fullMeasures with assistanceBody := false } : MemberStateMeasures).compliant

end EuLaw.Consumer.GeoBlockingTests
