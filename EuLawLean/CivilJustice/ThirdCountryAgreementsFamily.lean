import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 664/2009: agreements of Member States with third countries in family matters

Council Regulation (EC) No 664/2009 of 7 July 2009 establishing a procedure for the negotiation
and conclusion of agreements between Member States and third countries concerning jurisdiction,
recognition and enforcement of judgments and decisions in matrimonial matters, matters of
parental responsibility and matters relating to maintenance obligations, and the law applicable
to matters relating to maintenance obligations, OJ L 200, 31.7.2009, p. 46,
ELI <http://data.europa.eu/eli/reg/2009/664/oj>, CELEX 32009R0664.

## Version used

The only consolidated text, of 20 August 2009 (02009R0664-20090820). It differs from the
original only by the Corrigendum in OJ L 241, 17.9.2011, p. 35, which makes Art. 12(2) refer to
"Article 8(2) and (3)" instead of "Article 8(2) to (4)" (Art. 8 has no paragraph 4). EUR-Lex
lists the Regulation as in force. No pending proposal is modelled.

## Checked figures and rules

* Art. 1(2), (3): agreements on matters falling, entirely or partly, within Regulations
  2201/2003 or 4/2009, so far as they fall within exclusive Community competence, and not where
  the Community already has an agreement with that third country on the same subject-matter.
  Art. 2(1): bilateral agreements and the regional agreements of Art. 59(2)(a) of Regulation
  2201/2003 and Art. 69(3) of Regulation 4/2009.
* Art. 3: a written notification at the earliest possible moment before the opening of formal
  negotiations, with the documents, the subject-matter and the issues or provisions concerned.
* Art. 4(2): first, no Community negotiating mandate specifically envisaged within the next 24
  months; then the three cumulative conditions: (a) a specific interest due to economic,
  geographic, cultural, historical, social or political ties, (b) Community law not rendered
  ineffective, (c) the external relations policy not undermined. Art. 4(3): additional
  information may be requested.
* Art. 5(1): an authorising reasoned decision within 90 days of receipt of the notification,
  possibly with negotiating guidelines and particular clauses. Art. 5(2): a denunciation or a
  replacement clause.
* Art. 6: an opinion within 90 days of receipt of the notification; a request for discussions
  within 30 days of receipt of the opinion; a reasoned decision within 130 days of receipt of
  the notification without discussions, or within 30 days of the closure of the discussions.
* Art. 7: the Commission is an observer or is kept informed.
* Art. 8: before signature, notification of the outcome and the text; assessment against
  Art. 4(2)(b), Art. 4(2)(c) only where there are new and exceptional circumstances, and
  Art. 5(2); an authorising reasoned decision within 90 days.
* Art. 9: an opinion to the Member State, the European Parliament and the Council within 90
  days; the same 30, 130 and 30 days as Art. 6; notification of the decision to the European
  Parliament and the Council within 30 days of the decision.
* Arts. 10 and 11: confidentiality indications and the information of the other Member States.
* Art. 12: Arts. 3 to 11 for negotiations under way on entry into force; Art. 3, Art. 8(2) and
  (3) and Art. 9 for negotiations completed but not concluded (as corrected).
* Art. 13(1): a report no earlier than 7 July 2017. Art. 14: expiry three years after the
  report, counted from the first day of the month following its submission to the European
  Parliament or the Council, whichever is later; ongoing negotiations continue.
* Art. 15: entry into force on the 20th day following publication (20 August 2009).

## Assumptions

* The time limits in days are computed under Regulation 1182/71 (`EuLaw.Time.Reg1182_71`):
  the day of receipt does not count, and a limit falling on a Saturday, a Sunday or a public
  holiday (a parameter `hol`) runs to the end of the next working day.
* A request for additional information under Art. 4(3) does not suspend the time limits: the
  text provides no suspension.
* Art. 4(2), first sentence: a Community mandate specifically envisaged within the next 24
  months bars the authorisation, since Art. 5(1) requires the conditions of Art. 4(2) to be met.
  The 24 months are counted from receipt of the notification, with `addMonths`.
* Art. 12(2) leaves out Art. 8(1) but keeps Art. 9, whose limits run from "the notification
  referred to in Article 8(1)". The deadlines here are functions of a receipt date given as
  input; for that transitional case it is the receipt of the notification actually made.
* References to Regulation 2201/2003 are read as references to Regulation (EU) 2019/1111, which
  repealed it (Art. 104(2) of that Regulation); scope and competence are Boolean inputs.
* Art. 14(1): the three years run from the first day of the month after the later submission
  and the Regulation no longer applies from the same date three years later. Whether and when
  the report was submitted is an input: no submission date is assumed.
* Assessments of interest, effectiveness, external policy, new and exceptional circumstances
  and confidentiality are Boolean inputs.

The last part of the module covers the competence clause (Art. 1(1)), regional agreements
(Art. 2), the documentation (Art. 3(2)), guidelines and suggested clauses (Art. 5),
confidentiality marks (Art. 10), the content of the report (Art. 13(2), (3)) and the binding
effect (Art. 15).
-/

namespace EuLaw.CivilJustice.ThirdCountryAgreementsFamily

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 13 to 15) -/

/-- Publication in OJ L 200 of 31 July 2009. -/
def published : Date := ⟨2009, 7, 31⟩

/-- Art. 15: entry into force on the 20th day following publication (20 August 2009). -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 13(1): the review report may be submitted no earlier than 7 July 2017. -/
def reportEarliest : Date := ⟨2017, 7, 7⟩

/-- Art. 13(1): a report submitted on `d` respects the earliest date. -/
def reportTimely (d : Date) : Bool := decide (reportEarliest ≤ d)

/-- Art. 14(1), second subparagraph: the later of the submissions to the European Parliament
    and to the Council. -/
def laterSubmission (toParliament toCouncil : Date) : Date :=
  if toParliament ≤ toCouncil then toCouncil else toParliament

/-- Art. 14(1), second subparagraph: the three years start on the first day of the month
    following the later submission. -/
def expiryPeriodStart (toParliament toCouncil : Date) : Date :=
  let d := laterSubmission toParliament toCouncil
  (Date.mk d.year d.month 1).addMonths 1

/-- Art. 14(1): the Regulation expires three years after the start of the period. -/
def expiryDate (toParliament toCouncil : Date) : Date :=
  (expiryPeriodStart toParliament toCouncil).addMonths 36

/-- Arts. 14(1) and 15: the Regulation applies on `d`, given the dates on which the report was
    submitted to the European Parliament and to the Council (`none` while not submitted). -/
def inForce (report : Option (Date × Date)) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && report.all fun r => decide (d < expiryDate r.1 r.2)

/-- Art. 14(2): negotiations entered into under the Regulation and ongoing on the expiry date
    may continue and be completed under it, even after expiry. -/
def procedureContinues (report : Option (Date × Date)) (d : Date)
    (ongoingOnExpiry : Bool) : Bool :=
  inForce report d || (decide (entryIntoForce ≤ d) && report.isSome && ongoingOnExpiry)

/-- Art. 14(1): a report submitted on the earliest date of Art. 13(1) to both institutions
    makes the Regulation expire on 1 August 2020 at the earliest. -/
theorem earliest_expiry : expiryDate reportEarliest reportEarliest = ⟨2020, 8, 1⟩ := by decide

/-- Art. 14(1): while no report is submitted, the Regulation stays in force. -/
theorem in_force_without_report (d : Date) (h : entryIntoForce ≤ d) :
    inForce none d = true := by
  simp [inForce, h]

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(1): the agreements covered. -/
inductive AgreementKind where
  /-- Art. 2(1)(a): a bilateral agreement between a Member State and a third country. -/
  | bilateral
  /-- Art. 2(1)(b): a regional agreement under Art. 59(2)(a) of Regulation 2201/2003 or
      Art. 69(3) of Regulation 4/2009. -/
  | regional
  deriving DecidableEq, Repr

/-- Arts. 1(1) and 3(1): what the Member State seeks to do. -/
inductive Purpose where
  /-- Amend an existing agreement. -/
  | amendExisting
  /-- Negotiate and conclude a new agreement. -/
  | concludeNew
  deriving DecidableEq, Repr

/-- The facts of an envisaged agreement relevant to scope (Arts. 1 and 2). -/
structure Envisaged where
  /-- Art. 2(1): bilateral or regional. -/
  kind : AgreementKind
  /-- Art. 1(1): amendment or new agreement. -/
  purpose : Purpose
  /-- Art. 1(2): the matters fall, entirely or partly, within Regulation 2201/2003 (now
      2019/1111) or Regulation 4/2009. -/
  familyMatters : Bool
  /-- Art. 1(2): those matters fall within the exclusive competence of the Community. -/
  exclusiveCompetence : Bool
  /-- Art. 1(3): the Community has already concluded an agreement with that third country on
      the same subject-matter. -/
  unionAgreementExists : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2), (3): the Regulation applies to the envisaged agreement. -/
def Envisaged.inScope (e : Envisaged) : Bool :=
  e.familyMatters && e.exclusiveCompetence && !e.unionAgreementExists

/-- Art. 1(3): an existing Community agreement on the same subject-matter excludes the
    procedure, whatever the other facts. -/
theorem union_agreement_excludes (e : Envisaged) (h : e.unionAgreementExists = true) :
    e.inScope = false := by
  simp [Envisaged.inScope, h]

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification of the intention to negotiate. -/
structure Notification where
  /-- Art. 3(1): made in writing. -/
  inWriting : Bool
  /-- Art. 3(1): made before the envisaged opening of formal negotiations. -/
  beforeFormalNegotiations : Bool
  /-- Art. 3(2): the existing agreement, draft agreement or draft proposal and other relevant
      documents, as appropriate. -/
  documents : Bool
  /-- Art. 3(2): the subject-matter of the negotiations is described. -/
  subjectMatter : Bool
  /-- Art. 3(2): the issues to be addressed, or the provisions to be amended, are specified. -/
  issues : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the notification meets the requirements of form, timing and content. -/
def Notification.complete (n : Notification) : Bool :=
  n.inWriting && n.beforeFormalNegotiations && n.documents && n.subjectMatter && n.issues

/-! ## Assessment (Art. 4) -/

/-- Art. 4(2)(a): the ties that may found a specific interest. -/
inductive Tie where
  /-- Economic ties. -/
  | economic
  /-- Geographic ties. -/
  | geographic
  /-- Cultural ties. -/
  | cultural
  /-- Historical ties. -/
  | historical
  /-- Social ties. -/
  | social
  /-- Political ties. -/
  | political
  deriving DecidableEq, Repr

/-- The elements of the Commission's assessment under Art. 4(2). -/
structure Assessment where
  /-- Art. 4(2), first sentence: the date on which a relevant Community negotiating mandate is
      specifically envisaged, if any. -/
  unionMandate : Option Date := none
  /-- Art. 4(2)(a): the ties shown by the information provided. -/
  ties : List Tie
  /-- Art. 4(2)(a): the information shows a specific interest in concluding the agreement. -/
  specificInterest : Bool
  /-- Art. 4(2)(b): Community law is not rendered ineffective and its system not undermined. -/
  unionLawIntact : Bool
  /-- Art. 4(2)(c): the object and purpose of the external relations policy are not
      undermined. -/
  externalPolicyIntact : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), first sentence: a mandate is specifically envisaged within the next 24 months
    from receipt of the notification on `received`. -/
def mandateEnvisagedSoon (received : Date) (m : Option Date) : Bool :=
  m.any fun d => decide (d ≤ received.addMonths 24)

/-- Art. 4(2)(a): a specific interest due to at least one of the listed ties. -/
def Assessment.interestShown (a : Assessment) : Bool := a.specificInterest && !a.ties.isEmpty

/-- Arts. 4(2) and 5(1): the conditions for authorising formal negotiations. -/
def Assessment.mayOpen (received : Date) (a : Assessment) : Bool :=
  !mandateEnvisagedSoon received a.unionMandate &&
  a.interestShown && a.unionLawIntact && a.externalPolicyIntact

/-- Art. 4(2), first sentence: an envisaged Community mandate within 24 months bars the
    authorisation. -/
theorem mandate_bars (received : Date) (a : Assessment)
    (h : mandateEnvisagedSoon received a.unionMandate = true) :
    a.mayOpen received = false := by
  simp [Assessment.mayOpen, h]

/-- Art. 4(2)(a): without any of the listed ties there is no authorisation. -/
theorem no_ties_no_authorisation (received : Date) (a : Assessment) (h : a.ties = []) :
    a.mayOpen received = false := by
  simp [Assessment.mayOpen, Assessment.interestShown, h]

/-! ## Time limits (Arts. 5, 6, 8 and 9) -/

/-- Arts. 5(1), 6(1), 8(3) and 9(1): the last day for the authorising decision or for the
    opinion, 90 days after receipt of the notification. -/
def firstLimit (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 90)

/-- Arts. 6(2) and 9(2): the last day for the Member State to request discussions, 30 days
    after receipt of the opinion. -/
def discussionRequestLimit (hol : List Date) (opinionReceived : Date) : Nat :=
  periodEnd hol opinionReceived (.days 30)

/-- Arts. 6(3) and 9(3): without discussions, the last day for the reasoned decision, 130 days
    after receipt of the notification. -/
def decisionLimitNoDiscussions (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 130)

/-- Arts. 6(4) and 9(4): after discussions, the last day for the reasoned decision, 30 days
    after their closure. -/
def decisionLimitAfterDiscussions (hol : List Date) (closed : Date) : Nat :=
  periodEnd hol closed (.days 30)

/-- Art. 9(5): the last day for notifying the decision to the European Parliament and the
    Council, 30 days after the decision. -/
def notifyInstitutionsLimit (hol : List Date) (decided : Date) : Nat :=
  periodEnd hol decided (.days 30)

/-- The last day of a limit of Arts. 5 to 9, as a date. -/
def asDate (n : Nat) : Date := Date.ofDays n

/-- Arts. 6(2) and 9(2): the Member State's request for discussions, made on `requested`, is in
    time. -/
def requestInTime (hol : List Date) (opinionReceived requested : Date) : Bool :=
  decide (requested.toDays ≤ discussionRequestLimit hol opinionReceived)

/-- The course of a refusal procedure under Arts. 6 and 9. -/
inductive RefusalCourse where
  /-- No discussions were requested in time (Arts. 6(3), 9(3)). -/
  | noDiscussions
  /-- Discussions were held and closed on the given date (Arts. 6(4), 9(4)). -/
  | discussionsClosed (closed : Date)
  deriving DecidableEq, Repr

/-- Arts. 5(1), 6, 8(3) and 9: the last day for the Commission's reasoned decision, given
    whether the conditions are met and, if not, the course of the procedure. -/
def decisionLimit (hol : List Date) (received : Date) (conditionsMet : Bool)
    (course : RefusalCourse) : Nat :=
  if conditionsMet then firstLimit hol received
  else match course with
    | .noDiscussions => decisionLimitNoDiscussions hol received
    | .discussionsClosed c => decisionLimitAfterDiscussions hol c

/-- Arts. 5(1), 6, 8(3) and 9: the Commission decided on `decided` in time. -/
def decisionInTime (hol : List Date) (received : Date) (conditionsMet : Bool)
    (course : RefusalCourse) (decided : Date) : Bool :=
  decide (decided.toDays ≤ decisionLimit hol received conditionsMet course)

/-- Art. 6(1), (3): the decision without discussions is never due before the opinion: the
    130-day limit is never earlier than the 90-day limit. -/
theorem first_le_noDiscussions (hol : List Date) (received : Date) :
    firstLimit hol received ≤ decisionLimitNoDiscussions hol received := by
  unfold firstLimit decisionLimitNoDiscussions periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  have := nextWorkingDay_mono hol (show received.toDays + 90 ≤ received.toDays + 130 by omega)
  simp only [show (90 ≥ 2) = True by decide, show (130 ≥ 2) = True by decide, decide_true,
    ite_true]
  exact Nat.max_le.mpr
    ⟨Nat.le_trans this (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Arts. 5(1) and 6(1): the authorising decision is due at least 90 days after receipt. -/
theorem first_after_ninety (hol : List Date) (received : Date) :
    received.toDays + 90 ≤ firstLimit hol received :=
  days_le_periodEnd hol received 90

/-! ## The clause (Art. 5(2)) -/

/-- Art. 5(2): the clause the envisaged agreement must contain. -/
inductive Clause where
  /-- Art. 5(2)(a): full or partial denunciation on conclusion of a Community agreement with
      the same third country on the same subject-matter. -/
  | denunciation
  /-- Art. 5(2)(b): direct replacement of the relevant provisions by that later agreement. -/
  | replacement
  deriving DecidableEq, Repr

/-- Art. 5(2): the agreement contains one of the two clauses. -/
def hasClause (c : Option Clause) : Bool := c.isSome

/-! ## Commission participation (Art. 7) -/

/-- Art. 7: the Commission takes part as an observer or is kept informed throughout. -/
def commissionInvolved (observer keptInformed : Bool) : Bool := observer || keptInformed

/-! ## Authorisation to conclude (Arts. 8 and 9) -/

/-- The elements of the assessment of a negotiated agreement under Art. 8(2). -/
structure Negotiated where
  /-- Art. 8(1): the outcome and the text were notified before signature. -/
  notifiedBeforeSignature : Bool
  /-- Art. 8(2)(a): the condition of Art. 4(2)(b) is met. -/
  unionLawIntact : Bool
  /-- Art. 8(2)(b): there are new and exceptional circumstances concerning Art. 4(2)(c). -/
  newCircumstances : Bool
  /-- Art. 8(2)(b): the condition of Art. 4(2)(c) is met. -/
  externalPolicyIntact : Bool
  /-- Art. 8(2)(c): the clause of Art. 5(2) included. -/
  clause : Option Clause
  deriving DecidableEq, Repr

/-- Art. 8(2), (3): the conditions for authorising the conclusion. -/
def Negotiated.mayConclude (n : Negotiated) : Bool :=
  n.unionLawIntact && (!n.newCircumstances || n.externalPolicyIntact) && hasClause n.clause

/-- Art. 8(1): the Member State may sign only after notifying and once authorised. -/
def Negotiated.maySign (n : Negotiated) (authorised : Bool) : Bool :=
  n.notifiedBeforeSignature && authorised

/-- Art. 8(2)(b): without new and exceptional circumstances the external relations condition is
    not assessed again. -/
theorem external_policy_not_reassessed (n : Negotiated) (h : n.newCircumstances = false) :
    n.mayConclude = (n.unionLawIntact && hasClause n.clause) := by
  simp [Negotiated.mayConclude, h]

/-- Arts. 5(2) and 8(2)(c): an agreement without a denunciation or replacement clause cannot be
    authorised. -/
theorem no_clause_no_conclusion (n : Negotiated) (h : n.clause = none) :
    n.mayConclude = false := by
  simp [Negotiated.mayConclude, hasClause, h]

/-- The addressees of the Commission's opinion and decision under Art. 9. -/
inductive Addressee where
  /-- The Member State concerned. -/
  | memberState
  /-- The European Parliament. -/
  | parliament
  /-- The Council. -/
  | council
  deriving DecidableEq, Repr

/-- The stage of the procedure. -/
inductive Stage where
  /-- Opening of negotiations (Arts. 4 to 6). -/
  | opening
  /-- Conclusion of the agreement (Arts. 8 and 9). -/
  | conclusion
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 9(1), (5): who receives the Commission's opinion; for the conclusion stage
    the European Parliament and the Council receive it too. -/
def opinionAddressees : Stage → List Addressee
  | .opening => [.memberState]
  | .conclusion => [.memberState, .parliament, .council]

/-! ## Confidentiality and information (Arts. 10 and 11) -/

/-- Art. 11: what the Commission sends to the other Member States. -/
inductive Item where
  /-- A notification under Art. 3 or 8. -/
  | notification
  /-- The accompanying documents. -/
  | documents
  /-- A reasoned decision under Art. 5, 6, 8 or 9. -/
  | decision
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: the item is sent to the other Member States, unless the Member State
    indicated that it cannot be shared with them; accompanying documents only if necessary. -/
def sentToMemberStates (i : Item) (shareable necessary : Bool) : Bool :=
  shareable && (i != .documents || necessary)

/-! ## Transitional provisions (Art. 12) -/

/-- Art. 12: the state of a Member State's negotiations on 20 August 2009. -/
inductive TransitionalStage where
  /-- Negotiations not started: the full procedure. -/
  | notStarted
  /-- Art. 12(1): negotiations started. -/
  | negotiating
  /-- Art. 12(2): negotiations completed, agreement not concluded. -/
  | completedNotConcluded
  deriving DecidableEq, Repr

/-- Art. 12: whether paragraph `para` of Article `art` (`none` for the whole article) of the
    procedure (Arts. 3 to 11) applies. -/
def provisionApplies (s : TransitionalStage) (art : Nat) (para : Option Nat) : Bool :=
  match s with
  | .notStarted | .negotiating => decide (3 ≤ art) && decide (art ≤ 11)
  | .completedNotConcluded =>
    art == 3 || art == 9 || (art == 8 && (para == some 2 || para == some 3))

/-- Art. 12(2), as corrected: for negotiations completed before entry into force, Art. 8(1)
    does not apply, but the assessment and decision of Art. 8(2) and (3) do. -/
theorem completed_skips_8_1 :
    provisionApplies .completedNotConcluded 8 (some 1) = false ∧
    provisionApplies .completedNotConcluded 8 (some 3) = true ∧
    provisionApplies .completedNotConcluded 4 none = false := by decide

/-! ## Remaining provisions of Arts. 1, 2, 3, 5 and 13 -/

/-- Art. 1(1), second subparagraph: the procedure leaves the competences as they are: whatever
    share the Community had before it has after an authorisation. -/
inductive Competence where
  | community
  | memberState
  | shared
  deriving DecidableEq, Repr

/-- Art. 1(1), second subparagraph: the competence after the procedure is the one before. -/
def competenceAfter (before : Competence) (_authorised : Bool) : Competence := before

/-- Art. 1(1): an authorisation transfers no competence. -/
theorem no_transfer (c : Competence) : competenceAfter c true = competenceAfter c false := rfl

/-- Art. 2(1)(a) and (b): the parties to an agreement. -/
structure Parties where
  memberStates : List String
  thirdCountries : List String
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): a bilateral agreement has one Member State and one third country. -/
def Parties.bilateral (p : Parties) : Bool :=
  p.memberStates.length == 1 && p.thirdCountries.length == 1

/-- Art. 2(2): in the context of a regional agreement, a duty of "the Member State" falls on
    each Member State concerned. -/
def dutyHolders (p : Parties) : List String := p.memberStates

/-- Art. 2(2): a duty is met when every Member State concerned has met it. -/
def dutyMet (p : Parties) (done : String → Bool) : Bool := (dutyHolders p).all done

/-- Art. 2(2): a single Member State that has not notified leaves the duty unmet. -/
theorem one_missing_state (p : Parties) (done : String → Bool) (s : String)
    (hs : s ∈ p.memberStates) (h : done s = false) : dutyMet p done = false := by
  cases hd : dutyMet p done with
  | false => rfl
  | true =>
    have := List.all_eq_true.mp hd s hs
    simp [h] at this

/-- Art. 3(2): the documents joined "as appropriate": the existing agreement for an amendment,
    the draft agreement or proposal otherwise. -/
def documentsExpected (amendment : Bool) : List String :=
  if amendment then ["existing agreement", "provisions to be amended"]
  else ["draft agreement or draft proposal", "issues to be addressed"]

/-- Art. 5(1), second subparagraph: what the Commission may add to its authorisation. -/
structure AuthorisationExtras where
  guidelinesProposed : Bool := false
  /-- Particular clauses whose inclusion is requested. -/
  clausesRequested : List String := []
  deriving DecidableEq, Repr

/-- Art. 5(1), second subparagraph: guidelines and requests are open to the Commission only if
    necessary. -/
def AuthorisationExtras.lawful (x : AuthorisationExtras) (necessary : Bool) : Bool :=
  necessary || (!x.guidelinesProposed && x.clausesRequested.isEmpty)

/-- Art. 5(2), second and third subparagraphs: the suggested wordings. -/
def suggestedWording : Clause → String
  | .denunciation =>
      "(name(s) of the Member State(s)) shall denounce this Agreement, in part or in full, if " ++
      "and when the European Community or the European Community and its Member States conclude " ++
      "an Agreement with (name(s) of the third country(ies)) on the same matters of civil " ++
      "justice as those governed by this Agreement"
  | .replacement =>
      "This Agreement or certain provisions of this Agreement shall cease to be applicable on " ++
      "the day when an Agreement between the European Community or the European Community and " ++
      "its Member States, on the one hand, and (name(s) of the third country(ies)), on the " ++
      "other hand, has entered into force, in respect of the matters governed by the latter " ++
      "Agreement"

/-- Art. 5(2): the state of the Member State's agreement after a Community agreement with the
    same third country on the same subject matter enters into force. -/
inductive AfterCommunityAgreement where
  /-- Point (a): the Member State still has to denounce it. -/
  | denunciationOwed
  /-- Point (b): the relevant provisions cease to apply by themselves. -/
  | replaced
  deriving DecidableEq, Repr

/-- Art. 5(2): the effect of each clause. -/
def clauseEffect : Clause → AfterCommunityAgreement
  | .denunciation => .denunciationOwed
  | .replacement => .replaced

/-- Art. 5(2): only the replacement clause works without a further act. -/
theorem clauses_differ : clauseEffect .denunciation ≠ clauseEffect .replacement := by decide

/-- Art. 13(2): what the report concludes. -/
inductive ReportConclusion where
  /-- Point (a): the Regulation should expire on the date of Art. 14(1). -/
  | confirmExpiry
  /-- Point (b): it should be replaced from that date by a new Regulation. -/
  | recommendReplacement
  deriving DecidableEq, Repr

/-- Art. 13(3): a legislative proposal accompanies the report exactly when it recommends a
    replacement. -/
def reportComplete (c : ReportConclusion) (proposalAttached : Bool) : Bool :=
  match c with
  | .confirmExpiry => true
  | .recommendReplacement => proposalAttached

/-- Art. 13(3): recommending a replacement without a proposal is incomplete. -/
theorem replacement_needs_proposal : reportComplete .recommendReplacement false = false := rfl

/-- Art. 10: when giving information under Arts. 3, 4(3) and 8 the Member State may mark it
    confidential and say whether it can be shared. -/
structure Marking where
  confidential : Bool := false
  mayBeShared : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 10 and 11: unmarked information is shared; marked information only with permission. -/
def Marking.shareable (m : Marking) : Bool := !m.confidential || m.mayBeShared

/-- Arts. 10 and 11: confidential information that may not be shared never leaves the
    Commission, whatever the item. -/
theorem confidential_stays (i : Item) (n : Bool) :
    sentToMemberStates i (Marking.shareable ⟨true, false⟩) n = false := by
  cases i <;> cases n <;> rfl

/-- Art. 15, second subparagraph: the Regulation binds the Member States in accordance with the
    Treaty; recital 25: Denmark is not bound by it. -/
def boundBy (isDenmark : Bool) : Bool := !isDenmark

end EuLaw.CivilJustice.ThirdCountryAgreementsFamily
