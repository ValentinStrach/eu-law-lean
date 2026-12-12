import EuLawLean.CivilJustice.Mediation

/-!
# Mediation Directive 2008/52: tests

Typical cross-border mediations, with fictitious parties. The domestic case follows the facts
of C-75/16 Menini (Italian consumers against an Italian bank), simplified.
-/

namespace EuLaw.CivilJustice.Mediation.Tests

open EuLaw.CivilJustice.Mediation
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country Person)

-- Dates (Arts. 11 to 13)
#guard inForce == ⟨2008, 6, 13⟩
#guard transposedInTime ⟨2011, 5, 20⟩
#guard !transposedInTime ⟨2011, 5, 21⟩
#guard art10InTime ⟨2010, 11, 21⟩
#guard !art10InTime ⟨2010, 11, 22⟩
#guard reviewDeadline == ⟨2016, 5, 21⟩

-- Member States (Art. 1(3)): Denmark excluded, Ireland bound, third States not
#guard bound .FR && bound .IE && bound .DE
#guard !bound .DK && !bound .CH && !bound .US
#guard !addressee .DK

-- Material scope (Art. 1(2), recital 10)
def contractClaim : Claim := ⟨.civilCommercial, true⟩
def custodyClaim : Claim := ⟨.civilCommercial, false⟩
#guard contractClaim.materialScope
#guard !custodyClaim.materialScope
#guard !(Claim.mk .revenue true).materialScope
#guard !(Claim.mk .customs true).materialScope
#guard !(Claim.mk .administrative true).materialScope
#guard !(Claim.mk .actaIureImperii true).materialScope

-- Fixtures: an Italian bank and Italian consumers (Menini), a German seller
def italianBank : Party := ⟨fun _ => ⟨.legal .IT .IT .IT, []⟩⟩
def italianConsumer : Party := resident .IT
def germanSeller : Party := ⟨fun _ => ⟨.legal .DE .DE .DE, []⟩⟩
def swissBuyer : Party := resident .CH
def danishBuyer : Party := resident .DK
-- A company with its statutory seat in Ireland and its central administration in France
def irishFrenchCo : Party := ⟨fun _ => ⟨.legal .IE .FR .FR, []⟩⟩
-- A French national domiciled in France but habitually resident in Belgium
def frenchInBelgium : Party := ⟨fun _ => ⟨.natural .FR, [.BE]⟩⟩
-- A consumer living in Italy who moves to Austria on 3 March 2026
def mover : Party :=
  ⟨fun d => if d.toDays < (⟨2026, 3, 3⟩ : Date).toDays then ⟨.natural .IT, [.IT]⟩
    else ⟨.natural .AT, [.AT]⟩⟩

-- Purely domestic dispute (C-75/16 Menini): outside scope even if national law extends it
-- (the date of the national obligation is illustrative)
def menini : Dispute :=
  { parties := [italianConsumer, italianBank], claim := contractClaim,
    trigger := .nationalObligation ⟨2016, 1, 28⟩ }
#guard !menini.crossBorder .general
#guard !menini.inScope .general
#guard !menini.inScope .arts7and8

-- Cross-border sale: Italian consumer against German seller, agreement to mediate
def sale : Dispute :=
  { parties := [italianConsumer, germanSeller], claim := contractClaim,
    trigger := .agreement ⟨2026, 3, 2⟩ }
#guard sale.inScope .general
#guard sale.inScope .arts7and8
#guard !({ sale with claim := custodyClaim } : Dispute).inScope .general

-- The test is made at the Art. 2(1) date: the move on 3 March 2026 comes too late
def moverCase : Dispute :=
  { parties := [mover, italianBank], claim := contractClaim, trigger := .agreement ⟨2026, 3, 2⟩ }
#guard !moverCase.crossBorder .general
-- but a court order made after the move is a new relevant date
#guard ({ moverCase with trigger := .courtOrder ⟨2026, 3, 3⟩ } : Dispute).crossBorder .general

-- Third-State and Danish counterparties (Art. 1(3)): not cross-border
#guard !({ sale with parties := [italianConsumer, swissBuyer] } : Dispute).crossBorder .general
#guard !({ sale with parties := [italianConsumer, danishBuyer] } : Dispute).crossBorder .general
-- A third party in another Member State makes a three-party dispute cross-border
#guard ({ sale with parties := [italianConsumer, swissBuyer, germanSeller] } : Dispute).crossBorder .general

-- Several domiciles, domicile and habitual residence in different States
#guard ({ sale with parties := [resident .FR, irishFrenchCo] } : Dispute).crossBorder .general
#guard ({ sale with parties := [resident .FR, frenchInBelgium] } : Dispute).crossBorder .general
#guard !({ sale with parties := [resident .FR, resident .FR] } : Dispute).crossBorder .general

-- Art. 2(2): two French parties, proceedings later brought in Germany
def frenchPair : Dispute :=
  { parties := [resident .FR, resident .FR], claim := contractClaim,
    trigger := .courtOrder ⟨2026, 3, 2⟩, laterProceedings := some .DE }
#guard !frenchPair.inScope .general
#guard frenchPair.inScope .arts7and8
-- not if the later proceedings are in France, in Denmark or in a third State
#guard !({ frenchPair with laterProceedings := some .FR } : Dispute).inScope .arts7and8
#guard !({ frenchPair with laterProceedings := some .DK } : Dispute).inScope .arts7and8
#guard !({ frenchPair with laterProceedings := some .CH } : Dispute).inScope .arts7and8
-- nor if the only relevant date is an invitation under Art. 5 (Art. 2(1)(d))
#guard !({ frenchPair with trigger := .invitation ⟨2026, 3, 2⟩ } : Dispute).inScope .arts7and8

-- Art. 2(2) needs the parties in Member States: not for third-State or Danish parties
#guard !({ frenchPair with parties := [resident .CH, resident .CH] } : Dispute).inScope .arts7and8
#guard !({ frenchPair with parties := [resident .DK, resident .DK] } : Dispute).inScope .arts7and8
#guard !({ frenchPair with parties := [resident .FR, resident .CH] } : Dispute).inScope .arts7and8
#guard !({ frenchPair with parties := [] } : Dispute).inScope .arts7and8

-- UK participation under recital 29 and Withdrawal Agreement Arts. 69(1)(b), 126 and 127.
def ukSale (t : Trigger) : Dispute :=
  { parties := [resident .FR, resident .UK], claim := contractClaim, trigger := t }

-- A post-dispute agreement, court order or court invitation to mediate preserves the case.
-- Dates below are Brussels dates, including the final day of the transition.
#guard (ukSale (.agreement ⟨2020, 12, 15⟩)).inScope .general
#guard (ukSale (.courtOrder ⟨2020, 12, 31⟩)).inScope .arts7and8
#guard (ukSale (.invitation ⟨2020, 12, 31⟩)).inScope .general
#guard !(ukSale (.agreement ⟨2021, 1, 1⟩)).inScope .general
#guard !(ukSale (.courtOrder ⟨2021, 1, 1⟩)).inScope .general
#guard !(ukSale (.invitation ⟨2021, 1, 1⟩)).inScope .general
-- The national obligation alone and an invitation only to receive information do not save it.
#guard !(ukSale (.nationalObligation ⟨2020, 12, 18⟩)).inScope .general
#guard !(ukSale (.informationSession ⟨2020, 12, 18⟩)).inScope .general
-- Before the transition ended the UK participated in the ordinary Directive, including
-- when the triggering event was an obligation under national law alone.
#guard ({ ukSale (.nationalObligation ⟨2020, 12, 18⟩) with
    ukContext := {beforeEnd := true} } : Dispute).inScope .general
-- Another actual event in the same dispute can save a UK case even when domicile is
-- assessed on the date of the national obligation or of a later order.
#guard ({ ukSale (.nationalObligation ⟨2020, 12, 18⟩) with
    ukContext := {otherEvents := [.invitation ⟨2020, 12, 30⟩]} } : Dispute).inScope .general
#guard ({ ukSale (.courtOrder ⟨2021, 1, 2⟩) with
    ukContext := {otherEvents := [.agreement ⟨2020, 12, 15⟩]} } : Dispute).inScope .general
-- Two French parties mediate in 2020, then litigate in a UK court: Articles 7 and 8 only.
def frenchPairUKCourt : Dispute :=
  { frenchPair with trigger := .agreement ⟨2020, 12, 31⟩, laterProceedings := some .UK }
#guard !frenchPairUKCourt.inScope .general
#guard frenchPairUKCourt.inScope .arts7and8
#guard !({ frenchPairUKCourt with trigger := .agreement ⟨2021, 1, 1⟩ } : Dispute).inScope .arts7and8
-- An invitation preserves UK participation but is not one of the dates in Article 2(2).
#guard !({ frenchPairUKCourt with trigger := .invitation ⟨2020, 12, 31⟩ } : Dispute).inScope .arts7and8
-- Saving UK participation does not remove Denmark's opt-out.
#guard !({ ukSale (.agreement ⟨2020, 12, 31⟩) with
    parties := [resident .UK, resident .DK] } : Dispute).inScope .general

-- Mediation (Art. 3)
def privateMediation : Process := ⟨true, 2, true, .thirdPerson, .parties⟩
#guard privateMediation.isMediation
#guard ({ privateMediation with initiation := .orderedByCourt } : Process).isMediation
#guard ({ privateMediation with assistant := .judgeNotResponsible } : Process).isMediation
#guard !({ privateMediation with assistant := .judgeSeised } : Process).isMediation
-- A neutral expert asked only to issue a formal recommendation is not a mediator.
#guard !({ privateMediation with assistant := .otherThirdPerson } : Process).isMediation
#guard !({ privateMediation with numberOfParties := 1 } : Process).isMediation
#guard !({ privateMediation with voluntary := false } : Process).isMediation

-- Quality and information (Arts. 4, 9 and 10)
#guard (Promotion.mk true true true true).art4
#guard !(Promotion.mk true false true true).art4
#guard (Promotion.mk false false false true).art9
#guard commissionPublishes [.FR, .IT] .IT
#guard !commissionPublishes [.FR, .IT] .DE

-- Recourse to mediation (Art. 5)
#guard mayInvite true
#guard !mayInviteToInformation true true false
#guard (NationalRule.mk .compulsoryBefore false).unaffected
#guard !(NationalRule.mk .sanctions true).unaffected

-- Enforceability (Art. 6)
def settlement : EnforceabilityRequest := ⟨true, true, .allParties, false, true⟩
#guard settlement.mustBeMadeEnforceable
#guard ({ settlement with requester := .oneWithConsent } : EnforceabilityRequest).mustBeMadeEnforceable
#guard !({ settlement with requester := .oneWithoutConsent } : EnforceabilityRequest).mustBeMadeEnforceable
#guard !({ settlement with written := false } : EnforceabilityRequest).mustBeMadeEnforceable
#guard !({ settlement with contraryToLaw := true } : EnforceabilityRequest).mustBeMadeEnforceable
#guard !({ settlement with lawProvides := false } : EnforceabilityRequest).mustBeMadeEnforceable
#guard !recognitionGovernedByDirective .authenticInstrument

-- Confidentiality (Art. 7)
def mediatorSummons : EvidenceRequest := ⟨.mediator, .civilCommercial, true, false, false, false⟩
#guard mediatorSummons.isProtected
#guard ({ mediatorSummons with witness := .administrator } : EvidenceRequest).isProtected
#guard ({ mediatorSummons with proceedings := .arbitration } : EvidenceRequest).isProtected
#guard !({ mediatorSummons with witness := .party } : EvidenceRequest).isProtected
#guard !({ mediatorSummons with proceedings := .other } : EvidenceRequest).isProtected
#guard !({ mediatorSummons with partiesAgree := true } : EvidenceRequest).isProtected
#guard !({ mediatorSummons with publicPolicy := true } : EvidenceRequest).isProtected
#guard !({ mediatorSummons with toEnforceAgreement := true } : EvidenceRequest).isProtected
-- a national rule protecting nobody does not comply; protecting everybody does (Art. 7(2))
#guard !art7CompliantOn (fun _ => false) [mediatorSummons]
#guard art7CompliantOn (fun _ => true) [mediatorSummons, { mediatorSummons with witness := .party }]

-- Limitation periods (Art. 8): mediation from 1 to 31 March 2026, period expiring 10 March
def march : MediationPeriod := ⟨⟨2026, 3, 1⟩, ⟨2026, 3, 31⟩⟩
def expiry : Date := ⟨2026, 3, 10⟩
#guard expiresDuring expiry march
#guard !expiresDuring ⟨2026, 4, 1⟩ march
-- suspension: 10 days left on 1 March (1 to 10 March), so the last day is 10 April
#guard effectiveExpiryDate .suspension expiry march == ⟨2026, 4, 10⟩
-- interruption with a new one-year period from the end of the mediation
#guard effectiveExpiryDate (.interruption 365) expiry march == ⟨2027, 3, 31⟩
-- grace period of 30 days after the end
#guard effectiveExpiryDate (.gracePeriod 30) expiry march == ⟨2026, 4, 30⟩
-- no effect: barred on 1 April; suspension: not barred
#guard barred .noEffect false expiry march ⟨2026, 4, 1⟩
#guard !barred .suspension false expiry march ⟨2026, 4, 1⟩
#guard barred .suspension false expiry march ⟨2026, 4, 11⟩
-- Art. 8(2): a period under an international agreement keeps its own expiry
#guard barred .suspension true expiry march ⟨2026, 4, 1⟩
-- a period expiring after the mediation is unaffected by a grace period
#guard effectiveExpiryDate (.gracePeriod 30) ⟨2026, 6, 1⟩ march == ⟨2026, 6, 1⟩

end EuLaw.CivilJustice.Mediation.Tests
