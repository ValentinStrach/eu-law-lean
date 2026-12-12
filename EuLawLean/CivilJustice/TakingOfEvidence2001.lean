import EuLawLean.CivilJustice.TakingOfEvidence

/-!
# Council Regulation (EC) No 1206/2001: historical taking of evidence

ELI <https://eur-lex.europa.eu/eli/reg/2001/1206/oj>. The last consolidated text is
02001R1206-20081204, <https://eur-lex.europa.eu/eli/reg/2001/1206/2008-12-04/eng>.
This model covers the original scope, transmission and application dates (Arts. 1, 6 and 24),
and parts of the direct-taking procedure (Art. 17). It does not model the general execution,
costs, or all the details of forms and national procedure. The two Art. 1 routes are those
chosen under the Regulation. They are not exclusive methods of obtaining civil evidence
(C-332/11, ProRail, para. 42, <https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62011CJ0332>).

The recast <https://eur-lex.europa.eu/eli/reg/2020/1783/2020-12-02/eng>, Art. 34(1),
repealed the old rules on 1 July 2022 except Art. 6. Recast Arts. 25 and 35(3) and Art. 2
of <https://eur-lex.europa.eu/eli/reg_impl/2022/422/oj> put the new transmission rule into
application on 1 May 2025. The recast module supplies these dates. The general timeline is
separate from the preservation of the old procedure for qualifying UK cases by Art. 68(b)
of the Withdrawal Agreement, consolidated 02020W/TXT-20260203,
<https://eur-lex.europa.eu/eli/treaty/withd_2020/2026-02-03/eng>. Its Art. 6(1) refers to
the Union law applicable on the last day of transition for these purposes.

Article 1 membership is a fact at the time of the request. Callers supply the Member States
at that time, including the UK while it was treated as a Member State under Art. 127(6) of the
Withdrawal Agreement. For the Art. 126 cut-off, receipt dates are expressed in Brussels time.
National competence, legal characterisation and the availability and speed of transmission
methods are factual inputs.
-/

namespace EuLaw.CivilJustice.TakingOfEvidence2001

open EuLaw.Time
open BrusselsIa (Country)

/-- Art. 24(2) and recast Art. 34(1): when the old provision applied on the general EU timeline,
    using the published implementing act for recast Art. 35(3). -/
def generallyApplies (p : TakingOfEvidence.Reg1206Provision) (onDate : Date) : Bool :=
  TakingOfEvidence.reg1206Applies TakingOfEvidence.implementingActInForce p onDate

/-- Art. 24(2) and recast Arts. 34(1) and 35(3): on every day from the old general application
    date, either the old transmission rule or the recast rule applies on the general EU timeline. -/
theorem transmission_handover (d : Date) (h : TakingOfEvidence.reg1206Application ≤ d) :
    generallyApplies .art6 d =
      !TakingOfEvidence.provisionApplies TakingOfEvidence.implementingActInForce .art7 d :=
  TakingOfEvidence.transmission_regime_exclusive _ d h

/-- Art. 1(1)(a) and (b): the court requests another court to take evidence or requests to take
    evidence directly in the other State. -/
inductive Route where
  | viaCourt (requestedCourtCompetent : Bool)
  | direct
  deriving DecidableEq, Repr

/-- Art. 1: the national-law and procedural facts of a request for evidence. -/
structure CourtRequest where
  requestingState : Country
  requestedState : Country
  civilOrCommercial : Bool
  requestedByCourtUnderItsOwnLaw : Bool
  use : TakingOfEvidence.Use
  route : Route
  deriving DecidableEq, Repr

/-- Art. 1(3), with Withdrawal Agreement Art. 127(6): membership at the relevant time among
    the current Member States or the UK. Denmark did not participate. -/
private def participating (membersAtRequest : List Country) (c : Country) : Bool :=
  (c.isMS || c == .UK) && c != .DK && membersAtRequest.contains c

/-- Art. 1(1) to (3): a cross-border request involving two participating States for evidence in
    commenced or contemplated judicial proceedings. Membership at the time is an external fact. -/
def CourtRequest.inScope (r : CourtRequest) (membersAtRequest : List Country) : Bool :=
  r.civilOrCommercial && r.requestedByCourtUnderItsOwnLaw &&
    participating membersAtRequest r.requestingState && participating membersAtRequest r.requestedState &&
    r.requestingState != r.requestedState &&
    r.use != .notForJudicialProceedings &&
    (match r.route with | .viaCourt competent => competent | .direct => true)

/-- Art. 6: an available transmission method and its expected time to transmit, measured in the
    same unit for all alternatives. The requested State indicates which methods it accepts. -/
structure Means where
  name : String
  possible : Bool
  indicatedAccepted : Bool
  appropriate : Bool
  transmissionTime : Nat
  deriving DecidableEq, Repr

/-- Art. 6: suitability of a method before comparing its speed against other methods. -/
def Means.eligible (m : Means) : Bool := m.possible && m.indicatedAccepted && m.appropriate

/-- Art. 6: the chosen method must be among the swiftest possible, accepted and appropriate
    methods. The document actually received must accurately reproduce the forwarded content,
    and all information must be legible. The list supplies all candidate methods. -/
def transmissionComplies (available : List Means) (chosen : Means)
    (accuratelyReproduced allInformationLegible : Bool) : Bool :=
  available.contains chosen && chosen.eligible && accuratelyReproduced && allInformationLegible &&
    available.all (fun m => !m.eligible || decide (chosen.transmissionTime ≤ m.transmissionTime))

/-- Art. 6: a speed advantage cannot cure an illegible received document. -/
theorem illegible_transmission (available : List Means) (chosen : Means) (accurate : Bool) :
    transmissionComplies available chosen accurate false = false := by
  simp [transmissionComplies]

/-- Art. 6: a compliant transmission is at least as fast as every eligible listed alternative. -/
theorem compliant_is_swiftest (available : List Means) (chosen alternative : Means)
    (accurate legible : Bool) (hc : transmissionComplies available chosen accurate legible = true)
    (ha : alternative ∈ available) (he : alternative.eligible = true) :
    chosen.transmissionTime ≤ alternative.transmissionTime := by
  have hall := (Bool.and_eq_true_iff.mp hc).2
  have h := List.all_eq_true.mp hall alternative ha
  simpa [he] using h

/-- Art. 17(1) and Withdrawal Agreement Art. 68(b)(i) to (iii): receiving authorities in the
    requested State. Point (iii) includes either the designated central body or another designated
    competent authority for direct taking. Several of these roles can belong to the same body. -/
inductive Recipient where
  | requestedCourt
  | requestedStateCentralBody
  | designatedDirectTakingCentralBody
  | designatedDirectTakingAuthority
  | other
  deriving DecidableEq, Repr

/-- Art. 17(1): the requesting court uses form I and submits it to the designated central body
    or competent authority of the State where the evidence is to be taken. -/
def directRequestProperlySubmitted (recipient : Recipient) (formI : Bool) : Bool :=
  formI && (recipient == .designatedDirectTakingCentralBody ||
    recipient == .designatedDirectTakingAuthority)

/-- Art. 17(2): voluntary performance without coercive measures, and notice of voluntariness to
    any person who is to be heard. -/
def directTakingVoluntary (voluntary coercionNeeded hearingPerson informed : Bool) : Bool :=
  voluntary && !coercionNeeded && (!hearingPerson || informed)

/-- Art. 17(5)(a) to (c): the only permissible grounds for refusal of direct taking. The
    existence of a ground permits the requested authority to refuse. -/
def directRefusalPermitted (withinScope containsArt4Information contraryToFundamentalLaw : Bool) :
    Bool :=
  !withinScope || !containsArt4Information || contraryToFundamentalLaw

/-- Withdrawal Agreement Arts. 68(b) and 126: the first Brussels calendar day outside transition. -/
def firstPostTransitionDay : Date := ⟨2021, 1, 1⟩

/-- Withdrawal Agreement Art. 68(b): the request can pass through several authorities. Only
    receipt by one of the enumerated recipients counts. -/
structure Receipt where
  recipient : Recipient
  brusselsDate : Date
  deriving DecidableEq, Repr

/-- Withdrawal Agreement Arts. 68(b) and 126 and Art. 24(2) of Regulation 1206/2001: a receipt
    under the old evidence procedure before the transition period ended. -/
def Receipt.qualifies (r : Receipt) : Bool :=
  r.recipient != .other && decide (TakingOfEvidence.reg1206Application ≤ r.brusselsDate) &&
    decide (r.brusselsDate < firstPostTransitionDay)

/-- Withdrawal Agreement Art. 68, opening words: the UK, or a participating Member State in a
    situation involving the UK. The UK connection can arise independently of the two courts. -/
def withdrawalForum (forum : Country) (r : CourtRequest) (otherUKConnection : Bool) : Bool :=
  forum == .UK || (TakingOfEvidence.bound forum &&
    (r.requestingState == .UK || r.requestedState == .UK || otherUKConnection))

/-- Withdrawal Agreement Art. 68(b): facts specific to the original request, including every
    known receipt. The forum and the date of the current procedural step are considered separately. -/
structure WithdrawalCase where
  request : CourtRequest
  membersAtRequest : List Country
  otherUKConnection : Bool := false
  receipts : List Receipt
  deriving DecidableEq, Repr

/-- Withdrawal Agreement Art. 68(b): continued application of the old regulation to the
    particular request after the transition. A later execution does not extinguish timely receipt
    by a qualifying authority. Dispatch alone does not count. -/
def WithdrawalCase.continues (c : WithdrawalCase) (onDate : Date) (forum : Country) : Bool :=
  decide (firstPostTransitionDay ≤ onDate) && withdrawalForum forum c.request c.otherUKConnection &&
    c.request.inScope c.membersAtRequest && c.receipts.any Receipt.qualifies

/-- Withdrawal Agreement Art. 68(b): in a qualifying historical case, the same old Art. 6 rule
    still governs transmission of a later communication under that request. -/
def WithdrawalCase.savedTransmissionComplies (c : WithdrawalCase) (onDate : Date) (forum : Country)
    (available : List Means) (chosen : Means) (accurate legible : Bool) : Bool :=
  c.continues onDate forum && transmissionComplies available chosen accurate legible

/-- Withdrawal Agreement Art. 68(b): once transition has ended, continuation is determined by the
    original request, receipt and territorial connection. There is no separate execution cut-off. -/
theorem continuation_independent_of_later_date (c : WithdrawalCase) (forum : Country)
    (d e : Date) (hd : firstPostTransitionDay ≤ d) (he : firstPostTransitionDay ≤ e) :
    c.continues d forum = c.continues e forum := by
  simp [WithdrawalCase.continues, hd, he]

end EuLaw.CivilJustice.TakingOfEvidence2001
