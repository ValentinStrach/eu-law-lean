import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Prevention of plastic pellet losses: Regulation (EU) 2025/2365

Source: Regulation (EU) 2025/2365 of the European Parliament and of the Council of
12 November 2025 on preventing plastic pellet losses to reduce microplastic pollution,
OJ L, 2025/2365, 26.11.2025, CELEX 32025R2365, ELI
<https://eur-lex.europa.eu/eli/reg/2025/2365/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R2365).

Checked figures and rules:
* Art. 1: obligations for handling plastic pellets at all stages of the supply chain, aiming
  at zero losses; applies to economic operators handling at least 5 tonnes in the previous
  calendar year, to cleaning installations, carriers and to the sea transport parties.
* Art. 2: plastic pellets, spill (an escape within the installation or the vehicle), loss (an
  escape to the environment), installation, economic operator, carriers, shipper, operator,
  agent, SME and large enterprise, competent authority, authorised representative, certifier,
  conformity assessment and permit.
* Art. 3: losses avoided, and contained and cleaned up immediately when they occur;
  notification of installations with whether they handle below or at least 1 500 tonnes a
  year; notification of significant changes.
* Art: 4: a non-EU carrier designates a written authorised representative, whose mandate is
  valid only when accepted in writing, and informs the authorities and the Commission.
* Art. 5: risk management plan per installation (establish, implement, notify with the
  self-declaration), kept up to date; update and renewal of the self-declaration every 5
  years below the threshold and for microenterprises; authorities may require changes;
  carriers implement Annex III; the order of priority is prevention, containment, clean-up;
  training and records of losses and handled quantities kept 5 years; annual internal
  assessment for medium and large enterprises at or above 1 500 tonnes, records kept 5 years.
* Art. 6: certification of installations at or above 1 500 tonnes, by 17 December 2027 and
  every three years for large enterprises, by 17 December 2028 and every four years for
  medium ones, by 17 December 2030 for small ones with a certificate valid 5 years; spot
  checks; the content of the certificate; notification to the authority.
* Art. 7: a permit may exempt from parts of Arts. 5 and 6 if the operation has a permit, the
  plan is notified and updated every 3 (large), 4 (medium) or 5 years (micro and small), the
  permit rests on a verification of Annex I compliance and the installation is inspected.
* Art. 8: EMAS registration exempts from Art. 5(2) and Art. 6.
* Art. 9: the accreditation requirements for certifiers (established in a Member State,
  third party, accredited, competent, and others).
* Art. 10: manufacturers, importers, downstream users and distributors placing plastic
  pellets on the market as synthetic polymer microparticles inform, under the microplastics
  rules.
* Art. 12: sea transport in freight containers: the shipper ensures good-quality packaging
  strong enough and closed to prevent loss.
* Art. 13: verification of compliance by the competent authorities and reporting.
* Art. 14: incidents and accidents: inform the emergency services, contain, clean up, notify.
* Art. 15: non-compliance: inform the authority and restore compliance within a period.
* Art. 16: designation and powers of the competent authorities.
* Art. 17: awareness-raising and training material by 17 December 2026.
* Art. 18: a harmonised standard for the estimation of losses.
* Art. 19: complaint handling and access to justice.
* Art. 20: penalties effective, proportionate and dissuasive.
* Art. 21: compensation of individuals whose health was damaged.
* Art. 22: delegated acts amending the Annexes.
* Art. 23: further delegated amendments of Annexes I and III and of the forms.
* Art. 24: the committee procedure.
* Art. 25: the evaluation by 17 December 2033.
* Art. 26: entry into force on the twentieth day following publication (OJ of 26 November
  2025, so 16 December 2025); application from 17 December 2027; some provisions from
  16 December 2025; the sea transport provisions for shippers and vessel parties from
  17 December 2028.

Assumptions:
* The Annexes I to IV (risk management plan, declaration form, carrier actions, certificate
  form) are not reproduced; their existence is recorded only.
* A spill and a loss are distinguished by where the escape goes, as Art. 2(2) and (3) define
  them.
* Penalties and quantities are compared in integers, dates in calendar days.

Not modelled: the contents of the Annexes, and the detailed procedures of
certification and verification.
-/

namespace EuLaw.Chemicals.PlasticPellets

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: enterprise sizes -/

/-- Art. 2(11) and (12): the enterprise sizes of Recommendation 2003/361/EC and the large
    enterprise. -/
inductive OperatorSize where
  | micro
  | small
  | medium
  | large
  deriving DecidableEq, Repr

/-- Size rank, smallest first. -/
def sizeRank : OperatorSize → Nat
  | .micro => 0
  | .small => 1
  | .medium => 2
  | .large => 3

/-- Art. 2(11): an SME is not a large enterprise. -/
def isSme : OperatorSize → Bool
  | .large => false
  | _ => true

/-- Art. 2(12): a large enterprise is not an SME. -/
theorem large_not_sme : isSme .large = false := rfl

/-! ## Art. 1: subject matter and scope -/

/-- Art. 1(2)(a): the scope threshold, in tonnes handled in the previous year. -/
def scopeThresholdTonnes : Nat := 5

/-- Art. 1(2)(a): in scope at or above the threshold. -/
def quantityInScope (tonnes : Nat) : Bool := decide (scopeThresholdTonnes ≤ tonnes)

/-- Art. 1(2)(a): four tonnes are below the threshold. -/
theorem four_tonnes_out : quantityInScope 4 = false := rfl

/-- Art. 1(2)(a): five tonnes are in scope. -/
theorem five_tonnes_in : quantityInScope 5 = true := rfl

/-- Art. 1(2): the persons covered. -/
inductive CoveredPerson where
  | economicOperator
  | cleaningInstallation
  | euCarrier
  | nonEuCarrier
  | seaTransportParties
  deriving DecidableEq, Repr

/-- Art. 1(2): the five kinds of covered persons. -/
def coveredPersons : List CoveredPerson :=
  [.economicOperator, .cleaningInstallation, .euCarrier, .nonEuCarrier, .seaTransportParties]

/-- Art. 1(2): five kinds. -/
theorem covered_count : coveredPersons.length = 5 := rfl

/-! ## Art. 2: spills and losses -/

/-- Where an escape of pellets goes (Art. 2(2) and (3)). -/
inductive EscapePlace where
  | insideInstallation
  | inVehicle
  | toEnvironment
  deriving DecidableEq, Repr

/-- Art. 2(3): a loss is an escape to the environment. -/
def isLoss : EscapePlace → Bool
  | .toEnvironment => true
  | _ => false

/-- Art. 2(2): a spill is an escape within the installation or the vehicle. -/
def isSpill : EscapePlace → Bool
  | .insideInstallation => true
  | .inVehicle => true
  | .toEnvironment => false

/-- Art. 2: a loss is never a spill. -/
theorem loss_is_not_spill (p : EscapePlace) (h : isLoss p = true) : isSpill p = false := by
  cases p with
  | toEnvironment => rfl
  | insideInstallation => cases h
  | inVehicle => cases h

/-- Art. 2: a spill within the installation is not a loss. -/
theorem spill_not_loss : isLoss .insideInstallation = false := rfl

/-! ## Art. 3: general obligations -/

/-- Art. 3(2): the threshold distinguishing the two notification statements, in tonnes a
    year. -/
def highVolumeThreshold : Nat := 1500

/-- Art. 3(2): details are required at or above 1 500 tonnes. -/
def detailsRequired (tonnes : Nat) : Bool := decide (highVolumeThreshold ≤ tonnes)

/-- Art. 3(2): 1 499 tonnes stay below. -/
theorem below_threshold_short : detailsRequired 1499 = false := rfl

/-- Art. 3(2): 1 500 tonnes require the details. -/
theorem at_threshold_details : detailsRequired 1500 = true := rfl

/-- Art. 3(3): a significant change is notified. -/
def significantChange (changed : Bool) : Bool := changed

/-- Art. 3(3): a significant change triggers the notification. -/
theorem significant_change_notified : significantChange true = true := rfl

/-! ## Art. 4: authorised representatives -/

/-- Art. 4(2): the mandate is valid only when accepted in writing. -/
def representationValid (designated acceptedInWriting : Bool) : Bool :=
  designated && acceptedInWriting

/-- Art. 4(2): an unaccepted mandate is invalid. -/
theorem mandate_must_be_accepted : representationValid true false = false := rfl

/-- Art. 4(2): designated and accepted, it is valid. -/
theorem designated_and_accepted : representationValid true true = true := rfl

/-! ## Art. 5: handling obligations -/

/-- Art. 5(1): the elements of the risk management plan obligation. -/
structure PlanState where
  established : Bool
  implemented : Bool
  notified : Bool
  selfDeclaration : Bool
  deriving Repr

/-- Art. 5(1): all four elements are needed. -/
def planComplete (p : PlanState) : Bool :=
  p.established && p.implemented && p.notified && p.selfDeclaration

/-- Art. 5(1)(c): the notification needs the self-declaration. -/
theorem no_notification_without_declaration :
    planComplete { established := true, implemented := true, notified := true, selfDeclaration := false } = false := rfl

/-- Art. 5(1): all four elements together suffice. -/
theorem complete_plan :
    planComplete { established := true, implemented := true, notified := true, selfDeclaration := true } = true := rfl

/-- Art. 5(2): the years between two updates below the threshold and for microenterprises.
    -/
def planRenewalYears : Nat := 5

/-- Art. 5(5): the kinds of action. -/
inductive ActionKind where
  | prevent
  | contain
  | cleanup
  deriving DecidableEq, Repr

/-- The priority rank of each action (Art. 5(5)). -/
def actionRank : ActionKind → Nat
  | .prevent => 0
  | .contain => 1
  | .cleanup => 2

/-- Art. 5(5): prevention, then containment, then clean-up. -/
theorem priority_order :
    actionRank .prevent < actionRank .contain ∧ actionRank .contain < actionRank .cleanup := by
  decide

/-- Art. 5(6): records are kept five years. -/
def recordYears : Nat := 5

/-- Art. 5(6): staff are trained for their roles. -/
def staffPrepared (trained : Bool) : Bool := trained

/-- Art. 5(6): untrained staff are not prepared. -/
theorem untrained_not_prepared : staffPrepared false = false := rfl

/-- Art. 5(8): the annual internal assessment is required for medium and large enterprises
    above the volume threshold. -/
def internalAssessmentRequired (size : OperatorSize) (tonnes : Nat) : Bool :=
  (size == .medium || size == .large) && decide (highVolumeThreshold ≤ tonnes)

/-- Art. 5(8): required for a large enterprise at 1 500 tonnes. -/
theorem assessment_large : internalAssessmentRequired .large 1500 = true := rfl

/-- Art. 5(8): not for a small enterprise. -/
theorem assessment_not_small : internalAssessmentRequired .small 5000 = false := rfl

/-! ## Art. 6: certification -/

/-- Art. 6(1) to (3): the year of the first certification deadline per size. -/
def certificationYear : OperatorSize → Option Nat
  | .micro => none
  | .small => some 2030
  | .medium => some 2028
  | .large => some 2027

/-- Art. 6: the larger the enterprise, the earlier the deadline. -/
theorem certification_deadlines :
    certificationYear .large = some 2027 ∧ certificationYear .medium = some 2028 ∧
      certificationYear .small = some 2030 ∧ certificationYear .micro = none := by
  decide

/-- Art. 6: the certificate validity (and the recurrence) in years. -/
def certificateYears : OperatorSize → Nat
  | .large => 3
  | .medium => 4
  | .small => 5
  | .micro => 5

/-- Art. 6: larger enterprises certify more often. -/
theorem larger_certifies_more_often : certificateYears .large < certificateYears .small := by
  decide

/-- Art. 6(1): certification is required at or above 1 500 tonnes. -/
def certificationRequired (tonnes : Nat) : Bool := decide (highVolumeThreshold ≤ tonnes)

/-- Art. 6(1): not below the threshold. -/
theorem no_certification_below : certificationRequired 1499 = false := rfl

/-- Art. 6(1): at the threshold, yes. -/
theorem certification_at_threshold : certificationRequired 1500 = true := rfl

/-! ## Arts. 7 and 8: permits and EMAS -/

/-- Art. 7(1): the conditions of the permit exemption. -/
structure PermitState where
  permit : Bool
  updatedPlan : Bool
  verified : Bool
  inspected : Bool
  deriving Repr

/-- Art. 7(1): all four conditions are needed. -/
def permitExempts (p : PermitState) : Bool :=
  p.permit && p.updatedPlan && p.verified && p.inspected

/-- Art. 7(1)(d): without inspections no exemption. -/
theorem permit_needs_inspection :
    permitExempts { permit := true, updatedPlan := true, verified := true, inspected := false } = false := rfl

/-- Art. 7(1)(b): the plan update period per size, in years. -/
def permitUpdateYears : OperatorSize → Nat
  | .large => 3
  | .medium => 4
  | .micro => 5
  | .small => 5

/-- Art. 7(1)(b): a large enterprise updates sooner than a small one. -/
theorem large_updates_sooner : permitUpdateYears .large < permitUpdateYears .small := by decide

/-- Art. 8(1): EMAS registration exempts from Art. 5(2) and Art. 6. -/
def emasExempts (registered : Bool) : Bool := registered

/-- Art. 8(1): without registration, no exemption. -/
theorem no_exemption_without_emas : emasExempts false = false := rfl

/-! ## Art. 9: certifiers -/

/-- Art. 9: the certifier requirements modelled. -/
structure Certifier where
  establishedInMemberState : Bool
  thirdParty : Bool
  accredited : Bool
  deriving Repr

/-- Art. 9: all three requirements are needed. -/
def certifierValid (c : Certifier) : Bool :=
  c.establishedInMemberState && c.thirdParty && c.accredited

/-- Art. 9: a non-accredited certifier is not valid. -/
theorem certifier_needs_accreditation :
    certifierValid { establishedInMemberState := true, thirdParty := true, accredited := false } = false := rfl

/-! ## Art. 10: information on synthetic polymer microparticles -/

/-- Art. 10: the information duty for synthetic polymer microparticles. -/
def mustInform (isSyntheticPolymerMicroparticle : Bool) : Bool :=
  isSyntheticPolymerMicroparticle

/-- Art. 10: a qualifying pellet triggers the duty. -/
theorem inform_synthetic : mustInform true = true := rfl

/-! ## Arts. 12 to 15: transport, verification, incidents, non-compliance -/

/-- Art. 12(1): the packaging is strong enough and closed so as to prevent loss. -/
def packingSafe (adequateStrength closedProperly : Bool) : Bool :=
  adequateStrength && closedProperly

/-- Art. 12(1): an open package is not safe. -/
theorem open_packing_fails : packingSafe true false = false := rfl

/-- Art. 13(1): compliance is verified by the competent authorities. -/
def verified (checked : Bool) : Bool := checked

/-- Art. 14(1): an incident is handled with the services informed, the pellets contained and
    the authority notified. -/
def incidentHandled (servicesInformed contained notified : Bool) : Bool :=
  servicesInformed && contained && notified

/-- Art. 14(1): an uncontrolled incident is not handled. -/
theorem uncontrolled_incident : incidentHandled true false true = false := rfl

/-- Art. 15(1)(b): compliance is restored within the period set by the authority. -/
def restoredInTime (days limit : Nat) : Bool := decide (days ≤ limit)

/-- Art. 15(1)(b): on the last day, in time. -/
theorem restored_at_limit : restoredInTime 10 10 = true := rfl

/-- Art. 15(1)(b): one day late, not. -/
theorem late_not_restored : restoredInTime 11 10 = false := rfl

/-! ## Arts. 16 to 21: authorities, guidance, standards, standing, penalties, compensation -/

/-- Art. 16(1): at least one competent authority is designated. -/
def authorityDesignated (n : Nat) : Bool := decide (0 < n)

/-- Art. 16(1): none designated fails. -/
theorem no_authority : authorityDesignated 0 = false := rfl

/-- Art. 17(1): the awareness material deadline. -/
def awarenessMaterialDeadline : Date := ⟨2026, 12, 17⟩

/-- Art. 18(1): the loss-estimation methodology from a harmonised standard. -/
def methodologyReady (standard : Bool) : Bool := standard

/-- Art. 19(1): standing for complaint with a sufficient interest or impaired rights. -/
def standing (sufficientInterest : Bool) : Bool := sufficientInterest

/-- Art. 20(1): penalties effective, proportionate and dissuasive. -/
def penaltyPrinciples (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 20(1): all three principles are necessary. -/
theorem penalties_all_necessary (e p d : Bool) (h : penaltyPrinciples e p d = true) :
    e = true ∧ p = true ∧ d = true := by
  have h' := h
  simp only [penaltyPrinciples, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-- Art. 21(1): compensation requires damage to health and an infringement. -/
def compensationDue (damage infringement : Bool) : Bool := damage && infringement

/-- Art. 21(1): without an infringement, none. -/
theorem no_compensation_without_infringement : compensationDue true false = false := rfl

/-! ## Arts. 22 to 25: delegated acts, committee, evaluation -/

/-- Art. 22(1): the Annexes are amended by delegated acts. -/
def mayAmendAnnexes (delegatedAct : Bool) : Bool := delegatedAct

/-- Art. 24(2): the committee is an examination committee under Regulation 182/2011. -/
def examination (examinationProcedure : Bool) : Bool := examinationProcedure

/-- Art. 25(1): the evaluation deadline. -/
def evaluationDeadline : Date := ⟨2033, 12, 17⟩

/-! ## Art. 26: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2025/2365, 26.11.2025). -/
def published : Date := ⟨2025, 11, 26⟩

/-- Art. 26: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 26: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 26: entry into force on 16 December 2025. -/
theorem inForce_day : inForce.toDays = (⟨2025, 12, 16⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 26: the general date of application. -/
def appliesFrom : Date := ⟨2027, 12, 17⟩

/-- Art. 26: application comes after entry into force. -/
theorem application_after_entry : inForce.toDays < appliesFrom.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 26: the early provisions apply from the entry into force day. -/
theorem early_application_is_entry :
    (⟨2025, 12, 16⟩ : Date).toDays = inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 26: the sea transport provisions for shippers and vessel parties apply later. -/
def seaTransportPartiesFrom : Date := ⟨2028, 12, 17⟩

/-- Art. 26: the sea transport provisions come last. -/
theorem sea_transport_later : appliesFrom.toDays < seaTransportPartiesFrom.toDays := by decide

/-! ## Art. 11: public access to information -/

/-- Art. 11(1): the six kinds of information competent authorities publish online, free of
    charge and without registration. -/
inductive PublicItem where
  | infoArts3And4 | riskManagementPlan | selfDeclaration | certificate | permit | emsAssessment
  deriving DecidableEq, Repr

def publicItems : List PublicItem :=
  [.infoArts3And4, .riskManagementPlan, .selfDeclaration, .certificate, .permit, .emsAssessment]

theorem publicItems_count : publicItems.length = 6 := rfl

/-- Art. 11(2): the Annex I, para. 1(b) information of a risk management plan is never
    disclosed; other parts of points (a) and (b) may be withheld for safety or for an
    Art. 4(2) Directive 2003/4 interest. -/
def disclosed (annexI1b safetyOrInterest : Bool) (item : PublicItem) : Bool :=
  if annexI1b then false
  else if safetyOrInterest && (item == .infoArts3And4 || item == .riskManagementPlan) then false
  else true

theorem annex_part_never : disclosed true false .riskManagementPlan = false := rfl

theorem safety_withheld : disclosed false true .infoArts3And4 = false := rfl

/-- Art. 11(2): the safety ground does not reach certificates (points (a) and (b) only). -/
theorem certificate_still_public : disclosed false true .certificate = true := rfl

/-- Art. 11(3) and (4): the Commission publishes the list of national websites and the list of
    authorised representatives of non-EU carriers. -/
def commissionLists : List String := ["national websites", "authorised representatives"]

theorem commissionLists_count : commissionLists.length = 2 := rfl

end EuLaw.Chemicals.PlasticPellets
