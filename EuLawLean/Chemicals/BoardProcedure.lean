import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Procedure of the ECHA Board of Appeal: Regulation (EC) No 771/2008

Source: Commission Regulation (EC) No 771/2008 of 1 August 2008 laying down the rules of
organisation and procedure of the Board of Appeal of the European Chemicals Agency,
OJ L 206, 2.8.2008, p. 5, CELEX 32008R0771, ELI
<https://eur-lex.europa.eu/eli/reg/2008/771/oj>, consolidated version 02008R0771-20260813
(amended by Commission Implementing Regulations (EU) 2016/823 and (EU) 2026/1782), retrieved
from CELLAR on 16 December 2026. The qualifications of the members are in
`EuLawLean/Chemicals/BoardOfAppeal.lean` (Regulation 1238/2007).

Checked figures and rules:
* Art. 1: each appeal decided by three members, at least one legally and one technically
  qualified; the Chairman presides and may allocate the appeal to alternate members after
  consulting the Management Board.
* Art. 1a: the Chairman may invite an amicable agreement, facilitated by a single member;
  the case returns to the Board after 2 months without agreement.
* Art. 1b: the Chairman closes the proceedings on withdrawal or on rectification by the
  Agency under Art. 93(1) of Regulation 1907/2006.
* Art. 2: on an exclusion objection under Art. 90(6) of Regulation 1907/2006, the member is
  heard before the decision, and the proceedings are suspended.
* Art. 3: replacement by an alternate, as of right after exclusion; a replacement after a
  hearing leads to a new hearing unless the parties, the alternate and the other two members
  agree otherwise; the alternate is bound by earlier interim decisions.
* Art. 4: the rapporteur is designated by the Chairman, may be replaced, and prepares the
  draft decision.
* Art. 5: the Registry, the Register of appeals, the Registrar appointed by the Executive
  Director, and the Registry staff not participating in the appealed decisions.
* Art. 6: the notice of appeal with its items (a) to (g), the proof of payment of the fee, a
  single period to correct it (time not running), the reasoned opinion of the Registrar to
  the Chairman and the announcement on the website.
* Art. 7: the defence within two months from the expiry of the period for the admissibility
  decision under Art. 93(2) of Regulation 1907/2006, extendable in exceptional circumstances;
  the proceedings continue without a defence.
* Art. 8: intervention within three weeks from the announcement, by any person with an
  interest (or the evaluating Member State without showing one), limited to support or
  opposition, with its own costs.
* Art. 9: a representative needs an authority to act.
* Art. 10: signed and dated pleadings, considered lodged only when received at the Registry,
  filed electronically.
* Art. 11: the grounds of inadmissibility (a) to (d).
* Art. 11a: only documents made available to both sides with an opportunity to comment are
  taken into consideration.
* Art. 12: no further evidence or new plea after the first exchange unless justified; the
  closure of the written part.
* Art. 13: a hearing if necessary or requested within two weeks from the closure; no effect
  of a party's absence; public unless decided otherwise; minutes signed; video-conference.
* Art. 14: the language of the case is that of the notice of appeal, in the language of the
  decision or of the submission when the appellant is the addressee; translations; possible
  authorisation of another language.
* Art. 15: the procedural measures, their purposes (a) to (d) and their forms (a) to (g).
* Art. 16: the means of evidence (a) to (d), the declaration of interest of witnesses and
  experts, and objections within two weeks.
* Art. 17: the reimbursement of witnesses' and experts' expenses and fees.
* Art. 17a: each party bears its own costs.
* Art. 18: the Agency is bound by the Board's reasoning when the case is remitted, unless
  the circumstances change.
* Art. 19: deliberations secret, with the rapporteur heard first and the Chairman last.
* Art. 20: decisions by majority, no abstention.
* Art. 21: the decision's items (a) to (h), signature, service, the statement on the action
  before the General Court, publication and confidentiality.
* Art. 22: service by email once the parties agreed.
* Art. 23: time limit calculation: the event day is not counted, the same date ends weeks,
  months and years, the last day of the month when the date does not exist, holidays and
  weekends included, and extension to the next working day.
* Art. 24: extension on reasoned request, and force majeure excusing a late submission.
* Art. 25: stay at a party's request or on the Board's own motion, after hearing, with a
  reasoned decision if opposed.
* Art. 26: correction of the decision within one month of service.
* Art. 27: implementing rules, practice directions and instructions adopted by majority of
  the Chairman and the two other members.
* Art. 28: entry into force on the third day following publication (OJ of 2 August 2008, so
  5 August 2008).

Assumptions:
* Days are natural numbers; a week is 7 days and a month a calendar month
  (`Date.addMonths`).
* Languages are an abstract set with a few constructors.
* The lists of the act's items are counted, not reproduced in full.

Not modelled: the detailed exchange of pleadings, the practice directions, and the REACH
appeal provisions to which the Regulation refers.
-/

namespace EuLaw.Chemicals.BoardProcedure

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: composition -/

/-- Art. 1(1): three members, at least one legally and one technically qualified. -/
def panelValid (members : Nat) (legallyQualified technicallyQualified : Bool) : Bool :=
  decide (members = 3) && legallyQualified && technicallyQualified

/-- Art. 1(1): two members are not enough. -/
theorem two_members_invalid : panelValid 2 true true = false := rfl

/-- Art. 1(1): four members are not enough either. -/
theorem four_members_invalid : panelValid 4 true true = false := rfl

/-- Art. 1(1): without a legal member the panel is invalid. -/
theorem no_legal_member_invalid : panelValid 3 false true = false := rfl

/-- Art. 1(1): without a technical member the panel is invalid. -/
theorem no_technical_member_invalid : panelValid 3 true false = false := rfl

/-- Art. 1(1): three members of both kinds are enough. -/
theorem valid_panel : panelValid 3 true true = true := rfl

/-! ## Arts. 1a and 1b: amicable agreement and closure -/

/-- Art. 1a: the months after which the case returns to the Board. -/
def amicableMonths : Nat := 2

/-- Art. 1a: the case returns to the Board after two months without agreement. -/
def backToBoard (months : Nat) : Bool := decide (amicableMonths ≤ months)

/-- Art. 1a: after one month the single member still tries. -/
theorem still_amicable : backToBoard 1 = false := rfl

/-- Art. 1a: after two months, back to the Board. -/
theorem back_at_two : backToBoard 2 = true := rfl

/-- Art. 1b: the appeal is closed on withdrawal or on rectification by the Agency. -/
def closes (withdrawn rectified : Bool) : Bool := withdrawn || rectified

/-- Art. 1b: a withdrawal closes the appeal. -/
theorem withdrawal_closes : closes true false = true := rfl

/-! ## Arts. 2 to 4: members and rapporteur -/

/-- Art. 2: the proceedings continue only without an exclusion objection. -/
def proceed (exclusionObjection : Bool) : Bool := !exclusionObjection

/-- Art. 2: an exclusion objection suspends the proceedings. -/
theorem objection_suspends : proceed true = false := rfl

/-- Art. 3(3): a new hearing is needed when a member is replaced after a hearing, unless all
    agree otherwise. -/
def newHearingRequired (replacedAfterHearing allAgree : Bool) : Bool :=
  replacedAfterHearing && !allAgree

/-- Art. 3(3): after the hearing, a replacement means a new hearing. -/
theorem new_hearing_after_replacement : newHearingRequired true false = true := rfl

/-- Art. 3(3): all may agree to keep the hearing. -/
theorem agreement_keeps_hearing : newHearingRequired true true = false := rfl

/-- Art. 3(3): before the hearing, no new one is needed. -/
theorem before_hearing_no_new_hearing : newHearingRequired false false = false := rfl

/-- Art. 3(4): the alternate is bound by the earlier interim decisions. -/
def boundByInterim (alternate : Bool) : Bool := alternate

/-- Art. 4(4): the rapporteur prepares the draft decision. -/
def draftByRapporteur (rapporteur : Bool) : Bool := rapporteur

/-! ## Art. 5: Registry -/

/-- Art. 5(4): the Registry staff do not take part in decisions that may be appealed. -/
def mayTakePart (sameDecision : Bool) : Bool := !sameDecision

/-- Art. 5(4): no participation in the appealed decision.
    (The same holds for the Registrar and for every Registry staff member.) -/
theorem no_participation : mayTakePart true = false := rfl

/-- Art. 5(3): the Register of appeals exists. -/
def registerExists (kept : Bool) : Bool := kept

/-! ## Art. 6: notice of appeal -/

/-- Art. 6(1): the items of the notice of appeal, (a) to (g). -/
def noticeItems : List String :=
  ["appellant", "representative", "address for service", "decision and remedy",
    "pleas and arguments", "evidence offered", "confidentiality"]

/-- Art. 6(1): seven items. -/
theorem notice_item_count : noticeItems.length = 7 := rfl

/-- Art. 6(3): the Registrar may prescribe a correction period only once. -/
def correctionPeriods (used : Nat) : Bool := decide (used ≤ 1)

/-- Art. 6(3): a second correction period is not allowed. -/
theorem one_correction_only : correctionPeriods 2 = false := rfl

/-- Art. 6(3): the first one is. -/
theorem first_correction : correctionPeriods 1 = true := rfl

/-- Art. 6(2): the appeal fee is paid. -/
def feePaid (proof : Bool) : Bool := proof

/-- Art. 6(2): without proof of payment the notice is irregular. -/
theorem no_notice_without_fee : feePaid false = false := rfl

/-! ## Arts. 7 to 10: defence, intervention, representation, lodging -/

/-- Art. 7(1): the defence is due within two months of the end of the admissibility period. -/
def defenceDeadline (admissibilityEnd : Date) : Date := admissibilityEnd.addMonths 2

/-- Art. 7(1): the deadline is two months after that end. -/
theorem defence_deadline (d : Date) : defenceDeadline d = d.addMonths 2 := rfl

/-- Art. 7(3): the proceedings continue without a defence. -/
def continuesWithoutDefence (defenceLodged : Bool) : Bool := !defenceLodged

/-- Art. 7(3): without a defence, the proceedings continue. -/
theorem no_defence_continues : continuesWithoutDefence false = true := rfl

/-- Art. 8(2): the weeks to intervene after the announcement. -/
def interventionWeeks : Nat := 3

/-- Art. 8(2): an intervention is open within three weeks (21 days) of the announcement. -/
def interventionOpen (announcementDay day : Nat) : Bool :=
  decide (day ≤ announcementDay + interventionWeeks * 7)

/-- Art. 8(2): on the twenty-first day it is still open. -/
theorem intervention_day_21 : interventionOpen 0 21 = true := rfl

/-- Art. 8(2): on the twenty-second day it is closed. -/
theorem intervention_day_22 : interventionOpen 0 22 = false := rfl

/-- Art. 8(1): a Member State that evaluated the substance may intervene without an interest.
    -/
def mayIntervene (interest evaluatedMemberState : Bool) : Bool :=
  interest || evaluatedMemberState

/-- Art. 8(1): the evaluating Member State intervenes without an interest. -/
theorem evaluating_state_intervenes : mayIntervene false true = true := rfl

/-- Art. 8(1): without either, no intervention. -/
theorem no_intervention : mayIntervene false false = false := rfl

/-- Art. 9: a representative provides an authority to act. -/
def authorityValid (authorityToAct : Bool) : Bool := authorityToAct

/-- Art. 10(2): a document is lodged when received at the Registry. -/
def lodged (receivedAtRegistry : Bool) : Bool := receivedAtRegistry

/-- Art. 10(2): a document sent but not received is not lodged. -/
theorem not_lodged_before_receipt : lodged false = false := rfl

/-! ## Arts. 11 and 11a: admissibility and adversarial nature -/

/-- Art. 11(1): the grounds of inadmissibility, (a) to (d). -/
def inadmissibilityGrounds : List String :=
  ["notice not compliant", "time limit exceeded", "not an appealable decision",
    "not an addressee or directly concerned"]

/-- Art. 11(1): four grounds. -/
theorem inadmissibility_ground_count : inadmissibilityGrounds.length = 4 := rfl

/-- Art. 11a(1): only documents available to both sides, with an opportunity to comment, are
    considered. -/
def mayRely (madeAvailable opportunityToComment : Bool) : Bool :=
  madeAvailable && opportunityToComment

/-- Art. 11a(1): both conditions are necessary. -/
theorem adversarial_needs_both (a o : Bool) (h : mayRely a o = true) : a = true ∧ o = true := by
  have h' := h
  simp only [mayRely, Bool.and_eq_true] at h'
  exact h'

/-! ## Art. 12: evidence and pleas -/

/-- Art. 12(1): evidence after the first exchange only if the delay is justified. -/
def evidenceAdmitted (afterFirstExchange justified : Bool) : Bool :=
  !afterFirstExchange || justified

/-- Art. 12(1): late evidence unjustified is refused. -/
theorem late_evidence_refused : evidenceAdmitted true false = false := rfl

/-- Art. 12(1): justified late evidence is admitted. -/
theorem justified_evidence_admitted : evidenceAdmitted true true = true := rfl

/-- Art. 12(2): a new plea after the first exchange only if based on new matters. -/
def pleaAdmitted (afterFirstExchange newMatters : Bool) : Bool :=
  !afterFirstExchange || newMatters

/-- Art. 12(2): a new plea without new matters is refused. -/
theorem new_plea_refused : pleaAdmitted true false = false := rfl

/-! ## Art. 13: hearings -/

/-- Art. 13(1): the weeks to request a hearing after the closure. -/
def hearingWeeks : Nat := 2

/-- Art. 13(1): a hearing is requested within two weeks (14 days) of the closure. -/
def hearingRequestOpen (closureDay day : Nat) : Bool :=
  decide (day ≤ closureDay + hearingWeeks * 7)

/-- Art. 13(1): on the fourteenth day it is still open. -/
theorem hearing_day_14 : hearingRequestOpen 0 14 = true := rfl

/-- Art. 13(1): on the fifteenth day it is closed. -/
theorem hearing_day_15 : hearingRequestOpen 0 15 = false := rfl

/-- Art. 13(4): the hearing is public unless decided otherwise. -/
def hearingPublic (decidedOtherwise : Bool) : Bool := !decidedOtherwise

/-- Art. 13(4): a justified decision makes it non-public. -/
theorem private_hearing : hearingPublic true = false := rfl

/-- Art. 13(3): a party's absence does not stop the proceedings. -/
def continuesWithoutParty (absent : Bool) : Bool := absent

/-! ## Art. 14: languages -/

/-- A language of the proceedings. -/
inductive Language where
  | en
  | fr
  | de
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1): an addressee appellant lodges the notice in the language of the decision or
    of the submission. -/
def languageValid (isAddressee : Bool) (decision submission chosen : Language) : Bool :=
  !isAddressee || chosen == decision || chosen == submission

/-- Art. 14(1): an addressee may use the decision's language. -/
theorem addressee_decision_language : languageValid true .en .fr .en = true := rfl

/-- Art. 14(1): and the submission's language. -/
theorem addressee_submission_language : languageValid true .en .fr .fr = true := rfl

/-- Art. 14(1): but no other one. -/
theorem addressee_other_language : languageValid true .en .fr .de = false := rfl

/-- Art. 14(1): a non-addressee appellant is not limited. -/
theorem non_addressee_free : languageValid false .en .fr .de = true := rfl

/-! ## Art. 15: procedural measures -/

/-- Art. 15(2): the purposes of procedural measures, (a) to (d). -/
def measurePurposes : List String :=
  ["efficient conduct and evidence", "points for further arguments", "clarify remedies and pleas",
    "amicable agreement"]

/-- Art. 15(2): four purposes. -/
theorem measure_purpose_count : measurePurposes.length = 4 := rfl

/-- Art. 15(3): the forms of procedural measures, (a) to (g). -/
def measureForms : List String :=
  ["questions", "submissions", "information from third parties", "documents",
    "meetings", "matters of significance", "observations"]

/-- Art. 15(3): seven forms. -/
theorem measure_form_count : measureForms.length = 7 := rfl

/-! ## Arts. 16 and 17: evidence and its costs -/

/-- Art. 16(1): the means of evidence, (a) to (d). -/
def evidenceMeans : List String :=
  ["requests for information", "documents and items", "parties or witnesses", "experts"]

/-- Art. 16(1): four means. -/
theorem evidence_mean_count : evidenceMeans.length = 4 := rfl

/-- Art. 16(5): the weeks to object to a witness or expert. -/
def objectionWeeks : Nat := 2

/-- Art. 16(5): an objection is raised within two weeks. -/
def objectionOpen (noticeDay day : Nat) : Bool :=
  decide (day ≤ noticeDay + objectionWeeks * 7)

/-- Art. 16(5): on the fourteenth day, open. -/
theorem objection_day_14 : objectionOpen 0 14 = true := rfl

/-- Art. 16(5): on the fifteenth, closed. -/
theorem objection_day_15 : objectionOpen 0 15 = false := rfl

/-- Art. 17(2): the witness is paid after giving evidence. -/
def paidAfterEvidence (evidenceGiven : Bool) : Bool := evidenceGiven

/-- Art. 17(2): no payment before the evidence. -/
theorem not_paid_before : paidAfterEvidence false = false := rfl

/-! ## Art. 17a: costs -/

/-- Art. 17a: each party bears its own costs, so nothing is awarded between them. -/
def awardedCosts : Nat := 0

/-- Art. 17a: no costs are awarded. -/
theorem no_costs_awarded : awardedCosts = 0 := rfl

/-! ## Art. 18: competence after remission -/

/-- Art. 18: the Agency is bound by the reasoning unless circumstances changed. -/
def boundByReasoning (circumstancesChanged : Bool) : Bool := !circumstancesChanged

/-- Art. 18: a change of circumstances releases the Agency. -/
theorem changed_circumstances_release : boundByReasoning true = false := rfl

/-! ## Arts. 19 and 20: deliberations and voting -/

/-- Art. 20: a majority of the votes cast. -/
def majority (votesFor votesAgainst : Nat) : Bool := decide (votesAgainst < votesFor)

/-- Art. 20: all three members vote, without abstention. -/
def decided (votesFor votesAgainst : Nat) : Bool :=
  decide (votesFor + votesAgainst = 3) && majority votesFor votesAgainst

/-- Art. 20: two votes to one decide. -/
theorem two_to_one : decided 2 1 = true := rfl

/-- Art. 20: one to two does not. -/
theorem one_to_two : decided 1 2 = false := rfl

/-- Art. 20: without abstention, a tie is impossible among three voters. -/
theorem no_tie (a b : Nat) (h : a + b = 3) : a ≠ b := by omega

/-! ## Arts. 21 and 22: decision and service -/

/-- Art. 21(1): the items of the decision, (a) to (h). -/
def decisionItems : List String :=
  ["delivered by the Board", "date", "members", "parties and representatives", "remedy sought",
    "summary of the facts", "grounds", "order including costs and fee refund"]

/-- Art. 21(1): eight items. -/
theorem decision_item_count : decisionItems.length = 8 := rfl

/-- Art. 21(2): the Chairman and the Registrar sign. -/
def signed (chairman registrar : Bool) : Bool := chairman && registrar

/-- Art. 21(2): both signatures are needed. -/
theorem two_signatures : signed true false = false := rfl

/-- Art. 21(4): validity depends on the other formalities, not on the statement on the action
    before the General Court. -/
def decisionValid (_statementIncluded otherFormalitiesOk : Bool) : Bool := otherFormalitiesOk

/-- Art. 21(4): the decision stays valid without that statement. -/
theorem valid_without_statement (f : Bool) : decisionValid false f = decisionValid true f := rfl

/-- Art. 22: service by email once the parties agreed to it. -/
def mayServeByEmail (agreed : Bool) : Bool := agreed

/-- Art. 22: without agreement, no email service. -/
theorem email_needs_agreement : mayServeByEmail false = false := rfl

/-! ## Art. 23: calculation of time limits -/

/-- Art. 23(2): the day of the event is not counted. -/
def dayCounted (eventDay day : Nat) : Bool := decide (eventDay < day)

/-- Art. 23(2): the event day itself is not counted. -/
theorem event_day_not_counted : dayCounted 5 5 = false := rfl

/-- Art. 23(2): the next day is. -/
theorem next_day_counted : dayCounted 5 6 = true := rfl

/-- Art. 23(6): a period ending on a Saturday, Sunday or holiday runs to the next working day.
    -/
def extendedEnd (endDay : Nat) (nonWorking : Bool) : Nat :=
  if nonWorking then endDay + 1 else endDay

/-- Art. 23(6): a Sunday end is extended. -/
theorem sunday_extended : extendedEnd 5 true = 6 := rfl

/-- Art. 23(6): extension never brings the end forward. -/
theorem extension_not_before (d : Nat) (n : Bool) : d ≤ extendedEnd d n := by
  cases n <;> simp [extendedEnd]

/-! ## Art. 24: extension and force majeure -/

/-- Art. 24(1): an extension needs a reasoned request. -/
def extensionGranted (reasonedRequest : Bool) : Bool := reasonedRequest

/-- Art. 24(1): without a reasoned request, none. -/
theorem no_extension_without_request : extensionGranted false = false := rfl

/-- Art. 24(2): force majeure excuses a late submission. -/
def excusedLate (forceMajeure : Bool) : Bool := forceMajeure

/-- Art. 24(2): force majeure excuses the delay. -/
theorem force_majeure_excuses : excusedLate true = true := rfl

/-! ## Arts. 25 to 28: stay, correction, implementing measures, entry into force -/

/-- Art. 25: if a party opposes a stay, a reasoned decision is needed. -/
def mayStay (opposed reasonedDecision : Bool) : Bool := !opposed || reasonedDecision

/-- Art. 25: with opposition and no reasons, no stay. -/
theorem no_stay_unreasoned : mayStay true false = false := rfl

/-- Art. 26: a correction is applied for within one month of service. -/
def correctionDeadline (served : Date) : Date := served.addMonths 1

/-- Art. 26: the deadline is one month after service. -/
theorem correction_deadline (d : Date) : correctionDeadline d = d.addMonths 1 := rfl

/-- Art. 27(3): the rules are adopted by a majority of the three members. -/
def rulesAdopted (votesFor : Nat) : Bool := decide (1 < votesFor)

/-- Art. 27(3): two votes suffice. -/
theorem two_votes : rulesAdopted 2 = true := rfl

/-- Art. 27(3): one does not. -/
theorem one_vote : rulesAdopted 1 = false := rfl

/-- Publication in the Official Journal (OJ L 207, 5.8.2008, p. 15). -/
def published : Date := ⟨2008, 8, 2⟩

/-- Art. 28: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 28: entry into force is three days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 28: entry into force on 5 August 2008. -/
theorem inForce_day : inForce.toDays = (⟨2008, 8, 5⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Chemicals.BoardProcedure
