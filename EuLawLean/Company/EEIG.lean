import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EEC) No 2137/85 on the European Economic Interest Grouping (EEIG)

Source: OJ L 199, 31.7.1985, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:31985R2137>. Legal basis Art. 235 EEC
(now Art. 352 TFEU).

Status on 10 December 2026: in force (CELLAR `resource_legal_in-force` true, no end of
validity; EUR-Lex "In force"). The Regulation has never been amended: EUR-Lex lists only two
corrigenda (31985R2137R(01) and R(02)) and no amending act, and CELLAR holds no consolidated
version. It applies in the EEA (EEA Agreement, Annex XXII), so Iceland, Liechtenstein and Norway
count as "Member States" for the cross-border test; the area is a parameter. No proposal to
amend or repeal it is pending. The reference in Art. 9(1) to Art. 3(5) and (7) of Directive
68/151/EEC is now to Art. 16 of the codified Directive (EU) 2017/1132.

Case law: C-402/96 European Information Technology Observatory (18 December 1997): Art. 5(a)
only requires that the name include "European Economic Interest Grouping" or "EEIG"; the rest of
the name is governed by the law of the State of the official address (Art. 2(1)).

Modelled:

* Art. 3: ancillary purpose and the prohibitions of Art. 3(2)(a) to (e), including the
  500-employee ceiling of Art. 3(2)(c); Art. 23: no invitation to public investment.
* Art. 4: eligible members (4(1)), the cross-border composition rule (4(2)(a) to (c)), the
  optional national cap of 20 members (4(3)) and national prohibitions (4(4)).
* Art. 5: content of the formation contract and the name rule (with C-402/96).
* Arts. 1(2), 6 to 11, 39: registration, filings, publication modes, OJ notice, reliance against
  third parties (Art. 9(1) with Art. 16 of Directive 2017/1132: the sixteen-day rule),
  pre-registration liability (Art. 9(2)), forwarding to the Publications Office within one month
  (Art. 39(2)), fees capped at administrative cost.
* Arts. 2, 12 to 14: applicable law, official address, transfer with and without change of the
  applicable law (two-month waiting period, unanimity, national opposition).
* Arts. 16, 17: decisions, votes (no member may hold a majority), matters requiring unanimity,
  contractual quorum and majority with the default of unanimity.
* Arts. 19, 20: managers (natural persons, disqualification, legal persons under the national
  option), binding the grouping (ultra vires acts, joint-signature clauses).
* Art. 21: apportionment of profits and losses; Art. 22: assignment and security.
* Arts. 24, 26, 34, 37, 9(2): unlimited joint and several liability, subsidiarity before
  liquidation, liability of new and former members, five-year limitation.
* Arts. 27 to 30, 33: withdrawal, expulsion, cessation, continuation.
* Arts. 31, 32, 35: voluntary, mandatory and judicial winding up, the three-month petition rule,
  liquidation and retained capacity.
* Art. 43: dates.

Not modelled (national law or purely descriptive): legal personality (Art. 1(3)), the content of
national registration rules (Art. 39(1)), insolvency (Art. 36), public interest prohibitions
(Art. 38) beyond a flag, taxation (Art. 40, recorded as a theorem-free definition), the Contact
Committee (Art. 42), Art. 25 letterhead particulars (listed only).

Assumptions (stated where used):

* Periods in months and years (Arts. 14(1), 31(2), 37, 39(2)) are computed with Regulation
  1182/71, which applies to acts of the Council; public holidays are a parameter. A decision
  "may not be taken for two months after publication": the first permitted day is the day after
  the end of that period. The same reading is used for the petition "three months after" a cause
  for winding up.
* "No one member holds a majority of the votes" (Art. 17(1)): a member holds a majority when it
  holds more than half of all votes; exactly half is allowed.
* A contractual majority is a fraction `num / den` of all votes (not of votes cast).
* Art. 34: a former member answers for debts that arose before the day on which he ceased to be a
  member.
* Members' States are ISO 3166 alpha-2 codes; a State with several territorial units (Art. 2(2))
  is represented by one code per unit when needed.
-/

namespace EuLaw.Company.EEIG

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The area: Member States and EEA States -/

/-- The 27 Member States (ISO 3166 alpha-2; Greece is "GR"). -/
def eu27 : List String :=
  ["AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT",
   "LV", "LT", "LU", "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE"]

/-- The EEA EFTA States, to which the Regulation applies through Annex XXII of the EEA
    Agreement. -/
def eeaEfta : List String := ["IS", "LI", "NO"]

/-- The default area of the Regulation on 10 December 2026: EU and EEA EFTA States. -/
def eea : List String := eu27 ++ eeaEfta

/-! ## Members (Art. 4) -/

/-- Art. 4(1): the two kinds of member. -/
inductive MemberKind where
  /-- (a) companies, firms and other legal bodies governed by public or private law. -/
  | body
  /-- (b) natural persons carrying on an economic activity or providing services. -/
  | natural
  deriving DecidableEq, Repr

/-- A (prospective) member. `state` is the State of its central administration (a body) or of its
    principal activity (a natural person): the connecting factor of Art. 4(2). -/
structure Member where
  name : String
  kind : MemberKind
  state : String
  /-- Art. 4(1)(a): formed in accordance with the law of a Member State. -/
  formedUnderMSLaw : Bool := true
  /-- Art. 4(1)(a): registered or statutory office in the area. -/
  registeredOfficeInArea : Bool := true
  /-- Art. 4(1)(a): whether its national law obliges it to have a registered office. -/
  mustHaveRegisteredOffice : Bool := true
  /-- Art. 4(1)(b): carries on an industrial, commercial, craft or agricultural activity or
      provides professional or other services. -/
  economicActivity : Bool := true
  deriving Repr

/-- Art. 4(1): eligibility. A body must be formed under the law of a Member State and have its
    central administration and its registered office in the area; the registered office is not
    required if its law does not oblige it to have one. A natural person must carry on an
    economic activity in the area. -/
def Member.eligible (area : List String) (m : Member) : Bool :=
  match m.kind with
  | .body => m.formedUnderMSLaw && area.contains m.state &&
      (m.registeredOfficeInArea || !m.mustHaveRegisteredOffice)
  | .natural => m.economicActivity && area.contains m.state

/-- Art. 4(2): the limb under which a pair of eligible members in different States satisfies the
    rule. -/
inductive CrossBorderLimb where
  /-- (a) two bodies with central administrations in different Member States. -/
  | twoBodies
  /-- (b) two natural persons with principal activities in different Member States. -/
  | twoNatural
  /-- (c) one body and one natural person. -/
  | mixed
  deriving DecidableEq, Repr

/-- The limb of Art. 4(2) for a pair of members. -/
def limb (a b : Member) : CrossBorderLimb :=
  match a.kind, b.kind with
  | .body, .body => .twoBodies
  | .natural, .natural => .twoNatural
  | _, _ => .mixed

/-- Art. 4(2): the grouping comprises at least two eligible members connected with different
    States. The three limbs (a), (b), (c) together cover every combination of kinds. -/
def crossBorder (area : List String) (ms : List Member) : Bool :=
  ms.any fun a => ms.any fun b => a.eligible area && b.eligible area && a.state != b.state

/-- Art. 4(2) as a proposition: two eligible members connected with different States. -/
theorem crossBorder_iff (area : List String) (ms : List Member) :
    crossBorder area ms = true ↔
      ∃ a ∈ ms, ∃ b ∈ ms, a.eligible area = true ∧ b.eligible area = true ∧ a.state ≠ b.state := by
  simp [crossBorder, List.any_eq_true, bne_iff_ne, and_assoc]

/-- A single member can never form a grouping (Art. 4(2)). -/
theorem not_crossBorder_single (area : List String) (m : Member) :
    crossBorder area [m] = false := by
  simp [crossBorder]

/-- Members all connected with the same State never satisfy Art. 4(2), however many they are:
    the EEIG is an instrument of cross-border cooperation. -/
theorem not_crossBorder_sameState (area : List String) (ms : List Member) (s : String)
    (h : ∀ m ∈ ms, m.state = s) : crossBorder area ms = false := by
  cases hc : crossBorder area ms with
  | false => rfl
  | true =>
    obtain ⟨a, ha, b, hb, -, -, hne⟩ := (crossBorder_iff area ms).mp hc
    exact absurd ((h a ha).trans (h b hb).symm) hne

/-- Adding members never breaks Art. 4(2). -/
theorem crossBorder_mono (area : List String) (ms extra : List Member)
    (h : crossBorder area ms = true) : crossBorder area (ms ++ extra) = true := by
  rw [crossBorder_iff] at *
  obtain ⟨a, ha, b, hb, h1, h2, h3⟩ := h
  exact ⟨a, List.mem_append_left _ ha, b, List.mem_append_left _ hb, h1, h2, h3⟩

/-- Art. 4(3): the optional national cap on the number of members. -/
def nationalCap : Nat := 20

/-- National options of the State of registration relevant to membership. -/
structure NationalOptions where
  /-- Art. 4(3): groupings registered in the State may have no more than 20 members. -/
  cap20 : Bool := false
  /-- Art. 4(4): classes excluded on grounds of public interest. -/
  prohibited : Member → Bool := fun _ => false
  /-- Art. 19(2): legal persons may be managers. -/
  legalPersonManagers : Bool := false

/-- Art. 4 as a whole: every member is eligible and not in a prohibited class, the cross-border
    rule is met and the national cap, if any, is respected. -/
def validMembership (area : List String) (opt : NationalOptions) (ms : List Member) : Bool :=
  ms.all (fun m => m.eligible area && !opt.prohibited m) && crossBorder area ms &&
    (!opt.cap20 || decide (ms.length ≤ nationalCap))

/-- A valid membership has at least two members. -/
theorem two_le_length_of_valid (area : List String) (opt : NationalOptions) (ms : List Member)
    (h : validMembership area opt ms = true) : 2 ≤ ms.length := by
  simp only [validMembership, Bool.and_eq_true] at h
  obtain ⟨⟨-, hc⟩, -⟩ := h
  match ms, hc with
  | [], hc => simp [crossBorder] at hc
  | [m], hc => rw [not_crossBorder_single] at hc; contradiction
  | _ :: _ :: _, _ => simp

/-! ## Purpose and prohibitions (Arts. 3 and 23) -/

/-- Art. 3(2)(c): maximum number of employees. -/
def maxEmployees : Nat := 500

/-- The facts about a grouping's activity relevant to Arts. 3 and 23. -/
structure Activity where
  /-- Art. 3(1): the activity is related to and no more than ancillary to the members'
      economic activities. -/
  ancillary : Bool := true
  /-- Art. 3(1): the purpose is to make profits for the grouping itself. -/
  ownProfitPurpose : Bool := false
  /-- Art. 3(2)(a): power of management or supervision over members' activities or another
      undertaking. -/
  managementPower : Bool := false
  /-- Art. 3(2)(b): holds shares in a member undertaking (prohibited on any basis). -/
  sharesInMember : Bool := false
  /-- Art. 3(2)(b): holds shares in another undertaking. -/
  sharesInOther : Bool := false
  /-- Art. 3(2)(b): such holding is necessary for the objects and on the members' behalf. -/
  otherSharesJustified : Bool := false
  /-- Art. 3(2)(c): number of persons employed. -/
  employees : Nat := 0
  /-- Art. 3(2)(d): used for a loan to a director (or connected person) restricted by national
      company law, or for a transfer of property not allowed by it. -/
  directorLoanOrTransfer : Bool := false
  /-- Art. 3(2)(e): is a member of another EEIG. -/
  memberOfOtherEEIG : Bool := false
  /-- Art. 23: invites investment by the public. -/
  publicInvestment : Bool := false
  deriving Repr

/-- The infringements of Arts. 3 and 23. -/
inductive Breach where
  | notAncillary
  | ownProfit
  | management
  | sharesInMember
  | unjustifiedShares
  | tooManyEmployees
  | directorLoan
  | memberOfOtherEEIG
  | publicInvestment
  deriving DecidableEq, Repr

/-- Whether a breach is an infringement of Art. 3 (relevant to Art. 32(1)). Art. 23 is not
    listed in Art. 32(1). -/
def Breach.isArt3 : Breach → Bool
  | .publicInvestment => false
  | _ => true

/-- All infringements of Arts. 3 and 23. -/
def breaches (a : Activity) : List Breach :=
  (if a.ancillary then [] else [.notAncillary]) ++
  (if a.ownProfitPurpose then [.ownProfit] else []) ++
  (if a.managementPower then [.management] else []) ++
  (if a.sharesInMember then [.sharesInMember] else []) ++
  (if a.sharesInOther && !a.otherSharesJustified then [.unjustifiedShares] else []) ++
  (if a.employees > maxEmployees then [.tooManyEmployees] else []) ++
  (if a.directorLoanOrTransfer then [.directorLoan] else []) ++
  (if a.memberOfOtherEEIG then [.memberOfOtherEEIG] else []) ++
  (if a.publicInvestment then [.publicInvestment] else [])

/-- Arts. 3 and 23 are complied with. -/
def compliant (a : Activity) : Bool := (breaches a).isEmpty

/-- Art. 3 is infringed (ground of Art. 32(1)). -/
def infringesArt3 (a : Activity) : Bool := (breaches a).any Breach.isArt3

/-- Art. 3(2)(c): the employee ceiling is breached exactly above 500. -/
theorem tooManyEmployees_mem_iff (a : Activity) :
    Breach.tooManyEmployees ∈ breaches a ↔ a.employees > 500 := by
  unfold breaches maxEmployees
  split <;> split <;> split <;> split <;> split <;> split <;> split <;> split <;> split <;>
    simp_all

/-- Lowering the head count never creates a breach (Art. 3(2)(c) is a ceiling). -/
theorem compliant_fewer_employees (a : Activity) (n : Nat) (hn : n ≤ a.employees)
    (h : compliant a = true) : compliant { a with employees := n } = true := by
  unfold compliant breaches maxEmployees at *
  have : ¬ a.employees > 500 → ¬ n > 500 := by omega
  by_cases he : a.employees > 500
  · simp [he] at h
  · simp_all

/-- Holding shares in a member is prohibited even when it would be necessary for the objects and
    on the members' behalf: the justification of Art. 3(2)(b) second clause covers only other
    undertakings. -/
theorem sharesInMember_never_justified (a : Activity) (h : a.sharesInMember = true) :
    compliant a = false := by
  unfold compliant breaches
  simp [h]

/-! ## Formation contract and name (Arts. 1, 5) -/

/-- `p` occurs as a contiguous block in `s`. -/
def isInfix (p : List Char) : List Char → Bool
  | [] => p.isEmpty
  | c :: s => p.isPrefixOf (c :: s) || isInfix p s

theorem isPrefixOf_self (l : List Char) : l.isPrefixOf l = true := by
  induction l with
  | nil => rfl
  | cons c t ih => simp [List.isPrefixOf, ih]

theorem isInfix_append_self (p s : List Char) : isInfix p (s ++ p) = true := by
  induction s with
  | nil =>
    cases p with
    | nil => rfl
    | cons c t => simp [isInfix, isPrefixOf_self]
  | cons c t ih => simp [isInfix, ih]

/-- Art. 5(a): the name includes "European Economic Interest Grouping" or "EEIG". Following
    C-402/96, this is the only requirement of the Regulation on the content of the name; the
    rest is for the law of the State of the official address. -/
def hasForm (name : String) : Bool :=
  isInfix "EEIG".toList name.toList || isInfix "European Economic Interest Grouping".toList name.toList

/-- Art. 5(a): the name as it must appear, with "EEIG" added unless the words or initials already
    form part of it (no pointless repetition, C-402/96 para. 21). -/
def formalName (name : String) : String := if hasForm name then name else name ++ " EEIG"

/-- The formal name always satisfies Art. 5(a). -/
theorem hasForm_formalName (name : String) : hasForm (formalName name) = true := by
  unfold formalName
  split
  · assumption
  · have : (name ++ " EEIG").toList = (name.toList ++ [' ']) ++ "EEIG".toList := by
      simp [String.toList_append]
    have h := isInfix_append_self "EEIG".toList (name.toList ++ [' '])
    simp only [hasForm, this, h, Bool.true_or]

/-- A name that already satisfies Art. 5(a) is left unchanged. -/
theorem formalName_of_hasForm (name : String) (h : hasForm name = true) :
    formalName name = name := by simp [formalName, h]

/-- The formation contract (Art. 5). -/
structure Contract where
  name : String
  /-- (b) State of the official address. -/
  officialAddress : String
  /-- (c) objects. -/
  objects : String
  /-- (d) members with their particulars. -/
  members : List Member
  /-- (e) duration in years; `none` if indefinite (then it need not be stated). -/
  duration : Option Nat := none
  /-- Art. 17(1): votes per member, aligned with `members`; empty means one vote each. -/
  votes : List Nat := []
  deriving Repr

/-- Art. 5: the minimum content is present. The duration need not be stated when indefinite, so
    no check is made on it. -/
def Contract.art5Complete (c : Contract) : Bool :=
  hasForm c.name && !c.officialAddress.isEmpty && !c.objects.isEmpty && !c.members.isEmpty

/-! ## Official address and applicable law (Arts. 2, 12 to 14) -/

/-- Art. 2(1): the law applicable to the contract and the internal organisation is the internal
    law of the State of the official address. -/
def applicableLaw (c : Contract) : String := c.officialAddress

/-- Art. 12: facts about the proposed official address. -/
structure AddressFacts where
  state : String
  /-- (a) the grouping has its central administration there. -/
  groupingCentralAdmin : Bool
  /-- (b) a member has its central administration or principal activity there. -/
  memberThere : Bool
  /-- (b) the grouping carries on an activity there. -/
  activityThere : Bool
  deriving Repr

/-- Art. 12: the official address is in the area and is fixed either where the grouping has its
    central administration or where a member is established, provided that the grouping carries
    on an activity there. -/
def AddressFacts.valid (area : List String) (a : AddressFacts) : Bool :=
  area.contains a.state && (a.groupingCentralAdmin || (a.memberThere && a.activityThere))

/-- A mere letterbox at a member's seat, without any activity of the grouping, is not a valid
    official address unless the grouping's central administration is there. -/
theorem letterbox_invalid (area : List String) (a : AddressFacts)
    (h1 : a.groupingCentralAdmin = false) (h2 : a.activityThere = false) :
    a.valid area = false := by
  simp [AddressFacts.valid, h1, h2]

/-- Art. 14(1) applies (rather than Art. 13) when the transfer changes the applicable law, that
    is, when the new official address is in another State (or territorial unit, Art. 2(2)). -/
def transferChangesLaw (oldState newState : String) : Bool := oldState != newState

/-- Art. 14(1): the end of the two-month period after publication of the transfer proposal
    (Reg. 1182/71). -/
def transferWaitingEnd (hol : List Date) (proposalPublished : Date) : Nat :=
  periodEnd hol proposalPublished (.months 2)

/-- Art. 14(1): first day on which the transfer decision may be taken. -/
def earliestTransferDecision (hol : List Date) (proposalPublished : Date) : Nat :=
  transferWaitingEnd hol proposalPublished + 1

/-- Art. 14(1) and (4): a transfer changing the applicable law is validly decided when the
    decision is unanimous, taken after the two-month period, and not opposed on public interest
    grounds by the competent authority within that period. -/
def transferDecisionValid (hol : List Date) (proposalPublished : Date) (decisionDay : Nat)
    (unanimous : Bool) (oppositionDay : Option Nat) : Bool :=
  unanimous && decide (earliestTransferDecision hol proposalPublished ≤ decisionDay) &&
    match oppositionDay with
    | none => true
    | some d => decide (d > transferWaitingEnd hol proposalPublished)

/-- No transfer decision changing the applicable law can be taken within two calendar months of
    publication of the proposal. -/
theorem transfer_after_two_months (hol : List Date) (p : Date) (d : Nat) (u : Bool)
    (o : Option Nat) (h : transferDecisionValid hol p d u o = true) :
    (p.addMonths 2).toDays < d := by
  simp [transferDecisionValid, earliestTransferDecision, transferWaitingEnd] at h
  have h2 := of_decide_eq_true h.1.2
  have := lastDay_le_periodEnd hol p (.months 2)
  simp only [Period.lastDay] at this
  omega

/-- A transfer changing the applicable law needs unanimity: a single dissent blocks it. -/
theorem transfer_needs_unanimity (hol : List Date) (p : Date) (d : Nat) (o : Option Nat) :
    transferDecisionValid hol p d false o = false := by
  simp [transferDecisionValid]

/-- Art. 14(4): a timely opposition (within the two months) prevents the transfer. -/
theorem timely_opposition_blocks (hol : List Date) (p : Date) (d : Nat) (u : Bool) (od : Nat)
    (h : od ≤ transferWaitingEnd hol p) :
    transferDecisionValid hol p d u (some od) = false := by
  simp [transferDecisionValid]
  intro _ _
  omega

/-! ## Registration and publication (Arts. 1(2), 6 to 11, 39) -/

/-- Art. 7: documents and particulars to be filed besides the contract. -/
inductive Filing where
  /-- The formation contract itself (first subparagraph). -/
  | contract
  /-- (a) amendment of the contract, including a change in composition; `art5` when it alters
      a particular of Art. 5. -/
  | amendment (art5 : Bool)
  /-- (b) setting up or closure of an establishment. -/
  | establishment
  /-- (c) judicial decision on nullity (Art. 15). -/
  | nullity
  /-- (d) appointment or termination of managers, and whether they act alone or jointly. -/
  | managers
  /-- (e) assignment of participation (Art. 22(1)). -/
  | assignment
  /-- (f) winding-up decision (Arts. 31, 32). -/
  | windingUp
  /-- (g) appointment or termination of liquidators (Art. 35). -/
  | liquidators
  /-- (h) conclusion of the liquidation (Art. 35(2)). -/
  | liquidationConcluded
  /-- (i) proposal to transfer the official address (Art. 14(1)). -/
  | transferProposal
  /-- (j) exemption clause for a new member (Art. 26(2)). -/
  | newMemberExemption
  deriving DecidableEq, Repr

/-- Art. 8: how a filing is published in the national gazette. -/
inductive PublicationMode where
  /-- Art. 8 second subparagraph, (a) and (b): in full. -/
  | full
  /-- (c): in full, in extract or by reference to the filing, as national law provides. -/
  | fullExtractOrReference
  /-- Filed but not published (an amendment not touching the Art. 5 particulars). -/
  | notPublished
  deriving DecidableEq, Repr

/-- Art. 8: publication mode of each filing. -/
def Filing.publication : Filing → PublicationMode
  | .contract => .full
  | .amendment true => .full
  | .amendment false => .notPublished
  | _ => .fullExtractOrReference

/-- Art. 11: formation and conclusion of liquidation are also notified in the Official Journal,
    after publication in the national gazette. -/
def Filing.ojNotice : Filing → Bool
  | .contract | .liquidationConcluded => true
  | _ => false

/-- Art. 39(2): the information for the OJ is forwarded to the Publications Office within one
    month of publication in the national gazette. -/
def ojForwardingDeadline (hol : List Date) (gazette : Date) : Nat :=
  periodEnd hol gazette (.months 1)

/-- Art. 39(1) third subparagraph: registration fees may not exceed the administrative cost. -/
def feeLawful (fee adminCost : Nat) : Bool := decide (fee ≤ adminCost)

/-- Art. 9(1) with Art. 16 of Directive 2017/1132 (formerly Art. 3(5), (7) of Directive 68/151):
    the grouping may rely on a published particular against a third party if the third party knew
    of it, or if the transaction took place after publication, except, for transactions before
    the sixteenth day following publication, against a third party who proves that it was
    impossible for him to have known. Days are day numbers. -/
def mayRelyOn (published : Option Nat) (transaction : Nat) (thirdPartyKnew impossibleToKnow : Bool) :
    Bool :=
  thirdPartyKnew ||
    match published with
    | none => false
    | some p => decide (p ≤ transaction) && !(decide (transaction < p + 16) && impossibleToKnow)

/-- Unpublished particulars can be relied on only against a third party who knew of them. -/
theorem mayRelyOn_unpublished (t : Nat) (k i : Bool) : mayRelyOn none t k i = k := by
  cases k <;> rfl

/-- From the sixteenth day after publication, a published particular can always be relied on. -/
theorem mayRelyOn_after_sixteen (p t : Nat) (k i : Bool) (h : p + 16 ≤ t) :
    mayRelyOn (some p) t k i = true := by
  simp [mayRelyOn]
  right
  omega

/-- Art. 1(2): the grouping has capacity from the date of its registration; Art. 35(3): it keeps
    it until its liquidation is concluded. -/
def hasCapacity (registered : Option Nat) (liquidationConcluded : Option Nat) (day : Nat) : Bool :=
  match registered with
  | none => false
  | some r => decide (r ≤ day) && match liquidationConcluded with
    | none => true
    | some l => decide (day < l)

/-- Art. 9(2): persons who acted on behalf of the grouping before registration bear unlimited
    joint and several liability unless the grouping, once registered, assumes the obligations. -/
def preRegistrationPersonallyLiable (actedBeforeRegistration assumedByGrouping : Bool) : Bool :=
  actedBeforeRegistration && !assumedByGrouping

/-! ## Decisions and votes (Arts. 16, 17 and the other unanimity rules) -/

/-- Art. 17(1): votes of each member; the default is one vote each. -/
def Contract.voteList (c : Contract) : List Nat :=
  if c.votes.isEmpty then c.members.map (fun _ => 1) else c.votes

/-- Art. 17(1): every member has at least one vote, there is one entry per member and no member
    holds a majority (more than half) of the votes. -/
def votesValid (n : Nat) (v : List Nat) : Bool :=
  v.length == n && v.all (fun x => decide (1 ≤ x)) && v.all (fun x => decide (2 * x ≤ v.sum))

/-- The default one-member-one-vote allocation is valid for any grouping of at least two
    members. -/
theorem votesValid_default (n : Nat) (h : 2 ≤ n) :
    votesValid n (List.replicate n 1) = true := by
  simp [votesValid]
  omega

/-- With a valid allocation no member alone holds more than half of the votes. -/
theorem no_member_majority (n : Nat) (v : List Nat) (h : votesValid n v = true) (x : Nat)
    (hx : x ∈ v) : ¬ (2 * x > v.sum) := by
  simp only [votesValid, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have := h.2 x hx
  omega

/-- Matters on which members decide. -/
inductive Matter where
  /-- Art. 17(2)(a) to (e): mandatory unanimity. -/
  | alterObjects | alterVotes | alterDecisionRules | extendDuration | alterContributions
  /-- Art. 17(2)(f): other obligations of a member (unanimity unless the contract provides
      otherwise). -/
  | alterOtherObligation
  /-- Art. 17(2)(g): any other alteration of the contract (same). -/
  | alterContractOther
  /-- Art. 26(1): admission of new members (mandatory unanimity). -/
  | admitMember
  /-- Art. 14(1): transfer of the official address changing the applicable law (mandatory). -/
  | transferChangingLaw
  /-- Art. 13: transfer not changing the applicable law (conditions of the contract). -/
  | transferSameLaw
  /-- Art. 31(1): voluntary winding up (unanimity unless the contract provides otherwise). -/
  | windUp
  /-- Art. 19(3): appointment and removal of managers when the contract is silent
      (unanimity). -/
  | managerRules
  /-- Day-to-day decisions of Art. 16(2) (contractual quorum and majority, default unanimity,
      Art. 17(3)). -/
  | ordinary
  deriving DecidableEq, Repr

/-- Unanimity that the contract cannot set aside. -/
def Matter.mandatoryUnanimity : Matter → Bool
  | .alterObjects | .alterVotes | .alterDecisionRules | .extendDuration | .alterContributions
  | .admitMember | .transferChangingLaw | .managerRules => true
  | _ => false

/-- A contractual majority (fraction of all votes). -/
structure MajorityRule where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- The decision rules of the contract (Art. 17(3)). `rule` applies to every matter for which
    the Regulation allows a derogation from unanimity and the contract makes use of it. -/
structure DecisionRules where
  rule : Option MajorityRule := none
  /-- Matters for which the contract sets aside the default unanimity. -/
  derogates : Matter → Bool := fun _ => false

/-- The requirement applicable to a matter. -/
inductive Requirement where
  | unanimity
  | majority (r : MajorityRule)
  deriving DecidableEq, Repr

/-- Arts. 17(2), 17(3), 13, 14(1), 19(3), 26(1), 31(1): which requirement applies. -/
def requirement (d : DecisionRules) (m : Matter) : Requirement :=
  if m.mandatoryUnanimity then .unanimity
  else if d.derogates m then
    match d.rule with
    | some r => .majority r
    | none => .unanimity
  else .unanimity

/-- A ballot: votes of each member and whether the member approves. -/
abbrev Ballot := List (Nat × Bool)

/-- Votes in favour. -/
def Ballot.votesFor (b : Ballot) : Nat := (b.filter (·.2)).map (·.1) |>.sum

/-- All votes. -/
def Ballot.total (b : Ballot) : Nat := (b.map (·.1)).sum

/-- Whether a ballot passes a requirement. Unanimity is of the members, not of the votes. -/
def passes (req : Requirement) (b : Ballot) : Bool :=
  match req with
  | .unanimity => b.all (·.2)
  | .majority r => decide (b.votesFor * r.den ≥ r.num * b.total)

/-- Art. 17(2): whatever the contract says, altering the objects, the votes, the decision rules,
    the duration or the contributions, admitting a member or transferring the official address
    to another legal system requires unanimity. -/
theorem mandatory_unanimity (d : DecisionRules) (m : Matter) (h : m.mandatoryUnanimity = true) :
    requirement d m = .unanimity := by
  simp [requirement, h]

/-- Art. 17(3) second sentence: unless the contract provides otherwise, every decision is taken
    unanimously. -/
theorem default_unanimity (m : Matter) : requirement {} m = .unanimity := by
  simp [requirement]

/-- Under unanimity every member has a veto. -/
theorem veto (b : Ballot) (x : Nat × Bool) (hx : x ∈ b) (hno : x.2 = false) :
    passes .unanimity b = false := by
  simp only [passes, List.all_eq_false]
  exact ⟨x, hx, by simp [hno]⟩

/-- Votes in favour never exceed the total. -/
theorem votesFor_le_total (b : Ballot) : b.votesFor ≤ b.total := by
  induction b with
  | nil => simp [Ballot.votesFor, Ballot.total]
  | cons x t ih =>
    obtain ⟨v, a⟩ := x
    cases a <;> simp_all [Ballot.votesFor, Ballot.total, List.filter] <;> omega

/-- A unanimous ballot has all votes in favour. -/
theorem votesFor_eq_total_of_all (b : Ballot) (h : b.all (·.2) = true) :
    b.votesFor = b.total := by
  induction b with
  | nil => rfl
  | cons x t ih =>
    obtain ⟨v, a⟩ := x
    simp only [List.all_cons, Bool.and_eq_true] at h
    obtain ⟨ha, ht⟩ := h
    subst ha
    simp_all [Ballot.votesFor, Ballot.total, List.filter]

/-- A unanimous ballot passes any contractual majority not above 100 %. -/
theorem unanimity_passes_majority (b : Ballot) (r : MajorityRule) (hr : r.num ≤ r.den)
    (h : passes .unanimity b = true) : passes (.majority r) b = true := by
  simp only [passes, decide_eq_true_eq] at *
  rw [votesFor_eq_total_of_all b h]
  rw [Nat.mul_comm b.total]
  exact Nat.mul_le_mul_right _ hr

/-- Art. 17(4): a manager must arrange a consultation on the initiative of a manager or at the
    request of any single member. -/
def mustConsult (managerInitiative memberRequest : Bool) : Bool := managerInitiative || memberRequest

/-! ## Managers and representation (Arts. 19, 20) -/

/-- A candidate manager. -/
structure ManagerCandidate where
  naturalPerson : Bool
  /-- Art. 19(1) second subparagraph: disqualified under the law applicable to him, the law of
      the official address or a decision made or recognised in a Member State. -/
  disqualified : Bool := false
  /-- Art. 19(2): for a legal person, the disqualification flags of its designated
      representatives. -/
  representatives : List Bool := []
  deriving Repr

/-- Art. 19(1), (2): who may be a manager. -/
def mayBeManager (opt : NationalOptions) (c : ManagerCandidate) : Bool :=
  !c.disqualified &&
    (c.naturalPerson ||
      (opt.legalPersonManagers && !c.representatives.isEmpty && c.representatives.all (! ·)))

/-- Without the national option, a legal person can never be a manager. -/
theorem legal_person_needs_option (c : ManagerCandidate) (h : c.naturalPerson = false) :
    mayBeManager {} c = false := by
  simp [mayBeManager, h]

/-- Art. 20: a dealing with a third party. -/
structure Dealing where
  /-- Whether the act falls within the objects of the grouping. -/
  withinObjects : Bool
  /-- The grouping proves that the third party knew, or could not have been unaware, that the act
      was outside the objects. -/
  thirdPartyAware : Bool := false
  /-- The objects were published (Art. 8): not of itself proof of awareness. -/
  objectsPublished : Bool := true
  /-- An internal limitation of the managers' powers was exceeded (never opposable). -/
  internalLimitExceeded : Bool := false
  /-- Number of managers acting together. -/
  actingManagers : Nat := 1
  deriving Repr

/-- Art. 20(2): a joint-signature clause (at least two managers), relevant against third parties
    only if published. -/
structure JointClause where
  managers : Nat
  published : Bool
  deriving Repr

/-- Art. 20: whether the grouping is bound. -/
def binds (clause : Option JointClause) (d : Dealing) : Bool :=
  (d.withinObjects || !d.thirdPartyAware) &&
    match clause with
    | none => true
    | some c => !c.published || decide (c.managers ≤ d.actingManagers)

/-- Art. 20(1) third subparagraph: internal limitations of powers are never opposable to third
    parties, even if published. -/
theorem internal_limit_irrelevant (cl : Option JointClause) (d : Dealing) :
    binds cl { d with internalLimitExceeded := true } = binds cl d := rfl

/-- Art. 20(1) second subparagraph: publication of the objects is not of itself proof of the
    third party's awareness. -/
theorem publication_of_objects_irrelevant (cl : Option JointClause) (d : Dealing) (p : Bool) :
    binds cl { d with objectsPublished := p } = binds cl d := rfl

/-- Art. 20(2): an unpublished joint-signature clause cannot be relied on against third
    parties. -/
theorem unpublished_clause_irrelevant (k : Nat) (d : Dealing) :
    binds (some ⟨k, false⟩) d = binds none d := by
  simp [binds]

/-! ## Profits, losses, assignment (Arts. 21, 22, 40) -/

/-- Art. 21: apportionment of profits (or of the excess of expenditure over income) in the
    contractual proportions, or in equal shares. Amounts are in cents, rounded down; the
    remainder of at most one cent per member is left to national law. -/
def apportion (amount : Nat) (weights : Option (List Nat)) (n : Nat) : List Nat :=
  let w := weights.getD (List.replicate n 1)
  w.map (fun x => amount * x / w.sum)

/-- Equal shares when the contract is silent. -/
theorem apportion_equal (amount n : Nat) :
    apportion amount none n = List.replicate n (amount * 1 / n) := by
  simp [apportion, List.map_replicate]

/-- Art. 22(1): an assignment of participation takes effect only with the unanimous
    authorisation of the other members. -/
def assignmentEffective (othersApprove : List Bool) : Bool := othersApprove.all id

/-- Art. 22(2): use of the participation as security needs the unanimous authorisation of the
    others unless the contract provides otherwise; the holder of the security never becomes a
    member by virtue of it. -/
def securityAllowed (contractAllows : Bool) (othersApprove : List Bool) : Bool :=
  contractAllows || othersApprove.all id

/-- Art. 40: profits and losses are taxable only in the hands of the members. -/
def taxedInHandsOf : String := "members"

/-! ## Liability (Arts. 24, 26, 34, 37) -/

/-- A member's history, as relevant to a creditor. Days are day numbers. -/
structure MemberRecord where
  admitted : Nat
  /-- Art. 26(2): exemption from debts that arose before admission. -/
  exempted : Bool := false
  /-- The exemption clause was published (Art. 8): only then can it be relied on against third
      parties. -/
  exemptionPublished : Bool := false
  /-- Day of ceasing to be a member, if any. -/
  ceased : Option Nat := none
  deriving Repr

/-- Arts. 24(1), 26(2), 34: whether a member answers for a debt that arose on day `arose`. -/
def liableFor (m : MemberRecord) (arose : Nat) : Bool :=
  (decide (m.admitted ≤ arose) || !(m.exempted && m.exemptionPublished)) &&
    match m.ceased with
    | none => true
    | some c => decide (arose < c)

/-- Art. 24(1): liability is unlimited and joint and several: a liable member owes the whole
    debt, not a share of it. -/
def claimable (m : MemberRecord) (arose amount : Nat) : Nat :=
  if liableFor m arose then amount else 0

/-- Art. 24(2): before the liquidation is concluded, a creditor may proceed against a member only
    after requesting payment from the grouping and payment not having been made within an
    appropriate period. -/
def mayProceedAgainstMember (liquidationConcluded requestedAndUnpaid : Bool) : Bool :=
  liquidationConcluded || requestedAndUnpaid

/-- Art. 26(2): a new member answers for debts that arose before his admission unless a
    published exemption clause covers him. -/
theorem new_member_liable_for_old_debts (m : MemberRecord) (arose : Nat)
    (hp : m.exemptionPublished = false) (hc : m.ceased = none) : liableFor m arose = true := by
  simp [liableFor, hp, hc]

/-- An unpublished exemption clause does not protect the new member against creditors. -/
theorem unpublished_exemption_no_effect (m : MemberRecord) (arose : Nat) :
    liableFor { m with exempted := true, exemptionPublished := false } arose =
      liableFor { m with exempted := false } arose := by
  simp [liableFor]

/-- Joint and several liability: each liable member owes the full amount. -/
theorem claimable_full (m : MemberRecord) (arose amount : Nat) (h : liableFor m arose = true) :
    claimable m arose amount = amount := by
  simp [claimable, h]

/-- Art. 34: a former member does not answer for debts arising after he ceased to be a member. -/
theorem former_member_not_liable_for_later_debts (m : MemberRecord) (c arose : Nat)
    (hc : m.ceased = some c) (h : c ≤ arose) : liableFor m arose = false := by
  simp [liableFor, hc]
  intro _
  omega

/-- Art. 37: the five-year limitation running from publication of the member's exit (37(1)) or
    of the conclusion of the liquidation (37(2)) replaces any longer national period. Returns
    the last day for bringing an action. -/
def limitationEnd (hol : List Date) (publication : Date) (nationalEnd : Option Nat) : Nat :=
  let five := periodEnd hol publication (.years 5)
  match nationalEnd with
  | none => five
  | some n => min n five

/-- Art. 37: the limitation never exceeds five years from publication (plus the Reg. 1182/71
    extension), whatever national law says. -/
theorem limitationEnd_le_five (hol : List Date) (p : Date) (n : Option Nat) :
    limitationEnd hol p n ≤ periodEnd hol p (.years 5) := by
  cases n <;> simp [limitationEnd, Nat.min_le_right]

/-- Art. 37: a shorter national period is not lengthened. -/
theorem limitationEnd_le_national (hol : List Date) (p : Date) (n : Nat) :
    limitationEnd hol p (some n) ≤ n := by
  simp [limitationEnd, Nat.min_le_left]

/-! ## Withdrawal, expulsion, cessation (Arts. 27 to 30, 33) -/

/-- Art. 27(1): withdrawal under the contract's conditions or, absent such conditions, with the
    unanimous agreement of the other members; in any case on just and proper grounds. -/
def mayWithdraw (contractConditions : Option Bool) (othersAgree : List Bool)
    (justGrounds : Bool) : Bool :=
  justGrounds ||
    match contractConditions with
    | some met => met
    | none => othersAgree.all id

/-- Just and proper grounds always allow withdrawal, whatever the contract says. -/
theorem withdraw_just_grounds (c : Option Bool) (o : List Bool) : mayWithdraw c o true = true := by
  simp [mayWithdraw]

/-- Art. 27(2): grounds for expulsion. -/
def expulsionGround (contractReason seriousFailure seriousDisruption : Bool) : Bool :=
  contractReason || seriousFailure || seriousDisruption

/-- Art. 27(2) second subparagraph: expulsion by a court on the joint application of a majority
    of the other members, unless the contract provides another procedure. -/
def mayExpel (ground : Bool) (contractProcedure : Option Bool) (courtDecision : Bool)
    (applicants others : Nat) : Bool :=
  ground &&
    match contractProcedure with
    | some ok => ok
    | none => courtDecision && decide (2 * applicants > others)

/-- Without a contractual procedure, the other members cannot expel by themselves: a court
    decision is needed. -/
theorem expulsion_needs_court (g : Bool) (a o : Nat) : mayExpel g none false a o = false := by
  simp [mayExpel]

/-- Art. 28(1): a member ceases to belong to the grouping on death or when he no longer meets
    Art. 4(1). -/
def ceasesToBelong (area : List String) (m : Member) (dead : Bool) : Bool :=
  dead || !m.eligible area

/-- Art. 30 and 31(3): after a member leaves, the grouping continues for the remaining members
    unless the contract provides otherwise, but it must be wound up if Art. 4(2) is no longer
    met. -/
def mustWindUpAfterExit (area : List String) (remaining : List Member) : Bool :=
  !crossBorder area remaining

/-- A two-member grouping that loses a member must be wound up (Art. 31(3)). -/
theorem two_member_exit (area : List String) (m : Member) :
    mustWindUpAfterExit area [m] = true := by
  simp [mustWindUpAfterExit, not_crossBorder_single]

/-- Art. 33: the departing member's rights and obligations are valued on the assets and
    liabilities at the date of departure, and may not be fixed in advance. -/
def valuationLawful (valuationDay departureDay : Nat) (fixedInAdvance : Bool) : Bool :=
  decide (valuationDay = departureDay) && !fixedInAdvance

/-! ## Winding up and liquidation (Arts. 31, 32, 35) -/

/-- Art. 31(2): causes that oblige the members to wind up the grouping. -/
inductive WindingUpCause where
  /-- (a) expiry of the contractual period, or another contractual cause. -/
  | expiry
  | contractualCause
  /-- (b) accomplishment of the purpose, or impossibility of pursuing it. -/
  | purposeAccomplished
  | purposeImpossible
  deriving DecidableEq, Repr

/-- Art. 31(2) second subparagraph: any member may petition the court from the day after the
    three-month period following the cause, if the members have not decided. -/
def earliestPetition (hol : List Date) (cause : Date) : Nat :=
  periodEnd hol cause (.months 3) + 1

/-- Whether a member may petition the court on day `day`. -/
def mayPetition (hol : List Date) (cause : Date) (membersDecided : Bool) (day : Nat) : Bool :=
  !membersDecided && decide (earliestPetition hol cause ≤ day)

/-- The petition is never available within three calendar months of the cause. -/
theorem petition_after_three_months (hol : List Date) (c : Date) (m : Bool) (d : Nat)
    (h : mayPetition hol c m d = true) : (c.addMonths 3).toDays < d := by
  simp [mayPetition, earliestPetition] at h
  have h2 := of_decide_eq_true h.2
  have := lastDay_le_periodEnd hol c (.months 3)
  simp only [Period.lastDay] at this
  omega

/-- Art. 32(1): on application of any person concerned or a competent authority, the court must
    order winding up for an infringement of Art. 3, Art. 12 or Art. 31(3), unless the affairs
    are put in order before the substantive ruling. -/
def courtMustWindUp (area : List String) (a : Activity) (addr : AddressFacts)
    (members : List Member) (putInOrder : Bool) : Bool :=
  (infringesArt3 a || !addr.valid area || !crossBorder area members) && !putInOrder

/-- Exceeding 500 employees is a ground on which the court must wind up the grouping, unless
    the situation is regularised in time. -/
theorem employees_force_winding_up (area : List String) (a : Activity) (addr : AddressFacts)
    (ms : List Member) (h : a.employees > 500) :
    courtMustWindUp area a addr ms false = true := by
  have hm := (tooManyEmployees_mem_iff a).mpr h
  simp only [courtMustWindUp, infringesArt3, Bool.and_true, Bool.not_false]
  have : (breaches a).any Breach.isArt3 = true :=
    List.any_eq_true.mpr ⟨_, hm, rfl⟩
  simp [this]

/-- Regularisation before the ruling always avoids judicial winding up under Art. 32(1). -/
theorem put_in_order_avoids (area : List String) (a : Activity) (addr : AddressFacts)
    (ms : List Member) : courtMustWindUp area a addr ms true = false := by
  simp [courtMustWindUp]

/-- Art. 32(2), (3): discretionary judicial winding up on a member's application on just and
    proper grounds, or (national option) on a competent authority's application on public
    interest grounds. -/
def courtMayWindUp (memberJustGrounds : Bool) (nationalPublicInterestOption publicInterest : Bool) :
    Bool :=
  memberJustGrounds || (nationalPublicInterestOption && publicInterest)

/-- Art. 31(1): a voluntary winding-up decision needs unanimity unless the contract provides
    otherwise. -/
theorem voluntary_winding_up_default (b : Ballot) :
    passes (requirement {} .windUp) b = b.all (·.2) := rfl

/-! ## Dates (Art. 43) -/

/-- Publication in the Official Journal: OJ L 199, 31.7.1985. -/
def published : Date := ⟨1985, 7, 31⟩

/-- Art. 43: entry into force on the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 43: date of application (except Arts. 39, 41, 42, which apply from entry into force). -/
def applicationDate : Date := ⟨1989, 7, 1⟩

/-- Art. 43: whether an article applies on a date. -/
def articleApplies (article : Nat) (d : Date) : Bool :=
  if article = 39 ∨ article = 41 ∨ article = 42 then decide (entryIntoForce ≤ d)
  else decide (applicationDate ≤ d)

/-- Art. 41(1): Member States had to adopt the Art. 39 measures before 1 July 1989. -/
def implementationDeadline : Date := ⟨1989, 7, 1⟩

/-- Art. 25: particulars required on letters and order forms. -/
def letterheadParticulars : List String :=
  ["name with EEIG", "registry and entry number", "official address",
   "managers act jointly (where applicable)", "in liquidation (where applicable)"]

end EuLaw.Company.EEIG
