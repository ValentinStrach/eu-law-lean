import EuLawLean.Health.CentralisedScope
import EuLawLean.MDR.Classification
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Institutions.Voting

/-!
# Health Technology Assessment Regulation (EU) 2021/2282

Regulation (EU) 2021/2282 of the European Parliament and of the Council of 15 December 2021 on
health technology assessment and amending Directive 2011/24/EU (OJ L 458, 22.12.2021, p. 1),
ELI http://data.europa.eu/eli/reg/2021/2282/oj.

Version used: the original text 32021R2282. CELLAR records no amending act and no corrigendum,
so the text read is the text in force. No judgment of the Court of Justice is linked to the act
by CELLAR, and none is cited. Pending proposals were not checked against their text; none is
modelled.

Reused modules: the scope of the centralised procedure (`Health/CentralisedScope`, Reg 726/2004
Art. 3(1) and (2)(a), with the ATMP and orphan designation flags of its `Product`), the device
classes of the MDR (`MDR/Classification`, Reg 2017/745 Art. 51), the working-day counter of
`Competition/MergerProcedure`, the periods of Reg 1182/71 (`Time/Reg1182_71`) and the Council
voting rules (`Institutions/Voting`, Art. 16(4) TEU and Art. 238 TFEU).

## Checked figures and rules
* Art. 3(4), (5): the Coordination Group acts by consensus; failing that, by a simple majority of
  the Member States, one vote each; the annual work programme, the annual report and the
  strategic direction (Art. 3(7)(b), (c)) need a qualified majority (Art. 16(4) TEU,
  Art. 238(3)(a) TFEU).
* Art. 6(1), (2), (4), (5): annual work programme adopted at the latest by 30 November for the
  following calendar year; annual report at the latest by 28 February on the preceding year.
* Art. 7(1)(a), (2): medicinal products of Art. 3(1) and 3(2)(a) of Reg 726/2004 whose
  centralised application, compliant with Art. 8(3) of Directive 2001/83/EC, is submitted after
  12 January 2025 (declared new active substance with a cancer indication, and ATMPs under
  Reg 1394/2007), 13 January 2028 (orphan designation under Reg 141/2000) or 13 January 2030
  (all others). Art. 7(1)(b): variations for a new therapeutic indication of a product with a
  published joint clinical assessment report. Art. 7(1)(c), (d): class IIb and III medical
  devices with an expert panel opinion (MDR Art. 54) and class D in vitro diagnostic devices
  with expert panel views (IVDR Art. 48(6)), if selected. Art. 7(3): an implementing decision
  may set an earlier date. Art. 7(4): selection after 12 January 2025, at least every two years,
  on one or more of six criteria.
* Art. 8(4), (5): assessor and co-assessor from different Member States, other than the
  assessor and co-assessor of a prior joint scientific consultation unless exceptionally
  justified and approved by the Coordination Group. Art. 8(6): the assessment scope covers
  patient population, interventions, comparators and health outcomes.
* Art. 9(3), (4): dossier requirements (complete, appropriately analysed, well structured,
  documented) and Annex I or II information.
* Art. 10(1): dossier deadline at the latest 45 days before the envisaged CHMP opinion.
  Art. 10(3): no national resubmission, except early access programmes. Art. 10(4) to (6):
  first request, second request, discontinuation; Art. 13(1)(d) does not apply after
  discontinuation. Art. 10(7): re-initiation at the latest six months after the submission
  deadline.
* Art. 11(1)(a): for medicinal products the Coordination Group endorses the draft reports no
  later than 30 days following the Commission decision granting the marketing authorisation.
  Art. 11(5): the developer only signals technical or factual inaccuracies and confidential
  information, and does not comment on the results.
* Art. 12(2) to (5): endorsement by consensus or, failing it, with divergent opinions (deemed
  endorsed); procedural review by the Commission within 10 working days; publication on the
  public webpage, or on the secure intranet if the re-endorsed reports are still not compliant.
* Art. 13(1), (2): national HTA duties (due consideration, annexing dossier and report, no
  national request of data submitted at Union level, sharing); information on the national HTA
  within 30 days from its completion.
* Art. 14(1), (2): updates required where the report specified it and evidence is available;
  optional on request of a member with new clinical evidence.
* Art. 16(2): a technology is eligible for joint scientific consultation if likely to undergo a
  joint clinical assessment and its studies are still in the planning stage. Art. 17(2): the
  request for EMA scientific advice is made when the joint scientific consultation is requested.
  Art. 17(3): selection on six criteria when eligible requests exceed the planned number.
  Art. 17(4): answer within 15 working days after the end of the request period. Art. 18(3):
  assessor and co-assessor from different Member States. Art. 19(2): outcome document sent at
  the latest 10 working days after it is finalised.
* Art. 24: national assessment report shared within 30 days after completion.
* Art. 31(1), (2): Commission report by 13 January 2028; Member State reports by
  13 January 2027. Art. 32(2): delegation from 11 January 2022. Art. 34(1): implementing acts
  by the date of application.
* Art. 36: entry into force on the twentieth day following publication (11 January 2022);
  application from 12 January 2025.

## Assumptions
* Art. 7(1)(a) says "submitted ... after the relevant dates"; read literally, an application
  submitted on 12 January 2025 (or 13 January 2028, 13 January 2030) is not covered.
* Art. 7(1)(a): compliance with Art. 8(3) of Directive 2001/83/EC is an input; it is taken to
  exclude generic, hybrid and biosimilar applications (Arts. 10 to 10c of that Directive).
* Art. 7(2): a product falling under both point (a) and point (b) (an orphan oncology product or
  an orphan ATMP) is covered from the point (a) date; point (c) covers only the rest.
* Art. 7(1)(a): Art. 3(1) and 3(2)(a) of Reg 726/2004 are read with the old Annex (as modelled in
  `Scope.mandatoryOld`) at every date; the references to Reg 726/2004 after the 2026
  pharmaceutical package applies are not re-mapped.
* Art. 7(2)(a): "the therapeutic indication is the treatment of cancer" is met if one of the
  indications is cancer.
* Art. 10(1): "45 days prior to" the CHMP opinion is counted backwards in calendar days, without
  the Reg 1182/71 extension (which only runs forwards).
* Art. 10(5), (6): an untimely first submission is followed by the second request, as an
  incomplete one is; the joint clinical assessment is discontinued only after the second request.
* Arts. 10(7), 11(1)(a), 13(2), 24: forward periods follow Reg 1182/71 (`periodEnd`). Working-day
  periods (Arts. 12(3), 17(4), 19(2)) start on the day after the event and end on the last
  working day, with the counter of `Competition/MergerProcedure`.
* Art. 3(5): the Coordination Group comprises every Member State, so the qualified majority is
  that of Art. 16(4) TEU on a ballot of all of them (`Institutions.Qmv`); absent members abstain.
* Art. 12(3): an objection of the Commission after 10 working days is ignored, and the reports
  are published.
* Art. 13(1): the duties apply once a joint clinical assessment has been initiated; point (c)
  only once a report is published; point (b) only if a dossier was submitted.
* Qualitative duties (Art. 9(3), Art. 13(1)(a), (e)) are Boolean inputs.

Not modelled: Arts. 1, 2, 4, 5, 15, 20 to 23, 25 to 30, 33 and 35, the content of the reports
(Art. 9(1)), Art. 10(8) (requests for updates after re-initiation), the procedure of
Arts. 11(2) to (4), 11(6), 18 other than para. 3, the expert panel half of Art. 17(2), and
Annexes I and II.
-/

namespace EuLaw.Health.HTA

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health

/-! ## Dates (Arts. 7(2), 31, 32(2), 34(1), 36) -/

/-- Art. 36(1): publication in OJ L 458, 22.12.2021, from which entry into force is counted. -/
def published : Date := ⟨2021, 12, 22⟩

/-- Art. 36(1): entry into force on the twentieth day following publication; Art. 32(2): the
    delegation of power runs from that date. -/
def inForce : Date := ⟨2022, 1, 11⟩

/-- Art. 36(2): the Regulation applies from 12 January 2025. -/
def appliesFrom : Date := ⟨2025, 1, 12⟩

/-- Art. 7(2)(a): 12 January 2025, for oncology products with a new active substance and ATMPs. -/
def cancerAtmpDate : Date := ⟨2025, 1, 12⟩

/-- Art. 7(2)(b): 13 January 2028, for designated orphan medicinal products. -/
def orphanDate : Date := ⟨2028, 1, 13⟩

/-- Art. 7(2)(c): 13 January 2030, for the other medicinal products of Art. 7(1)(a). -/
def allMedicinesDate : Date := ⟨2030, 1, 13⟩

/-- Art. 31(2): Member States report to the Commission no later than 13 January 2027. -/
def memberStateReportDue : Date := ⟨2027, 1, 13⟩

/-- Art. 31(1): the Commission reports no later than 13 January 2028. -/
def commissionReportDue : Date := ⟨2028, 1, 13⟩

/-- Art. 34(1): the implementing acts of Arts. 15, 20, 25 and 26 are adopted at the latest by the
    date of application. -/
def implementingActsDue : Date := appliesFrom

/-- Art. 36(1): the twentieth day following publication is 11 January 2022. -/
theorem inForce_eq : published.addDays 20 = inForce := by decide

/-- Art. 7(2): the three dates are in increasing order, the first being the date of application
    (Art. 36(2)). -/
theorem phaseDates_ordered :
    appliesFrom = cancerAtmpDate ∧ cancerAtmpDate < orphanDate ∧ orphanDate < allMedicinesDate := by
  decide

/-! ## Council-style voting in the Coordination Group (Art. 3(4), (5)) -/

/-- Art. 3(5), Art. 3(7)(b), (c): the kind of decision taken by the Coordination Group. -/
inductive DecisionKind where
  /-- Art. 3(7)(b), Art. 6(1): annual work programme. -/
  | annualWorkProgramme
  /-- Art. 3(7)(b), Art. 6(4): annual report. -/
  | annualReport
  /-- Art. 3(7)(c): strategic direction for the subgroups. -/
  | strategicDirection
  /-- Art. 3(4): any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(5): the decisions that need a qualified majority when consensus fails. -/
def DecisionKind.qualified : DecisionKind → Bool
  | .other => false
  | _ => true

/-- Art. 3(4), (5): a decision is adopted by consensus or, failing it, by a simple majority of
    the Member States (one vote each) or, for the Art. 3(5) decisions, by a qualified majority.
    The ballot lists every Member State with its population. -/
def adopts (k : DecisionKind) (consensus : Bool) (b : Institutions.Ballot) : Bool :=
  consensus ||
    (if k.qualified then decide (Institutions.Qmv b) else decide (Institutions.SimpleMajority b))

/-- Art. 3(4): consensus always suffices. -/
theorem consensus_adopts (k : DecisionKind) (b : Institutions.Ballot) : adopts k true b = true := by
  simp [adopts]

/-- Art. 3(4), (5): with 27 Member States, a qualified majority is also a simple majority, so
    every decision adopted under Art. 3(5) would also pass under Art. 3(4). -/
theorem qmv_simpleMajority (b : Institutions.Ballot) (h : Institutions.members b = 27)
    (hq : Institutions.Qmv b) : Institutions.SimpleMajority b := by
  unfold Institutions.Qmv Institutions.QmvConditions at hq
  unfold Institutions.SimpleMajority
  rw [h] at hq ⊢
  rcases hq with ⟨h1, _, _⟩ | h1 <;> omega

/-- Helper for Art. 3(4), (5): 14 small Member States in favour, 13 larger ones against. -/
def smallStatesBallot : Institutions.Ballot :=
  List.replicate 14 (1, .inFavour) ++ List.replicate 13 (10, .against)

/-- Art. 3(4), (5), counterexample: a simple majority of 14 Member States adopts an ordinary
    decision but not the annual work programme. -/
theorem simple_not_qualified :
    adopts .other false smallStatesBallot = true ∧
      adopts .annualWorkProgramme false smallStatesBallot = false := by
  decide

/-! ## Annual work programme and report (Art. 6) -/

/-- Art. 6(1), (2): the work programme for calendar year `y` is adopted at the latest by
    30 November of year `y - 1`. -/
def workProgrammeDue (y : Nat) : Date := ⟨y - 1, 11, 30⟩

/-- Art. 6(4), (5): the annual report on calendar year `y` is adopted at the latest by
    28 February of year `y + 1`. -/
def annualReportDue (y : Nat) : Date := ⟨y + 1, 2, 28⟩

/-! ## Medicinal products subject to joint clinical assessment (Art. 7(1)(a), (b), (2), (3)) -/

/-- Art. 7(1)(a): an application for a marketing authorisation. -/
structure MedicinalApplication where
  /-- Facts of the product, reused from the scope of the centralised procedure (Reg 726/2004). -/
  product : Scope.Product
  /-- Date of submission of the application. -/
  submitted : Date
  /-- Art. 7(1)(a): submitted in accordance with Reg 726/2004 (centralised procedure). -/
  centralised : Bool := true
  /-- Art. 7(1)(a): the application complies with Art. 8(3) of Directive 2001/83/EC. -/
  fullDossier : Bool := true
  /-- Art. 7(2)(a): the applicant declares that the product contains a new active substance. -/
  declaresNewSubstance : Bool := false
  /-- Art. 7(3): an earlier date set by a Commission implementing decision, if any. -/
  earlierDate : Option Date := none

/-- Art. 7(1)(a): the product is one referred to in Art. 3(1) (Annex) or Art. 3(2)(a) (new active
    substance) of Reg 726/2004; Art. 3(2)(b) and 3(3) products are not included. -/
def inReg726Scope (a : MedicinalApplication) : Bool :=
  Scope.mandatoryOld a.product a.submitted || a.product.newOn reg726InForce

/-- Art. 7(2)(a): a declared new active substance with a cancer indication, or an ATMP. -/
def pointA (a : MedicinalApplication) : Bool :=
  (a.declaresNewSubstance && a.product.indications.contains .cancer) || a.product.atmp

/-- Art. 7(2): the date after which applications are covered; point (a) prevails for orphan
    oncology products and orphan ATMPs. -/
def phaseDate (a : MedicinalApplication) : Date :=
  if pointA a then cancerAtmpDate
  else if a.product.orphanDesignated then orphanDate
  else allMedicinesDate

/-- Art. 7(3): the date that applies, taking an earlier implementing decision into account. -/
def startDate (a : MedicinalApplication) : Date :=
  match a.earlierDate with
  | none => phaseDate a
  | some e => Date.earlier e (phaseDate a)

/-- Art. 7(1)(a), (2), (3): the medicinal product is subject to joint clinical assessment. -/
def jcaRequired (a : MedicinalApplication) : Bool :=
  a.centralised && a.fullDossier && inReg726Scope a && decide (startDate a < a.submitted)

/-- Art. 7(1)(b): a variation granted for a new therapeutic indication of a product with a
    published joint clinical assessment report. -/
def variationJcaRequired (reportPublished newIndication : Bool) : Bool :=
  reportPublished && newIndication

/-- Art. 7(2), Art. 36(2): no medicinal product is covered before the date of application. -/
theorem appliesFrom_le_phaseDate (a : MedicinalApplication) : appliesFrom ≤ phaseDate a := by
  unfold phaseDate
  split
  · decide
  · split <;> decide

/-- Art. 7(2)(c): every product in Art. 7(1)(a) is covered at the latest after 13 January 2030. -/
theorem phaseDate_le_all (a : MedicinalApplication) : phaseDate a ≤ allMedicinesDate := by
  unfold phaseDate
  split
  · decide
  · split <;> decide

/-- Art. 7(3): an implementing decision can only bring the date forward. -/
theorem startDate_le_phaseDate (a : MedicinalApplication) : startDate a ≤ phaseDate a := by
  unfold startDate
  split
  · exact Nat.le_refl _
  · exact Date.earlier_le_right _ _

/-- Art. 7(2)(a): an ATMP is covered from 12 January 2025, even if designated as orphan. -/
theorem atmp_2025 (a : MedicinalApplication) (h : a.product.atmp = true) :
    phaseDate a = cancerAtmpDate := by
  simp [phaseDate, pointA, h]

/-- Art. 7(2)(a), (b): an orphan oncology product with a declared new active substance is
    covered from 12 January 2025, not 13 January 2028. -/
theorem orphan_oncology_2025 (a : MedicinalApplication) (h1 : a.declaresNewSubstance = true)
    (h2 : a.product.indications.contains .cancer = true) : phaseDate a = cancerAtmpDate := by
  unfold phaseDate pointA
  rw [h1, h2]
  simp

/-- Art. 7(2)(b): any other orphan product is covered from 13 January 2028. -/
theorem orphan_2028 (a : MedicinalApplication) (h1 : pointA a = false)
    (h2 : a.product.orphanDesignated = true) : phaseDate a = orphanDate := by
  simp [phaseDate, h1, h2]

/-- Art. 7(1)(a): an application not complying with Art. 8(3) of Directive 2001/83/EC (generic,
    hybrid, biosimilar) is never subject to joint clinical assessment. -/
theorem not_full_excluded (a : MedicinalApplication) (h : a.fullDossier = false) :
    jcaRequired a = false := by
  simp [jcaRequired, h]

/-- Art. 7(1)(a): a covered product stays covered if submitted later (and still within
    Art. 3(1) or 3(2)(a) of Reg 726/2004). -/
theorem jcaRequired_later (a : MedicinalApplication) (d : Date) (hd : a.submitted ≤ d)
    (h : jcaRequired a = true) (h726 : inReg726Scope { a with submitted := d } = true) :
    jcaRequired { a with submitted := d } = true := by
  simp only [jcaRequired, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, _⟩, h4⟩ := h
  refine ⟨⟨⟨h1, h2⟩, h726⟩, ?_⟩
  have e1 : (startDate a).toDays < a.submitted.toDays := h4
  have e2 : a.submitted.toDays ≤ d.toDays := hd
  show (startDate a).toDays < d.toDays
  omega

/-- Art. 7(2)(a), witness: a new oncology substance submitted on 3 March 2025. -/
def oncologyNAS : MedicinalApplication :=
  { product := { indications := [.cancer] }, submitted := ⟨2025, 3, 3⟩,
    declaresNewSubstance := true }

/-- Art. 7(2)(b), counterexample: an orphan product for another disease, same date. -/
def orphanOther : MedicinalApplication :=
  { product := { orphanDesignated := true }, submitted := ⟨2025, 3, 3⟩ }

/-- Art. 7(2): non-vacuity and phasing: in March 2025 the oncology substance is covered, the
    orphan product is not; the orphan product submitted in February 2028 is. -/
theorem phasing_witness :
    jcaRequired oncologyNAS = true ∧ jcaRequired orphanOther = false ∧
      jcaRequired { orphanOther with submitted := ⟨2028, 2, 1⟩ } = true := by
  decide

/-- Art. 7(1)(a), (2)(a): the literal "after": an application submitted on 12 January 2025
    itself is not covered. -/
theorem boundary_excluded : jcaRequired { oncologyNAS with submitted := ⟨2025, 1, 12⟩ } = false := by
  decide

/-! ## Medical devices and in vitro diagnostic medical devices (Art. 7(1)(c), (d), (4)) -/

/-- Art. 7(1)(d): classes of in vitro diagnostic medical devices under Art. 47 of Reg 2017/746. -/
inductive IvdClass where
  /-- Class A. -/
  | A
  /-- Class B. -/
  | B
  /-- Class C. -/
  | C
  /-- Class D (highest risk). -/
  | D
  deriving DecidableEq, Repr

/-- Art. 7(1)(c), (d): a device, with its risk class. -/
inductive Device where
  /-- A medical device classified under Art. 51 of Reg 2017/745. -/
  | medical (cls : MDR.DeviceClass)
  /-- An in vitro diagnostic medical device classified under Art. 47 of Reg 2017/746. -/
  | inVitro (cls : IvdClass)
  deriving DecidableEq, Repr

/-- Art. 7(1)(c), (d): only class IIb and III medical devices and class D in vitro diagnostic
    devices may be selected. -/
def Device.eligibleClass : Device → Bool
  | .medical .IIb | .medical .III | .inVitro .D => true
  | _ => false

/-- Art. 7(4)(a) to (f): the selection criteria. -/
structure SelectionCriteria where
  /-- Art. 7(4)(a): unmet medical needs. -/
  unmetNeed : Bool := false
  /-- Art. 7(4)(b): first in class. -/
  firstInClass : Bool := false
  /-- Art. 7(4)(c): potential impact on patients, public health or healthcare systems. -/
  impact : Bool := false
  /-- Art. 7(4)(d): software using artificial intelligence, machine learning or algorithms. -/
  artificialIntelligence : Bool := false
  /-- Art. 7(4)(e): significant cross-border dimension. -/
  crossBorder : Bool := false
  /-- Art. 7(4)(f): major Union-wide added value. -/
  unionAddedValue : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(4): "one or more of the following criteria". -/
def SelectionCriteria.any (c : SelectionCriteria) : Bool :=
  c.unmetNeed || c.firstInClass || c.impact || c.artificialIntelligence || c.crossBorder ||
    c.unionAddedValue

/-- Art. 7(4): a selection decision is lawful if adopted after 12 January 2025 on at least one
    criterion. -/
def selectionValid (decision : Date) (c : SelectionCriteria) : Bool :=
  decide (cancerAtmpDate < decision) && c.any

/-- Art. 7(4): the next selection decision is due at the latest two years after the previous one. -/
def nextSelectionDue (previous : Date) : Date := previous.addMonths 24

/-- Art. 7(1)(c), (d), (4): a device case. -/
structure DeviceCase where
  /-- The device and its class. -/
  device : Device
  /-- Art. 7(1)(c): scientific opinion of the expert panel under Art. 54 of Reg 2017/745;
      Art. 7(1)(d): views of the expert panel under Art. 48(6) of Reg 2017/746. -/
  expertPanel : Bool
  /-- Art. 7(4): the selection decision covering the device (date and criteria), if any. -/
  selection : Option (Date × SelectionCriteria) := none
  deriving Repr

/-- Art. 7(1)(c), (d): the device is subject to joint clinical assessment. -/
def deviceJcaRequired (c : DeviceCase) : Bool :=
  c.device.eligibleClass && c.expertPanel &&
    (match c.selection with
     | none => false
     | some (d, crit) => selectionValid d crit)

/-- Art. 7(1)(c): a class IIa (or class I) medical device is never subject to joint clinical
    assessment. -/
theorem lowClass_excluded (e : Bool) (s : Option (Date × SelectionCriteria)) :
    deviceJcaRequired ⟨.medical .IIa, e, s⟩ = false ∧
      deviceJcaRequired ⟨.medical .I, e, s⟩ = false := by
  simp [deviceJcaRequired, Device.eligibleClass]

/-- Art. 7(1)(c), (4): without a selection decision, even a class III device is not covered. -/
theorem unselected_excluded (dev : Device) (e : Bool) :
    deviceJcaRequired ⟨dev, e, none⟩ = false := by
  simp [deviceJcaRequired]

/-- Art. 7(4): a selection without any criterion is not lawful. -/
theorem selection_needs_criterion (d : Date) (c : SelectionCriteria) (h : c.any = false) :
    selectionValid d c = false := by
  simp [selectionValid, h]

/-! ## Initiation and dossier (Arts. 8 and 9) -/

/-- Art. 8(4), (5): appointment of the assessor and co-assessor (persons and Member States are
    identified by numbers). -/
structure Appointment where
  /-- The assessor. -/
  assessor : Nat
  /-- The co-assessor. -/
  coAssessor : Nat
  /-- Member State of the assessor. -/
  assessorState : Nat
  /-- Member State of the co-assessor. -/
  coAssessorState : Nat
  /-- Art. 8(4): assessor and co-assessor of a prior joint scientific consultation (Art. 18(3)). -/
  jscTeam : List Nat := []
  /-- Art. 8(5): exceptional circumstances, justified and approved by the Coordination Group. -/
  exceptionApproved : Bool := false
  deriving Repr

/-- Art. 8(4), (5): the appointment is lawful. -/
def Appointment.valid (a : Appointment) : Bool :=
  a.assessorState != a.coAssessorState &&
    ((!a.jscTeam.contains a.assessor && !a.jscTeam.contains a.coAssessor) || a.exceptionApproved)

/-- Art. 8(4): assessor and co-assessor from the same Member State are never lawful, even with
    an Art. 8(5) exception. -/
theorem sameState_invalid (a : Appointment) (h : a.assessorState = a.coAssessorState) :
    a.valid = false := by
  simp [Appointment.valid, h]

/-- Art. 8(5): reusing the joint scientific consultation assessor needs the exception. -/
theorem jsc_reuse_needs_exception (a : Appointment) (h1 : a.jscTeam.contains a.assessor = true)
    (h2 : a.exceptionApproved = false) : a.valid = false := by
  unfold Appointment.valid
  rw [h1, h2]
  simp

/-- Art. 8(6)(a) to (d): the parameters of the assessment scope (PICO). -/
structure AssessmentScope where
  /-- Art. 8(6)(a): patient populations. -/
  populations : List String
  /-- Art. 8(6)(b): interventions. -/
  interventions : List String
  /-- Art. 8(6)(c): comparators. -/
  comparators : List String
  /-- Art. 8(6)(d): health outcomes. -/
  outcomes : List String
  deriving Repr

/-- Art. 8(6): the scope sets at least one parameter of each of the four kinds. -/
def AssessmentScope.complete (s : AssessmentScope) : Bool :=
  !s.populations.isEmpty && !s.interventions.isEmpty && !s.comparators.isEmpty &&
    !s.outcomes.isEmpty

/-- Art. 9(3), (4): the qualities of the dossier. -/
structure Dossier where
  /-- Art. 9(3)(a): complete with regard to the available studies and data. -/
  complete : Bool
  /-- Art. 9(3)(b): analysed with appropriate methods for all research questions. -/
  analysed : Bool
  /-- Art. 9(3)(c): well structured and transparent presentation. -/
  structured : Bool
  /-- Art. 9(3)(d): underlying documentation included. -/
  documented : Bool
  /-- Art. 9(4): the information of Annex I (medicinal products) or Annex II (devices). -/
  annexInformation : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3), (4): the dossier meets the requirements. -/
def Dossier.compliant (d : Dossier) : Bool :=
  d.complete && d.analysed && d.structured && d.documented && d.annexInformation

/-! ## Obligations of developers (Art. 10) -/

/-- Art. 10(1): the latest lawful submission deadline, 45 days before the envisaged CHMP opinion. -/
def latestDeadline (chmpOpinion : Date) : Date := Date.ofDays (chmpOpinion.toDays - 45)

/-- Art. 10(1): a deadline set in the first request is lawful if at least 45 days before the
    envisaged CHMP opinion. -/
def deadlineLawful (deadline chmpOpinion : Date) : Bool :=
  decide (deadline.toDays + 45 ≤ chmpOpinion.toDays)

/-- Art. 10(1): the latest deadline is itself lawful. -/
theorem latestDeadline_lawful (o : Date) (h : 45 ≤ o.toDays) :
    deadlineLawful (latestDeadline o) o = true := by
  unfold deadlineLawful latestDeadline
  rw [(Date.ofDays_spec _).2]
  simp only [decide_eq_true_eq]
  omega

/-- Art. 10(3): the developer may submit at national level evidence already submitted at Union
    level only in reply to a request under an early access programme. -/
def nationalSubmissionAllowed (alreadyAtUnionLevel earlyAccessRequest : Bool) : Bool :=
  !alreadyAtUnionLevel || earlyAccessRequest

/-- Art. 10(1), (5): a submission of the dossier. -/
structure Submission where
  /-- Submitted within the deadline (Art. 10(1)) or the Art. 15 timeframe (Art. 10(5)). -/
  timely : Bool
  /-- Meets Art. 9(2), (3) and (4). -/
  compliant : Bool
  deriving DecidableEq, Repr

/-- Art. 10(4), (6): the submission is timely and compliant. -/
def Submission.ok (s : Submission) : Bool := s.timely && s.compliant

/-- Art. 10(4) to (6): where the assessment stands after the dossier submissions. -/
inductive DossierOutcome where
  /-- Art. 10(4): the dossier is made available to the Coordination Group. -/
  | proceeds
  /-- Art. 10(5): the second request has been made and is awaited. -/
  | awaitingSecond
  /-- Art. 10(6): the joint clinical assessment is discontinued. -/
  | discontinued
  deriving DecidableEq, Repr

/-- Art. 10(4) to (6): outcome of the first submission and, if requested, the second one. -/
def dossierOutcome (first : Submission) (second : Option Submission) : DossierOutcome :=
  if first.ok then .proceeds
  else match second with
    | none => .awaitingSecond
    | some s => if s.ok then .proceeds else .discontinued

/-- Art. 10(6): discontinuation only after two failed submissions. -/
theorem discontinued_iff (f s : Submission) :
    dossierOutcome f (some s) = .discontinued ↔ f.ok = false ∧ s.ok = false := by
  unfold dossierOutcome
  cases h1 : f.ok <;> cases h2 : s.ok <;> simp [h2]

/-- Art. 10(4): a first submission that is timely and compliant proceeds, whatever follows. -/
theorem first_ok_proceeds (f : Submission) (h : f.ok = true) (s : Option Submission) :
    dossierOutcome f s = .proceeds := by
  simp [dossierOutcome, h]

/-- Art. 10(7): the last day for re-initiating a discontinued assessment, six months after the
    submission deadline (Reg 1182/71). -/
def reinitiationEnd (hol : List Date) (deadline : Date) : Nat :=
  periodEnd hol deadline (.months 6)

/-- Art. 10(7): the Coordination Group may re-initiate a discontinued assessment once it has
    received the evidence through Art. 13(1)(e) and the Commission has confirmed Art. 9(2) to (4). -/
def mayReinitiate (hol : List Date) (deadline : Date) (evidenceReceived confirmed : Bool)
    (d : Date) : Bool :=
  evidenceReceived && confirmed && decide (d.toDays ≤ reinitiationEnd hol deadline)

/-! ## Assessment and finalisation (Arts. 11 and 12) -/

/-- Art. 11(1)(a): last day for endorsing the draft reports on a medicinal product, 30 days
    following the Commission decision granting the marketing authorisation (Reg 1182/71). -/
def endorsementDeadline (hol : List Date) (maDecision : Date) : Nat :=
  periodEnd hol maDecision (.days 30)

/-- Art. 11(1)(a), Reg 1182/71 Art. 3(4): the deadline is a working day. -/
theorem endorsementDeadline_isWorking (hol : List Date) (m : Date) :
    isWorkingDay hol (endorsementDeadline hol m) = true :=
  periodEnd_isWorking hol m _

/-- Art. 11(1)(a): the deadline is at least 30 days after the decision. -/
theorem endorsementDeadline_after (hol : List Date) (m : Date) :
    m.toDays + 30 ≤ endorsementDeadline hol m :=
  days_le_periodEnd hol m 30

/-- Arts. 10(1) and 11(1)(a), deadlines in order: with a lawful dossier deadline and a marketing
    authorisation decision after the CHMP opinion, the endorsement deadline comes at least
    75 days after the dossier deadline. -/
theorem deadlines_in_order (hol : List Date) (dl op ma : Date) (h1 : deadlineLawful dl op = true)
    (h2 : op ≤ ma) : dl.toDays + 75 ≤ endorsementDeadline hol ma := by
  have h3 := endorsementDeadline_after hol ma
  have h4 : op.toDays ≤ ma.toDays := h2
  simp only [deadlineLawful, decide_eq_true_eq] at h1
  omega

/-- Art. 11(5): what the developer may raise on the draft reports. -/
inductive DeveloperComment where
  /-- A purely technical inaccuracy. -/
  | technicalInaccuracy
  /-- A purely factual inaccuracy. -/
  | factualInaccuracy
  /-- Information it considers confidential, with a justification. -/
  | confidentiality
  /-- A comment on the results of the draft assessment. -/
  | results
  deriving DecidableEq, Repr

/-- Art. 11(5): comments on the results are not allowed. -/
def DeveloperComment.admissible : DeveloperComment → Bool
  | .results => false
  | _ => true

/-- Art. 12(2): how the revised draft reports are endorsed. -/
inductive Endorsement where
  /-- By consensus. -/
  | consensus
  /-- Without consensus: divergent scientific opinions are incorporated and the reports are
      deemed endorsed (derogation from Art. 3(4)). -/
  | withDivergentOpinions
  deriving DecidableEq, Repr

/-- Art. 12(2): the endorsement; there is no vote and no rejection. -/
def endorse (consensus : Bool) : Endorsement :=
  if consensus then .consensus else .withDivergentOpinions

/-- Art. 12(3): last day of the Commission's procedural review, 10 working days after receipt of
    the endorsed reports. -/
def reviewDeadline (hol : List Date) (receipt : Date) : Nat :=
  Competition.MergerProcedure.addWorkingDays hol receipt.toDays 10

/-- Art. 12(3): the Commission objects in time if it concludes on non-compliance within the
    10 working days. -/
def timelyObjection (hol : List Date) (receipt : Date) : Option Date → Bool
  | none => false
  | some d => decide (d.toDays ≤ reviewDeadline hol receipt)

/-- Art. 12(3): the review period lasts at least 10 calendar days (in fact 14 without holidays). -/
theorem reviewDeadline_after (hol : List Date) (r : Date) : r.toDays + 10 ≤ reviewDeadline hol r :=
  Competition.MergerProcedure.add_le_addWorkingDays hol r.toDays 10

/-- Art. 12(4), (5): where the reports end up. -/
inductive Publication where
  /-- Art. 12(4): publicly accessible webpage of the IT platform. -/
  | publicWebpage
  /-- Art. 12(5): secure intranet of the IT platform, with the procedural review. -/
  | secureIntranet
  /-- Art. 12(3): re-endorsement by the Coordination Group is awaited. -/
  | pendingReendorsement
  deriving DecidableEq, Repr

/-- Art. 12(3) to (5): `objection` is a timely objection on the endorsed reports; `second` is
    the result of the review of the re-endorsed reports (`true` if still not compliant). -/
def publication (objection : Bool) (second : Option Bool) : Publication :=
  if !objection then .publicWebpage
  else match second with
    | none => .pendingReendorsement
    | some false => .publicWebpage
    | some true => .secureIntranet

/-- Art. 12(3), (4): without a timely objection, the reports are published. -/
theorem noObjection_published (s : Option Bool) : publication false s = .publicWebpage := by
  simp [publication]

/-- Art. 12(3) to (5): after re-endorsement the reports are always made available, publicly or
    on the intranet; there is no third review. -/
theorem reendorsed_available (o b : Bool) : publication o (some b) ≠ .pendingReendorsement := by
  cases o <;> cases b <;> simp [publication]

/-! ## Member States (Arts. 13 and 24) -/

/-- Art. 13(1): the state of the joint clinical assessment when the national HTA is carried out. -/
inductive JcaStatus where
  /-- No joint clinical assessment initiated. -/
  | notInitiated
  /-- Initiated, no report yet. -/
  | initiated
  /-- Reports published. -/
  | published
  /-- Discontinued under Art. 10(6). -/
  | discontinued
  deriving DecidableEq, Repr

/-- Art. 13(1): a national HTA of a health technology. -/
structure NationalHTA where
  /-- State of the joint clinical assessment. -/
  status : JcaStatus
  /-- Art. 13(1)(a): due consideration of the reports and the IT platform information. -/
  dueConsideration : Bool := true
  /-- Art. 10(2): a dossier was submitted at Union level. -/
  dossierSubmitted : Bool := true
  /-- Art. 13(1)(b): the dossier is annexed to the national documentation. -/
  annexedDossier : Bool := true
  /-- Art. 13(1)(c): the published report is annexed to the national HTA report. -/
  annexedReport : Bool := true
  /-- Art. 13(1)(d): the Member State requested evidence already submitted at Union level. -/
  requestedUnionData : Bool := false
  /-- Art. 13(1)(e): evidence received nationally was shared at once on the IT platform. -/
  sharedReceivedData : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13(1), with Art. 10(6): the national HTA complies. -/
def NationalHTA.compliant (n : NationalHTA) : Bool :=
  n.status == .notInitiated ||
    (n.dueConsideration && (!n.dossierSubmitted || n.annexedDossier) &&
      (n.status != .published || n.annexedReport) &&
      (n.status == .discontinued || !n.requestedUnionData) && n.sharedReceivedData)

/-- Art. 10(6): after discontinuation, Art. 13(1)(d) does not apply: a national request for the
    evidence does not breach the Regulation. -/
theorem discontinued_request_allowed (n : NationalHTA) (h : n.status = .discontinued) :
    n.compliant = { n with requestedUnionData := false }.compliant := by
  simp [NationalHTA.compliant, h]

/-- Art. 13(1)(d): once a report is published, requesting the evidence nationally is a breach. -/
theorem published_no_request (n : NationalHTA) (h1 : n.status = .published)
    (h2 : n.requestedUnionData = true) : n.compliant = false := by
  simp [NationalHTA.compliant, h1, h2]

/-- Art. 13(2): last day for informing the Coordination Group of a national HTA, 30 days from its
    completion; Art. 24: same for the national assessment report. -/
def nationalInfoDeadline (hol : List Date) (completion : Date) : Nat :=
  periodEnd hol completion (.days 30)

/-! ## Updates (Art. 14) -/

/-- Art. 14(1), (2): whether an update of a joint clinical assessment is carried out. -/
inductive UpdateStatus where
  /-- Art. 14(1): the Coordination Group shall carry it out. -/
  | mandatory
  /-- Art. 14(2): the Coordination Group may carry it out. -/
  | optional
  /-- Neither paragraph applies. -/
  | notProvided
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): the report specified the need and evidence is available; or a member asks
    and new clinical evidence is available. -/
def updateStatus (reportSpecifies evidenceAvailable memberRequest newEvidence : Bool) :
    UpdateStatus :=
  if reportSpecifies && evidenceAvailable then .mandatory
  else if memberRequest && newEvidence then .optional
  else .notProvided

/-! ## Joint scientific consultations (Arts. 16 to 19) -/

/-- Art. 16(2), 17(1): the developer may request a joint scientific consultation if the
    technology is likely to undergo a joint clinical assessment and the studies are still at the
    planning stage. -/
def jscEligible (likelyJca studiesInPlanning : Bool) : Bool := likelyJca && studiesInPlanning

/-- Art. 17(2): for a parallel consultation, the request for EMA scientific advice is made when
    the joint scientific consultation is requested. -/
def parallelRequestValid (jscRequest emaRequest : Date) : Bool :=
  jscRequest.toDays == emaRequest.toDays

/-- Art. 17(3)(a) to (f): the selection criteria for joint scientific consultations. -/
structure JscCriteria where
  /-- Art. 17(3)(a): unmet medical needs. -/
  unmetNeed : Bool := false
  /-- Art. 17(3)(b): first in class. -/
  firstInClass : Bool := false
  /-- Art. 17(3)(c): potential impact on patients, public health or healthcare systems. -/
  impact : Bool := false
  /-- Art. 17(3)(d): significant cross-border dimension. -/
  crossBorder : Bool := false
  /-- Art. 17(3)(e): major Union-wide added value. -/
  unionAddedValue : Bool := false
  /-- Art. 17(3)(f): Union clinical research priorities. -/
  researchPriority : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(3): at least one criterion is met. -/
def JscCriteria.any (c : JscCriteria) : Bool :=
  c.unmetNeed || c.firstInClass || c.impact || c.crossBorder || c.unionAddedValue ||
    c.researchPriority

/-- Art. 17(3): a selection is needed only if eligible requests exceed the planned number. -/
def selectionNeeded (eligible planned : Nat) : Bool := decide (planned < eligible)

/-- Art. 17(4): the Coordination Group answers within 15 working days after the end of the
    request period. -/
def jscAnswerDeadline (hol : List Date) (periodEnd : Date) : Nat :=
  Competition.MergerProcedure.addWorkingDays hol periodEnd.toDays 15

/-- Art. 18(3): assessor and co-assessor of the consultation come from different Member States. -/
def jscAppointmentValid (assessorState coAssessorState : Nat) : Bool :=
  assessorState != coAssessorState

/-- Art. 19(2): the Commission sends the outcome document at the latest 10 working days after
    it is finalised. -/
def outcomeSendDeadline (hol : List Date) (finalised : Date) : Nat :=
  Competition.MergerProcedure.addWorkingDays hol finalised.toDays 10

/-- Art. 16(2): once the studies have left the planning stage, no consultation is possible. -/
theorem jsc_too_late (l : Bool) : jscEligible l false = false := by
  simp [jscEligible]

/-- Art. 17(4): the answer period lasts at least 15 calendar days after the end of the request
    period (21 without holidays). -/
theorem jscAnswerDeadline_after (hol : List Date) (d : Date) :
    d.toDays + 15 ≤ jscAnswerDeadline hol d :=
  Competition.MergerProcedure.add_le_addWorkingDays hol d.toDays 15

/-- Art. 19(2): the outcome document cannot be due before 10 calendar days after finalisation. -/
theorem outcomeSendDeadline_after (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ outcomeSendDeadline hol d :=
  Competition.MergerProcedure.add_le_addWorkingDays hol d.toDays 10

end EuLaw.Health.HTA
