import EuLawLean.Digital.WebAccessibility
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.Comitology

/-!
# Directive (EU) 2016/2102: feedback, facilitation, monitoring, delegation and review in detail

Directive (EU) 2016/2102 on the accessibility of the websites and mobile applications of public
sector bodies, OJ L 327, 2.12.2016, p. 1, ELI <http://data.europa.eu/eli/dir/2016/2102/oj>,
CELEX 32016L2102; text read on CELLAR on 25 December 2026. This module completes
`WebAccessibility.lean` with Arts. 2, 3(2) to (8), 5(3) and (4), 7(1) and (3) to (6), 8(1) to (3)
and (6), 9, 10, 11, 12(1) and (2), and 13.

## Assumptions

* "Within a reasonable period of time" (Art. 7(1)) has no figure in the Directive: the period
  taken as reasonable is an input, in days.
* Art. 8(1), "periodically": the period comes from the methodology (Art. 8(3)(a)), an input.
* Art. 11: since the text only refers to Regulation (EU) No 182/2011, the ballots are decided by
  `Comitology.lean`.
-/

namespace EuLaw.Digital.WebAccessibility

open EuLaw.Time

/-! ## Minimum harmonisation and definitions (Arts. 2, 3) -/

/-- Art. 2: a national level of requirement, as a set of principles or additional demands; it is
allowed if it conforms with Union law and keeps the minimum of the Directive. -/
def nationalLevelAllowed (national : List Principle) (conforms : Bool) : Bool :=
  nationalMeasureAllowed conforms && meetsArt4 principles national

/-- Art. 2: a Member State cannot drop robustness. -/
theorem no_lower_level (c : Bool) :
    nationalLevelAllowed [.perceivable, .operable, .understandable] c = false := by
  cases c <;> decide

/-- Art. 3(2): software and its features. -/
structure Software where
  /-- Application software designed and developed by or on behalf of public sector bodies. -/
  byOrForPublicBody : Bool
  /-- For use by the general public. -/
  forGeneralPublic : Bool
  /-- On mobile devices such as smartphones and tablets. -/
  onMobileDevices : Bool
  /-- Controls the device itself (operating system), or is hardware. -/
  operatingSystemOrHardware : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the software is a mobile application. -/
def Software.isMobileApplication (s : Software) : Bool :=
  s.byOrForPublicBody && s.forGeneralPublic && s.onMobileDevices && !s.operatingSystemOrHardware

/-- Art. 3(3) to (5): the kinds of standard of Regulation (EU) No 1025/2012, Art. 2(1). -/
inductive StandardKind where
  /-- Art. 3(3): any other standard adopted by a recognised standardisation body. -/
  | otherStandard
  /-- Art. 3(4): European standard (point (1)(b)). -/
  | european
  /-- Art. 3(5): harmonised standard (point (1)(c)): a European standard adopted on a request of
      the Commission for the application of Union harmonisation legislation. -/
  | harmonised
  deriving DecidableEq, Repr

/-- Art. 3(4), (5): a harmonised standard is a European standard. -/
def StandardKind.isEuropean : StandardKind → Bool
  | .otherStandard => false
  | _ => true

/-- Arts. 3(5) and 6(1): the standard gives the presumption of Art. 6(1): harmonised, with its
    reference published in the Official Journal. -/
def StandardKind.givesPresumption (k : StandardKind) (referencePublished : Bool) : Bool :=
  k == .harmonised && referencePublished

/-- Art. 3(6): the types of time-based media. -/
inductive TimeBasedMedia where
  | audioOnly | videoOnly | audioVideo | withInteraction
  deriving DecidableEq, Repr

/-- Art. 3(7): an item in a heritage collection. -/
structure HeritageItem where
  /-- Historical, artistic, archaeological, aesthetic, scientific or technical interest. -/
  ofInterest : Bool
  /-- Part of a collection preserved by a cultural institution (library, archive, museum). -/
  inPreservedCollection : Bool
  /-- Privately owned: irrelevant. -/
  privatelyOwned : Bool
  deriving DecidableEq, Repr

/-- Art. 3(7): the good is an item in a heritage collection. -/
def HeritageItem.qualifies (h : HeritageItem) : Bool := h.ofInterest && h.inPreservedCollection

/-- Art. 3(7): ownership does not matter. -/
theorem ownership_irrelevant (i c : Bool) :
    (HeritageItem.mk i c true).qualifies = (HeritageItem.mk i c false).qualifies := rfl

/-- Art. 3(8): measurement data: quantified results on the sample and on the level of
    accessibility. -/
structure MeasurementData where
  /-- Websites tested. -/
  websites : Nat
  /-- Mobile applications tested. -/
  applications : Nat
  /-- Among them, those compliant with Art. 4. -/
  compliant : Nat
  deriving DecidableEq, Repr

/-- Art. 3(8): the level of accessibility measured, in basis points of the sample. -/
def MeasurementData.levelBp (m : MeasurementData) : Nat :=
  m.compliant * 10000 / (m.websites + m.applications)

/-- Art. 3(8): the level never exceeds 100 %. -/
theorem level_le (m : MeasurementData) (h : m.compliant ≤ m.websites + m.applications) :
    m.levelBp ≤ 10000 := by
  unfold MeasurementData.levelBp
  apply Nat.div_le_of_le_mul
  exact Nat.mul_le_mul_right 10000 h

/-! ## Requirements and disproportionate burden (Arts. 4, 5) -/

/-- Arts. 4 and 5(1), (4): the situation of a website or application: principles met, burden
    assessment if any, and the statement. -/
structure Situation where
  met : List Principle
  assessment : Option BurdenAssessment
  statement : Statement
  alternativesAppropriate : Bool
  deriving DecidableEq, Repr

/-- Arts. 4, 5 and 7(1): the public sector body complies: it meets the principles still required
    after the assessment, and its statement is in order. -/
def Situation.compliant (s : Situation) : Bool :=
  match s.assessment with
  | none => meetsArt4 principles s.met && statementCompliant false s.alternativesAppropriate s.statement
  | some a => meetsArt4 (requiredPrinciples a) s.met &&
      statementCompliant (derogationAvailable a) s.alternativesAppropriate s.statement

/-- Arts. 4 and 5: without any assessment all four principles are due. -/
theorem no_assessment_all_due (s : Situation) (h : s.assessment = none)
    (hr : s.met.contains .robust = false) : s.compliant = false := by
  have h' : meetsArt4 principles s.met = false := by
    simp only [meetsArt4, principles, List.all_cons, List.all_nil, hr, Bool.false_and,
      Bool.and_false]
  simp only [Situation.compliant, h, h', Bool.false_and]

/-! ## Feedback and facilitation (Art. 7) -/

/-- Art. 7(1)(b): what a person may send through the feedback mechanism. -/
inductive Feedback where
  /-- Notification of a failure to comply with Art. 4. -/
  | notification
  /-- Request for the information excluded under Art. 1(4) or Art. 5. -/
  | informationRequest
  deriving DecidableEq, Repr

/-- Art. 7(1), last subparagraph: the response to a notification or request. -/
structure Response where
  received : Date
  answered : Option Date
  adequate : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), last subparagraph: adequate and within a reasonable period (`reasonableDays`). -/
def Response.ok (r : Response) (reasonableDays : Nat) : Bool :=
  match r.answered with
  | some d => r.adequate && decide (d ≤ r.received.addDays reasonableDays)
  | none => false

/-- Arts. 7(1)(c) and 9(1): the enforcement procedure is open after an unsatisfactory
    response. -/
def enforcementOpen (r : Response) (reasonableDays : Nat) : Bool := !r.ok reasonableDays

/-- Arts. 7(1) and 9(1): silence opens the enforcement procedure. -/
theorem silence_opens_enforcement (d : Date) (a : Bool) (n : Nat) :
    enforcementOpen ⟨d, none, a⟩ n = true := rfl

/-- Art. 7(3) to (6): the accompanying measures, and who takes them. -/
inductive AccompanyingMeasure where
  /-- Art. 7(3): facilitate the application of Art. 4 to other types of websites and
      applications, in particular those covered by national accessibility laws. -/
  | facilitateOtherSites
  /-- Art. 7(4): promote and facilitate training for stakeholders and staff. -/
  | training
  /-- Art. 7(5): raise awareness of the requirements, their benefits and the feedback. -/
  | awareness
  /-- Art. 7(6): cooperation at Union level, exchange of best practices, review of the
      methodology. -/
  | unionCooperation
  deriving DecidableEq, Repr

/-- Art. 7(3) to (6): the measure lies with the Commission, not with the Member States. -/
def AccompanyingMeasure.byCommission : AccompanyingMeasure → Bool
  | .unionCooperation => true
  | _ => false

/-- Art. 7(3) to (5): the Member State has taken all the measures which are its own. -/
def accompanyingOk (taken : List AccompanyingMeasure) : Bool :=
  [AccompanyingMeasure.facilitateOtherSites, .training, .awareness].all taken.contains

/-! ## Monitoring, reporting, enforcement (Arts. 8, 9) -/

/-- Art. 8(2), second sentence: the qualities of the methodology. -/
structure Methodology where
  transparent : Bool
  transferable : Bool
  comparable : Bool
  reproducible : Bool
  easyToUse : Bool
  /-- Art. 8(3)(a) to (f): the elements included; expert analysis is optional. -/
  elements : List MethodologyElement
  deriving DecidableEq, Repr

/-- Art. 8(2), (3): the methodology is lawful. -/
def Methodology.lawful (m : Methodology) : Bool :=
  m.transparent && m.transferable && m.comparable && m.reproducible && m.easyToUse &&
    methodologyElements.all m.elements.contains

/-- Art. 8(1): the monitoring is periodic: each round follows the previous one within the period
    of the methodology, in months. -/
def monitoringPeriodic (months : Nat) : List Date → Bool
  | a :: b :: rest => decide (b ≤ a.addMonths months) && monitoringPeriodic months (b :: rest)
  | _ => true

/-- Arts. 8(4) to (6): a national report. -/
structure NationalReport where
  cycle : Nat
  submitted : Date
  elements : List ReportElement
  significantChanges : Bool
  /-- Art. 8(6): made public in an accessible format. -/
  publishedAccessibly : Bool
  /-- Art. 8(6): the report lists the websites, applications or bodies examined (optional). -/
  listsBodies : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(4) to (6): the report is in order. -/
def NationalReport.ok (r : NationalReport) : Bool :=
  decide (r.submitted ≤ reportDue r.cycle) &&
    (reportElements r.cycle r.significantChanges).all r.elements.contains && r.publishedAccessibly

/-- Art. 8(6): naming the bodies examined is not required. -/
theorem listing_not_required (r : NationalReport) :
    ({ r with listsBodies := false } : NationalReport).ok = r.ok := rfl

/-- Arts. 8(7) and 9(2): a body notified to the Commission in time. -/
def bodyNotifiedInTime (d : Date) : Bool := decide (d ≤ bodiesNotificationDeadline)

/-- Art. 9(1): a case before the enforcement body: an unsatisfactory response, or a contested
    burden assessment. -/
inductive EnforcementCase where
  | feedback (r : Response) (reasonableDays : Nat)
  | burden (a : BurdenAssessment)
  deriving Repr

/-- Art. 9(1): the case is well founded. -/
def EnforcementCase.wellFounded : EnforcementCase → Bool
  | .feedback r n => enforcementOpen r n
  | .burden a => !derogationAvailable a

/-! ## Delegation and committee (Arts. 10, 11) -/

/-- Art. 10(2), (6): the delegation of Art. 6(4): indeterminate from 23 June 2017, objections
    within two months, extended by two months. -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := delegationStart, periodYears := none, reportMonthsBefore := 0,
    oppositionMonthsBefore := 0, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 10(2): no end is fixed. -/
theorem delegation_indeterminate : delegation.firstEnd = none := rfl

/-- Art. 10(6): the objection period agrees with `objectionPeriodEnd`. -/
theorem delegation_objectionEnd (d : Date) (e : Bool) :
    EuLaw.Institutions.DelegationClause.objectionEnd delegation d e = objectionPeriodEnd d e := by
  cases e <;> rfl

/-- Art. 10(3): the power exists on `d`: from 23 June 2017 until a revocation takes effect, on the
    day following publication or at the later date it specifies. Acts in force remain valid. -/
def powerExists (revocation : Option (Date × Option Date)) (d : Date) : Bool :=
  decide (delegationStart ≤ d) &&
    match revocation with
    | none => true
    | some (p, later) =>
      decide (d < EuLaw.Institutions.DelegationClause.revocationEffect p later)

/-- Art. 10(1), (4), (5): the procedure of a delegated act: experts designated by each Member
    State consulted before the adoption, simultaneous notification to both institutions. -/
def delegatedActProper (revocation : Option (Date × Option Date)) (adopted : Date)
    (expertsConsulted : Bool) (toParliament toCouncil : Date) : Bool :=
  powerExists revocation adopted && expertsConsulted &&
    EuLaw.Institutions.DelegationClause.notificationSimultaneous toParliament toCouncil

/-- Art. 11(1) to (3): what the Commission may do with a draft implementing act after the vote of
    the committee, under Art. 4 or Art. 5 of Regulation (EU) No 182/2011. -/
def committeeOutcome (a : ImplementingAct) (ctx : EuLaw.Institutions.Comitology.Context)
    (b : EuLaw.Institutions.Ballot) : EuLaw.Institutions.Comitology.Outcome :=
  match a.procedure with
  | .advisory => EuLaw.Institutions.Comitology.advisoryOutcome b
  | .examination => EuLaw.Institutions.Comitology.examinationOutcome ctx b

/-- Arts. 7(2) and 11(2): the model statement may be adopted whatever the vote. -/
theorem model_statement_always_adoptable (c : EuLaw.Institutions.Comitology.Context)
    (b : EuLaw.Institutions.Ballot) :
    committeeOutcome .modelStatement c b = .mayAdopt := rfl

/-! ## Transposition and review (Arts. 12, 13) -/

/-- Art. 12(1), (2): the transposition file. -/
structure Transposition where
  inForceOn : Date
  /-- Art. 12(1): Commission informed immediately. -/
  commissionInformed : Bool
  /-- Art. 12(1): reference to the Directive in the measures or on their publication. -/
  containsReference : Bool
  /-- Art. 12(2): main measures of national law communicated. -/
  textCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1), (2): complete and in time. -/
def Transposition.compliant (t : Transposition) : Bool :=
  decide (t.inForceOn ≤ transpositionDeadline) && t.commissionInformed && t.containsReference &&
    t.textCommunicated

/-- Art. 13: what the review covers. -/
inductive ReviewTopic where
  /-- The national reports on the outcome of the monitoring (Art. 8). -/
  | monitoringReports
  /-- The use of the enforcement procedure (Art. 9). -/
  | enforcementUse
  /-- Technological advances which could make accessibility easier for excluded content. -/
  | technologicalAdvances
  deriving DecidableEq, Repr

/-- Art. 13: the review is complete, in time and public in an accessible format. -/
def reviewOk (done : Date) (topics : List ReviewTopic) (publicAccessibly : Bool) : Bool :=
  decide (done ≤ reviewDue) &&
    [ReviewTopic.monitoringReports, .enforcementUse, .technologicalAdvances].all topics.contains &&
    publicAccessibly

/-- Arts. 8(4) and 13: the first national reports were due before the review that uses them. -/
theorem reports_before_review : reportDue 0 < reviewDue := by decide

/-! ## Concrete cases -/

#guard Software.isMobileApplication ⟨true, true, true, false⟩
#guard !Software.isMobileApplication ⟨true, true, true, true⟩
#guard (MeasurementData.mk 60 20 40).levelBp == 5000
#guard Response.ok ⟨⟨2026, 1, 5⟩, some ⟨2026, 1, 20⟩, true⟩ 30
#guard !Response.ok ⟨⟨2026, 1, 5⟩, some ⟨2026, 3, 20⟩, true⟩ 30
#guard monitoringPeriodic 12 [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2025, 12, 1⟩]
#guard !monitoringPeriodic 12 [⟨2024, 1, 1⟩, ⟨2025, 1, 2⟩]
#guard powerExists none ⟨2026, 12, 25⟩
#guard !powerExists (some (⟨2026, 12, 1⟩, none)) ⟨2026, 12, 2⟩
#guard !powerExists none ⟨2017, 6, 22⟩
#guard !reviewOk ⟨2022, 6, 24⟩ [.monitoringReports, .enforcementUse, .technologicalAdvances] true

end EuLaw.Digital.WebAccessibility
