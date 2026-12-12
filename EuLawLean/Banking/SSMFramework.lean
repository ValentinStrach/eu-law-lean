import EuLawLean.Banking.SSM

/-!
# Regulation (EU) No 468/2014 of the ECB: the SSM Framework Regulation

Regulation (EU) No 468/2014 of the European Central Bank of 16 April 2014 establishing the
framework for cooperation within the Single Supervisory Mechanism between the European Central
Bank and national competent authorities and with national designated authorities (SSM Framework
Regulation) (ECB/2014/17), OJ L 141, 14.5.2014, p. 1,
ELI <http://data.europa.eu/eli/reg/2014/468/oj>, retrieved from CELLAR (CELEX 32014R0468) on
11 December 2026.

## Version and amendments

Version used: the text of CELEX 32014R0468 as retrieved from CELLAR (153 articles, none
deleted). CELLAR records no amending act and no corrigendum for this Regulation, so the original
text is the text in force. The formula of Art. 56 is an image in the CELLAR text; it was read
from the XHTML manifestation of the act on CELLAR in this run and reads "A : B ≥ 0,2".
Pending proposals were not checked against their text; none is modelled.

## Relation to the SSM Regulation

This module builds on `EuLaw.Banking.SSM` (Council Regulation 1024/2013): it reuses the
EUR 30 billion and EUR 5 billion thresholds (`assetThreshold`, `gdpCriterionFloor`), the two
authorities (`Authority`), the ten working day objection period of Art. 14(3) of the SSM
Regulation (`objectionPeriod`, `AuthorisationCase`), the withdrawal rule of its Art. 14(6)
(`Withdrawal`) and the penalty caps of its Art. 18 (`Breach`). The SSM Regulation module
formalises the "exceeds 20 %" wording of its Art. 6(4)(ii); Art. 56 of this Regulation uses
"A : B ≥ 0,2", so the two differ exactly at 20 % (`art56_boundary_differs`).
The prudential (CRR, CRD) and resolution modules are not needed: this Regulation refers to them
only for definitions and procedures that are not modelled here.

## Checked figures and rules

* Art. 2(20): supervised entities (credit institutions, financial holding companies, mixed
  financial holding companies under point (21)(b), branches of credit institutions from
  non-participating Member States), established in a participating Member State.
* Art. 2(28): working day, not a Saturday, Sunday or ECB public holiday.
* Art. 11: a branch in another participating Member State is notified to the home NCA; it may be
  established if no contrary decision is taken within two months of receipt, by the ECB for a
  significant entity (11(3)) or the home NCA for a less significant one (11(4)); changes are
  notified at least one month before implementation (11(5)).
* Art. 12: services in another participating Member State for the first time are notified to the
  home NCA, which informs the ECB and the host NCA.
* Arts. 13 and 14: branches of credit institutions from non-participating Member States: the ECB
  (significant branch) or the host NCA (less significant branch) prepares to supervise within two
  months and exercises the host powers.
* Arts. 15 and 16: services from non-participating Member States: the host NCA receives the
  notification; the ECB carries out the host tasks.
* Art. 17: branches and services in non-participating Member States: home powers with the ECB for
  significant entities and with the NCA for less significant ones.
* Art. 24: documents in any official language chosen by the sender; agreement on one language;
  a revocation affects only the steps not yet carried out; advance notice for an oral hearing in
  another language.
* Art. 26: parties are applicants and addressees; NCAs are not parties.
* Art. 31: prior written hearing on facts, objections and legal grounds before an adverse
  decision; two weeks from receipt of the statement, extendable on application, shortened to
  three working days in particular circumstances and always in the situations of Arts. 14 and 15
  of the SSM Regulation; urgent decisions without prior hearing (31(4)), followed by comments
  within two weeks of receipt, extendable but not beyond six months (31(5)); no urgency route in
  penalty procedures (31(6)).
* Art. 33(3): decisions based only on facts and objections on which a party could comment,
  subject to Art. 31(4).
* Art. 35(1), (3) to (5), (9): means of notification; registered mail and express courier deemed
  served on the tenth day after hand-over unless the acknowledgement or delivery document shows
  another date; telefax on the completion report.
* Art. 39(1) to (3), (5): classification by ECB decision on the five criteria; ECB take-over under
  Art. 6(5)(b) of the SSM Regulation counts as significant.
* Art. 40(1) and (2): groups at the highest level of consolidation; every member is significant
  if the group meets the size, economic importance or cross-border criterion, or if one member
  meets the ESM criterion or is among the three most significant.
* Art. 41(1) and (2): all branches in one participating Member State form one supervised entity;
  branches in different Member States are separate entities.
* Art. 43(7): the criteria are applied in the order size, economic importance, cross-border, ESM,
  three most significant.
* Art. 44(6): significant from the date of notification of the ECB decision.
* Art. 45(1), (2), (4): the decision on the start of direct supervision is notified at least one
  month before (one week in ESM cases), and the start is at the latest 12 months after the
  notification of the classification decision.
* Art. 46(1): the decision ending direct supervision is adopted at least one month before the end.
* Art. 47(1) and (3): declassification after three consecutive calendar years without the
  criterion; Art. 47(2): ESM cases end when assistance is denied, or three calendar years after
  complete return or termination; Art. 47(4): ECB discretion for take-overs.
* Art. 48(3) and (4): the authority whose competence ends completes pending procedures, unless the
  ECB decides within one month of receiving the information to take them over.
* Art. 50(2): size threshold, total assets exceed EUR 30 billion.
* Art. 52(1) and (3): exceptional substantial changes, and the ECB decision that overrides the
  three-year rule.
* Art. 56: A : B ≥ 0,2 and A ≥ EUR 5 billion (A total assets, B GDP at market prices).
* Arts. 57 and 58: other economic importance, assessed by the ECB (Boolean input).
* Art. 59: cross-border only if the parent has credit institution subsidiaries in more than one
  other participating Member State, total assets exceed EUR 5 billion, and cross-border assets or
  liabilities are above 20 % of the total; the ECB "may" then consider the group significant.
* Art. 60: cross-border assets and liabilities (counterparties in other participating Member
  States).
* Arts. 61, 63 and 64: ESM direct assistance requested or received; significant from the date
  of the request; all members of the group.
* Arts. 65 and 66: three most significant credit institutions by size; review by 1 October.
* Art. 70: "particular circumstances", strictly interpreted, for the second and fifth
  subparagraphs of Art. 6(4) of the SSM Regulation (C-450/17 P).
* Art. 73(1) and (3): the NCA notifies the ECB of an authorisation application, and forwards
  additional information, within 15 working days.
* Art. 75: the NCA rejects applications failing national conditions.
* Art. 76(2): the draft authorisation decision is notified at least 20 working days before the
  end of the national maximum assessment period.
* Art. 78(1) and (3): ECB decision within 10 working days, unless extended; otherwise the draft is
  deemed adopted.
* Art. 82(2): consultation of the NCA at least 25 working days before a planned withdrawal, five
  in duly justified urgent cases.
* Art. 84: abstention period after an objection of the national resolution authority.
* Art. 85(1) and (2): five working days for the NCA to notify a qualifying holding notification
  and to forward additional information.
* Art. 86(2): the NCA's draft decision at least 15 working days before the end of the assessment
  period (Art. 15(2) of the SSM Regulation says ten; both are checked).
* Art. 120: administrative penalties are Art. 18(1) SSM pecuniary penalties and the fines and
  periodic penalty payments of Regulation 2532/98 imposed under Art. 18(7).
* Art. 122: the ECB imposes the latter for significant entities, and for less significant
  entities where the obligations are owed to the ECB.
* Art. 123(2): investigating officers not involved in the supervision or authorisation of the
  entity, nor in the two years before taking up the position.
* Art. 124: referral to the investigating unit (euro area head office; Union law breaches only for
  significant entities).
* Art. 126: findings notified in writing, a time limit for submissions, late submissions need not
  be taken into account.
* Art. 127: the Supervisory Board's options on the investigating unit's proposal; decisions based
  only on facts and objections on which the entity could comment.
* Art. 128: total annual turnover from the latest accounts, consolidated for a group.
* Art. 129: periodic penalty payments per day, from a date no earlier than the notification of
  reasons, for at most six months; upper limits under Regulation 2532/98 (a parameter here).
* Art. 130: five-year limitation from the breach (or its end), interrupted by notified
  investigative acts, starting afresh, with a long stop of twice the period extended only by the
  criminal-proceedings suspension of 130(5); suspension during review or appeal (130(4)).
* Art. 131: five-year enforcement limitation from adoption, interrupted by enforcement acts,
  suspended while time to pay is allowed or enforcement is suspended.
* Art. 132: publication with identity, anonymised where publication would jeopardise stability or
  a criminal investigation or cause disproportionate damage, or postponed; at least five years
  online.
* Art. 134: for significant entities the NCA opens proceedings only at the ECB's request, except
  for national tasks not conferred on the ECB.
* Art. 137: penalty proceeds are the ECB's property.
* Art. 147(1): decisions at least two months before 4 November 2014.
* Art. 153: entry into force on the day following publication (14 May 2014).

Not modelled: Arts. 3 to 10 (joint supervisory teams, colleges), 18 to 22 (conglomerates,
cooperation), 23, 25, 27 to 30, 32, 34, 36 to 38 (reporting of breaches), 42 to 43(6), 49, 51,
53 to 55, 57 and 58 beyond a Boolean, 62, 67 to 69 beyond a Boolean, 71, 72, 74, 77, 79 to 81,
83, 87, 88, Parts VI to IX (Arts. 89 to 119), 121, 125, 133, 135, 136, Part XI (Arts. 138 to
146), Arts. 148 to 152.

## Case law

C-450/17 P Landeskreditbank Baden-Württemberg v ECB (8 May 2019), read on CELLAR (CELEX
62017CJ0450): the operative part dismisses the appeal against the General Court judgment
(T-122/15, not read here) which upheld the ECB decision classifying the bank as significant.
Paragraphs 242 and 244: the "particular circumstances" of Art. 70(1) are only specific factual
circumstances in which direct supervision by the national authorities is better able to attain
the objectives of the SSM Regulation than direct supervision by the ECB, and Art. 70(2) requires
a strict interpretation. Here they are a Boolean input (`Facts.particularCircumstances`).

## Units

Amounts in whole euros, as in `EuLaw.Banking.SSM`, whose thresholds are reused. Day numbers as in
`EuLaw.Time.Calendar`. Working days (Art. 2(28)) are counted with
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`, with the ECB public holidays as `hol`.

## Assumptions

* Periods in weeks, months and years (Arts. 11, 31, 45 to 48, 123, 129 to 132, 147) are computed
  with `Date.addDays` and `Date.addMonths` (two weeks = 14 days, one year = 12 months), without
  rolling forward to a working day: Regulation 1182/71 governs Council and Commission acts and
  this is an ECB act, which gives no rule of its own.
* "At least N working days (or one month) before X" means X is on or after the date N working
  days (or one month) after the act.
* Art. 31(3): the two-week time limit, when extended, adds the extension in days; when shortened
  the three working days apply and the extension is ignored.
* Art. 35: oral notification and telefax are served on the day of the act; electronic service
  follows criteria the ECB sets (Art. 35(10)) and is taken as served on the day sent.
* Art. 40(2) and Art. 71(2): group-level "particular circumstances" displace the size, economic
  importance and three-most-significant grounds, not the cross-border or ESM grounds, as in
  `EuLaw.Banking.SSM.significant` (Art. 70(1) refers to the second and fifth subparagraphs of
  Art. 6(4) of the SSM Regulation only).
* Art. 47(1) and (3): the history of calendar years is given newest first; three consecutive
  years means the last three completed years.
* Art. 47(2): "three calendar years after" complete return or termination is read as 36 months
  from that date; a denial allows the decision at once.
* Art. 52(3): in exceptional circumstances the ECB decision on significance replaces the
  three-year rule.
* Art. 59: the conditions are necessary only ("only when", "only if"); the ECB's decision is a
  Boolean input. "Above 20 %" and "exceeds EUR 5 billion" are strict.
* Art. 65(2): rank is one plus the number of institutions of the Member State with strictly larger
  total assets, so ties share a rank.
* Art. 123(2): involvement ending on day d bars an appointment before d plus 24 months.
* Art. 129(2): payment is due for each day from the stipulated date up to, but not including, the
  day of compliance, and for at most six months.
* Art. 130: an interruption counts only if it falls within the ordinary five-year period then
  running; interruption (130(2)) applies to pecuniary penalties only, as worded; the review
  suspension of 130(4) extends the ordinary period but not the long stop, which 130(3) extends
  only by the suspension of 130(5).
-/

namespace EuLaw.Banking.SSMFramework

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono
  addWorkingDays_mono_start)
open EuLaw.Institutions.OfficialJournal (Language)
open EuLaw.Banking.SSM (Authority assetThreshold gdpCriterionFloor)

/-! ## Part I: definitions (Art. 2) -/

/-- Art. 2(20): the kinds of supervised entity. -/
inductive EntityKind where
  /-- Art. 2(20)(a): a credit institution. -/
  | creditInstitution
  /-- Art. 2(20)(b): a financial holding company. -/
  | financialHoldingCompany
  /-- Art. 2(20)(c): a mixed financial holding company. -/
  | mixedFinancialHoldingCompany
  /-- Art. 2(20)(d): a branch of a credit institution established in a non-participating
      Member State. -/
  | branchOfNonParticipating
  deriving DecidableEq, Repr

/-- Art. 2(20): a supervised entity is established in a participating Member State; a mixed
    financial holding company only if the conditions of point (21)(b) are fulfilled (the
    coordinator of the conglomerate is a banking supervisor). -/
def isSupervisedEntity (k : EntityKind) (inParticipating conglomerateCondition : Bool) : Bool :=
  inParticipating && match k with
    | .mixedFinancialHoldingCompany => conglomerateCondition
    | _ => true

/-- Art. 2(28): a working day is not a Saturday, Sunday or ECB public holiday (`hol`). -/
def isECBWorkingDay (hol : List Date) (n : Nat) : Bool := isWorkingDay hol n

/-- Arts. 2(7), 2(16), 6(4) of the SSM Regulation: the status of a supervised entity. -/
inductive Significance where
  /-- Art. 2(16): significant supervised entity. -/
  | significant
  /-- Art. 2(7): less significant supervised entity. -/
  | lessSignificant
  deriving DecidableEq, Repr

/-- Art. 39(4) and Arts. 11, 14, 17: the ECB supervises significant entities, the NCA less
    significant ones. -/
def Significance.supervisor : Significance → Authority
  | .significant => .ecb
  | .lessSignificant => .nca

/-! ## Part II, Title 2: passporting (Arts. 11 to 17) -/

/-- Art. 11(1), (2) and Art. 12(1), (2): the notification of a branch or of services in another
    participating Member State goes to the home NCA, whatever the significance. -/
def passportNotificationAddressee (_s : Significance) : Authority := .nca

/-- Art. 11(3) and (4): the authority that may take a decision to the contrary on a branch in
    another participating Member State. -/
def branchDecider (s : Significance) : Authority := s.supervisor

/-- Art. 11(3) and (4): the branch may be established and commence activities on day `d` if no
    decision to the contrary is taken within two months of receipt of the notification. -/
def branchMayStart (receipt d : Date) (contraryDecision : Bool) : Bool :=
  !contraryDecision && decide (receipt.addMonths 2 ≤ d)

/-- Art. 11(5): a change is notified in writing at least one month before it is implemented. -/
def changeNoticeInTime (notice implementation : Date) : Bool :=
  decide (notice.addMonths 1 ≤ implementation)

/-- Art. 12(1) and (2): the authorities to which the home NCA communicates a notification of
    services in another participating Member State (the ECB and the host NCA, in both cases). -/
def servicesInformed (_s : Significance) : List Authority := [.ecb, .nca]

/-- Arts. 13(2) and 14: the authority exercising the host powers over a branch of a credit
    institution from a non-participating Member State: the ECB for a significant branch, the
    host NCA otherwise. -/
def hostAuthorityBranch (branch : Significance) : Authority := branch.supervisor

/-- Art. 13(2): the competent authority prepares to supervise the branch within two months of
    receipt of the communication from the non-participating Member State. -/
def branchPreparationDeadline (receipt : Date) : Date := receipt.addMonths 2

/-- Art. 15: the host NCA is the addressee of a services notification from a non-participating
    Member State. -/
def servicesFromOutsideAddressee : Authority := .nca

/-- Art. 16(1): the ECB carries out the host tasks for services from non-participating Member
    States, whatever the significance. -/
def hostAuthorityServices (_s : Significance) : Authority := .ecb

/-- Art. 17(1) and (2): the authority exercising the home powers for a branch or services in a
    non-participating Member State. -/
def homeAuthorityOutward (s : Significance) : Authority := s.supervisor

/-- Art. 11(3) and (4): within the two months the branch may not start. -/
theorem branch_waits (receipt d : Date) (c : Bool) (h : d < receipt.addMonths 2) :
    branchMayStart receipt d c = false := by
  have : ¬ (receipt.addMonths 2 ≤ d) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [branchMayStart, this]

/-- Art. 11(3) and (4): silence for two months is consent. -/
theorem branch_silence (receipt d : Date) (h : receipt.addMonths 2 ≤ d) :
    branchMayStart receipt d false = true := by
  simp [branchMayStart, h]

/-- Arts. 11 and 17: the decider for a significant entity is always the ECB. -/
theorem significant_passport_ecb :
    branchDecider .significant = .ecb ∧ homeAuthorityOutward .significant = .ecb := ⟨rfl, rfl⟩

/-- Arts. 14 and 16: incoming services are an ECB task even for a less significant institution,
    while an incoming less significant branch stays with the host NCA (the two host rules
    differ). -/
theorem host_rules_differ :
    hostAuthorityServices .lessSignificant ≠ hostAuthorityBranch .lessSignificant := by decide

/-! ## Part III, Title 1: language regime (Art. 24) -/

/-- Art. 24(2): an agreement to use one official language exclusively, possibly revoked on a
    given day. -/
structure LanguageAgreement where
  /-- Art. 24(2) first subparagraph: the agreed language. -/
  language : Language
  /-- Art. 24(2) second subparagraph: day of revocation, if any. -/
  revokedOn : Option Nat
  deriving DecidableEq, Repr

/-- Art. 24(1) and (2): a document for a step of the procedure carried out on day `d` may be in
    language `l`. Without agreement any official language may be chosen; an agreement binds the
    steps carried out before its revocation. -/
def documentLanguageOk (agr : Option LanguageAgreement) (d : Nat) (l : Language) : Bool :=
  match agr with
  | none => true
  | some a =>
    match a.revokedOn with
    | none => decide (l = a.language)
    | some r => if d < r then decide (l = a.language) else true

/-- Art. 24(2) third subparagraph: an oral hearing in another official language than the
    language of the procedure requires sufficient advance notice to the ECB. -/
def oralHearingLanguageOk (procedureLanguage requested : Language) (advanceNotice : Bool) : Bool :=
  decide (requested = procedureLanguage) || advanceNotice

/-- Art. 24(1): absent an agreement, every official language is acceptable. -/
theorem any_language_without_agreement (d : Nat) (l : Language) :
    documentLanguageOk none d l = true := rfl

/-- Art. 24(2): the agreement binds; another language is refused while it stands. -/
theorem agreement_binds (l l' : Language) (d : Nat) (h : l' ≠ l) :
    documentLanguageOk (some ⟨l, none⟩) d l' = false := by
  simp [documentLanguageOk, h]

/-- Art. 24(2) second subparagraph: after revocation, any language for later steps. -/
theorem revocation_frees (l l' : Language) (r d : Nat) (h : r ≤ d) :
    documentLanguageOk (some ⟨l, some r⟩) d l' = true := by
  simp [documentLanguageOk, Nat.not_lt.mpr h]

/-! ## Part III, Title 2: due process (Arts. 26, 31, 33, 35) -/

/-- Art. 26: participants in an ECB supervisory procedure. -/
inductive Participant where
  /-- Art. 26(1)(a): an applicant. -/
  | applicant
  /-- Art. 26(1)(b): an intended or actual addressee of an ECB supervisory decision. -/
  | addressee
  /-- Art. 26(2): a national competent authority. -/
  | nca
  /-- Any other person (for example a witness under Art. 30). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 26: parties are applicants and addressees; NCAs are deemed not to be parties. -/
def isParty : Participant → Bool
  | .applicant | .addressee => true
  | _ => false

/-- Art. 26(2): an NCA is never a party. -/
theorem nca_not_party : isParty .nca = false := rfl

/-- Art. 31: the facts relevant to the right to be heard. -/
structure HearingCase where
  /-- Art. 31(1): the intended decision would adversely affect the party's rights. -/
  adverse : Bool
  /-- Art. 31(4): an urgent decision appears necessary to prevent significant damage to the
      financial system. -/
  urgent : Bool
  /-- Art. 31(6): a penalty procedure under Art. 18 of the SSM Regulation and Part X. -/
  penaltyProcedure : Bool
  /-- Art. 31(3) third subparagraph: particular circumstances in which the ECB shortens the
      time limit. -/
  shortenedByECB : Bool
  /-- Art. 31(3) third subparagraph second sentence: a situation of Art. 14 or 15 of the SSM
      Regulation (authorisation, qualifying holdings). -/
  art14or15 : Bool
  /-- Art. 31(3) second subparagraph: extension granted on application, in days. -/
  extensionDays : Nat
  deriving DecidableEq, Repr

/-- Art. 31(1), (4), (6): a prior hearing is required for an adverse decision, unless the
    decision is urgent and not a penalty decision. -/
def HearingCase.priorHearingRequired (c : HearingCase) : Bool :=
  c.adverse && !(c.urgent && !c.penaltyProcedure)

/-- Art. 31(3): the three working day time limit applies. -/
def HearingCase.shortened (c : HearingCase) : Bool := c.shortenedByECB || c.art14or15

/-- Art. 31(3): the last day for written comments, from the day of receipt of the statement of
    facts, objections and legal grounds: two weeks (plus any extension), or three working days. -/
def HearingCase.commentDeadline (hol : List Date) (c : HearingCase) (receipt : Nat) : Nat :=
  if c.shortened then addWorkingDays hol receipt 3 else receipt + 14 + c.extensionDays

/-- Art. 31(5): after an urgent decision, comments within two weeks of its receipt, extendable on
    application but never beyond six months. -/
def expostCommentDeadline (receipt : Date) (extensionDays : Nat) : Nat :=
  min (receipt.toDays + 14 + extensionDays) (receipt.addMonths 6).toDays

/-- Art. 31(6): penalty decisions always need a prior hearing when adverse. -/
theorem penalty_always_heard (c : HearingCase) (ha : c.adverse = true)
    (hp : c.penaltyProcedure = true) : c.priorHearingRequired = true := by
  simp [HearingCase.priorHearingRequired, ha, hp]

/-- Art. 31(4): an urgent non-penalty decision may be adopted without prior hearing. -/
theorem urgent_without_hearing (c : HearingCase) (hu : c.urgent = true)
    (hp : c.penaltyProcedure = false) : c.priorHearingRequired = false := by
  simp [HearingCase.priorHearingRequired, hu, hp]

/-- Art. 31(3): the time limit is at least three days after receipt even when shortened. -/
theorem commentDeadline_ge_three (hol : List Date) (c : HearingCase) (r : Nat) :
    r + 3 ≤ c.commentDeadline hol r := by
  unfold HearingCase.commentDeadline
  split
  · exact le_addWorkingDays hol r 3
  · omega

/-- Art. 31(3) second subparagraph: an extension never shortens the ordinary time limit. -/
theorem extension_lengthens (hol : List Date) (c : HearingCase) (r k : Nat)
    (hs : c.shortened = false) :
    c.commentDeadline hol r ≤ { c with extensionDays := c.extensionDays + k }.commentDeadline hol r := by
  simp only [HearingCase.commentDeadline, HearingCase.shortened] at *
  simp only [hs, Bool.false_eq_true, ite_false]
  omega

/-- Art. 31(5): the ex post time limit never exceeds six months from receipt. -/
theorem expost_le_six_months (receipt : Date) (k : Nat) :
    expostCommentDeadline receipt k ≤ (receipt.addMonths 6).toDays :=
  Nat.min_le_right _ _

/-- Art. 33(3), subject to Art. 31(4): a decision relies only on facts and objections on which
    the party could comment (facts identified by numbers). -/
def decisionBasisLawful (urgentException : Bool) (factsUsed commented : List Nat) : Bool :=
  urgentException || factsUsed.all (fun f => commented.contains f)

/-- Art. 35(1): the means of notifying an ECB supervisory decision. -/
inductive ServiceMeans where
  /-- Art. 35(1)(a) and (3): orally. -/
  | oral
  /-- Art. 35(1)(b): serving or delivering by hand. -/
  | byHand
  /-- Art. 35(1)(c) and (4): registered mail with acknowledgement form. -/
  | registeredMail
  /-- Art. 35(1)(d) and (5): express courier. -/
  | courier
  /-- Art. 35(1)(e) and (9): telefax. -/
  | telefax
  /-- Art. 35(1)(f) and (10): electronically. -/
  | electronic
  deriving DecidableEq, Repr

/-- Art. 35(3) to (5), (9): the day a decision is deemed served. For registered mail and courier,
    the tenth day after hand-over unless the acknowledgement or delivery document shows another
    day of receipt; otherwise the day of the act (or of the recorded receipt). -/
def deemedServed (m : ServiceMeans) (sent : Date) (recordedReceipt : Option Date) : Date :=
  match m with
  | .registeredMail | .courier => recordedReceipt.getD (sent.addDays 10)
  | _ => recordedReceipt.getD sent

/-- Art. 35(4) and (5): without a recorded receipt, service by mail is ten days after hand-over. -/
theorem mail_tenth_day (sent : Date) :
    (deemedServed .registeredMail sent none).toDays = sent.toDays + 10 := by
  simp [deemedServed]

/-! ## Part IV: significance (Arts. 39 to 72) -/

/-- Arts. 39(3), 50 to 66: the facts of a supervised entity or group used for its
    classification. -/
structure Facts where
  /-- Arts. 50 and 51 to 55: total value of assets (euro), at the highest level of
      consolidation for a group. -/
  totalAssets : Nat
  /-- Art. 56: B, the gross domestic product at market prices of the Member State (euro). -/
  gdp : Nat
  /-- Art. 59(2)(b): total liabilities (euro). -/
  totalLiabilities : Nat
  /-- Art. 60(1): cross-border assets (euro). -/
  crossBorderAssets : Nat
  /-- Art. 60(2): cross-border liabilities (euro). -/
  crossBorderLiabilities : Nat
  /-- Art. 59(1): number of other participating Member States where the parent has subsidiaries
      that are credit institutions. -/
  otherStatesWithBankSubsidiaries : Nat
  /-- Art. 59: the ECB decides to consider the group significant on that basis. -/
  ecbCrossBorderDecision : Bool
  /-- Arts. 57 and 58: the ECB finds economic importance for reasons other than Art. 56. -/
  ecbEconomicImportance : Bool
  /-- Arts. 61 and 63: direct ESM assistance requested or received. -/
  esmAssistance : Bool
  /-- Art. 65(2): rank by size in the participating Member State (1 = largest; 0 = unranked). -/
  rankBySize : Nat
  /-- Arts. 70 and 71: particular circumstances found by the ECB. -/
  particularCircumstances : Bool
  /-- Art. 39(5) and Art. 67: ECB decision under Art. 6(5)(b) of the SSM Regulation. -/
  takeover : Bool
  deriving DecidableEq, Repr

/-- Art. 50(2): total assets exceed EUR 30 billion. -/
def sizeMet (f : Facts) : Bool := decide (assetThreshold < f.totalAssets)

/-- Art. 56: A : B ≥ 0,2 and A ≥ EUR 5 billion, written exactly as 5 A ≥ B. -/
def nationalImportanceMet (f : Facts) : Bool :=
  decide (f.gdp ≤ 5 * f.totalAssets) && decide (gdpCriterionFloor ≤ f.totalAssets)

/-- Arts. 56 to 58: the economic importance criterion. -/
def economicImportanceMet (f : Facts) : Bool := nationalImportanceMet f || f.ecbEconomicImportance

/-- Art. 59(1) and (2): the necessary conditions of the cross-border criterion: bank subsidiaries
    in more than one other participating Member State, assets above EUR 5 billion and a
    cross-border share of assets or liabilities above 20 %. -/
def crossBorderEligible (f : Facts) : Bool :=
  decide (2 ≤ f.otherStatesWithBankSubsidiaries) && decide (gdpCriterionFloor < f.totalAssets) &&
    (decide (f.totalAssets < 5 * f.crossBorderAssets) ||
      decide (f.totalLiabilities < 5 * f.crossBorderLiabilities))

/-- Art. 59: the cross-border criterion is met when its conditions hold and the ECB so decides. -/
def crossBorderMet (f : Facts) : Bool := crossBorderEligible f && f.ecbCrossBorderDecision

/-- Arts. 65 and 66: one of the three most significant credit institutions. -/
def topThreeMet (f : Facts) : Bool := decide (1 ≤ f.rankBySize ∧ f.rankBySize ≤ 3)

/-- Art. 39(3) and Art. 43(7): the five criteria, in the order in which the ECB applies them. -/
inductive Criterion where
  /-- Art. 39(3)(a): size. -/
  | size
  /-- Art. 39(3)(b): economic importance. -/
  | economicImportance
  /-- Art. 39(3)(c): cross-border activities. -/
  | crossBorder
  /-- Art. 39(3)(d): direct public financial assistance from the ESM. -/
  | directAssistance
  /-- Art. 39(3)(e): one of the three most significant credit institutions. -/
  | topThree
  deriving DecidableEq, Repr

/-- Art. 43(7): the order of the criteria. -/
def Criterion.ordered : List Criterion :=
  [.size, .economicImportance, .crossBorder, .directAssistance, .topThree]

/-- Art. 39(3): whether a criterion is met. -/
def Criterion.met : Criterion → Facts → Bool
  | .size, f => sizeMet f
  | .economicImportance, f => economicImportanceMet f
  | .crossBorder, f => crossBorderMet f
  | .directAssistance, f => f.esmAssistance
  | .topThree, f => topThreeMet f

/-- Art. 70(1): particular circumstances can displace the criteria of the second and fifth
    subparagraphs of Art. 6(4) of the SSM Regulation (size, economic importance, three most
    significant). -/
def Criterion.displaceable : Criterion → Bool
  | .size | .economicImportance | .topThree => true
  | _ => false

/-- Art. 43(7): the criteria met, in order. -/
def criteriaMet (f : Facts) : List Criterion := Criterion.ordered.filter (fun c => c.met f)

/-- Art. 43(7) and Art. 49(1): the legal basis of the classification (first criterion met). -/
def basis (f : Facts) : Option Criterion := (criteriaMet f).head?

/-- Art. 39(1), (3), (5) and Arts. 70 and 71: classification as significant. -/
def significant (f : Facts) : Bool :=
  f.takeover || (criteriaMet f).any (fun c => !(c.displaceable && f.particularCircumstances))

/-- Art. 39(1) and (2): the status as a value. -/
def status (f : Facts) : Significance :=
  if significant f then .significant else .lessSignificant

/-- Art. 50(2): above EUR 30 billion, significant unless particular circumstances exist. -/
theorem significant_of_size (f : Facts) (h : assetThreshold < f.totalAssets)
    (hp : f.particularCircumstances = false) : significant f = true := by
  simp [significant, criteriaMet, Criterion.ordered, Criterion.met, sizeMet, h, hp,
    List.filter_cons]

/-- Arts. 61, 63: ESM assistance makes the entity significant even with particular
    circumstances. -/
theorem significant_of_esm (f : Facts) (h : f.esmAssistance = true) : significant f = true := by
  simp only [significant, Bool.or_eq_true, List.any_eq_true]
  right
  refine ⟨.directAssistance, ?_, ?_⟩
  · simp [criteriaMet, Criterion.ordered, Criterion.met, h]
  · simp [Criterion.displaceable]

/-- Art. 43(7): size comes first; the legal basis of a large entity is size. -/
theorem basis_size (f : Facts) (h : assetThreshold < f.totalAssets) : basis f = some .size := by
  simp [basis, criteriaMet, Criterion.ordered, Criterion.met, sizeMet, h, List.filter_cons]

/-- Art. 50(2): the size criterion is monotone in total assets. -/
theorem sizeMet_mono (f : Facts) (a : Nat) (h : f.totalAssets ≤ a) (hs : sizeMet f = true) :
    sizeMet { f with totalAssets := a } = true := by
  simp only [sizeMet, decide_eq_true_eq] at *
  omega

/-- Art. 56: the national importance criterion is monotone in total assets. -/
theorem nationalImportance_mono (f : Facts) (a : Nat) (h : f.totalAssets ≤ a)
    (hs : nationalImportanceMet f = true) :
    nationalImportanceMet { f with totalAssets := a } = true := by
  simp only [nationalImportanceMet, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 56: below EUR 5 billion an entity is never of national economic importance under the
    formula, however small the economy. -/
theorem nationalImportance_floor (f : Facts) (h : f.totalAssets < gdpCriterionFloor) :
    nationalImportanceMet f = false := by
  simp only [nationalImportanceMet, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

/-- Art. 56 against Art. 6(4)(ii) of the SSM Regulation: off the exact 20 % boundary the two
    tests agree. -/
theorem art56_agrees_off_boundary (f : Facts) (e : EuLaw.Banking.SSM.Entity)
    (ha : e.totalAssets = f.totalAssets) (hg : e.gdp = f.gdp) (hne : f.gdp ≠ 5 * f.totalAssets) :
    nationalImportanceMet f = EuLaw.Banking.SSM.gdpCriterion e := by
  unfold nationalImportanceMet EuLaw.Banking.SSM.gdpCriterion
  rw [ha, hg]
  by_cases h1 : f.gdp ≤ 5 * f.totalAssets <;> by_cases h2 : gdpCriterionFloor ≤ f.totalAssets <;>
    simp [h1, h2] <;> omega

/-- Art. 56: witness entity at exactly 20 % of GDP, EUR 6 billion in an economy of EUR 30 billion. -/
def boundaryFacts : Facts :=
  { totalAssets := 6000000000, gdp := 30000000000, totalLiabilities := 0, crossBorderAssets := 0,
    crossBorderLiabilities := 0, otherStatesWithBankSubsidiaries := 0,
    ecbCrossBorderDecision := false, ecbEconomicImportance := false, esmAssistance := false,
    rankBySize := 0, particularCircumstances := false, takeover := false }

/-- The same entity in the `EuLaw.Banking.SSM` model (helper for Art. 56). -/
def boundaryEntity : EuLaw.Banking.SSM.Entity :=
  { totalAssets := 6000000000, gdp := 30000000000, ncaNotified := false, ecbConfirmed := false,
    subsidiariesInSeveralStates := false, significantCrossBorderShare := false,
    ecbOwnInitiative := false, directAssistance := false, rankInState := 0,
    particularCircumstances := false }

/-- Art. 56 ("A : B ≥ 0,2") against the "exceeds 20 %" wording modelled for Art. 6(4)(ii) of the
    SSM Regulation: exactly at 20 % the framework Regulation classifies, the strict test does not
    (counterexample). -/
theorem art56_boundary_differs :
    nationalImportanceMet boundaryFacts = true ∧
      EuLaw.Banking.SSM.gdpCriterion boundaryEntity = false := by decide

/-- Witness for Art. 59: EUR 10 billion of assets, 30 % of them cross-border, banking
    subsidiaries in two other participating Member States. -/
def dilutedFacts : Facts :=
  { boundaryFacts with totalAssets := 10000000000, totalLiabilities := 10000000000,
                       crossBorderAssets := 3000000000, otherStatesWithBankSubsidiaries := 2 }

/-- Art. 59: the cross-border criterion is not monotone in total assets: growing the balance
    sheet at home can dilute the cross-border share below 20 %. -/
theorem crossBorder_not_mono :
    ∃ f : Facts, crossBorderEligible f = true ∧
      crossBorderEligible { f with totalAssets := 2 * f.totalAssets } = false :=
  ⟨dilutedFacts, by decide, by decide⟩

/-- Art. 59(1): a single foreign banking subsidiary never suffices. -/
theorem crossBorder_needs_two_states (f : Facts) (h : f.otherStatesWithBankSubsidiaries ≤ 1) :
    crossBorderEligible f = false := by
  have : ¬ (2 ≤ f.otherStatesWithBankSubsidiaries) := by omega
  simp [crossBorderEligible, this]

/-- Art. 40(2): a member of a supervised group is significant if the group meets size, economic
    importance or cross-border at its highest level of consolidation, or if a member meets the
    ESM criterion or is among the three most significant (particular circumstances at group
    level, Art. 71(2), as for an entity). -/
def groupMemberSignificant (group : Facts) (members : List Facts) : Bool :=
  group.takeover || members.any (fun m => m.esmAssistance) || crossBorderMet group ||
    (!group.particularCircumstances &&
      (sizeMet group || economicImportanceMet group || members.any topThreeMet))

/-- Art. 64: ESM assistance requested for one member makes every member significant. -/
theorem group_esm (group : Facts) (members : List Facts) (m : Facts) (hm : m ∈ members)
    (h : m.esmAssistance = true) : groupMemberSignificant group members = true := by
  have : members.any (fun m => m.esmAssistance) = true := List.any_eq_true.mpr ⟨m, hm, h⟩
  simp [groupMemberSignificant, this]

/-- Art. 40(2)(a): a large group makes even its smallest member significant. -/
theorem group_size (group : Facts) (members : List Facts) (h : assetThreshold < group.totalAssets)
    (hp : group.particularCircumstances = false) : groupMemberSignificant group members = true := by
  simp [groupMemberSignificant, sizeMet, h, hp]

/-- Art. 41(1) and (2): all branches in one participating Member State count as one supervised
    entity; the result lists one entity per Member State. -/
def branchEntities {σ : Type} [BEq σ] (states : List σ) : List σ := states.eraseDups

/-- Art. 65(2): rank by size among the credit institutions of a Member State (`others` are the
    total assets of the other institutions). -/
def rankAmong (others : List Nat) (own : Nat) : Nat :=
  1 + (others.filter (fun a => decide (own < a))).length

/-- Art. 65(1): among the three most significant. -/
def isTopThree (others : List Nat) (own : Nat) : Bool := decide (rankAmong others own ≤ 3)

/-- Helper for Art. 65: no other institution is strictly larger than the largest one. -/
theorem filter_larger_nil (others : List Nat) (own : Nat) (h : ∀ a ∈ others, a ≤ own) :
    others.filter (fun a => decide (own < a)) = [] := by
  induction others with
  | nil => rfl
  | cons x xs ih =>
    have hx : ¬ own < x := Nat.not_lt.mpr (h x (List.mem_cons_self ..))
    rw [List.filter_cons]
    simp only [hx, decide_false, Bool.false_eq_true, ite_false]
    exact ih (fun a ha => h a (List.mem_cons_of_mem _ ha))

/-- Art. 65: the largest institution of a Member State is always among the three. -/
theorem largest_topThree (others : List Nat) (own : Nat) (h : ∀ a ∈ others, a ≤ own) :
    isTopThree others own = true := by
  simp [isTopThree, rankAmong, filter_larger_nil others own h]

/-- Art. 66(1) and (2): the yearly review date, 1 October. -/
def topThreeReviewDate (year : Nat) : Date := ⟨year, 10, 1⟩

/-- Art. 44(6): classified as significant from the date of notification of the ECB decision. -/
def significantFrom (notification : Date) : Date := notification

/-- Art. 45(1), (2), (4): the start of direct supervision is notified at least one month before
    (one week in ESM cases) and is at the latest 12 months after notification of the
    classification decision (same day here). -/
def startDateValid (notification start : Date) (esm : Bool) : Bool :=
  decide ((if esm then notification.addDays 7 else notification.addMonths 1) ≤ start) &&
    decide (start ≤ notification.addMonths 12)

/-- Art. 45: direct supervision never starts before notification. -/
theorem start_after_notification (n s : Date) (hn : n.Valid) (esm : Bool)
    (h : startDateValid n s esm = true) : n ≤ s := by
  simp only [startDateValid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h1, _⟩ := h
  show n.toDays ≤ s.toDays
  cases esm with
  | true =>
    have h1' : (n.addDays 7).toDays ≤ s.toDays := h1
    rw [Date.toDays_addDays] at h1'
    omega
  | false =>
    have h1' : (n.addMonths 1).toDays ≤ s.toDays := h1
    exact Nat.le_trans (Date.toDays_le_addMonths hn 1) h1'

/-- Art. 46(1): the decision ending direct supervision is adopted at least one month before. -/
def endDecisionInTime (adoption endDate : Date) : Bool := decide (adoption.addMonths 1 ≤ endDate)

/-- Art. 47(1) and (3): consecutive calendar years without the criterion, from a history given
    newest first (`true` = criterion met that year). -/
def yearsWithout : List Bool → Nat
  | [] => 0
  | b :: bs => if b then 0 else yearsWithout bs + 1

/-- Art. 47(1) and (3): the ECB ends the classification after three consecutive calendar years. -/
def mustDeclassify (history : List Bool) : Bool := decide (3 ≤ yearsWithout history)

/-- Art. 47(1): three quiet years end the classification. -/
theorem three_years_declassify (h : List Bool) :
    mustDeclassify (false :: false :: false :: h) = true := by
  simp [mustDeclassify, yearsWithout]

/-- Art. 47(1): two quiet years do not suffice. -/
theorem two_years_insufficient (h : List Bool) :
    mustDeclassify (false :: false :: true :: h) = false := by
  simp [mustDeclassify, yearsWithout]

/-- Art. 47(1): a year in which the criterion is met again resets the count. -/
theorem met_resets (h : List Bool) : mustDeclassify (true :: h) = false := by
  simp [mustDeclassify, yearsWithout]

/-- Art. 52(3): in exceptional circumstances the ECB decides directly (`some stillSignificant`),
    by way of derogation from the three-year rule. -/
def classificationEnds (history : List Bool) (exceptional : Option Bool) : Bool :=
  match exceptional with
  | some stillSignificant => !stillSignificant
  | none => mustDeclassify history

/-- Art. 52(3): a merger can end the classification within the first year (counterexample to a
    universal three-year rule). -/
theorem exceptional_overrides : classificationEnds [false] (some false) = true ∧
    classificationEnds [false] none = false := by decide

/-- Art. 52(1): the exceptional substantial changes listed. -/
inductive ExceptionalChange where
  /-- Art. 52(1)(a): merger of credit institutions. -/
  | merger
  /-- Art. 52(1)(b): sale or transfer of a substantial business division. -/
  | divisionSale
  /-- Art. 52(1)(c): transfer of shares taking the institution out of its group. -/
  | leavesGroup
  /-- Art. 52(1)(d): final decision on an orderly winding up. -/
  | windingUp
  /-- Art. 52(1)(e): comparable factual situations. -/
  | comparable
  deriving DecidableEq, Repr

/-- Art. 52(1) and (2): who reviews and whom the entity informs: the NCA for a less significant
    entity, the ECB for a significant one. -/
def exceptionalReviewer (s : Significance) : Authority := s.supervisor

/-- Art. 47(2): the state of direct ESM assistance. -/
inductive AssistanceState where
  /-- Requested, not yet denied or ended. -/
  | pending
  /-- Art. 47(2): denied. -/
  | denied
  /-- Art. 47(2): fully returned or terminated on the given date. -/
  | ended (on : Date)
  deriving DecidableEq, Repr

/-- Art. 47(2): the ECB may end an ESM-based classification on `decision`. -/
def esmDeclassificationAllowed (s : AssistanceState) (decision : Date) : Bool :=
  match s with
  | .pending => false
  | .denied => true
  | .ended d => decide (d.addMonths 36 ≤ decision)

/-- Art. 48(3) and (4): the authority that completes a pending supervisory procedure when the
    competence changes from `ending` to `assuming`. -/
def pendingProcedureAuthority (ending assuming : Authority) (ecbTakesOver : Bool) : Authority :=
  match assuming with
  | .ecb => if ecbTakesOver then .ecb else ending
  | .nca => ending

/-- Art. 48(4): the ECB's take-over decision is within one month of receiving the information. -/
def takeoverInTime (infoReceived decision : Date) : Bool :=
  decide (decision ≤ infoReceived.addMonths 1)

/-- Art. 48(3): without a take-over, the authority whose competence ends stays competent. -/
theorem pending_stays (ending assuming : Authority) :
    pendingProcedureAuthority ending assuming false = ending := by
  cases assuming <;> rfl

/-! ## Part V: common procedures (Arts. 73 to 88) -/

/-- Art. 73(1) and (3): the NCA notifies the ECB of an application, and forwards additional
    information, within 15 working days of receipt. -/
def applicationNoticeDeadline (hol : List Date) (receipt : Nat) : Nat :=
  addWorkingDays hol receipt 15

/-- Art. 76(2): the draft authorisation decision is notified at least 20 working days before the
    end of the maximum assessment period under national law. -/
def draftAuthorisationInTime (hol : List Date) (notified assessmentEnd : Nat) : Bool :=
  decide (addWorkingDays hol notified 20 ≤ assessmentEnd)

/-- Arts. 75, 78(1) and (3): the outcome of an application, reusing the model of Art. 14 of the
    SSM Regulation (ten working days, deemed adoption on silence). -/
def authorisationOutcome (hol : List Date) (c : EuLaw.Banking.SSM.AuthorisationCase) :
    EuLaw.Banking.SSM.AuthorisationOutcome :=
  c.outcome hol

/-- Art. 78(3): if the ECB does not decide in time, the draft is deemed adopted. -/
theorem art78_silence (hol : List Date) (c : EuLaw.Banking.SSM.AuthorisationCase)
    (hn : c.nationalConditionsMet = true) (ho : c.objection = none) :
    authorisationOutcome hol c = .granted := by
  simp [authorisationOutcome, EuLaw.Banking.SSM.AuthorisationCase.outcome, hn, ho]

/-- Art. 75: an application failing national conditions is rejected by the NCA. -/
theorem art75_rejected (hol : List Date) (c : EuLaw.Banking.SSM.AuthorisationCase)
    (hn : c.nationalConditionsMet = false) : authorisationOutcome hol c = .rejectedByNca := by
  simp [authorisationOutcome, EuLaw.Banking.SSM.AuthorisationCase.outcome, hn]

/-- Art. 82(2): consultation of the NCA at least 25 working days (five if urgent) before the
    planned withdrawal decision. -/
def withdrawalConsultationInTime (hol : List Date) (consultation planned : Nat) (urgent : Bool) :
    Bool :=
  decide (addWorkingDays hol consultation (if urgent then 5 else 25) ≤ planned)

/-- Art. 82(2): a consultation timely for the ordinary case is timely in an urgent case. -/
theorem consultation_urgent_of_ordinary (hol : List Date) (c p : Nat)
    (h : withdrawalConsultationInTime hol c p false = true) :
    withdrawalConsultationInTime hol c p true = true := by
  simp only [withdrawalConsultationInTime, decide_eq_true_eq, Bool.false_eq_true, ite_false,
    ite_true] at *
  exact Nat.le_trans (addWorkingDays_mono hol c (by decide)) h

/-- Art. 84, reusing Art. 14(6) of the SSM Regulation: the ECB proceeds with a withdrawal after
    a resolution authority's objection only when the agreed period has ended or financial
    stability actions were not implemented. -/
def withdrawalMayProceed (w : EuLaw.Banking.SSM.Withdrawal) : Bool := w.mayProceed

/-- Art. 85(1) and (2): five working days for the NCA to notify the ECB of a qualifying holding
    notification (from the acknowledgement) and to forward additional information. -/
def qhNoticeDeadline (hol : List Date) (from_ : Nat) : Nat := addWorkingDays hol from_ 5

/-- Art. 86(2): the NCA's draft decision at least 15 working days before the end of the
    assessment period. -/
def qhDraftInTime (hol : List Date) (submitted assessmentEnd : Nat) : Bool :=
  decide (addWorkingDays hol submitted 15 ≤ assessmentEnd)

/-- Art. 86(2) and Art. 15(2) of the SSM Regulation: meeting the 15 working days of this
    Regulation also meets the ten of the SSM Regulation. -/
theorem qhDraft_meets_ssm (hol : List Date) (s e : Nat) (h : qhDraftInTime hol s e = true) :
    EuLaw.Banking.SSM.qhForwardedInTime hol s e = true := by
  simp only [qhDraftInTime, EuLaw.Banking.SSM.qhForwardedInTime, decide_eq_true_eq] at *
  exact Nat.le_trans (addWorkingDays_mono hol s (by decide)) h

/-! ## Part X: administrative penalties (Arts. 120 to 137) -/

/-- Art. 120: administrative penalties. -/
inductive PenaltyKind where
  /-- Art. 120(a): pecuniary penalties under Art. 18(1) of the SSM Regulation. -/
  | pecuniary
  /-- Art. 120(b): fines under Art. 2 of Regulation 2532/98 and Art. 18(7). -/
  | fine
  /-- Art. 120(b): periodic penalty payments under Regulation 2532/98 and Art. 18(7). -/
  | periodic
  deriving DecidableEq, Repr

/-- Art. 122: the ECB imposes Art. 120(b) penalties for breaches of ECB regulations or decisions
    by significant entities, and by less significant entities where the obligations are owed to
    the ECB. -/
def ecbImposes2532 (s : Significance) (obligationVisAVisECB : Bool) : Bool :=
  s == .significant || obligationVisAVisECB

/-- Art. 124: the kinds of suspected breach. -/
inductive BreachKind where
  /-- Art. 124(a): directly applicable Union law (Art. 18(1) of the SSM Regulation). -/
  | unionLaw
  /-- Art. 124(b): an ECB regulation or decision (Art. 18(7)). -/
  | ecbAct
  deriving DecidableEq, Repr

/-- Art. 124: referral to the investigating unit: head office in a euro area Member State, and,
    for Union law breaches, a significant entity. -/
def referToInvestigatingUnit (b : BreachKind) (s : Significance) (euroAreaHeadOffice : Bool) :
    Bool :=
  euroAreaHeadOffice && match b with
    | .unionLaw => s == .significant
    | .ecbAct => true

/-- Art. 123(2): an investigating officer is not involved in the supervision or authorisation of
    the entity and was not in the two years before taking up the position. -/
def officerEligible (currentlyInvolved : Bool) (lastInvolvement : Option Date) (takeUp : Date) :
    Bool :=
  !currentlyInvolved && match lastInvolvement with
    | none => true
    | some d => decide (d.addMonths 24 ≤ takeUp)

/-- Art. 126(2): written submissions received after the time limit set by the investigating unit
    need not be taken into account. -/
def submissionMustBeConsidered (received timeLimit : Nat) : Bool := decide (received ≤ timeLimit)

/-- Art. 127(3) to (7): the Supervisory Board's assessment of the investigating unit's proposal. -/
inductive BoardView where
  /-- Art. 127(3): the file is incomplete. -/
  | incompleteFile
  /-- Art. 127(5): insufficient evidence of a breach. -/
  | noEvidence
  /-- Art. 127(4): agreement on breach and penalty. -/
  | agrees
  /-- Art. 127(6): agreement on the breach, not on the penalty. -/
  | agreesBreachOnly
  /-- Art. 127(7): a different breach or factual basis. -/
  | differentBreach
  deriving DecidableEq, Repr

/-- Art. 127: the Supervisory Board's actions. -/
inductive BoardAction where
  /-- Art. 127(3): return the file with a reasoned request. -/
  | returnFile
  /-- Art. 127(5): complete draft decision closing the case. -/
  | closeCase
  /-- Art. 127(4): adopt the proposed complete draft decision. -/
  | adoptProposal
  /-- Art. 127(6): adopt it with the penalty the Board considers appropriate. -/
  | adoptOwnPenalty
  /-- Art. 127(7): notify new findings and objections, with a new hearing (Art. 126(2) to (4)). -/
  | newObjections
  deriving DecidableEq, Repr

/-- Art. 127(3) to (7): the action following the Board's view. -/
def boardAction : BoardView → BoardAction
  | .incompleteFile => .returnFile
  | .noEvidence => .closeCase
  | .agrees => .adoptProposal
  | .agreesBreachOnly => .adoptOwnPenalty
  | .differentBreach => .newObjections

/-- Art. 127(2), (9) with Art. 31(6): penalty decisions rely only on facts and objections the
    entity could comment on; there is no urgency exception. -/
def penaltyBasisLawful (factsUsed commented : List Nat) : Bool :=
  decisionBasisLawful false factsUsed commented

/-- Art. 127(9): a penalty decision using an uncommented fact is unlawful. -/
theorem penalty_uncommented_fact : penaltyBasisLawful [1, 2] [1] = false := by decide

/-- Art. 128: the total annual turnover, from the latest accounts of the entity or the
    consolidated accounts of its supervised group. -/
def relevantTurnover (own : Nat) (group : Option Nat) : Nat := group.getD own

/-- Art. 128 and Art. 18(2) of the SSM Regulation: the turnover used for the cap of the SSM
    module, with the group's consolidated turnover in `parentTurnover`. -/
theorem relevantTurnover_eq_ssm (b : EuLaw.Banking.SSM.Breach) :
    relevantTurnover b.ownTurnover b.parentTurnover = b.turnover := rfl

/-- Art. 129: a periodic penalty payment. -/
structure PeriodicPenalty where
  /-- Art. 129(3): the day the person is notified in writing of the reasons. -/
  reasonsNotified : Date
  /-- Art. 129(3): the start date stipulated in the decision. -/
  start : Date
  /-- Art. 129(2): the amount per day of infringement (euro). -/
  dailyAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 129(3): the period runs from a date no earlier than the notification of reasons. -/
def PeriodicPenalty.startValid (p : PeriodicPenalty) : Bool := decide (p.reasonsNotified ≤ p.start)

/-- Art. 129(4): the last day number of the six-month maximum. -/
def PeriodicPenalty.lastDay (p : PeriodicPenalty) : Nat := (p.start.addMonths 6).toDays

/-- Art. 129(2) and (4): days of infringement charged, until compliance, at most six months. -/
def PeriodicPenalty.days (p : PeriodicPenalty) (compliance : Date) : Nat :=
  min compliance.toDays p.lastDay - p.start.toDays

/-- Art. 129(2): the total due. -/
def PeriodicPenalty.total (p : PeriodicPenalty) (compliance : Date) : Nat :=
  p.dailyAmount * p.days compliance

/-- Art. 129(3): the daily amount within the upper limit of Regulation 2532/98 (a parameter). -/
def PeriodicPenalty.withinCap (p : PeriodicPenalty) (cap : Nat) : Bool := decide (p.dailyAmount ≤ cap)

/-- Art. 129(4): the total never exceeds six months of daily amounts. -/
theorem periodic_total_le (p : PeriodicPenalty) (c : Date) :
    p.total c ≤ p.dailyAmount * (p.lastDay - p.start.toDays) := by
  unfold PeriodicPenalty.total PeriodicPenalty.days
  apply Nat.mul_le_mul_left
  omega

/-- Art. 129(2): later compliance never lowers the total. -/
theorem periodic_total_mono (p : PeriodicPenalty) (c c' : Date) (h : c ≤ c') :
    p.total c ≤ p.total c' := by
  unfold PeriodicPenalty.total PeriodicPenalty.days
  apply Nat.mul_le_mul_left
  have : c.toDays ≤ c'.toDays := h
  omega

/-- Art. 130: the limitation period for imposing penalties. -/
structure Limitation where
  /-- Art. 130(1): the day the breach is committed, or ceases for on-going or repeated
      breaches. -/
  start : Date
  /-- Art. 130(2): days on which investigative acts were notified, in chronological order. -/
  interruptions : List Date
  /-- Art. 130(2): the penalty is pecuniary (interruption is worded for pecuniary penalties). -/
  pecuniary : Bool
  /-- Art. 130(4): days suspended by review or appeal proceedings. -/
  reviewSuspension : Nat
  /-- Art. 130(5): days suspended by pending criminal proceedings. -/
  criminalSuspension : Nat
  deriving DecidableEq, Repr

/-- Art. 130(1) and (3): one interruption step: a notified act within the running five years
    restarts the period. -/
def restartStep (r i : Date) : Date :=
  if r.toDays ≤ i.toDays ∧ i.toDays ≤ (r.addMonths 60).toDays then i else r

/-- Art. 130(2) and (3): the day from which the ordinary five years run. -/
def Limitation.restart (l : Limitation) : Date :=
  if l.pecuniary then l.interruptions.foldl restartStep l.start else l.start

/-- Art. 130(3): the long stop, twice the period, extended only by the suspension of 130(5). -/
def Limitation.longStop (l : Limitation) : Nat :=
  (l.start.addMonths 120).toDays + l.criminalSuspension

/-- Art. 130: the last day on which a penalty may be imposed. -/
def Limitation.expiry (l : Limitation) : Nat :=
  min ((l.restart.addMonths 60).toDays + l.reviewSuspension + l.criminalSuspension) l.longStop

/-- Art. 130: a penalty imposed on `d` is time-barred. -/
def Limitation.timeBarred (l : Limitation) (d : Date) : Bool := decide (l.expiry < d.toDays)

/-- Art. 130(3): no interruption extends the period beyond the long stop. -/
theorem expiry_le_longStop (l : Limitation) : l.expiry ≤ l.longStop := Nat.min_le_right _ _

/-- Art. 130(3) and (4): review proceedings do not extend the long stop. -/
theorem review_not_beyond_longStop (l : Limitation) (k : Nat) :
    { l with reviewSuspension := k }.expiry ≤ l.longStop := Nat.min_le_right _ _

/-- Art. 130(3) and (5): criminal proceedings extend the long stop day for day. -/
theorem criminal_extends_longStop (l : Limitation) (k : Nat) :
    { l with criminalSuspension := l.criminalSuspension + k }.longStop = l.longStop + k := by
  simp only [Limitation.longStop]
  omega

/-- Art. 131: the enforcement limitation: five years from adoption, restarted by enforcement
    acts, plus suspension while time to pay is allowed or enforcement is suspended. -/
def enforcementExpiry (adoption : Date) (lastEnforcementAct : Option Date) (suspended : Nat) :
    Nat :=
  ((lastEnforcementAct.getD adoption).addMonths 60).toDays + suspended

/-- Art. 131(4): suspension never shortens the enforcement period. -/
theorem enforcement_suspension_mono (a : Date) (o : Option Date) (s t : Nat) (h : s ≤ t) :
    enforcementExpiry a o s ≤ enforcementExpiry a o t := by
  unfold enforcementExpiry
  omega

/-- Art. 132(1): how a penalty decision is published. -/
inductive PublicationMode where
  /-- Art. 132(1): with the type and nature of the breach and the entity's identity. -/
  | named
  /-- Art. 132(1) second subparagraph: anonymised. -/
  | anonymised
  /-- Art. 132(1) second subparagraph: postponed while the circumstances are likely to cease. -/
  | postponed
  deriving DecidableEq, Repr

/-- Art. 132(1): the publication mode. -/
def publicationMode (jeopardy disproportionateDamage likelyToCease ecbPostpones : Bool) :
    PublicationMode :=
  if jeopardy || disproportionateDamage then
    (if likelyToCease && ecbPostpones then .postponed else .anonymised)
  else .named

/-- Art. 132(1): absent the two grounds, the entity is named. -/
theorem published_named (c p : Bool) : publicationMode false false c p = .named := rfl

/-- Art. 132(3): published information remains online at least until this date. -/
def onlineAtLeastUntil (published : Date) : Date := published.addMonths 60

/-- Art. 134(1): for a significant entity the NCA opens penalty proceedings only at the ECB's
    request, except under national law for tasks not conferred on the ECB. -/
def ncaMayOpenProceedings (s : Significance) (ecbRequest nationalTaskNotConferred : Bool) : Bool :=
  s == .lessSignificant || ecbRequest || nationalTaskNotConferred

/-- Art. 137: the proceeds of ECB penalties are the ECB's property. -/
def proceedsOwner (_k : PenaltyKind) : Authority := .ecb

/-! ## Part XII: transitional and final provisions (Arts. 147 and 153) -/

/-- Art. 147(1): the date on which the ECB assumes its tasks. -/
def ssmStart : Date := ⟨2014, 11, 4⟩

/-- Art. 147(1): decisions confirming significance at least two months before 4 November 2014. -/
def initialDecisionInTime (d : Date) : Bool := decide (d.addMonths 2 ≤ ssmStart)

/-- Art. 153: publication in the Official Journal (OJ L 141, 14.5.2014). -/
def published : Date := ⟨2014, 5, 14⟩

/-- Art. 153: entry into force on the day following publication. -/
def inForce : Date := published.addDays 1

end EuLaw.Banking.SSMFramework
