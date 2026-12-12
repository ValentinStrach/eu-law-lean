import EuLawLean.Institutions.Languages
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Transport.PortStateControl
import EuLawLean.Transport.ShipPollution

/-!
# Insurance of shipowners for maritime claims (Directive 2009/20/EC)

Directive of 23 April 2009, OJ L 131, 28.5.2009, pp. 128-131, CELEX 32009L0020.
ELI <https://eur-lex.europa.eu/eli/dir/2009/20/oj>.
EUR-Lex lists one consolidation, 02009L0020-20090528 (Greek). The corrigendum
32009L0020R(01), OJ L 132, 3.5.2014, p. 91, affects Art. 3(a) in Greek only.
The English rules and article list are taken from the unchanged English OJ text on CELLAR.
No subsequent amendment or pending proposal to amend this act was identified.

## Scope and readings

* Art. 1 (subject matter) and Art. 11 (addressees) are modelled as enumerations. The model evaluates the requirements addressed to
  Member States under Arts. 2 to 10. It does not decide questions of direct effect.
* Art. 2(2) attaches the service qualification to the residual State-ship category.
  The Annex regimes remain separate. Their content and treaty participation are external.
* Art. 3(c) refers to the 1976 Convention on Limitation of Liability for Maritime Claims
  as amended by the 1996 Protocol (LLMC). For each relevant limit, supply the applicable
  maximum in whole Special Drawing Rights (SDR). The LLMC schedules and classification of
  claims are external. Art. 4(3) is read literally as equality for the required cover.
  Other insurance a shipowner may hold is outside that amount.
* Art. 5(2) refers to the certificate under Art. 6. Here an incomplete set relied on to
  prove cover fails that test. The set comprises the evidence for the cover in question,
  excluding unrelated papers. Notification by the shipowner and carriage on board are
  separate facts. The model follows one ship and one possible order at a time.
* Art. 8 is read as recurring three-year periods anchored to the first statutory cut-off.
  Both Art. 8 and Art. 9(1) use "before", so the specified January dates are exclusive.
-/

namespace EuLaw.Transport.ShipownerInsurance

open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions.Languages (Lang)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Time (Date)
open EuLaw.Transport.ShipPollution (ShipKind)

/-! ## Scope and jurisdiction -/

/-- Art. 2(1)-(2) and Art. 4(1)-(2). A third-country flag is represented by none.
    The shared stateShip category covers State ownership or State operation. -/
structure Ship where
  grossTonnage : Nat
  flag : Option MemberState
  kind : ShipKind := .otherShip
  nonCommercialPublicService : Bool := false
  seagoing : Bool := true
  deriving Repr

/-- Art. 2(1)-(2). Warships and auxiliaries are excluded regardless of their use. -/
def Ship.inScope (s : Ship) : Bool :=
  decide (300 ≤ s.grossTonnage) &&
    match s.kind with
    | .warship | .navalAuxiliary => false
    | .stateShip => !s.nonCommercialPublicService
    | .otherShip => true

/-- Art. 2(3) and Annex. The five instruments whose regimes are preserved. -/
inductive Instrument where
  | civilLiability1992 | hazardousAndNoxious1996 | bunkerOil2001
  | wreckRemoval2007 | passengerLiability392_2009
  deriving DecidableEq, Repr

/-- Art. 2(3). Retain the Annex regimes in force in this State alongside the insurance
    decision. Their applicability does not create a further class of excluded ships. -/
def preserved (inForce : MemberState → Instrument → Bool) (state : MemberState) :
    List Instrument :=
  [.civilLiability1992, .hazardousAndNoxious1996, .bunkerOil2001, .wreckRemoval2007,
    .passengerLiability392_2009].filter (inForce state)

/-- Art. 2(3). Each Annex regime is preserved precisely where it is in force. -/
theorem mem_preserved (f : MemberState → Instrument → Bool) (m : MemberState) (i : Instrument) :
    i ∈ preserved f m ↔ f m i = true := by
  cases i <;> simp [preserved]

/-- Art. 3(a). Other persons, including bareboat charterers, qualify by responsibility
    for operation. A charter alone does not establish that fact. -/
structure Person where
  registeredOwner : Bool
  responsibleForOperation : Bool
  deriving Repr

/-- Art. 3(a). The seagoing qualification is attached to the registered-owner limb. -/
def Person.shipowner (p : Person) (s : Ship) : Bool :=
  (p.registeredOwner && s.seagoing) || p.responsibleForOperation

/-- Art. 4(2). Contacts are relative to the Member State assessing the requirement.
    The waters case means operating in its territorial waters without a port entry. -/
inductive Contact where
  | elsewhere
  | portEntry
  | territorialWaters (extensionAdopted consistentWithInternationalLaw : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1)-(2). The legal basis of the requirement in a given Member State. -/
inductive Basis where
  | flag | port | waters
  deriving DecidableEq, Repr

/-- Art. 2(1)-(2) and Art. 4(1)-(2). Another Member State's flag is a foreign flag
    for the port State. The extension to territorial waters is optional and conditional. -/
def requirement (s : Ship) (m : MemberState) (c : Contact) : Option Basis :=
  if !s.inScope then none
  else if s.flag = some m then some .flag
  else match c with
    | .portEntry => some .port
    | .territorialWaters true true => some .waters
    | _ => none

/-- Art. 2(1). Below 300 GT even port entry and the flag link cannot trigger Art. 4. -/
theorem below_threshold (s : Ship) (m : MemberState) (c : Contact) (h : s.grossTonnage < 300) :
    requirement s m c = none := by
  simp [requirement, Ship.inScope, Nat.not_le.mpr h]

/-- Art. 4(1)-(2). Port entry always gives an in-scope ship an insurance requirement,
    even when the State has chosen no territorial extension. -/
theorem port_entry (s : Ship) (m : MemberState) :
    (requirement s m .portEntry).isSome = s.inScope := by
  unfold requirement
  split <;> simp_all <;> split <;> rfl

/-- Art. 4(1)-(2). On a cross-border call both States have duties, on different bases.
    The flag State's duty persists wherever the ship is relative to that State. -/
theorem two_states (s : Ship) (flag port : MemberState) (c : Contact)
    (hs : s.inScope = true) (hf : s.flag = some flag) (hne : flag ≠ port) :
    requirement s flag c = some .flag ∧ requirement s port .portEntry = some .port := by
  simp [requirement, hs, hf, hne]

/-- Art. 4(2). For a foreign flag in territorial waters alone both conditions are necessary
    and together sufficient once the ship is in scope. -/
theorem waters_iff (s : Ship) (m : MemberState) (adopted lawful : Bool)
    (hf : s.flag ≠ some m) :
    requirement s m (.territorialWaters adopted lawful) = some .waters ↔
      s.inScope = true ∧ adopted = true ∧ lawful = true := by
  cases adopted <;> cases lawful <;> simp [requirement, hf]

/-! ## The required insurance and documentary evidence -/

/-- Art. 3(b). P&I indemnity insurance is an example, not an exclusive route. -/
inductive Form where
  | protectionAndIndemnity
  | otherInsurance (effective : Bool)
  | selfInsurance (effective proved : Bool)
  | financialSecurity (similarConditions : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(b). Effective self-insurance must also be proved. -/
def Form.qualifies : Form → Bool
  | .protectionAndIndemnity => true
  | .otherInsurance effective => effective
  | .selfInsurance effective proved => effective && proved
  | .financialSecurity similar => similar

/-- Art. 3(b)-(c) and Art. 4(3). Facts about the cover in force for this ship. -/
structure Cover where
  form : Form
  deductible : Bool
  allLimitableClaims : Bool
  perShipPerIncident : Bool
  amountSDR : Nat
  deriving Repr

/-- Art. 4(3). The caller supplies the relevant LLMC maximum for this ship and incident.
    A fleet or annual aggregate alone cannot stand in for the required limit. -/
def Cover.adequate (p : Cover) (maximumSDR : Nat) : Bool :=
  p.form.qualifies && p.allLimitableClaims && p.perShipPerIncident &&
    decide (p.amountSDR = maximumSDR)

/-- Art. 3(b) and Art. 4(3). A deductible alone never disqualifies the cover. -/
theorem deductible_irrelevant (p : Cover) (limit : Nat) :
    ({ p with deductible := true } : Cover).adequate limit =
    ({ p with deductible := false } : Cover).adequate limit := rfl

/-- Art. 4(3). Neither a shortfall nor a surplus satisfies the literal equality. -/
theorem amount_mismatch (p : Cover) (limit : Nat)
    (h : p.amountSDR < limit ∨ limit < p.amountSDR) : p.adequate limit = false := by
  have ne : p.amountSDR ≠ limit := by omega
  simp [Cover.adequate, ne]

/-- Art. 3(a) and Art. 4(1)-(3). Identify an unmet insurance requirement for this
    person and ship. Absence of insurance is distinct from absence of evidence. -/
def insuranceBreach (s : Ship) (m : MemberState) (c : Contact) (owner : Person)
    (policy : Option Cover) (limit : Nat) : Bool :=
  (requirement s m c).isSome && owner.shipowner s && !(policy.any (·.adequate limit))

/-- Art. 4(1)-(3). A lapse of insurance on an in-scope cross-border call engages both
    the flag and port requirements for the same shipowner. -/
theorem uninsured_call (s : Ship) (flag port : MemberState) (c : Contact) (p : Person)
    (limit : Nat) (hs : s.inScope = true) (hf : s.flag = some flag) (hne : flag ≠ port)
    (hp : p.shipowner s = true) :
    insuranceBreach s flag c p none limit = true ∧
    insuranceBreach s port .portEntry p none limit = true := by
  obtain ⟨h₁, h₂⟩ := two_states s flag port c hs hf hne
  simp [insuranceBreach, h₁, h₂, hp]

/-- Art. 6(3). A language outside the shared EU language list is represented by none. -/
def acceptedLanguage : Option Lang → Bool
  | some .en | some .fr | some .es => true
  | _ => false

/-- Art. 6(1)-(3). Each field records the presence of the correct particular for this
    ship, shipowner, insurance and provider. Translations are of the certificate text. -/
structure Certificate where
  issuedByProvider : Bool
  shipName : Bool
  imoNumber : Bool
  registryPort : Bool
  ownerName : Bool
  ownerPrincipalPlace : Bool
  insuranceType : Bool
  duration : Bool
  providerName : Bool
  providerPrincipalPlace : Bool
  establishmentRelevant : Bool
  establishmentPlace : Bool
  original : Option Lang
  translations : List Lang := []
  deriving Repr

/-- Art. 6(2)(a)-(d). The place of establishment is additional where appropriate. -/
def Certificate.particulars (d : Certificate) : Bool :=
  d.shipName && d.imoNumber && d.registryPort &&
  d.ownerName && d.ownerPrincipalPlace &&
  d.insuranceType && d.duration &&
  d.providerName && d.providerPrincipalPlace &&
  (!d.establishmentRelevant || d.establishmentPlace)

/-- Art. 6(1)-(3). The provider must issue each certificate, and a translation can
    satisfy the language requirement even when the original is in another language. -/
def Certificate.valid (d : Certificate) : Bool :=
  d.issuedByProvider && d.particulars &&
    (acceptedLanguage d.original || d.translations.any (fun l => acceptedLanguage (some l)))

/-- Art. 6(1)-(3). The list is the set of certificates relied upon, either carried
    on board or submitted in a notification. It must contain at least one certificate. -/
def evidence (docs : List Certificate) : Bool :=
  !docs.isEmpty && docs.all Certificate.valid

/-- Art. 6(1)-(3). Each certificate relied upon must pass individually, so particulars
    from two deficient certificates cannot be pooled. -/
theorem evidence_iff (docs : List Certificate) :
    evidence docs = true ↔ docs ≠ [] ∧ ∀ d ∈ docs, d.valid = true := by
  simp [evidence]

/-- Art. 6(2)(d). Translations and all other papers cannot cure a missing required
    establishment on one of the certificates relied upon. -/
theorem missing_establishment (docs : List Certificate) (d : Certificate) (hd : d ∈ docs)
    (ha : d.establishmentRelevant = true) (hm : d.establishmentPlace = false) :
    evidence docs = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  have hv := ((evidence_iff docs).mp h).2 d hd
  simp [Certificate.valid, Certificate.particulars, ha, hm] at hv

/-! ## Inspection and the life of an expulsion order -/

/-- Art. 5(1). For a ship in a port under the State's jurisdiction, the check forms
    part of every inspection under Directive 2009/16/EC. No inspection is scheduled here. -/
def checkRequired (s : Ship) (inspectionUnder2009_16 : Bool) : Bool :=
  s.inScope && inspectionUnder2009_16

/-- Art. 5(2). The authority in port has a discretion when the ship lacks Art. 6
    evidence on board. A prior Art. 5(1) inspection is not an express condition. -/
def mayExpel (s : Ship) (onBoard : List Certificate) : Bool :=
  s.inScope && !evidence onBoard

/-- Art. 5(2). In an inspection under Directive 2009/16/EC the separate safety
    measure under its Art. 19 is preserved even if expulsion is available. -/
def inspectionOutcome (s : Ship) (onBoard : List Certificate)
    (findings : PortStateControl.Findings) (congested : Bool) : Bool × PortStateControl.Measure :=
  (mayExpel s onBoard, PortStateControl.measure findings congested)

/-- Art. 5(2). No order, an outstanding order, or an order followed by the
    shipowner's notification of the certificate. -/
inductive Order where
  | noneIssued | outstanding | lifted
  deriving DecidableEq, Repr

/-- Art. 5(2). Exercise of discretion is a separate input at the port of expulsion. -/
def decideOrder (s : Ship) (onBoard : List Certificate) (authorityActs : Bool) : Order :=
  if mayExpel s onBoard && authorityActs then .outstanding else .noneIssued

/-- Art. 5(2). Notices of the order to the Commission, the other Member States
    and the flag State concerned. The flag State may be a third country. -/
structure Notices where
  commission : Bool
  otherMemberStates : Bool
  flagState : Bool
  deriving Repr

/-- Art. 5(2). The authority owes all three notices after issuance. Subsequent
    notification by the owner does not discharge the authority's own obligation. -/
def Order.noticeDutyMet (o : Order) (n : Notices) : Bool :=
  o == .noneIssued || (n.commission && n.otherMemberStates && n.flagState)

/-- Art. 5(2) and Art. 6. Process a communication concerning this ship after the decision.
    Simply putting papers aboard is not a notification. -/
def Order.notify (o : Order) (s : Ship) (sender : Person) (submitted : List Certificate) :
    Order :=
  if o = .outstanding ∧ sender.shipowner s ∧ evidence submitted then .lifted else o

/-- Art. 5(2). An outstanding order bars entry into every port of every Member State,
    including the issuing State. No separate communication condition delays the bar. -/
def Order.refusingStates : Order → List MemberState
  | .outstanding => allStates
  | _ => []

/-- Art. 5(2). Characterisation at any EU port after the decision and a possible
    communication (an empty submission also represents silence). -/
theorem refusal_iff (s : Ship) (onBoard : List Certificate) (acts : Bool)
    (sender : Person) (submitted : List Certificate) (m : MemberState) :
    m ∈ ((decideOrder s onBoard acts).notify s sender submitted).refusingStates ↔
      s.inScope = true ∧ evidence onBoard = false ∧ acts = true ∧
        ¬(sender.shipowner s = true ∧ evidence submitted = true) := by
  have hm : m ∈ allStates := by cases m <;> decide
  have step (o : Order) :
      m ∈ (o.notify s sender submitted).refusingStates ↔
        o = .outstanding ∧ ¬(sender.shipowner s = true ∧ evidence submitted = true) := by
    cases o <;> by_cases h : sender.shipowner s = true ∧ evidence submitted = true <;>
      simp [Order.notify, Order.refusingStates, h, hm]
  rw [step]
  simp [decideOrder, mayExpel, and_assoc]

/-- Art. 5(2). An outstanding order survives a communication without evidence,
    whoever sends it. -/
theorem inadequate_notice (s : Ship) (sender : Person) (docs : List Certificate)
    (h : evidence docs = false) :
    Order.outstanding.notify s sender docs = .outstanding := by
  simp [Order.notify, h]

/-- Art. 5(2). A later defective communication cannot reinstate a lifted order. -/
theorem lifting_final (s : Ship) (sender : Person) (docs : List Certificate) :
    Order.lifted.notify s sender docs = .lifted := by
  simp [Order.notify]

/-! ## Penalties, reporting, transposition and commencement -/

/-- Art. 7. Findings about the national system for breaches of the provisions
    implementing the flag State obligation in Art. 4(1). -/
structure Penalties where
  systemLaidDown : Bool
  applicationMeasuresTaken : Bool
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving Repr

/-- Art. 7. Establishment, enforcement measures and all three qualities are cumulative. -/
def Penalties.compliant (p : Penalties) : Bool :=
  p.systemLaidDown && p.applicationMeasuresTaken &&
    p.effective && p.proportionate && p.dissuasive

/-- Art. 7 and Art. 4(1). A breach within the mandated penalty system. This does
    not decide the sanction or preclude national penalties on another basis. -/
def flagBreach (s : Ship) (m : MemberState) (c : Contact) (owner : Person)
    (policy : Option Cover) (limit : Nat) : Bool :=
  requirement s m c == some .flag && insuranceBreach s m c owner policy limit

/-- Art. 7. A foreign ship's port obligation alone never engages the flag State
    penalty provision of the port State. -/
theorem foreign_port_no_flag_breach (s : Ship) (m : MemberState) (p : Person)
    (policy : Option Cover) (limit : Nat) (hf : s.flag ≠ some m) :
    flagBreach s m .portEntry p policy limit = false := by
  cases hs : s.inScope <;> simp [flagBreach, requirement, hs, hf]

/-- Art. 10. The day after publication in OJ L 131 of 28 May 2009. -/
def commencement : Date := entryIntoForce ⟨2009, 5, 28⟩ (some .dayFollowing)

/-- Art. 10. The express rule yields 29 May 2009. -/
theorem commencement_eq : commencement = ⟨2009, 5, 29⟩ := by decide

/-- Art. 8. Exclusive cut-off for the Commission's application report, indexed from zero. -/
def reportCutoff (n : Nat) : Date := ⟨2015 + 3 * n, 1, 1⟩

/-- Arts. 8 and 10. The first cycle starts at commencement. Later cycles open at
    the previous cut-off, so a report cannot be reused in successive periods. -/
def reportStart : Nat → Date
  | 0 => commencement
  | n + 1 => reportCutoff n

/-- Art. 8. Use valid calendar dates for presentation to each institution. -/
def reportTimely (n : Nat) (toParliament toCouncil : Date) : Bool :=
  decide (reportStart n ≤ toParliament ∧ toParliament < reportCutoff n ∧
    reportStart n ≤ toCouncil ∧ toCouncil < reportCutoff n)

/-- Art. 8. Presentation in one cycle cannot satisfy the next reporting obligation. -/
theorem no_double_counting (n : Nat) (p c : Date) (h : reportTimely n p c = true) :
    reportTimely (n + 1) p c = false := by
  simp only [reportTimely, decide_eq_true_eq] at h
  have late : ¬reportStart (n + 1) ≤ p := Nat.not_le.mpr h.2.1
  simp [reportTimely, late]

/-- Art. 8. Exactly three calendar years separate successive cut-offs. -/
theorem triennial (n : Nat) :
    reportCutoff (n + 1) = ⟨(reportCutoff n).year + 3, 1, 1⟩ := by
  simp [reportCutoff, Nat.mul_add, Nat.add_assoc]

/-- Art. 9(1)-(2). Facts about the necessary national measures and communications. -/
structure Transposition where
  effectiveOn : Date
  commissionInformedForthwith : Bool
  referenceInMeasures : Bool
  referenceAtPublication : Bool
  referenceMethodLaidDown : Bool
  mainProvisionsCommunicated : Bool
  deriving Repr

/-- Art. 9(1)-(2). The reference may accompany official publication. Immediate
    information and transmission of the main national provisions are separate duties. -/
def Transposition.compliant (t : Transposition) : Bool :=
  decide (t.effectiveOn < (⟨2012, 1, 1⟩ : Date)) &&
  t.commissionInformedForthwith && (t.referenceInMeasures || t.referenceAtPublication) &&
  t.referenceMethodLaidDown && t.mainProvisionsCommunicated

/-! ## Arts. 1 and 11: subject matter and addressees -/

/-- Art. 1: the aspects of shipowners' obligations the Directive lays down rules on. It governs
    only their insurance for maritime claims, not liability itself. -/
inductive SubjectMatter where
  | insuranceForMaritimeClaims
  | liabilityForMaritimeClaims
  | otherShipownerObligations
  deriving DecidableEq, Repr

/-- Art. 1: only the insurance of shipowners for maritime claims is within the subject matter. -/
def SubjectMatter.covered : SubjectMatter → Bool
  | .insuranceForMaritimeClaims => true
  | _ => false

/-- Art. 11: the persons to whom the Directive is addressed. -/
inductive Addressee where
  | memberState
  | shipowner
  | insurer
  deriving DecidableEq, Repr

/-- Art. 11: the Directive is addressed to the Member States; shipowners are bound only through
    the national measures, including the insurance duty of Art. 4. -/
def Addressee.bound : Addressee → Bool
  | .memberState => true
  | _ => false

/-- Art. 11: the Member States, and only they, are addressees. -/
theorem addressee_bound_iff (a : Addressee) : a.bound = true ↔ a = .memberState := by
  cases a <;> simp [Addressee.bound]

end EuLaw.Transport.ShipownerInsurance
