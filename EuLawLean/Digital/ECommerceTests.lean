import EuLawLean.Digital.ECommerce

/-!
# Tests for Directive 2000/31/EC on electronic commerce

Concrete cases for scope, the internal market clause (Art. 3 and the Annex), Arts. 4 to 11, the
historic liability regime (Arts. 12 to 14) against DSA Arts. 4 to 6, and the final provisions.
Facts are illustrative unless a case number is given.
-/

namespace EuLaw.Digital.ECommerce.Tests

open EuLaw.Time
open EuLaw.Digital.ECommerce

/-! ## Arts. 1 and 2 -/

/-- C-390/18 point 1: a short-term accommodation platform (remunerated, at a distance,
    electronic, on individual request) is an information society service. -/
def accommodationPlatform : ServiceFacts := ⟨true, true, true, true⟩

#guard accommodationPlatform.isISS
-- A service provided with both parties present (for instance in a shop) is not.
#guard !({ accommodationPlatform with atDistance := false } : ServiceFacts).isISS

-- Art. 2(c): an office used for an indefinite period is an establishment; servers alone are not.
#guard (EstablishmentFacts.mk true .fixedEstablishment true).established
#guard !(EstablishmentFacts.mk true .technicalMeansOnly true).established
#guard !(EstablishmentFacts.mk true .fixedEstablishment false).established

-- Art. 2(e): a natural person buying for private purposes is a consumer; a company is not.
#guard isConsumer true false
#guard !isConsumer false false
#guard !isConsumer true true

-- Art. 2(f): a banner advert is a commercial communication; a bare domain name or an
-- independent review is not.
#guard (CommunicationFacts.mk true false false).isCommercial
#guard !(CommunicationFacts.mk true true false).isCommercial
#guard !(CommunicationFacts.mk true false true).isCommercial

-- Art. 2(h): advertising rules are in the coordinated field; product safety of goods is not.
#guard Requirement.qualityOrContent.inCoordinatedField
#guard Requirement.takingUp.inCoordinatedField
#guard !Requirement.goodsAsSuch.inCoordinatedField
#guard !Requirement.deliveryOfGoods.inCoordinatedField

-- Annex: eight fields.
#guard annexFields.length == 8

/-! ## Art. 3 -/

/-- An Austrian content-moderation law for all communication platforms, applied to a platform
    established in Ireland, adopted with prior request and notification (the setting of
    C-376/22): general and abstract, so not against a "given" service. -/
def platformLaw : Measure :=
  { host := .austria, provider := ⟨some .ireland⟩, excluded := none,
    requirement := .behaviour, annexField := none, reason := .publicPolicy,
    necessary := true, givenService := false, prejudiceOrRisk := true, proportionate := true,
    courtProceedings := false, askedHomeState := true, homeStateFailed := true,
    notifiedIntention := true, urgency := false, notifiedAfterwards := false }

#guard platformLaw.art3_2Applies
#guard !platformLaw.allowed

/-- The same, as an individual order against one named platform, after the full Art. 3(4)(b)
    procedure. -/
def platformOrder : Measure := { platformLaw with givenService := true }

#guard platformOrder.allowed

/-- C-390/18 setting: a French restriction on an Irish accommodation platform, not notified,
    outside urgency and court proceedings. -/
def frenchRestriction : Measure :=
  { platformOrder with
    host := .france, notifiedIntention := false, reason := .consumerProtection }

#guard !frenchRestriction.allowed
-- The same measure taken by a court in criminal proceedings needs no prior procedure.
#guard ({ frenchRestriction with courtProceedings := true } : Measure).allowed
-- Ireland acting against its own provider: Art. 3(2) does not apply.
#guard !({ frenchRestriction with host := .ireland } : Measure).art3_2Applies
-- A provider established in no Member State: Art. 3(2) does not apply.
#guard ({ frenchRestriction with provider := ⟨none⟩ } : Measure).allowed
-- Online gambling (Art. 1(5)(d)) is outside the Directive.
#guard ({ frenchRestriction with excluded := some .gambling } : Measure).allowed
-- Rules on the goods themselves are outside the coordinated field.
#guard ({ frenchRestriction with requirement := .goodsAsSuch } : Measure).allowed
-- Annex: rules on unsolicited e-mail permissibility are outside Art. 3(1) and (2).
#guard ({ frenchRestriction with annexField := some .unsolicitedEmailPermissibility } :
  Measure).allowed
-- Urgency with notification afterwards (Art. 3(5)).
#guard ({ frenchRestriction with urgency := true, notifiedAfterwards := true } : Measure).allowed
-- Urgency does not cure a disproportionate measure.
#guard !({ frenchRestriction with
            urgency := true, notifiedAfterwards := true, proportionate := false } :
  Measure).allowed
-- Art. 3(4)(b), first indent: notification without a prior request to Ireland is not enough.
#guard !({ frenchRestriction with notifiedIntention := true, askedHomeState := false } :
  Measure).allowed
-- Art. 3(1): Ireland, not France, controls the Irish platform; not in an Annex field.
#guard art3_1Applies .ireland frenchRestriction.provider none .behaviour none
#guard !art3_1Applies .france frenchRestriction.provider none .behaviour none
#guard !art3_1Applies .ireland frenchRestriction.provider none .behaviour (some .choiceOfLaw)
-- Art. 3(6): the Commission's conclusion.
#guard commissionOutcome false == .askToRefrainOrEnd
#guard commissionOutcome true == .noAction

/-! ## Arts. 4 to 8 -/

#guard !Scheme.specificToISS.permitted
#guard Scheme.general.permitted
#guard Scheme.telecoms.permitted

/-- Art. 5(1): an online shop registered in a trade register, not a regulated profession,
    subject to VAT, giving every item. -/
def shopInfo : GeneralInfo :=
  { name := true, geographicAddress := true, contactDetailsWithEmail := true,
    tradeRegister := some true, supervisoryAuthority := none, professionalDetails := none,
    vatNumber := some true, accessible := true }

#guard shopInfo.compliant
-- Missing the VAT number.
#guard !({ shopInfo with vatNumber := some false } : GeneralInfo).compliant
-- Contact form only, no e-mail address (Art. 5(1)(c)).
#guard !({ shopInfo with contactDetailsWithEmail := false } : GeneralInfo).compliant

-- Art. 5(2): prices without saying whether delivery costs are included.
#guard !pricesCompliant true true false
#guard pricesCompliant true true true
#guard pricesCompliant false false false

/-- Art. 6: a newsletter with a discount code, permitted at home, conditions accessible. -/
def newsletter : CommercialComm := ⟨true, true, true, false, true, true⟩

#guard newsletter.compliant
#guard !({ newsletter with promotionTransparent := false } : CommercialComm).compliant
#guard !({ newsletter with senderIdentifiable := false } : CommercialComm).compliant

-- Art. 7: identifiable unsolicited e-mail, opt-out register consulted, recipient not listed.
#guard (UnsolicitedEmail.mk true true true false).compliant
#guard !(UnsolicitedEmail.mk true true true true).compliant
#guard !(UnsolicitedEmail.mk true false true false).compliant

#guard regulatedProfessionCommPermitted true
#guard !regulatedProfessionCommPermitted false

/-! ## Arts. 9 to 11 -/

#guard ContractCategory.realEstate.mayExclude
#guard !ContractCategory.realEstateRental.mayExclude
#guard ContractCategory.familyOrSuccession.mayExclude
#guard !ContractCategory.other.mayExclude
#guard ContractCategory.publicAuthorityInvolvement.needsFiveYearReport
#guard !ContractCategory.realEstate.needsFiveYearReport

/-- A consumer orders through a web shop's order form. -/
def webOrder : Contract :=
  { consumerParty := true, agreedOtherwise := false, emailOnly := false,
    orderByTechMeans := true }

/-- Two companies ordering through a portal, having agreed to waive Arts. 10 and 11. -/
def b2bPortal : Contract := { webOrder with consumerParty := false, agreedOtherwise := true }

/-- A consumer ordering by individual e-mail exchange. -/
def emailOrder : Contract := { webOrder with emailOnly := true }

#guard webOrder.ackDue && webOrder.correctionMeansDue && webOrder.art10InfoDue
#guard !b2bPortal.ackDue && !b2bPortal.correctionMeansDue && !b2bPortal.art10InfoDue
#guard !emailOrder.ackDue && !emailOrder.correctionMeansDue && !emailOrder.art10InfoDue
-- A consumer's agreement to waive does not count.
#guard ({ webOrder with agreedOtherwise := true } : Contract).ackDue
-- Two companies without an agreement: the duties apply.
#guard ({ webOrder with consumerParty := false } : Contract).ackDue
-- Deemed receipt still applies to the e-mail order; storable terms apply even to the B2B portal.
#guard emailOrder.receiptRuleApplies
#guard b2bPortal.storableTermsDue

/-- Full pre-contractual information. -/
def fullInfo : PreContractInfo := ⟨true, true, true, true, true⟩

#guard compliant webOrder fullInfo true true (some ⟨true, true⟩) true
-- Acknowledgement by post only.
#guard !compliant webOrder fullInfo true true (some ⟨true, false⟩) true
-- No acknowledgement at all.
#guard !compliant webOrder fullInfo true true none true
-- No correction means.
#guard !compliant webOrder fullInfo true true (some ⟨true, true⟩) false
-- The B2B portal with the waiver: only storable terms are required.
#guard compliant b2bPortal ⟨false, false, false, false, false⟩ false true none false
#guard !compliant b2bPortal ⟨false, false, false, false, false⟩ false false none false

/-! ## Liability: Arts. 12 to 14 and DSA Arts. 4 to 6 -/

#guard regimeAt ⟨2024, 2, 16⟩ == .directive
#guard regimeAt ⟨2024, 2, 17⟩ == .dsa
#guard regimeAt ⟨2010, 6, 1⟩ == .directive
#guard dsaArticleFor 14 == some 6
#guard dsaArticleFor 15 == some 8

/-- An internet access provider passing traffic through. -/
def accessProvider : LiabilityFacts :=
  { misleadingMarketplace with
    activity := .mereConduit, transientOnly := true, consumerMisled := false }

#guard exemptOn ⟨2020, 1, 1⟩ accessProvider
#guard exemptOn ⟨2025, 1, 1⟩ accessProvider
#guard !exemptOn ⟨2025, 1, 1⟩ { accessProvider with modifies := true }

/-- A video host notified of an infringing upload that removes it within hours. -/
def videoHost : LiabilityFacts :=
  { misleadingMarketplace with
    actualKnowledge := true, actedExpeditiously := true, consumerMisled := false }

#guard exemptOn ⟨2023, 5, 1⟩ videoHost
#guard exemptOn ⟨2025, 5, 1⟩ videoHost
#guard !exemptOn ⟨2025, 5, 1⟩ { videoHost with actedExpeditiously := false }
#guard !exemptOn ⟨2023, 5, 1⟩ { videoHost with recipientUnderControl := true }
-- The misleading marketplace: exempt before the switch, not after.
#guard exemptOn ⟨2024, 2, 16⟩ misleadingMarketplace
#guard !exemptOn ⟨2024, 2, 17⟩ misleadingMarketplace
-- DSA Art. 6(3) concerns only consumer-law liability: another claim keeps the exemption.
#guard exemptOn ⟨2024, 2, 17⟩ { misleadingMarketplace with consumerLawClaim := false }
#guard art15_2Clause .directive && !art15_2Clause .dsa
#guard goodSamaritanClause .dsa && !goodSamaritanClause .directive

/-! ## Final provisions -/

#guard entryIntoForce == ⟨2000, 7, 17⟩
#guard transposedInTime ⟨2002, 1, 16⟩
#guard !transposedInTime ⟨2002, 1, 17⟩
#guard reportLimit 0 == ⟨2003, 7, 17⟩
#guard reportLimit 1 == ⟨2005, 7, 17⟩
#guard art9ReportIntervalYears == 5

/-- Art. 19 and 20: a Member State without contact points for recipients fails the checklist. -/
example : (Implementation.mk true true true true false true).compliant = false := by decide

end EuLaw.Digital.ECommerce.Tests
