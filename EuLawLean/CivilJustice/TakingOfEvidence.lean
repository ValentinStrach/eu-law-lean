import EuLawLean.CivilJustice.OrderForPayment
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2020/1783: taking of evidence in civil or commercial matters (recast)

Regulation (EU) 2020/1783 of the European Parliament and of the Council of 25 November 2020 on
cooperation between the courts of the Member States in the taking of evidence in civil or
commercial matters (taking of evidence) (recast) (OJ L 405, 2.12.2020, p. 1).

ELI: <http://data.europa.eu/eli/reg/2020/1783/oj>. Version used: consolidated text
02020R1783-20201202 (CELEX 32020R1783), retrieved from CELLAR on 11 December 2026. CELLAR records
no amending act. The consolidated text incorporates two corrigenda (OJ L 90050, 26.10.2023 and
OJ L 90158, 7.3.2024); every passage they correct lies in the forms of Annex I (forms A and N),
which are not modelled. The consolidated text carries no recitals, so none was read.

The Member State type is `BrusselsIa.Country`; `bound` reuses `OrderForPayment.bound`. Every period
in days is computed with Regulation 1182/71 (`Reg1182_71.periodEnd`), and the entry into force
with `OfficialJournal.entryIntoForce`. The Service of Documents Regulation 2020/1784 is not on this
branch and is not reused.

## Checked figures and rules

* Art. 1(1): civil or commercial matters in which a court of a Member State requests (a) the
  competent court of another Member State to take evidence, or (b) the taking of evidence directly
  in another Member State. Art. 1(2): no request for evidence not intended for use in judicial
  proceedings commenced or contemplated. Art. 1 has no list of excluded matters.
* Art. 2(1): "court" includes other authorities exercising judicial functions, as communicated
  under Art. 31(3); Art. 2(2): the decentralised IT system.
* Art. 3(1): requests under Art. 1(1)(a) go directly from the requesting court to the requested
  court; Art. 4(3) and Art. 19(1): requests for direct taking go to the central body or competent
  authority.
* Art. 5(1): form A, or form L, with the details in points (a) to (g); Art. 6: language of the
  requested Member State or of the place, or another accepted language.
* Art. 7(1): transmission through the decentralised IT system; Art. 7(4): swiftest, most
  appropriate alternative means where that is not possible because of a disruption of the system,
  the nature of the evidence or exceptional circumstances.
* Art. 9(1): acknowledgement of receipt (form B) within 7 days of receipt, with a note if the
  request does not comply with Arts. 6 and 7; Art. 9(2): a requested court without jurisdiction
  forwards a form A request complying with Art. 6 to the competent court and informs the
  requesting court (form C).
* Art. 10(1) and (2): form D within 30 days of receipt for an incomplete request or a deposit or
  advance; Art. 10(2): acknowledgement of the deposit (form E) within 10 days of receiving it.
* Art. 11(1) and (2): the Art. 12 time limit runs from receipt of the duly completed request, or
  from the making of the deposit or advance.
* Art. 12(1): execution within 90 days of receipt; Art. 12(3) and (4): special procedure and
  communications technology unless incompatible with national law or major practical
  difficulties, otherwise form H.
* Art. 13(1) and Art. 14(1): presence of the parties if the law of the requesting court so
  provides, and of the representatives of the requesting court where compatible with that law;
  form I (Arts. 13(4) and 14(5)). Art. 15: coercive measures as in the national case.
* Art. 16(1): a request for the examination of a person is not executed where the person invokes
  a right to refuse or a prohibition (a) under the law of the requested court or (b) under the
  law of the requesting court, specified in the request or confirmed. Art. 16(2): other refusals
  only on grounds (a) to (d): scope, judicial functions, request not completed within 30 days of
  being asked, deposit not made within 60 days of being asked. Art. 16(3): exclusive jurisdiction
  of another national court, or no right of action under national law, is not a ground.
  Art. 16(4): notification of a refusal under paragraph 2 within 60 days of receipt (form K).
* Art. 17: form J where the request cannot be executed within 90 days; Art. 18: confirmation of
  execution (form K).
* Art. 19(2): direct taking only on a voluntary basis without coercive measures; Art. 19(4): reply
  (form M) within 30 days of receipt; Art. 19(5): reminder where no information within 30 days of
  acknowledgement of receipt; request deemed accepted where no reply within 15 days of the
  acknowledgement of receipt of the reminder, save extraordinary circumstances, in which grounds
  may still be invoked until the actual taking of evidence; Art. 19(7): refusal only for (a) scope,
  (b) missing Art. 5 information, (c) contrary to fundamental principles of law.
* Art. 20(1): in direct taking of a person present in another Member State, videoconferencing or
  other distance communications technology is used where available and appropriate; Art. 20(2):
  form N.
* Art. 21: diplomatic agents or consular officers, where national law so provides, within their
  area of accreditation, at the premises of the mission or consulate save exceptional
  circumstances, without prior request, on a voluntary basis and without coercive measures,
  hearing nationals of the Member State they represent in proceedings pending in its courts.
* Art. 22(1): no reimbursement of taxes or costs; Art. 22(2): the requested court may require
  reimbursement of expert and interpreter fees and costs of Art. 12(3) and (4); Art. 22(3): a
  deposit or advance only where an expert opinion is required.
* Art. 24(2): delegation for 5 years from 22 December 2020. Art. 25(2): implementing acts by
  23 March 2022. Art. 29(1): the Regulation prevails over agreements between Member States, in
  particular the Hague Conventions of 1954 and 1970.
* Art. 34(1): Regulation 1206/2001 is repealed from the date of application, except its Art. 6,
  repealed from the date of application of Art. 7. Art. 35(1): entry into force on the twentieth
  day following publication (22 December 2020); application from 1 July 2022; Art. 35(2): Art.
  31(3) from 23 March 2022; Art. 35(3): Art. 7 from the first day of the month following the
  period of 3 years after the entry into force of the implementing acts of Art. 25.

## Assumptions

* Denmark is not bound (Protocol No 22) and Ireland is bound. The recitals were not read in this
  run; the exclusion reuses `OrderForPayment.bound` and is an assumption.
* The Art. 25 implementing act, Regulation 2022/422 (OJ L 87, 15.3.2022, p. 5),
  entered into force on 4 April 2022. Under Art. 35(3), the first day of the month following
  the three-year period is 1 May 2025. See <https://eur-lex.europa.eu/eli/reg_impl/2022/422/oj>.
* Every period runs under Regulation 1182/71, with the public holidays of the requested Member
  State, including the periods of Art. 16(2)(c) and (d), which run against the requesting court
  but are applied by the requested court. Dates are the dates of receipt by the addressee.
* Art. 9(1): the note is required when either Art. 6 or Art. 7 is not complied with.
* Art. 11(1): an incomplete request moves the time limit only once the requested court has asked
  for the missing information under Art. 10(1); a defect under Arts. 6 and 7 only once noted.
* Art. 21: "except in exceptional circumstances" is read as qualifying the premises of the mission
  or consulate; it could also qualify "without the need for a prior request".
* Art. 11: where both a completion and a deposit are pending, the Art. 12 time limit runs from the
  later of the two events; it never runs from a date before receipt.
* Art. 17 is measured against the Art. 12 time limit as moved by Art. 11.
* Art. 16(2)(c) and (d): a ground exists once the period has expired without completion or
  deposit, even if the completion or deposit arrives later.
* Art. 1(2) is read as a scope condition, so a request for evidence not intended for judicial
  proceedings falls under Art. 16(2)(a).
* Matters excluded from Brussels Ia by its Art. 1(2) (status, matrimonial property, insolvency,
  maintenance, succession, arbitration) are civil matters here; revenue, customs, administrative
  matters, acta iure imperii and social security are not.
* Art. 19(5): the reminder is valid only once the 30 days from the acknowledgement of receipt have
  run without information; a refusal after deemed acceptance counts only in extraordinary
  circumstances and before the actual taking of evidence.

No judgment of the Court of Justice is linked to the act by CELLAR, and none is cited. Pending
proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.CivilJustice.TakingOfEvidence

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)

/-! ## Application in time (Arts. 24, 25, 34 and 35) -/

/-- Art. 35(1): the Regulation was published in OJ L 405 of 2 December 2020. -/
def publication : Date := ⟨2020, 12, 2⟩

/-- Art. 35(1), first subparagraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 35(1), second subparagraph: the Regulation applies from 1 July 2022. -/
def applicationDate : Date := ⟨2022, 7, 1⟩

/-- Art. 35(2): Art. 31(3) applies from 23 March 2022. -/
def art31_3Date : Date := ⟨2022, 3, 23⟩

/-- Art. 24(2): the delegation of power runs for 5 years from 22 December 2020. -/
def delegationStart : Date := ⟨2020, 12, 22⟩

/-- Art. 24(2): end of the first 5-year period of the delegation. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 25(2): the implementing acts are to be adopted by 23 March 2022. -/
def implementingActsBy : Date := ⟨2022, 3, 23⟩

/-- Art. 35(3): Art. 7 applies from the first day of the month following the period of 3 years
    after the entry into force `implInForce` of the implementing acts of Art. 25. -/
def art7Date (implInForce : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing (implInForce.addMonths 36) 1

/-- Art. 2 of Implementing Regulation 2022/422: the twentieth day after its publication
    in OJ L 87 of 15 March 2022. This supplies the Art. 35(3) date parameter. -/
def implementingActInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2022, 3, 15⟩ (some .twentiethDay)

/-- Art. 35: the provisions with their own date of application. -/
inductive Provision where
  /-- Art. 35(3): Art. 7. -/
  | art7
  /-- Art. 35(2): Art. 31(3). -/
  | art31_3
  /-- Art. 35(1): every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 35(1) to (3): whether provision `p` applies on `d`. -/
def provisionApplies (implInForce : Date) (p : Provision) (d : Date) : Bool :=
  match p with
  | .art7 => decide (art7Date implInForce ≤ d)
  | .art31_3 => decide (art31_3Date ≤ d)
  | .other => decide (applicationDate ≤ d)

/-- Art. 24(1) and (2) of Regulation 1206/2001: entry into force and application of
    Arts. 19, 21 and 22. -/
def reg1206EntryIntoForce : Date := ⟨2001, 7, 1⟩

/-- Art. 24(2) of Regulation 1206/2001: general application. -/
def reg1206Application : Date := ⟨2004, 1, 1⟩

/-- Art. 34(1) of the recast and Art. 24(2) of Regulation 1206/2001 distinguish these groups. -/
inductive Reg1206Provision where
  /-- Art. 6 of Regulation 1206/2001 (transmission), repealed when recast Art. 7 applies. -/
  | art6
  /-- Arts. 19, 21 and 22 of Regulation 1206/2001 applied from its entry into force. -/
  | arts19_21_22
  /-- All other articles of Regulation 1206/2001. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 24(2) of Regulation 1206/2001 and Art. 34(1) of the recast: the general EU timeline.
    The separate Withdrawal Agreement saving for UK cases is in `TakingOfEvidence2001`. -/
def reg1206Applies (implInForce : Date) (p : Reg1206Provision) (d : Date) : Bool :=
  match p with
  | .art6 => decide (reg1206Application ≤ d) && decide (d < art7Date implInForce)
  | .arts19_21_22 => decide (reg1206EntryIntoForce ≤ d) && decide (d < applicationDate)
  | .other => decide (reg1206Application ≤ d) && decide (d < applicationDate)

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1 and Protocol No 22 (assumption): a Member State bound by the Regulation, every Member
    State except Denmark, as in `OrderForPayment.bound`. -/
def bound (c : Country) : Bool := OrderForPayment.bound c

/-- Art. 1(2): the use for which the evidence is sought. -/
inductive Use where
  /-- Judicial proceedings already commenced. -/
  | commenced
  /-- Judicial proceedings being contemplated. -/
  | contemplated
  /-- Evidence not intended for use in judicial proceedings. -/
  | notForJudicialProceedings
  deriving DecidableEq, Repr

/-- Art. 1(1): the two routes of the Regulation. -/
inductive Mode where
  /-- Art. 1(1)(a): request to the competent court of another Member State. -/
  | viaRequestedCourt
  /-- Art. 1(1)(b): direct taking of evidence in another Member State (Art. 19). -/
  | direct
  deriving DecidableEq, Repr

/-- Art. 1: a request for the taking of evidence. -/
structure Request where
  /-- Art. 1(1): the matter is civil or commercial. -/
  civilOrCommercial : Bool
  /-- Art. 2(1): the requesting body is a court (including the authorities communicated under
      Art. 31(3)). -/
  requestingIsCourt : Bool
  /-- Art. 1(1): the Member State of the requesting court. -/
  requestingState : Country
  /-- Art. 1(1): the other Member State where the evidence is to be taken. -/
  requestedState : Country
  /-- Art. 1(2): the use of the evidence. -/
  use : Use
  /-- Art. 1(1)(a) or (b). -/
  mode : Mode
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2) and Art. 2(1): whether the request falls within the scope of the
    Regulation. -/
def Request.inScope (r : Request) : Bool :=
  r.civilOrCommercial && r.requestingIsCourt && bound r.requestingState &&
    bound r.requestedState && r.requestingState != r.requestedState &&
    r.use != .notForJudicialProceedings

/-- Art. 1(1) (assumption): whether a subject matter classified under Brussels Ia is civil or
    commercial for this Regulation, which has no list of exclusions. -/
def civilOrCommercialOf : BrusselsIa.Matter → Bool
  | .revenueCustomsAdministrative | .actaIureImperii | .socialSecurity => false
  | _ => true

/-! ## Transmission (Arts. 3 to 8) -/

/-- Annex I: the standard forms used in the model. -/
inductive Form where
  | A | B | C | D | E | H | I | J | K | L | M | N
  deriving DecidableEq, Repr

/-- Art. 3(1), Art. 4(3) and Art. 19(1): the addressee of a request. -/
inductive Addressee where
  /-- Art. 3(1): the requested court, directly. -/
  | requestedCourt
  /-- Art. 4(3) and Art. 19(1): the central body or competent authority. -/
  | centralBodyOrAuthority
  deriving DecidableEq, Repr

/-- Art. 3(1) and Art. 19(1): to whom the request is sent. -/
def addressee : Mode → Addressee
  | .viaRequestedCourt => .requestedCourt
  | .direct => .centralBodyOrAuthority

/-- Art. 5(1), Art. 19(1) and Art. 20(2): the forms of a request; form N is added for direct taking
    by videoconference. -/
def requestForms (m : Mode) (video : Bool) : List Form :=
  match m with
  | .viaRequestedCourt => [.A]
  | .direct => if video then [.L, .N] else [.L]

/-- Art. 5(1): the content of a request. -/
structure Contents where
  /-- Art. 5(1)(a): requesting and, where appropriate, requested court. -/
  courts : Bool := true
  /-- Art. 5(1)(b): parties and representatives. -/
  parties : Bool := true
  /-- Art. 5(1)(c): nature and subject matter of the case, brief statement of the facts. -/
  natureAndFacts : Bool := true
  /-- Art. 5(1)(d): description of the taking of evidence. -/
  description : Bool := true
  /-- Art. 5(1)(e): the request is for the examination of a person. -/
  examination : Bool := false
  /-- Art. 5(1)(e): name and address of the person to be examined. -/
  person : Bool := true
  /-- Art. 5(1)(e): questions, or statement of the facts. -/
  questions : Bool := true
  /-- Art. 5(1)(f): documents or other objects to be inspected. -/
  objects : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (f): whether the request contains all the necessary information. Points
    (e) and (f) depend on whether a person is to be examined. -/
def Contents.complete (c : Contents) : Bool :=
  c.courts && c.parties && c.natureAndFacts && c.description &&
    (if c.examination then c.person && c.questions else c.objects)

/-- Art. 6: whether the language of a request is accepted: an official language of the place
    (or of the requested Member State) or another language that Member State accepts. -/
def languageAccepted {L : Type} [BEq L] (lang : L) (placeLanguages accepted : List L) : Bool :=
  placeLanguages.contains lang || accepted.contains lang

/-- Art. 7(4): why the decentralised IT system cannot be used, if at all. -/
inductive Obstacle where
  | none
  /-- Disruption of the decentralised IT system. -/
  | disruption
  /-- The nature of the evidence concerned. -/
  | natureOfEvidence
  /-- Exceptional circumstances. -/
  | exceptionalCircumstances
  deriving DecidableEq, Repr

/-- Arts. 7 and 34(1): the channel of transmission. -/
inductive Channel where
  /-- Art. 7(1) and Art. 2(2): the decentralised IT system. -/
  | decentralisedIT
  /-- Art. 7(4): the swiftest, most appropriate alternative means. -/
  | alternativeMeans
  /-- Art. 34(1): Art. 6 of Regulation 1206/2001, modelled in `TakingOfEvidence2001`. -/
  | reg1206Art6
  /-- Art. 24(2) of Regulation 1206/2001: neither transmission rule yet applies. -/
  | beforeApplication
  deriving DecidableEq, Repr

/-- Arts. 7(1), 7(4), 34(1) and 35(3): the channel for a request sent on `sent`. -/
def channel (implInForce sent : Date) (o : Obstacle) : Channel :=
  if art7Date implInForce ≤ sent then
    match o with
    | .none => .decentralisedIT
    | _ => .alternativeMeans
  else if reg1206Application ≤ sent then .reg1206Art6 else .beforeApplication

/-! ## Receipt (Arts. 9 to 11) -/

/-- Art. 9: the situation of the requested court on receipt. -/
structure Receipt where
  /-- Art. 9(2): the request was made on form A. -/
  formA : Bool := true
  /-- Art. 6: the language conditions are met. -/
  art6Compliant : Bool := true
  /-- Art. 7: the transmission conditions are met. -/
  art7Compliant : Bool := true
  /-- Art. 9(2): the court has jurisdiction to execute the request. -/
  competent : Bool := true
  deriving DecidableEq, Repr

/-- Art. 9(1): the acknowledgement (form B) carries a note when Art. 6 or Art. 7 is not met. -/
def Receipt.noteRequired (r : Receipt) : Bool := !(r.art6Compliant && r.art7Compliant)

/-- Art. 9(2): a court without jurisdiction forwards a form A request complying with Art. 6 to the
    competent court of its Member State and informs the requesting court (form C). -/
def Receipt.forward (r : Receipt) : Bool := !r.competent && r.formA && r.art6Compliant

/-- Art. 9(1): last day for the acknowledgement of receipt (form B), 7 days after receipt. -/
def ackDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 7)

/-- Art. 10(1) and (2): last day for form D (incomplete request, or deposit or advance), 30 days
    after receipt. -/
def formDDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 30)

/-- Art. 10(2): last day for acknowledging the deposit or advance (form E), 10 days after it is
    received. -/
def depositAckDeadline (hol : List Date) (depositReceived : Date) : Nat :=
  periodEnd hol depositReceived (.days 10)

/-- Art. 16(4): last day for notifying a refusal under Art. 16(2) (form K), 60 days after
    receipt. -/
def refusalNoticeDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 60)

/-- Helper for Art. 11: the later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- A request handled by the requested court (Arts. 9 to 18). -/
structure Case where
  /-- Art. 9(1): date of receipt of the request. -/
  receipt : Date
  /-- Art. 5(1): content of the request. -/
  contents : Contents := {}
  /-- Arts. 9(1) and 11(1): the requested court noted on form B that the request does not comply
      with Arts. 6 and 7. -/
  formalDefect : Bool := false
  /-- Art. 10(1): date on which the requested court asked for the missing information. -/
  completionAskedOn : Option Date := none
  /-- Art. 11(1): date of receipt of the duly completed request. -/
  completedOn : Option Date := none
  /-- Art. 22(3): the opinion of an expert is required. -/
  expertOpinion : Bool := false
  /-- Arts. 10(2) and 22(3): date on which a deposit or advance was asked for. -/
  depositAskedOn : Option Date := none
  /-- Art. 11(2): date on which the deposit or advance was made. -/
  depositMadeOn : Option Date := none
  /-- Art. 16(1): the request is for the examination of a person. -/
  examinationOfPerson : Bool := false
  /-- Art. 16(1)(a): right to refuse or prohibition under the law of the requested court. -/
  privilegeRequestedLaw : Bool := false
  /-- Art. 16(1)(b): right to refuse or prohibition under the law of the requesting court. -/
  privilegeRequestingLaw : Bool := false
  /-- Art. 16(1)(b): that right is specified in the request or confirmed by the requesting court. -/
  privilegeSpecifiedOrConfirmed : Bool := false
  /-- Art. 16(2)(a): the request falls outside the scope. -/
  outOfScope : Bool := false
  /-- Art. 16(2)(b): execution is not a judicial function in the requested Member State. -/
  notJudicialFunction : Bool := false
  /-- Art. 16(3): another court of the requested State has exclusive jurisdiction. -/
  otherCourtExclusive : Bool := false
  /-- Art. 16(3): national law would not admit the right of action. -/
  noRightOfAction : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1): the request lacks information required by Art. 5. -/
def Case.incomplete (c : Case) : Bool := !c.contents.complete

/-- Arts. 10(2) and 22(3): a deposit or advance was validly asked for (only for an expert
    opinion). -/
def Case.depositAsked (c : Case) : Option Date :=
  if c.expertOpinion then c.depositAskedOn else none

/-- Art. 11(1): the start of the Art. 12 time limit as regards completion of the request: receipt,
    or, where the court noted a defect (Art. 9(1)) or asked for the missing information
    (Art. 10(1)), receipt of the duly completed request (`none` while it is awaited). -/
def Case.completionStart (c : Case) : Option Date :=
  if c.formalDefect || (c.incomplete && c.completionAskedOn.isSome) then
    c.completedOn.map (later c.receipt)
  else some c.receipt

/-- Art. 11(1) and (2): the start of the Art. 12 time limit (`none` while a completion or a
    deposit is awaited). -/
def Case.clockStart (c : Case) : Option Date :=
  match c.depositAsked with
  | none => c.completionStart
  | some _ =>
    match c.completionStart, c.depositMadeOn with
    | some a, some b => some (later a b)
    | _, _ => none

/-- Art. 12(1) with Art. 11: last day for executing the request, 90 days from the start. -/
def Case.executionDeadline (hol : List Date) (c : Case) : Option Nat :=
  c.clockStart.map fun s => periodEnd hol s (.days 90)

/-- Art. 17: the requested court must notify a delay (form J) when it expects to execute the
    request after the Art. 12 time limit. -/
def Case.delayNoticeRequired (hol : List Date) (c : Case) (expected : Date) : Bool :=
  match c.executionDeadline hol with
  | some dl => decide (dl < expected.toDays)
  | none => false

/-! ## Execution (Arts. 12 to 15) -/

/-- Art. 12(3) and (4): a special procedure or communications technology asked for is used unless
    incompatible with national law or impossible because of major practical difficulties. -/
def requestedMeansUsed (asked incompatible majorDifficulties : Bool) : Bool :=
  asked && !incompatible && !majorDifficulties

/-- Art. 12(3) and (4): form H is sent when the special procedure or technology asked for is not
    used. -/
def formHRequired (asked incompatible majorDifficulties : Bool) : Bool :=
  asked && (incompatible || majorDifficulties)

/-- Art. 13(1) and Art. 14(1): who may be present at the taking of evidence by the requested
    court. -/
structure Presence where
  /-- Art. 13(1): the law of the requesting court provides for the presence of the parties. -/
  requestingLawProvidesParties : Bool
  /-- Art. 14(1): presence of its representatives is compatible with the law of the requesting
      court. -/
  requestingLawAllowsRepresentatives : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): the parties and their representatives have a right to be present. -/
def Presence.parties (p : Presence) : Bool := p.requestingLawProvidesParties

/-- Art. 14(1): the representatives of the requesting court have a right to be present. -/
def Presence.representatives (p : Presence) : Bool := p.requestingLawAllowsRepresentatives

/-- Art. 15: coercive measures are applied where necessary and to the extent the law of the
    requested court provides for them in a national case for the same purpose. -/
def coerciveMeasures (necessary availableInNationalCase : Bool) : Bool :=
  necessary && availableInNationalCase

/-! ## Refusal (Art. 16) -/

/-- Art. 16(1) and (2): grounds for not executing a request. -/
inductive Ground where
  /-- Art. 16(1)(a): right to refuse or prohibition under the law of the requested court. -/
  | privilegeRequestedLaw
  /-- Art. 16(1)(b): right to refuse or prohibition under the law of the requesting court. -/
  | privilegeRequestingLaw
  /-- Art. 16(2)(a): outside the scope of the Regulation. -/
  | outOfScope
  /-- Art. 16(2)(b): not within the functions of the judiciary. -/
  | notJudicialFunction
  /-- Art. 16(2)(c): request not completed within 30 days of being asked. -/
  | notCompleted
  /-- Art. 16(2)(d): deposit or advance not made within 60 days of being asked. -/
  | depositNotMade
  deriving DecidableEq, Repr

/-- Art. 16(2)(c) and (d): the period of `n` days from `askedOn` has expired by `asOf` without the
    act being done within it. -/
def overdue (hol : List Date) (askedOn doneOn : Option Date) (n : Nat) (asOf : Date) : Bool :=
  match askedOn with
  | none => false
  | some a =>
    let dl := periodEnd hol a (.days n)
    decide (dl < asOf.toDays) &&
      (match doneOn with
       | none => true
       | some d => decide (dl < d.toDays))

/-- Art. 16(1): the mandatory grounds (examination of a person only). -/
def Case.mandatoryGrounds (c : Case) : List Ground :=
  (if c.examinationOfPerson && c.privilegeRequestedLaw then [.privilegeRequestedLaw] else []) ++
  (if c.examinationOfPerson && c.privilegeRequestingLaw && c.privilegeSpecifiedOrConfirmed then
    [.privilegeRequestingLaw] else [])

/-- Art. 16(2): the exhaustive optional grounds, as of `asOf`. -/
def Case.optionalGrounds (hol : List Date) (c : Case) (asOf : Date) : List Ground :=
  (if c.outOfScope then [.outOfScope] else []) ++
  (if c.notJudicialFunction then [.notJudicialFunction] else []) ++
  (if overdue hol c.completionAskedOn c.completedOn 30 asOf then [.notCompleted] else []) ++
  (if overdue hol c.depositAsked c.depositMadeOn 60 asOf then [.depositNotMade] else [])

/-- Art. 16(1): the request shall not be executed. -/
def Case.mustNotExecute (c : Case) : Bool := !c.mandatoryGrounds.isEmpty

/-- Art. 16(2): the requested court may refuse execution as of `asOf`. -/
def Case.mayRefuse (hol : List Date) (c : Case) (asOf : Date) : Bool :=
  !(c.optionalGrounds hol asOf).isEmpty

/-- Arts. 16(4), 17 and 18: how a request ends, and the form sent. -/
inductive Outcome where
  /-- Art. 18: executed. -/
  | executed
  /-- Art. 16(4): refused under Art. 16(2). -/
  | refused
  /-- Art. 17: delayed beyond the time limit. -/
  | delayed
  deriving DecidableEq, Repr

/-- Arts. 16(4), 17 and 18: the form for each outcome. -/
def Outcome.form : Outcome → Form
  | .executed => .K
  | .refused => .K
  | .delayed => .J

/-! ## Direct taking of evidence (Arts. 19 and 20) -/

/-- Art. 19(7): the exhaustive grounds for refusing direct taking of evidence. -/
inductive DirectGround where
  /-- Art. 19(7)(a): outside the scope of the Regulation. -/
  | outOfScope
  /-- Art. 19(7)(b): the request lacks the information of Art. 5. -/
  | missingInformation
  /-- Art. 19(7)(c): contrary to fundamental principles of law of the requested Member State. -/
  | contraryToFundamentalPrinciples
  deriving DecidableEq, Repr

/-- Art. 19(4): the answer of the central body or competent authority. -/
inductive Answer where
  | accept
  | refuse
  deriving DecidableEq, Repr

/-- Art. 19: a request for direct taking of evidence. -/
structure DirectCase where
  /-- Art. 19(7)(a): the request is within scope. -/
  inScope : Bool := true
  /-- Art. 19(7)(b) and Art. 5: content of the request. -/
  contents : Contents := {}
  /-- Art. 19(7)(c): contrary to fundamental principles of law. -/
  contraryToFundamentalPrinciples : Bool := false
  /-- Art. 19(2): the taking of evidence can be carried out on a voluntary basis. -/
  voluntary : Bool := true
  /-- Art. 19(2): coercive measures would be needed. -/
  coercionNeeded : Bool := false
  /-- Art. 19(4): date of receipt of the request by the central body or authority. -/
  receivedOn : Date
  /-- Art. 19(5): date of the acknowledgement of receipt of the request. -/
  ackOn : Date
  /-- Art. 19(4): the answer and the date the requesting court received it. -/
  answer : Option (Date × Answer) := none
  /-- Art. 19(5): date the reminder was sent. -/
  reminderOn : Option Date := none
  /-- Art. 19(5): date of the acknowledgement of receipt of the reminder. -/
  reminderAckOn : Option Date := none
  /-- Art. 19(5): extraordinary circumstances prevented a timely reaction. -/
  extraordinary : Bool := false
  /-- Art. 19(5): date of the actual direct taking of evidence, if it took place. -/
  takenOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 19(7): the grounds for refusal that exist. -/
def DirectCase.grounds (d : DirectCase) : List DirectGround :=
  (if d.inScope then [] else [.outOfScope]) ++
  (if d.contents.complete then [] else [.missingInformation]) ++
  (if d.contraryToFundamentalPrinciples then [.contraryToFundamentalPrinciples] else [])

/-- Art. 19(7): a refusal is lawful only on one of the grounds listed. -/
def DirectCase.refusalLawful (d : DirectCase) : Bool := !d.grounds.isEmpty

/-- Art. 19(4): last day for informing the requesting court (form M), 30 days after receipt. -/
def DirectCase.answerDeadline (hol : List Date) (d : DirectCase) : Nat :=
  periodEnd hol d.receivedOn (.days 30)

/-- Art. 19(5): the requesting court has received an answer by `on`. -/
def DirectCase.answeredBy (d : DirectCase) (on : Date) : Bool :=
  match d.answer with
  | some (r, _) => decide (r ≤ on)
  | none => false

/-- Art. 19(5), first sentence: a reminder may be sent on `on` if no information was received
    within 30 days of the acknowledgement of receipt. -/
def DirectCase.reminderAllowed (hol : List Date) (d : DirectCase) (on : Date) : Bool :=
  decide (periodEnd hol d.ackOn (.days 30) < on.toDays) && !d.answeredBy on

/-- Art. 19(5), second sentence: the last day of the 15 days after the acknowledgement of receipt
    of a valid reminder; after it the request is deemed accepted. -/
def DirectCase.deemedDay (hol : List Date) (d : DirectCase) : Option Nat :=
  match d.reminderOn, d.reminderAckOn with
  | some s, some a => if d.reminderAllowed hol s then some (periodEnd hol a (.days 15)) else none
  | _, _ => none

/-- Art. 19(5): the 15 days after the reminder expired before day number `n`. -/
def DirectCase.deemedBefore (hol : List Date) (d : DirectCase) (n : Nat) : Bool :=
  match d.deemedDay hol with
  | some x => decide (x < n)
  | none => false

/-- Art. 19(5), third sentence: a late refusal still counts in extraordinary circumstances, until
    the actual taking of evidence. -/
def DirectCase.lateRefusalAdmitted (d : DirectCase) (r : Date) : Bool :=
  d.extraordinary &&
    (match d.takenOn with
     | none => true
     | some t => decide (r < t))

/-- Art. 19(4) and (5): the state of a request for direct taking of evidence. -/
inductive DirectStatus where
  | pending
  | accepted
  | deemedAccepted
  | refused
  deriving DecidableEq, Repr

/-- Art. 19(4) and (5): the status of the request on `on`. -/
def DirectCase.status (hol : List Date) (d : DirectCase) (on : Date) : DirectStatus :=
  let silent : DirectStatus := if d.deemedBefore hol on.toDays then .deemedAccepted else .pending
  match d.answer with
  | some (r, a) =>
    if r ≤ on then
      match a with
      | .accept => .accepted
      | .refuse =>
        if d.deemedBefore hol r.toDays && !d.lateRefusalAdmitted r then .deemedAccepted
        else .refused
    else silent
  | none => silent

/-- Art. 19(2) and (4) to (5): the direct taking of evidence may proceed on `on`. -/
def DirectCase.mayProceed (hol : List Date) (d : DirectCase) (on : Date) : Bool :=
  (d.status hol on == .accepted || d.status hol on == .deemedAccepted) &&
    d.voluntary && !d.coercionNeeded

/-- Art. 20(1): videoconferencing or other distance communications technology must be used. -/
def videoRequired (personInOtherMemberState directTaking available appropriate : Bool) : Bool :=
  personInOtherMemberState && directTaking && available && appropriate

/-! ## Diplomatic agents and consular officers (Art. 21) -/

/-- Art. 21: a hearing by a diplomatic agent or consular officer. -/
structure ConsularHearing where
  /-- National law provides for the request by its courts. -/
  nationalLawProvides : Bool
  /-- The Member State the agent or officer represents. -/
  representedState : Country
  /-- The other Member State where the agent or officer is posted. -/
  hostState : Country
  /-- Within the area in which the agent or officer is accredited. -/
  withinAccreditationArea : Bool
  /-- At the premises of the diplomatic mission or consulate. -/
  atPremises : Bool
  /-- Exceptional circumstances justify another place. -/
  exceptionalCircumstances : Bool
  /-- On a voluntary basis. -/
  voluntary : Bool
  /-- Coercive measures would be used. -/
  coercion : Bool
  /-- Nationalities of the person heard. -/
  nationalities : List Country
  /-- The State whose courts hear proceedings already pending, if any. -/
  pendingIn : Option Country
  deriving DecidableEq, Repr

/-- Art. 21: the cumulative conditions of a hearing by a diplomatic agent or consular officer. -/
def ConsularHearing.permitted (h : ConsularHearing) : Bool :=
  h.nationalLawProvides && bound h.representedState && bound h.hostState &&
    h.hostState != h.representedState && h.withinAccreditationArea &&
    (h.atPremises || h.exceptionalCircumstances) && h.voluntary && !h.coercion &&
    h.nationalities.contains h.representedState && h.pendingIn == some h.representedState

/-! ## Costs (Art. 22) -/

/-- Art. 22: the costs of executing a request, in cents. -/
structure Costs where
  /-- Art. 22(2): fees paid to experts. -/
  expertFees : Nat := 0
  /-- Art. 22(2): fees paid to interpreters. -/
  interpreterFees : Nat := 0
  /-- Art. 22(2): costs of a special procedure under Art. 12(3). -/
  specialProcedure : Nat := 0
  /-- Art. 22(2): costs of communications technology under Art. 12(4). -/
  communicationsTechnology : Nat := 0
  /-- Art. 22(1): taxes. -/
  taxes : Nat := 0
  /-- Art. 22(1): any other cost. -/
  other : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 22: total of the costs. -/
def Costs.total (c : Costs) : Nat :=
  c.expertFees + c.interpreterFees + c.specialProcedure + c.communicationsTechnology + c.taxes +
    c.other

/-- Art. 22(1) and (2): the amount whose reimbursement may be required, when the requested court
    requires it. -/
def Costs.reimbursable (required : Bool) (c : Costs) : Nat :=
  if required then
    c.expertFees + c.interpreterFees + c.specialProcedure + c.communicationsTechnology
  else 0

/-- Art. 22(3): a deposit or advance may be a condition only where an expert opinion is required. -/
def depositMayBeAsked (expertOpinion : Bool) : Bool := expertOpinion

/-- Art. 29(1): between two bound Member States the Regulation prevails, in matters it covers,
    over the Hague Conventions of 1954 and 1970 and other agreements. -/
def prevailsOverConventions (a b : Country) (covered : Bool) : Bool :=
  covered && bound a && bound b

/-! ## Theorems -/

/-- Art. 35(1): entry into force on 22 December 2020. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2020, 12, 22⟩ := by decide

/-- Art. 24(2) and Art. 35(1): the delegation starts on the day of entry into force. -/
theorem delegation_starts_at_entryIntoForce : delegationStart = entryIntoForce := by decide

/-- Art. 24(2): the first period of the delegation ends on 22 December 2025. -/
theorem delegationEnd_eq : delegationEnd = ⟨2025, 12, 22⟩ := by decide

/-- Art. 35: entry into force precedes Art. 31(3), which precedes general application. -/
theorem dates_in_order :
    entryIntoForce < art31_3Date ∧ art31_3Date < applicationDate := by decide

/-- Art. 35(3): implementing acts in force on 14 April 2022 (hypothetical date) put Art. 7 on
    1 May 2025: the period runs to 14 April 2025 and the next month starts on 1 May. -/
theorem art7Date_example : art7Date ⟨2022, 4, 14⟩ = ⟨2025, 5, 1⟩ := by decide

/-- Art. 35(3), illustration only: had the implementing acts entered into force on the Art. 25(2)
    adoption deadline of 23 March 2022, Art. 7 would apply from 1 April 2025, after the general
    date of application. -/
theorem art7Date_after_application :
    art7Date implementingActsBy = ⟨2025, 4, 1⟩ ∧ applicationDate < art7Date implementingActsBy := by
  decide

/-- Art. 34(1) and Art. 35(3): from the application of Art. 6 of Regulation 1206/2001,
    exactly one of the old and new transmission rules applies on the general EU timeline. -/
theorem transmission_regime_exclusive (implInForce d : Date) (hstart : reg1206Application ≤ d) :
    reg1206Applies implInForce .art6 d = !provisionApplies implInForce .art7 d := by
  simp only [reg1206Applies, provisionApplies, hstart, decide_true, Bool.true_and]
  show decide (d.toDays < (art7Date implInForce).toDays) =
    !decide ((art7Date implInForce).toDays ≤ d.toDays)
  by_cases h : (art7Date implInForce).toDays ≤ d.toDays
  · have : ¬ d.toDays < (art7Date implInForce).toDays := by omega
    simp [h, this]
  · have : d.toDays < (art7Date implInForce).toDays := by omega
    simp [h, this]

/-- Art. 7(1): once Art. 7 applies and nothing prevents it, the decentralised IT system is
    used. -/
theorem channel_IT (implInForce sent : Date) (h : art7Date implInForce ≤ sent) :
    channel implInForce sent .none = .decentralisedIT := by
  simp [channel, h]

/-- Art. 7(4): alternative means are used only where an obstacle exists. -/
theorem alternative_needs_obstacle (implInForce sent : Date) (o : Obstacle)
    (h : channel implInForce sent o = .alternativeMeans) : o ≠ .none := by
  intro ho
  subst ho
  simp only [channel] at h
  split at h
  · contradiction
  · split at h <;> contradiction

/-- Art. 1(2): evidence not intended for judicial proceedings is outside the scope. -/
theorem notJudicial_out (r : Request) (h : r.use = .notForJudicialProceedings) :
    r.inScope = false := by
  simp [Request.inScope, h]

/-- Art. 1(1): evidence may only be sought in another Member State. -/
theorem same_state_out (r : Request) (h : r.requestingState = r.requestedState) :
    r.inScope = false := by
  simp [Request.inScope, h]

/-- Art. 1(1) and Protocol No 22 (assumption): Denmark is neither a requesting nor a requested
    State. -/
theorem denmark_out (r : Request) (h : r.requestingState = .DK ∨ r.requestedState = .DK) :
    r.inScope = false := by
  rcases h with h | h <;> simp [Request.inScope, h, bound, OrderForPayment.bound]

/-- Art. 1(1): unlike Brussels Ia (Art. 1(2)), succession and maintenance are civil matters
    within the scope of this Regulation. -/
theorem divergence_from_brusselsIa :
    BrusselsIa.Matter.succession.inScope = false ∧ civilOrCommercialOf .succession = true ∧
    BrusselsIa.Matter.maintenance.inScope = false ∧ civilOrCommercialOf .maintenance = true := by
  decide

/-- Art. 1: non-vacuity, a request for contemplated proceedings from Germany to France is in
    scope. -/
theorem contemplated_in_scope :
    ({ civilOrCommercial := true, requestingIsCourt := true, requestingState := .DE,
       requestedState := .FR, use := .contemplated, mode := .direct } : Request).inScope = true := by
  decide

/-- Helper for Art. 11: the first date is not after the later one. -/
theorem le_later_left (a b : Date) : a ≤ later a b := by
  unfold later
  split
  · assumption
  · show a.toDays ≤ a.toDays
    exact Nat.le_refl _

/-- Helper for Art. 11: the second date is not after the later one. -/
theorem le_later_right (a b : Date) : b ≤ later a b := by
  unfold later
  split
  · show b.toDays ≤ b.toDays
    exact Nat.le_refl _
  · rename_i h
    show b.toDays ≤ a.toDays
    have : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Helper for Art. 11: the completion start is never before receipt. -/
theorem receipt_le_completionStart (c : Case) {s : Date} (h : c.completionStart = some s) :
    c.receipt ≤ s := by
  unfold Case.completionStart at h
  split at h
  · cases hc : c.completedOn with
    | none => simp [hc] at h
    | some x =>
      simp [hc] at h
      subst h
      exact le_later_left _ _
  · cases h
    show c.receipt.toDays ≤ c.receipt.toDays
    exact Nat.le_refl _

/-- Art. 11: the Art. 12 time limit never starts before receipt. -/
theorem receipt_le_clockStart (c : Case) {s : Date} (h : c.clockStart = some s) :
    c.receipt ≤ s := by
  unfold Case.clockStart at h
  split at h
  · exact receipt_le_completionStart c h
  · split at h
    · rename_i a b ha _
      cases h
      have h1 := receipt_le_completionStart c ha
      have h2 := le_later_left a b
      show c.receipt.toDays ≤ (later a b).toDays
      have h1' : c.receipt.toDays ≤ a.toDays := h1
      have h2' : a.toDays ≤ (later a b).toDays := h2
      omega
    · cases h

/-- Arts. 11 and 12(1): the time limit as moved by Art. 11 never ends before 90 days from
    receipt. -/
theorem executionDeadline_ge (hol : List Date) (c : Case) {n : Nat}
    (h : c.executionDeadline hol = some n) : periodEnd hol c.receipt (.days 90) ≤ n := by
  unfold Case.executionDeadline at h
  cases hs : c.clockStart with
  | none => simp [hs] at h
  | some s =>
    simp [hs] at h
    subst h
    exact periodEnd_days_mono (receipt_le_clockStart c hs) hol 90

/-- Art. 12(1): a compliant, complete request without deposit runs from receipt. -/
theorem executionDeadline_clean (hol : List Date) (c : Case) (h1 : c.formalDefect = false)
    (h2 : c.incomplete = false) (h3 : c.depositAsked = none) :
    c.executionDeadline hol = some (periodEnd hol c.receipt (.days 90)) := by
  simp [Case.executionDeadline, Case.clockStart, h3, Case.completionStart, h1, h2]

/-- Art. 11(1): an incomplete request about which the requested court never informed the
    requesting court does not move the time limit, which runs from receipt. -/
theorem executionDeadline_not_asked (hol : List Date) (c : Case) (h1 : c.formalDefect = false)
    (h2 : c.completionAskedOn = none) (h3 : c.depositAsked = none) :
    c.executionDeadline hol = some (periodEnd hol c.receipt (.days 90)) := by
  simp [Case.executionDeadline, Case.clockStart, h3, Case.completionStart, h1, h2]

/-- Art. 11(2) and Art. 22(3): without an expert opinion no deposit moves the time limit. -/
theorem depositAsked_needs_expert (c : Case) (h : c.expertOpinion = false) :
    c.depositAsked = none := by
  simp [Case.depositAsked, h]

/-- Helper for Arts. 9(1), 10, 12(1) and 16(4): a longer period from the same event ends no
    earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (hm : 2 ≤ m) (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have hn : 2 ≤ n := Nat.le_trans hm h
  have k := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  have hm' : (decide (m ≥ 2)) = true := decide_eq_true hm
  have hn' : (decide (n ≥ 2)) = true := decide_eq_true hn
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay, hm', hn', ↓reduceIte]
  rw [Nat.max_def, Nat.max_def]
  split <;> split <;> omega

/-- Arts. 9(1), 10, 16(4) and 12(1): from the same receipt, the deadlines of 7, 30, 60 and 90
    days are in order. -/
theorem deadlines_in_order (hol : List Date) (r : Date) :
    ackDeadline hol r ≤ formDDeadline hol r ∧ formDDeadline hol r ≤ refusalNoticeDeadline hol r ∧
    refusalNoticeDeadline hol r ≤ periodEnd hol r (.days 90) :=
  ⟨periodEnd_days_le hol r (by decide) (by decide),
   periodEnd_days_le hol r (by decide) (by decide),
   periodEnd_days_le hol r (by decide) (by decide)⟩

/-- Art. 9(1): the acknowledgement is due at least 7 days after receipt. -/
theorem ackDeadline_ge (hol : List Date) (r : Date) : r.toDays + 7 ≤ ackDeadline hol r :=
  days_le_periodEnd hol r 7

/-- Art. 16(3): exclusive jurisdiction of another national court and the absence of a right of
    action under national law are not grounds for refusal. -/
theorem art16_3_irrelevant (hol : List Date) (c : Case) (asOf : Date) (x y : Bool) :
    ({ c with otherCourtExclusive := x, noRightOfAction := y } : Case).optionalGrounds hol asOf =
      c.optionalGrounds hol asOf ∧
    ({ c with otherCourtExclusive := x, noRightOfAction := y } : Case).mandatoryGrounds =
      c.mandatoryGrounds := ⟨rfl, rfl⟩

/-- Art. 16(1)(b): a right under the law of the requesting court that was neither specified nor
    confirmed does not bar execution. -/
theorem requesting_privilege_needs_specification (c : Case) (h1 : c.privilegeRequestedLaw = false)
    (h2 : c.privilegeSpecifiedOrConfirmed = false) : c.mustNotExecute = false := by
  simp [Case.mustNotExecute, Case.mandatoryGrounds, h1, h2]

/-- Art. 16(1): the mandatory grounds concern only the examination of a person. -/
theorem mandatory_only_examination (c : Case) (h : c.examinationOfPerson = false) :
    c.mustNotExecute = false := by
  simp [Case.mustNotExecute, Case.mandatoryGrounds, h]

/-- Art. 16(2)(d) and Art. 22(3): the deposit ground presupposes an expert opinion. -/
theorem depositNotMade_needs_expert (hol : List Date) (c : Case) (asOf : Date)
    (h : Ground.depositNotMade ∈ c.optionalGrounds hol asOf) : c.expertOpinion = true := by
  cases he : c.expertOpinion
  · exfalso
    have hd := depositAsked_needs_expert c he
    have ho : overdue hol c.depositAsked c.depositMadeOn 60 asOf = false := by rw [hd]; rfl
    simp only [Case.optionalGrounds, ho] at h
    by_cases a : c.outOfScope = true <;> by_cases b : c.notJudicialFunction = true <;>
      by_cases d : overdue hol c.completionAskedOn c.completedOn 30 asOf = true <;> simp_all
  · rfl

/-- Art. 16(2)(c): no completion was asked for, so no completion ground. -/
theorem notCompleted_needs_request (hol : List Date) (c : Case) (asOf : Date)
    (h : c.completionAskedOn = none) : Ground.notCompleted ∉ c.optionalGrounds hol asOf := by
  have ho : overdue hol c.completionAskedOn c.completedOn 30 asOf = false := by rw [h]; rfl
  intro hm
  simp only [Case.optionalGrounds, ho] at hm
  by_cases a : c.outOfScope = true <;> by_cases b : c.notJudicialFunction = true <;>
    by_cases d : overdue hol c.depositAsked c.depositMadeOn 60 asOf = true <;> simp_all

/-- A counterexample case for Art. 16(2)(d) and (4): receipt on 2 March 2026, deposit asked on
    1 April 2026 (day 30, within Art. 10(2)), never made. -/
def lateDepositCase : Case :=
  { receipt := ⟨2026, 3, 2⟩, expertOpinion := true, depositAskedOn := some ⟨2026, 4, 1⟩ }

/-- Art. 16(2)(d) and (4): the deposit ground can arise only after the 60 days from receipt within
    which a refusal under Art. 16(2) must be notified (here 1 May 2026 against 1 June 2026, without
    public holidays). The text does not say how the two periods fit together. -/
theorem deposit_ground_after_notice_deadline :
    refusalNoticeDeadline [] lateDepositCase.receipt = (Date.toDays ⟨2026, 5, 1⟩) ∧
    lateDepositCase.optionalGrounds [] ⟨2026, 5, 1⟩ = [] ∧
    lateDepositCase.optionalGrounds [] ⟨2026, 6, 2⟩ = [.depositNotMade] := by
  decide

/-- Art. 12(3) and (4): when a special procedure or technology is asked for, it is used or form H
    is sent, never both. -/
theorem requestedMeans_or_formH (i m : Bool) :
    requestedMeansUsed true i m = !formHRequired true i m := by
  cases i <;> cases m <;> rfl

/-- Art. 12(3) and (4): nothing asked, no form H. -/
theorem no_formH_unasked (i m : Bool) : formHRequired false i m = false := rfl

/-- Art. 9(2): a request that is not on form A is not forwarded. -/
theorem forward_needs_formA (r : Receipt) (h : r.formA = false) : r.forward = false := by
  simp [Receipt.forward, h]

/-- Art. 9(1): a compliant request needs no note. -/
theorem no_note_if_compliant (r : Receipt) (h6 : r.art6Compliant = true)
    (h7 : r.art7Compliant = true) : r.noteRequired = false := by
  simp [Receipt.noteRequired, h6, h7]

/-- Art. 5(1)(e) and (f): for an examination the objects are irrelevant. -/
theorem examination_ignores_objects (c : Contents) (h : c.examination = true) (b : Bool) :
    ({ c with objects := b } : Contents).complete = c.complete := by
  simp [Contents.complete, h]

/-- Art. 19(7): a refusal is lawful exactly when one of the three grounds exists. -/
theorem refusalLawful_iff (d : DirectCase) :
    d.refusalLawful = true ↔
      (d.inScope = false ∨ d.contents.complete = false ∨ d.contraryToFundamentalPrinciples = true) := by
  cases h1 : d.inScope <;> cases h2 : d.contents.complete <;>
    cases h3 : d.contraryToFundamentalPrinciples <;>
    simp [DirectCase.refusalLawful, DirectCase.grounds, h1, h2, h3]

/-- Art. 19(2): direct taking that needs coercion never proceeds. -/
theorem coercion_blocks (hol : List Date) (d : DirectCase) (on : Date) (h : d.coercionNeeded = true) :
    d.mayProceed hol on = false := by
  simp [DirectCase.mayProceed, h]

/-- Art. 19(5): no deemed acceptance without a reminder. -/
theorem deemed_needs_reminder (hol : List Date) (d : DirectCase) (h : d.reminderOn = none) :
    d.deemedDay hol = none := by
  simp [DirectCase.deemedDay, h]

/-- Art. 19(5): without a reminder, silence keeps the request pending. -/
theorem silence_pending (hol : List Date) (d : DirectCase) (on : Date) (h : d.reminderOn = none)
    (ha : d.answer = none) : d.status hol on = .pending := by
  simp [DirectCase.status, ha, DirectCase.deemedBefore, deemed_needs_reminder hol d h]

/-- Art. 19(4): an acceptance received by `on` makes the request accepted. -/
theorem accepted_of_answer (hol : List Date) (d : DirectCase) (on r : Date)
    (ha : d.answer = some (r, .accept)) (hr : r ≤ on) : d.status hol on = .accepted := by
  simp [DirectCase.status, ha, hr]

/-- Art. 20(1): without available technology there is no duty to use it. -/
theorem video_needs_technology (p t a : Bool) : videoRequired p t false a = false := by
  simp [videoRequired]

/-- Art. 21: a person who is not a national of the represented State cannot be heard. -/
theorem consular_nationals_only (h : ConsularHearing)
    (hn : h.nationalities.contains h.representedState = false) : h.permitted = false := by
  unfold ConsularHearing.permitted
  rw [hn]
  simp

/-- Art. 21: proceedings that are only contemplated do not suffice (contrast Art. 1(2)). -/
theorem consular_needs_pending (h : ConsularHearing) (hp : h.pendingIn = none) :
    h.permitted = false := by
  simp [ConsularHearing.permitted, hp]

/-- Art. 22(1): without a requirement by the requested court nothing is reimbursed. -/
theorem reimbursable_not_required (c : Costs) : c.reimbursable false = 0 := rfl

/-- Art. 22(2): the reimbursable amount never exceeds the total costs. -/
theorem reimbursable_le_total (b : Bool) (c : Costs) : c.reimbursable b ≤ c.total := by
  cases b <;> simp [Costs.reimbursable, Costs.total] <;> omega

/-- Art. 22(1) and (2): taxes and other costs are never reimbursed. -/
theorem taxes_never_reimbursed (b : Bool) (c : Costs) (t o : Nat) :
    ({ c with taxes := t, other := o } : Costs).reimbursable b = c.reimbursable b := rfl

/-- Art. 22(2): the reimbursable amount grows with the expert fees. -/
theorem reimbursable_mono_expert (b : Bool) (c : Costs) {x y : Nat} (h : x ≤ y) :
    ({ c with expertFees := x } : Costs).reimbursable b ≤
      ({ c with expertFees := y } : Costs).reimbursable b := by
  cases b <;> simp [Costs.reimbursable] <;> omega

/-- Art. 29(1): the Regulation does not displace the Conventions in relations with Denmark. -/
theorem conventions_with_denmark (a : Country) (cov : Bool) :
    prevailsOverConventions a .DK cov = false := by
  simp [prevailsOverConventions, bound, OrderForPayment.bound]

end EuLaw.CivilJustice.TakingOfEvidence
