import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.ClassificationSocieties

/-!
# Directive 2009/15/EC: ship inspection and survey organisations and maritime administrations

Source: Directive 2009/15/EC of the European Parliament and of the Council of 23 April 2009 on
common rules and standards for ship inspection and survey organisations and for the relevant
activities of maritime administrations (Recast), OJ L 131, 28.5.2009, p. 47,
ELI <http://data.europa.eu/eli/dir/2009/15/oj>, CELEX 32009L0015.

Version used: the consolidated text 02009L0015-20190726, retrieved from CELLAR, which includes
Commission Implementing Directive 2014/111/EU (Art. 2(d): exceptions of the IMO Instruments
Implementation Code and of the IMO Code for Recognized Organizations) and Regulation (EU)
2019/1243 (Art. 5a and Art. 7(1): delegated acts). CELLAR records no amending act after
Regulation 2019/1243, so the consolidated text is the text in force. Pending proposals were not
checked against their text; none is modelled.

The Directive governs the Member States as flag States; the recognition of the organisations
themselves (Annex I criteria, fines, withdrawal, Commission assessment, quality assessment and
certification entity) is in Regulation (EC) No 391/2009, reused from
`Transport.ClassificationSocieties`: a recognised organisation (Art. 2(g)) is one whose request
the Commission granted under Arts. 3 and 4 of that Regulation and whose recognition is not
withdrawn.

## Units

Amounts in euro cents. Dates are `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 1: measures in the Member States' relationship with organisations entrusted with the
  inspection, survey and certification of ships under the international conventions.
* Art. 2(b): a ship not registered in and flying the flag of a Member State is assimilated to a
  third-country ship. Art. 2(d): SOLAS 74 except chapter XI-2, Load Lines 1966, MARPOL and the
  related mandatory codes, except paragraphs 16.1, 18.1 and 19 of part 2 of the III Code and
  sections 1.1, 1.3, 3.9.3.1, 3.9.3.2 and 3.9.3.3 of part 2 of the RO Code. Art. 2(g): recognised
  under Regulation 391/2009.
* Art. 3(2): authorising (point (i)) or relying upon (point (ii)) organisations for inspections
  and surveys, and under point (i) for issuing or renewing certificates: only recognised
  organisations; the first issue of exemption certificates is always approved by the competent
  administration; the cargo ship safety radio certificate may go to a private body recognised by
  a competent administration with sufficient expertise and qualified personnel. Art. 3(3):
  certification of specific items of marine equipment is outside the Article.
* Art. 4(1): no refusal in principle, subject to Art. 4(2) and Arts. 5 and 9; a restriction of
  the number of organisations needs transparent and objective grounds. Art. 4(2): a Member State
  may request reciprocal treatment from the third State where the organisation is located; the
  Community may make the same request.
* Art. 5(1), (2): working relationship by a formalised written and non-discriminatory agreement
  or equivalent legal arrangements, with at least points (a) to (e); Art. 5(2)(b): recovery from
  the organisation of liability finally imposed on the administration, unlimited for wilful act
  or omission or gross negligence (point (i)); for negligent or reckless acts the Member State
  may cap it, at least EUR 4 million for personal injury or death (point (ii)) and EUR 2 million
  for loss of or damage to property (point (iii)). Art. 5(3): local representation, which a
  local entity with legal personality and subject to national courts may satisfy. Art. 5(4):
  information of the Commission.
* Art. 5a(2): delegation for five years from 26 July 2019, report nine months and opposition three
  months before the end, tacit extension; Art. 5a(3): revocation effective the day following
  publication or a later date; Art. 5a(6): objection period of two months, extendable by two.
* Art. 6(2): the period of Art. 5(6) of Decision 1999/468/EC is three months.
* Art. 7(1): delegated acts to incorporate amendments to the conventions that have entered into
  force (point (a)) or to alter the amounts of Art. 5(2)(b)(ii) and (iii) (point (b)).
* Art. 8: suspension or withdrawal of an authorisation, notwithstanding the minimum criteria of
  Annex I to Regulation 391/2009; the Commission and the other Member States are informed without
  delay with substantiated reasons.
* Art. 9(2): monitoring of every organisation at least on a biennial basis; report by 31 March of
  the year following the monitoring.
* Art. 10: port State reports of statutory certificates issued to non-compliant ships, or of
  failures on items covered by a valid class certificate, only for a serious threat to safety
  and the environment or particularly negligent behaviour; the organisation is advised at the
  initial inspection.
* Art. 11(1), (2): ships follow the rules of a recognised organisation, or equivalent national
  rules notified immediately.
* Art. 12: biennial information of the Parliament and the Council.
* Art. 13(1): transposition by 17 June 2011. Art. 14: Directive 94/57/EC repealed with effect from
  17 June 2009. Art. 15: entry into force on the 20th day following publication, 17 June 2009.
  Art. 16: addressed to the Member States.

Case law: in C-641/18 *Rina* (7 May 2020), whose operative part interprets Art. 1(1) of
Regulation 44/2001 (actions against classification societies acting for a third State are civil
and commercial matters unless public powers are exercised), the Court noted (paragraph 59) that
the Directive was not applicable to the dispute in the main proceedings, "since it concerns
exclusively the Member States"; this matches the flag-State scope of `Ship` below.
Nothing else from that judgment is modelled.

Not modelled: the content of IMO Resolutions A.847(20) and A.739(18) and of MSC/Circ. 710
(Arts. 3(1), 5(2)(a)), the Commission's measures under Art. 4(1), second subparagraph, the
ratification arrangements of Art. 7(2), cooperation on rules (Art. 11(3)), the regulatory
procedure itself (Art. 6), the correlation table (Annex II).

## Assumptions

1. Art. 2(d): the III Code and the RO Code are related codes of mandatory status in all Member
   States; an excluded paragraph also excludes its subdivisions (paragraph 19 excludes 19.2), but
   16.1 does not exclude 16.2.
2. Art. 2(g): the recognition under Regulation 391/2009 is treated as ended when a mandatory
   withdrawal ground of its Art. 7(1) exists (the Commission is taken to have acted).
3. Art. 3(2): relying upon an organisation (point (ii)) covers inspections and surveys only, not
   the issue or renewal of certificates, which point (i) reserves to authorisation.
4. Art. 4(2): a Member State may refuse a third-State organisation on reciprocity grounds only if
   it requested reciprocal treatment and the third State does not grant it; a request by the
   Community alone does not give the Member State that ground.
5. Art. 4(1): the reservation "subject to ... Articles 5 and 9" lets a Member State refuse an
   organisation that does not accept an Art. 5 working relationship or does not perform to the
   satisfaction of the administration under Art. 9(1).
6. Art. 5(2)(b): where wilful act or gross negligence is proved, point (i) applies and no cap
   applies, although gross negligence is also negligence; caps apply per head of damage.
7. Art. 9(2): "at least on a biennial basis" is read, as for Art. 8(1) of Regulation 391/2009, as
   at most 24 calendar months between two monitorings, the first counted from the authorisation.
8. Art. 11(2): the equivalent rules may be used unless they are both objected to and held, through
   the regulatory procedure, not to be equivalent.
9. Qualitative duties (appropriate enforcement, effective performance, serious threat, particularly
   negligent behaviour, substantiated reasons) are Boolean inputs.
-/

namespace EuLaw.Transport.RecognisedOrganisations

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates (Arts. 13, 14 and 15) -/

/-- Art. 15: publication in OJ L 131 of 28 May 2009, p. 47. -/
def published : Date := ⟨2009, 5, 28⟩

/-- Art. 15: entry into force, 17 June 2009. -/
def inForce : Date := ⟨2009, 6, 17⟩

/-- Art. 15: 17 June 2009 is the 20th day following publication. -/
theorem inForce_eq : entryIntoForce published none = inForce := by decide

/-- Art. 14: Directive 94/57/EC is repealed with effect from 17 June 2009. -/
def repeal94_57 : Date := ⟨2009, 6, 17⟩

/-- Art. 13(1): transposition by 17 June 2011. -/
def transposition : Date := ⟨2011, 6, 17⟩

/-- Arts. 14 and 15: the repeal takes effect on the day of entry into force. -/
theorem repeal_on_inForce : repeal94_57 = inForce := by decide

/-- Arts. 13(1) and 15: transposition falls 24 months after entry into force. -/
theorem transposition_two_years : inForce.addMonths 24 = transposition := by decide

/-- Art. 16: the addressees of the Directive. -/
inductive Addressee where
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 16: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

/-! ## Definitions (Arts. 1 and 2) -/

/-- Art. 2(d): a provision or instrument, as far as relevant to the definition of the
    international conventions. -/
inductive Provision where
  /-- A chapter of the Annex to SOLAS 74, written as in SOLAS ("II-1", "XI-2"). -/
  | solasChapter (chapter : String)
  /-- The International Convention on Load Lines of 1966. -/
  | loadLines
  /-- MARPOL 73, with its protocols. -/
  | marpol
  /-- A paragraph of part 2 of the IMO Instruments Implementation Code (III Code). -/
  | iiiCode (para : String)
  /-- A section of part 2 of the IMO Code for Recognized Organizations (RO Code). -/
  | roCode (sec : String)
  /-- Another related code, with whether it is of mandatory status in all Member States. -/
  | otherCode (mandatoryInAllMemberStates : Bool)
  deriving DecidableEq, Repr

/-- Helper for Art. 2(d) (Assumption 1): paragraph `p` is paragraph `q` or one of its
    subdivisions. -/
def isUnder (p q : String) : Bool := p == q || p.startsWith (q ++ ".")

/-- Art. 2(d): the excluded paragraphs of part 2 of the III Code. -/
def iiiCodeExcluded : List String := ["16.1", "18.1", "19"]

/-- Art. 2(d): the excluded sections of part 2 of the RO Code. -/
def roCodeExcluded : List String := ["1.1", "1.3", "3.9.3.1", "3.9.3.2", "3.9.3.3"]

/-- Art. 2(d): the provision is part of the "international conventions". -/
def Provision.isInternational : Provision → Bool
  | .solasChapter c => c != "XI-2"
  | .loadLines => true
  | .marpol => true
  | .iiiCode p => !iiiCodeExcluded.any (isUnder p)
  | .roCode s => !roCodeExcluded.any (isUnder s)
  | .otherCode m => m

/-- Arts. 1 and 2(a), (b): a ship as seen by a Member State. -/
structure Ship where
  /-- Art. 2(a): the ship falls within the scope of the international conventions. -/
  withinConventions : Bool := true
  /-- Art. 2(b): registered in a Member State in accordance with its legislation. -/
  registeredInMemberState : Bool := true
  /-- Art. 2(b): flying the flag of that Member State. -/
  flyingMemberStateFlag : Bool := true
  deriving Repr

/-- Art. 2(b): a ship flying the flag of a Member State; any other ship is assimilated to a
    third-country ship. -/
def Ship.memberStateFlag (s : Ship) : Bool := s.registeredInMemberState && s.flyingMemberStateFlag

/-- Arts. 1, 2(a) and 3(2): the flag-State duties of the Directive concern the ship. -/
def Ship.inScope (s : Ship) : Bool := s.withinConventions && s.memberStateFlag

/-- Art. 2(b): a ship registered in a Member State but not flying its flag is assimilated to a
    third-country ship. -/
theorem registered_only_third (s : Ship) (h : s.flyingMemberStateFlag = false) :
    s.memberStateFlag = false := by
  simp [Ship.memberStateFlag, h]

/-- Art. 2(g) (Assumption 2): the organisation is recognised under Regulation 391/2009, its
    request having been granted (Arts. 3 and 4 of that Regulation) and its recognition not
    withdrawn. -/
def recognised (req : ClassificationSocieties.Request) (withdrawn : Bool) : Bool :=
  ClassificationSocieties.decision req == .grant && !withdrawn

/-- Art. 2(g): a recognised organisation meets Annex I to Regulation 391/2009. -/
theorem recognised_meets_annexI (req : ClassificationSocieties.Request) (w : Bool)
    (h : recognised req w = true) : req.annexI.met = true := by
  unfold recognised at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact ClassificationSocieties.grant_meets_annexI req h.1

/-- Art. 2(g) (Assumption 2): a mandatory withdrawal ground under Art. 7(1) of Regulation
    391/2009 ends the recognition. -/
theorem withdrawal_ground_ends (req : ClassificationSocieties.Request)
    (f : ClassificationSocieties.Findings) (h : ClassificationSocieties.mustWithdraw f = true) :
    recognised req (ClassificationSocieties.mustWithdraw f) = false := by
  simp [recognised, h]

/-! ## Entrustment (Art. 3) -/

/-- Art. 3(2): the two ways a Member State entrusts duties. -/
inductive Mode where
  /-- Art. 3(2)(i): authorisation. -/
  | authorise
  /-- Art. 3(2)(ii): reliance. -/
  | relyUpon
  deriving DecidableEq, Repr

/-- Art. 3(2), (3): the duty entrusted. -/
inductive Task where
  /-- Art. 3(2)(i): inspections and surveys related to statutory certificates, including the
      assessment of compliance with the rules of Art. 11(2). -/
  | survey
  /-- Art. 3(2)(i): issue or renewal of the related certificates. -/
  | issueCertificate
  /-- Art. 3(2), third subparagraph: duties for the cargo ship safety radio certificate. -/
  | radioCertificate
  /-- Art. 3(3): certification of specific items of marine equipment. -/
  | equipmentCertification
  deriving DecidableEq, Repr

/-- Art. 3(2): the body to which the duty is entrusted. -/
inductive Body where
  /-- Art. 2(g): a recognised organisation. -/
  | recognisedOrganisation
  /-- Art. 3(2), third subparagraph: a private body, with whether it is recognised by a competent
      administration and whether it has sufficient expertise and qualified personnel for the
      radio-communication safety assessment. -/
  | privateBody (recognisedByAdministration sufficientExpertise : Bool)
  /-- Any other body. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3): the Article concerns the task. -/
def Task.concerned : Task → Bool
  | .equipmentCertification => false
  | _ => true

/-- Art. 3(2) (Assumption 3): the Member State may entrust the task to the body in that mode.
    Tasks outside the Article (Art. 3(3)) are not restricted by it. -/
def mayEntrust : Mode → Task → Body → Bool
  | _, .equipmentCertification, _ => true
  | .relyUpon, .issueCertificate, _ => false
  | _, _, .recognisedOrganisation => true
  | _, .radioCertificate, .privateBody r e => r && e
  | _, _, _ => false

/-- Art. 3(2): the body for an organisation under Regulation 391/2009. -/
def bodyOf (req : ClassificationSocieties.Request) (withdrawn : Bool) : Body :=
  if recognised req withdrawn then .recognisedOrganisation else .other

/-- Art. 3(2): surveys and certificates (other than radio) go only to recognised organisations. -/
theorem only_recognised (m : Mode) (t : Task) (b : Body) (ht : t = .survey ∨ t = .issueCertificate)
    (h : mayEntrust m t b = true) : b = .recognisedOrganisation := by
  rcases ht with rfl | rfl <;> cases m <;> cases b <;> simp_all [mayEntrust]

/-- Art. 3(2), read with Art. 7(1) of Regulation 391/2009: an organisation facing a mandatory
    withdrawal ground can no longer be entrusted with surveys. -/
theorem withdrawn_not_entrusted (req : ClassificationSocieties.Request)
    (f : ClassificationSocieties.Findings) (h : ClassificationSocieties.mustWithdraw f = true)
    (m : Mode) :
    mayEntrust m .survey (bodyOf req (ClassificationSocieties.mustWithdraw f)) = false := by
  simp only [bodyOf, withdrawal_ground_ends req f h]
  cases m <;> rfl

/-- Art. 3(2), third subparagraph: a qualifying private body may handle the cargo ship safety
    radio certificate but no other statutory survey. -/
theorem radio_private_body (m : Mode) :
    mayEntrust m .radioCertificate (.privateBody true true) = true ∧
    mayEntrust m .survey (.privateBody true true) = false := by
  cases m <;> decide

/-- Art. 3(2)(ii) (Assumption 3): reliance never extends to the issue of certificates. -/
theorem rely_no_issue (b : Body) : mayEntrust .relyUpon .issueCertificate b = false := by
  cases b <;> rfl

/-- Art. 3(2), second subparagraph: the first issue of an exemption certificate is valid only with
    the competent administration's approval, whoever surveyed the ship. -/
def exemptionIssueValid (firstIssue approvedByAdministration : Bool) : Bool :=
  !firstIssue || approvedByAdministration

/-- Art. 3(2), second subparagraph: no first exemption certificate without approval. -/
theorem first_exemption_needs_approval : exemptionIssueValid true false = false := rfl

/-- Art. 3(1): the competent administration's enforcement capacity, an input; the Member State
    acts in accordance with the Annex and Appendix to IMO Resolution A.847(20). -/
structure Administration where
  /-- Art. 3(1): appropriate enforcement of the conventions can be ensured. -/
  appropriateEnforcement : Bool := true
  /-- Art. 3(1): action in accordance with IMO Resolution A.847(20). -/
  followsA847 : Bool := true
  deriving Repr

/-- Art. 3(1): the administration complies. -/
def Administration.compliant (a : Administration) : Bool := a.appropriateEnforcement && a.followsA847

/-! ## Refusal of authorisation (Art. 4) -/

/-- Art. 4: the facts relevant to a refusal to authorise an organisation. -/
structure AuthorisationCase where
  /-- Art. 3(2): the organisation is recognised under Regulation 391/2009. -/
  recognised : Bool := true
  /-- Art. 4(2): the organisation is located in a third State. -/
  thirdState : Bool := false
  /-- Art. 4(2), first subparagraph: the Member State requested reciprocal treatment from that
      third State. -/
  reciprocityRequested : Bool := false
  /-- Art. 4(2): the third State grants reciprocal treatment to organisations located in the
      Union. -/
  reciprocityGranted : Bool := false
  /-- Arts. 4(1) and 5 (Assumption 5): the organisation accepts a working relationship meeting
      Art. 5. -/
  art5Agreement : Bool := true
  /-- Arts. 4(1) and 9(1) (Assumption 5): the organisation performs to the satisfaction of the
      competent administration. -/
  art9Satisfactory : Bool := true
  /-- Art. 4(1): the Member State restricts the number of organisations to its needs. -/
  restrictsNumber : Bool := false
  /-- Art. 4(1): the restriction rests on transparent and objective grounds. -/
  transparentObjectiveGrounds : Bool := false
  deriving Repr

/-- Art. 4(2) (Assumption 4): the reciprocity ground. -/
def AuthorisationCase.reciprocityGround (c : AuthorisationCase) : Bool :=
  c.thirdState && c.reciprocityRequested && !c.reciprocityGranted

/-- Art. 4(1): the restriction ground. -/
def AuthorisationCase.numberGround (c : AuthorisationCase) : Bool :=
  c.restrictsNumber && c.transparentObjectiveGrounds

/-- Arts. 3(2) and 4: the Member State may lawfully refuse (or must refuse, if the organisation
    is not recognised) to authorise the organisation. -/
def AuthorisationCase.mayRefuse (c : AuthorisationCase) : Bool :=
  !c.recognised || c.reciprocityGround || !c.art5Agreement || !c.art9Satisfactory ||
    c.numberGround

/-- Art. 4(1): a recognised organisation located in the Union, accepting Art. 5 and performing
    under Art. 9, cannot be refused without a transparent and objective restriction. -/
theorem union_ro_not_refused :
    ({} : AuthorisationCase).mayRefuse = false := rfl

/-- Art. 4(1): a restriction without transparent and objective grounds is no ground. -/
theorem restriction_needs_grounds :
    ({ restrictsNumber := true } : AuthorisationCase).mayRefuse = false := rfl

/-- Art. 4(2) (Assumption 4): without a request by the Member State, location in a third State
    is no ground. -/
theorem third_state_alone (c : AuthorisationCase) (h : c.reciprocityRequested = false) :
    c.reciprocityGround = false := by
  simp [AuthorisationCase.reciprocityGround, h]

/-- Art. 4(2): a third State refusing reciprocity after the Member State's request is a ground. -/
theorem reciprocity_refused :
    ({ thirdState := true, reciprocityRequested := true } : AuthorisationCase).mayRefuse = true :=
  rfl

/-- Art. 4(2): granting reciprocity never creates a ground for refusal. -/
theorem reciprocity_granted_mono (c : AuthorisationCase)
    (h : ({ c with reciprocityGranted := true } : AuthorisationCase).mayRefuse = true) :
    c.mayRefuse = true := by
  obtain ⟨r, t, rq, rg, a5, a9, rn, tg⟩ := c
  revert h
  cases r <;> cases t <;> cases rq <;> cases rg <;> cases a5 <;> cases a9 <;> cases rn <;>
    cases tg <;> decide

/-! ## Working relationship (Art. 5) -/

/-- Art. 5(2)(b)(ii): the minimum cap for personal injury or death, EUR 4 million in cents. -/
def minPersonalCap : Nat := 400_000_000

/-- Art. 5(2)(b)(iii): the minimum cap for loss of or damage to property, EUR 2 million in
    cents. -/
def minPropertyCap : Nat := 200_000_000

/-- Art. 5(2)(b)(ii), (iii): the caps a Member State sets, if any (`none`: unlimited). -/
structure Caps where
  /-- Art. 5(2)(b)(ii): cap for personal injury or death. -/
  personal : Option Nat := none
  /-- Art. 5(2)(b)(iii): cap for loss of or damage to property. -/
  property : Option Nat := none
  deriving Repr

/-- Art. 5(2)(b)(ii), (iii): the caps respect the minimum amounts. -/
def Caps.lawful (c : Caps) : Bool :=
  c.personal.all (fun m => decide (minPersonalCap ≤ m)) &&
    c.property.all (fun m => decide (minPropertyCap ≤ m))

/-- Art. 5(2)(b): the degree of fault proved in the court of law against the organisation. -/
inductive Fault where
  /-- Art. 5(2)(b)(i): wilful act or omission or gross negligence. -/
  | wilfulOrGross
  /-- Art. 5(2)(b)(ii), (iii): negligent or reckless act or omission. -/
  | negligentOrReckless
  /-- No such fault proved. -/
  | notProved
  deriving DecidableEq, Repr

/-- Art. 5(2)(b): the head of damage. -/
inductive Damage where
  /-- Personal injury or death. -/
  | personal
  /-- Loss of or damage to property. -/
  | property
  deriving DecidableEq, Repr

/-- Art. 5(2)(b): a claim of the administration against the organisation after a marine
    casualty. -/
structure Claim where
  /-- Art. 5(2)(b): liability finally and definitely imposed on the administration by a court of
      law or in arbitration, with a requirement to compensate the injured parties. -/
  finallyImposed : Bool := true
  /-- Art. 5(2)(b): the fault proved. -/
  fault : Fault
  /-- Art. 5(2)(b): the head of damage. -/
  damage : Damage
  /-- Art. 5(2)(b): the part of the loss, damage, injury or death caused by the organisation, as
      decided by the court, in cents. -/
  attributed : Nat
  deriving Repr

/-- Art. 5(2)(b)(ii), (iii): the cap that applies to a head of damage. -/
def Caps.forDamage (c : Caps) : Damage → Option Nat
  | .personal => c.personal
  | .property => c.property

/-- Art. 5(2)(b) (Assumption 6): the financial compensation the administration is entitled to. -/
def compensation (caps : Caps) (cl : Claim) : Nat :=
  if cl.finallyImposed then
    match cl.fault with
    | .wilfulOrGross => cl.attributed
    | .negligentOrReckless =>
      match caps.forDamage cl.damage with
      | none => cl.attributed
      | some m => min cl.attributed m
    | .notProved => 0
  else 0

/-- Art. 5(2)(b): the compensation never exceeds the part caused by the organisation. -/
theorem compensation_le_attributed (caps : Caps) (cl : Claim) :
    compensation caps cl ≤ cl.attributed := by
  unfold compensation
  split
  · split
    · exact Nat.le_refl _
    · split
      · exact Nat.le_refl _
      · exact Nat.min_le_left _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- Art. 5(2)(b)(i): for wilful acts or gross negligence the compensation is not capped. -/
theorem wilful_uncapped (caps : Caps) (d : Damage) (a : Nat) :
    compensation caps { fault := .wilfulOrGross, damage := d, attributed := a } = a := rfl

/-- Helper for Art. 5(2)(b)(ii), (iii): a cap of at least `floor` yields at least
    `min a floor`. -/
theorem min_floor (a m floor : Nat) (h : floor ≤ m) : min a floor ≤ min a m := by
  simp only [Nat.min_def]
  split <;> split <;> omega

/-- Art. 5(2)(b)(ii): with lawful caps, the administration recovers at least the first
    EUR 4 million for personal injury or death caused by negligence. -/
theorem personal_floor (caps : Caps) (h : caps.lawful = true) (a : Nat) :
    min a minPersonalCap ≤
      compensation caps { fault := .negligentOrReckless, damage := .personal, attributed := a } := by
  simp only [compensation, Caps.forDamage, ite_true]
  unfold Caps.lawful at h
  cases hp : caps.personal with
  | none => exact Nat.min_le_left _ _
  | some m =>
    rw [hp] at h
    simp only [Option.all, Bool.and_eq_true, decide_eq_true_eq] at h
    exact min_floor a m minPersonalCap h.1

/-- Art. 5(2)(b)(iii): with lawful caps, the administration recovers at least the first
    EUR 2 million for property damage caused by negligence. -/
theorem property_floor (caps : Caps) (h : caps.lawful = true) (a : Nat) :
    min a minPropertyCap ≤
      compensation caps { fault := .negligentOrReckless, damage := .property, attributed := a } := by
  simp only [compensation, Caps.forDamage, ite_true]
  unfold Caps.lawful at h
  cases hp : caps.property with
  | none => exact Nat.min_le_left _ _
  | some m =>
    rw [hp] at h
    cases hq : caps.personal <;>
      simp only [hq, Option.all, Bool.and_eq_true, decide_eq_true_eq, Bool.true_and] at h <;>
      first
      | exact min_floor a m minPropertyCap h
      | exact min_floor a m minPropertyCap h.2

/-- Art. 5(2)(b)(iii): counterexample to full recovery: a lawful EUR 2 million cap on a
    EUR 3 million property loss caused by negligence leaves EUR 1 million unrecovered. -/
theorem property_cap_bites :
    compensation { property := some minPropertyCap }
      { fault := .negligentOrReckless, damage := .property, attributed := 300_000_000 } =
      200_000_000 := rfl

/-- Art. 5(2)(b)(ii): a EUR 3 million cap for personal injury is unlawful. -/
theorem personal_cap_too_low : ({ personal := some 300_000_000 } : Caps).lawful = false := rfl

/-- Art. 5(2)(b): the compensation grows with the part caused by the organisation. -/
theorem compensation_mono (caps : Caps) (f : Fault) (d : Damage) (i : Bool) {a b : Nat}
    (h : a ≤ b) :
    compensation caps { finallyImposed := i, fault := f, damage := d, attributed := a } ≤
      compensation caps { finallyImposed := i, fault := f, damage := d, attributed := b } := by
  simp only [compensation]
  cases i <;> cases f <;> simp only [ite_true, ite_false, Bool.false_eq_true] <;>
    first
    | exact Nat.le_refl _
    | exact h
    | (cases caps.forDamage d <;> simp only [Nat.min_def] <;> (try split) <;> (try split) <;> omega)

/-- Art. 5(2): the written agreement (or equivalent legal arrangements) of the working
    relationship. -/
structure Agreement where
  /-- Art. 5(2): formalised written agreement or equivalent legal arrangements. -/
  writtenOrEquivalent : Bool := true
  /-- Art. 5(2): non-discriminatory. -/
  nonDiscriminatory : Bool := true
  /-- Art. 5(2): sets out the specific duties and functions assumed. -/
  dutiesSetOut : Bool := true
  /-- Art. 5(2)(a): the provisions of Appendix II of IMO Resolution A.739(18). -/
  a739AppendixII : Bool := true
  /-- Art. 5(2)(b): the financial liability provisions of points (i) to (iii). -/
  liabilityProvisions : Bool := true
  /-- Art. 5(2)(b)(ii), (iii): the caps chosen by the Member State. -/
  caps : Caps := {}
  /-- Art. 5(2)(c): periodical audit by the administration or an impartial external body, as
      referred to in Art. 9(1). -/
  periodicalAudit : Bool := true
  /-- Art. 5(2)(d): possibility of random and detailed inspections of ships. -/
  randomInspections : Bool := true
  /-- Art. 5(2)(e): compulsory reporting on the classed fleet, changes, suspensions and
      withdrawals of class. -/
  fleetReporting : Bool := true
  /-- Art. 5(3): the agreement requires local representation. -/
  requiresLocalRepresentation : Bool := false
  deriving Repr

/-- Art. 5(2): the agreement contains at least the mandatory provisions. -/
def Agreement.compliant (a : Agreement) : Bool :=
  a.writtenOrEquivalent && a.nonDiscriminatory && a.dutiesSetOut && a.a739AppendixII &&
    a.liabilityProvisions && a.caps.lawful && a.periodicalAudit && a.randomInspections &&
    a.fleetReporting

/-- Art. 5(3): a local representation with legal personality under the law of the Member State
    and subject to its courts may satisfy a local representation requirement. -/
def qualifyingLocalEntity (legalPersonality subjectToNationalCourts : Bool) : Bool :=
  legalPersonality && subjectToNationalCourts

/-- Art. 5(3): the local representation requirement, if any, is met. -/
def localRepresentationOk (a : Agreement) (hasLocalRepresentation : Bool) : Bool :=
  !a.requiresLocalRepresentation || hasLocalRepresentation

/-- Art. 5(1), (4): the working relationship set out by a Member State that took an Art. 3(2)
    decision. -/
structure WorkingRelationship where
  /-- Art. 5(2): the agreement. -/
  agreement : Agreement := {}
  /-- Art. 5(3): the organisation has a local representation. -/
  hasLocalRepresentation : Bool := false
  /-- Art. 5(4): precise information provided to the Commission. -/
  commissionInformed : Bool := true
  deriving Repr

/-- Arts. 5(1) to (4): the working relationship complies. -/
def WorkingRelationship.compliant (w : WorkingRelationship) : Bool :=
  w.agreement.compliant && localRepresentationOk w.agreement w.hasLocalRepresentation &&
    w.commissionInformed

/-- Art. 5(2)(b): an agreement with an unlawful cap does not comply, whatever else it says. -/
theorem low_cap_noncompliant (a : Agreement) (h : a.caps.lawful = false) :
    a.compliant = false := by
  simp [Agreement.compliant, h]

/-! ## Committee and delegated acts (Arts. 5a, 6 and 7) -/

/-- Art. 6(2): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 6(2): the same three months as Art. 12(3) of Regulation 391/2009. -/
theorem councilPeriod_same :
    councilPeriodMonths = ClassificationSocieties.councilPeriodMonths := rfl

/-- Art. 5a(2): start of the delegation, 26 July 2019 (Regulation 2019/1243, which inserted the
    same date into Art. 14a(2) of Regulation 391/2009). -/
def delegationStart : Date := ClassificationSocieties.delegationStart

/-- Art. 5a(2): end of the `k`-th five-year period (from 0), tacit extensions included. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 5a(2): the Commission's report, nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 5a(2): the last date to oppose the extension, three months before the end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 5a(2): the first period ended on 26 July 2024; report by 26 October 2023, opposition
    by 26 April 2024. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline 0 = ⟨2024, 4, 26⟩ := by
  decide

/-- Art. 5a(2): the dates coincide with those of Art. 14a(2) of Regulation 391/2009. -/
theorem same_as_391 (k : Nat) :
    delegationPeriodEnd k = ClassificationSocieties.delegationPeriodEnd k := rfl

/-- Art. 5a(3): a revocation takes effect the day following its publication, or at the later date
    specified. -/
def revocationEffective (publishedOn : Date) (later : Option Date) : Date :=
  match later with
  | some d => if publishedOn.addDays 1 ≤ d then d else publishedOn.addDays 1
  | none => publishedOn.addDays 1

/-- Art. 5a(3): a revocation never takes effect on the day of publication. -/
theorem revocation_after (p : Date) (l : Option Date) :
    p < revocationEffective p l := by
  have h1 : p.toDays < (p.addDays 1).toDays := by
    simp only [Date.addDays, (Date.ofDays_spec _).2]; omega
  unfold revocationEffective
  cases l with
  | none => exact h1
  | some d =>
    simp only
    split
    · next hd => exact Nat.lt_of_lt_of_le h1 hd
    · exact h1

/-- Art. 5a(6): end of the objection period, two months after notification, four if extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  ClassificationSocieties.objectionPeriodEnd notified extended

/-- Art. 7(1): the purpose of a delegated act. -/
inductive DelegatedPurpose where
  /-- Art. 7(1)(a): incorporate an amendment to the conventions, codes or resolutions of
      Art. 2(d), 3(1) or 5(2), with whether it has entered into force. -/
  | incorporate (enteredIntoForce : Bool)
  /-- Art. 7(1)(b): alter the amounts of Art. 5(2)(b)(ii) and (iii). -/
  | alterAmounts
  /-- Any other purpose, for instance broadening the scope. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(1): the delegated act stays within the delegation. -/
def DelegatedPurpose.allowed : DelegatedPurpose → Bool
  | .incorporate e => e
  | .alterAmounts => true
  | .other => false

/-! ## Suspension and withdrawal (Art. 8) -/

/-- Art. 8: a Member State's decision on an authorisation. -/
structure Art8Decision where
  /-- Art. 8: the Member State considers that the organisation can no longer be authorised. -/
  noLongerAuthorisable : Bool
  /-- Art. 8: Annex I to Regulation 391/2009 as met by the organisation (irrelevant). -/
  annexI : ClassificationSocieties.AnnexI := {}
  /-- Art. 8: the Commission and the other Member States are informed. -/
  informed : Bool := true
  /-- Art. 8: without delay. -/
  withoutDelay : Bool := true
  /-- Art. 8: with substantiated reasons. -/
  substantiated : Bool := true
  deriving Repr

/-- Art. 8: the Member State may suspend or withdraw the authorisation. -/
def Art8Decision.maySuspendOrWithdraw (d : Art8Decision) : Bool := d.noLongerAuthorisable

/-- Art. 8: the information duty is met. -/
def Art8Decision.procedureOk (d : Art8Decision) : Bool :=
  d.informed && d.withoutDelay && d.substantiated

/-- Art. 8: "notwithstanding the minimum criteria": an organisation meeting Annex I can still be
    suspended. -/
theorem annexI_no_shield :
    ({} : ClassificationSocieties.AnnexI).met = true ∧
    ({ noLongerAuthorisable := true } : Art8Decision).maySuspendOrWithdraw = true := by
  decide

/-! ## Monitoring and reports (Arts. 9 and 12) -/

/-- Art. 9(2) (Assumption 7): the next monitoring is due 24 months after the last (or after the
    authorisation). -/
def monitoringDue (last : Date) : Date := ClassificationSocieties.nextAssessmentDue last

/-- Art. 9(2): a chain of dates (authorisation, then monitorings) has no gap above two years. -/
def monitoringCompliant (ds : List Date) : Bool := ClassificationSocieties.scheduleCompliant ds

/-- Art. 9(2): every organisation acting on behalf of the Member State is monitored. -/
def allMonitored (schedules : List (List Date)) : Bool := schedules.all monitoringCompliant

/-- Art. 9(2): the report is due by 31 March of the year following the monitoring. -/
def reportDeadline (monitored : Date) : Date := ⟨monitored.year + 1, 3, 31⟩

/-- Art. 9(2): the report was provided in time. -/
def reportOnTime (monitored sent : Date) : Bool := decide (sent ≤ reportDeadline monitored)

/-- Art. 9(2): the report deadline is a valid date. -/
theorem reportDeadline_valid (d : Date) : (reportDeadline d).Valid := by
  simp [reportDeadline, Date.Valid, daysInMonth]

/-- Art. 9(2): the report deadline falls after the monitoring. -/
theorem monitored_lt_reportDeadline (d : Date) (hd : d.Valid) : d < reportDeadline d := by
  apply Date.toDays_lt_of_key_lt hd (reportDeadline_valid d)
  have h1 := hd.2.2.1
  have h2 := hd.2.2.2.2
  have h3 := daysInMonth_le d.year d.month
  simp only [Date.key, reportDeadline]
  omega

/-- Art. 9(2): a later monitoring year never brings the report deadline forward. -/
theorem reportDeadline_mono {a b : Date} (h : a.year ≤ b.year) :
    reportDeadline a ≤ reportDeadline b := by
  apply Date.toDays_le_of_key_le (reportDeadline_valid a) (reportDeadline_valid b)
  simp only [Date.key, reportDeadline]
  omega

/-- Art. 9(2): a monitoring in January leaves fourteen months to report; counterexample to a
    fixed delay after the monitoring. -/
theorem report_delay_varies :
    reportDeadline ⟨2025, 1, 10⟩ = ⟨2026, 3, 31⟩ ∧ reportDeadline ⟨2025, 12, 20⟩ = ⟨2026, 3, 31⟩ :=
  ⟨rfl, rfl⟩

/-- Art. 12: the Commission informs the Parliament and the Council on a biennial basis
    (Assumption 7: at most 24 months apart), reusing the Art. 9(2) schedule. -/
def commissionInformationCompliant (ds : List Date) : Bool := monitoringCompliant ds

/-! ## Port State reports (Art. 10) -/

/-- Art. 10: findings of a port State inspection. -/
structure PortStateFinding where
  /-- Art. 10: valid statutory certificates issued by a recognised organisation on behalf of a
      flag State. -/
  statutoryCertificateByRO : Bool := false
  /-- Art. 10: the ship does not fulfil the relevant requirements of the conventions. -/
  shipNonCompliant : Bool := false
  /-- Art. 10: the ship carries a valid class certificate. -/
  validClassCertificate : Bool := false
  /-- Art. 10: failure of the ship relating to items covered by that certificate. -/
  failureOnClassItems : Bool := false
  /-- Art. 10: the ship represents a serious threat to safety and the environment. -/
  seriousThreat : Bool := false
  /-- Art. 10: evidence of particularly negligent behaviour of the recognised organisation. -/
  particularlyNegligent : Bool := false
  deriving Repr

/-- Art. 10: one of the two kinds of case. -/
def PortStateFinding.relevantCase (f : PortStateFinding) : Bool :=
  (f.statutoryCertificateByRO && f.shipNonCompliant) ||
    (f.validClassCertificate && f.failureOnClassItems)

/-- Art. 10: the case must be reported (only serious or particularly negligent cases). -/
def PortStateFinding.mustReport (f : PortStateFinding) : Bool :=
  f.relevantCase && (f.seriousThreat || f.particularlyNegligent)

/-- Art. 10: who is told. -/
inductive Recipient where
  | commission | otherMemberStates | flagState | recognisedOrganisation
  deriving DecidableEq, Repr

/-- Art. 10: the Commission and the other Member States receive the report, the flag State is
    informed and the organisation is advised at the time of the initial inspection. -/
def PortStateFinding.recipients (f : PortStateFinding) : List Recipient :=
  if f.mustReport then [.commission, .otherMemberStates, .flagState, .recognisedOrganisation]
  else []

/-- Art. 10: a non-compliant ship that is not a serious threat, without particular negligence,
    is not reported (counterexample to reporting every non-compliance). -/
theorem minor_not_reported :
    ({ statutoryCertificateByRO := true, shipNonCompliant := true } : PortStateFinding).mustReport
      = false := rfl

/-- Art. 10: a reported case always reaches the organisation. -/
theorem reported_advises_ro (f : PortStateFinding) (h : f.mustReport = true) :
    Recipient.recognisedOrganisation ∈ f.recipients := by
  simp [PortStateFinding.recipients, h]

/-! ## Rules for ships (Art. 11) -/

/-- Art. 11(2) (Assumption 8): national rules considered equivalent may be used. -/
def mayUseEquivalentRules (notifiedImmediately objected heldNotEquivalent : Bool) : Bool :=
  notifiedImmediately && !(objected && heldNotEquivalent)

/-- Art. 11(1), (2): the ship's design, construction, equipment and maintenance follow the rules
    of a recognised organisation or permitted equivalent rules. -/
def shipRulesOk (followsRORules usesEquivalent notified objected heldNotEquivalent : Bool) :
    Bool :=
  followsRORules || (usesEquivalent && mayUseEquivalentRules notified objected heldNotEquivalent)

/-- Art. 11(2): rules not notified can never be used. -/
theorem unnotified_rules (o e : Bool) : mayUseEquivalentRules false o e = false := rfl

/-- Art. 11(2) (Assumption 8): an objection alone, without the regulatory procedure holding the
    rules not equivalent, does not bar them. -/
theorem objection_alone : mayUseEquivalentRules true true false = true := rfl

/-! ## Non-vacuity -/

/-- Art. 5(2)(b): a working relationship with caps at the minimum amounts. -/
def minimumCapsRelationship : WorkingRelationship :=
  { agreement := { caps := { personal := some minPersonalCap, property := some minPropertyCap } } }

/-- Arts. 2(g), 3(2), 5 and 9(2), witness: an organisation recognised under Regulation
    391/2009, in a compliant working relationship with EUR 4 and 2 million caps, entrusted
    with surveys, monitored in 2024 and 2026 and reported on by 31 March 2027. -/
theorem witness :
    recognised {} false = true ∧
    mayEntrust .authorise .survey (bodyOf {} false) = true ∧
    minimumCapsRelationship.compliant = true ∧
    monitoringCompliant [⟨2023, 3, 1⟩, ⟨2024, 9, 1⟩, ⟨2026, 6, 30⟩] = true ∧
    reportOnTime ⟨2026, 6, 30⟩ ⟨2027, 3, 31⟩ = true := by
  decide

/-! ## Subject matter, amendments, suspension, port State reports, flag State rules and
information (Arts. 1, 7, 8, 10, 11 and 12), completed -/

/-- Art. 1: the Directive covers the relationship of Member States with organisations for the
    inspection, survey and certification of ships under the international conventions on safety
    and pollution prevention, including hull, machinery and electrical and control installation
    requirements. -/
def subjectMatterItems : List String :=
  ["inspection", "survey", "certification", "hull", "machinery",
    "electrical and control installations"]

/-- Art. 7(1)(a) and (b): delegated acts may incorporate convention amendments already in force
    and alter the liability amounts of Art. 5(2)(b)(ii) and (iii), never broadening the scope. -/
def delegatedAmendmentOk (conventionAmendmentInForce alterAmounts broadensScope : Bool) : Bool :=
  (conventionAmendmentInForce || alterAmounts) && !broadensScope

/-- Art. 7(1)(a): an amendment not yet in force cannot be incorporated. -/
theorem not_in_force_excluded : delegatedAmendmentOk false false false = false := rfl

/-- Art. 7(1): no delegated act may broaden the scope. -/
theorem no_broadening : delegatedAmendmentOk true true true = false := rfl

/-- Art. 7(2): amendments may be excluded from the Directive under Art. 5 of Regulation
    2099/2002 (the COSS conformity check). -/
def amendmentApplies (excludedUnderCOSS : Bool) : Bool := !excludedUnderCOSS

/-- Art. 8: a Member State may suspend or withdraw an authorisation it considers no longer
    justified, notwithstanding the minimum criteria, informing the Commission and the other
    Member States without delay with substantiated reasons. -/
structure Suspension where
  considersUnfit : Bool
  informedWithoutDelay : Bool
  reasonsGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 8: the suspension is lawful when the State considers the organisation unfit, and the
    information duty is met with reasons. -/
def Suspension.lawful (s : Suspension) : Bool :=
  s.considersUnfit && s.informedWithoutDelay && s.reasonsGiven

/-- Art. 8: an unreasoned suspension fails the information duty. -/
theorem unreasoned_fails : Suspension.lawful ⟨true, true, false⟩ = false := rfl

/-- Art. 10: a port State reports a case only if the ship is a serious threat to safety and the
    environment, or shows particularly negligent behaviour of the organisation; the organisation
    is advised at the initial inspection. -/
def portStateReports (deficientCertificateOrClassFailure seriousThreat negligent : Bool) : Bool :=
  deficientCertificateOrClassFailure && (seriousThreat || negligent)

/-- Art. 10: a minor deficiency without serious threat or negligence is not reported. -/
theorem minor_deficiency_not_reported : portStateReports true false false = false := rfl

/-- Art. 10: a serious threat is reported. -/
theorem serious_reported : portStateReports true true false = true := rfl

/-- Art. 11(1): flag ships follow the rules of a recognised organisation; Art. 11(2): equivalent
    national rules may be used only if notified immediately and not objected to and held
    non-equivalent through the regulatory procedure. -/
def flagRulesOk (orgRules nationalEquivalent notified heldNotEquivalent : Bool) : Bool :=
  orgRules || (nationalEquivalent && notified && !heldNotEquivalent)

/-- Art. 11(2): national rules held not equivalent cannot be used. -/
theorem non_equivalent_refused : flagRulesOk false true true true = false := rfl

/-- Art. 11(3): Member States cooperate with their organisations towards a consistent
    interpretation of the conventions. -/
def cooperationDuty : Bool := true

/-- Art. 12: the Commission informs the Parliament and the Council every two years: after a
    report in year `y`, the next is due in `y + 2`. -/
def nextProgressReport (y : Nat) : Nat := y + 2

/-- Art. 12: biennial reports from 2010 give 2012 and 2014. -/
theorem biennial_reports : nextProgressReport 2010 = 2012 ∧ nextProgressReport 2012 = 2014 :=
  ⟨rfl, rfl⟩

end EuLaw.Transport.RecognisedOrganisations
