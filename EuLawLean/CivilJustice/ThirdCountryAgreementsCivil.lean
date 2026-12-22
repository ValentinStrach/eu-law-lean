import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 662/2009: agreements of Member States with third countries on the law
applicable to contractual and non-contractual obligations

Regulation (EC) No 662/2009 of the European Parliament and of the Council of 13 July 2009
establishing a procedure for the negotiation and conclusion of agreements between Member States
and third countries on particular matters concerning the law applicable to contractual and
non-contractual obligations, OJ L 200, 31.7.2009, p. 25,
ELI <http://data.europa.eu/eli/reg/2009/662/oj>, CELEX 32009R0662.

## Version used

The only consolidated text, of 20 August 2009 (02009R0662-20090820), which adds to the original
the corrigendum of OJ L 241, 17.9.2011, p. 35: in Art. 12(2) "Article 8(2) to (4)" becomes
"Article 8(2) and (3)" (Art. 8 has no paragraph 4). EUR-Lex lists the Regulation as in force.
No pending proposal is modelled.

## Checked figures and rules

* Art. 1(2), (3): agreements on particular matters falling entirely or partly within Rome I or
  Rome II, unless the Community has already concluded an agreement with the third country on the
  same subject matter. Art. 2(1): bilateral agreements, and regional agreements between a limited
  number of Member States and neighbouring third countries addressing local situations and not
  open for accession.
* Art. 3(1): written notification of the intention to negotiate, before the envisaged opening
  of formal negotiations; Art. 3(2): description of the subject matter and the issues.
* Art. 4(2): first, no relevant Community negotiating mandate specifically envisaged within the
  next 24 months; then the three conditions (a) specific interest due to economic, geographic,
  cultural, historical, social or political ties, (b) Community law not rendered ineffective and
  (c) external relations policy not undermined.
* Art. 5(1): reasoned decision authorising the opening within 90 days of receipt of the
  notification; Art. 5(2): the denunciation or direct replacement clause.
* Art. 6: refusal: opinion within 90 days of receipt of the notification; request for
  discussions within 30 days of receipt of the opinion; reasoned decision within 130 days of
  receipt of the notification without such a request, or within 30 days of the closure of the
  discussions.
* Art. 7: the Commission may be an observer, and otherwise is kept informed.
* Art. 8: before signing, notification of the outcome with the text; assessment of conditions
  4(2)(b), 4(2)(c) only for new and exceptional circumstances, and the clause of Art. 5(2);
  reasoned decision authorising conclusion within 90 days of receipt of that notification.
* Art. 9: the same refusal path (90, 30, 130 and 30 days), with the opinion also given to the
  European Parliament and the Council, and the decision notified to them within 30 days.
* Arts. 10 and 11: confidentiality and forwarding of notifications and decisions.
* Art. 12: transitional rules (as corrected). Art. 13(1): report no earlier than 13 July 2017.
  Art. 14: expiry three years after the report, counted from the first day of the month
  following its submission to the later of the European Parliament and the Council; ongoing
  negotiations continue. Art. 15: entry into force on the twentieth day following publication
  (20 August 2009).

## Assumptions

* Periods are counted under Regulation 1182/71 (the act is a Union act and fixes periods in
  days): the day of receipt does not count, and a period ending on a Saturday, Sunday or a public
  holiday of the Commission ends on the next working day. Holidays are a parameter.
* The three-year period of Art. 14(1) is counted as 36 calendar months from the first day of the
  month following the later submission, with no Art. 3(4) extension: expiry is a date fixed by
  the Regulation, not an act to be done. The Regulation expires at the start of that day.
* A request for additional information under Art. 4(3) does not suspend the 90-day limits (the
  text provides for no suspension).
* Art. 8(1) makes notification a condition of signing; the Commission's authorisation under
  Art. 8(3) is a condition of concluding the agreement.
* Under Arts. 10 and 11 information marked confidential is forwarded to the other Member States
  only if the notifying Member State said it can be shared.
* The assessment criteria (ties, effectiveness of Community law, external policy, new and
  exceptional circumstances) are Boolean inputs; the date of any envisaged Community mandate is
  an input.
* No date of submission of the Art. 13 report is assumed: expiry is computed from given dates.

The last part of the module covers the competence clause (Art. 1(1)), regional agreements
(Art. 2), the documentation (Art. 3(2)), guidelines and suggested clauses (Art. 5) and the
content of the report (Art. 13(2), (3)).
-/

namespace EuLaw.CivilJustice.ThirdCountryAgreementsCivil

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 13 to 15) -/

/-- Art. 15: publication in OJ L 200 of 31 July 2009. -/
def published : Date := ⟨2009, 7, 31⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 13(1): the earliest date for the Commission's report. -/
def reportEarliest : Date := ⟨2017, 7, 13⟩

/-- Art. 13(1): a report submitted on `d` respects the earliest date. -/
def reportTimely (d : Date) : Bool := decide (reportEarliest ≤ d)

/-- Art. 14(1), second subparagraph: the later of the submissions to the European Parliament
and to the Council. -/
def laterSubmission (toParliament toCouncil : Date) : Date :=
  if toParliament ≤ toCouncil then toCouncil else toParliament

/-- Art. 14(1): the three years start on the first day of the month following the later
submission of the report. -/
def expiryPeriodStart (toParliament toCouncil : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing
    (laterSubmission toParliament toCouncil) 1

/-- Art. 14(1): the date of expiry, three years after the start of the period. -/
def expiry (toParliament toCouncil : Date) : Date :=
  (expiryPeriodStart toParliament toCouncil).addMonths 36

/-- Art. 14: the Regulation applies on `d` to a negotiation, given the dates of the report (if
submitted) and whether the negotiation was entered into under the Regulation and was ongoing on
the date of expiry (Art. 14(2)). -/
def appliesOn (report : Option (Date × Date)) (ongoingAtExpiry : Bool) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) &&
    match report with
    | none => true
    | some (ep, council) => decide (d < expiry ep council) || ongoingAtExpiry

/-- Art. 14(1): a report submitted to both institutions on the same day gives the same expiry
whichever is called the later. -/
theorem laterSubmission_same (d : Date) : laterSubmission d d = d := by
  simp [laterSubmission]

/-- Art. 14(2): a negotiation ongoing at expiry continues to be governed by the Regulation. -/
theorem ongoing_survives_expiry (ep c d : Date) (h : entryIntoForce ≤ d) :
    appliesOn (some (ep, c)) true d = true := by
  simp [appliesOn, h]

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(1): the two kinds of agreement. -/
inductive Kind where
  /-- Art. 2(1)(a): between one Member State and one third country. -/
  | bilateral
  /-- Art. 2(1)(b): between a limited number of Member States and of neighbouring third
  countries. -/
  | regional
  deriving DecidableEq, Repr

/-- Art. 1(1), Art. 3(1): what the Member State wants to do. -/
inductive Project where
  /-- Amend an existing agreement. -/
  | amendExisting
  /-- Negotiate and conclude a new agreement. -/
  | newAgreement
  deriving DecidableEq, Repr

/-- An envisaged agreement, as described by the Member State (Arts. 1 to 3). -/
structure Envisaged where
  /-- Art. 2(1): bilateral or regional. -/
  kind : Kind := .bilateral
  /-- Art. 1(1): an amendment or a new agreement. -/
  project : Project := .newAgreement
  /-- Art. 1(2): it concerns particular matters falling, entirely or partly, within the scope
  of Rome I (Regulation 593/2008) or Rome II (Regulation 864/2007). -/
  romeMatters : Bool := true
  /-- Art. 1(3): the Community has already concluded an agreement with the third country on the
  same subject matter. -/
  communityAgreementExists : Bool := false
  /-- Art. 2(1)(b): the Member States and third countries are limited in number. -/
  limitedNumber : Bool := true
  /-- Art. 2(1)(b): the third countries neighbour the Member States. -/
  neighbouring : Bool := true
  /-- Art. 2(1)(b): it is intended to address local situations. -/
  localSituations : Bool := true
  /-- Art. 2(1)(b): it is open for accession to other States. -/
  openForAccession : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1): the instrument is an "agreement" within the meaning of the Regulation. -/
def Envisaged.isAgreement (e : Envisaged) : Bool :=
  match e.kind with
  | .bilateral => true
  | .regional => e.limitedNumber && e.neighbouring && e.localSituations && !e.openForAccession

/-- Art. 1(2), (3), Art. 2(1): the Regulation applies to the envisaged agreement. -/
def Envisaged.inScope (e : Envisaged) : Bool :=
  e.isAgreement && e.romeMatters && !e.communityAgreementExists

/-- Art. 1(3): once the Community has its own agreement on the same subject matter, the
procedure is not available. -/
theorem out_of_scope_if_community_agreement (e : Envisaged)
    (h : e.communityAgreementExists = true) : e.inScope = false := by
  simp [Envisaged.inScope, h]

/-- Art. 2(1)(b): a regional agreement open for accession is not an agreement under the
Regulation. -/
theorem open_regional_not_agreement (e : Envisaged) (hk : e.kind = .regional)
    (h : e.openForAccession = true) : e.isAgreement = false := by
  simp [Envisaged.isAgreement, hk, h]

/-! ## Notification (Art. 3) -/

/-- Art. 3: the notification of the intention to negotiate. -/
structure Notification where
  /-- Art. 3(1): given in writing. -/
  inWriting : Bool := true
  /-- Art. 3(2): describes the subject matter of the negotiations. -/
  describesSubjectMatter : Bool := true
  /-- Art. 3(2): specifies the issues to be addressed, or the provisions to be amended. -/
  specifiesIssues : Bool := true
  /-- Art. 3(1): the date on which the Commission receives it. -/
  received : Date
  /-- Art. 3(1): the envisaged opening of formal negotiations. -/
  envisagedOpening : Date
  deriving DecidableEq, Repr

/-- Art. 3: the notification meets the requirements of form, content and timing (before the
envisaged opening of formal negotiations). -/
def Notification.valid (n : Notification) : Bool :=
  n.inWriting && n.describesSubjectMatter && n.specifiesIssues &&
    decide (n.received < n.envisagedOpening)

/-! ## Assessment and authorisation to negotiate (Arts. 4 and 5) -/

/-- Art. 4(2)(a): the ties that may show a specific interest. -/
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

/-- Art. 4: the facts the Commission assesses. -/
structure Assessment where
  /-- Art. 4(2): the date on which a relevant Community negotiating mandate with the third
  country is specifically envisaged, if any. -/
  mandateEnvisaged : Option Date := none
  /-- Art. 4(2)(a): the ties shown by the information provided by the Member State. -/
  ties : List Tie := []
  /-- Art. 4(2)(b): the agreement appears to render Community law ineffective or to undermine
  the functioning of its system. -/
  underminesCommunityLaw : Bool := false
  /-- Art. 4(2)(c): the agreement would undermine the object and purpose of the Community's
  external relations policy. -/
  underminesExternalPolicy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(2): a mandate is specifically envisaged within the 24 months following `assessed`. -/
def mandateWithin24Months (assessed : Date) (a : Assessment) : Bool :=
  match a.mandateEnvisaged with
  | none => false
  | some m => decide (m ≤ assessed.addMonths 24)

/-- Arts. 4(2) and 6: the reasons for refusing to authorise the opening of negotiations. -/
inductive OpeningRefusal where
  /-- Art. 4(2), first sentence: a Community mandate is envisaged within 24 months. -/
  | communityMandate
  /-- Art. 4(2)(a): no specific interest shown. -/
  | noSpecificInterest
  /-- Art. 4(2)(b): Community law rendered ineffective or its system undermined. -/
  | communityLaw
  /-- Art. 4(2)(c): the external relations policy undermined. -/
  | externalPolicy
  deriving DecidableEq, Repr

/-- Art. 4(2): the reasons found on assessment at `assessed`. If a mandate is envisaged the
Commission does not go on to the conditions ("If this is not the case"). -/
def openingRefusals (assessed : Date) (a : Assessment) : List OpeningRefusal :=
  if mandateWithin24Months assessed a then [.communityMandate]
  else
    (if a.ties.isEmpty then [.noSpecificInterest] else []) ++
    (if a.underminesCommunityLaw then [.communityLaw] else []) ++
    (if a.underminesExternalPolicy then [.externalPolicy] else [])

/-- Art. 5(1): the conditions of Art. 4(2) are met, so the opening is authorised. -/
def mayAuthoriseOpening (assessed : Date) (a : Assessment) : Bool :=
  (openingRefusals assessed a).isEmpty

/-- Art. 4(2): a Community mandate envisaged within 24 months excludes authorisation, whatever
the ties of the Member State. -/
theorem mandate_excludes_opening (d : Date) (a : Assessment)
    (h : mandateWithin24Months d a = true) : mayAuthoriseOpening d a = false := by
  simp [mayAuthoriseOpening, openingRefusals, h]

/-- Art. 4(2)(a): without any tie with the third country, opening is never authorised. -/
theorem no_ties_no_opening (d : Date) (a : Assessment) (h : a.ties = []) :
    mayAuthoriseOpening d a = false := by
  unfold mayAuthoriseOpening openingRefusals
  split <;> simp [h]

/-- Art. 5(2): the clause the agreement must contain. -/
inductive Clause where
  /-- Art. 5(2)(a): full or partial denunciation on a later Community agreement. -/
  | denunciation
  /-- Art. 5(2)(b): direct replacement by the provisions of a later Community agreement. -/
  | directReplacement
  deriving DecidableEq, Repr

/-- Art. 5(2): the agreement contains one of the two clauses. -/
def hasRequiredClause (c : Option Clause) : Bool := c.isSome

/-! ## Time limits (Arts. 5, 6, 8 and 9), counted under Regulation 1182/71 -/

/-- Arts. 5(1), 6(1), 8(3), 9(1): the last day for the decision authorising, or the opinion
refusing, given the notification received on `received` (90 days). -/
def firstResponseDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.days 90)

/-- Arts. 6(2), 9(2): the last day for the Member State to request discussions, 30 days from
receipt of the opinion. -/
def discussionRequestDeadline (hol : List Date) (opinionReceived : Date) : Date :=
  periodEndDate hol opinionReceived (.days 30)

/-- Arts. 6(3), 9(3): without a request for discussions, the reasoned decision is due within
130 days of receipt of the notification. -/
def decisionDeadlineNoDiscussions (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.days 130)

/-- Arts. 6(4), 9(4): after discussions, the reasoned decision is due within 30 days of their
closure. -/
def decisionDeadlineAfterDiscussions (hol : List Date) (closed : Date) : Date :=
  periodEndDate hol closed (.days 30)

/-- Art. 9(5): the decision on conclusion is notified to the European Parliament and the
Council within 30 days. -/
def notifyInstitutionsDeadline (hol : List Date) (decided : Date) : Date :=
  periodEndDate hol decided (.days 30)

/-- Arts. 6 and 9: the deadline for the reasoned decision after a negative opinion, given the
date the notification was received, the date the opinion was received, the date of any request
for discussions and the date of their closure. `none` while discussions are pending. A late
request counts as no request (Arts. 6(3), 9(3)). -/
def refusalDecisionDeadline (hol : List Date) (received opinionReceived : Date)
    (request closed : Option Date) : Option Date :=
  match request with
  | some r =>
    if r ≤ discussionRequestDeadline hol opinionReceived then
      closed.map (decisionDeadlineAfterDiscussions hol)
    else some (decisionDeadlineNoDiscussions hol received)
  | none => some (decisionDeadlineNoDiscussions hol received)

/-- Arts. 6(3), 9(3): the 130-day limit never ends before the 90-day limit. -/
theorem firstResponse_le_noDiscussions (hol : List Date) (received : Date) :
    firstResponseDeadline hol received ≤ decisionDeadlineNoDiscussions hol received := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  have := nextWorkingDay_mono hol (show received.toDays + 90 ≤ received.toDays + 130 by omega)
  simp
  omega

/-- Arts. 5(1), 6(1): the 90 days run for at least 90 days from receipt. -/
theorem firstResponse_at_least_90 (hol : List Date) (received : Date) :
    received.toDays + 90 ≤ (firstResponseDeadline hol received).toDays := by
  unfold firstResponseDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact days_le_periodEnd hol received 90

/-! ## Commission participation (Art. 7) -/

/-- Art. 7: the Commission must be kept informed of progress and results when it does not take
part as an observer. -/
def mustBeKeptInformed (observer : Bool) : Bool := !observer

/-! ## Authorisation to conclude (Arts. 8 and 9) -/

/-- Art. 8(2): the facts assessed on the negotiated agreement. -/
structure NegotiatedAgreement where
  /-- Art. 8(1): the outcome was notified and the text transmitted to the Commission. -/
  notifiedWithText : Bool := true
  /-- Art. 8(2)(a), Art. 4(2)(b): Community law rendered ineffective or its system undermined. -/
  underminesCommunityLaw : Bool := false
  /-- Art. 8(2)(b): new and exceptional circumstances relating to Art. 4(2)(c) exist. -/
  newExceptionalCircumstances : Bool := false
  /-- Art. 8(2)(b), Art. 4(2)(c): the external relations policy undermined. -/
  underminesExternalPolicy : Bool := false
  /-- Art. 8(2)(c), Art. 5(2): the clause the agreement contains, if any. -/
  clause : Option Clause := some .denunciation
  deriving DecidableEq, Repr

/-- Art. 9(1): the reasons for refusing to authorise conclusion. -/
inductive ConclusionRefusal where
  /-- Art. 8(2)(a). -/
  | communityLaw
  /-- Art. 8(2)(b). -/
  | externalPolicy
  /-- Art. 8(2)(c). -/
  | missingClause
  deriving DecidableEq, Repr

/-- Art. 8(2): the reasons found. Art. 4(2)(c) is re-examined only for new and exceptional
circumstances; the specific interest and the Community mandate are not re-examined. -/
def conclusionRefusals (n : NegotiatedAgreement) : List ConclusionRefusal :=
  (if n.underminesCommunityLaw then [.communityLaw] else []) ++
  (if n.newExceptionalCircumstances && n.underminesExternalPolicy then [.externalPolicy]
    else []) ++
  (if hasRequiredClause n.clause then [] else [.missingClause])

/-- Art. 8(3): the conditions of Art. 8(2) are fulfilled. -/
def mayAuthoriseConclusion (n : NegotiatedAgreement) : Bool := (conclusionRefusals n).isEmpty

/-- Art. 8(1): the Member State may sign once it has notified the outcome with the text. -/
def maySign (n : NegotiatedAgreement) : Bool := n.notifiedWithText

/-- Art. 8(2)(c), Art. 5(2): an agreement without the clause is never authorised. -/
theorem no_clause_no_conclusion (n : NegotiatedAgreement) (h : n.clause = none) :
    mayAuthoriseConclusion n = false := by
  simp [mayAuthoriseConclusion, conclusionRefusals, hasRequiredClause, h]

/-- Art. 8(2)(b): without new and exceptional circumstances the external policy condition is
not re-examined. -/
theorem external_policy_settled (n : NegotiatedAgreement)
    (h : n.newExceptionalCircumstances = false) :
    mayAuthoriseConclusion n = mayAuthoriseConclusion { n with underminesExternalPolicy := false }
    := by
  simp [mayAuthoriseConclusion, conclusionRefusals, h]

/-- The two stages of the procedure. -/
inductive Stage where
  /-- Opening of formal negotiations (Arts. 4 to 6). -/
  | opening
  /-- Conclusion of the negotiated agreement (Arts. 8 and 9). -/
  | conclusion
  deriving DecidableEq, Repr

/-- Addressees of a negative opinion. -/
inductive Addressee where
  /-- The Member State concerned. -/
  | memberState
  /-- The European Parliament. -/
  | parliament
  /-- The Council. -/
  | council
  deriving DecidableEq, Repr

/-- Arts. 6(1), 9(1): to whom the Commission gives its negative opinion. -/
def opinionAddressees : Stage → List Addressee
  | .opening => [.memberState]
  | .conclusion => [.memberState, .parliament, .council]

/-- Art. 9(5): the decision must be notified to the European Parliament and the Council. -/
def decisionNotifiedToInstitutions : Stage → Bool
  | .opening => false
  | .conclusion => true

/-! ## Information (Arts. 10 and 11) -/

/-- Arts. 10, 11: the Commission forwards a notification or its documents to the other Member
States unless marked confidential without permission to share. -/
def forwardedToMemberStates (confidential shareable : Bool) : Bool := !confidential || shareable

/-! ## Transitional provisions (Art. 12, as corrected) -/

/-- Art. 12: the state of a negotiation on 20 August 2009. -/
inductive StatusAtEntry where
  /-- No negotiation had started. -/
  | notStarted
  /-- Art. 12(1): negotiations had started. -/
  | negotiating
  /-- Art. 12(2): negotiations were completed, the agreement not yet concluded. -/
  | completedNotConcluded
  deriving DecidableEq, Repr

/-- Art. 12: paragraph `para` of Article `art` applies (`para = 0` stands for an article with
unnumbered paragraphs). -/
def provisionApplies : StatusAtEntry → Nat → Nat → Bool
  | .notStarted, art, _ => 3 ≤ art && art ≤ 11
  | .negotiating, art, _ => 3 ≤ art && art ≤ 11
  | .completedNotConcluded, art, para => art == 3 || (art == 8 && (para == 2 || para == 3)) ||
      art == 9

/-- Art. 12(2): for negotiations already completed, there is no new assessment under Art. 4
and no notification under Art. 8(1). -/
theorem completed_skips_assessment :
    provisionApplies .completedNotConcluded 4 2 = false ∧
      provisionApplies .completedNotConcluded 8 1 = false := by decide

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
  | .directReplacement =>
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
  | .directReplacement => .replaced

/-- Art. 5(2): only the replacement clause works without a further act. -/
theorem clauses_differ : clauseEffect .denunciation ≠ clauseEffect .directReplacement := by decide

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

end EuLaw.CivilJustice.ThirdCountryAgreementsCivil
