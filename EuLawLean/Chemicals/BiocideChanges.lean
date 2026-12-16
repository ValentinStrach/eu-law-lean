import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Changes of biocidal products: Commission Implementing Regulation (EU) No 354/2013

Source: Commission Implementing Regulation (EU) No 354/2013 of 18 April 2013 on changes of
biocidal products authorised in accordance with Regulation (EU) No 528/2012 of the European
Parliament and of the Council, OJ L 109, 19.4.2013, p. 4, CELEX 32013R0354, ELI
<https://eur-lex.europa.eu/eli/reg_impl/2013/354/oj>, retrieved from CELLAR on 16 December
2026 (never consolidated; the CELEX text carries version 32013R0354). The Biocidal Products
Regulation 528/2012 is modelled in `EuLawLean/Chemicals/Biocides.lean`, and the same-product
procedure of Regulation 414/2013 in `EuLawLean/Chemicals/SameBiocidalProducts.lean`.

Checked figures and rules:
* Art. 1: the Regulation governs changes of the information submitted with the initial
  application for authorisation of biocidal products or product families under Directive
  98/8/EC and Regulation 528/2012, sought under Art. 50(2) of that Regulation.
* Art. 2: changes are classified by the criteria of the Annex, whose tables list certain
  categories; the Agency gives an opinion on the classification of an unlisted change
  within 45 days of the request and payment of the fee, published after deletion of
  confidential information.
* Art. 3: the Agency draws up guidelines after consulting the Member States, the Commission
  and interested parties, updated with the opinions, contributions and technical progress.
* Art. 4: one notification or application per change, except (a) a series of administrative
  changes affecting different products in the same manner, (b) a series affecting the same
  product, (c) several changes of one product where one is major (or minor) and the others
  are a direct consequence, where all follow a new classification, or where all follow a
  specific authorisation condition, and (d) where the evaluating Member State or the Agency
  confirms the practical feasibility; a group with a minor change and no major one follows
  Arts. 7 or 12, a group with a major change follows Arts. 8 or 13.
* Art. 5: the application contains the form (list of affected authorisations (a), Member
  States concerned (b), reference Member State for national authorisations (c) or
  evaluating Member State for major Union changes (d), draft revised summary in the
  required languages (e)), the description of the changes (2), of their relations (3), the
  supporting documents on Arts. 19 or 25 of Regulation 528/2012 (4) and the Agency's opinion
  where relevant (5).
* Art. 6: national administrative changes, notified to every Member State concerned with the
  fee; within 12 months after implementation, but before it for Annex Title 1 Section 1
  changes; a Member State objects within 30 days or is deemed to agree; the others amend
  the authorisation.
* Arts. 7 and 8: national minor and major changes; rejection if the fee is unpaid within 30
  days; validation within 30 days of acceptance (additional information normally at most 45
  days for minor, 90 for major, then validation within 30 days of receipt); evaluation
  within 90 days (minor) or 180 days (major); suspension for additional information, 45 or
  90 days in total; disagreement within 45 or 90 days; agreement notified within 30 days.
* Art. 9: products authorised under Art. 26 of Regulation 528/2012 notify each Member State
  where they are made available, and submit the revised summary in that State's language.
* Art. 9a: a change already agreed elsewhere: notification (administrative) or application
  (minor, major) to the additional Member State; fee within 30 days; deemed agreement after
  45 days (minor) or 90 days (major); agreement notified within 30 days.
* Art. 10: a Member State may propose refusal under Art. 37 of Regulation 528/2012; without
  agreement, or after an objection under Art. 6(3), the reference Member State refers the
  matter to the coordination group (Art. 35 of that Regulation), whose Arts. 35 and 36 apply.
* Art. 11: Union administrative changes notified to the Agency with the fee; same 12-month
  and pre-implementation windows; Agency opinion within 30 days; rejection for non-payment
  within 30 days, appealable under Art. 77 of Regulation 528/2012; transmission of the
  summary within 30 days.
* Arts. 12 and 13: Union minor and major changes; fee within 30 days; validation within 30
  days of acceptance; Agency opinion within 90 days of a validated minor application; for a
  major change, evaluation by the evaluating Member State within 180 days, 30 days of
  written comments, then the Agency's opinion within 90 days.
* Art. 14: Section 2 administrative changes may be implemented any time before completion;
  Section 1 ones at the earliest on explicit agreement or 45 days after notification,
  whichever is earliest; a rejected change is ceased within 30 days.
* Art. 15: a Union minor change after the Agency's favourable opinion in the Register, a
  national one after the reference Member State's agreement in the Register; cessation
  within 30 days if rejected.
* Art. 16: major changes only after agreement and amendment of the authorisation.
* Art. 17: authorisation holders supply information on request without delay.
* Art. 18: entry into force on the twentieth day following publication (OJ of 19 April
  2013, so 9 May 2013) and application from 1 September 2013.

Assumptions:
* The Annex's change tables are not reproduced: each proposed change carries its category
  as data, and the three categories are ordered administrative, minor, major.
* Day counts are calendar days, as the act states them; the Regulation 1182/71 working-day
  rules are not applied.
* "Months" for the 12-month notification window are calendar months (`Date.addMonths`).
* Member States are modelled as identifiers in lists; languages only by a Boolean.
* Art. 5(1)(c) and (d) are folded into one confirmation field.

Not modelled: the Annex's change tables and the classification criteria themselves, the
content of the application form, the fees, the appeal procedure, the mutual recognition
details of Arts. 35 and 36 of Regulation 528/2012, and the language requirements beyond a
Boolean.
-/

namespace EuLaw.Chemicals.BiocideChanges

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1: a change of a product authorised under Directive 98/8/EC or Regulation 528/2012,
    sought under Art. 50(2) of the latter. -/
def inScope (authorised : Bool) (underArticle50 : Bool) : Bool := authorised && underArticle50

/-- Art. 1: an unauthorised product is out of scope. -/
theorem not_in_scope_without_authorisation (h : Bool) : inScope false h = false := rfl

/-- Art. 1: authorisation and an Art. 50(2) request are both needed. -/
theorem in_scope_needs_both (a b : Bool) (h : inScope a b = true) : a = true ∧ b = true := by
  have h' := h
  simp only [inScope, Bool.and_eq_true] at h'
  exact h'

/-! ## Art. 2: classification (the Annex tables as data) -/

/-- The three categories of changes of products (Annex to the Regulation). -/
inductive Category where
  | administrative
  | minor
  | major
  deriving DecidableEq, Repr

/-- Severity rank: administrative, then minor, then major. -/
def rank : Category → Nat
  | .administrative => 0
  | .minor => 1
  | .major => 2

/-- The more onerous of two categories. -/
def maxCategory (a b : Category) : Category := if rank a ≤ rank b then b else a

/-- Art. 4: the category of a group of changes, the most onerous one. -/
def groupCategory (cs : List Category) : Category := cs.foldl maxCategory .administrative

/-- The maximum of two categories is at least the first. -/
theorem rank_le_max_left (a b : Category) : rank a ≤ rank (maxCategory a b) := by
  unfold maxCategory
  split
  · next h => exact h
  · next _ => exact Nat.le_refl _

/-- The maximum of two categories is at least the second. -/
theorem rank_le_max_right (a b : Category) : rank b ≤ rank (maxCategory a b) := by
  unfold maxCategory
  split
  · next _ => exact Nat.le_refl _
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Folding a maximum never lowers the starting category. -/
theorem rank_le_foldl (init : Category) (l : List Category) :
    rank init ≤ rank (l.foldl maxCategory init) := by
  induction l generalizing init with
  | nil => exact Nat.le_refl _
  | cons a t ih =>
      exact Nat.le_trans (rank_le_max_left init a) (ih (maxCategory init a))

/-- Folding a maximum reaches at least every member of the list. -/
theorem rank_le_foldl_of_mem (c : Category) (init : Category) (l : List Category)
    (hc : c ∈ l) : rank c ≤ rank (l.foldl maxCategory init) := by
  induction l generalizing init with
  | nil => cases hc
  | cons a t ih =>
      rw [List.mem_cons] at hc
      rcases hc with heq | hc
      · rw [heq]
        exact Nat.le_trans (rank_le_max_right init a) (rank_le_foldl (maxCategory init a) t)
      · exact ih (maxCategory init a) hc

/-- Art. 4: grouping changes never downgrades one of them. -/
theorem group_not_downgraded (cs : List Category) (c : Category) (hc : c ∈ cs) :
    rank c ≤ rank (groupCategory cs) :=
  rank_le_foldl_of_mem c .administrative cs hc

/-- Art. 4: a group of administrative changes stays administrative. -/
theorem group_administrative :
    groupCategory [.administrative, .administrative] = .administrative := rfl

/-- Art. 4: one major change makes the group major. -/
theorem group_with_major : groupCategory [.minor, .major] = .major := rfl

/-- Art. 4: a minor change with administrative ones makes the group minor. -/
theorem group_with_minor : groupCategory [.administrative, .minor] = .minor := rfl

/-- Art. 2(2): the time limit for the Agency's classification opinion, in days. -/
def classificationOpinionDays : Nat := 45

/-! ## Art. 3: guidelines -/

/-- Art. 3: the consultation before the Agency's guidelines. -/
structure Guidelines where
  consultedMemberStates : Bool
  consultedCommission : Bool
  consultedInterestedParties : Bool
  deriving Repr

/-- Art. 3(1): the guidelines are drawn up after consulting the three groups. -/
def guidelinesValid (g : Guidelines) : Bool :=
  g.consultedMemberStates && g.consultedCommission && g.consultedInterestedParties

/-- Art. 3(1): every consultation is necessary. -/
theorem guidelines_need_all_three (g : Guidelines) (h : guidelinesValid g = true) :
    g.consultedMemberStates = true ∧ g.consultedCommission = true ∧
      g.consultedInterestedParties = true := by
  have h' := h
  simp only [guidelinesValid, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-- Art. 3(1): all three consultations together are enough. -/
theorem guidelines_complete :
    guidelinesValid { consultedMemberStates := true, consultedCommission := true, consultedInterestedParties := true } = true :=
  rfl

/-! ## Art. 4: grouping and the procedure per category -/

/-- Art. 4: whether one application may cover the group. -/
def mayGroup (administrativeSameSeries majorWithConsequences minorWithConsequences
    newClassification authorisationCondition feasible : Bool) : Bool :=
  administrativeSameSeries || majorWithConsequences || minorWithConsequences ||
    newClassification || authorisationCondition || feasible

/-- Art. 4(2)(c)(1): a major change with direct consequences may be grouped even without the
    other grounds. -/
theorem grouping_on_major :
    mayGroup false true false false false false = true := rfl

/-- Art. 4(2): without any ground, changes are split. -/
theorem no_grouping_without_ground :
    mayGroup false false false false false false = false := rfl

/-- The procedure article of a change: national (false) or Union (true) authorisation
    (Arts. 6 to 8 and 11 to 13). -/
def procedureArticle (unionAuth : Bool) (c : Category) : Nat :=
  match unionAuth, c with
  | false, .administrative => 6
  | false, .minor => 7
  | false, .major => 8
  | true, .administrative => 11
  | true, .minor => 12
  | true, .major => 13

/-- Art. 8: the national major-change procedure. -/
theorem national_major : procedureArticle false .major = 8 := rfl

/-- Art. 13: the Union major-change procedure. -/
theorem union_major : procedureArticle true .major = 13 := rfl

/-- Chapters II and III: no category has the same procedure article on both routes. -/
theorem routes_differ (c : Category) : procedureArticle false c ≠ procedureArticle true c := by
  cases c <;> decide

/-! ## Art. 5: information requirements -/

/-- Art. 5(1): the application form. -/
structure Form where
  /-- (a) all authorisations affected. -/
  affectedListed : Bool
  /-- (b) the Member States concerned. -/
  memberStatesListed : Bool
  /-- (c) and (d) the reference or evaluating Member State, with its written confirmation
      where it is not the initial evaluator. -/
  referenceConfirmed : Bool
  /-- (e) the draft revised summary, where relevant. -/
  draftSummary : Bool
  deriving Repr

/-- Art. 5(1): the form is complete with its listed items. -/
def formComplete (f : Form) : Bool :=
  f.affectedListed && f.memberStatesListed && f.referenceConfirmed && f.draftSummary

/-- Art. 5(1)(b): the Member States concerned are necessary. -/
theorem form_needs_member_states (f : Form) (h : formComplete f = true) :
    f.memberStatesListed = true := by
  have h' := h
  simp only [formComplete, Bool.and_eq_true] at h'
  exact h'.1.1.2

/-- Art. 5: the whole application, with the form and items (2) to (5). -/
structure ChangeApplication where
  form : Form
  /-- (2) all the changes sought are described. -/
  changesDescribed : Bool
  /-- (3) the relations between the changes. -/
  relationsDescribed : Bool
  /-- (4) the supporting documents on Arts. 19 or 25 of Regulation 528/2012. -/
  supportingDocuments : Bool
  /-- (5) the Agency's classification opinion is needed. -/
  opinionRelevant : Bool
  /-- (5) the Agency's opinion is available. -/
  opinionAvailable : Bool

/-- Art. 5: the application is complete with the form, the descriptions, the supporting
    documents and the opinion only where relevant. -/
def applicationComplete (a : ChangeApplication) : Bool :=
  formComplete a.form && a.changesDescribed && a.relationsDescribed &&
    a.supportingDocuments && (!a.opinionRelevant || a.opinionAvailable)

/-- Art. 5(5): the opinion is needed only where relevant. -/
theorem opinion_only_when_relevant (a : ChangeApplication) (hr : a.opinionRelevant = false) :
    applicationComplete { a with opinionAvailable := false } = applicationComplete a := by
  simp [applicationComplete, hr]

/-- Art. 5(4): the supporting documents are necessary. -/
theorem application_needs_supporting_documents (a : ChangeApplication)
    (h : applicationComplete a = true) : a.supportingDocuments = true := by
  have h' := h
  simp only [applicationComplete, Bool.and_eq_true] at h'
  exact h'.1.2

/-! ## Arts. 6, 7, 8, 11, 12 and 13: time limits -/

/-- Art. 6(2) and 11(2): notification within 12 months after implementation, or before it
    for Annex Title 1 Section 1 changes. -/
inductive AnnexSection where
  | section1
  | section2
  deriving DecidableEq, Repr

/-- The latest date of notification: the implementation date for Section 1 changes (they are
    notified before), 12 months after it otherwise (Arts. 6(2) and 11(2)). -/
def notificationDeadline (implemented : Date) (s : AnnexSection) : Date :=
  match s with
  | .section1 => implemented
  | .section2 => implemented.addMonths 12

/-- Art. 6(2): a Section 1 change is notified at the latest when implemented. -/
theorem section1_deadline (d : Date) : notificationDeadline d .section1 = d := rfl

/-- Art. 6(2): a Section 2 change is notified at the latest 12 months after implementation.
    -/
theorem section2_deadline (d : Date) :
    notificationDeadline d .section2 = d.addMonths 12 := rfl

/-- Art. 6(3) and 11(3): the days for a Member State to object, or the Agency to give its
    opinion, after the notification. -/
def notificationDays : Nat := 30

/-- Art. 6(3): a Member State that has not objected within 30 days is deemed to agree. -/
def deemedAgreed (objected : Bool) (days : Nat) : Bool :=
  !objected || decide (notificationDays < days)

/-- Art. 6(3): no objection in time means agreement. -/
theorem agreed_without_objection : deemedAgreed false 1 = true := rfl

/-- Art. 6(3): an objection within 30 days prevents the deemed agreement. -/
theorem objection_in_time : deemedAgreed true 30 = false := rfl

/-- Art. 6(3): an objection after 30 days is too late, agreement is deemed. -/
theorem late_objection : deemedAgreed true 31 = true := rfl

/-- Art. 7(3), 8(3), 12(3) and 13(3): the validation time limit, in days from acceptance. -/
def validationDays : Nat := 30

/-- Art. 7(3) and 12(3): the usual time limit for additional information, in days. -/
def minorAdditionalInfoDays : Nat := 45

/-- Art. 8(3), 12(5) and 13(4): the usual time limit for additional information on a major
    change, in days. -/
def majorAdditionalInfoDays : Nat := 90

/-- Art. 7(4): the evaluation time limit of a national minor change, in days. -/
def minorEvaluationDays : Nat := 90

/-- Art. 8(4) and 13(5): the evaluation time limit of a major change, in days. -/
def majorEvaluationDays : Nat := 180

/-- Art. 7(6): the days for the Member States to disagree on a minor change. -/
def minorDisagreementDays : Nat := 45

/-- Art. 8(6): the days for the Member States to disagree on a major change. -/
def majorDisagreementDays : Nat := 90

/-- Art. 12(4): the Agency's opinion time limit for a Union minor change, in days from
    validation. -/
def unionMinorOpinionDays : Nat := 90

/-- Art. 13(7): the Agency's opinion time limit for a Union major change, in days from the
    evaluation conclusions. -/
def unionMajorOpinionDays : Nat := 90

/-- Art. 7(7) and 8(7): the days to inform the applicant of the agreement. -/
def informDays : Nat := 30

/-- Art. 7(4) and 8(4): a major change is evaluated twice as long as a minor one. -/
theorem major_twice_minor : majorEvaluationDays = 2 * minorEvaluationDays := rfl

/-- Art. 7(6) and 8(6): the disagreement window is longer for a major change. -/
theorem major_disagreement_longer : minorDisagreementDays < majorDisagreementDays := by decide

/-- Art. 7(3) and 8(4): validation precedes evaluation. -/
theorem validation_before_evaluation : validationDays < minorEvaluationDays := by decide

/-- Art. 7(5) and 8(5): the additional information window is longer for a major change. -/
theorem major_info_window_longer : minorAdditionalInfoDays < majorAdditionalInfoDays := by decide

/-- Art. 7(2): the applicant has 30 days to pay the fee, or the application is rejected. -/
def feeDays : Nat := 30

/-- Art. 7(2): rejection when the fee is unpaid at the end of 30 days. -/
def feeUnpaidRejects (paid : Bool) (days : Nat) : Bool := !paid && decide (feeDays ≤ days)

/-- Art. 7(2): an unpaid fee after 30 days rejects the application. -/
theorem unpaid_fee_rejects : feeUnpaidRejects false 30 = true := rfl

/-- Art. 7(2): a paid fee never rejects. -/
theorem paid_fee_accepts (d : Nat) : feeUnpaidRejects true d = false := rfl

/-! ## Art. 9: products authorised under Art. 26 of Regulation 528/2012 -/

/-- Art. 9(1): every Member State where the product is made available is notified. -/
def allNotified (madeAvailable notified : List String) : Bool :=
  madeAvailable.all (fun ms => notified.any (fun n => n == ms))

/-- Art. 9(1): a Member State left out is not notified. -/
theorem missing_member_state : allNotified ["FR", "DE", "IT"] ["FR", "DE"] = false := rfl

/-- Art. 9(1): the order of notification does not matter. -/
theorem all_member_states_notified : allNotified ["FR", "DE"] ["DE", "FR"] = true := rfl

/-! ## Art. 9a: changes already agreed in other Member States -/

/-- Art. 9a(4): the days to agree a minor change already agreed elsewhere. -/
def agreedMinorDays : Nat := 45

/-- Art. 9a(4): the days to agree a major change already agreed elsewhere. -/
def agreedMajorDays : Nat := 90

/-- Art. 9a(5): the days to inform the applicant after the agreement. -/
def agreedInformDays : Nat := 30

/-- Art. 9a(4): the period to agree follows the category. -/
theorem agreed_period_scales (c : Category) :
    (match c with | .major => agreedMajorDays | _ => agreedMinorDays) =
      (match c with | .major => 90 | _ => 45) := by
  cases c <;> rfl

/-! ## Art. 10: coordination group -/

/-- Art. 10(2): a disagreement, or an objection under Art. 6(3), sends the matter to the
    coordination group. -/
def refersToGroup (noAgreement : Bool) (objected : Bool) : Bool := noAgreement || objected

/-- Art. 10(2): a lack of agreement is referred. -/
theorem refers_without_agreement : refersToGroup true false = true := rfl

/-- Art. 10(2): an objection is referred. -/
theorem refers_after_objection : refersToGroup false true = true := rfl

/-- Art. 10(2): with agreement and no objection there is nothing to refer. -/
theorem no_referral_when_agreed : refersToGroup false false = false := rfl

/-! ## Arts. 14, 15 and 16: implementation -/

/-- When a change may be implemented. -/
inductive Gate where
  /-- Before completion of the procedure (Art. 14(1), Section 2). -/
  | beforeProcedure
  /-- At the earliest on explicit agreement or 45 days after notification (Art. 14(1),
      Section 1). -/
  | agreementOr45Days
  /-- After the Agency's opinion or the agreement in the Register (Art. 15). -/
  | opinionOrAgreement
  /-- Only after agreement and amendment of the authorisation (Art. 16). -/
  | afterAgreement
  deriving DecidableEq, Repr

/-- Arts. 14 to 16: the implementation gate of each category. -/
def implementationGate : Category → Gate
  | .administrative => .agreementOr45Days
  | .minor => .opinionOrAgreement
  | .major => .afterAgreement

/-- Art. 16: a major change waits for the agreement. -/
theorem major_gate : implementationGate .major = .afterAgreement := rfl

/-- Art. 15: a minor change may start with the opinion. -/
theorem minor_gate : implementationGate .minor = .opinionOrAgreement := rfl

/-- Arts. 15 and 16: the minor and major gates differ. -/
theorem gates_differ : implementationGate .minor ≠ implementationGate .major := by decide

/-- Art. 14(1): the earliest implementation of a Section 1 administrative change, in days
    after notification: the agreement date or 45 days, whichever is earliest. -/
def earliestImplementation (agreedDay : Nat) : Nat := min agreedDay 45

/-- Art. 14(1): implementation never waits more than 45 days. -/
theorem implementation_at_most_45 (a : Nat) : earliestImplementation a ≤ 45 :=
  Nat.min_le_right _ _

/-- Art. 14(1): an explicit agreement allows earlier implementation. -/
theorem implementation_after_agreement (a : Nat) : earliestImplementation a ≤ a :=
  Nat.min_le_left _ _

/-- Art. 14(1): with agreement on the tenth day, implementation on that day. -/
theorem early_agreement : earliestImplementation 10 = 10 := rfl

/-- Art. 14(1): without an earlier agreement, from the forty-fifth day. -/
theorem no_agreement_45 : earliestImplementation 100 = 45 := rfl

/-- Art. 14(2) and 15(2): after a rejection, the change is ceased within 30 days. -/
def cessationDays : Nat := 30

/-! ## Art. 17: monitoring -/

/-- Art. 17: information on the implementation of a change is supplied when requested. -/
def suppliesInfo (requested supplied : Bool) : Bool := !requested || supplied

/-- Art. 17: a request without information is not satisfied. -/
theorem request_needs_info : suppliesInfo true false = false := rfl

/-- Art. 17: without a request nothing is due. -/
theorem no_request_no_info : suppliesInfo false false = true := rfl

/-! ## Art. 18: entry into force -/

/-- Publication in the Official Journal (OJ L 109, 19.4.2013, p. 4). -/
def published : Date := ⟨2013, 4, 19⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 18: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 18: the date of application. -/
def appliesFrom : Date := ⟨2013, 9, 1⟩

/-- Art. 18: the Regulation applies only after it entered into force. -/
theorem application_after_entry : inForce.toDays < appliesFrom.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Chemicals.BiocideChanges
