import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2025/925: Border Regions' instrument for development and growth (BRIDGEforEU)

Source: Regulation (EU) 2025/925 of the European Parliament and of the Council of 7 May 2025 on a
Border Regions' instrument for development and growth (BRIDGEforEU), OJ L, 2025/925, 19.5.2025,
ELI <http://data.europa.eu/eli/reg/2025/925/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32025R0925>) on 10 December 2026.

## Legal status on 10 December 2026

* In force since 8 June 2025 (CELLAR `resource_legal_date_entry-into-force` 2025-06-08,
  `resource_legal_in-force` true): Art. 15, twentieth day following publication on 19 May 2025.
  Art. 15 sets no separate date of application, so the Regulation applies from that day.
* Never amended: CELLAR has no consolidated version (no `02025R0925-*` CELEX).
* The Regulation is the much reduced successor of the 2018 "European Cross-Border Mechanism"
  proposal COM(2018) 373 (procedure 2018/0198(COD)), on which the Parliament had voted its first
  reading in February 2019. The adopted text dropped the binding "European Cross-Border
  Commitment" and "Statement", the "initiating document", the "preliminary analysis" and the
  "reply" of the proposal: the adopted terms are "cross-border file" (Art. 3(1)(4), Arts. 7, 8),
  "assessment steps" (Art. 9) and information to the initiator (Arts. 10 to 12). This module
  models the adopted text; where the task brief used the 2018 vocabulary, read
  initiating document = cross-border file, preliminary analysis = assessment (Art. 9),
  reply = information to the initiator (Art. 10, Art. 11(4) and (5), Art. 12).
* Using the Regulation is optional for each Member State (Art. 4(1), recital 32): it creates no
  obligation to establish a cross-border coordination point nor to resolve any obstacle
  (Art. 9(6)(e)).

## Provisions modelled

* Art. 2(1), (2): scope, land or maritime border regions of neighbouring Member States; never
  borders with third countries.
* Art. 3(1)(2): definition of a cross-border obstacle (legislative or administrative provision,
  or administrative practice, of a Member State, potentially harmful to a cross-border
  interaction, and not potentially infringing Union law).
* Art. 3(1)(6), Art. 1(2), Art. 7(2): who may submit a file and where (a Member State with a
  coordination point on the border).
* Art. 4(4): publication of a coordination point within two months of its establishment.
* Art. 6 and Art. 13(2): information duties of Member States, limited to those with land border
  regions; Annex, Section 2, point 2: annual summary due by 31 December.
* Art. 8(1): the mandatory and conditional elements of a cross-border file.
* Art. 9: the assessment steps, as a set of permitted steps given the facts of the assessment,
  including the five ways of Art. 9(6).
* Art. 9(2): request for clarification within two months of submission.
* Art. 10: information to the initiator; national standard time limit or, failing one, three
  months (closure for incompleteness) or six months (other assessment steps) from reception,
  extensible by at most three months; Art. 10(3) content; redress limited to procedural rights.
* Art. 11: the Cross-Border Facilitation Tool: administrative route (Art. 11(4)) or legislative
  route (Art. 11(5)), each with information within eight months of submission; Art. 11(7)
  justified delay.
* Art. 12(1): outcome information and the default six-month redress period; Art. 12(2) extra
  duties of the legislative route.
* Art. 14: review report by 9 June 2030. Art. 15: entry into force.
* Annex, Section 1, point 3: the ten "situation of the file" codes of the Union register, and the
  character limits of the register fields (counted without spaces).

Time limits are computed with Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`),
which governs time limits in Union acts: a period in months ends on the same date, moved to the
next working day if it falls on a Saturday, Sunday or public holiday (holidays are a parameter).

## Assumptions and readings

* Art. 10(2) counts from "reception" of the file by the coordination point, Art. 9(2) and
  Art. 11(4), (5) from its "submission": two different events in the text. The functions take the
  relevant event date as a parameter; tests use the same day for both.
* Art. 11(4) covers administrative provisions or practices that can be solved without amending
  legislation; Art. 11(5) covers legislative provisions. The text does not say which route
  applies to an administrative obstacle whose solution needs a legislative amendment: here the
  legislative route (Art. 11(5)) is used, since only it involves an amendment of legislation.
* Extensions under national rules (Art. 10(4) first sentence) and national redress time limits
  are parameters, not modelled further.
* Not computable, documented only: Art. 8(3) (geographical area limited to the minimum
  necessary), Art. 5(2), (3) (distribution of tasks decided by Member States), Art. 12(3)
  (coordination of parallel legislative procedures), Art. 13(1) (Commission tasks).
-/

namespace EuLaw.Regional.BridgeForEU

open EuLaw.Time

/-! ## Dates (Arts. 14 and 15) -/

/-- Publication in the Official Journal: 19 May 2025. -/
def publication : Date := ⟨2025, 5, 19⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 15: no separate application date, so the Regulation applies from entry into force. -/
def applies (d : Date) : Bool := decide (entryIntoForce ≤ d)

/-- Art. 14: the Commission review report is due by 9 June 2030. -/
def reviewDeadline : Date := ⟨2030, 6, 9⟩

/-- Art. 15: the Regulation entered into force on 8 June 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 6, 8⟩ := by decide

/-- Art. 14: the review is due five years and one day after entry into force. -/
theorem reviewDeadline_after_five_years :
    reviewDeadline.toDays = (Date.addMonths entryIntoForce 60).toDays + 1 := by decide

/-! ## Scope (Art. 2) -/

/-- The kind of border region concerned (Art. 2(1)). -/
inductive BorderKind where
  | land
  | maritime
  deriving DecidableEq, Repr

/-- A border: its kind, and whether the State on the other side is a Member State. -/
structure Border where
  kind : BorderKind
  neighbourIsMemberState : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1), (2): the Regulation applies to land or maritime border regions of neighbouring
    Member States, never to borders with third countries. -/
def inScope (b : Border) : Bool := b.neighbourIsMemberState

/-- Art. 2(2): a border with a third country is outside the scope, whatever its kind. -/
theorem thirdCountry_out_of_scope (k : BorderKind) :
    inScope ⟨k, false⟩ = false := rfl

/-- Art. 2(1): maritime borders between Member States are in scope just as land borders. -/
theorem maritime_in_scope : inScope ⟨.maritime, true⟩ = true := rfl

/-! ## Cross-border obstacle (Art. 3(1)(2)) -/

/-- The kinds of national rules that can be an obstacle (Art. 3(1)(2)). -/
inductive MeasureKind where
  | legislativeProvision
  | administrativeProvision
  | administrativePractice
  deriving DecidableEq, Repr

/-- An alleged obstacle, as assessed by the coordination point. -/
structure AllegedObstacle where
  kind : MeasureKind
  /-- A provision of a Member State, or a practice of a public authority of a Member State. -/
  ofMemberState : Bool
  /-- It has the potential to negatively affect a cross-border interaction (Art. 3(1)(1)). -/
  mayHarmInteraction : Bool
  /-- It has the potential to infringe Union law. -/
  mayInfringeUnionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)(2): a cross-border obstacle. A rule that may infringe Union law is not one: it is a
    matter for infringement procedures or SOLVIT (recital 15, Art. 2(3)). -/
def isObstacle (o : AllegedObstacle) : Bool :=
  o.ofMemberState && o.mayHarmInteraction && !o.mayInfringeUnionLaw

/-- Art. 3(1)(2): a rule that may infringe Union law is never a cross-border obstacle. -/
theorem infringing_not_obstacle (o : AllegedObstacle) (h : o.mayInfringeUnionLaw = true) :
    isObstacle o = false := by
  simp [isObstacle, h]

/-- Art. 3(1)(2): any kind of national rule can be an obstacle, practices included. -/
theorem practice_can_be_obstacle :
    isObstacle ⟨.administrativePractice, true, true, false⟩ = true := rfl

/-! ## Coordination points and Member State duties (Arts. 1, 4, 6, 7, 13, Annex) -/

/-- A Member State, as far as this Regulation is concerned. -/
structure MemberState where
  /-- It has land border regions with a neighbouring Member State (Art. 2(1)). -/
  landBorder : Bool
  /-- It has maritime border regions with a neighbouring Member State. -/
  maritimeBorder : Bool
  /-- Number of cross-border coordination points established (Art. 4(1), (2)). -/
  coordinationPoints : Nat
  deriving DecidableEq, Repr

/-- Whether the Member State has established at least one coordination point. -/
def MemberState.hasPoint (m : MemberState) : Bool := m.coordinationPoints > 0

/-- Art. 4(1): establishing a coordination point is optional; nothing in the Regulation
    requires one. -/
def mustEstablishPoint (_ : MemberState) : Bool := false

/-- Art. 6(1), (2): a Member State without a coordination point must give the Commission the
    information on its relevant authority, but only if it has land border regions. -/
def mustNotifyRelevantAuthority (m : MemberState) : Bool := !m.hasPoint && m.landBorder

/-- Art. 13(2) with the Annex, Section 2, point 2: a Member State with land border regions and no
    coordination point submits an annual summary, by 31 December. (A Member State with a
    coordination point supports the Commission through Art. 5(3)(e) instead.) -/
def mustSubmitAnnualSummary (m : MemberState) : Bool := !m.hasPoint && m.landBorder

/-- Annex, Section 2, point 2: the annual summary for year `y` is due by 31 December. -/
def annualSummaryDue (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 6(2): a Member State with only maritime borders with other Member States has no duty to
    notify a relevant authority even without a coordination point (for example Malta). -/
theorem maritime_only_no_duty (n : Nat) :
    mustNotifyRelevantAuthority ⟨false, true, n⟩ = false := by
  simp [mustNotifyRelevantAuthority]

/-- Art. 6(1): a Member State that has a coordination point has no relevant authority to
    notify. -/
theorem point_no_relevant_authority (m : MemberState) (h : m.hasPoint = true) :
    mustNotifyRelevantAuthority m = false := by
  simp [mustNotifyRelevantAuthority, h]

/-- Art. 4(4): the contact details of a new coordination point must be published and sent to the
    Commission within two months of the decision establishing it (day number of the last day). -/
def publicationDeadline (hol : List Date) (decision : Date) : Nat :=
  Reg1182_71.periodEnd hol decision (.months 2)

/-- Art. 1(2), Art. 3(1)(6), Art. 7(2): a file can be submitted only if, among the Member States
    in which the area concerned is located, at least one has a coordination point for it. The
    list gives, for each of those Member States, whether it has one. -/
def canSubmit (pointsOnSides : List Bool) : Bool := pointsOnSides.any id

/-- Art. 1(2): with no coordination point on any side of the border, the procedure cannot be
    initiated at all. -/
theorem no_point_no_procedure (n : Nat) :
    canSubmit (List.replicate n false) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [canSubmit, List.replicate_succ, List.any_cons] at ih ⊢

/-- Art. 7(2): one coordination point on one side is enough, even if the neighbour has none. -/
theorem one_side_enough : canSubmit [true, false] = true := rfl

/-! ## Content of the cross-border file (Art. 8(1)) -/

/-- The elements of Art. 8(1), each with whether it is given and, for the conditional ones, whether
    the condition ("where available", "where known and relevant", "where known") holds. -/
structure CrossBorderFile where
  /-- (a) description of the interaction and its context. -/
  interaction : Bool
  /-- (b) description of the problem arising from the obstacle. -/
  problem : Bool
  /-- (c) reason for the need to resolve the obstacle. -/
  reason : Bool
  /-- (d) negative impact on the region, required where available. -/
  impactAvailable : Bool
  impact : Bool
  /-- (e) geographical area concerned. -/
  area : Bool
  /-- (f) expected necessary duration, required where known and relevant. -/
  durationKnownAndRelevant : Bool
  duration : Bool
  /-- (g) whether a file on the same obstacle went to another coordination point, where known. -/
  otherSubmissionKnown : Bool
  otherSubmission : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1): the file contains all the required elements. -/
def CrossBorderFile.complete (f : CrossBorderFile) : Bool :=
  f.interaction && f.problem && f.reason && (!f.impactAvailable || f.impact) && f.area &&
    (!f.durationKnownAndRelevant || f.duration) && (!f.otherSubmissionKnown || f.otherSubmission)

/-- The smallest complete file: points (a), (b), (c) and (e), nothing else known. -/
def minimalFile : CrossBorderFile :=
  ⟨true, true, true, false, false, true, false, false, false, false⟩

/-- Art. 8(1): points (a), (b), (c) and (e) suffice when nothing else is available or known. -/
theorem minimalFile_complete : minimalFile.complete = true := rfl

/-- Art. 8(1): points (a), (b), (c) and (e) are always required. -/
theorem complete_core (f : CrossBorderFile) (h : f.complete = true) :
    f.interaction = true ∧ f.problem = true ∧ f.reason = true ∧ f.area = true := by
  simp [CrossBorderFile.complete] at h
  exact ⟨h.1.1.1.1.1.1, h.1.1.1.1.1.2, h.1.1.1.1.2, h.1.1.2⟩

/-- Art. 8(1)(d): once the impact is available it must be described. -/
theorem impact_required_when_available (f : CrossBorderFile) (h : f.complete = true)
    (ha : f.impactAvailable = true) : f.impact = true := by
  simp [CrossBorderFile.complete, ha] at h
  exact h.1.1.1.2

/-! ## Assessment steps (Art. 9) -/

/-- Art. 9(6): the ways of proceeding once an obstacle is identified. -/
inductive Route where
  /-- (a) an international agreement in force providing a resolution mechanism. -/
  | agreement
  /-- (b) another procedure under the law of the Member State concerned. -/
  | nationalProcedure
  /-- (c) an ad hoc mechanism. -/
  | adHoc
  /-- (d) the Cross-Border Facilitation Tool (Chapter IV). -/
  | facilitationTool
  /-- (e) not to resolve the obstacle and close the file. -/
  | notResolve
  deriving DecidableEq, Repr

/-- The assessment steps of Art. 9. -/
inductive Step where
  /-- Art. 9(2), first subparagraph: request clarification or additional information. -/
  | requestClarification
  /-- Art. 9(2), second subparagraph: close an incomplete file. -/
  | closeIncomplete
  /-- Art. 9(3): close the file, no obstacle. -/
  | closeNoObstacle
  /-- Art. 9(4): transfer to the coordination point or relevant authority of the competent
      Member State. -/
  | transfer
  /-- Art. 9(6): proceed in one of the five ways. -/
  | proceed (r : Route)
  deriving DecidableEq, Repr

/-- The facts established by the assessment. -/
structure Assessment where
  /-- After any clarification, the file contains the Art. 8(1) elements. -/
  complete : Bool
  /-- A cross-border obstacle has been identified (Art. 9(1), Art. 3(1)(2)). -/
  obstacle : Bool
  /-- The alleged obstacle falls within the competence of another Member State (Art. 9(4)). -/
  otherMemberStateCompetent : Bool
  /-- The coordination point or relevant authority of that Member State agrees to take it. -/
  otherAgrees : Bool
  /-- An international agreement in force provides a mechanism (Art. 9(6)(a), "where
      possible"). -/
  agreementInForce : Bool
  /-- A national procedure exists (Art. 9(6)(b), "where applicable"). -/
  nationalProcedureExists : Bool
  deriving DecidableEq, Repr

/-- Art. 9(6): whether a way of proceeding is available. Points (c), (d) and (e) are always
    available. -/
def routeAvailable (a : Assessment) : Route → Bool
  | .agreement => a.agreementInForce
  | .nationalProcedure => a.nationalProcedureExists
  | .adHoc | .facilitationTool | .notResolve => true

/-- Art. 9: whether an assessment step is permitted on the facts. -/
def permitted (a : Assessment) : Step → Bool
  | .requestClarification => true
  | .closeIncomplete => !a.complete
  | .closeNoObstacle => !a.obstacle
  | .transfer => a.otherMemberStateCompetent && a.otherAgrees
  | .proceed r => a.obstacle && !a.otherMemberStateCompetent && routeAvailable a r

/-- Steps that close the file. -/
def Step.closes : Step → Bool
  | .closeIncomplete | .closeNoObstacle | .proceed .notResolve => true
  | _ => false

/-- Art. 9(2): a complete file cannot be closed for incompleteness. -/
theorem complete_not_closed_incomplete (a : Assessment) (h : a.complete = true) :
    permitted a .closeIncomplete = false := by
  simp [permitted, h]

/-- Art. 9(3) and (6): closing for lack of an obstacle and proceeding to a solution exclude each
    other. -/
theorem noObstacle_excludes_proceed (a : Assessment) (r : Route) :
    ¬ (permitted a .closeNoObstacle = true ∧ permitted a (.proceed r) = true) := by
  cases h : a.obstacle <;> simp [permitted, h]

/-- Art. 9(6)(d): once an obstacle within its own Member State's competence is identified, the
    Cross-Border Facilitation Tool is always open. -/
theorem tool_available (a : Assessment) (ho : a.obstacle = true)
    (hc : a.otherMemberStateCompetent = false) :
    permitted a (.proceed .facilitationTool) = true := by
  simp [permitted, routeAvailable, ho, hc]

/-- Art. 9(6)(e): there is no duty to resolve. Whenever any way of proceeding is permitted, so is
    choosing not to resolve and closing the file. -/
theorem no_duty_to_resolve (a : Assessment) (r : Route) (h : permitted a (.proceed r) = true) :
    permitted a (.proceed .notResolve) = true := by
  simp [permitted, routeAvailable] at h ⊢; exact h.1

/-- Art. 9(6)(a): the agreement route is not available without an agreement in force. -/
theorem agreement_needs_agreement (a : Assessment) (h : a.agreementInForce = false) :
    permitted a (.proceed .agreement) = false := by
  simp [permitted, routeAvailable, h]

/-- Art. 9(4) and (6): an obstacle in another Member State's competence is transferred, not
    resolved locally. -/
theorem other_competence_no_local_route (a : Assessment) (r : Route)
    (h : a.otherMemberStateCompetent = true) : permitted a (.proceed r) = false := by
  simp [permitted, h]

/-- Art. 9(2), first subparagraph: last day (day number) to request clarification, two months
    from submission. -/
def clarificationDeadline (hol : List Date) (submission : Date) : Nat :=
  Reg1182_71.periodEnd hol submission (.months 2)

/-! ## Information to the initiator (Art. 10) -/

/-- Art. 10(2): the two groups of assessment steps with different default time limits. -/
inductive StepGroup where
  /-- Art. 10(2)(a): closure for incompleteness under Art. 9(2), second subparagraph. -/
  | incompleteClosure
  /-- Art. 10(2)(b): the steps of Art. 9(3) to (6). -/
  | substantive
  deriving DecidableEq, Repr

/-- The group of an assessment step, if it is one Art. 10(2) times. -/
def Step.group : Step → Option StepGroup
  | .requestClarification => none
  | .closeIncomplete => some .incompleteClosure
  | _ => some .substantive

/-- Art. 10(2): default time limit in months: three for (a), six for (b). -/
def defaultMonths : StepGroup → Nat
  | .incompleteClosure => 3
  | .substantive => 6

/-- Art. 10(4), second sentence: maximum extension, three months. -/
def maxExtensionMonths : Nat := 3

/-- Art. 10(2), (4): months for informing the initiator, absent national rules, with an
    extension of `ext` months requested (capped at three) where the coordination point or
    competent authority finds more time is needed for legal analysis, internal consultation or
    coordination with the neighbour (`grounds`). -/
def infoMonths (g : StepGroup) (ext : Nat) (grounds : Bool) : Nat :=
  defaultMonths g + if grounds then min ext maxExtensionMonths else 0

/-- Art. 10(1), (2), (4): day number of the last day to inform the initiator. A national standard
    time limit (Art. 10(1)) prevails; otherwise the defaults run from reception of the file. -/
def infoDeadline (hol : List Date) (reception : Date) (national : Option Reg1182_71.Period)
    (g : StepGroup) (ext : Nat) (grounds : Bool) : Nat :=
  match national with
  | some p => Reg1182_71.periodEnd hol reception p
  | none => Reg1182_71.periodEnd hol reception (.months (infoMonths g ext grounds))

/-- Art. 10(4): absent national rules the time limit is never longer than default plus three
    months: at most nine months. -/
theorem infoMonths_le (g : StepGroup) (ext : Nat) (grounds : Bool) :
    infoMonths g ext grounds ≤ 9 := by
  cases g <;> cases grounds <;> simp [infoMonths, defaultMonths, maxExtensionMonths] <;> omega

/-- Art. 10(4): an extension only adds time. -/
theorem default_le_infoMonths (g : StepGroup) (ext : Nat) (grounds : Bool) :
    defaultMonths g ≤ infoMonths g ext grounds := by
  unfold infoMonths; omega

/-- Art. 10(4): without grounds there is no extension. -/
theorem no_grounds_no_extension (g : StepGroup) (ext : Nat) :
    infoMonths g ext false = defaultMonths g := by simp [infoMonths]

/-- Art. 10(2): a closure for incompleteness is notified sooner (by default) than the other
    assessment steps. -/
theorem incomplete_sooner : defaultMonths .incompleteClosure < defaultMonths .substantive := by
  decide

/-- Art. 9(2) and 10(2)(a): the two-month window for requesting clarification closes before the
    three-month limit for notifying a closure for incompleteness. -/
theorem clarification_before_closure_notice : 2 < defaultMonths .incompleteClosure := by decide

/-- Art. 3(4) of Reg. 1182/71: the information deadline is always a working day. -/
theorem infoDeadline_isWorking (hol : List Date) (reception : Date)
    (national : Option Reg1182_71.Period) (g : StepGroup) (ext : Nat) (grounds : Bool) :
    Reg1182_71.isWorkingDay hol (infoDeadline hol reception national g ext grounds) = true := by
  unfold infoDeadline; split <;> exact Reg1182_71.periodEnd_isWorking _ _ _

/-- Art. 10(3): what the information must contain. -/
structure Information where
  /-- (a) the steps taken and the reasons, and conclusions where available. -/
  stepsAndReasons : Bool
  /-- (b) the means of legal redress under national law. -/
  redressMeans : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): the information is complete. -/
def Information.valid (i : Information) : Bool := i.stepsAndReasons && i.redressMeans

/-- Grounds on which an initiator may seek redress. -/
inductive RedressGround where
  /-- Breach of the procedural rights given by this Regulation. -/
  | proceduralRight
  /-- The substance of the assessment or of the outcome. -/
  | merits
  deriving DecidableEq, Repr

/-- Art. 10(3), last subparagraph, and Art. 12(1), last subparagraph: redress is limited to
    verifying the respect of procedural rights. -/
def redressAdmissible : RedressGround → Bool
  | .proceduralRight => true
  | .merits => false

/-- Arts. 10(3) and 12(1): a challenge on the merits is outside the redress the Regulation
    requires. -/
theorem merits_not_reviewable : redressAdmissible .merits = false := rfl

/-! ## Cross-Border Facilitation Tool (Art. 11) -/

/-- Art. 11(4), (5): the two procedures of the Tool. -/
inductive ToolRoute where
  /-- Art. 11(4): amend the administrative provision or change the practice. -/
  | administrative
  /-- Art. 11(5): amend the legislative provision, such as by derogation or exception. -/
  | legislative
  deriving DecidableEq, Repr

/-- Art. 11(4), (5): the procedure for an obstacle of kind `k`; `needsLegislation` says whether
    resolving it requires amending a legislative provision (see the reading in the header). -/
def toolRoute (k : MeasureKind) (needsLegislation : Bool) : ToolRoute :=
  match k with
  | .legislativeProvision => .legislative
  | _ => if needsLegislation then .legislative else .administrative

/-- Art. 11(5): a legislative obstacle always goes through the legislative procedure. -/
theorem legislative_obstacle_route (n : Bool) :
    toolRoute .legislativeProvision n = .legislative := rfl

/-- Art. 11(4): an administrative obstacle that needs no legislative change goes through the
    administrative procedure. -/
theorem administrative_route (k : MeasureKind) (h : k ≠ .legislativeProvision) :
    toolRoute k false = .administrative := by
  cases k <;> simp_all [toolRoute]

/-- Art. 11(4), (5), second subparagraphs: the eight-month limit from submission. -/
def toolMonths : Nat := 8

/-- Art. 11(4), (5): day number of the last day to inform the initiator under the Tool. -/
def toolDeadline (hol : List Date) (submission : Date) : Nat :=
  Reg1182_71.periodEnd hol submission (.months toolMonths)

/-- Art. 11(7): the grounds on which the eight-month limit may be missed. -/
inductive DelayReason where
  | legalAnalysis
  | internalConsultation
  | coordinationWithNeighbour
  /-- The neighbour's competent or relevant authority amends a provision, changes a practice or
      launches a legislative procedure. -/
  | neighbourAmending
  deriving DecidableEq, Repr

/-- Art. 11(4), (5), (7): the Tool information respects the time limit if it is given by the
    deadline, or later after a written notice giving one of the Art. 11(7) reasons and a
    timeline. -/
def toolTimely (hol : List Date) (submission informed : Date) (delayNotice : Option DelayReason) :
    Bool :=
  decide (informed.toDays ≤ toolDeadline hol submission) || delayNotice.isSome

/-- Art. 11(7): without a delay notice, a late answer is not timely. -/
theorem late_without_notice (hol : List Date) (s i : Date)
    (h : toolDeadline hol s < i.toDays) : toolTimely hol s i none = false := by
  simp [toolTimely]; omega

/-- Arts. 10 and 11: the Tool's eight months leave room after the default six-month assessment
    information. -/
theorem tool_after_assessment : defaultMonths .substantive < toolMonths := by decide

/-- Arts. 10(4) and 11: but an extended Art. 10 information (nine months) can fall after the
    Tool's eight-month limit, which then needs an Art. 11(7) delay notice. -/
theorem extended_info_exceeds_tool : toolMonths < infoMonths .substantive 3 true := by decide

/-! ## Final steps (Art. 12) -/

/-- Art. 12(1)(a) to (c): the outcome communicated to the initiator. -/
inductive Outcome where
  | administrativeOutcome
  | legislativeOutcome
  | notResolved
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), (b): the outcome matching a Tool route. -/
def ToolRoute.outcome : ToolRoute → Outcome
  | .administrative => .administrativeOutcome
  | .legislative => .legislativeOutcome

/-- Art. 12(1)(e), second subparagraph: the redress period is the national one, or six months if
    national law sets none. -/
def redressPeriod (national : Option Reg1182_71.Period) : Reg1182_71.Period :=
  national.getD (.months 6)

/-- Art. 12(1)(e): day number of the last day to request redress, from notification of the
    outcome. -/
def redressDeadline (hol : List Date) (notified : Date) (national : Option Reg1182_71.Period) :
    Nat :=
  Reg1182_71.periodEnd hol notified (redressPeriod national)

/-- Art. 12(1)(e): absent a national time limit the initiator has six months. -/
theorem default_redress_six_months : redressPeriod none = .months 6 := rfl

/-- Art. 12(2): extra duties of the legislative route. -/
inductive Duty where
  /-- (a) inform the coordination point of the neighbouring Member State. -/
  | informNeighbourPoint
  /-- (b) inform the initiator of the most important steps of the legislative procedure. -/
  | informInitiatorOfSteps
  deriving DecidableEq, Repr

/-- Art. 12(2): duties after deciding on a Tool route. -/
def followUpDuties : ToolRoute → List Duty
  | .legislative => [.informNeighbourPoint, .informInitiatorOfSteps]
  | .administrative => []

/-- Art. 12(2): only the legislative route adds follow-up duties. -/
theorem legislative_only_follow_up (r : ToolRoute) :
    followUpDuties r ≠ [] ↔ r = .legislative := by
  cases r <;> simp [followUpDuties]

/-! ## Union register of cross-border files (Annex, Section 1, point 3) -/

/-- The "situation of the file" values of the register. -/
inductive Situation where
  | notAssessed
  | pendingOrClosedIncomplete
  | noObstacleOrOutOfScope
  | closedDuplicate
  | assessedActionToDecide
  | transferred
  | toolTriggered
  | otherInstrument
  | resolved
  | notToBeResolved
  deriving DecidableEq, Repr

/-- The register codes 1 to 10. -/
def Situation.code : Situation → Nat
  | .notAssessed => 1
  | .pendingOrClosedIncomplete => 2
  | .noObstacleOrOutOfScope => 3
  | .closedDuplicate => 4
  | .assessedActionToDecide => 5
  | .transferred => 6
  | .toolTriggered => 7
  | .otherInstrument => 8
  | .resolved => 9
  | .notToBeResolved => 10

/-- All situations, in code order. -/
def allSituations : List Situation :=
  [.notAssessed, .pendingOrClosedIncomplete, .noObstacleOrOutOfScope, .closedDuplicate,
    .assessedActionToDecide, .transferred, .toolTriggered, .otherInstrument, .resolved,
    .notToBeResolved]

/-- Annex: the codes are exactly 1 to 10. -/
theorem codes_one_to_ten : allSituations.map Situation.code = List.range' 1 10 := rfl

/-- Annex: distinct situations have distinct codes. -/
theorem code_injective (s t : Situation) (h : s.code = t.code) : s = t := by
  cases s <;> cases t <;> simp_all [Situation.code]

/-- The register situation recorded after an Art. 9 step (footnotes 6, 7, 9, 10 of the Annex). -/
def Step.situation : Step → Situation
  | .requestClarification | .closeIncomplete => .pendingOrClosedIncomplete
  | .closeNoObstacle => .noObstacleOrOutOfScope
  | .transfer => .transferred
  | .proceed .facilitationTool => .toolTriggered
  | .proceed .agreement | .proceed .nationalProcedure | .proceed .adHoc => .otherInstrument
  | .proceed .notResolve => .notToBeResolved

/-- Annex: an Art. 9(6)(d) decision is recorded as code 7, other instruments as code 8. -/
theorem tool_code : (Step.proceed .facilitationTool).situation.code = 7 := rfl

/-- Annex, footnote 4: characters are counted without spaces. -/
def charsWithoutSpaces (s : String) : Nat := (s.toList.filter (· ≠ ' ')).length

/-- Annex: maximum length of the title of the file. -/
def titleLimit : Nat := 200
/-- Annex: maximum length of the description of the obstacle and of the follow-up. -/
def descriptionLimit : Nat := 5000
/-- Annex, Section 2, point 2: maximum length of the annual summary. -/
def annualSummaryLimit : Nat := 8000

/-- Annex: whether a text fits a field limit. -/
def fits (limit : Nat) (s : String) : Bool := decide (charsWithoutSpaces s ≤ limit)

end EuLaw.Regional.BridgeForEU
