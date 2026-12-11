import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/38/EC: European Works Councils (recast)

Source: Directive 2009/38/EC of the European Parliament and of the Council of 6 May 2009 on the
establishment of a European Works Council or a procedure in Community-scale undertakings and
Community-scale groups of undertakings for the purposes of informing and consulting employees
(Recast), OJ L 122, 16.5.2009, p. 28, ELI <http://data.europa.eu/eli/dir/2009/38/oj>, CELEX
32009L0038. Version used: the consolidated text 02009L0038-20151009, retrieved from CELLAR on 11
December 2026 (<http://publications.europa.eu/resource/celex/02009L0038-20151009>), which
incorporates Directive (EU) 2015/1794 (M1: the seagoing crew paragraphs of Art. 10(3)).

Directive (EU) 2025/2450 of 26 November 2025 (OJ L, 2025/2450, 11.12.2025, ELI
<http://data.europa.eu/eli/dir/2025/2450/oj>, CELEX 32025L2450) is not yet consolidated; its text
was read on CELLAR in this run and its main figures are modelled as the regime `amended2025`. By
its Art. 3 it entered into force on the twentieth day following publication (31 December 2025);
by its Art. 2(1) Member States adopt the measures by 1 January 2028 and apply them from
2 January 2029, but the deletion of Art. 14 and Art. 14a(1) to (3) apply from 2 January 2028.
Pending proposals were not checked against their text; none is modelled.

Checked figures and rules (original text, then the 2025 amendment where it changes them):
* Art. 1(2): a European Works Council or an information and consultation procedure in every
  Community-scale undertaking and group, where requested under Art. 5(1). Art. 1(3), (4):
  competence limited to transnational matters, i.e. matters concerning the undertaking or group
  as a whole or at least two undertakings or establishments in two different Member States. As
  amended: matters that can reasonably be expected to concern them, deemed met where measures
  affect workers in more than one Member State, or in one Member State with consequences for
  workers in at least one other.
* Art. 2(1)(a): Community-scale undertaking: at least 1 000 employees within the Member States
  and at least 150 employees in each of at least two Member States. Art. 2(1)(c):
  Community-scale group: at least 1 000 employees within the Member States, at least two group
  undertakings in different Member States, and at least one group undertaking with at least 150
  employees in one Member State and at least one other with at least 150 in another. Art. 2(2):
  thresholds on the average number of employees, part-timers included, over the previous two
  years, calculated under national law or practice.
* Art. 3(2): dominant influence presumed, without prejudice to proof to the contrary, on (a) a
  majority of the subscribed capital, (b) a majority of the votes or (c) the power to appoint
  more than half of the administrative, management or supervisory body. Art. 3(4): not for
  companies referred to in Art. 3(5)(a) or (c) of Regulation 139/2004. Art. 3(5): no presumption
  solely because of an office holder in insolvency or analogous proceedings. Art. 3(7): in a
  conflict, the undertaking meeting point (c) is the controlling one.
* Art. 4(2): where central management is outside the Member States, its representative agent,
  failing which the management of the establishment or group undertaking employing the greatest
  number of employees in any one Member State. Art. 4(4): duty to obtain and transmit the
  information needed to start negotiations, in particular on the number of employees.
* Art. 5(1): negotiations on central management's initiative or on a written request of at least
  100 employees or their representatives in at least two undertakings or establishments in at
  least two different Member States (as amended: "joint or separate" request). Art. 5(2)(b): one
  seat per portion of 10 %, or a fraction thereof, of the employees in all the Member States (as
  amended, striving for at least 40 % of women and of men). Art. 5(5): decision by at least
  two-thirds of the votes not to open or to terminate negotiations; Annex I then does not apply;
  a new request at the earliest two years later unless the parties lay down a shorter period.
* Art. 6(2): content (a) to (g) of the agreement; as amended, (f) covers experts and training,
  and Art. 6(2a) the 40 % gender objective. Art. 6(5): the special negotiating body acts by a
  majority of its members.
* Art. 7(1): the subsidiary requirements apply where the parties so decide, where central
  management refuses to commence negotiations within six months of the request (as amended: does
  not convene the first meeting within six months), or where no agreement is concluded within
  three years of the request and no Art. 5(5) decision was taken (two years for formerly
  exempted undertakings, Art. 14b as amended).
* Art. 13: on a significant change of structure, new negotiations; at least three members of
  each existing European Works Council join the special negotiating body.
* Art. 14(1): no obligations where (a) a workforce-wide agreement under Art. 13(1) of Directive
  94/45/EC or Art. 3(1) of Directive 97/74/EC exists, or (b) an agreement under Art. 6 of
  Directive 94/45/EC was signed or revised between 5 June 2009 and 5 June 2011. Art. 14(2): on
  expiry without renewal or revision, the Directive applies. Deleted by Directive 2025/2450 from
  2 January 2028; Art. 14a: adaptation of agreements concluded before 2 January 2029 on request
  after 1 January 2028, with Annex I applying if no agreement is reached within two years.
* Art. 15: Commission report by 5 June 2016. Art. 16(1): transposition by 5 June 2011.
  Art. 17: Directive 94/45/EC repealed with effect from 6 June 2011. Art. 18: entry into force
  on the 20th day following publication (5 June 2009); the unchanged provisions apply from
  6 June 2011.
* Annex I(1)(c): seats of the European Works Council allocated like those of the special
  negotiating body. Annex I(1)(d): a select committee of at most five members. Annex I(1)(f):
  after four years, examination whether to negotiate an agreement. Annex I(2): the right to meet
  central management once a year; as amended, in person at least twice a year. Annex I(1)(b) as
  amended: to the extent possible, at least 40 % of women and of men. Annex I(3): exceptional
  circumstances; as amended, only where urgency does not allow waiting for the next meeting.

Case law of the Court of Justice (operative parts read on CELLAR in this run, all on Directive
94/45/EC, whose Arts. 4(1) and 11 correspond to Art. 4 of this Directive):
* C-62/99 Bofrost: an undertaking of a group must supply information to the internal employee
  representative bodies even before it is established that the management addressed is that of
  a controlling undertaking, including information on the structure of the group that it
  possesses or can obtain.
* C-440/00 Kühne & Nagel: with central management outside the Member States, the deemed
  central management under Art. 4(2) bears the information duty and the other group
  undertakings in the Member States must supply it with the information they hold or can obtain.
* C-349/01 ADS Anker: central management (or deemed central management) must supply another
  group undertaking in another Member State with the information its employees' representatives
  request from it, where that undertaking does not hold it and it is essential for opening
  negotiations.

## Assumptions

* Workforces are given as averages already computed under Art. 2(2) by the national method.
* A workforce is a list of `(Member State, employees)` entries; Member States are numbered, and
  employees outside the Member States are not listed. Entries for the same Member State add up.
* Art. 2(1)(c): each list element is a distinct group undertaking; "situated in" a Member State
  is the `seat` field.
* Art. 5(1): a request is a list of signatures by unit (undertaking or establishment, numbered
  across the group) with the employees signing or represented. Under the original text separate
  requests are assessed one by one; from 2 January 2029 joint or separate requests are added up.
  The original text is silent on separate requests; this conservative reading is a choice.
* Art. 5(2)(b) and Annex I(1)(c): the seats of a Member State are the ceiling of ten times its
  share of the total workforce.
* Art. 5(5): "two-thirds of the votes" is read as of the votes of all members; the earliest new
  request is the day after the two-year period computed under Reg. 1182/71, Art. 3(2)(c),
  without the working-day extension of Art. 3(4) (it is a waiting period, not a time limit).
* Art. 7(1): the six-month and three-year periods are computed under Reg. 1182/71, Art. 3,
  holidays given; the subsidiary requirements apply from the day after the period ends, as long
  as no Art. 6 agreement and no Art. 5(5) decision has been made. The regime is chosen by the
  caller (`regimeOn` gives the one applicable at a date, assuming timely transposition).
* Annex I(1)(d): a select committee has at least one member.
* Art. 6(2)(e): "where necessary"; the input is true if addressed or not necessary.
* Qualitative duties (Arts. 8 to 12, Art. 4(4), Annex I(3)) are Boolean inputs at most.
-/

namespace EuLaw.Social.EuropeanWorksCouncils

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 14 to 18; Directive 2025/2450, Arts. 2 and 3) -/

/-- Art. 18: publication in OJ L 122 of 16 May 2009. -/
def published : Date := ⟨2009, 5, 16⟩

/-- Art. 18, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := ⟨2009, 6, 5⟩

/-- Art. 18, first paragraph, computed with the Official Journal rule. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 16(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2011, 6, 5⟩

/-- Art. 18, second paragraph, and Art. 17: unchanged provisions apply, and Directive 94/45/EC is
    repealed, from 6 June 2011. -/
def applicationDate : Date := ⟨2011, 6, 6⟩

/-- Art. 15: the Commission report is due by 5 June 2016. -/
def reportDue : Date := ⟨2016, 6, 5⟩

/-- Art. 14(1)(b): first day of the window for signing or revising an agreement. -/
def windowStart : Date := ⟨2009, 6, 5⟩

/-- Art. 14(1)(b): last day of the window for signing or revising an agreement. -/
def windowEnd : Date := ⟨2011, 6, 5⟩

/-- Directive 2025/2450, Art. 3: published in the Official Journal on 11 December 2025. -/
def amendPublished : Date := ⟨2025, 12, 11⟩

/-- Directive 2025/2450, Art. 3: entry into force on 31 December 2025 (also named in Art. 14a). -/
def amendInForce : Date := ⟨2025, 12, 31⟩

/-- Directive 2025/2450, Art. 3, computed with the Official Journal rule. -/
theorem amendInForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amendPublished none = amendInForce := by
  decide

/-- Directive 2025/2450, Art. 2(1): measures adopted and published by 1 January 2028; also the
    date after which Art. 14a(1) applies to agreements. -/
def amendTransposition : Date := ⟨2028, 1, 1⟩

/-- Directive 2025/2450, Art. 2(1): deletion of Art. 14 and Art. 14a(1) to (3) apply from
    2 January 2028. -/
def art14Deleted : Date := ⟨2028, 1, 2⟩

/-- Directive 2025/2450, Art. 2(1): the other amendments apply from 2 January 2029. -/
def amendApplication : Date := ⟨2029, 1, 2⟩

/-- Directive 2025/2450, Art. 2(1): the version of the rules applied, the 2009 text or the text
    as amended. -/
inductive Regime where
  /-- Directive 2009/38/EC as consolidated in 2015. -/
  | original
  /-- As amended by Directive 2025/2450 (applicable from 2 January 2029). -/
  | amended2025
  deriving DecidableEq, Repr

/-- Directive 2025/2450, Art. 2(1): the regime applicable on a date, assuming timely
    transposition. -/
def regimeOn (d : Date) : Regime := if d < amendApplication then .original else .amended2025

/-! ## Scope (Arts. 2 and 3) -/

/-- Helper for Art. 2: sum of a list of numbers. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

/-- Helper for Arts. 1(4), 2 and 5(1): the list without repeated elements. -/
def dedup : List Nat → List Nat
  | [] => []
  | x :: xs => if xs.contains x then dedup xs else x :: dedup xs

/-- Art. 2(1)(a), (c): employees in one Member State, averaged under Art. 2(2). -/
structure Staff where
  /-- The Member State. -/
  state : Nat
  /-- Average number of employees there. -/
  employees : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): employees within the Member States. -/
def totalEmployees (ws : List Staff) : Nat := sumNat (ws.map (·.employees))

/-- Art. 2(1)(a): employees in Member State `s`. -/
def employeesIn (ws : List Staff) (s : Nat) : Nat :=
  sumNat ((ws.filter (·.state == s)).map (·.employees))

/-- Art. 2(1)(a): the Member States in which there are employees. -/
def states (ws : List Staff) : List Nat := dedup (ws.map (·.state))

/-- Art. 2(1)(a), (c): the Member States with at least `k` employees. -/
def statesWithAtLeast (k : Nat) (ws : List Staff) : List Nat :=
  (states ws).filter (fun s => k ≤ employeesIn ws s)

/-- Art. 2(1)(a): the two thresholds, on the total and on the number of Member States with at
    least 150 employees. -/
def communityScaleCounts (total statesWith150 : Nat) : Bool :=
  1000 ≤ total && 2 ≤ statesWith150

/-- Art. 2(1)(a): Community-scale undertaking. -/
def isCommunityScaleUndertaking (ws : List Staff) : Bool :=
  communityScaleCounts (totalEmployees ws) (statesWithAtLeast 150 ws).length

/-- Art. 2(1)(a): the thresholds, stated as a proposition. -/
theorem communityScaleCounts_iff (t n : Nat) :
    communityScaleCounts t n = true ↔ 1000 ≤ t ∧ 2 ≤ n := by
  simp [communityScaleCounts]

/-- Art. 2(1)(a): more employees or more Member States above 150 never lose the status. -/
theorem communityScaleCounts_mono {t t' n n' : Nat} (ht : t ≤ t') (hn : n ≤ n')
    (h : communityScaleCounts t n = true) : communityScaleCounts t' n' = true := by
  rw [communityScaleCounts_iff] at *
  omega

/-- Art. 2(1)(a): 999 employees are never enough. -/
theorem below_1000 (n : Nat) : communityScaleCounts 999 n = false := by
  simp [communityScaleCounts]

/-- Art. 2(1)(a): a workforce in a single Member State is never enough. -/
theorem single_state (t : Nat) : communityScaleCounts t 1 = false := by
  simp [communityScaleCounts]

/-- Art. 2(1)(b), (c): a group undertaking. -/
structure GroupUndertaking where
  /-- The Member State in which it is situated. -/
  seat : Nat
  /-- Its employees within the Member States. -/
  staff : List Staff
  deriving Repr

/-- Helper for Arts. 2(1)(c): some two distinct elements of the list satisfy `p` in some order. -/
def anyPair {α : Type} (p : α → α → Bool) : List α → Bool
  | [] => false
  | a :: rest => rest.any (fun b => p a b || p b a) || anyPair p rest

/-- Art. 2(1)(c), second indent: two group undertakings in different Member States. -/
def differentSeats (a b : GroupUndertaking) : Bool := a.seat != b.seat

/-- Art. 2(1)(c), third indent: one group undertaking with at least 150 employees in one Member
    State and the other with at least 150 in another Member State. -/
def pair150 (a b : GroupUndertaking) : Bool :=
  (statesWithAtLeast 150 a.staff).any fun s =>
    (statesWithAtLeast 150 b.staff).any fun t => s != t

/-- Art. 2(1)(c), first indent: employees of the group within the Member States. -/
def groupTotal (g : List GroupUndertaking) : Nat := sumNat (g.map fun u => totalEmployees u.staff)

/-- Art. 2(1)(c): Community-scale group of undertakings. -/
def isCommunityScaleGroup (g : List GroupUndertaking) : Bool :=
  1000 ≤ groupTotal g && anyPair differentSeats g && anyPair pair150 g

/-- Art. 2(1)(c): a group needs at least two group undertakings. -/
theorem single_undertaking_not_group (u : GroupUndertaking) :
    isCommunityScaleGroup [u] = false := by
  simp [isCommunityScaleGroup, anyPair]

/-- Art. 2(1)(c): a group qualifies only with at least 1 000 employees. -/
theorem group_total_ge {g : List GroupUndertaking} (h : isCommunityScaleGroup g = true) :
    1000 ≤ groupTotal g := by
  simp only [isCommunityScaleGroup, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 2(1)(c), example: a parent with 900 employees in Member State 1 and a subsidiary with
    150 in Member State 2. -/
def exampleGroup : List GroupUndertaking :=
  [⟨1, [⟨1, 900⟩]⟩, ⟨2, [⟨2, 150⟩]⟩]

/-- Art. 2(1)(a) and (c): the group is a Community-scale group although neither undertaking is a
    Community-scale undertaking on its own. -/
theorem group_without_undertaking :
    isCommunityScaleGroup exampleGroup = true ∧
      ∀ u ∈ exampleGroup, isCommunityScaleUndertaking u.staff = false := by
  decide

/-- Art. 3(2) to (5): facts on the relation between two undertakings. -/
structure ControlFacts where
  /-- Art. 3(2)(a): majority of the subscribed capital. -/
  capitalMajority : Bool
  /-- Art. 3(2)(b): majority of the votes. -/
  votingMajority : Bool
  /-- Art. 3(2)(c): can appoint more than half of the members of the governing body. -/
  appointsMajority : Bool
  /-- Art. 3(1): dominant influence shown otherwise (ownership, rules, etc.). -/
  dominantInfluenceShown : Bool
  /-- Art. 3(2): the presumption is rebutted by proof to the contrary. -/
  rebutted : Bool
  /-- Art. 3(4): a company referred to in Art. 3(5)(a) or (c) of Regulation 139/2004. -/
  excludedHolding : Bool
  /-- Art. 3(5): the criteria are met only through an office holder in insolvency or analogous
      proceedings. -/
  officeHolderOnly : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the presumption criteria. -/
def presumed (f : ControlFacts) : Bool :=
  f.capitalMajority || f.votingMajority || f.appointsMajority

/-- Art. 3(1) to (5): controlling undertaking. -/
def isControlling (f : ControlFacts) : Bool :=
  !f.excludedHolding &&
    ((presumed f && !f.rebutted && !f.officeHolderOnly) || f.dominantInfluenceShown)

/-- Art. 3(4): an excluded holding company is never a controlling undertaking. -/
theorem excluded_not_controlling (f : ControlFacts) (h : f.excludedHolding = true) :
    isControlling f = false := by
  simp [isControlling, h]

/-- Art. 3(7): among candidate controlling undertakings (identifier and facts), the first one
    meeting Art. 3(2)(c), else the only one meeting the presumption, else undetermined. -/
def resolveControl (cs : List (Nat × ControlFacts)) : Option Nat :=
  match cs.find? (fun c => c.2.appointsMajority) with
  | some c => some c.1
  | none =>
    match cs.filter (fun c => presumed c.2) with
    | [c] => some c.1
    | _ => none

/-- Art. 3(7): if a candidate meets point (c), the undertaking chosen meets point (c). -/
theorem resolveControl_appoints (cs : List (Nat × ControlFacts))
    (h : ∃ c ∈ cs, c.2.appointsMajority = true) :
    ∃ c ∈ cs, c.2.appointsMajority = true ∧ resolveControl cs = some c.1 := by
  cases hf : cs.find? (fun c => c.2.appointsMajority) with
  | none =>
    obtain ⟨c, hc, hp⟩ := h
    rw [List.find?_eq_none] at hf
    exact absurd hp (hf c hc)
  | some c =>
    refine ⟨c, List.mem_of_find?_eq_some hf, by simpa using List.find?_some hf, ?_⟩
    simp [resolveControl, hf]

/-! ## Responsibility and information (Art. 4) -/

/-- Art. 4(1), (2): who bears the responsibility for setting up the council or procedure. -/
inductive Responsible where
  /-- Art. 4(1): central management. -/
  | centralManagement
  /-- Art. 4(2), first subparagraph: its representative agent in a Member State. -/
  | representativeAgent
  /-- Art. 4(2), second subparagraph: the establishment or group undertaking with the greatest
      number of employees in any one Member State. -/
  | largestEmployer
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3): the responsible (or deemed) central management. -/
def responsible (centralInMemberState hasRepresentative : Bool) : Responsible :=
  if centralInMemberState then .centralManagement
  else if hasRepresentative then .representativeAgent
  else .largestEmployer

/-- Art. 4(4), as read in C-62/99, C-440/00 and C-349/01: a request for information addressed to
    an undertaking of the group. -/
structure InfoRequest where
  /-- The addressee is a group undertaking or establishment in a Member State (or central or
      deemed central management). -/
  addresseeInGroupInMemberState : Bool
  /-- The information is essential to opening negotiations (including the group structure). -/
  essential : Bool
  /-- The addressee holds the information or can obtain it. -/
  holdsOrCanObtain : Bool
  /-- It is already established that the management addressed controls the group. -/
  controlEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4) (C-62/99 Bofrost, C-440/00 Kühne & Nagel, C-349/01 ADS Anker): the addressee must
    supply the information. -/
def mustSupply (r : InfoRequest) : Bool :=
  r.addresseeInGroupInMemberState && r.essential && r.holdsOrCanObtain

/-- Art. 4(4), C-62/99 Bofrost: the duty does not wait until control is established. -/
theorem mustSupply_before_control (r : InfoRequest) (b : Bool) :
    mustSupply { r with controlEstablished := b } = mustSupply r := rfl

/-! ## Transnational matters (Art. 1(3), (4)) -/

/-- Art. 1(4): a matter considered by management. -/
structure Matter where
  /-- It concerns the undertaking or group as a whole. -/
  concernsWhole : Bool
  /-- Member States whose workers it concerns (original) or is expected to affect (amended). -/
  directlyAffected : List Nat
  /-- Member States whose workers are expected to be affected by its consequences (amended
      Art. 1(4)(b)). -/
  consequencesIn : List Nat
  deriving DecidableEq, Repr

/-- Art. 1(4): transnational matter, in the original and amended wording. -/
def transnational : Regime → Matter → Bool
  | .original, m => m.concernsWhole || 2 ≤ (dedup m.directlyAffected).length
  | .amended2025, m =>
    m.concernsWhole || 2 ≤ (dedup m.directlyAffected).length ||
      (1 ≤ m.directlyAffected.length &&
        2 ≤ (dedup (m.directlyAffected ++ m.consequencesIn)).length)

/-- Art. 1(4): the amended wording keeps every matter that was transnational. -/
theorem transnational_widened (m : Matter) (h : transnational .original m = true) :
    transnational .amended2025 m = true := by
  simp only [transnational, Bool.or_eq_true] at h ⊢
  rcases h with h | h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr h)

/-- Art. 1(4)(b) as amended: a measure in one Member State with consequences in another. -/
def relocationMatter : Matter := ⟨false, [1], [2]⟩

/-- Art. 1(4): the amendment strictly widens the notion. -/
theorem transnational_strictly_wider :
    transnational .original relocationMatter = false ∧
      transnational .amended2025 relocationMatter = true := by
  decide

/-! ## Request (Art. 5(1), Art. 13) -/

/-- Art. 5(1): signatures of a written request from one undertaking or establishment. -/
structure Signature where
  /-- Member State of the unit. -/
  state : Nat
  /-- The undertaking or establishment (numbered across the group). -/
  unit : Nat
  /-- Employees signing, or represented by the signing representatives. -/
  employees : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): at least 100 employees or their representatives in at least two undertakings or
    establishments in at least two different Member States. -/
def validRequest (sig : List Signature) : Bool :=
  100 ≤ sumNat (sig.map (·.employees)) && 2 ≤ (dedup (sig.map (·.unit))).length &&
    2 ≤ (dedup (sig.map (·.state))).length

/-- Art. 5(1): several requests; as amended, joint or separate requests add up. -/
def validRequests : Regime → List (List Signature) → Bool
  | .original, rs => rs.any validRequest
  | .amended2025, rs => validRequest rs.flatten

/-- Art. 5(1): a single request is assessed alike in both regimes. -/
theorem validRequests_single (r : Regime) (s : List Signature) :
    validRequests r [s] = validRequest s := by
  cases r <;> simp [validRequests]

/-- Art. 5(1): 99 employees are never enough. -/
theorem request_needs_100 (sig : List Signature) (h : sumNat (sig.map (·.employees)) ≤ 99) :
    validRequest sig = false := by
  simp only [validRequest, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; left; omega

/-! ## Seats (Art. 5(2)(b), Annex I(1)(c)) -/

/-- Art. 5(2)(b): seats of a Member State with `e` employees out of `T` in all the Member States:
    one per portion of 10 % of `T` or fraction thereof, the ceiling of `10 e / T`. -/
def seatsFor (T e : Nat) : Nat := (10 * e + T - 1) / T

/-- Art. 5(2)(b): the seats of each Member State, from its employees. -/
def snbSeats (es : List Nat) : List Nat := es.map (seatsFor (sumNat es))

/-- Annex I(1)(c): the European Works Council seats follow the same rule. -/
def ewcSeats (es : List Nat) : List Nat := snbSeats es

/-- Helper for Art. 5(2)(b): sum of seats for a fixed total. -/
def sumSeats (T : Nat) (es : List Nat) : Nat := sumNat (es.map (seatsFor T))

/-- Art. 5(2)(b): the ceiling is exact: `10 e ≤ T s < 10 e + T`. -/
theorem seatsFor_bounds {T : Nat} (e : Nat) (hT : 0 < T) :
    10 * e ≤ T * seatsFor T e ∧ T * seatsFor T e + 1 ≤ 10 * e + T := by
  unfold seatsFor
  have h1 := Nat.div_add_mod (10 * e + T - 1) T
  have h2 := Nat.mod_lt (10 * e + T - 1) hT
  generalize (10 * e + T - 1) / T = q at *
  generalize (10 * e + T - 1) % T = r at *
  generalize T * q = p at *
  omega

/-- Art. 5(2)(b): every Member State with employees has at least one seat. -/
theorem seatsFor_pos {T e : Nat} (hT : 0 < T) (he : 0 < e) : 0 < seatsFor T e := by
  have h := (seatsFor_bounds e hT).1
  rcases Nat.eq_zero_or_pos (seatsFor T e) with h0 | h0
  · rw [h0, Nat.mul_zero] at h; omega
  · exact h0

/-- Art. 5(2)(b): a Member State without employees has no seat. -/
theorem seatsFor_zero {T : Nat} (hT : 0 < T) : seatsFor T 0 = 0 := by
  unfold seatsFor
  exact Nat.div_eq_of_lt (by omega)

/-- Art. 5(2)(b): no Member State has more than ten seats. -/
theorem seatsFor_le_ten {T e : Nat} (hT : 0 < T) (he : e ≤ T) : seatsFor T e ≤ 10 := by
  have h := (seatsFor_bounds e hT).2
  apply Nat.le_of_not_lt
  intro hlt
  have hm : T * 11 ≤ T * seatsFor T e := Nat.mul_le_mul (Nat.le_refl T) hlt
  omega

/-- Helper for Art. 5(2)(b): the bounds summed over Member States. -/
theorem sumSeats_bounds {T : Nat} (hT : 0 < T) : ∀ es : List Nat,
    10 * sumNat es ≤ T * sumSeats T es ∧
      T * sumSeats T es + es.length ≤ 10 * sumNat es + es.length * T
  | [] => by simp [sumSeats, sumNat]
  | e :: es => by
    have ih := sumSeats_bounds hT es
    have hb := seatsFor_bounds e hT
    have hs : sumSeats T (e :: es) = seatsFor T e + sumSeats T es := rfl
    have hn : sumNat (e :: es) = e + sumNat es := rfl
    rw [hs, hn, Nat.mul_add T, List.length_cons, Nat.add_mul]
    omega

/-- Art. 5(2)(b): a special negotiating body has at least ten members and fewer than ten plus
    the number of Member States with employees. -/
theorem snb_size_bounds (es : List Nat) (hT : 0 < sumNat es) :
    10 ≤ sumNat (snbSeats es) ∧ sumNat (snbSeats es) < 10 + es.length := by
  have hb := sumSeats_bounds hT es
  have hs : sumNat (snbSeats es) = sumSeats (sumNat es) es := rfl
  rw [hs]
  have hlen : 0 < es.length := by
    cases es with
    | nil => simp [sumNat] at hT
    | cons => simp
  generalize sumNat es = T at *
  generalize sumSeats T es = S at *
  constructor
  · apply Nat.le_of_not_lt
    intro hlt
    have hm : T * S ≤ T * 9 := Nat.mul_le_mul (Nat.le_refl T) (by omega)
    omega
  · apply Nat.lt_of_not_le
    intro hle
    have hm : T * (10 + es.length) ≤ T * S := Nat.mul_le_mul (Nat.le_refl T) hle
    rw [Nat.mul_add, Nat.mul_comm T es.length] at hm
    omega

/-- Art. 5(2)(b): a Member State's seats are not monotone in its own share alone: the same 150
    employees give two seats out of 1 000 but one out of 2 000. -/
theorem seats_depend_on_total : seatsFor 1000 150 = 2 ∧ seatsFor 2000 150 = 1 := by decide

/-- Art. 5(2)(b), Art. 6(2a) and Annex I(1)(b) as amended: women and men each at least 40 %. -/
def genderBalanced (women men : Nat) : Bool :=
  2 * (women + men) ≤ 5 * women && 2 * (women + men) ≤ 5 * men

/-- Art. 6(2a) as amended: a balanced body has at least one woman and one man. -/
theorem genderBalanced_both {w m : Nat} (hpos : 0 < w + m) (h : genderBalanced w m = true) :
    1 ≤ w ∧ 1 ≤ m := by
  simp only [genderBalanced, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 6(2a) and Annex I(1)(b) as amended: a select committee of five is balanced only with at
    least two women and two men. -/
theorem genderBalanced_five {w m : Nat} (h5 : w + m = 5) (h : genderBalanced w m = true) :
    2 ≤ w ∧ 2 ≤ m := by
  simp only [genderBalanced, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Votes (Art. 5(5), Art. 6(5)) and the two-year bar -/

/-- Art. 5(5): decision not to open or to terminate negotiations, by at least two-thirds. -/
def twoThirds (votesFor members : Nat) : Bool := 0 < members && 2 * members ≤ 3 * votesFor

/-- Art. 6(5): agreement concluded by a majority of the members. -/
def majority (votesFor members : Nat) : Bool := members < 2 * votesFor

/-- Arts. 5(5) and 6(5): a two-thirds vote is also a majority. -/
theorem twoThirds_majority {v n : Nat} (h : twoThirds v n = true) : majority v n = true := by
  simp only [twoThirds, majority, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 5(5): months before a new request, two years unless the parties set a shorter period. -/
def barMonths : Option Nat → Nat
  | none => 24
  | some m => min m 24

/-- Art. 5(5): earliest day for a new request after the decision. -/
def earliestNewRequest (decision : Date) (agreedMonths : Option Nat) : Date :=
  Date.ofDays ((decision.addMonths (barMonths agreedMonths)).toDays + 1)

/-- Art. 5(5): the default bar is the day after a two-year period under Reg. 1182/71. -/
theorem bar_is_two_years (d : Date) :
    (earliestNewRequest d none).toDays = Period.lastDay d (.years 2) + 1 :=
  (Date.ofDays_spec _).2

/-- Helper for Arts. 5(5) and 7: adding more months never gives an earlier date. -/
theorem addMonths_key_le_of_le (d : Date) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  simp only [Date.addMonths, Date.key]
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    omega

/-- Art. 5(5): the new request is later than the decision. -/
theorem decision_lt_earliest {d : Date} (hd : d.Valid) (o : Option Nat) :
    d < earliestNewRequest d o := by
  show d.toDays < (earliestNewRequest d o).toDays
  simp only [earliestNewRequest]
  rw [(Date.ofDays_spec _).2]
  have := Date.toDays_le_addMonths hd (barMonths o)
  omega

/-- Art. 5(5): an agreed period can only shorten the bar. -/
theorem agreed_bar_shorter {d : Date} (hd : d.Valid) (m : Nat) :
    earliestNewRequest d (some m) ≤ earliestNewRequest d none := by
  show (earliestNewRequest d (some m)).toDays ≤ (earliestNewRequest d none).toDays
  simp only [earliestNewRequest, barMonths]
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  have := Date.toDays_le_of_key_le (Date.addMonths_valid hd _) (Date.addMonths_valid hd _)
    (addMonths_key_le_of_le d (Nat.min_le_right m 24))
  omega

/-! ## Subsidiary requirements (Art. 7, Art. 14b) -/

/-- Art. 7(1): the course of negotiations after a request under Art. 5(1). -/
structure Negotiation where
  /-- Art. 5(1): date of the written request. -/
  request : Date
  /-- Art. 7(1), first indent: central management and the body decide to apply Annex I. -/
  jointDecision : Bool
  /-- Art. 7(1), second indent: negotiations commenced (original) or first meeting convened
      (amended), if so. -/
  started : Option Date
  /-- Art. 6: date of the agreement, if any. -/
  agreement : Option Date
  /-- Art. 5(5): date of a decision not to open or to terminate negotiations, if any. -/
  art55Decision : Option Date
  /-- Art. 14b as amended: a workforce-wide agreement from before Directive 94/45/EC applied is
      still in force. -/
  formerlyExempted : Bool
  deriving DecidableEq, Repr

/-- Helper for Art. 7(1): the event happened on or before day `n`. -/
def happenedBy : Option Date → Nat → Bool
  | some x, n => decide (x.toDays ≤ n)
  | none, _ => false

/-- Art. 7(1), second indent: last day of the six months to start, under Reg. 1182/71. -/
def refusalDeadline (hol : List Date) (n : Negotiation) : Nat :=
  periodEnd hol n.request (.months 6)

/-- Art. 7(1), third indent: three years (36 months); two years for formerly exempted
    undertakings under Art. 14b as amended. -/
def negotiationMonths : Regime → Negotiation → Nat
  | .original, _ => 36
  | .amended2025, n => if n.formerlyExempted then 24 else 36

/-- Art. 7(1), third indent: last day of the negotiation period, under Reg. 1182/71. -/
def deadlockDeadline (hol : List Date) (r : Regime) (n : Negotiation) : Nat :=
  periodEnd hol n.request (.months (negotiationMonths r n))

/-- Art. 7(1) and Art. 5(5), second subparagraph: the subsidiary requirements apply on day `d`. -/
def subsidiaryApply (hol : List Date) (r : Regime) (n : Negotiation) (d : Date) : Bool :=
  !happenedBy n.art55Decision d.toDays && !happenedBy n.agreement d.toDays &&
    (n.jointDecision ||
      (decide (refusalDeadline hol n < d.toDays) && !happenedBy n.started (refusalDeadline hol n)) ||
      decide (deadlockDeadline hol r n < d.toDays))

/-- Helper for Art. 7(1): a longer period under Reg. 1182/71 never ends earlier. -/
theorem periodEnd_months_mono (hol : List Date) {e : Date} (he : e.Valid) {m n : Nat}
    (h1 : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol e (.months m) ≤ periodEnd hol e (.months n) := by
  have hd := Date.toDays_le_of_key_le (Date.addMonths_valid he m) (Date.addMonths_valid he n)
    (addMonths_key_le_of_le e h)
  have hw := nextWorkingDay_mono hol hd
  have h2 : 1 ≤ n := Nat.le_trans h1 h
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay, ge_iff_le, h1, h2, decide_true,
    ↓reduceIte]
  omega

/-- Art. 7(1): the six-month period ends no later than the negotiation period. -/
theorem refusal_before_deadlock (hol : List Date) (r : Regime) (n : Negotiation)
    (hv : n.request.Valid) : refusalDeadline hol n ≤ deadlockDeadline hol r n := by
  apply periodEnd_months_mono hol hv (by decide)
  cases r
  · show 6 ≤ 36; decide
  · simp only [negotiationMonths]; split <;> decide

/-- Art. 14b as amended: the period is shorter for formerly exempted undertakings. -/
theorem formerlyExempted_shorter (hol : List Date) (n : Negotiation) (hv : n.request.Valid)
    (hx : n.formerlyExempted = true) :
    deadlockDeadline hol .amended2025 n ≤ deadlockDeadline hol .original n := by
  apply periodEnd_months_mono hol hv <;> simp [negotiationMonths, hx]

/-- Art. 5(5), second subparagraph: after a decision not to negotiate, Annex I never applies. -/
theorem no_subsidiary_after_art55 (hol : List Date) (r : Regime) (n : Negotiation) (d : Date)
    (h : happenedBy n.art55Decision d.toDays = true) : subsidiaryApply hol r n d = false := by
  simp [subsidiaryApply, h]

/-- Art. 6(4): once an agreement is concluded, Annex I does not apply (unless it so provides,
    not modelled). -/
theorem no_subsidiary_after_agreement (hol : List Date) (r : Regime) (n : Negotiation)
    (d : Date) (h : happenedBy n.agreement d.toDays = true) : subsidiaryApply hol r n d = false := by
  simp [subsidiaryApply, h]

/-- Art. 7(1), third indent: after the negotiation period, without agreement or Art. 5(5)
    decision, Annex I applies. -/
theorem subsidiary_after_deadlock (hol : List Date) (r : Regime) (n : Negotiation) (d : Date)
    (h1 : happenedBy n.art55Decision d.toDays = false)
    (h2 : happenedBy n.agreement d.toDays = false)
    (h3 : deadlockDeadline hol r n < d.toDays) : subsidiaryApply hol r n d = true := by
  simp [subsidiaryApply, h1, h2, h3]

/-! ## Agreement (Art. 6) and adaptation (Art. 13) -/

/-- Art. 6(2): the points an agreement determines. -/
structure AgreementContent where
  /-- Art. 6(2)(a): undertakings or establishments covered. -/
  covered : Bool
  /-- Art. 6(2)(b): composition, members, seats, term of office. -/
  composition : Bool
  /-- Art. 6(2)(c): functions, procedure, links with national bodies. -/
  functions : Bool
  /-- Art. 6(2)(d): venue, frequency, duration (and format, as amended) of meetings. -/
  meetings : Bool
  /-- Art. 6(2)(e): select committee, where necessary (true if not necessary). -/
  selectCommittee : Bool
  /-- Art. 6(2)(f): financial and material resources. -/
  resources : Bool
  /-- Art. 6(2)(f)(i), (ii) as amended: experts (legal experts included) and training. -/
  expertsAndTraining : Bool
  /-- Art. 6(2)(g): entry into force, duration, amendment, termination, renegotiation. -/
  duration : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the agreement addresses every point required by the regime. -/
def contentComplete : Regime → AgreementContent → Bool
  | .original, c => c.covered && c.composition && c.functions && c.meetings &&
      c.selectCommittee && c.resources && c.duration
  | .amended2025, c => c.covered && c.composition && c.functions && c.meetings &&
      c.selectCommittee && c.resources && c.expertsAndTraining && c.duration

/-- Art. 6(2) and Art. 14a(1): an agreement complete under the amended text is complete under the
    original one. -/
theorem complete_amended_original (c : AgreementContent)
    (h : contentComplete .amended2025 c = true) : contentComplete .original c = true := by
  simp_all [contentComplete]

/-- Art. 13, second paragraph: minimum size of the special negotiating body on adaptation: the
    seats under Art. 5(2) plus three members of each existing council. -/
def adaptationSnbMin (seats existingCouncils : Nat) : Nat := seats + 3 * existingCouncils

/-- Art. 13: with one existing council, at least three more members. -/
theorem adaptation_three (s : Nat) : adaptationSnbMin s 1 = s + 3 := rfl

/-! ## Agreements in force (Art. 14) and transitional rules (Arts. 14a, 14b as amended) -/

/-- Art. 14(1): an existing agreement. -/
structure PriorAgreement where
  /-- Art. 14(1)(a): a workforce-wide agreement under Art. 13(1) of Directive 94/45/EC or
      Art. 3(1) of Directive 97/74/EC. -/
  preDirective : Bool
  /-- Art. 14(1)(b): date of signature or revision of an agreement under Art. 6 of Directive
      94/45/EC, if any. -/
  signedOrRevised : Option Date
  /-- Art. 14(2): expired without being renewed or revised. -/
  expired : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1)(b): signed or revised between 5 June 2009 and 5 June 2011. -/
def inWindow : Option Date → Bool
  | some x => decide (windowStart ≤ x) && decide (x ≤ windowEnd)
  | none => false

/-- Art. 14: the obligations of the Directive do not apply on day `d`. -/
def exemptArt14 (a : PriorAgreement) (d : Date) : Bool :=
  decide (d < art14Deleted) && !a.expired && (a.preDirective || inWindow a.signedOrRevised)

/-- Art. 14 as deleted by Directive 2025/2450: no exemption from 2 January 2028. -/
theorem exempt_ends (a : PriorAgreement) (d : Date) (h : exemptArt14 a d = true) :
    d < art14Deleted := by
  simp only [exemptArt14, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 14(2): an expired agreement exempts nothing. -/
theorem expired_not_exempt (a : PriorAgreement) (d : Date) (h : a.expired = true) :
    exemptArt14 a d = false := by
  simp [exemptArt14, h]

/-- Art. 14a(1) as amended: an agreement concluded before 2 January 2029, missing elements of
    Art. 6 as amended, with a request after 1 January 2028. -/
def art14aEligible (concluded requestDate : Date) (missingElements : Bool) : Bool :=
  decide (concluded < amendApplication) && decide (amendTransposition < requestDate) &&
    missingElements

/-- Art. 14a(3) as amended: Annex I applies on day `d` when the adaptation started on `start`
    has led to no agreement within two years. -/
def art14aFallback (hol : List Date) (start : Date) (agreement : Option Date) (d : Date) : Bool :=
  decide (periodEnd hol start (.years 2) < d.toDays) && !happenedBy agreement d.toDays

/-! ## Annex I: subsidiary requirements -/

/-- Annex I(2): ordinary meetings with central management per year: once (original), at least
    twice in person (as amended). -/
def ordinaryMeetingsPerYear : Regime → Nat
  | .original => 1
  | .amended2025 => 2

/-- Annex I(2): the amendment doubles the yearly meetings. -/
theorem meetings_doubled :
    ordinaryMeetingsPerYear .amended2025 = 2 * ordinaryMeetingsPerYear .original := rfl

/-- Annex I(1)(d): a select committee of at most five members. -/
def selectCommitteeOk (members : Nat) : Bool := 1 ≤ members && members ≤ 5

/-- Annex I(1)(d): six members are too many. -/
theorem select_committee_six : selectCommitteeOk 6 = false := by decide

/-- Annex I(1)(f): four years after establishment, the council examines whether to negotiate. -/
def reviewDate (established : Date) : Date := established.addMonths 48

/-- Annex I(3): right to be informed and to meet in exceptional circumstances; as amended, only
    where urgency does not allow waiting for the next scheduled meeting. -/
def exceptionalMeetingRight : Regime → Bool → Bool → Bool
  | .original, considerable, _ => considerable
  | .amended2025, considerable, urgent => considerable && urgent

end EuLaw.Social.EuropeanWorksCouncils
