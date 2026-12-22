import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 80/2009: Code of Conduct for computerised reservation systems

Source: Regulation (EC) No 80/2009 of the European Parliament and of the Council of
18 December 2008 on a Code of Conduct for computerised reservation systems and repealing
Council Regulation (EEC) No 2299/89, consolidated version of 19 May 2024
(`02009R0080-20240519`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02009R0080-20240519>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).
* Art. 19: entry into force on 29 March 2009.

## Provisions modelled

* Art. 1: the scope, air-transport products in any CRS, and rail-transport products only when
  incorporated alongside air products into the principal display, both cases proved.
* Art. 5(1): the ranking criteria must not relate to carrier identity. Modelled as a ranking
  defined only on service attributes, with the theorem that two carriers of equal attributes
  rank equally whatever their identity, and the multiset of ranks proved invariant under any
  permutation of the presented carriers (`List.Perm.map`).
* Art. 19: entry into force on 29 March 2009, proved to come after the 18 December 2008
  adoption and to fall in the first quarter of 2009.

* Second part of the module: definitions (Art. 2), vendors' conduct (Arts. 3 to 8), carriers'
  conduct (Arts. 9, 10), personal data (Art. 11), audit, infringements, fines and procedure
  (Arts. 12 to 16), repeal and review (Arts. 17, 18).

## Assumptions and readings

* Carrier identity is the name; the ranking function has no access to it by construction.
* "Turnover and/or balance sheet total" (Art. 6(2)) is read as: one of the two figures suffices.
* Outside the model: the detailed display rules of Annex I and the table of Annex II.
-/

namespace EuLaw.Transport.CRSCodeOfConduct

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- The transport products the Regulation covers. -/
inductive Product where
  | air
  | rail
  deriving DecidableEq, Repr

/-- Art. 1: air products always, rail products only alongside them in the principal display. -/
def productCovered : Product → Bool → Bool
  | .air, _ => true
  | .rail, alongsideAir => alongsideAir

/-- Air products are covered whatever the display. -/
theorem air_covered (b : Bool) : productCovered .air b = true := by cases b <;> rfl

/-- Rail products are covered when incorporated alongside air products. -/
theorem rail_with_air : productCovered .rail true = true := rfl

/-- And not otherwise. -/
theorem rail_alone_not : productCovered .rail false = false := rfl

/-! ## Art. 5(1): neutrality of the ranking -/

/-- A carrier as the display sees it: an identity and the service attributes. -/
structure Carrier where
  name : String
  serviceAttributes : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): the ranking uses only the service attributes, never the identity. -/
def rank (c : Carrier) : Nat :=
  c.serviceAttributes

/-- Two carriers with the same attributes rank the same, whatever their names. -/
theorem identity_irrelevant (a b : Carrier) (h : a.serviceAttributes = b.serviceAttributes) :
    rank a = rank b := by
  unfold rank
  rw [h]

/-- Any permutation of the presented carriers gives a permutation of the ranks: the display
    order cannot change who is ranked above whom (Art. 5(1), non-discriminatory application). -/
theorem order_irrelevant {l1 l2 : List Carrier} (p : l1.Perm l2) :
    (l1.map rank).Perm (l2.map rank) :=
  p.map rank

/-- A concrete case: reversing two carriers reverses their two ranks. -/
theorem swap_two (a b : Carrier) :
    ([a, b].map rank).Perm ([b, a].map rank) :=
  ((List.Perm.swap a b []).map rank).symm

/-! ## Art. 19: entry into force -/

/-- The Regulation was adopted on 18 December 2008. -/
def adoptionDate : Date := ⟨2008, 12, 18⟩

/-- Art. 19: it entered into force on 29 March 2009. -/
def entryDate : Date := ⟨2009, 3, 29⟩

/-- Entry after adoption. -/
theorem adoption_before_entry : adoptionDate < entryDate := by decide

/-- The entry falls in the first quarter of 2009. -/
theorem first_quarter : entryDate < ⟨2009, 4, 1⟩ := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(4): a system is a CRS when it holds information on more than one air carrier and
    makes it available to subscribers; reservation and ticketing facilities are not needed. -/
def isCRS (airCarriers : Nat) (availableToSubscribers _reservationFacilities : Bool) : Bool :=
  decide (1 < airCarriers) && availableToSubscribers

/-- Art. 2(4): a carrier's own single-carrier site is not a CRS. -/
theorem single_carrier_not_crs (s r : Bool) : isCRS 1 s r = false := rfl

/-- Art. 2(7) and (8): the link between a carrier and a system vendor. -/
structure CapitalLink where
  controlsVendor : Bool
  participatesInCapital : Bool
  boardRightsOrRepresentation : Bool
  decisiveInfluence : Bool
  controlledByParentCarrier : Bool
  deriving DecidableEq, Repr

/-- Art. 2(7) and (8): a parent carrier controls the vendor, or holds capital with rights or
    representation conferring decisive influence, or is itself controlled by a parent carrier. -/
def CapitalLink.isParentCarrier (l : CapitalLink) : Bool :=
  l.controlsVendor ||
    (l.participatesInCapital && l.boardRightsOrRepresentation && l.decisiveInfluence) ||
    l.controlledByParentCarrier

/-- Art. 2(8): a purely financial holding, without decisive influence, does not make a parent
    carrier. -/
theorem financial_holding : (CapitalLink.mk false true true false false).isParentCarrier = false :=
  rfl

/-- Art. 2(10) and (11): the two contracts of a CRS; a participating carrier is never a
    subscriber. -/
def isSubscriber (participatingCarrier contractWithVendor booksForClients : Bool) : Bool :=
  !participatingCarrier && contractWithVendor && booksForClients

/-! ## Conduct of system vendors (Arts. 3, 4 and 6 to 8) -/

/-- Arts. 3(1) and 6(1): clauses in a contract with a carrier or a subscriber. -/
inductive ContractClause where
  | unfairOrUnjustified
  | unrelatedSupplementaryCondition
  /-- Exclusivity: no other system, or no use of the carrier's own channels. -/
  | exclusivity
  /-- Imposed technical equipment or software (subscribers only, Art. 6(1)). -/
  | imposedEquipment
  | ordinary
  deriving DecidableEq, Repr

/-- Art. 3(1): clauses a vendor may put in a carrier's contract. -/
def allowedWithCarrier : ContractClause → Bool
  | .unfairOrUnjustified | .unrelatedSupplementaryCondition | .exclusivity => false
  | .imposedEquipment | .ordinary => true

/-- Art. 6(1): clauses a vendor may put in a subscriber's contract. -/
def allowedWithSubscriber : ContractClause → Bool
  | .ordinary => true
  | _ => false

/-- Arts. 3(1) and 6(1): whatever is allowed with a subscriber is allowed with a carrier. The
    express ban on imposed equipment protects subscribers only (it may still be unfair for a
    carrier, which is the first constructor). -/
theorem subscriber_protected_more (c : ContractClause) :
    allowedWithSubscriber c = true → allowedWithCarrier c = true := by
  cases c <;> decide

/-- Art. 3(2): the only accepted difference of treatment comes from the loading method chosen by
    the carrier. -/
def loadingTreatmentFair (equalCareAndTimeliness dueToChosenMethod : Bool) : Bool :=
  equalCareAndTimeliness || dueToChosenMethod

/-- Art. 3(3): capital links are disclosed unless already public. -/
def disclosureNeeded (capitalLink alreadyPublic : Bool) : Bool := capitalLink && !alreadyPublic

/-- Art. 4: facilities are offered to all participating carriers, changes are notified to all,
    and they are separated from any carrier's private inventory. -/
def distributionFacilitiesCompliant (reservedForSome changesToldToAll separated : Bool) : Bool :=
  !reservedForSome && changesToldToAll && separated

/-- Art. 4(1): a facility reserved for the parent carrier is unlawful. -/
theorem reserved_facility (c s : Bool) : distributionFacilitiesCompliant true c s = false := rfl

/-- Art. 6(2): a subscriber's size; amounts in euros. -/
structure SubscriberSize where
  autonomous : Bool
  employees : Nat
  turnover : Nat
  balanceSheet : Nat
  deriving DecidableEq, Repr

/-- Art. 6(2): fewer than 50 persons and a turnover and/or balance sheet of at most EUR 10
    million ("and/or" is read as: one of the two figures suffices). -/
def SubscriberSize.small (s : SubscriberSize) : Bool :=
  s.autonomous && decide (s.employees < 50) &&
    (decide (s.turnover ≤ 10000000) || decide (s.balanceSheet ≤ 10000000))

/-- Art. 6(2): 49 employees qualify, 50 do not. -/
theorem small_boundary :
    (SubscriberSize.mk true 49 10000000 20000000).small = true ∧
      (SubscriberSize.mk true 50 10000000 20000000).small = false := by decide

/-- Art. 6(2): a small subscriber's notice expires at the earliest at the end of the first
    contract year; the notice required never exceeds three months. -/
def earliestTermination (contractStart noticeGiven : Date) (noticeMonths : Nat) : Date :=
  let endOfNotice := noticeGiven.addMonths (min noticeMonths 3)
  let firstYear := contractStart.addMonths 12
  if endOfNotice < firstYear then firstYear else endOfNotice

/-- Art. 6(2): notice in the fifth month ends the contract after one year; in the second year,
    three months at most. -/
theorem termination_examples :
    earliestTermination ⟨2025, 1, 1⟩ ⟨2025, 5, 1⟩ 6 = ⟨2026, 1, 1⟩ ∧
      earliestTermination ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ 6 = ⟨2026, 6, 1⟩ := by decide

/-- Art. 7(1): marketing data are offered to all participating carriers on equal terms. -/
def midtOffered (toAllCarriers equalTimeliness : Bool) : Bool := toAllCarriers && equalTimeliness

/-- Art. 7(3): data that identify a subscriber established in the Community need an agreement
    between the subscriber and the vendor, except for billing. -/
def mayIdentifySubscriber (establishedInCommunity agreement billingOnly : Bool) : Bool :=
  !establishedInCommunity || agreement || billingOnly

/-- Art. 7(3): without agreement a Community subscriber stays anonymous. -/
theorem subscriber_anonymous : mayIdentifySubscriber true false false = false := rfl

/-- Art. 8(1): the Commission may impose equivalent treatment when Community carriers are not
    treated equivalently in the third country; Art. 8(2): after informing and hearing the
    Member States and interested parties. -/
def equivalentTreatmentMeasure (nonEquivalent informedAndHeard : Bool) : Bool :=
  nonEquivalent && informedAndHeard

/-! ## Conduct of carriers (Arts. 9 and 10) -/

/-- Art. 9: data submitted are accurate and allow the vendor to respect Annex I. -/
def submittedDataCompliant (accurate allowsAnnexI : Bool) : Bool := accurate && allowsAnnexI

/-- Art. 10: conduct of a parent carrier towards a competing CRS or a subscriber. -/
inductive ParentConduct where
  /-- Art. 10(1): refusing data or bookings, or giving them later. -/
  | refuseCompetingCRS
  /-- Art. 10(4): linking commissions or incentives to the use of a specific CRS. -/
  | linkedIncentive
  /-- Art. 10(5): requiring a specific CRS for sales or tickets. -/
  | requiredCRS
  /-- Art. 10(1), last sentence: refusing a booking contrary to its fares and conditions. -/
  | refuseNonConformingBooking
  deriving DecidableEq, Repr

/-- Art. 10: the duty towards a competing CRS is subject to its reciprocity (Art. 10(2)); the
    bans on incentives and exclusivity are not. -/
def ParentConduct.prohibited (competitorReciprocates : Bool) : ParentConduct → Bool
  | .refuseCompetingCRS => competitorReciprocates
  | .linkedIncentive => true
  | .requiredCRS => true
  | .refuseNonConformingBooking => false

/-- Art. 10(4) and (5): these bans hold without reciprocity. -/
theorem unconditional_bans (r : Bool) :
    ParentConduct.linkedIncentive.prohibited r = true ∧
      ParentConduct.requiredCRS.prohibited r = true := ⟨rfl, rfl⟩

/-- Art. 10(3): the parent carrier bears only the reproduction of data and the accepted
    bookings, at a fee in line with the one charged to others. -/
def parentCarrierCost (reproduction bookings feeChargedToOthers : Nat) : Nat :=
  reproduction + bookings * feeChargedToOthers

/-! ## Personal data (Art. 11) -/

/-- Art. 11(1) to (3): processing is compatible with the booking purpose and necessary for the
    contract; special categories need explicit consent. -/
def processingLawful (compatiblePurpose necessaryForContract specialCategory explicitConsent :
    Bool) : Bool :=
  compatiblePurpose && necessaryForContract && (!specialCategory || explicitConsent)

/-- Art. 11(3): special categories without explicit consent are never processed. -/
theorem special_category_needs_consent (c n : Bool) : processingLawful c n true false = false := by
  cases c <;> cases n <;> rfl

/-- Art. 11(4): where an individual booking is held, by the hours since its last element was
    completed. -/
inductive Storage where
  | online
  | offline
  | destroyed
  deriving DecidableEq, Repr

/-- Art. 11(4): the storage required at a time: offline from seventy-two hours, destroyed after
    three years (from the completion on `completed`). -/
def requiredStorage (completed today : Date) (hoursSinceCompletion : Nat) : Storage :=
  if completed.addMonths 36 < today then .destroyed
  else if 72 < hoursSinceCompletion then .offline
  else .online

/-- Art. 11(4): the three stages for a booking completed on 1 March 2024. -/
theorem storage_stages :
    requiredStorage ⟨2024, 3, 1⟩ ⟨2024, 3, 4⟩ 72 = .online ∧
      requiredStorage ⟨2024, 3, 1⟩ ⟨2024, 3, 5⟩ 73 = .offline ∧
      requiredStorage ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ 30000 = .destroyed := by decide

/-- Art. 11(4): stored data are opened only for a billing dispute. -/
def storedDataAccess (billingDispute : Bool) : Bool := billingDispute

/-- Art. 11(7): access is free for the data subject. -/
def accessCharge : Nat := 0

/-! ## Audit, infringements and fines (Arts. 12 to 16) -/

/-- Art. 12, as replaced by Regulation (EU) 2024/1230: an audited report only when the
    Commission requests it; the four-yearly report is gone. -/
def auditedReportDue (commissionRequest : Bool) (_yearsSinceLastReport : Nat) : Bool :=
  commissionRequest

/-- Art. 12: time alone no longer triggers a report. -/
theorem no_periodic_report (y : Nat) : auditedReportDue false y = false := rfl

/-- Arts. 13 and 14: the Commission acts on a complaint or on its own initiative; information is
    required by simple request or by decision. -/
inductive InformationRequest where
  | simpleRequest
  | decision
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2): the infringements that may be fined. -/
inductive Infringement where
  | regulation
  | informationAfter (request : InformationRequest)
  deriving DecidableEq, Repr

/-- Art. 15(1) and (2): the maximum fine, in per cent of the turnover of the preceding year; an
    information fault is fined only after a decision under Art. 14, and both need intention or
    negligence. -/
def maxFinePercent (intentionalOrNegligent : Bool) : Infringement → Nat
  | .regulation => if intentionalOrNegligent then 10 else 0
  | .informationAfter .decision => if intentionalOrNegligent then 1 else 0
  | .informationAfter .simpleRequest => 0

/-- Art. 15(1) and (2): the maximum fine on a turnover. -/
def maxFine (intentionalOrNegligent : Bool) (i : Infringement) (turnover : Nat) : Nat :=
  turnover * maxFinePercent intentionalOrNegligent i / 100

/-- Art. 15: on EUR 50 million, 5 million or 500 000, and nothing after a simple request. -/
theorem fine_examples :
    maxFine true .regulation 50000000 = 5000000 ∧
      maxFine true (.informationAfter .decision) 50000000 = 500000 ∧
      maxFine true (.informationAfter .simpleRequest) 50000000 = 0 := by decide

/-- Art. 15(4): fines are not of a criminal nature. -/
def finesCriminal : Bool := false

/-- Art. 15(5): what the Court of Justice may do with a fine. -/
inductive CourtPower where
  | cancel | reduce | increase
  deriving DecidableEq, Repr

/-- Art. 16(1): a decision needs a statement of objections, the chance of written views and, on
    request, an oral hearing. -/
def decisionRegular (statement writtenViews hearingRequested hearingHeld : Bool) : Bool :=
  statement && writtenViews && (!hearingRequested || hearingHeld)

/-- Art. 16(1): a refused hearing vitiates the decision. -/
theorem hearing_refused : decisionRegular true true true false = false := rfl

/-- Art. 16(3): what becomes of a complaint the Commission finds insufficiently grounded. -/
inductive ComplaintOutcome where
  | deemedWithdrawn
  | rejectedByDecision
  | pursued
  deriving DecidableEq, Repr

/-- Art. 16(3): silence within the time limit withdraws the complaint, views that change nothing
    lead to a decision of rejection. -/
def complaintOutcome (viewsInTime assessmentChanged : Bool) : ComplaintOutcome :=
  if !viewsInTime then .deemedWithdrawn
  else if assessmentChanged then .pursued else .rejectedByDecision

/-- Art. 16(4): access to the file, for the addressees and the complainant, after the statement
    of objections, without business secrets, confidential or internal documents. -/
def fileAccess (party statementNotified protectedDocument : Bool) : Bool :=
  party && statementNotified && !protectedDocument

/-! ## Repeal and review (Arts. 17 and 18) -/

/-- Art. 17: references to Regulation (EEC) No 2299/89 are read as references to this one (with
    the table of Annex II, not reproduced). -/
def readReference (act : String) : String :=
  if act == "(EEC) No 2299/89" then "(EC) No 80/2009" else act

/-- Art. 18(3): the report on the application is due by 29 March 2013. -/
def reviewReportDue : Date := ⟨2013, 3, 29⟩

/-- Art. 18(3): four years after entry into force. -/
theorem review_after_four_years : entryDate.addMonths 48 = reviewReportDue := by decide

/-! ## The rest of the display rules (Art. 5(2) to (5)) -/

/-- Art. 5(2): a subscriber informs a consumer with a neutral display, unless the consumer's
    preference requires another one. -/
def subscriberDisplayLawful (neutral consumerPreference : Bool) : Bool :=
  neutral || consumerPreference

/-- Art. 5(2): a biased display without the consumer's preference is unlawful. -/
theorem biased_display : subscriberDisplayLawful false false = false := rfl

/-- Art. 5(3) and (4): flights of carriers under an operating ban are specifically identified,
    and a symbol gives the identity of the operating carrier. -/
def flightMarkingMet (operatingBan identified operatingCarrierSymbol : Bool) : Bool :=
  (!operatingBan || identified) && operatingCarrierSymbol

/-- Art. 5(3): an unmarked flight of a banned carrier is a breach. -/
theorem banned_carrier_unmarked (s : Bool) : flightMarkingMet true false s = false := rfl

/-- Art. 5(5): the article leaves out a CRS used by carriers or rail operators in their own
    offices or on their own websites, clearly identified as such. -/
def displayRulesApply (ownOfficeOrSite clearlyIdentified : Bool) : Bool :=
  !(ownOfficeOrSite && clearlyIdentified)

/-- Art. 5(5): an own website that is not identified as such stays covered. -/
theorem unidentified_site : displayRulesApply true false = true := rfl

end EuLaw.Transport.CRSCodeOfConduct
