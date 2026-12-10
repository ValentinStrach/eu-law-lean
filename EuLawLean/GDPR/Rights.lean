import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2016/679 (GDPR): rights of the data subject, Arts. 12 and 15 to 22

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, text retrieved from
CELLAR on 10 December 2026. No act amending Regulation 2016/679 had been adopted at that date
(CELLAR lists no amending act; EUR-Lex lists only corrigenda).

Related acts, not changing the articles modelled here:
* Regulation (EU) 2025/2518 of 26 November 2025 laying down additional procedural rules on the
  enforcement of Regulation (EU) 2016/679 (OJ L, 2025/2518, 12.12.2025,
  <https://eur-lex.europa.eu/eli/reg/2025/2518/oj>) applies from 2 April 2027 and governs complaint
  handling and cross-border investigations; it does not amend the GDPR.
* The Digital Omnibus proposal COM(2025) 837 of 19 November 2025 (procedure 2025/0360(COD)) would
  replace Art. 12(5), allowing a fee or refusal also for access requests made by a data subject
  who "abuses the rights conferred by this regulation for purposes other than the protection of
  their data", and would rewrite Art. 22(1)-(2) as a permission ("may be based solely on
  automated processing ... only where") with point (a) applying "regardless of whether the
  decision could be taken otherwise than by solely automated means". Status: the Council adopted
  its negotiating mandate on 21 October 2026; the Parliament (LIBE and ITRE) had no mandate and no
  trilogue had started (Legislative Train, updated 20 November 2026,
  <https://www.europarl.europa.eu/legislative-train/spotlight-JD26/file-digital-package>). Not
  adopted, not modelled.

## Art. 12: modalities

* Art. 12(3): information on action taken on a request under Arts. 15 to 22 is given without
  undue delay and in any event within one month of receipt. The period may be extended by two
  further months where necessary, taking into account the complexity and number of the requests;
  the data subject is informed of the extension, with the reasons, within one month of receipt.
* Art. 12(4): if the controller does not take action, it informs the data subject without delay
  and at the latest within one month of receipt of the reasons and of the possibility of a
  complaint and a judicial remedy. This period cannot be extended.
* Art. 12(5): actions are free of charge. For manifestly unfounded or excessive requests, in
  particular repetitive ones, the controller may (a) charge a reasonable fee or (b) refuse to act;
  it bears the burden of demonstrating that character.

## Time limits

EDPB Guidelines 01/2022 on data subject rights: right of access, version 2.1 adopted
28 March 2023
(<https://www.edpb.europa.eu/system/files/2023-04/edpb_guidelines_202201_data_subject_rights_access_v2_en.pdf>),
paras. 159 to 161: the period runs from receipt through an official channel and is calculated
under Regulation (EEC, Euratom) No 1182/71 (Example 32: received 5 March, due 5 April; Example
33: received 31 August, due 30 September); if the last day is a weekend or public holiday, the
controller has until the next working day. This is `EuLaw.Time.Reg1182_71.periodEnd` with a
period in months.

Assumptions:
* "Extended by two further months" is read as a single period of three months from receipt
  (`Period.months 3`), not as two months added to the end of the first month after Art. 3(4) of
  Regulation 1182/71 (that reading could end later, after a weekend shift of the first month).
* Whether an extension is "necessary" (complexity and number of requests), whether a request is
  manifestly unfounded or excessive (demonstrated by the controller), and the facts behind every
  ground and exception of Arts. 17, 18, 21 and 22 are inputs.
* An extension notified late, or without necessity, has no effect: the one-month deadline applies.
* Suspension of the period while the controller asks for identity information (Art. 12(6), EDPB
  01/2022 para. 159) is not modelled: the receipt date is the date from which the period runs.
* Art. 20(1)(a) covers processing "based on consent pursuant to point (a) of Article 6(1) or
  point (a) of Article 9(2)": a processing whose Art. 9(2) condition is explicit consent is
  treated as consent-based, whatever its Art. 6(1) basis.

Not modelled: Arts. 13 and 14 (information); Art. 12(1), (2), (6) to (8); Art. 15(2) (transfer
safeguards); Art. 17(2) (informing other controllers); Art. 19 (notification of recipients);
Art. 21(4) and (5); restrictions under Art. 23; Arts. 85 to 89 derogations other than those
named in Arts. 17(3), 21(6).
-/

namespace EuLaw.GDPR.Rights

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.LawfulBasis (Basis Art9Condition)

/-! ## Art. 12: requests and deadlines -/

/-- The rights of Arts. 15 to 22 to which Art. 12(3) to (5) apply. -/
inductive Right where
  | access          -- Art. 15
  | rectification   -- Art. 16
  | erasure         -- Art. 17
  | restriction     -- Art. 18
  | portability     -- Art. 20
  | objection       -- Art. 21
  | automatedDecision -- Art. 22
  deriving DecidableEq, Repr

/-- A request by a data subject. -/
structure Request where
  right : Right
  /-- Art. 12(3): date of receipt through one of the controller's channels. -/
  receipt : Date
  /-- Art. 12(3): an extension is necessary given the complexity and number of requests. -/
  extensionNecessary : Bool := false
  /-- Art. 12(3): date on which the data subject was informed of the extension and its reasons. -/
  extensionNotice : Option Date := none
  /-- Art. 12(5): manifestly unfounded or excessive, as demonstrated by the controller. -/
  manifestlyUnfoundedOrExcessive : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(3) first sentence and 12(4): day number of the last day of the one-month period. -/
def oneMonthDeadline (hol : List Date) (r : Request) : Nat :=
  periodEnd hol r.receipt (.months 1)

/-- Art. 12(3) second and third sentences: the extension is lawful if it is necessary and the
    data subject is informed within one month of receipt. -/
def extensionLawful (hol : List Date) (r : Request) : Bool :=
  r.extensionNecessary &&
    match r.extensionNotice with
    | some d => decide (d.toDays ≤ oneMonthDeadline hol r)
    | none => false

/-- Art. 12(3): day number of the last day for informing the data subject of action taken. -/
def deadline (hol : List Date) (r : Request) : Nat :=
  if extensionLawful hol r then periodEnd hol r.receipt (.months 3) else oneMonthDeadline hol r

/-- The same, as a date. -/
def deadlineDate (hol : List Date) (r : Request) : Date := Date.ofDays (deadline hol r)

/-- Art. 12(4): the last day for informing the data subject that no action is taken. -/
def noActionDeadline (hol : List Date) (r : Request) : Nat := oneMonthDeadline hol r

/-- Art. 12(3): a reply given on `answered` is in time. -/
def onTime (hol : List Date) (r : Request) (answered : Date) : Bool :=
  decide (answered.toDays ≤ deadline hol r)

/-- Art. 12(5): how the controller may respond. -/
inductive Response where
  /-- Act on the request, free of charge. -/
  | act
  /-- Art. 12(5)(a): act against a reasonable fee. -/
  | actForFee
  /-- Art. 12(5)(b): refuse to act (with the Art. 12(4) information). -/
  | refuse
  deriving DecidableEq, Repr

/-- Art. 12(5): the responses open to the controller. -/
def allowedResponses (r : Request) : List Response :=
  if r.manifestlyUnfoundedOrExcessive then [.act, .actForFee, .refuse] else [.act]

/-! ## Art. 15: access -/

/-- Art. 15(3): the controller may charge a reasonable fee for the `n`-th copy (counting from 1)
    only for further copies; the first copy is free (subject to Art. 12(5)). -/
def copyMayBeCharged (r : Request) (n : Nat) : Bool :=
  n ≥ 2 || r.manifestlyUnfoundedOrExcessive

/-- Art. 15(1)(a)-(h): the information that accompanies access to the data. -/
inductive AccessInfo where
  | a_purposes | b_categories | c_recipients | d_storagePeriod | e_otherRights
  | f_complaint | g_source | h_automatedDecisions
  deriving DecidableEq, Repr

/-- Art. 15(1): the information due; (g) only where the data were not collected from the data
    subject. -/
def accessInfoDue (collectedFromSubject : Bool) : List AccessInfo :=
  [.a_purposes, .b_categories, .c_recipients, .d_storagePeriod, .e_otherRights, .f_complaint] ++
    (if collectedFromSubject then [] else [.g_source]) ++ [.h_automatedDecisions]

/-! ## Art. 16: rectification -/

/-- Art. 16: inaccurate data are rectified; incomplete data are completed, having regard to the
    purposes of the processing (`completionRelevant`). -/
def rectificationDue (inaccurate incomplete completionRelevant : Bool) : Bool :=
  inaccurate || (incomplete && completionRelevant)

/-! ## Art. 17: erasure -/

/-- Art. 17(1): grounds for erasure. -/
inductive ErasureGround where
  /-- (a) no longer necessary for the purposes. -/
  | a_noLongerNecessary
  /-- (b) consent (Art. 6(1)(a) or 9(2)(a)) withdrawn and no other legal ground. -/
  | b_consentWithdrawn
  /-- (c) objection under Art. 21(1) without overriding grounds, or under Art. 21(2). -/
  | c_objection
  /-- (d) unlawful processing. -/
  | d_unlawful
  /-- (e) erasure required by a legal obligation in Union or Member State law. -/
  | e_legalObligation
  /-- (f) data collected in relation to an information society service offered to a child
      (Art. 8(1)). -/
  | f_childISS
  deriving DecidableEq, Repr

/-- Art. 17(3): processing necessary for these purposes excludes Art. 17(1) and (2). -/
inductive ErasureException where
  /-- (a) freedom of expression and information. -/
  | a_expression
  /-- (b) legal obligation requiring processing, or public task or official authority. -/
  | b_legalObligationOrPublicTask
  /-- (c) public interest in public health (Art. 9(2)(h), (i) and 9(3)). -/
  | c_publicHealth
  /-- (d) archiving, research or statistics under Art. 89(1), where erasure would seriously
      impair them. -/
  | d_archivingResearch
  /-- (e) establishment, exercise or defence of legal claims. -/
  | e_legalClaims
  deriving DecidableEq, Repr

/-- Art. 17(1) and (3): the controller must erase. -/
def erasureDue (grounds : List ErasureGround) (exceptions : List ErasureException) : Bool :=
  !grounds.isEmpty && exceptions.isEmpty

/-! ## Art. 18: restriction -/

/-- Art. 18(1): grounds for restriction. -/
inductive RestrictionGround where
  /-- (a) accuracy contested, while the controller verifies it. -/
  | a_accuracyContested
  /-- (b) unlawful processing, and the data subject asks for restriction instead of erasure. -/
  | b_unlawfulRestrictionPreferred
  /-- (c) no longer needed by the controller but required by the data subject for legal claims. -/
  | c_neededForClaims
  /-- (d) objection under Art. 21(1) pending verification of the controller's grounds. -/
  | d_objectionPending
  deriving DecidableEq, Repr

/-- Art. 18(1): restriction is due if one ground applies. -/
def restrictionDue (grounds : List RestrictionGround) : Bool := !grounds.isEmpty

/-- Art. 18(2): uses of restricted data. -/
inductive RestrictedUse where
  | storage | withConsent | legalClaims | protectOthersRights | importantPublicInterest
  | other
  deriving DecidableEq, Repr

/-- Art. 18(2): only storage and the listed uses remain permitted. -/
def permittedWhileRestricted : RestrictedUse → Bool
  | .other => false
  | _ => true

/-! ## Art. 20: portability -/

/-- The facts relevant to Art. 20. -/
structure PortabilityCase where
  /-- The Art. 6(1) basis of the processing. -/
  basis : Basis
  /-- The Art. 9(2) condition, for special categories of data. -/
  art9 : Option Art9Condition := none
  /-- Art. 20(1)(b): processing carried out by automated means. -/
  automated : Bool
  /-- Art. 20(1): data "which he or she has provided to a controller". -/
  providedBySubject : Bool := true
  deriving DecidableEq, Repr

/-- Art. 20(1)(a): consent (Art. 6(1)(a) or 9(2)(a)) or contract (Art. 6(1)(b)). -/
def PortabilityCase.consentOrContract (c : PortabilityCase) : Bool :=
  c.basis == .a_consent || c.basis == .b_contract || c.art9 == some .a_explicitConsent

/-- Art. 20(1) and 20(3) second sentence: the right to data portability applies. -/
def portabilityApplies (c : PortabilityCase) : Bool :=
  c.consentOrContract && c.automated && c.providedBySubject && c.basis != .e_publicTask

/-! ## Art. 21: objection -/

/-- The kinds of objection. -/
inductive ObjectionKind where
  /-- Art. 21(1): on grounds relating to the data subject's particular situation. -/
  | particularSituation
  /-- Art. 21(2) and (3): to processing for direct marketing, including related profiling. -/
  | directMarketing
  /-- Art. 21(6): to processing for research or statistics under Art. 89(1). -/
  | research
  deriving DecidableEq, Repr

/-- An objection and the controller's position. -/
structure Objection where
  kind : ObjectionKind
  /-- The Art. 6(1) basis of the processing objected to. -/
  basis : Basis
  /-- Art. 21(1): the controller demonstrates compelling legitimate grounds overriding the
      interests, rights and freedoms of the data subject. -/
  compellingGrounds : Bool := false
  /-- Art. 21(1): processing for the establishment, exercise or defence of legal claims. -/
  legalClaims : Bool := false
  /-- Art. 21(6): processing necessary for a task carried out for reasons of public interest. -/
  publicInterestTask : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21: the controller must stop the processing objected to. -/
def objectionSucceeds (o : Objection) : Bool :=
  match o.kind with
  | .directMarketing => true
  | .particularSituation =>
      (o.basis == .e_publicTask || o.basis == .f_legitimateInterests) &&
        !o.compellingGrounds && !o.legalClaims
  | .research => !o.publicInterestTask

/-! ## Art. 22: automated individual decisions -/

/-- Art. 22(2): exceptions to the right of Art. 22(1). -/
inductive Art22Exception where
  /-- (a) necessary for entering into or performing a contract with the data subject. -/
  | a_contract
  /-- (b) authorised by Union or Member State law with suitable safeguards. -/
  | b_law
  /-- (c) based on the data subject's explicit consent. -/
  | c_explicitConsent
  deriving DecidableEq, Repr

/-- A decision affecting a data subject. -/
structure Decision where
  /-- Art. 22(1): based solely on automated processing, including profiling. -/
  solelyAutomated : Bool
  /-- Art. 22(1): legal effects, or similarly significant effects. -/
  significantEffect : Bool
  /-- Art. 22(2): the exceptions whose conditions hold. -/
  exceptions : List Art22Exception := []
  /-- Art. 22(3): suitable measures, at least human intervention, expressing a point of view and
      contesting the decision. Art. 22(4): suitable measures for special categories. -/
  safeguards : Bool := false
  /-- Art. 22(4): based on special categories of data of Art. 9(1). -/
  specialCategories : Bool := false
  /-- Art. 22(4): the Art. 9(2) condition relied on. -/
  art9 : Option Art9Condition := none
  deriving DecidableEq, Repr

/-- Art. 22(1): the decision falls within the right not to be subject to it. -/
def Decision.inScope (d : Decision) : Bool := d.solelyAutomated && d.significantEffect

/-- Art. 22(2) and (3): an exception applies; under (a) and (c) only with the Art. 22(3)
    safeguards (under (b) the law itself lays them down). -/
def Decision.excepted (d : Decision) : Bool :=
  d.exceptions.contains .b_law ||
    (d.safeguards && (d.exceptions.contains .a_contract || d.exceptions.contains .c_explicitConsent))

/-- Art. 22(4): special categories only under Art. 9(2)(a) or (g), with suitable measures. -/
def Decision.specialOk (d : Decision) : Bool :=
  !d.specialCategories ||
    (d.safeguards && (d.art9 == some .a_explicitConsent || d.art9 == some .g_substantialPublicInterest))

/-- Art. 22: the decision may be taken. -/
def decisionPermitted (d : Decision) : Bool := !d.inScope || (d.excepted && d.specialOk)

/-! ## Theorems -/

/-- Adding `m` then `k` months never ends later than adding `m + k` months at once. -/
theorem addMonths_addMonths_key_le (d : Date) (m k : Nat) :
    ((d.addMonths m).addMonths k).key ≤ (d.addMonths (m + k)).key := by
  simp only [Date.addMonths, Date.key]
  have e : (d.year * 12 + (d.month - 1) + m) / 12 * 12 +
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1 - 1) + k =
      d.year * 12 + (d.month - 1) + (m + k) := by omega
  rw [e]
  have := Nat.min_le_left d.day
    (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  omega

/-- A period of one month never ends after a period of three months from the same event. -/
theorem periodEnd_one_le_three (hol : List Date) {d : Date} (hd : d.Valid) :
    periodEnd hol d (.months 1) ≤ periodEnd hol d (.months 3) := by
  have h1 : (d.addMonths 1).toDays ≤ ((d.addMonths 1).addMonths 2).toDays :=
    Date.toDays_le_addMonths (Date.addMonths_valid hd 1) 2
  have h2 : ((d.addMonths 1).addMonths 2).toDays ≤ (d.addMonths 3).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid (Date.addMonths_valid hd 1) 2)
      (Date.addMonths_valid hd 3) (addMonths_addMonths_key_le d 1 2)
  have h := nextWorkingDay_mono hol (Nat.le_trans h1 h2)
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay]
  simp only [show (1 ≥ 1) = True by decide, show (3 ≥ 1) = True by decide, decide_true, ite_true]
  omega

/-- Art. 12(3): the deadline, extended or not, never goes beyond three months from receipt
    (computed under Regulation 1182/71). -/
theorem deadline_le_three_months (hol : List Date) (r : Request) (hr : r.receipt.Valid) :
    deadline hol r ≤ periodEnd hol r.receipt (.months 3) := by
  unfold deadline
  split
  · exact Nat.le_refl _
  · exact periodEnd_one_le_three hol hr

/-- Art. 12(3): the deadline is never shorter than one month. -/
theorem oneMonth_le_deadline (hol : List Date) (r : Request) (hr : r.receipt.Valid) :
    oneMonthDeadline hol r ≤ deadline hol r := by
  unfold deadline
  split
  · exact periodEnd_one_le_three hol hr
  · exact Nat.le_refl _

/-- Art. 12(3): an extension is lawful only if the data subject was informed within the first
    month. -/
theorem extension_notified_in_first_month (hol : List Date) (r : Request)
    (h : extensionLawful hol r = true) :
    ∃ d, r.extensionNotice = some d ∧ d.toDays ≤ oneMonthDeadline hol r := by
  unfold extensionLawful at h
  cases hn : r.extensionNotice with
  | none => simp [hn] at h
  | some d => simp [hn] at h; exact ⟨d, rfl, h.2⟩

/-- Art. 12(3): an extension notified after the first month has no effect. -/
theorem late_notice_no_extension (hol : List Date) (r : Request) (d : Date)
    (hn : r.extensionNotice = some d) (hl : oneMonthDeadline hol r < d.toDays) :
    deadline hol r = oneMonthDeadline hol r := by
  have : extensionLawful hol r = false := by
    simp [extensionLawful, hn]; intro _; omega
  simp [deadline, this]

/-- Art. 12(4): the no-action notice is never due after the reply deadline. -/
theorem noActionDeadline_le (hol : List Date) (r : Request) (hr : r.receipt.Valid) :
    noActionDeadline hol r ≤ deadline hol r := oneMonth_le_deadline hol r hr

/-- Art. 12(3) with Regulation 1182/71 Art. 3(4): the deadline is a working day. -/
theorem deadline_isWorking (hol : List Date) (r : Request) :
    isWorkingDay hol (deadline hol r) = true := by
  unfold deadline oneMonthDeadline; split <;> exact periodEnd_isWorking _ _ _

/-- Art. 12(5): a fee or a refusal is possible only for a manifestly unfounded or excessive
    request. -/
theorem refuse_or_fee_needs_excessive (r : Request) (x : Response) (hx : x ≠ .act)
    (h : x ∈ allowedResponses r) : r.manifestlyUnfoundedOrExcessive = true := by
  unfold allowedResponses at h
  split at h
  · assumption
  · simp at h; exact absurd h hx

/-- Art. 12(5): acting on the request is always allowed. -/
theorem act_always_allowed (r : Request) : Response.act ∈ allowedResponses r := by
  unfold allowedResponses; split <;> simp

/-- Art. 15(3): the first copy is free unless the request is manifestly unfounded or excessive. -/
theorem first_copy_free (r : Request) (h : r.manifestlyUnfoundedOrExcessive = false) :
    copyMayBeCharged r 1 = false := by
  simp [copyMayBeCharged, h]

/-- Art. 17: a ground of Art. 17(1) and no exception of Art. 17(3) means erasure. -/
theorem erasure_of_ground (g : ErasureGround) (gs : List ErasureGround) (hg : g ∈ gs) :
    erasureDue gs [] = true := by
  cases gs with
  | nil => simp at hg
  | cons _ _ => rfl

/-- Art. 17(3): any exception defeats erasure. -/
theorem exception_blocks_erasure (gs : List ErasureGround) (e : ErasureException)
    (es : List ErasureException) (he : e ∈ es) : erasureDue gs es = false := by
  cases es with
  | nil => simp at he
  | cons _ _ => simp [erasureDue]

/-- Art. 18(2): restricted data may always be stored. -/
theorem storage_permitted : permittedWhileRestricted .storage = true := rfl

/-- Art. 20: portability never applies to processing based on a legal obligation, a public task
    or legitimate interests, unless (Art. 20(1)(a)) the processing of special categories is based
    on explicit consent; and never to a public task (Art. 20(3)). -/
theorem portability_not_c_e_f (c : PortabilityCase)
    (hb : c.basis = .c_legalObligation ∨ c.basis = .e_publicTask ∨
      c.basis = .f_legitimateInterests)
    (h9 : c.art9 ≠ some .a_explicitConsent) : portabilityApplies c = false := by
  have h9' : (c.art9 == some Art9Condition.a_explicitConsent) = false := by simpa using h9
  rcases hb with hb | hb | hb <;>
    simp [portabilityApplies, PortabilityCase.consentOrContract, hb, h9']

/-- Art. 20(3): portability never applies to processing for a public task. -/
theorem portability_not_public_task (c : PortabilityCase) (hb : c.basis = .e_publicTask) :
    portabilityApplies c = false := by
  simp [portabilityApplies, hb]

/-- Art. 20(1)(b): portability never applies to manual processing. -/
theorem portability_needs_automation (c : PortabilityCase) (h : c.automated = false) :
    portabilityApplies c = false := by
  simp [portabilityApplies, h]

/-- Art. 21(2) and (3): an objection to direct marketing always succeeds, whatever the basis and
    whatever grounds the controller puts forward. -/
theorem directMarketing_objection_succeeds (o : Objection) (h : o.kind = .directMarketing) :
    objectionSucceeds o = true := by
  simp [objectionSucceeds, h]

/-- Art. 21(1): compelling legitimate grounds defeat an objection on the particular situation. -/
theorem compelling_grounds_defeat (o : Objection) (hk : o.kind = .particularSituation)
    (h : o.compellingGrounds = true) : objectionSucceeds o = false := by
  simp [objectionSucceeds, hk, h]

/-- Art. 21(1) only concerns processing based on Art. 6(1)(e) or (f). -/
theorem particularSituation_needs_e_f (o : Objection) (hk : o.kind = .particularSituation)
    (h : objectionSucceeds o = true) :
    o.basis = .e_publicTask ∨ o.basis = .f_legitimateInterests := by
  simp only [objectionSucceeds, hk, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  exact h.1.1

/-- Art. 22(1): a solely automated decision with significant effects and no Art. 22(2) exception
    is not permitted. -/
theorem no_exception_not_permitted (d : Decision) (h : d.inScope = true)
    (he : d.exceptions = []) : decisionPermitted d = false := by
  simp [decisionPermitted, Decision.excepted, h, he]

/-- Art. 22(3): under the contract or consent exception, a permitted decision comes with
    safeguards (human intervention). -/
theorem contract_or_consent_needs_safeguards (d : Decision) (h : d.inScope = true)
    (hb : d.exceptions.contains .b_law = false) (hp : decisionPermitted d = true) :
    d.safeguards = true := by
  simp only [decisionPermitted, Decision.excepted, h, hb, Bool.not_true, Bool.false_or,
    Bool.and_eq_true] at hp
  exact hp.1.1

end EuLaw.GDPR.Rights
