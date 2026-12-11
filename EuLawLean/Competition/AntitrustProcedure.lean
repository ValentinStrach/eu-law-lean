import EuLawLean.Competition.Antitrust
import EuLawLean.Competition.Fines

/-!
# Regulation (EC) No 773/2004: conduct of antitrust proceedings by the Commission

Source: Commission Regulation (EC) No 773/2004 of 7 April 2004 relating to the conduct of
proceedings by the Commission pursuant to Articles 81 and 82 of the EC Treaty, OJ L 123,
27.4.2004, p. 18, ELI <http://data.europa.eu/eli/reg/2004/773/oj>, latest consolidated version
02004R0773-20150806, retrieved from CELLAR on 11 December 2026,
<http://publications.europa.eu/resource/celex/02004R0773-20150806>. Amending acts (CELLAR,
`resource_legal_amends_resource_legal`, checked on 11 December 2026): Regulations 1792/2006
(accession of Bulgaria and Romania), 622/2008 (settlement procedure: Arts. 2(1), 6(1), 10(1),
10a, 11(1), 12, 17), 519/2013 (accession of Croatia: 31 paper copies in Art. 10(3)) and
2015/1348 (leniency and settlement: Arts. 4a, 10a(2), 15(1a), 15(1b), 16a; deletion of
Arts. 8(2) and 15(4)). No later amendment. Since the Treaty of Lisbon, Arts. 81 and 82 EC are
Arts. 101 and 102 TFEU. On the pending revision of Regulations 1/2003 and 773/2004 (no proposal
adopted at 10 December 2026), see `EuLaw.Competition.Antitrust`; nothing of it is modelled.

## Modelled

* Art. 1: scope (Commission proceedings applying Arts. 101 and 102 TFEU).
* Art. 2: initiation at any time but no later than the earliest of the preliminary assessment
  (Art. 9(1) of Reg 1/2003), the statement of objections, the request to express interest in
  settlement and the publication of an Art. 27(4) notice; publicity after informing the
  parties; investigation before initiation; rejection of a complaint without initiation. The
  link with Art. 11(6) of Reg 1/2003 (national authorities relieved) reuses
  `EuLaw.Competition.Antitrust.ncaCompetent`.
* Art. 3: voluntary interviews (legal basis, purpose, voluntary nature, intention to record;
  copy for approval; time limit for corrections).
* Art. 4: oral questions during inspections (recording, copy after the inspection, time limit
  for rectification where the member of staff was not authorised, rectification added to the
  record, which keeps the original explanations).
* Art. 4a: the leniency programme (immunity for the first to submit evidence enabling a targeted
  inspection or a finding, reduction for significant added value, only if the conditions are met
  at the end of the proceedings) with the outcome expressed as the `Fines.Leniency` of the
  Leniency Notice; leniency corporate statements (voluntary presentation drawn up specifically
  for the programme; pre-existing information excluded; any medium).
* Arts. 5 to 9: admissibility of complaints (legitimate interest, Form C of the Annex, three
  paper copies, non-confidential version, official language); participation of complainants
  (non-confidential statement of objections, or in settlement cases only the nature and subject
  matter; oral hearing on request); rejection (letter with reasons and a time limit, rejection
  by decision, deemed withdrawal); complainant access to documents; rejection under Art. 13 of
  Reg 1/2003 naming the national authority.
* Art. 10: statement of objections notified in writing to each party; time limit for the
  written reply; form of the reply (paper original with an electronic copy or 31 paper copies).
* Art. 10a: settlement (time limit to express interest, joint representation within one
  undertaking, information disclosed, confidentiality vis-a-vis third parties, time limit for
  settlement submissions, confirmation in the reply to the statement of objections,
  discontinuation), with the 10 % reduction of the Settlement Notice from `Fines.totalReduction`.
* Arts. 11 to 14: right to be heard before the Advisory Committee, decisions only on objections
  the parties could comment on, oral hearing on request (and its waiver by settling parties),
  hearing of other persons, conduct of oral hearings (Hearing Officer, not public, national
  authorities invited).
* Art. 15: access to the file (on request, after the statement of objections; settling parties
  under Art. 15(1a); exclusions of Art. 15(2); leniency corporate statements and settlement
  submissions only at the Commission's premises and without copies; Art. 15(3) disclosure
  necessary to prove an infringement).
* Art. 16: confidentiality (no disclosure of business secrets or other confidential
  information; identification by the date set; assumption of non-confidentiality on failure).
* Art. 16a: limits on the use of information obtained.
* Art. 17: time limits (minimum of four weeks for Arts. 6(1), 7(1) and 10(2), one week in interim
  measures proceedings; two weeks for Arts. 3(3), 4(3), 10a(1) to (3) and 16(3); one week for
  corrections of settlement submissions; extension on reasoned request before expiry).
* Arts. 18 to 20: repeals, transitional provision, entry into force on 1 May 2004.

## Case law (read on CELLAR on 11 December 2026)

* Case C-407/08 P Knauf Gips v Commission, judgment of 1 July 2010, paras. 22 to 24 and 89:
  access to the file covers inculpatory and exculpatory evidence, save business secrets,
  internal documents and other confidential information; for an undisclosed exculpatory document
  it suffices to show that the undertaking could have used it for its defence; for an
  undisclosed inculpatory document there is a breach only if the Commission relied on it and the
  objection could be proved only by reference to it (summary point 1); and there is no
  obligation to challenge the facts in the reply to the statement of objections.
* Case C-109/10 P Solvay v Commission, judgment of 25 October 2011 (Grand Chamber), paras. 54 to
  57: the same test for exculpatory documents; the breach is not cured by access granted during
  the judicial proceedings.

## Corrections to the brief

* Art. 2 sets no four-week notice: it fixes only the latest date of initiation (Art. 2(1)).
* Art. 17(2) allows the reply time limit to be shortened to one week (not two) in proceedings for
  interim measures.
* Art. 17(3) sets two weeks (not one) for Art. 16(3); the one-week rule concerns corrections of
  (oral) settlement submissions.

## Assumptions

* A time limit set by the Commission is a period running from the notification of the act
  setting it (Reg 1182/71: a period in weeks ends on the same weekday, Art. 3(2)(c); a period
  ending on a weekend or holiday is extended, Art. 3(4)). A time limit is lawful if its last
  day, before Art. 3(4), is not earlier than the minimum period of Art. 17.
* The regard to "the time required for preparation of the submission and to the urgency of the
  case" (Art. 17(1)) is an input.
* Art. 7(3): views received after the time limit are treated as not made known, since the
  Commission "shall not be obliged to take into account" them (Art. 7(1)).
* Complainants never access leniency corporate statements or settlement submissions: Art. 15(1b)
  grants that access only "pursuant to paragraph 1 or 1a" (addressees of a statement of
  objections and settling parties) and Art. 16a(2) only for "exercising the rights of defence",
  which complainants do not have. Art. 8(1) itself excludes only business secrets and other
  confidential information; the model follows that text for other documents.
* Art. 15(3): a document containing business secrets or other confidential information is
  disclosed only where the Commission found that the need to disclose it to prove the
  infringement outweighs the harm (recital 14); this finding is an input.
* Art. 16a(3)(a): a leniency corporate statement or settlement submission is information
  "prepared by other natural or legal persons specifically for the proceedings", so even in the
  national proceedings allowed by Art. 16a(2)(b) it is usable only after the Commission has
  closed its proceedings. The national uses of Art. 16a(2)(b) are taken to be "directly related"
  to the case.
* The leniency programme requirements are those of the 2006 Leniency Notice (point 13: no
  immunity for a coercer), as modelled in `EuLaw.Competition.Antitrust.Fines`.
-/

namespace EuLaw.Competition.AntitrustProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Competition.Antitrust (ncaCompetent)
open EuLaw.Competition.Antitrust.Fines (Leniency immunityAvailable totalReduction)

/-! ## Art. 1: scope -/

/-- Art. 1: the Treaty provisions applied in the proceedings. -/
inductive TreatyBasis where
  | art101 | art102 | other
  deriving DecidableEq, Repr

/-- Art. 1: the Regulation applies to Commission proceedings applying Arts. 101 and 102 TFEU
    (formerly Arts. 81 and 82 EC). -/
def inScope (byCommission : Bool) : TreatyBasis → Bool
  | .other => false
  | _ => byCommission

/-! ## Art. 2: initiation of proceedings -/

/-- Art. 2(1): the Chapter III decision (of Reg 1/2003) in view. Art. 17(2) distinguishes
    proceedings for interim measures under Art. 8 of Reg 1/2003. -/
inductive Aim where
  /-- Art. 7 of Reg 1/2003: finding and termination of infringement. -/
  | finding
  /-- Art. 8 of Reg 1/2003: interim measures. -/
  | interim
  /-- Art. 9 of Reg 1/2003: commitments. -/
  | commitments
  /-- Art. 10 of Reg 1/2003: finding of inapplicability. -/
  | inapplicability
  deriving DecidableEq, Repr

/-- Art. 2(1): the steps that may not precede the initiation of proceedings. -/
structure Milestones where
  /-- Preliminary assessment under Art. 9(1) of Reg 1/2003. -/
  preliminaryAssessment : Option Date := none
  /-- Statement of objections. -/
  statementOfObjections : Option Date := none
  /-- Request to the parties to express interest in settlement discussions. -/
  settlementRequest : Option Date := none
  /-- Publication of a notice under Art. 27(4) of Reg 1/2003. -/
  art27Notice : Option Date := none
  deriving DecidableEq, Repr

/-- Helper for Art. 2(1): the earliest of a list of optional dates, as a day number. -/
def earliest : List (Option Date) → Option Nat
  | [] => none
  | none :: ds => earliest ds
  | some d :: ds =>
      match earliest ds with
      | none => some d.toDays
      | some n => some (min d.toDays n)

/-- Art. 2(1): the latest day of initiation, "whichever is the earlier"; none if no such step
    has taken place yet. -/
def Milestones.deadline (m : Milestones) : Option Nat :=
  earliest [m.preliminaryAssessment, m.statementOfObjections, m.settlementRequest, m.art27Notice]

/-- Art. 2(1): initiation on day `d` is in time ("no later than the date"). -/
def Milestones.initiationTimely (m : Milestones) (d : Date) : Bool :=
  match m.deadline with
  | none => true
  | some n => decide (d.toDays ≤ n)

/-- Art. 2(2): the initiation may be made public, after informing the parties concerned. -/
def publicityLawful (partiesInformed : Bool) : Bool := partiesInformed

/-- Art. 2: steps of the Commission in relation to the initiation of proceedings. -/
inductive Step where
  /-- Art. 2(3): exercise of investigative powers under Chapter V of Reg 1/2003. -/
  | investigation
  /-- Art. 2(4): rejection of a complaint under Art. 7 of Reg 1/2003. -/
  | complaintRejection
  /-- Art. 2(1): the steps no later than which proceedings must be initiated. -/
  | preliminaryAssessment | statementOfObjections | settlementRequest | art27Notice
  deriving DecidableEq, Repr

/-- Art. 2(1), (3), (4): the step presupposes the initiation of proceedings. Investigations and
    the rejection of a complaint do not. -/
def Step.needsInitiation : Step → Bool
  | .investigation | .complaintRejection => false
  | _ => true

/-- Art. 2(1) with Art. 11(6) of Reg 1/2003: once the Commission has initiated proceedings,
    national competition authorities are relieved of their competence. -/
def ncaCompetentAfter (initiated : Bool) : Bool := ncaCompetent initiated

/-! ## Arts. 3 and 4: statements and oral questions -/

/-- Art. 3(1): the information given at the beginning of a voluntary interview under Art. 19
    of Reg 1/2003. -/
structure Interview where
  consent : Bool
  legalBasisStated : Bool
  purposeStated : Bool
  voluntaryNatureRecalled : Bool
  /-- The Commission intends to record the interview. -/
  recorded : Bool
  /-- The person was informed of that intention. -/
  recordingAnnounced : Bool
  /-- Art. 3(3): a copy of the recording was made available for approval. -/
  copyForApproval : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) and (3): the interview is conducted lawfully. Art. 3(2): by any means, including
    telephone or electronic means, so the medium is not a condition. -/
def Interview.lawful (i : Interview) : Bool :=
  i.consent && i.legalBasisStated && i.purposeStated && i.voluntaryNatureRecalled &&
  (!i.recorded || (i.recordingAnnounced && i.copyForApproval))

/-- Art. 4(3): the explanations of a member of staff given under Art. 20(2)(e) of Reg 1/2003. -/
structure Explanation where
  text : String
  /-- The member of staff was authorised to give explanations on behalf of the undertaking. -/
  authorised : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the Commission must set a time limit for rectification where the member of staff
    was not (or was not) authorised. -/
def Explanation.rectificationLimitRequired (e : Explanation) : Bool := !e.authorised

/-- Art. 4(1) and (3): the record of an explanation, with any rectification, amendment or
    supplement "added to the explanations as recorded". -/
def record (e : Explanation) (rectification : Option String) : List String :=
  e.text :: rectification.toList

/-! ## Art. 4a: leniency programme -/

/-- Art. 4a(2), (3): a submission made in a leniency application. -/
structure LeniencySubmission where
  /-- A voluntary presentation of the undertaking's knowledge of the cartel and its role (or
      of that of its employees or representatives). -/
  voluntaryPresentation : Bool
  /-- Drawn up specifically for submission under the leniency programme. -/
  draftedForProgramme : Bool
  /-- Pre-existing information: evidence that exists irrespective of the proceedings. -/
  preExisting : Bool
  /-- Given orally and recorded at the Commission's premises (Art. 4a(3)). -/
  oral : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4a(2), (3): a leniency corporate statement, whatever the medium. -/
def LeniencySubmission.isCorporateStatement (s : LeniencySubmission) : Bool :=
  s.voluntaryPresentation && s.draftedForProgramme && !s.preExisting

/-- Art. 4a(1): a leniency applicant. -/
structure Applicant where
  /-- Party to a secret cartel. -/
  secretCartel : Bool
  /-- First to submit evidence enabling a targeted inspection or a finding of infringement of
      Art. 101 TFEU. -/
  firstEnabling : Bool
  /-- Leniency Notice point 13: took steps to coerce others to participate. -/
  coercer : Bool := false
  /-- Evidence of significant added value. -/
  significantAddedValue : Bool
  /-- Rank among applicants providing significant added value, and reduction granted. -/
  rank : Nat := 1
  pct : Nat := 0
  /-- Art. 4a(1) third subparagraph: requirements and cooperation conditions met at the end of
      the administrative proceedings. -/
  conditionsMet : Bool
  deriving DecidableEq, Repr

/-- Art. 4a(1): the leniency outcome for an applicant, in terms of the Leniency Notice. -/
def Applicant.reward (a : Applicant) : Leniency :=
  if a.secretCartel && a.conditionsMet then
    if immunityAvailable a.firstEnabling a.coercer then .immunity
    else if a.significantAddedValue then .reduction a.rank a.pct
    else .none
  else .none

/-! ## Art. 5: complaints -/

/-- Art. 5: a complaint under Art. 7 of Reg 1/2003. -/
structure Complaint where
  /-- Art. 5(1): the complainant shows a legitimate interest. -/
  legitimateInterest : Bool
  /-- Art. 5(1): the information of Form C (Annex) is given, save where the Commission dispensed
      with part of it. -/
  formCComplete : Bool
  /-- Art. 5(2): paper copies submitted. -/
  paperCopies : Nat
  /-- Art. 5(2): confidentiality is claimed for part of the complaint. -/
  confidentialityClaimed : Bool := false
  nonConfidentialVersion : Bool := false
  /-- Art. 5(3): in an official language of the Union. -/
  officialLanguage : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5: admissibility. The electronic copy is required only "if possible". -/
def Complaint.admissible (c : Complaint) : Bool :=
  c.legitimateInterest && c.formCComplete && decide (3 ≤ c.paperCopies) &&
  (!c.confidentialityClaimed || c.nonConfidentialVersion) && c.officialLanguage

/-- Art. 6(1): what a complainant receives when a statement of objections is issued. -/
inductive ComplainantInfo where
  | nonConfidentialSO
  | natureAndSubjectMatter
  deriving DecidableEq, Repr

/-- Art. 6(1): a non-confidential copy of the statement of objections, except under the
    settlement procedure, where only the nature and subject matter are given in writing. -/
def complainantInfo (settlement : Bool) : ComplainantInfo :=
  if settlement then .natureAndSubjectMatter else .nonConfidentialSO

/-! ## Art. 17: time limits -/

/-- Art. 17(1): the time limits set by the Commission (and the one week of Art. 17(3) for
    corrections of settlement submissions). -/
inductive Submission where
  /-- Art. 3(3): corrections to an interview record. -/
  | interviewCorrection
  /-- Art. 4(3): rectification of explanations of unauthorised staff. -/
  | staffRectification
  /-- Art. 6(1): views of the complainant on the statement of objections. -/
  | complainantViews
  /-- Art. 7(1): views of the complainant on the intended rejection. -/
  | rejectionComments
  /-- Art. 10(2): written reply to the statement of objections. -/
  | replyToSO
  /-- Art. 10a(1): indication of willingness to engage in settlement discussions. -/
  | settlementInterest
  /-- Art. 10a(2): settlement submissions. -/
  | settlementSubmission
  /-- Art. 10a(3): reply confirming that the statement of objections reflects the settlement
      submission. -/
  | settlementConfirmation
  /-- Art. 17(3): corrections of an (oral) settlement submission. -/
  | settlementCorrection
  /-- Art. 13(1): views of other persons showing a sufficient interest (no minimum). -/
  | otherPersonViews
  /-- Art. 16(3): substantiation of confidentiality claims and non-confidential versions. -/
  | confidentiality
  deriving DecidableEq, Repr

/-- Art. 17(2), (3): the minimum time limit in weeks. -/
def Submission.minWeeks (s : Submission) (aim : Aim) : Nat :=
  match s with
  | .complainantViews | .rejectionComments | .replyToSO => if aim = .interim then 1 else 4
  | .interviewCorrection | .staffRectification | .settlementInterest | .settlementSubmission
  | .settlementConfirmation | .confidentiality => 2
  | .settlementCorrection => 1
  | .otherPersonViews => 0

/-- Art. 17: a time limit set by the Commission. -/
structure TimeLimit where
  submission : Submission
  aim : Aim := .finding
  /-- Notification of the act setting the time limit. -/
  set : Date
  period : Period
  /-- Art. 17(1): regard was had to the preparation time and the urgency of the case. -/
  hadRegard : Bool := true
  deriving DecidableEq, Repr

/-- Art. 17: lawful if regard was had to the Art. 17(1) factors and the period is not shorter
    than the Art. 17(2) or (3) minimum. -/
def TimeLimit.lawful (t : TimeLimit) : Bool :=
  t.hadRegard && decide ((Period.weeks (t.submission.minWeeks t.aim)).lastDay t.set ≤
    t.period.lastDay t.set)

/-- Arts. 7(1), 10(2), 10a(1), 10a(2) with Reg 1182/71 Art. 3: the last day (inclusive) on which
    a submission must be taken into account. -/
def TimeLimit.expiry (hol : List Date) (t : TimeLimit) : Nat := periodEnd hol t.set t.period

/-- Arts. 7(1), 10(2), 10a(1), 10a(2): a submission received on `d` must be taken into account. -/
def TimeLimit.inTime (hol : List Date) (t : TimeLimit) (d : Date) : Bool :=
  decide (d.toDays ≤ t.expiry hol)

/-- Art. 17(4): an extension, on reasoned request made before the expiry of the original
    time limit. -/
def extensionLawful (reasoned : Bool) (request : Date) (originalExpiry newExpiry : Nat) : Bool :=
  reasoned && decide (request.toDays ≤ originalExpiry) && decide (originalExpiry ≤ newExpiry)

/-! ## Arts. 7 to 9: rejection of complaints -/

/-- Art. 7: the rejection procedure for a complaint. -/
structure Rejection where
  /-- Art. 7(1): the letter with the reasons and the time limit for comments. -/
  limit : TimeLimit
  /-- Day on which the complainant's views were received, if any. -/
  views : Option Date := none
  /-- Art. 7(2): the views lead to a different assessment. -/
  differentAssessment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7: the state of the complaint. -/
inductive ComplaintState where
  /-- Comment period running. -/
  | pending
  /-- Art. 7(2): rejection by decision. -/
  | rejected
  /-- Art. 7(3): deemed withdrawn. -/
  | withdrawn
  /-- Art. 7(2) a contrario: the assessment changes, the complaint is pursued. -/
  | pursued
  deriving DecidableEq, Repr

/-- Art. 7(1) to (3): the state of the complaint on day `today`. -/
def Rejection.state (hol : List Date) (r : Rejection) (today : Date) : ComplaintState :=
  match r.views with
  | some v =>
      if r.limit.inTime hol v then (if r.differentAssessment then .pursued else .rejected)
      else if today.toDays ≤ r.limit.expiry hol then .pending else .withdrawn
  | none => if today.toDays ≤ r.limit.expiry hol then .pending else .withdrawn

/-- Art. 7: the rejection procedure is properly opened: the letter sets a time limit lawful
    under Art. 17. -/
def Rejection.lawful (r : Rejection) : Bool :=
  r.limit.submission == .rejectionComments && r.limit.lawful

/-- Art. 8(1): the complainant's access, after an Art. 7(1) letter, to a document on which the
    provisional assessment is based. -/
def complainantMayAccess (letterSent basisOfAssessment confidential : Bool) : Bool :=
  letterSent && basisOfAssessment && !confidential

/-- Art. 9 and Art. 7: the grounds of rejection. -/
inductive RejectionGround where
  /-- Art. 7(1): insufficient grounds for acting. -/
  | insufficientGrounds
  /-- Art. 13 of Reg 1/2003: a national authority is dealing or has dealt with the case. -/
  | art13 (authority : String)
  deriving DecidableEq, Repr

/-- Art. 9: under Art. 13 of Reg 1/2003 the complainant is told without delay which national
    authority deals or dealt with the case. -/
def RejectionGround.authorityToName : RejectionGround → Option String
  | .insufficientGrounds => none
  | .art13 a => some a

/-! ## Art. 10: statement of objections and reply -/

/-- Art. 10(1): the statement of objections is notified in writing to each party against whom
    objections are raised. -/
def soNotifiedToAll (parties notified : List String) : Bool := parties.all (notified.contains ·)

/-- Art. 10(3): the reply is a paper original with an electronic copy or, failing that, 31 paper
    copies (as amended by Reg 519/2013). -/
def replyFormOK (paperOriginal electronicCopy : Bool) (paperCopies : Nat) : Bool :=
  paperOriginal && (electronicCopy || decide (31 ≤ paperCopies))

/-! ## Art. 10a: settlement -/

/-- Art. 10a(2): information that may be disclosed to parties in settlement discussions. -/
inductive SettlementInfo where
  /-- Art. 10a(2)(a). -/
  | objections
  /-- Art. 10a(2)(b). -/
  | evidence
  /-- Art. 10a(2)(c): non-confidential versions of specified accessible documents, where the
      request is justified. -/
  | documents
  /-- Art. 10a(2)(d). -/
  | fineRange
  deriving DecidableEq, Repr

/-- Art. 10a(2) second subparagraph: the information is confidential vis-a-vis third parties,
    save prior explicit authorisation. -/
def settlementInfoDisclosable (priorAuthorisation : Bool) : SettlementInfo → Bool :=
  fun _ => priorAuthorisation

/-- Art. 10a(2) third subparagraph: before setting the time limit for settlement submissions,
    the Commission must have disclosed, in a timely manner, the information requested. -/
def submissionLimitMaySet (requested disclosed : Bool) : Bool := !requested || disclosed

/-- Art. 10a(1) second subparagraph: two or more parties within the same undertaking that wish
    to engage in discussions appoint a joint representation. -/
def jointRepresentationRequired (partiesInUndertaking : Nat) : Bool := decide (2 ≤ partiesInUndertaking)

/-- Art. 10a: the settlement track of one party. -/
structure Settlement where
  /-- Art. 10a(1): willingness expressed within the time limit. -/
  interestInTime : Bool
  /-- Art. 10a(2) third subparagraph: settlement submission introduced within the time limit. -/
  submissionInTime : Bool
  /-- Art. 10a(3): the statement of objections reflects the settlement submission. -/
  soReflects : Bool
  /-- Art. 10a(3): the reply confirms this within the time limit. -/
  confirmed : Bool
  /-- Art. 10a(4): the Commission discontinued the discussions with this party. -/
  discontinued : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10a(3): the Commission may proceed to a settlement decision under Arts. 7 and 23 of
    Reg 1/2003 (after consulting the Advisory Committee). -/
def Settlement.settled (s : Settlement) : Bool :=
  s.interestInTime && s.submissionInTime && s.soReflects && s.confirmed && !s.discontinued

/-- Art. 10a(3) with points 32 and 33 of the Settlement Notice: the total percentage reduction
    of the fine (leniency plus 10 % for settlement), reusing `Fines.totalReduction`. -/
def reduction (a : Applicant) (s : Settlement) : Nat := totalReduction a.reward s.settled

/-! ## Arts. 11 to 14: hearings -/

/-- Art. 11(2): the decision deals only with objections on which the parties could comment. -/
def objectionsHeard (decision commented : List Nat) : Bool := decision.all (commented.contains ·)

/-- Art. 11(1): the parties were given the opportunity to be heard before the Advisory
    Committee was consulted (days). -/
def heardInTime (hearingOpportunity consultation : Date) : Bool :=
  decide (hearingOpportunity.toDays ≤ consultation.toDays)

/-- Arts. 6(2), 12, 13 and 14(3): the persons who may attend the oral hearing. -/
inductive Person where
  /-- Art. 12: a party to whom a statement of objections is addressed. -/
  | addressee
  /-- Art. 6(2): a complainant. -/
  | complainant
  /-- Art. 13(1), (2): a person showing a sufficient interest. -/
  | interested
  /-- Art. 13(3): any other person invited. -/
  | invited
  /-- Art. 14(3): a competition authority of a Member State. -/
  | nca
  deriving DecidableEq, Repr

/-- Art. 12 and Art. 14(3): a right to attend. Art. 12(1): on request in the written
    submissions; Art. 12(2): a settling party only if the statement of objections does not
    reflect its settlement submission. -/
def entitledToHearing (p : Person) (requested : Bool) (settlement : Option Settlement) : Bool :=
  match p with
  | .addressee =>
      requested &&
        match settlement with
        | none => true
        | some s => !s.soReflects || s.discontinued
  | .nca => true
  | _ => false

/-- Arts. 6(2), 13(2), 13(3): the Commission may invite. Complainants and interested persons
    only if they so requested in their written comments. -/
def mayBeInvited (p : Person) (requested : Bool) : Bool :=
  match p with
  | .complainant | .interested => requested
  | _ => true

/-- Art. 14: an oral hearing. -/
structure OralHearing where
  /-- Art. 14(1): conducted by a Hearing Officer in full independence. -/
  hearingOfficer : Bool
  /-- Art. 14(6): oral hearings are not public. -/
  isPublic : Bool
  /-- Art. 14(3): the national competition authorities are invited. -/
  ncasInvited : Bool
  /-- Art. 14(8): the statements are recorded. -/
  recorded : Bool
  deriving DecidableEq, Repr

/-- Art. 14: the hearing is conducted lawfully. -/
def OralHearing.lawful (h : OralHearing) : Bool :=
  h.hearingOfficer && !h.isPublic && h.ncasInvited && h.recorded

/-! ## Arts. 15 and 16: access to the file and confidentiality -/

/-- Arts. 4a(2), 10a(2), 15(2): kinds of documents in the Commission file. -/
inductive DocKind where
  | ordinary
  /-- Art. 4a(2). -/
  | leniencyStatement
  /-- Art. 10a(2). -/
  | settlementSubmission
  /-- Art. 15(2): internal documents of the Commission or of national authorities. -/
  | internal
  /-- Art. 15(2): correspondence between the Commission and national authorities. -/
  | ncaCorrespondence
  deriving DecidableEq, Repr

/-- Art. 4a(3): pre-existing information is not part of a leniency corporate statement. -/
def LeniencySubmission.kind (s : LeniencySubmission) : DocKind :=
  if s.isCorporateStatement then .leniencyStatement else .ordinary

/-- Arts. 8, 15 and 16: a document in the Commission file. -/
structure Document where
  kind : DocKind
  /-- Arts. 15(2), 16(1): contains business secrets or other confidential information. -/
  confidential : Bool := false
  /-- Art. 15(3): disclosure is necessary to prove the infringement (balancing of recital 14). -/
  necessaryToProve : Bool := false
  /-- Art. 8(1): the Commission bases its provisional assessment of a complaint on it. -/
  basisOfRejection : Bool := false
  /-- Arts. 10a(2)(b), (c) and 15(1a): evidence used to determine the envisaged objections, or a
      specified accessible document whose disclosure the settling party justified. -/
  settlementEvidence : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 8(1), 15(1) and 15(1a): who asks for access. -/
inductive Requester where
  /-- Art. 15(1): a party to whom a statement of objections has been addressed (once
      notified). -/
  | addressee (soNotified : Bool)
  /-- Art. 15(1a): a party in settlement discussions, after initiation. -/
  | settling
  /-- Art. 8(1): a complainant, after a letter under Art. 7(1). -/
  | complainant (letterSent : Bool)
  /-- Anyone else. -/
  | third
  deriving DecidableEq, Repr

/-- Arts. 15(1) and 15(1b): the form of access. -/
inductive Access where
  | none
  /-- Art. 15(1b): only at the Commission's premises, no copies by mechanical or electronic
      means. -/
  | premisesOnly
  | full
  deriving DecidableEq, Repr

/-- Arts. 15(2), 15(3) and 16(1): the document may be communicated at all. -/
def Document.communicable (d : Document) : Bool :=
  (!d.confidential || d.necessaryToProve) &&
  d.kind != .internal && d.kind != .ncaCorrespondence

/-- Art. 15(1b): leniency corporate statements and settlement submissions. -/
def DocKind.protectedStatement (k : DocKind) : Bool :=
  k == .leniencyStatement || k == .settlementSubmission

/-- Arts. 15(1), 15(1a), 15(1b): access of a party, if its access right has arisen. -/
def partyAccess (arisen : Bool) (d : Document) : Access :=
  if arisen && d.communicable then
    (if d.kind.protectedStatement then .premisesOnly else .full)
  else .none

/-- Arts. 8, 15 and 16: access granted on request. -/
def access (r : Requester) (d : Document) : Access :=
  match r with
  | .addressee soNotified => partyAccess soNotified d
  | .settling => partyAccess d.settlementEvidence d
  | .complainant sent =>
      if complainantMayAccess sent d.basisOfRejection d.confidential && !d.kind.protectedStatement
      then .full else .none
  | .third => .none

/-- Art. 16(2) to (4): a confidentiality claim is respected only if identified, reasoned and
    accompanied by a non-confidential version by the date set; otherwise the Commission may
    assume that there is no confidential information. -/
def confidentialityRespected (claimed substantiatedInTime : Bool) : Bool :=
  claimed && substantiatedInTime

/-! ## Art. 16a: use of information -/

/-- Art. 16a: the information obtained. -/
inductive Info where
  /-- Art. 16a(2): leniency corporate statements and settlement submissions. -/
  | leniencyOrSettlement
  /-- Art. 16a(3)(a): prepared by others specifically for the Commission proceedings. -/
  | preparedForProceedings
  /-- Art. 16a(3)(b): drawn up by the Commission and sent to the parties. -/
  | commissionDocument
  | other
  deriving DecidableEq, Repr

/-- Art. 16a: the proceedings in which the information is to be used. -/
inductive Use where
  /-- Rights of defence before the Commission. -/
  | commission
  /-- Art. 16a(2)(a): the Union courts reviewing Commission decisions. -/
  | unionCourts
  /-- Art. 16a(2)(b)(i): allocation between cartelists of a joint fine, in a directly related
      national case. -/
  | fineAllocation
  /-- Art. 16a(2)(b)(ii): review of a national authority's Art. 101 decision, directly
      related. -/
  | ncaReview
  /-- Other proceedings before national courts applying Arts. 101 or 102 (for example damages
      actions). -/
  | nationalCompetition
  /-- Proceedings not applying Arts. 101 or 102. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 16a: may information of kind `i` be used, given whether the Commission has closed its
    proceedings against all parties (Art. 16a(3)). -/
def mayUse (i : Info) (u : Use) (commissionClosed : Bool) : Bool :=
  match u with
  | .unrelated => false
  | _ =>
    match i with
    | .leniencyOrSettlement =>
        match u with
        | .commission | .unionCourts => true
        | .fineAllocation | .ncaReview => commissionClosed
        | _ => false
    | .preparedForProceedings | .commissionDocument =>
        match u with
        | .fineAllocation | .ncaReview | .nationalCompetition => commissionClosed
        | _ => true
    | .other => true

/-! ## Access to the file in the case law -/

/-- Knauf (C-407/08 P) and Solvay (C-109/10 P): an undisclosed document. -/
structure Undisclosed where
  /-- Exculpatory (otherwise inculpatory). -/
  exculpatory : Bool
  /-- Exculpatory: the undertaking could have used it for its defence. -/
  usefulForDefence : Bool := false
  /-- Inculpatory: the Commission relied on it. -/
  reliedOn : Bool := false
  /-- Inculpatory: the objection could be proved only by reference to it. -/
  soleProof : Bool := false
  deriving DecidableEq, Repr

/-- C-407/08 P Knauf, paras. 22 to 24 (and summary point 1); C-109/10 P Solvay, para. 57: the
    non-disclosure breaches the rights of defence (Art. 15(1)). -/
def Undisclosed.breach (u : Undisclosed) : Bool :=
  if u.exculpatory then u.usefulForDefence else u.reliedOn && u.soleProof

/-! ## Arts. 18 to 20 -/

/-- Art. 18: the Regulations repealed (references to them are read as references to this
    Regulation); Art. 19: procedural steps under Regs 2842/98 and 2843/98 continue to have
    effect. -/
def repealed : List String := ["2842/98", "2843/98", "3385/94"]

/-- Art. 19: a procedural step taken under Regulation 2842/98 or 2843/98 keeps its effect for
    the application of this Regulation; Art. 18: references to the repealed Regulations are read
    as references to this one. -/
def stepKeepsEffect (underRegulation : String) : Bool :=
  underRegulation == "2842/98" || underRegulation == "2843/98"

/-- Art. 20: entry into force on 1 May 2004 (the date of application of Reg 1/2003). -/
def entryIntoForce : Date := ⟨2004, 5, 1⟩

/-- Art. 20: the Regulation applies to a proceeding step on `d`. -/
def inForce (d : Date) : Bool := decide (entryIntoForce.toDays ≤ d.toDays)

/-! ## Theorems -/

/-- Art. 17(2), (3) with Reg 1182/71 Art. 3: a lawful time limit never expires before the end
    of the minimum period. -/
theorem TimeLimit.min_le_expiry (hol : List Date) (t : TimeLimit) (h : t.lawful = true) :
    t.set.toDays + 7 * t.submission.minWeeks t.aim ≤ t.expiry hol := by
  simp only [TimeLimit.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 : (Period.weeks (t.submission.minWeeks t.aim)).lastDay t.set =
      t.set.toDays + 7 * t.submission.minWeeks t.aim := rfl
  have h2 := lastDay_le_periodEnd hol t.set t.period
  unfold TimeLimit.expiry
  omega

/-- Art. 17(2): the time limit for replying to a statement of objections, once lawful, never
    expires before four weeks from its notification, outside interim measures proceedings. -/
theorem replyToSO_four_weeks (hol : List Date) (t : TimeLimit) (h : t.lawful = true)
    (hs : t.submission = .replyToSO) (ha : t.aim ≠ .interim) :
    t.set.toDays + 28 ≤ t.expiry hol := by
  have := t.min_le_expiry hol h
  have hw : t.submission.minWeeks t.aim = 4 := by simp [hs, Submission.minWeeks, ha]
  omega

/-- Art. 17(2): in every proceeding, including interim measures, the reply time limit is at least
    one week. -/
theorem replyToSO_one_week (hol : List Date) (t : TimeLimit) (h : t.lawful = true)
    (hs : t.submission = .replyToSO) : t.set.toDays + 7 ≤ t.expiry hol := by
  have := t.min_le_expiry hol h
  have hw : 1 ≤ t.submission.minWeeks t.aim := by
    simp only [hs, Submission.minWeeks]; split <;> decide
  omega

/-- Art. 17(3): every time limit for a settlement submission is at least two weeks. -/
theorem settlementSubmission_two_weeks (hol : List Date) (t : TimeLimit) (h : t.lawful = true)
    (hs : t.submission = .settlementSubmission) : t.set.toDays + 14 ≤ t.expiry hol := by
  have := t.min_le_expiry hol h
  have hw : t.submission.minWeeks t.aim = 2 := by simp [hs, Submission.minWeeks]
  omega

/-- Art. 17: a submission received by the end of the minimum period is always in time. -/
theorem inTime_of_minimum (hol : List Date) (t : TimeLimit) (h : t.lawful = true) (d : Date)
    (hd : d.toDays ≤ t.set.toDays + 7 * t.submission.minWeeks t.aim) : t.inTime hol d = true := by
  have := t.min_le_expiry hol h
  simp only [TimeLimit.inTime, decide_eq_true_eq]
  omega

/-- Art. 17(4): a lawful extension never shortens the time limit. -/
theorem extension_not_shorter {r : Bool} {req : Date} {o n : Nat}
    (h : extensionLawful r req o n = true) : o ≤ n := by
  simp only [extensionLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 7(1) to (3): a complaint is never deemed withdrawn before its comment period has
    expired (including the Reg 1182/71 extension). -/
theorem withdrawn_after_period (hol : List Date) (r : Rejection) (today : Date)
    (h : r.state hol today = .withdrawn) : r.limit.expiry hol < today.toDays := by
  unfold Rejection.state at h
  split at h
  · split at h
    · split at h <;> cases h
    · split at h
      · cases h
      · omega
  · split at h
    · cases h
    · omega

/-- Art. 7 with Art. 17(2): under a lawful rejection letter outside interim measures
    proceedings, a complaint is deemed withdrawn only more than four weeks after the letter. -/
theorem withdrawn_after_four_weeks (hol : List Date) (r : Rejection) (today : Date)
    (hl : r.lawful = true) (ha : r.limit.aim ≠ .interim) (h : r.state hol today = .withdrawn) :
    r.limit.set.toDays + 28 < today.toDays := by
  simp only [Rejection.lawful, Bool.and_eq_true, beq_iff_eq] at hl
  have h1 := withdrawn_after_period hol r today h
  have h2 := r.limit.min_le_expiry hol hl.2
  have hw : r.limit.submission.minWeeks r.limit.aim = 4 := by
    simp [hl.1, Submission.minWeeks, ha]
  omega

/-- Art. 7(2): a complaint is rejected by decision only after the complainant made known its
    views within the time limit. -/
theorem rejected_needs_views (hol : List Date) (r : Rejection) (today : Date)
    (h : r.state hol today = .rejected) :
    ∃ v, r.views = some v ∧ r.limit.inTime hol v = true := by
  unfold Rejection.state at h
  split at h
  · rename_i v hv
    split at h
    · rename_i hin
      exact ⟨v, hv, hin⟩
    · split at h <;> cases h
  · split at h <;> cases h

/-- Art. 7: the rejection is never final (rejected or withdrawn) while the comment period is
    running and no views were received. -/
theorem not_final_during_period (hol : List Date) (r : Rejection) (today : Date)
    (hv : r.views = none) (ht : today.toDays ≤ r.limit.expiry hol) :
    r.state hol today = .pending := by
  simp [Rejection.state, hv, ht]

/-- Art. 15(1b) and Art. 16a(2): leniency corporate statements are never accessible to a
    complainant. -/
theorem leniency_never_complainant (b : Bool) (d : Document) (h : d.kind = .leniencyStatement) :
    access (.complainant b) d = .none := by
  simp [access, h, DocKind.protectedStatement]

/-- Art. 15(1b): nobody ever receives copies of a leniency corporate statement or a settlement
    submission. -/
theorem leniency_no_copies (r : Requester) (d : Document)
    (h : d.kind = .leniencyStatement ∨ d.kind = .settlementSubmission) : access r d ≠ .full := by
  rcases h with h | h <;> cases r <;>
    simp [access, partyAccess, DocKind.protectedStatement, h] <;> split <;> simp

/-- Art. 15(2): internal documents are never accessible to the parties (addressees of a
    statement of objections or settling parties). -/
theorem internal_never_parties (soNotified : Bool) (d : Document) (h : d.kind = .internal) :
    access (.addressee soNotified) d = .none ∧ access .settling d = .none := by
  simp [access, partyAccess, Document.communicable, h]

/-- Art. 15(1): no access to the file before the statement of objections is notified (outside
    settlement discussions). -/
theorem no_access_before_SO (d : Document) : access (.addressee false) d = .none := by
  simp [access, partyAccess]

/-- Arts. 15(2) and 16(1): confidential information that is not necessary to prove the
    infringement is accessible to nobody. -/
theorem confidential_never (r : Requester) (d : Document) (hc : d.confidential = true)
    (hn : d.necessaryToProve = false) : access r d = .none := by
  cases r <;> simp [access, partyAccess, Document.communicable, complainantMayAccess, hc, hn]

/-- Art. 16a(2): information from leniency statements or settlement submissions is never usable
    in national proceedings other than those listed (for example damages actions), even after
    the Commission has closed its proceedings. -/
theorem leniency_not_in_damages (closed : Bool) :
    mayUse .leniencyOrSettlement .nationalCompetition closed = false := by
  cases closed <;> rfl

/-- Art. 16a(1): no information obtained is usable outside proceedings applying Arts. 101 and
    102 TFEU. -/
theorem no_unrelated_use (i : Info) (c : Bool) : mayUse i .unrelated c = false := rfl

/-- Art. 16a(3): documents prepared for the proceedings are usable before national courts only
    once the Commission has closed its proceedings. -/
theorem prepared_after_closure (u : Use) (h : u = .nationalCompetition ∨ u = .fineAllocation)
    (hu : mayUse .preparedForProceedings u false = true) : False := by
  rcases h with h | h <;> subst h <;> simp [mayUse] at hu

/-- Helper for Art. 2(1): the earliest date is not later than any listed date. -/
theorem earliest_le : ∀ (l : List (Option Date)) (x : Date), some x ∈ l →
    ∃ n, earliest l = some n ∧ n ≤ x.toDays
  | [], _, h => by simp at h
  | none :: os, x, h => by
      simp only [earliest]
      exact earliest_le os x (by simpa using h)
  | some d :: os, x, h => by
      simp only [earliest]
      rcases List.mem_cons.mp h with h | h
      · cases h
        split <;> exact ⟨_, rfl, by omega⟩
      · obtain ⟨n, hn, hle⟩ := earliest_le os x h
        rw [hn]
        exact ⟨_, rfl, by omega⟩

/-- Art. 2(1): proceedings initiated in time are initiated no later than the statement of
    objections. -/
theorem initiation_before_SO (m : Milestones) (d so : Date)
    (hso : m.statementOfObjections = some so) (h : m.initiationTimely d = true) :
    d.toDays ≤ so.toDays := by
  obtain ⟨n, hn, hle⟩ := earliest_le
    [m.preliminaryAssessment, m.statementOfObjections, m.settlementRequest, m.art27Notice] so
    (by simp [hso])
  unfold Milestones.initiationTimely Milestones.deadline at h
  rw [hn] at h
  simp only [decide_eq_true_eq] at h
  omega

/-- Art. 4a(1) third subparagraph: no immunity or reduction unless the conditions of the
    programme are met at the end of the proceedings. -/
theorem reward_needs_conditions (a : Applicant) (h : a.conditionsMet = false) :
    a.reward = .none := by
  simp [Applicant.reward, h]

/-- Art. 4a(1) with point 13 of the Leniency Notice: immunity only for the first undertaking to
    submit enabling evidence, and never for a coercer. -/
theorem immunity_first (a : Applicant) (h : a.reward = .immunity) :
    a.firstEnabling = true ∧ a.coercer = false := by
  by_cases h2 : immunityAvailable a.firstEnabling a.coercer = true
  · simpa [immunityAvailable] using h2
  · exfalso
    unfold Applicant.reward at h
    by_cases h1 : (a.secretCartel && a.conditionsMet) = true <;>
      by_cases h3 : a.significantAddedValue = true <;> simp [h1, h2, h3] at h

/-- Art. 4a(3): pre-existing information is never a leniency corporate statement. -/
theorem preExisting_not_statement (s : LeniencySubmission) (h : s.preExisting = true) :
    s.kind = .ordinary := by
  simp [LeniencySubmission.kind, LeniencySubmission.isCorporateStatement, h]

/-- Art. 4a(3): the medium (oral or written) does not change the qualification. -/
theorem medium_irrelevant (s : LeniencySubmission) :
    ({ s with oral := true }).isCorporateStatement = ({ s with oral := false }).isCorporateStatement :=
  rfl

/-- Art. 4(3) and recital 4: a rectification is added; the explanations as recorded remain. -/
theorem record_keeps_explanation (e : Explanation) (r : Option String) :
    (record e r).head? = some e.text := rfl

/-- Art. 12(2): a settling party whose statement of objections reflects its settlement
    submission has no right to an oral hearing. -/
theorem settled_no_hearing (s : Settlement) (hr : s.soReflects = true) (hd : s.discontinued = false)
    (req : Bool) : entitledToHearing .addressee req (some s) = false := by
  simp [entitledToHearing, hr, hd]

/-- Art. 14(6): an oral hearing held in public is never lawful. -/
theorem public_hearing_unlawful (h : OralHearing) (hp : h.isPublic = true) : h.lawful = false := by
  simp [OralHearing.lawful, hp]

/-- Art. 10a(3) and the Settlement Notice: a settled case without leniency gets exactly the
    10 % reduction. -/
theorem settlement_ten_percent (a : Applicant) (s : Settlement) (ha : a.conditionsMet = false)
    (hs : s.settled = true) : reduction a s = 10 := by
  simp [reduction, reward_needs_conditions a ha, hs, totalReduction, Leniency.pct]

/-- Art. 11(6) of Reg 1/2003 via Art. 2(1): initiation relieves national authorities. -/
theorem initiation_relieves_ncas : ncaCompetentAfter true = false := rfl

/-- Knauf (C-407/08 P) para. 23: an undisclosed exculpatory document useful for the defence is a
    breach, even though the Commission did not rely on it and it was not the sole proof. -/
theorem exculpatory_breach_without_reliance :
    ({ exculpatory := true, usefulForDefence := true } : Undisclosed).breach = true ∧
    ({ exculpatory := true, usefulForDefence := true } : Undisclosed).reliedOn = false := ⟨rfl, rfl⟩

/-- Counterexample (C-407/08 P Knauf, summary point 1): an inculpatory document relied on but not the sole
    proof of the objection is no breach, so "relied on" does not suffice. -/
theorem inculpatory_relied_no_breach :
    ({ exculpatory := false, reliedOn := true, soleProof := false } : Undisclosed).breach = false :=
  rfl

/-- Counterexample to "four weeks always" (Art. 17(2)): in interim measures proceedings a
    one-week time limit for the reply is lawful; the same period in other proceedings is not. -/
theorem interim_one_week :
    ({ submission := .replyToSO, aim := .interim, set := ⟨2026, 3, 2⟩, period := .weeks 1 }
        : TimeLimit).lawful = true ∧
    ({ submission := .replyToSO, aim := .finding, set := ⟨2026, 3, 2⟩, period := .weeks 1 }
        : TimeLimit).lawful = false := by
  decide

/-- Arts. 10(2) and 17(2), non-vacuity witness for `replyToSO_four_weeks`: a lawful reply time limit of four weeks in
    finding proceedings, set on Monday 2 March 2026, expiring on Monday 30 March 2026. -/
theorem replyToSO_witness :
    ∃ t : TimeLimit, t.lawful = true ∧ t.submission = .replyToSO ∧ t.aim ≠ .interim ∧
      t.expiry [] = (⟨2026, 3, 30⟩ : Date).toDays :=
  ⟨{ submission := .replyToSO, set := ⟨2026, 3, 2⟩, period := .weeks 4 },
    by decide, rfl, by decide, by decide⟩

/-- Art. 15(1b), non-vacuity witness for `leniency_no_copies`: the addressee of a statement of objections
    does get access, at the Commission's premises, to a leniency corporate statement. -/
theorem leniency_premises_witness :
    access (.addressee true) { kind := .leniencyStatement } = .premisesOnly := rfl

/-- Art. 7(3), non-vacuity witness for `withdrawn_after_four_weeks`: a lawful rejection letter of
    2 March 2026 with four weeks for comments and no reply: withdrawn on 31 March 2026. -/
theorem withdrawn_witness :
    ∃ r : Rejection, r.lawful = true ∧ r.limit.aim ≠ .interim ∧
      r.state [] ⟨2026, 3, 31⟩ = .withdrawn ∧ r.state [] ⟨2026, 3, 30⟩ = .pending :=
  ⟨{ limit := { submission := .rejectionComments, set := ⟨2026, 3, 2⟩, period := .weeks 4 } },
    by decide, by decide, by decide, by decide⟩

/-! ## Art. 14(2), (4), (5), (7) and (8): conduct of the oral hearing -/

/-- Art. 14(4): how a person invited appears. -/
inductive Appearance where
  | inPerson
  | legalRepresentative
  | representativeUnderConstitution
  /-- Only for undertakings and associations: an agent from their permanent staff. -/
  | permanentStaffAgent
  | other
  deriving DecidableEq, Repr

/-- Art. 14(4): the appearance is admissible; a staff agent only for an undertaking or an
    association of undertakings. -/
def appearanceOk (isUndertaking : Bool) : Appearance → Bool
  | .inPerson | .legalRepresentative | .representativeUnderConstitution => true
  | .permanentStaffAgent => isUndertaking
  | .other => false

/-- Art. 14(5): lawyers may always assist; other qualified persons only if the Hearing Officer
    admits them. -/
def assistanceOk (isLawyer admittedByHearingOfficer : Bool) : Bool :=
  isLawyer || admittedByHearingOfficer

/-- Art. 14(7): who may be allowed by the Hearing Officer to ask questions. -/
def mayBeAllowedToAsk : Person → Bool
  | _ => true

/-- Art. 14(2): the Commission sets the date; Art. 14(6): separate hearing or joint, having
    regard to business secrets; Art. 14(8): the recording is made available on request,
    with regard to the legitimate interest in protecting business secrets. -/
structure HearingConduct where
  dateSetByCommission : Bool
  heardSeparately : Bool
  secretsAtStake : Bool
  recordingRequested : Bool
  recordingMadeAvailable : Bool
  secretsRedacted : Bool
  deriving DecidableEq, Repr

def HearingConduct.ok (h : HearingConduct) : Bool :=
  h.dateSetByCommission &&
    (!h.recordingRequested || (h.recordingMadeAvailable && (!h.secretsAtStake || h.secretsRedacted)))

/-- Art. 14(4): a natural person cannot send a staff agent. -/
theorem staff_agent_only_undertakings : appearanceOk false .permanentStaffAgent = false := rfl

/-- Art. 14(5): an unadmitted non-lawyer may not assist. -/
theorem unadmitted_assistant : assistanceOk false false = false := rfl

end EuLaw.Competition.AntitrustProcedure
