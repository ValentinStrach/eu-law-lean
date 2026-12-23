import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 816/2006

Regulation (EC) No 816/2006 of the European Parliament and of the Council of 17 May 2006 on
compulsory licensing of patents relating to the manufacture of pharmaceutical products for export
to countries with public health problems, OJ L 157, 9.6.2006, p. 1,
ELI <http://data.europa.eu/eli/reg/2006/816/oj>. Consolidated version used:
02006R0816-20260119, which incorporates Regulation (EU) 2025/2645 of 16 December 2025
(OJ L, 2025/2645, 30.12.2025), inserting Articles 18a, 18b and 18c. Adopted 17 May 2006,
published 9 June 2006, in force 29 June 2006 (Art. 20).

## What is modelled, article by article

* Art. 1: scope, the grant obligation for conforming applications (Art. 1(2), with Art. 11).
* Art. 2: the four definitions: pharmaceutical product, rights-holder, importing country,
  competent authority.
* Art. 3: the competent authority under national patent law unless the Member State determines
  otherwise, notification to the Commission, publication in the Official Journal.
* Art. 4: the three routes to eligibility for importing countries, the USD 745 GNP per capita
  boundary, and the WTO opt-out declaration.
* Art. 5: the special provisions for non-WTO importing countries, including termination for
  failure to honour the Art. 5(b) obligations.
* Art. 6: the application and its six required elements (Art. 6(3)(a) to (f)), the multi-country
  disclosure duty (Art. 6(2)) and the proportionality of formal requirements (Art. 6(4)).
* Art. 7: notification of the rights-holder without delay and the opportunity to comment before
  the grant.
* Art. 8: verification of the importing countries' notifications and of the quantity cap.
* Art. 9: prior negotiation over at least 30 days before submitting the application, and the
  Art. 9(2) waiver for national emergency, extreme urgency and public non-commercial use
  (Art. 31(b) TRIPS).
* Art. 10: the licence conditions: non-exclusive and non-assignable (Art. 10(1)), quantity cap
  (Art. 10(2)), duration (Art. 10(3)), export-only scope (Art. 10(4)), labelling (Art. 10(5)),
  website publication (Art. 10(6)), import licence in the importing country (Art. 10(7)), books
  and records (Art. 10(8)), the 4 % remuneration cap of Art. 10(9)(a), and Art. 10(9)(b) and 10(10).
* Art. 11: refusal of non-conforming applications, after an opportunity to rectify and be heard.
* Art. 12: notification of the grant to the Council for TRIPS with the six details (a) to (f).
* Art. 13: prohibition of importation into the Community, with the re-export exception of
  Art. 13(2).
* Art. 14: customs suspension or detention capped at 10 working days, extendable by at most 10
  more, release on expiry, seizure on confirmed violation, expenses, and information of the
  Commission.
* Art. 15: the personal luggage exception.
* Art. 16: termination and review (Art. 16(1) to (3)), and the simplified and accelerated
  modification procedure with the 25 % additional-quantity threshold of Art. 16(4).
* Art. 17: appeals to the national body and the suspensory effect.
* Art. 18: the scientific opinion procedures and the data-protection waiver for generics.
* Art. 18a: the Union compulsory licence inserted by Regulation (EU) 2025/2645, its trigger, its
  application, its Art. 10 conditions and the implementing acts of Art. 18a(4).
* Art. 18b: the Compulsory Licensing Committee and the references into Regulation (EU)
  No 182/2011, including the no-opinion rule.
* Art. 18c: non-applicability to the United Kingdom in respect of Northern Ireland.
* Art. 19: the review report three years after entry into force and every three years
  thereafter, with the four review topics.
* Art. 20: entry into force on the 20th day following publication, computed to 29 June 2006.

Amounts are in cents, rates in basis points (4 % = 400 bp, 25 % = 2500 bp), periods in days or
working days under Regulation (EEC, Euratom) No 1182/71.
-/

namespace EuLaw.IP.PharmaCompulsoryLicensing

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 2(1): the kinds of pharmaceutical product: medicinal products as defined in Art. 1(2) of
    Directive 2001/83/EC, active ingredients, and diagnostic kits ex vivo. -/
inductive ProductKind where
  | medicinalProduct
  | activeIngredient
  | diagnosticKitExVivo
  deriving DecidableEq, Repr

/-- Art. 2(1): a pharmaceutical product, identified by its non-proprietary name (Art. 6(3)(b)). -/
structure PharmaProduct where
  kind : ProductKind
  nonProprietaryName : String
  deriving DecidableEq, Repr

/-- Art. 2(2): the holder of any patent or supplementary protection certificate in relation to
    which a compulsory licence has been applied for. -/
structure RightsHolder where
  holdsPatentOrSPC : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the competent authority of Art. 2(4) is the national authority having competence
    to grant compulsory licences under national patent law, unless the Member State determines
    otherwise. -/
def defaultCompetentAuthority (nationalPatentLawCompetence determinedOtherwise : Bool) : Bool :=
  nationalPatentLawCompetence && !determinedOtherwise

/-- Art. 3(2) and (3): the Member State notifies the Commission of the designated competent
    authority, and the notification is published in the Official Journal of the European Union. -/
def authorityNotificationPublished (notifiedCommission publishedInOJ : Bool) : Bool :=
  notifiedCommission && publishedInOJ

/-! ## Eligible importing countries (Art. 4) -/

/-- Art. 4(c): the gross national product per capita threshold of USD 745, in US dollar cents. -/
def gnpThresholdCents : Nat := 745 * 100

/-- An importing country with the facts that decide eligibility under Art. 4. -/
structure Country where
  /-- Art. 4(a): appears as a least-developed country in the United Nations list. -/
  isLDC : Bool
  /-- Membership of the WTO. -/
  isWTOMember : Bool
  /-- Art. 4(b): notification to the Council for TRIPs of the intention to use the system as an
      importer, in whole or in a limited way. -/
  notifiedTRIPs : Bool
  /-- Art. 4(c): listed in the OECD Development Assistance Committee's list of low-income
      countries. -/
  isOECDLowIncome : Bool
  /-- Art. 4(c): gross national product per capita, in US dollar cents. -/
  gnpPerCapitaCents : Nat
  /-- Art. 4(c): notification to the Commission of the intention to use the system as an
      importer. -/
  notifiedCommission : Bool
  /-- Art. 4 second paragraph: a declaration to the WTO that the member will not use the system
      as an importing WTO member. -/
  declaredNoImportUse : Bool
  deriving BEq, DecidableEq, Repr

/-- Art. 4: the three routes to eligibility, minus the WTO opt-out of the second paragraph. -/
def eligibleImportingCountry (c : Country) : Bool :=
  let routeA := c.isLDC
  let routeB := c.isWTOMember && !c.isLDC && c.notifiedTRIPs
  let routeC := !c.isWTOMember && c.isOECDLowIncome &&
    c.gnpPerCapitaCents < gnpThresholdCents && c.notifiedCommission
  (routeA || routeB || routeC) && !(c.isWTOMember && c.declaredNoImportUse)

/-- Art. 4(a): any least-developed country on the UN list is eligible, unless it is a WTO member
    that declared it will not use the system. -/
theorem ldc_eligible (c : Country) (h1 : c.isLDC = true) (h2 : c.declaredNoImportUse = false) :
    eligibleImportingCountry c = true := by
  simp [eligibleImportingCountry, h1, h2]

/-- Art. 4 second paragraph: a WTO member that declared it will not use the system as an
    importing WTO member is not eligible, whatever else it has done. -/
theorem wtoOptOut_not_eligible (c : Country) (h1 : c.isWTOMember = true)
    (h2 : c.declaredNoImportUse = true) : eligibleImportingCountry c = false := by
  simp [eligibleImportingCountry, h1, h2]

/-- Art. 4(c): the GNP per capita threshold is strict: a non-WTO low-income country at exactly
    USD 745 per capita does not qualify. -/
theorem gnp_boundary_excluded (c : Country) (h0 : c.isLDC = false) (h1 : c.isWTOMember = false)
    (h2 : c.notifiedTRIPs = false) (h3 : c.isOECDLowIncome = true)
    (h4 : c.notifiedCommission = true) (h5 : c.declaredNoImportUse = false)
    (h6 : c.gnpPerCapitaCents = gnpThresholdCents) : eligibleImportingCountry c = false := by
  have hg : gnpThresholdCents = 74500 := rfl
  simp only [eligibleImportingCountry]
  rw [h0, h1, h2, h3, h4, h5, h6, hg]
  decide

/-- Art. 4(c): one cent below the threshold qualifies (with the other route (c) facts present). -/
theorem gnp_boundary_included (c : Country) (h0 : c.isLDC = false) (h1 : c.isWTOMember = false)
    (h2 : c.notifiedTRIPs = false) (h3 : c.isOECDLowIncome = true)
    (h4 : c.notifiedCommission = true) (h5 : c.declaredNoImportUse = false)
    (h6 : c.gnpPerCapitaCents + 1 = gnpThresholdCents) : eligibleImportingCountry c = true := by
  have hg : gnpThresholdCents = 74500 := rfl
  have h7 : c.gnpPerCapitaCents = 74499 := by omega
  simp only [eligibleImportingCountry]
  rw [h0, h1, h2, h3, h4, h5, h7]
  decide

/-! ## Non-WTO importing countries (Art. 5) -/

/-- Art. 5(b): the non-WTO importing country states in its Art. 8(1) notification that it will use
    the system to address public health problems and not as an instrument to pursue industrial or
    commercial policy objectives, and that it will adopt the measures of paragraph 4 of the
    Decision. -/
def nonWTODeclarationOk (healthPurpose pursuesIndustrialOrCommercial decisionPara4Measures :
    Bool) : Bool :=
  healthPurpose && !pursuesIndustrialOrCommercial && decisionPara4Measures

/-- Art. 5(c): the competent authority may terminate a licence granted to a non-WTO importing
    country (at the rights-holder's request or on its own initiative) if the country failed its
    Art. 5(b) obligations, after taking into account the views of the Art. 6(3)(f) bodies. -/
def mayTerminateForBreach (obligationsFailed viewsOfArt63fBodiesConsidered : Bool) : Bool :=
  obligationsFailed && viewsOfArt63fBodiesConsidered

/-- Art. 5(c): termination for breach requires that the views of the Art. 6(3)(f) bodies were
    taken into account. -/
theorem termination_considers_views (b v : Bool) (h : mayTerminateForBreach b v = true) :
    v = true := by
  simp only [mayTerminateForBreach, Bool.and_eq_true] at h
  exact h.2

/-! ## Application, rights of the rights-holder, verification and prior negotiation
(Arts. 6 to 9) -/

/-- An application for a compulsory licence under Art. 6. -/
structure Application where
  /-- Art. 6(3)(a): name and contact details of the applicant and of any agent or representative. -/
  applicantDetails : Bool
  /-- Art. 6(3)(b): non-proprietary name of the product or products. -/
  productNames : Bool
  /-- Art. 6(3)(c): amount of pharmaceutical product the applicant seeks to produce. -/
  amount : Nat
  /-- Art. 6(3)(d): importing country or countries. -/
  importingCountries : List Country
  /-- Art. 6(3)(e) and Art. 9: evidence of prior negotiation with the rights-holder. -/
  priorNegotiationEvidence : Bool
  /-- Art. 6(3)(f): evidence of a specific request from an authorised representative of the
      importing country, an authorised NGO, or a UN body or international health organisation. -/
  specificRequest : Bool
  /-- Art. 6(2): where applications are submitted in more than one country for the same product,
      that fact, with details of quantities and importing countries, is indicated. -/
  multiCountryDisclosed : Bool
  /-- Art. 9(2): whether a waiver ground applies. -/
  waiver : Bool
  /-- Art. 8(2): the quantity verification passed. -/
  quantityOk : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3)(a) to (f), Art. 8(2) and Art. 9: the core application elements independent of the
    Art. 6(2) multi-country disclosure duty. -/
def Application.coreComplete (a : Application) : Bool :=
  a.applicantDetails && a.productNames && a.specificRequest &&
    a.quantityOk && !a.importingCountries.isEmpty && (a.waiver || a.priorNegotiationEvidence)

/-- Art. 6(3)(a) to (f), Art. 6(2) and Art. 9: a national application is complete when it sets
    out all required elements, fulfils the Art. 6(2) multi-country disclosure duty, cites at
    least one importing country, passes the Art. 8(2) quantity check, and either has
    prior-negotiation evidence or an Art. 9(2) waiver. -/
def Application.complete (a : Application) : Bool :=
  a.coreComplete && a.multiCountryDisclosed

/-- Art. 6(4): purely formal or administrative requirements must not render the procedure more
    burdensome than the procedure for other compulsory licences under national law. -/
def formalRequirementsProportionate (noUnnecessaryCosts notMoreBurdensome : Bool) : Bool :=
  noUnnecessaryCosts && notMoreBurdensome

/-- Art. 7: the competent authority notifies the rights-holder without delay and, before the
    grant, gives the rights-holder an opportunity to comment and to provide relevant information. -/
def rightsHolderHeard (notifiedWithoutDelay opportunityToComment : Bool) : Bool :=
  notifiedWithoutDelay && opportunityToComment

/-- Art. 8(2) first clause: the quantity cited in the application does not exceed the quantity
    notified to the WTO (WTO member) or to the Commission (non-WTO country). -/
def quantityWithinNotified (requested notified : Nat) : Bool := requested ≤ notified

/-- Art. 8(2) second clause and Art. 10(2), strict reading stated as an assumption: taking into
    account other compulsory licences granted elsewhere, the total amount authorised for an
    importing country does not significantly exceed the notified amount, modelled as
    total ≤ notified. -/
def totalWithinNotified (total notified : Nat) : Bool := total ≤ notified

/-- Art. 8(2) and Art. 10(2): with no other licences granted elsewhere, the total authorised is
    the requested amount, so the aggregate cap reduces to the per-application bound. -/
theorem total_eq_requested (requested otherLicences notified : Nat) (h : otherLicences = 0) :
    totalWithinNotified (requested + otherLicences) notified =
      quantityWithinNotified requested notified := by
  simp [totalWithinNotified, quantityWithinNotified, h]

/-- Art. 9(1): the prior-negotiation period, in days, before submitting the application. -/
def negotiationPeriodDays : Nat := 30

/-- Art. 9(1): the applicant made efforts to obtain authorisation from the rights-holder and those
    efforts were not successful over a period of at least 30 days before submitting the application
    (implementing Art. 31(b) TRIPS). `effortDay` is the day the efforts began. -/
def negotiationEvidenceOk (applicationDay effortDay : Nat) (unsuccessful : Bool) : Bool :=
  (effortDay + negotiationPeriodDays ≤ applicationDay) && unsuccessful

/-- Art. 9(1): efforts started fewer than 30 days before submitting the application do not satisfy
    the prior-negotiation requirement. -/
theorem negotiation_too_short_refused (applicationDay effortDay : Nat) (unsuccessful : Bool)
    (h : effortDay + negotiationPeriodDays > applicationDay) :
    negotiationEvidenceOk applicationDay effortDay unsuccessful = false := by
  simp only [negotiationEvidenceOk, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

/-- Art. 9(2): the waiver grounds: national emergency, other circumstances of extreme urgency, or
    public non-commercial use under Art. 31(b) of the TRIPS Agreement. -/
inductive WaiverGround where
  | nationalEmergency
  | extremeUrgency
  | publicNonCommercialUse
  deriving DecidableEq, Repr

/-- Art. 9(2): where a waiver ground applies, the Art. 9(1) requirement does not apply. -/
def waiverApplies (g : Option WaiverGround) : Bool := g.isSome

/-- Art. 9: evidence of prior negotiation is required exactly when no Art. 9(2) waiver applies. -/
def negotiationEvidenceRequired (waiver : Option WaiverGround) : Bool := !waiverApplies waiver

/-- Art. 9(2): every waiver ground removes the negotiation requirement. -/
theorem waiver_removes_requirement (g : WaiverGround) :
    negotiationEvidenceRequired (some g) = false := by
  simp [negotiationEvidenceRequired, waiverApplies]

/-- Art. 9(1): without a waiver the negotiation requirement stands. -/
theorem no_waiver_keeps_requirement : negotiationEvidenceRequired none = true := by
  simp [negotiationEvidenceRequired, waiverApplies]

/-! ## Compulsory licence conditions (Art. 10) -/

/-- The specific licence conditions of Art. 10(1) to (9). -/
structure LicenceTerms where
  /-- Art. 10(1): the licence is non-exclusive. -/
  nonExclusive : Bool
  /-- Art. 10(1): the licence is non-assignable, except with that part of the enterprise or
      goodwill which enjoys the licence. -/
  nonAssignable : Bool
  /-- Art. 10(2): the amount manufactured does not exceed what is necessary to meet the needs of
      the importing country or countries, taking into account other licences granted elsewhere. -/
  quantityCap : Bool
  /-- Art. 10(3): the duration of the licence is indicated. -/
  durationIndicated : Bool
  /-- Art. 10(4): the licence is strictly limited to the acts necessary for manufacture for export
      and distribution in the cited countries. -/
  exportOnly : Bool
  /-- Art. 10(5): the products are clearly identified through specific labelling or marking. -/
  labelled : Bool
  /-- Art. 10(6): quantities, importing countries and distinguishing features are posted on a
      website before shipment, and the address is communicated to the competent authority. -/
  websitePosted : Bool
  /-- Art. 10(7): where the product is patented in an importing country, export only happens if
      that country issued a compulsory licence for import, sale and/or distribution. -/
  importLicenceRequired : Bool
  /-- Art. 10(8): the competent authority may access the licensee's books and records to check
      compliance, in particular the final destination of the products. -/
  booksAndRecords : Bool
  /-- Art. 10(9): adequate remuneration is paid to the rights-holder. -/
  remuneration : Bool
  deriving DecidableEq, Repr

/-- The ten specific conditions of Art. 10(1) to (9), as a list. -/
def LicenceTerms.conditionList (t : LicenceTerms) : List Bool :=
  [t.nonExclusive, t.nonAssignable, t.quantityCap, t.durationIndicated, t.exportOnly,
    t.labelled, t.websitePosted, t.importLicenceRequired, t.booksAndRecords, t.remuneration]

/-- Art. 10(1) to (9): all the specific conditions of the licence are fulfilled. -/
def LicenceTerms.conditionsFulfilled (t : LicenceTerms) : Bool :=
  t.conditionList.all fun b => b

/-- Art. 10(1) to (9): when the conditions are fulfilled, each listed condition holds. -/
theorem condition_of_fulfilled (t : LicenceTerms) (h : t.conditionsFulfilled = true) {b : Bool}
    (hb : b ∈ t.conditionList) : b = true := by
  simp only [LicenceTerms.conditionsFulfilled, List.all_eq_true] at h
  exact h b hb

/-- Art. 10(5): the labelling condition is necessary for the licence conditions to be fulfilled. -/
theorem labelled_required (t : LicenceTerms) (h : t.conditionsFulfilled = true) :
    t.labelled = true :=
  condition_of_fulfilled t h (by simp [LicenceTerms.conditionList])

/-- Art. 10(5): the packaging and any associated literature bear an indication that the product is
    subject to a compulsory licence under this Regulation, giving the name of the competent
    authority and any identifying reference number, and specifying clearly that the product is
    exclusively for export to and distribution in the importing country or countries; the
    distinguishing features (special packaging and/or colouring or shaping, where feasible and
    without significant price impact) are made available to customs. -/
structure Labelling where
  compulsoryLicenceIndication : Bool
  authorityNameAndReference : Bool
  exclusiveExportStatement : Bool
  distinguishingFeaturesToCustoms : Bool
  deriving DecidableEq, Repr

/-- Art. 10(5): the labelling is complete when all four particulars are present. -/
def Labelling.complete (l : Labelling) : Bool :=
  l.compulsoryLicenceIndication && l.authorityNameAndReference && l.exclusiveExportStatement &&
    l.distinguishingFeaturesToCustoms

/-- Art. 10(6): before shipment the licensee posts on a website the quantities supplied and the
    importing countries (Art. 10(6)(a)) and the distinguishing features of the products
    (Art. 10(6)(b)); the website address is communicated to the competent authority. -/
structure WebsitePosting where
  quantitiesAndCountries : Bool
  distinguishingFeatures : Bool
  addressCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 10(6): the posting is complete when both items are posted and the address communicated. -/
def WebsitePosting.complete (w : WebsitePosting) : Bool :=
  w.quantitiesAndCountries && w.distinguishingFeatures && w.addressCommunicated

/-- Art. 10(9)(a): in the Art. 9(2) cases the remuneration is a maximum of 4 % of the total price
    to be paid by the importing country or on its behalf, in basis points. -/
def remunerationCapBp : Nat := 400

/-- Art. 10(9)(a): a remuneration (in cents) within the 4 % cap of a total price (in cents). -/
def withinRemunerationCap (remunerationCents totalPriceCents : Nat) : Bool :=
  remunerationCents * 10000 ≤ remunerationCapBp * totalPriceCents

/-- Art. 10(9)(a): the 4 % cap is equivalent to 25 * remuneration ≤ total price. -/
theorem cap_iff_quarter (r p : Nat) :
    withinRemunerationCap r p = true ↔ 25 * r ≤ p := by
  simp only [withinRemunerationCap]
  rw [decide_eq_true_eq]
  simp only [remunerationCapBp]
  constructor <;> intro h <;> omega

/-- Art. 10(9)(a): the remuneration never exceeds the total price. -/
theorem cap_le_price (r p : Nat) (h : withinRemunerationCap r p = true) : r ≤ p := by
  have hq := (cap_iff_quarter r p).mp h
  omega

/-- Art. 10(9)(b): in all other cases the remuneration is determined taking into account the
    economic value of the authorised use to the importing country or countries, as well as
    humanitarian or non-commercial circumstances; no fixed cap applies. -/
def remunerationArt10_9b (economicValueConsidered humanitarianConsidered : Bool) : Bool :=
  economicValueConsidered && humanitarianConsidered

/-- Art. 10(10): the licence conditions are without prejudice to the method of distribution in the
    importing country, commercial or non-commercial, including completely without charge. -/
def distributionMethodFree : Bool := true

/-! ## Refusal of the application (Art. 11) -/

/-- Art. 11: the competent authority shall refuse an application if any condition of Arts. 6 to 9
    is not met or the application lacks the elements needed to grant the licence under Art. 10. -/
def shallRefuse (a : Application) : Bool := !a.complete

/-- Art. 11: before refusing, the competent authority gives the applicant an opportunity to
    rectify the situation and to be heard. -/
def rectifyAndHearBeforeRefusal : Bool := true

/-- Art. 1(2) and Art. 11: a compulsory licence is granted exactly to an applicant whose
    application is complete (Arts. 6 to 9); otherwise the application is refused, after an
    opportunity to rectify and to be heard. -/
theorem grant_iff_complete (a : Application) :
    (!shallRefuse a) = true ↔ a.complete = true := by
  simp [shallRefuse]

/-! ## Notification to the Council for TRIPS (Art. 12) -/

/-- Art. 12: the notification of a granted licence to the Council for TRIPS, through the
    intermediary of the Commission, with the details of points (a) to (f). -/
structure TRIPSNotification where
  /-- Art. 12(a): the name and address of the licensee. -/
  licenseeNameAddress : Bool
  /-- Art. 12(b): the product or products concerned. -/
  products : Bool
  /-- Art. 12(c): the quantity to be supplied. -/
  quantity : Bool
  /-- Art. 12(d): the country or countries of export. -/
  exportCountries : Bool
  /-- Art. 12(e): the duration of the licence. -/
  duration : Bool
  /-- Art. 12(f): the address of the Art. 10(6) website. -/
  websiteAddress : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the notification is complete exactly when all six details are provided. -/
def TRIPSNotification.complete (n : TRIPSNotification) : Bool :=
  n.licenseeNameAddress && n.products && n.quantity && n.exportCountries && n.duration &&
    n.websiteAddress

/-- Art. 12: six details are required. -/
theorem notification_six_details (n : TRIPSNotification) (h : n.complete = true) :
    n.licenseeNameAddress = true ∧ n.products = true ∧ n.quantity = true ∧
    n.exportCountries = true ∧ n.duration = true ∧ n.websiteAddress = true := by
  simp only [TRIPSNotification.complete, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-! ## Prohibition of importation, customs action and the luggage exception (Arts. 13 to 15) -/

/-- Art. 13(1): the customs procedures for which import of products manufactured under a
    compulsory licence granted under the Decision and/or this Regulation is prohibited. -/
inductive ImportProcedure where
  | releaseForFreeCirculation
  | reExport
  | suspensiveProcedure
  | freeZoneOrFreeWarehouse
  deriving DecidableEq, Repr

/-- Art. 13(1): import into the Community is prohibited for all four procedures. -/
def importProhibited (_p : ImportProcedure) : Bool := true

/-- Art. 13(1): the prohibition covers every procedure. -/
theorem importProhibited_all (p : ImportProcedure) : importProhibited p = true := by
  cases p <;> rfl

/-- Membership test for the importing countries cited in the application (Art. 13(2)). -/
def citesCountry (c : Country) (cs : List Country) : Bool := cs.any (fun c' => c' == c)

/-- Art. 13(2): re-export, transit, customs warehouse, free zone or free warehouse are allowed
    only for re-export to the importing country cited in the application and identified in the
    packaging and documentation. -/
def reExportAllowed (destination : Country) (cited : List Country) : Bool :=
  citesCountry destination cited

/-- Art. 14(1): the initial suspension or detention lasts at most 10 working days. -/
def initialDetentionEnd (hol : List Date) (detentionDay : Date) : Nat :=
  workingDaysPeriodEnd hol detentionDay 10

/-- Art. 14(1): in special circumstances the period may be extended by a maximum of 10 further
    working days, so 20 working days in total. -/
def maxDetentionEnd (hol : List Date) (detentionDay : Date) : Nat :=
  workingDaysPeriodEnd hol detentionDay 20

private theorem nthWorkingDayAfter_mono_d (hol : List Date) (n : Nat) {d e : Nat} (h : d ≤ e) :
    nthWorkingDayAfter hol n d ≤ nthWorkingDayAfter hol n e := by
  induction n generalizing d e with
  | zero => exact h
  | succ k ih =>
    simp only [nthWorkingDayAfter]
    exact ih (nextWorkingDay_mono hol (Nat.add_le_add_right h 1))

private theorem nthWorkingDayAfter_mono_n (hol : List Date) (a b d : Nat) (h : a ≤ b) :
    nthWorkingDayAfter hol a d ≤ nthWorkingDayAfter hol b d := by
  revert d h
  induction b with
  | zero =>
    intro d h
    have ha : a = 0 := by omega
    subst ha
    exact Nat.le_refl _
  | succ b ih =>
    intro d h
    by_cases hab : a ≤ b
    · simp only [nthWorkingDayAfter]
      exact Nat.le_trans
        (nthWorkingDayAfter_mono_d hol a
          (Nat.le_trans (le_nextWorkingDay hol d) (nextWorkingDay_mono hol (Nat.le_succ d))))
        (ih (nextWorkingDay hol (d + 1)) hab)
    · have ha : a = b + 1 := by omega
      subst ha
      exact Nat.le_refl _

/-- Art. 14(1): the extension never shortens the initial 10-working-day period. -/
theorem initial_le_maxDetention (hol : List Date) (d : Date) :
    initialDetentionEnd hol d ≤ maxDetentionEnd hol d := by
  simp only [initialDetentionEnd, maxDetentionEnd, workingDaysPeriodEnd]
  exact nthWorkingDayAfter_mono_n hol 10 20 d.toDays (by omega)

/-- Art. 14(1): the maximum detention spans at least 20 calendar days after the detention day. -/
theorem maxDetention_lower (hol : List Date) (d : Date) :
    d.toDays + 20 ≤ maxDetentionEnd hol d := by
  simp only [maxDetentionEnd, workingDaysPeriodEnd]
  exact le_nthWorkingDayAfter hol 20 d.toDays

/-- Art. 14(1) with Art. 3(3) of Regulation 1182/71: the maximum detention ends on a working day. -/
theorem maxDetention_isWorking (hol : List Date) (d : Date) :
    isWorkingDay hol (maxDetentionEnd hol d) = true :=
  workingDaysPeriodEnd_isWorking hol d 20 (by decide)

/-- Art. 14(1): upon expiry of the (possibly extended) period the products are released, provided
    all customs formalities have been complied with. -/
def releasedAfterExpiry (formalitiesComplied : Bool) : Bool := formalitiesComplied

/-- Art. 14(2): the competent authority, the rights-holder and the manufacturer or exporter are
    informed without delay, and the importer may supply information. -/
def partiesInformedWithoutDelay (authority rightsHolder manufacturer importerInformed : Bool) :
    Bool :=
  authority && rightsHolder && manufacturer && importerInformed

/-- Art. 14(3) and (6): confirmed violations lead to seizure and disposal under national law, and
    the competent authority informs the Commission of seizure or destruction decisions. -/
def seizureReportedToCommission (seized disposed commissionInformed : Bool) : Bool :=
  seized && disposed && commissionInformed

/-- Art. 14(4): the procedure is carried out at the expense of the importer. -/
def expensesOnImporter : Bool := true

/-- Art. 14(5): products found not to violate the Art. 13(1) prohibition are released to the
    consignee once all customs formalities are complied with. -/
def releasedIfNoViolation (violationConfirmed formalitiesComplied : Bool) : Bool :=
  !violationConfirmed && formalitiesComplied

/-- Art. 15: Arts. 13 and 14 do not apply to goods of a non-commercial nature contained in
    travellers' personal luggage for personal use within the limits of the customs duty relief. -/
def luggageException (nonCommercial personalUse withinDutyRelief : Bool) : Bool :=
  nonCommercial && personalUse && withinDutyRelief

/-! ## Termination, review and modification of the licence (Art. 16) -/

/-- Art. 16(1): a licence may be terminated by the competent authority or an Art. 17 body if the
    licence conditions are not respected, subject to adequate protection of the licensee's
    legitimate interests. -/
def mayTerminate (conditionsRespected legitimateInterestsProtected : Bool) : Bool :=
  !conditionsRespected && legitimateInterestsProtected

/-- Art. 16(1): the competent authority reviews, upon reasoned request by the rights-holder or the
    licensee, whether the licence conditions have been respected. -/
def reviewOnReasonedRequest (reasonedRequest made : Bool) : Bool := reasonedRequest && made

/-- Art. 16(2): termination is notified to the Council for TRIPS through the Commission. -/
def terminationNotified (notifiedTRIPSviaCommission : Bool) : Bool := notifiedTRIPSviaCommission

/-- Art. 16(3): after termination the licensee is given a reasonable period to redirect the
    products at his expense to countries in need under Art. 4, or to dispose of them as
    prescribed in consultation with the rights-holder. -/
def redirectOrDispose (reasonablePeriod redirectAtOwnExpense : Bool) : Bool :=
  reasonablePeriod && redirectAtOwnExpense

/-- Art. 16(4): the additional-quantity threshold in basis points: 25 % of the original amount. -/
def additionalCapBp : Nat := 2500

/-- Art. 16(4): the additional amount requested does not exceed 25 % of the amount granted under
    the original licence. -/
def withinAdditionalCap (additional original : Nat) : Bool :=
  additional * 10000 ≤ additionalCapBp * original

/-- Art. 16(4): the 25 % cap is equivalent to 4 * additional ≤ original. -/
theorem additional_cap_iff (a o : Nat) : withinAdditionalCap a o = true ↔ 4 * a ≤ o := by
  simp only [withinAdditionalCap]
  rw [decide_eq_true_eq]
  simp only [additionalCapBp]
  constructor <;> intro h <;> omega

/-- Art. 16(4): where Art. 9(2) applies, no evidence of negotiation is required at all; where
    Art. 9(1) applies but Art. 9(2) does not, no further evidence is required provided the
    additional amount is within the 25 % cap. Further evidence is required only in the remaining
    case. -/
def furtherNegotiationEvidenceRequired (art92Waiver : Bool) (additional original : Nat) : Bool :=
  !art92Waiver && !withinAdditionalCap additional original

/-- Art. 16(4): the Art. 9(2) waiver eliminates the negotiation evidence entirely. -/
theorem waiver_no_further_evidence (a o : Nat) :
    furtherNegotiationEvidenceRequired true a o = false := by
  simp [furtherNegotiationEvidenceRequired]

/-! ## Appeals (Art. 17) -/

/-- Art. 17(1): appeals against any decision of the competent authority, and disputes concerning
    compliance with the licence conditions, are heard by the appropriate body under national law. -/
def appealHeardByNationalBody : Bool := true

/-- Art. 17(2): the competent authority and/or the Art. 17(1) body must have the power to rule
    that an appeal against a grant has suspensory effect. -/
def suspensoryEffectPossible : Bool := true

/-- Art. 17(2): the suspensory-effect power is required. -/
theorem suspensory_power_required : suspensoryEffectPossible = true := rfl

/-! ## Safety and efficacy of medicinal products (Art. 18) -/

/-- Art. 18(1): the procedures the applicant may avail himself of where the application concerns a
    medicinal product. -/
inductive ScientificProcedure where
  /-- Art. 18(1)(a): the scientific opinion procedure of Art. 58 of Regulation (EC) No 726/2004. -/
  | unionScientificOpinion
  /-- Art. 18(1)(b): similar national procedures, such as scientific opinions or export
      certificates intended exclusively for markets outside the Community. -/
  | nationalProcedure
  deriving DecidableEq, Repr

/-- Art. 18(2): for a generic of a reference medicinal product authorised under Art. 6 of Directive
    2001/83/EC, the data-protection periods of Art. 14(11) of Regulation (EC) No 726/2004 and of
    Arts. 10(1) and 10(5) of Directive 2001/83/EC do not apply. -/
def dataProtectionWaived (genericOfAuthorisedReference : Bool) : Bool :=
  genericOfAuthorisedReference

/-- Art. 18(2): exactly generics of an authorised reference product get the waiver. -/
theorem generic_waives_data_protection :
    dataProtectionWaived true = true ∧ dataProtectionWaived false = false := by
  simp [dataProtectionWaived]

/-! ## Union compulsory licence, committee procedure and Northern Ireland (Arts. 18a to 18c,
inserted by Regulation (EU) 2025/2645) -/

/-- Art. 18a(1): by way of derogation from Art. 1(2), Art. 2(4) and Art. 3, the Commission may
    grant a compulsory licence applicable to the whole of the Union where the activities of
    manufacture and sale for export are spread across different Member States and would require
    compulsory licences for the same product in more than one Member State. -/
def unionLicenceTrigger (memberStates : List String) : Bool := 1 < memberStates.length

/-- Art. 18a(1): a single Member State does not trigger the Union licence. -/
theorem single_member_state_no_union_licence (ms : String) :
    unionLicenceTrigger [ms] = false := by
  simp [unionLicenceTrigger]

/-- Art. 18a(1): two Member States do trigger it. -/
theorem two_member_states_trigger (a b : String) :
    unionLicenceTrigger [a, b] = true := by
  simp [unionLicenceTrigger]

/-- Art. 18a(2): the application to the Commission fulfils the Art. 6(3)(a) to (f) requirements and
    specifies the Member States of manufacture and sale for export, derogating from Art. 6(1) and
    (2); Arts. 7, 8, 9 and 12 apply mutatis mutandis. -/
def unionApplicationComplete (app : Application) (memberStatesSpecified : Bool) : Bool :=
  app.coreComplete && memberStatesSpecified

/-- Art. 18a(2): a Union application derogates from Art. 6(2), so `multiCountryDisclosed` does
    not affect completeness. -/
theorem unionApplication_ignores_art6_2 (app : Application) (ms : Bool) :
    unionApplicationComplete { app with multiCountryDisclosed := false } ms =
      unionApplicationComplete { app with multiCountryDisclosed := true } ms := by
  simp [unionApplicationComplete, Application.coreComplete]

/-- Art. 18a(3): the Union compulsory licence is subject to the Art. 10 conditions and specifies
    that it applies to the whole of the Union. -/
def unionLicenceTermsOk (terms : LicenceTerms) (wholeUnion : Bool) : Bool :=
  terms.conditionsFulfilled && wholeUnion

/-- Art. 18a(4): the Commission acts by implementing act: grant, reject, modify or terminate. -/
inductive UnionLicenceAct where
  | grant
  | reject
  | modify
  | terminate
  deriving DecidableEq, Repr

/-- Art. 18a(4): the provisions applying mutatis mutandis: Art. 11 to a rejection; Art. 5(c) and
    Art. 16 to a modification or termination. -/
def mutatisMutandisArticles (act : UnionLicenceAct) : List String :=
  match act with
  | .grant => []
  | .reject => ["Art. 11"]
  | .modify => ["Art. 5(c)", "Art. 16"]
  | .terminate => ["Art. 5(c)", "Art. 16"]

/-- Art. 18a(4): implementing acts are adopted under the examination procedure of Art. 18b(2), or,
    on duly justified imperative grounds of urgency relating to the impact of the public health
    problems, as immediately applicable implementing acts under Art. 18b(3). -/
inductive AdoptionProcedure where
  | examination
  | urgency
  deriving DecidableEq, Repr

/-- Art. 18b(1): the Compulsory Licensing Committee assists the Commission; it is a committee
    within the meaning of Regulation (EU) No 182/2011. -/
def committeeName : String := "Compulsory Licensing Committee"

/-- Art. 18b(2) and (3): the references into Regulation (EU) No 182/2011: Art. 5 thereof for the
    examination procedure, Art. 8 in conjunction with Art. 5 for the urgency procedure. -/
inductive CommitteeReference where
  | art5Of182_2011
  | art8WithArt5Of182_2011
  deriving DecidableEq, Repr

/-- Art. 18b(4): where the committee delivers no opinion, the Commission does not adopt the draft
    implementing act, and Art. 5(4), third subparagraph, of Regulation (EU) No 182/2011 applies. -/
def noOpinionBarsDraft : Bool := true

/-- Art. 18b(4): the no-opinion rule. -/
theorem no_opinion_bars_draft : noOpinionBarsDraft = true := rfl

/-- Art. 18c: the Art. 18a procedure and any Union compulsory licence do not apply to the United
    Kingdom in respect of Northern Ireland; the United Kingdom in respect of Northern Ireland
    ensures the products are not imported into the Union or Northern Ireland in accordance with
    Art. 13 and takes the necessary actions under Art. 14. -/
def ukNorthernIrelandExcluded : Bool := true

/-- Art. 18c: the exclusion holds. -/
theorem uk_ni_excluded : ukNorthernIrelandExcluded = true := rfl

/-! ## Review (Art. 19) and entry into force (Art. 20) -/

/-- Art. 20 and the OJ citation: publication in OJ L 157, 9.6.2006, p. 1. -/
def publicationRef : OJRef := .issue .L .main 157 ⟨2006, 6, 9⟩ 1

/-- Adoption date: 17 May 2006. -/
def adopted : Date := ⟨2006, 5, 17⟩

/-- Publication date in the Official Journal: 9 June 2006. -/
def published : Date := ⟨2006, 6, 9⟩

/-- Art. 20: entry into force on the 20th day following that of publication in the Official
    Journal; the publication day does not count (Art. 3(1) of Regulation 1182/71). -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 20: entry into force on 29 June 2006. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2006, 6, 29⟩ := by
  decide

/-- Art. 20, read with Regulation 1182/71: as a period of 20 days running from the publication
    day, entry into force is the same date, a working day. -/
theorem entryIntoForce_period :
    periodEndDate [] published (.days 20) = entryIntoForce := by
  set_option maxRecDepth 8000 in decide

/-- Art. 20: adoption, publication and entry into force are strictly ordered. -/
theorem adoption_lt_publication_lt_inForce :
    adopted < published ∧ published < entryIntoForce := by
  decide

/-- The Official Journal citation of the act. -/
theorem publication_cite : publicationRef.cite = "OJ L 157, 9.6.2006, p. 1" := by
  decide

/-- The ELI of the act. -/
theorem eli_reg : eli .reg 2006 816 = "http://data.europa.eu/eli/reg/2006/816/oj" := by
  decide

/-- Art. 19: the first report on the operation of this Regulation is due three years after entry
    into force. -/
def firstReviewReport : Date := entryIntoForce.addMonths 36

/-- Art. 19: the k-th report, every three years after entry into force. -/
def reviewReport (k : Nat) : Date := entryIntoForce.addMonths (36 * k)

/-- Art. 19: the first report is due on 29 June 2009. -/
theorem firstReviewReport_eq : firstReviewReport = ⟨2009, 6, 29⟩ := by
  rw [firstReviewReport, entryIntoForce_eq]
  decide

/-- Art. 19: the reports are strictly ordered and the first follows entry into force. -/
theorem reviewReports_ordered :
    entryIntoForce < reviewReport 1 ∧ reviewReport 1 < reviewReport 2 := by
  rw [entryIntoForce_eq]
  simp only [reviewReport]
  decide

/-- Art. 19(a) to (d): the report covers the application of Art. 10(9) on remuneration, the
    simplified and accelerated procedure of Art. 16(4), the sufficiency of the Art. 10(5)
    requirements to prevent trade diversion, and the contribution to the system established by the
    Decision. -/
def reviewTopics : List String :=
  ["Art. 10(9)", "Art. 16(4)", "Art. 10(5)", "Decision"]

/-- Art. 19: four review topics. -/
theorem four_review_topics : reviewTopics.length = 4 := rfl

end EuLaw.IP.PharmaCompulsoryLicensing
