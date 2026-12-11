import EuLawLean.Sanctions.EuropeAsia

/-!
# Regulation (EC) No 765/2006 (Belarus): ISDS shield and information duties

Complements `EuLaw.Sanctions.Belarus` (in `EuropeAsia.lean`) with the provisions left out
there. Source: <https://eur-lex.europa.eu/eli/reg/2006/765/oj>, consolidated version
02006R0765-20261015 (after Implementing Regulation (EU) 2026/2313), retrieved from CELLAR on
11 December 2026. No later amending act was found.

* Art. 8d(2a): no recognition, effect or enforcement in a Member State of an injunction,
  order, relief or judgment of a court outside the Member States, or of an arbitral or
  administrative decision issued in proceedings outside the Member States under or derived from
  investor-State dispute settlement (ISDS) against a Member State, which could lead to the
  satisfaction of claims connected with the measures, if invoked by a person under
  Art. 8d(1)(a) to (d) or by a person owning or controlling one.
* Art. 8d(2b): the same for requests for assistance in an investigation or other proceedings,
  and for punishments or penalties based on such a decision.
* Art. 8l: Member States take appropriate measures to recover, before their own courts, damages
  including legal costs caused by ISDS proceedings connected with the measures, from persons
  under Art. 8d(1)(a) to (d) that initiated, intervened in or took part in the proceedings, or
  seek to enforce an award, and from their owners or controllers; the Union may recover under the
  same conditions. Art. 8k (forum necessitatis) also applies to Art. 8l claims.
* Art. 8m: Member States raise any available objection to recognition and enforcement of ISDS
  awards rendered against them in connection with the measures.
* Art. 8ca: the Network Manager of the single European sky rejects flight plans indicating
  activities over the Union or Belarus that would breach the Regulation, so that the pilot may
  not fly, and reports regularly on Art. 8b to the Commission and the Member States.
* Art. 1fc: competent authorities exchange information without delay on authorisations granted
  or denied under Arts. 1e, 1f and 1fa (and on requests, in case of suspected forum shopping),
  via the Art. 23(6) system of Regulation (EU) 2021/821; purpose limitation; classified
  information not downgraded without the originator's prior written consent (1fc(2)); prior
  consultation before granting an authorisation essentially identical to a still valid denial of
  another Member State, and information with reasons if granted (1fc(3)); information within two
  weeks of authorisations for maritime safety under Arts. 1e(4)(d), 1f(4)(d) or 1fd(4)
  (1fc(3a)); exchanges with partner countries on reciprocity (1fc(4)).
* Art. 7(2a): the Commission may exchange with authorities of an Annex Vba country, after
  consulting the Member States and on reciprocity, information on third-country trade,
  transactions and operators to prevent circumvention, if relevant and necessary; personal data
  only under Chapter V of Regulation (EU) 2018/1725; information on an operator established in a
  Member State only with the agreement of that Member State's competent authorities.

Assumptions: "without delay" is not given a number of days (`exchangeDue` is the day of the
decision, the latest compliant day being an input); whether a decision "could lead to the
satisfaction" of claims, relevance and necessity, and "sufficient connection" are inputs.
Art. 1fc(3a) cites Art. 1fd(4), which the consolidated Art. 1fd no longer contains (it has
paragraphs 1 to 3); the reference is kept as written.
-/

namespace EuLaw.Sanctions.Belarus2

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Skeleton

/-! ## Art. 8d(2a), (2b): non-recognition of third-country and ISDS decisions -/

/-- The forum that issued a decision. -/
inductive Forum where
  /-- A court of a Member State. -/
  | memberStateCourt
  /-- A court outside the Member States. -/
  | thirdCountryCourt
  /-- An arbitral or administrative decision in proceedings outside the Member States under or
      derived from ISDS against a Member State. -/
  | isdsOutsideUnion
  /-- Arbitration or administrative proceedings held in a Member State. -/
  | proceedingsInMemberState
  deriving DecidableEq, Repr

/-- What is sought in the Member State. -/
inductive Relief where
  /-- (2a) recognition, effect or enforcement of an injunction, order, relief, judgment or
      award. -/
  | enforcement
  /-- (2b) a request for assistance during an investigation or other proceedings. -/
  | assistance
  /-- (2b) a punishment or other penalty based on such a decision. -/
  | penalty
  deriving DecidableEq, Repr

/-- The person invoking the decision. -/
structure Invoker where
  /-- Art. 8d(1), points (a) to (d) (listed persons, sectoral targets, any Belarusian person,
      persons acting for them), as a `Claimant`. Point (e) suppliers are not covered by
      (2a), (2b). -/
  claimant : Claimant
  /-- Owns or controls a person under points (a) to (d). -/
  ownerOfBarred : Bool := false

/-- Points (a) to (d) of Art. 8d(1) (without (e)). -/
def Invoker.covered (i : Invoker) : Bool :=
  i.ownerOfBarred ||
    claimBarred { targetCountryPersons := true, sectoralTargets := true }
      { i.claimant with prohibitedSupplier := false }

/-- Art. 8d(2a), (2b): recognition is refused. For enforcement (2a) the decision must be one
    that could lead to the satisfaction of claims connected with the measures; for assistance
    or penalties (2b) it must be connected with the measures. Decisions of Member State courts
    and proceedings in the Member States are outside both paragraphs. -/
def recognitionRefused (f : Forum) (r : Relief) (i : Invoker)
    (connectedWithMeasures : Bool) : Bool :=
  (f == .thirdCountryCourt || f == .isdsOutsideUnion) && connectedWithMeasures && i.covered
    && (r == .enforcement || r == .assistance || r == .penalty)

/-- A Member State court judgment is never caught by Art. 8d(2a), (2b). -/
theorem member_state_judgment_unaffected (r : Relief) (i : Invoker) (c : Bool) :
    recognitionRefused .memberStateCourt r i c = false := by
  simp [recognitionRefused]

/-- An ISDS award invoked by any Belarusian company is refused recognition. -/
theorem isds_award_refused (r : Relief) :
    recognitionRefused .isdsOutsideUnion r ⟨{ targetCountryPerson := true }, false⟩ true = true := by
  cases r <;> rfl

/-- A third-country supplier under point (e) alone is not covered by (2a), (2b). -/
theorem supplier_not_covered :
    recognitionRefused .thirdCountryCourt .enforcement ⟨{ prohibitedSupplier := true }, false⟩ true
      = false := rfl

/-- The owner of a listed company is covered even if not Belarusian. -/
theorem owner_covered :
    recognitionRefused .isdsOutsideUnion .penalty ⟨{}, true⟩ true = true := rfl

/-! ## Art. 8l: recovery of ISDS damages; Art. 8m: objections -/

/-- Involvement of a person in ISDS proceedings, for Art. 8l. -/
structure IsdsRole where
  initiated : Bool := false
  intervened : Bool := false
  participated : Bool := false
  seeksEnforcement : Bool := false

def IsdsRole.any (x : IsdsRole) : Bool :=
  x.initiated || x.intervened || x.participated || x.seeksEnforcement

/-- Who may recover under Art. 8l. -/
inductive Creditor where
  | memberState
  /-- "Where applicable, the Union shall be entitled to recover ... under the same
      conditions." -/
  | union
  deriving DecidableEq, Repr

/-- Art. 8l: a Member State, or the Union, may recover damages (including legal costs) caused by
    ISDS proceedings connected with the measures from a person under Art. 8d(1)(a) to (d) with a
    role in them, or from its owner or controller (`Invoker.ownerOfBarred`). The court must have
    jurisdiction under other rules or Art. 8k. -/
def recoveryAvailable (_ : Creditor) (defendant : Invoker) (role : IsdsRole)
    (connectedWithMeasures otherJurisdiction sufficientConnection : Bool) : Bool :=
  connectedWithMeasures && defendant.covered && (role.any || defendant.ownerOfBarred)
    && (otherJurisdiction || Belarus.forumNecessitatis otherJurisdiction sufficientConnection)

/-- A person with no role in the proceedings, and no ownership link, is not liable. -/
theorem no_role_no_recovery (c : Creditor) (i : Invoker) (h : i.ownerOfBarred = false)
    (a b d : Bool) : recoveryAvailable c i {} a b d = false := by
  simp [recoveryAvailable, h, IsdsRole.any]

/-- The Union recovers under the same conditions as a Member State. -/
theorem union_same_conditions (i : Invoker) (r : IsdsRole) (a b d : Bool) :
    recoveryAvailable .union i r a b d = recoveryAvailable .memberState i r a b d := rfl

/-- Art. 8m: a Member State against which an ISDS award connected with the measures was
    rendered must raise every available objection; the duty is breached if any available
    objection was not raised. Objections are counted. -/
def art8mComplied (available raised : Nat) : Bool := decide (available ≤ raised)

/-! ## Art. 8ca: Network Manager -/

/-- A flight plan filed with the Network Manager. -/
structure FlightPlan where
  /-- Activities over the territory of the Union or of Belarus. -/
  overUnionOrBelarus : Bool
  /-- The activity would violate the Regulation (Art. 2(2) or Art. 8b, after Art. 8b(2) and
      Art. 8c are taken into account). -/
  violation : Bool

/-- Art. 8ca(1): the Network Manager rejects the plan, so that the pilot is not permitted to
    fly. -/
def rejected (p : FlightPlan) : Bool := p.overUnionOrBelarus && p.violation

/-- A Belarusian carrier's flight into the Union without emergency or authorisation is rejected;
    with an Art. 8c authorisation it is not. -/
def planFor (belarusCarrier emergency authorised : Bool) : FlightPlan :=
  { overUnionOrBelarus := true,
    violation := !Belarus.flightLawful belarusCarrier emergency authorised }

theorem unauthorised_rejected : rejected (planFor true false false) = true := rfl
theorem authorised_accepted : rejected (planFor true false true) = false := rfl

/-- Art. 8ca(2): the reports on Art. 8b are periodic ("regularly"); the period is an input. -/
def reportDue (lastReport : Date) (periodDays : Nat) : Date := lastReport.addDays periodDays

/-! ## Art. 1fc: export-control information exchange -/

/-- Art. 1fc(1): what must be exchanged without delay. -/
inductive ExchangeItem where
  | authorisationGranted
  | authorisationDenied
  /-- A request received, in case of suspected forum shopping or other appropriate cases. -/
  | request
  /-- Enforcement: infringements, penalties, best practices (1fc(1), second subparagraph). -/
  | enforcement
  deriving DecidableEq, Repr

/-- Art. 1fc(1): requests are exchanged only in case of suspected forum shopping or other
    appropriate cases; decisions and enforcement information always. -/
def mustExchange (x : ExchangeItem) (forumShoppingOrAppropriate : Bool) : Bool :=
  match x with
  | .request => forumShoppingOrAppropriate
  | _ => true

/-- Art. 1fc(2): use of information only for the purpose for which it was requested, and no
    downgrading of classified information without the originator's prior written consent. -/
def useLawful (samePurpose classified downgraded writtenConsent : Bool) : Bool :=
  samePurpose && (!(classified && downgraded) || writtenConsent)

/-- A request for an authorisation under Arts. 1e, 1f or 1fa, for Art. 1fc(3). -/
structure DeniedTwin where
  /-- Essentially identical to a transaction denied by another Member State. -/
  essentiallyIdentical : Bool
  /-- That denial is still valid. -/
  denialValid : Bool
  /-- The denying Member State(s) were consulted before the grant. -/
  consulted : Bool
  /-- After granting, the others and the Commission were informed with reasons. -/
  informedWithReasons : Bool

/-- Art. 1fc(3): granting is lawful only after consultation, and then with reasoned
    information, where an essentially identical denial is still valid. -/
def grantLawful (d : DeniedTwin) : Bool :=
  !(d.essentiallyIdentical && d.denialValid) || (d.consulted && d.informedWithReasons)

/-- Art. 1fc(3): an expired denial imposes nothing. -/
theorem expired_denial_free (c i : Bool) : grantLawful ⟨true, false, c, i⟩ = true := by
  simp [grantLawful]

/-- Art. 1fc(3): without consultation the grant is unlawful. -/
theorem no_consultation_unlawful (i : Bool) : grantLawful ⟨true, true, false, i⟩ = false := by
  simp [grantLawful]

/-- Art. 1fc(3a): maritime safety authorisations (Arts. 1e(4)(d), 1f(4)(d), 1fd(4)) are notified
    within two weeks; the day number of the last day. -/
def maritimeInformDeadline (authorisedOn : Date) : Nat := authorisedOn.toDays + 14

/-- Whether information given on `informedOn` is in time. -/
def maritimeInformedInTime (authorisedOn informedOn : Date) : Bool :=
  decide (informedOn.toDays ≤ maritimeInformDeadline authorisedOn)

/-- Art. 1fc(1) "without delay": the decision day itself is always in time. -/
def exchangeDue (decidedOn : Date) : Nat := decidedOn.toDays

/-! ## Art. 7(2a): exchanges with partner countries -/

/-- A proposed exchange by the Commission with an authority of a third country. -/
structure PartnerExchange where
  /-- The country is listed in Annex Vba. -/
  annexVba : Bool
  consultedMemberStates : Bool
  reciprocity : Bool
  /-- On third-country trade, transactions or operators, to prevent circumvention, relevant and
      necessary for effective implementation. -/
  relevantNecessary : Bool
  personalData : Bool := false
  /-- Chapter V of Regulation (EU) 2018/1725 (international transfers) is complied with. -/
  chapterVComplied : Bool := false
  /-- The information relates to an operator established in a Member State. -/
  euOperator : Bool := false
  /-- Agreement of that Member State's competent authorities obtained beforehand. -/
  memberStateAgreement : Bool := false

/-- Art. 7(2a): the exchange is lawful. -/
def PartnerExchange.lawful (x : PartnerExchange) : Bool :=
  x.annexVba && x.consultedMemberStates && x.reciprocity && x.relevantNecessary
    && (!x.personalData || x.chapterVComplied) && (!x.euOperator || x.memberStateAgreement)

/-- Art. 7(2a), second subparagraph: information on a Union operator needs the Member State's
    agreement. -/
theorem eu_operator_needs_agreement (x : PartnerExchange) (h1 : x.euOperator = true)
    (h2 : x.memberStateAgreement = false) : x.lawful = false := by
  simp [PartnerExchange.lawful, h1, h2]

/-- Only Annex Vba partner countries qualify. -/
theorem only_partner_countries (x : PartnerExchange) (h : x.annexVba = false) :
    x.lawful = false := by
  simp [PartnerExchange.lawful, h]

end EuLaw.Sanctions.Belarus2
