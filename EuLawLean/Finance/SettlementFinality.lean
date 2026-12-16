import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Settlement Finality Directive 98/26/EC (partial)

Directive 98/26/EC of the European Parliament and of the Council of 19 May 1998 on settlement
finality in payment and securities settlement systems, OJ L 166, 11.6.1998, p. 45,
ELI http://data.europa.eu/eli/dir/1998/26/oj.

## Version used

Consolidated version 01998L0026-20240408 (CELLAR), which incorporates M1 Directive 2009/44/EC
(linked and interoperable systems, night-time settlement, credit claims), M2 Directive
2010/78/EU (ESMA), M3 Regulation (EU) No 648/2012 (EMIR: Art. 2(c) CCP, clearing members in
Art. 2(f)), M4 Regulation (EU) No 909/2014 (CSDR: Art. 11(3)), M5 Directive (EU) 2019/879
(Art. 2(b) references to CRR and MiFID II, Art. 12a) and M6 Regulation (EU) 2024/886 (instant
payments: payment institutions and electronic money institutions in Art. 2(b)). CELLAR records
no amending act later than 2024/886, so the text as consolidated on 8 April 2024 is the text in
force on 11 December 2026. Pending proposals were not checked against their text; none is
modelled.

## Checked figures and rules

* Art. 1: scope: systems of Art. 2(a) governed by the law of a Member State, in any currency;
  their participants; collateral security for participation or for central bank operations.
* Art. 2(a): a system is a formal arrangement between three or more participants (not counting
  the system operator, a settlement agent, a CCP, a clearing house or indirect participants),
  with common rules, governed by the law of a Member State chosen by the participants among the
  Member States of their head offices, designated and notified to ESMA; a two-participant
  arrangement may be designated case by case on grounds of systemic risk; a securities system
  executing other instruments to a limited extent may be designated on grounds of systemic risk;
  an arrangement between interoperable systems is not a system.
* Art. 2(b): institutions: credit institutions, investment firms (not those excluded by
  Art. 2(1) MiFID II), public authorities and publicly guaranteed undertakings, third-country
  equivalents; payment institutions (not exempted under Arts. 32 or 33 PSD2) and electronic
  money institutions (not waived under Art. 9 EMD) only in systems executing payment transfer
  orders; each responsible for discharging the obligations from transfer orders; last
  subparagraph: Member State option for supervised securities systems with at least three
  participants of the listed categories, on grounds of systemic risk.
* Art. 2(f), (g): participants and indirect participants (known to the system operator); a
  Member State may treat an indirect participant as a participant on grounds of systemic risk.
* Art. 2(i): transfer orders are instructions by a participant (payment or securities).
  C-639/17 (17 January 2019, ruling read): a payment order by the holder of an ordinary current
  account to a credit institution is not a transfer order and is outside the Directive.
* Art. 2(j): insolvency proceedings are collective measures to wind up or reorganise a
  participant involving the suspension of, or limitations on, transfers or payments.
* Art. 2(n): the business day covers day and night-time settlements of the business cycle.
* Art. 3(1): transfer orders and netting are enforceable and binding on third parties if
  entered before the moment of opening; orders entered after it and carried out within the
  business day of the opening are protected only if the system operator proves that, when they
  became irrevocable, it was neither aware nor should have been aware of the opening.
* Art. 3(2): no rule on setting aside pre-opening transactions unwinds a netting.
* Art. 3(3), (4): the moment of entry is defined by the rules of the system, in accordance with
  national conditions; for interoperable systems each system's own rule prevails unless all the
  rules expressly provide otherwise. Art. 5: same for irrevocability; no revocation by a
  participant or a third party from the moment defined by the rules.
* Art. 4: Member State options: settlement account funds and the credit facility against
  existing collateral usable on the business day of the opening.
* Art. 6(1): the moment of opening is the moment the judicial or administrative authority handed
  down its decision; Art. 6(2), (3): immediate notification to the national authority, then to
  the ESRB, the other Member States and ESMA.
* Art. 7: no retroactive effect on rights and obligations arising before the moment of opening.
* Art. 8: the law governing the system determines the rights and obligations of an insolvent
  participant.
* Art. 9(1): collateral rights of system operators, participants and central banks unaffected
  by the insolvency of the participant, the operator of an interoperable system, a central bank
  counterparty or a third-party provider; operator-to-operator collateral in interoperable
  systems; Art. 9(2): law of the Member State of the register, account or centralised deposit
  system.
* Art. 10(2): systems designated before the national provisions implementing Directive
  2009/44/EC remain designated; orders entered before and settled after are transfer orders.
* Art. 11(1): transposition before 11 December 1999; Art. 11(3): by 18 March 2015 for the
  ESMA notification indent of Art. 2(a); Art. 12: Commission report three years after the date
  of Art. 11(1); Art. 12a: review by 28 June 2021; Art. 13: in force on the day of publication.

## Assumptions

* Moments are minutes on a single timeline (`moment`): the Directive speaks of moments, not
  days, and the rules of the system fix the clock.
* "Entered before the moment of opening" is strict: an order entered at the very moment of
  opening falls under the second subparagraph of Art. 3(1).
* "At the time that such transfer orders become irrevocable, ... neither aware, nor should have
  been aware": the system operator's proof is modelled as a moment until which it proves it
  neither was nor should have been aware; the order is protected if it became irrevocable
  strictly before that moment. Failure of proof (`none`) means no protection.
* "Carried out within the business day": the settlement moment lies in the business day, as
  defined by the system rules, during which the opening occurs.
* Payment and e-money institutions: "a system whose business consists of the execution of
  transfer orders as defined in point (i), first indent" is read as a payment system only, not a
  mixed system.
* Art. 3(3): national conditions on the moment of entry are modelled as a required milestone.
* Art. 7: a national "zero-hour" rule is modelled as a national effective moment earlier than
  the decision; for rights arising from participation, the effective moment is the opening.
* Member States are numbered (`Nat`); qualitative findings (common rules, adequacy of rules,
  systemic risk) are Boolean inputs.
-/

namespace EuLaw.Finance.SettlementFinality

open EuLaw.Time EuLaw.Institutions.OfficialJournal


/-- Art. 3(1), Art. 6(1): the moment at hour `h`, minute `m` of date `d`. -/
def moment (d : Date) (h m : Nat) : Nat := d.toDays * 1440 + h * 60 + m

/-! ## Definitions (Art. 2) -/

/-- Art. 2(b) to (f), (p): the kinds of entity that may take part in a system. -/
inductive EntityKind where
  /-- Art. 2(b) first indent: credit institution (Art. 4(1)(1) CRR). -/
  | creditInstitution
  /-- Art. 2(b) second indent: investment firm (Art. 4(1)(1) MiFID II). -/
  | investmentFirm
  /-- Art. 2(b) third indent: public authority or publicly guaranteed undertaking. -/
  | publicAuthority
  /-- Art. 2(b) fourth indent: third-country undertaking with equivalent functions. -/
  | thirdCountryEquivalent
  /-- Art. 2(b) fifth indent: payment institution (Art. 4(4) PSD2). -/
  | paymentInstitution
  /-- Art. 2(b) sixth indent: electronic money institution (Art. 2(1) EMD). -/
  | eMoneyInstitution
  /-- Art. 2(c): central counterparty. -/
  | ccp
  /-- Art. 2(d): settlement agent. -/
  | settlementAgent
  /-- Art. 2(e): clearing house. -/
  | clearingHouse
  /-- Art. 2(p): system operator. -/
  | systemOperator
  /-- Art. 2(f): clearing member of a CCP authorised under Art. 17 EMIR. -/
  | ccpClearingMember
  /-- Any other undertaking or person, e.g. an ordinary current-account holder (C-639/17). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a), (b), (i): the business of a system (payment, securities or both). -/
inductive SystemBusiness where
  /-- Art. 2(i) first indent only: payment transfer orders. -/
  | payments
  /-- Art. 2(i) second indent only: securities transfer orders. -/
  | securities
  /-- Both kinds of transfer order. -/
  | mixed
  deriving DecidableEq, Repr

/-- Art. 2(b): an entity with the facts relevant to the definition of institution. -/
structure Entity where
  /-- Art. 2(b) to (f): its kind. -/
  kind : EntityKind
  /-- Art. 2(b) second indent: an institution excluded by Art. 2(1) MiFID II. -/
  mifidExcluded : Bool := false
  /-- Art. 2(b) fifth indent: benefits from an exemption under Art. 32 or 33 PSD2. -/
  psd2Exempt : Bool := false
  /-- Art. 2(b) sixth indent: benefits from a waiver under Art. 9 EMD. -/
  emdWaiver : Bool := false
  /-- Art. 2(b): responsible for discharging the obligations arising from transfer orders. -/
  discharges : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(b) last subparagraph: the Member State option is available for a supervised system
    executing only securities transfer orders, with at least three participants of the listed
    categories, where warranted on grounds of systemic risk. -/
def institutionExtensionAvailable (supervised : Bool) (b : SystemBusiness)
    (listedParticipants : Nat) (systemicRisk : Bool) : Bool :=
  supervised && b == .securities && 3 ≤ listedParticipants && systemicRisk

/-- Art. 2(b): whether an entity participating in a system with business `b` is an institution;
    `ext` is the Member State decision under the last subparagraph of Art. 2(b). -/
def isInstitution (e : Entity) (b : SystemBusiness) (ext : Bool) : Bool :=
  e.discharges &&
    (match e.kind with
     | .creditInstitution | .publicAuthority | .thirdCountryEquivalent => true
     | .investmentFirm => !e.mifidExcluded
     | .paymentInstitution => b == .payments && !e.psd2Exempt
     | .eMoneyInstitution => b == .payments && !e.emdWaiver
     | _ => ext && b == .securities)

/-- Art. 2(f): the non-institution kinds that are participants (CCP, settlement agent, clearing
    house, system operator, clearing member of a CCP). -/
def isInfrastructureKind : EntityKind → Bool
  | .ccp | .settlementAgent | .clearingHouse | .systemOperator | .ccpClearingMember => true
  | _ => false

/-- Art. 2(g): the kinds that may be indirect participants (institution, CCP, settlement agent,
    clearing house or system operator). -/
def eligibleIndirect (e : Entity) (b : SystemBusiness) (ext : Bool) : Bool :=
  isInstitution e b ext ||
    (match e.kind with
     | .ccp | .settlementAgent | .clearingHouse | .systemOperator => true
     | _ => false)

/-- Art. 2(f), (g): an entity and its position in a system. -/
structure Member where
  /-- The entity. -/
  entity : Entity
  /-- Admitted directly under the rules of the system. -/
  direct : Bool
  /-- Art. 2(g): known to the system operator. -/
  knownToOperator : Bool := true
  /-- Art. 2(f) third subparagraph: the Member State treats this indirect participant as a
      participant on grounds of systemic risk. -/
  treatedAsParticipant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(g): an indirect participant. -/
def isIndirectParticipant (m : Member) (b : SystemBusiness) (ext : Bool) : Bool :=
  !m.direct && m.knownToOperator && eligibleIndirect m.entity b ext

/-- Art. 2(f): a participant (direct, or indirect treated as a participant). -/
def isParticipant (m : Member) (b : SystemBusiness) (ext : Bool) : Bool :=
  (m.direct && (isInstitution m.entity b ext || isInfrastructureKind m.entity.kind)) ||
    (m.treatedAsParticipant && isIndirectParticipant m b ext)

/-- Art. 2(a): a formal arrangement and the facts relevant to its designation. -/
structure Arrangement where
  /-- Art. 2(a), (i): what the system executes. -/
  business : SystemBusiness
  /-- Art. 2(a) first indent: participants counted (not the system operator, a settlement agent,
      a CCP, a clearing house or indirect participants). -/
  countedParticipants : Nat
  /-- Art. 2(a) first indent: common rules and standardised arrangements. -/
  commonRules : Bool
  /-- Art. 2(a) second indent: Member State whose law the participants chose. -/
  governingLaw : Nat
  /-- Art. 2(a) second indent: Member States of the participants' head offices. -/
  headOfficeStates : List Nat
  /-- Art. 2(a) third indent: designated by that Member State, satisfied as to its rules. -/
  designated : Bool
  /-- Art. 2(a) third indent: notified to ESMA. -/
  notifiedToESMA : Bool
  /-- Art. 2(a) second subparagraph: also executes, to a limited extent, orders on other
      financial instruments. -/
  limitedOtherInstruments : Bool := false
  /-- Art. 2(a) second and third subparagraphs: designation warranted on grounds of systemic
      risk. -/
  systemicRisk : Bool := false
  /-- Art. 2(a) last subparagraph: an arrangement between interoperable systems. -/
  betweenInteroperableSystems : Bool := false
  /-- Art. 2(b) last subparagraph: Member State decision extending the notion of institution. -/
  institutionExtension : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(a): whether an arrangement is a system within the meaning of the Directive. -/
def isSystem (a : Arrangement) : Bool :=
  !a.betweenInteroperableSystems && a.commonRules &&
    a.headOfficeStates.contains a.governingLaw && a.designated && a.notifiedToESMA &&
    (3 ≤ a.countedParticipants || (a.countedParticipants == 2 && a.systemicRisk)) &&
    (!a.limitedOtherInstruments || (a.business == .securities && a.systemicRisk))

/-- Art. 2(a) last subparagraph: an arrangement between interoperable systems is never a
    system. -/
theorem interoperable_link_not_system (a : Arrangement)
    (h : a.betweenInteroperableSystems = true) : isSystem a = false := by
  simp [isSystem, h]

/-- Art. 2(a) third subparagraph: a two-participant arrangement is a system only if designated
    on grounds of systemic risk. -/
theorem two_participants_need_systemic_risk (a : Arrangement) (h2 : a.countedParticipants = 2)
    (hr : a.systemicRisk = false) : isSystem a = false := by
  simp [isSystem, h2, hr]

/-- Art. 2(a) second indent: the chosen law must be that of a Member State where a participant
    has its head office. -/
theorem law_of_head_office (a : Arrangement)
    (h : a.headOfficeStates.contains a.governingLaw = false) : isSystem a = false := by
  unfold isSystem
  rw [h]
  simp

/-- Art. 2(a) first indent: fewer than two counted participants never make a system. -/
theorem fewer_than_two_not_system (a : Arrangement) (h : a.countedParticipants < 2) :
    isSystem a = false := by
  have h3 : ¬ 3 ≤ a.countedParticipants := by omega
  have h2 : a.countedParticipants ≠ 2 := by omega
  simp [isSystem, h3, h2]

/-- Art. 2(b) fifth indent: a payment institution is never an institution in a securities
    system. -/
theorem payment_institution_not_in_securities (e : Entity) (h : e.kind = .paymentInstitution)
    (ext : Bool) : isInstitution e .securities ext = false := by
  simp [isInstitution, h]

/-- Art. 2(b) fifth indent: an exempted payment institution (Arts. 32, 33 PSD2) is never an
    institution. -/
theorem exempt_payment_institution (e : Entity) (h : e.kind = .paymentInstitution)
    (hx : e.psd2Exempt = true) (b : SystemBusiness) (ext : Bool) :
    isInstitution e b ext = false := by
  simp [isInstitution, h, hx]

/-- Art. 2(b): an entity not responsible for discharging the obligations is not an
    institution. -/
theorem institution_discharges (e : Entity) (b : SystemBusiness) (ext : Bool)
    (h : isInstitution e b ext = true) : e.discharges = true := by
  simp [isInstitution] at h
  exact h.1

/-- Art. 2(f), (g): an entity that is neither admitted directly nor treated as a participant
    by the Member State is not a participant (C-639/17: an ordinary current-account holder). -/
theorem not_member_not_participant (m : Member) (b : SystemBusiness) (ext : Bool)
    (hd : m.direct = false) (ht : m.treatedAsParticipant = false) :
    isParticipant m b ext = false := by
  simp [isParticipant, hd, ht]

/-! ## Insolvency proceedings and moment of opening (Arts. 2(j), 6) -/

/-- Art. 2(j), Art. 6: insolvency proceedings against a participant. -/
structure Proceedings where
  /-- Art. 2(j): a collective measure. -/
  collective : Bool
  /-- Art. 2(j): to wind up or reorganise the participant. -/
  windUpOrReorganise : Bool
  /-- Art. 2(j): involves the suspension of, or limitations on, transfers or payments. -/
  limitsTransfers : Bool
  /-- The moment the request was filed. -/
  filed : Nat
  /-- Art. 6(1): the moment the judicial or administrative authority handed down its
      decision. -/
  decision : Nat
  /-- The moment the decision was published or notified. -/
  published : Nat
  deriving DecidableEq, Repr

/-- Art. 2(j): whether a measure is an insolvency proceeding. -/
def Proceedings.isInsolvency (p : Proceedings) : Bool :=
  p.collective && p.windUpOrReorganise && p.limitsTransfers

/-- Art. 6(1): the moment of opening is the moment the decision is handed down. -/
def Proceedings.opening (p : Proceedings) : Nat := p.decision

/-- Art. 6(1): the moment of opening depends neither on the filing nor on publication. -/
theorem opening_ignores_filing_and_publication (p : Proceedings) (f q : Nat) :
    ({ p with filed := f, published := q } : Proceedings).opening = p.opening := rfl

/-- Art. 6(2), (3): the recipients of the notification of the decision. -/
inductive Recipient where
  /-- Art. 6(2): the appropriate authority chosen by the Member State. -/
  | nationalAuthority
  /-- Art. 6(3): the European Systemic Risk Board. -/
  | esrb
  /-- Art. 6(3): the other Member States. -/
  | otherMemberStates
  /-- Art. 6(3): ESMA. -/
  | esma
  deriving DecidableEq, Repr

/-- Art. 6(2), (3): who notifies whom, immediately: the authority notifies the national
    authority (step 1), the Member State notifies the ESRB, other Member States and ESMA
    (step 2). -/
def notificationSteps : List (List Recipient) :=
  [[.nationalAuthority], [.esrb, .otherMemberStates, .esma]]

/-! ## Rules of the system: entry and irrevocability (Arts. 3(3), 3(4), 5) -/

/-- Art. 3(3), Art. 5: the milestones of a transfer order the rules of a system may choose. -/
inductive Milestone where
  /-- Submission to the system. -/
  | submitted
  /-- Validation (technical and risk checks passed). -/
  | validated
  /-- Settlement. -/
  | settled
  deriving DecidableEq, Repr

/-- Art. 3(3), Art. 5: the moments at which an order reached each milestone. -/
structure Timeline where
  /-- Submission. -/
  submitted : Nat
  /-- Validation. -/
  validated : Nat
  /-- Settlement ("carried out", Art. 3(1)). -/
  settled : Nat
  deriving DecidableEq, Repr

/-- Art. 3(3), Art. 5: the moment of a given milestone. -/
def Timeline.get (t : Timeline) : Milestone → Nat
  | .submitted => t.submitted
  | .validated => t.validated
  | .settled => t.settled

/-- Art. 3(3), Art. 5: the rules of the system on the moments of entry and irrevocability. -/
structure SystemRules where
  /-- Art. 3(3): moment of entry. -/
  entryAt : Milestone
  /-- Art. 5: moment of irrevocability. -/
  irrevocableAt : Milestone
  deriving DecidableEq, Repr

/-- Art. 3(3) second sentence: the rules on the moment of entry conform to the national
    condition, if any. -/
def entryRuleConforms (r : SystemRules) (national : Option Milestone) : Bool :=
  match national with
  | none => true
  | some m => r.entryAt == m

/-- Art. 3(4), Art. 5 second paragraph: the rule of a system in a group of interoperable systems
    is its own, unless all the rules of the systems expressly provide otherwise. -/
def interoperableRule (own coordinated : Milestone) (allExpressly : Bool) : Milestone :=
  if allExpressly then coordinated else own

/-- Art. 3(4), Art. 5: absent express provision in all rules, the other systems' rules do not
    affect a system's own rule. -/
theorem interoperable_own_rule (own coordinated : Milestone) :
    interoperableRule own coordinated false = own := rfl

/-- Art. 5: who attempts a revocation. -/
inductive Revoker where
  /-- A participant in the system. -/
  | participant
  /-- A third party (including an insolvency administrator). -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 5: a revocation requested at `request` is effective only before the moment of
    irrevocability, whoever requests it. -/
def revocationEffective (_who : Revoker) (irrevocable request : Nat) : Bool :=
  decide (request < irrevocable)

/-- Art. 5: from the moment of irrevocability, neither a participant nor a third party can
    revoke. -/
theorem no_revocation_after (who : Revoker) (irrevocable request : Nat)
    (h : irrevocable ≤ request) : revocationEffective who irrevocable request = false := by
  simp [revocationEffective]
  omega

/-- Art. 5: the outcome does not depend on who revokes. -/
theorem revocation_same_for_all (irrevocable request : Nat) :
    revocationEffective .participant irrevocable request =
      revocationEffective .thirdParty irrevocable request := rfl

/-! ## Finality (Art. 3(1)) -/

/-- Art. 2(n), Art. 3(1): the business day of the system during which the opening occurs, as
    defined by its rules (it may include night-time settlement). -/
structure BusinessDay where
  /-- Start of the business cycle. -/
  start : Nat
  /-- End of the business cycle. -/
  finish : Nat
  deriving DecidableEq, Repr

/-- Art. 2(n), Art. 3(1): whether a moment lies within the business day. -/
def BusinessDay.contains (d : BusinessDay) (t : Nat) : Bool :=
  decide (d.start ≤ t) && decide (t ≤ d.finish)

/-- Art. 3(1): the outcome of the finality test. -/
inductive Finality where
  /-- Not a transfer order in a designated system (Arts. 1, 2(a), 2(i); C-639/17). -/
  | outOfScope
  /-- Art. 3(1) first subparagraph: entered before the moment of opening. -/
  | protectedBeforeOpening
  /-- Art. 3(1) second subparagraph: entered after the opening, carried out the same business
      day, and the system operator proved it neither was nor should have been aware. -/
  | protectedSameDay
  /-- Not protected against the insolvency proceedings. -/
  | notProtected
  deriving DecidableEq, Repr

/-- Art. 3(1): the finality decision. `inScope`: a transfer order in a designated system;
    `entered`, `irrevocable`, `settled`: moments under the system rules; `opening`: Art. 6(1);
    `day`: business day of the opening; `proof`: moment until which the system operator proves
    it neither was nor should have been aware of the opening (`none`: no such proof). -/
def finality (inScope : Bool) (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (proof : Option Nat) : Finality :=
  if inScope then
    if entered < opening then .protectedBeforeOpening
    else if day.contains settled then
      match proof with
      | some t => if irrevocable < t then .protectedSameDay else .notProtected
      | none => .notProtected
    else .notProtected
  else .outOfScope

/-- Art. 3(1): legally enforceable and binding on third parties. -/
def Finality.enforceable : Finality → Bool
  | .protectedBeforeOpening | .protectedSameDay => true
  | _ => false

/-- Art. 3(1) first subparagraph: a transfer order entered before the moment of opening is
    always protected, whatever the business day, the settlement moment or the operator's
    knowledge. -/
theorem before_opening_always_protected (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (proof : Option Nat) (h : entered < opening) :
    finality true entered irrevocable settled opening day proof = .protectedBeforeOpening := by
  simp [finality, h]

/-- Art. 3(1): the same, as enforceability. -/
theorem before_opening_enforceable (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (proof : Option Nat) (h : entered < opening) :
    (finality true entered irrevocable settled opening day proof).enforceable = true := by
  rw [before_opening_always_protected _ _ _ _ _ _ h]
  rfl

/-- Art. 3(1) second subparagraph: an order entered at or after the opening is protected only
    if it is carried out within the business day and the operator proves it neither was nor
    should have been aware when the order became irrevocable. -/
theorem after_opening_conditions (inScope : Bool) (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (proof : Option Nat) (h : opening ≤ entered)
    (he : (finality inScope entered irrevocable settled opening day proof).enforceable = true) :
    inScope = true ∧ day.contains settled = true ∧ ∃ t, proof = some t ∧ irrevocable < t := by
  have hn : ¬ entered < opening := by omega
  cases inScope with
  | false => simp [finality, Finality.enforceable] at he
  | true =>
    by_cases hd : day.contains settled = true
    · cases hp : proof with
      | none => simp [finality, Finality.enforceable, hn, hd, hp] at he
      | some t =>
        by_cases ht : irrevocable < t
        · exact ⟨rfl, hd, t, rfl, ht⟩
        · simp [finality, Finality.enforceable, hn, hd, hp, ht] at he
    · simp [finality, Finality.enforceable, hn, hd] at he

/-- Art. 3(1) second subparagraph: without the operator's proof, an order entered after the
    opening is never protected. -/
theorem no_proof_no_protection (inScope : Bool) (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (h : opening ≤ entered) :
    (finality inScope entered irrevocable settled opening day none).enforceable = false := by
  cases hx : (finality inScope entered irrevocable settled opening day none).enforceable with
  | false => rfl
  | true =>
    obtain ⟨_, _, t, ht, _⟩ := after_opening_conditions inScope entered irrevocable settled opening
      day none h hx
    cases ht

/-- Art. 3(1) second subparagraph: an order entered after the opening and carried out after
    the business day of the opening is never protected, even if the operator was unaware. -/
theorem after_business_day_not_protected (inScope : Bool)
    (entered irrevocable settled opening : Nat) (day : BusinessDay) (proof : Option Nat)
    (h : opening ≤ entered) (hs : day.finish < settled) :
    (finality inScope entered irrevocable settled opening day proof).enforceable = false := by
  cases hx : (finality inScope entered irrevocable settled opening day proof).enforceable with
  | false => rfl
  | true =>
    obtain ⟨_, hd, _⟩ := after_opening_conditions inScope entered irrevocable settled opening
      day proof h hx
    simp [BusinessDay.contains] at hd
    omega

/-- Arts. 1, 2(i), 3(1): an instruction outside the scope (no transfer order of a participant in
    a designated system, C-639/17) never benefits from Art. 3(1). -/
theorem out_of_scope_not_protected (entered irrevocable settled opening : Nat)
    (day : BusinessDay) (proof : Option Nat) :
    finality false entered irrevocable settled opening day proof = .outOfScope := rfl

/-- Art. 3(1): a later moment of opening never removes protection. -/
theorem later_opening_keeps_protection (inScope : Bool)
    (entered irrevocable settled a b : Nat) (day : BusinessDay) (proof : Option Nat)
    (hab : a ≤ b) (he : (finality inScope entered irrevocable settled a day proof).enforceable = true) :
    (finality inScope entered irrevocable settled b day proof).enforceable = true := by
  cases inScope with
  | false => simp [finality, Finality.enforceable] at he
  | true =>
    by_cases hb : entered < b
    · exact before_opening_enforceable _ _ _ _ _ _ hb
    · obtain ⟨_, hd, t, hp, ht⟩ :=
        after_opening_conditions true entered irrevocable settled a day proof (by omega) he
      simp [finality, Finality.enforceable, hb, hd, hp, ht]

/-- Art. 3(1) second subparagraph: a later moment of awareness (a stronger proof) never removes
    protection. -/
theorem later_awareness_keeps_protection (inScope : Bool)
    (entered irrevocable settled opening : Nat) (day : BusinessDay) (t u : Nat)
    (htu : t ≤ u)
    (he : (finality inScope entered irrevocable settled opening day (some t)).enforceable = true) :
    (finality inScope entered irrevocable settled opening day (some u)).enforceable = true := by
  cases inScope with
  | false => simp [finality, Finality.enforceable] at he
  | true =>
    by_cases hb : entered < opening
    · exact before_opening_enforceable _ _ _ _ _ _ hb
    · obtain ⟨_, hd, t', hp, ht⟩ :=
        after_opening_conditions true entered irrevocable settled opening day (some t)
          (by omega) he
      cases hp
      have hu : irrevocable < u := by omega
      simp [finality, Finality.enforceable, hb, hd, hu]

/-- Art. 3(1) second subparagraph: non-vacuity: an order entered after the opening can be
    protected. -/
theorem same_day_protection_possible :
    finality true 100 105 110 90 ⟨0, 200⟩ (some 120) = .protectedSameDay := by decide

/-- Art. 3(1): counterexample: protection after the opening is not monotone in the moment of
    entry alone; it also depends on the operator's knowledge. -/
theorem same_day_knowledge_matters :
    finality true 100 105 110 90 ⟨0, 200⟩ (some 100) = .notProtected := by decide

/-- Arts. 1, 2(a), 2(f), 2(i), 3(1), 3(3), 5: the finality of an order issued by `issuer` in the
    arrangement `sys`, the moments of entry and irrevocability being fixed by its `rules`. -/
def orderFinality (sys : Arrangement) (rules : SystemRules) (issuer : Member) (t : Timeline)
    (opening : Nat) (day : BusinessDay) (proof : Option Nat) : Finality :=
  finality (isSystem sys && isParticipant issuer sys.business sys.institutionExtension)
    (t.get rules.entryAt) (t.get rules.irrevocableAt) t.settled opening day proof

/-- Arts. 2(f), 2(i), 3(1) and C-639/17: an instruction by a person who is not a participant
    (such as an ordinary current-account holder) is not a transfer order and falls outside
    Art. 3(1). -/
theorem non_participant_out_of_scope (sys : Arrangement) (rules : SystemRules) (issuer : Member)
    (t : Timeline) (opening : Nat) (day : BusinessDay) (proof : Option Nat)
    (h : isParticipant issuer sys.business sys.institutionExtension = false) :
    orderFinality sys rules issuer t opening day proof = .outOfScope := by
  simp [orderFinality, h, finality]

/-- Art. 3(2): a national rule on setting aside contracts and transactions unwinds a netting
    only if the rule would do so and the netting was not concluded before the opening. -/
def settingAsideUnwindsNetting (nationalRuleWouldUnwind : Bool) (concluded opening : Nat) :
    Bool :=
  nationalRuleWouldUnwind && !decide (concluded < opening)

/-- Art. 3(2): a netting concluded before the opening is never unwound by setting-aside
    rules. -/
theorem netting_not_unwound (w : Bool) (concluded opening : Nat) (h : concluded < opening) :
    settingAsideUnwindsNetting w concluded opening = false := by
  simp [settingAsideUnwindsNetting, h]

/-! ## Use of the settlement account and credit facility (Art. 4) -/

/-- Art. 4: the options taken by the Member State. -/
structure Art4Options where
  /-- Art. 4 first sentence: settlement account usable on the business day of the opening. -/
  settlementAccount : Bool
  /-- Art. 4 second sentence: credit facility usable against existing collateral. -/
  creditFacility : Bool
  deriving DecidableEq, Repr

/-- Art. 4 first sentence: funds or securities on the settlement account may be used at `use`
    to fulfil the participant's obligations. -/
def mayUseSettlementAccount (o : Art4Options) (day : BusinessDay) (use : Nat) : Bool :=
  o.settlementAccount && day.contains use

/-- Art. 4 second sentence: the credit facility may be used against available, existing
    collateral security. -/
def mayUseCreditFacility (o : Art4Options) (day : BusinessDay) (use : Nat)
    (existingCollateral : Bool) : Bool :=
  o.creditFacility && existingCollateral && day.contains use

/-- Art. 4: the options are limited to the business day of the opening. -/
theorem art4_only_that_day (o : Art4Options) (day : BusinessDay) (use : Nat)
    (h : day.finish < use) : mayUseSettlementAccount o day use = false := by
  simp [mayUseSettlementAccount, BusinessDay.contains]
  intro _ _
  omega

/-! ## No retroactive effect, applicable law (Arts. 7, 8) -/

/-- Art. 7: whether insolvency proceedings reach a right or obligation arising from
    participation at `arises`, given a national rule giving effect from `nationalEffect`
    (e.g. a "zero-hour" rule) and the moment of opening. -/
def insolvencyReaches (nationalEffect opening arises : Nat) : Bool :=
  decide (nationalEffect ≤ arises) && decide (opening ≤ arises)

/-- Art. 7: rights arising before the opening are never reached, whatever national law says
    (zero-hour rules are inoperative for system participation). -/
theorem no_retroactive_effect (nationalEffect opening arises : Nat) (h : arises < opening) :
    insolvencyReaches nationalEffect opening arises = false := by
  simp [insolvencyReaches]
  omega

/-- Art. 8: the law that determines the rights and obligations of an insolvent participant is
    the law governing the system, whatever the Member State of the proceedings. -/
def lawForParticipation (sys : Arrangement) (_proceedingsState : Nat) : Nat := sys.governingLaw

/-- Art. 8: independence from the Member State of the proceedings. -/
theorem art8_system_law (sys : Arrangement) (s t : Nat) :
    lawForParticipation sys s = lawForParticipation sys t := rfl

/-! ## Collateral security (Art. 9) -/

/-- Art. 9(1): holders of collateral security. -/
inductive Holder where
  /-- A system operator. -/
  | systemOperator
  /-- A participant. -/
  | participant
  /-- A central bank of a Member State or the ECB. -/
  | centralBank
  deriving DecidableEq, Repr

/-- Art. 9(1): the party against which insolvency proceedings are opened. -/
inductive InsolventParty where
  /-- Art. 9(1)(a): the participant (in the system or an interoperable system). -/
  | participant
  /-- Art. 9(1)(b): the operator of an interoperable system that is not a participant. -/
  | interoperableOperator
  /-- Art. 9(1)(c): a counterparty to a central bank or the ECB. -/
  | centralBankCounterparty
  /-- Art. 9(1)(d): a third party which provided the collateral. -/
  | thirdPartyProvider
  /-- Any other party (outside Art. 9(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(1) first subparagraph: the holder's rights are unaffected and the collateral may be
    realised. Operators and participants are protected for collateral provided in connection
    with a system or an interoperable system; central banks for any collateral provided to
    them. -/
def collateralInsulated (h : Holder) (connectedWithSystem : Bool) (p : InsolventParty) : Bool :=
  (match h with
   | .centralBank => true
   | _ => connectedWithSystem) &&
  (match p with
   | .other => false
   | _ => true)

/-- Art. 9(1) second subparagraph: collateral provided by one system operator to another in
    connection with an interoperable system: the provider's rights are unaffected by the
    insolvency of the receiving operator. -/
def providerOperatorInsulated (interoperable : Bool) : Bool := interoperable

/-- Art. 9(1): insolvency of the participant never affects a central bank's collateral. -/
theorem central_bank_insulated (c : Bool) :
    collateralInsulated .centralBank c .participant = true := rfl

/-- Art. 9(1): a participant's collateral unconnected with a system is outside Art. 9. -/
theorem unconnected_not_insulated (p : InsolventParty) :
    collateralInsulated .participant false p = false := rfl

/-- Art. 9(2): securities provided as collateral. -/
structure SecuritiesCollateral where
  /-- The holder's right is legally recorded on a register, account or centralised deposit
      system. -/
  recorded : Bool
  /-- The Member State where it is located (`none`: outside the Union). -/
  location : Option Nat
  deriving DecidableEq, Repr

/-- Art. 9(2): the law governing the holder's rights: that of the Member State of the register,
    account or centralised deposit system; `none` when Art. 9(2) does not apply. -/
def collateralLaw (c : SecuritiesCollateral) : Option Nat :=
  if c.recorded then c.location else none

/-! ## Designation, transition and dates (Arts. 10 to 13) -/

/-- Art. 10(2) first subparagraph: a system designated before the national provisions
    implementing Directive 2009/44/EC entered into force remains designated. -/
def remainsDesignated (designatedOn implementing : Date) : Bool :=
  decide (designatedOn < implementing)

/-- Art. 10(2) second subparagraph: an order entering before those provisions and settled
    after them is a transfer order. -/
def transitionalTransferOrder (entered settled implementing : Date) : Bool :=
  decide (entered < implementing) && decide (implementing ≤ settled)

/-- Art. 11(1): Member States bring the measures into force before this date. -/
def transpositionLimit : Date := ⟨1999, 12, 11⟩

/-- Art. 11(1): national measures in force on `d` comply with the time limit. -/
def transposedInTime (d : Date) : Bool := decide (d < transpositionLimit)

/-- Art. 11(3) (inserted by Regulation 909/2014): measures on the third indent of Art. 2(a)
    first subparagraph, by this date. -/
def csdrTransposition : Date := ⟨2015, 3, 18⟩

/-- Art. 12: Commission report no later than three years after the date of Art. 11(1). -/
def commissionReport : Date := ⟨2002, 12, 11⟩

/-- Art. 12a: review of systems governed by third-country law, by this date. -/
def thirdCountryReview : Date := ⟨2021, 6, 28⟩

/-- Art. 13: publication in the Official Journal (OJ L 166, 11.6.1998). -/
def published : Date := ⟨1998, 6, 11⟩

/-- Art. 13: entry into force on the day of publication. -/
def inForce : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 13: the Directive entered into force on 11 June 1998. -/
theorem inForce_eq : inForce = ⟨1998, 6, 11⟩ := rfl

/-- Art. 12: the report date is three years after the Art. 11(1) date. -/
theorem report_three_years : commissionReport.year = transpositionLimit.year + 3 ∧
    commissionReport.month = transpositionLimit.month ∧
    commissionReport.day = transpositionLimit.day := by decide

/-- Arts. 11(1), 13: entry into force precedes the transposition limit. -/
theorem inForce_before_transposition : inForce < transpositionLimit := by decide

/-! ## Completion of Arts. 1, 2, 4, 9 and 10, and Arts. 10a and 14 -/

/-- Art. 1(c): collateral security is in scope when provided for participation in a system or
    for operations of the national central banks or the ECB as central banks. -/
def collateralInScope (forParticipation forCentralBankOperations : Bool) : Bool :=
  forParticipation || forCentralBankOperations

/-- Art. 1(c): central bank collateral is in scope even outside any system. -/
theorem central_bank_collateral : collateralInScope false true = true := rfl

/-- Art. 2(a), second subparagraph: a two-participant arrangement may be designated case by case
    on systemic risk grounds; an arrangement between interoperable systems is never a system. -/
def designableAsSystem (participants : Nat) (systemicRisk betweenInteroperableSystems : Bool) :
    Bool :=
  !betweenInteroperableSystems && (decide (3 ≤ participants) || (participants == 2 && systemicRisk))

/-- Art. 2(a): two participants without systemic risk cannot be designated. -/
theorem two_without_risk : designableAsSystem 2 false false = false := rfl

/-- Art. 2(a): an arrangement between interoperable systems is not a system, whatever its size. -/
theorem interoperable_arrangement_not_designable : designableAsSystem 5 true true = false := rfl

/-- Art. 2(b), last subparagraph: in a supervised system executing only securities transfer
    orders, a Member State may treat responsible participants as institutions if at least three
    participants are institutions of the listed kinds. -/
def extendedInstitutionsAllowed (listedInstitutionParticipants : Nat) : Bool :=
  decide (3 ≤ listedInstitutionParticipants)

/-- Art. 4: the option is limited to the business day of the opening of insolvency proceedings:
    settlement account funds may be used on that day only. -/
def settlementAccountUsable (openingDay useDay : Date) (optionUsed : Bool) : Bool :=
  optionUsed && useDay == openingDay

/-- Art. 4: the day after the opening the funds can no longer be used under Art. 4. -/
theorem next_day_not_usable :
    settlementAccountUsable ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true = false := by decide

/-- Art. 9(1), second subparagraph: collateral provided by one system operator to another in an
    interoperable system is unaffected by insolvency proceedings against the receiving operator. -/
def operatorCollateralProtected (providedToOtherOperator receivingOperatorInsolvent : Bool) :
    Bool :=
  providedToOtherOperator || !receivingOperatorInsolvent

/-- Art. 10(1): Member States notify designated systems and operators to ESMA, which publishes
    them; operators indicate participants, indirect ones included, and changes; an institution
    informs anyone with a legitimate interest, on request, of its systems and their main rules. -/
def informationOnRequest (legitimateInterest requested : Bool) : Bool :=
  legitimateInterest && requested

/-- Art. 10(1): without a legitimate interest no information is owed. -/
theorem no_interest_no_information : informationOnRequest false true = false := rfl

/-- Art. 10(1): the notification reaches ESMA, and ESMA publishes it. -/
def designationPublicised (notifiedToESMA : Bool) : Bool := notifiedToESMA

/-- Art. 10a(1) and (2): competent authorities cooperate with ESMA and provide it, without
    delay, with all information necessary for its duties (Art. 35 of Regulation 1095/2010). -/
def esmaInformed (necessaryForDuties providedWithoutDelay : Bool) : Bool :=
  !necessaryForDuties || providedWithoutDelay

/-- Art. 14: addressed to the Member States. -/
def addressees : String := "the Member States"

end EuLaw.Finance.SettlementFinality
