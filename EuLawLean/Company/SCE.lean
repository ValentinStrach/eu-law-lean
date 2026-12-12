import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.CompanyLaw
import EuLawLean.Company.EEIG
import EuLawLean.Company.SocietasEuropaea

/-!
# Council Regulation (EC) No 1435/2003 on the Statute for a European Cooperative Society (SCE)

Council Regulation (EC) No 1435/2003 of 22 July 2003 on the Statute for a European Cooperative
Society (SCE), OJ L 207, 18.8.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/1435/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32003R1435>.

## Version used

Consolidated version 02003R1435-20030821, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act. The consolidated text incorporates the corrigendum published in
OJ L 49, 17.2.2007, p. 35, which corrects Art. 7(5) last sentence, Art. 7(6) second sentence
(the transfer decision is taken as laid down in Art. 61(4)), Art. 22(1)(f), Art. 34(2) and
Art. 73(4); the corrected wording is the one modelled. Pending proposals were not checked
against their text; none is modelled.

Case law (operative part read on CELLAR, 62003CJ0436): C-436/03 Parliament v Council, judgment
of 2 May 2006, dismisses the action for annulment of the Regulation (choice of Art. 308 EC as
legal basis); the Regulation is therefore modelled as valid. The two other judgments linked by
CELLAR (C-210/06 Cartesio, C-78/08 Paint Graphos) only cite the Regulation; they are not
modelled.

## Checked figures and rules

* Art. 1(2): capital divided into shares, variable membership and capital; no member liable
  beyond the amount subscribed unless the statutes at formation provide otherwise; the name of
  an SCE with limited liability ends in "limited". Art. 1(4): benefits for non-members only if
  the statutes so provide.
* Art. 2(1): the five modes of formation, each as a decision procedure (`Formation.eligible`):
  five or more natural persons resident in at least two Member States; five or more natural
  persons and legal bodies resident in, or governed by the law of, at least two Member States;
  legal bodies governed by the law of at least two Member States (no minimum of five); merger
  of cooperatives with registered and head offices in the Union, at least two governed by the
  law of different Member States; conversion of a cooperative that has had for at least two
  years an establishment or subsidiary governed by the law of another Member State (an
  establishment counts, unlike Art. 2(4) of the SE Regulation). Art. 2(2): the national option
  for legal bodies with a head office outside the Union and a real and continuous link.
* Art. 3: subscribed capital at least EUR 30 000 (Art. 3(2)), higher national minima for certain
  activities (Art. 3(3)), a statutory floor of at least EUR 30 000 that suspends repayments
  (Art. 3(4)), variations without amendment of the statutes (Art. 3(5)).
* Art. 4: shares not issued below nominal value (Art. 4(3)); cash shares paid up to at least
  25 % on subscription, the balance within five years or a shorter statutory period
  (Art. 4(4)); non-cash shares fully paid (Art. 4(5)); at most one share for membership where
  natural persons hold the majority and a subscription requirement applies (Art. 4(7)); own
  shares (Art. 4(12)).
* Art. 5(4): the twelve mandatory particulars of the statutes.
* Art. 6: registered office and head office in the same Member State (SE helper reused);
  Art. 73(2) to (4): regularisation, liquidation, suspensory remedy.
* Art. 7: transfer of the registered office: the five particulars of the proposal
  (Art. 7(2)), documents open at least one month before the meeting (Art. 7(4)), resignation of
  opposing members within two months (Art. 7(5)), no decision for two months after
  publication of the proposal, decision as for an amendment of the statutes under Art. 61(4)
  (Art. 7(6), as corrected), creditor protection before the certificate (Art. 7(7), (8)), new
  registration only on the certificate (Art. 7(9)), effect on registration (Art. 7(10)),
  deletion only after notification (Art. 7(11)), reliance by third parties (Art. 7(13)),
  public-interest opposition within the two months (Art. 7(14)), bar during winding-up or
  insolvency (Art. 7(15)), forum for earlier causes of action (Art. 7(16)). Art. 35(2): no
  transfer at the same time as a conversion.
* Art. 8(1): the order of the sources of law. Art. 9: treatment as a national cooperative.
* Art. 10: the abbreviation SCE before or after the name, reserved to SCEs, names registered
  before entry into force (21 August 2003) grandfathered.
* Art. 11(2), (3): registration only after the employee involvement procedure of Directive
  2003/72/EC (SE helper reused). Art. 13(3): particulars to the Publications Office within one
  month.
* Art. 14(5), (6): entry on the index of members no later than the month following the change;
  no effect before entry.
* Art. 15(1): grounds for loss of membership. Art. 15(2): resignation of an opposing minority
  member within two months after new obligations, substantially extended obligations or a
  notice period extended beyond five years; date on which membership ends.
* Art. 16: repayment of the member's part of the subscribed capital reduced in proportion to
  losses charged against capital, statutory period of at most three years, no obligation
  before six months after approval of the balance sheet.
* Art. 18: legal personality on registration; liability for pre-registration acts.
* Arts. 19 and 33: merger by acquisition or by formation of a new legal person. Art. 22(1): the
  eleven particulars of the draft terms. Art. 25(1): documents open at least one month before
  the meeting. Art. 30(2): certificate submitted within six months. Arts. 30(3), (4) and
  31(2): conditions of registration. Art. 34: no nullity after registration; absence of
  scrutiny is a ground for winding-up under Art. 73.
* Art. 35: conversion: draft terms published at least one month before the meeting, expert
  certification, optional employee-organ approval, no simultaneous transfer.
* Art. 36: general meeting plus either a two-tier or a one-tier system. Arts. 37(3), 39(3),
  42(2): incompatibility, at most one quarter of organ posts for non-user members, at least
  three administrative members where employee participation is regulated. Arts. 38(2), 41(2),
  44(2): requests to call an organ meeting (any management member; one third of the
  supervisory or administrative members, or the management organ) and the 15-day default.
  Arts. 40(1) and 43(1): every three months. Arts. 41(1) and 44(1): chairman. Art. 45: terms
  of at most six years, reappointment. Art. 46(2): disqualification. Art. 50: quorum, majority,
  casting vote.
* Art. 54(1): annual meeting within six months of the end of the financial year, first meeting
  within 18 months where the Member State so provides. Arts. 55 and 57: more than 5 000
  members or 10 % of the votes, lowerable by the statutes. Art. 56(3): at least 30 days'
  notice, 15 in urgent cases. Art. 59: one member one vote; plural votes for activity at most
  five per member or 30 % of total voting rights, whichever is lower (20 % for financial or
  insurance SCEs); no Regulation cap where most members are cooperatives; investor members
  together at most 25 %; employees' representatives at most 15 %. Art. 60(4): accounts open in
  the 10 days preceding the meeting. Art. 61(2): majority of votes validly cast; Art. 61(4):
  amendment of the statutes with a quorum of half of the members at the first convocation,
  none at the second, and two thirds of the votes validly cast unless national law requires
  more. Art. 62(3): minutes kept at least five years. Art. 63: sectorial or section meetings,
  delegates elected for at most four years.
* Art. 65(2): legal reserve funded before any other allocation, at least 15 % of the surplus
  after deduction of losses carried over until the reserve equals the capital referred to in
  Art. 3(2). Art. 66: dividend in proportion to business. Art. 67(1): profits available for
  distribution.
* Art. 73(1): winding-up for breach of Art. 2(1) or 3(2) and in the cases of Art. 34, with time
  to rectify. Art. 75: net assets.
* Art. 76: conversion back into a national cooperative after two years and two approved sets of
  accounts, draft terms one month before the meeting, assets at least equal to capital (SE
  helpers reused).
* Art. 79: Commission report five years at the latest after entry into force (21 August 2008).
  Art. 80: entry into force on the third day following publication (21 August 2003),
  application from 18 August 2006.

Not modelled: employee involvement beyond registration (Arts. 1(6), 11(4)), the contents of the
merger report and publications (Arts. 23, 24, 26 to 29, 32), the functions of the organs as
such (Arts. 37(1), 39(1), 40(2) to (5), 42(1), 47 to 49, 51), the competence and conduct of
general meetings (Arts. 52, 53), proxies and postal voting (Art. 58), information rights
(Art. 60(1) to (3)), securities other than shares (Art. 64), annual accounts and audit (Arts. 68
to 71, which refer to national law), winding-up procedures (Arts. 72, 74), Economic and Monetary
Union (Art. 77) and national implementing rules (Art. 78).

## Assumptions

* Art. 2(1) first indent: each natural person is resident in a Member State and the residences
  span at least two Member States.
* Art. 2(1) second indent: the five or more founders are counted together, natural persons and
  legal bodies alike.
* Art. 2(2): the option is exercised by the Member State under whose law the legal body is
  formed; it applies to the second and third indents only, since the merger and conversion
  indents expressly require registered and head offices in the Union. Legal bodies in the second
  and third indents otherwise need a head office in the Union, as Art. 2(2) implies.
* Art. 2(1) fifth indent: two years are 24 calendar months up to the reference date.
* Art. 59(2): the caps apply to each member's plural attribution; a member with the single vote
  of Art. 59(1) is never in breach, so an SCE with three members can still vote.
* Art. 61: votes validly cast exclude abstentions and blank or spoilt ballots.
* Art. 65(2): "the capital referred to in Article 3(2)" may mean the minimum of EUR 30 000 or
  the SCE's subscribed capital; both readings are offered (`ReserveTarget`). The 15 % is a
  floor, not capped at the shortfall.
* Art. 56(3): the period is counted in days from dispatch to opening.
* Arts. 7(5) and 15(2): "within two months" is computed under Regulation 1182/71.
* Art. 4(5): shares issued otherwise than for cash are fully paid at their issue price.
* Art. 14(5): "no later than the month following" means by the last day of that month.
-/

namespace EuLaw.Company.SCE

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 79 and 80) -/

/-- Art. 80: publication in OJ L 207 of 18 August 2003. -/
def publication : Date := ⟨2003, 8, 18⟩

/-- Art. 80 first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some (.nthDayFollowing 3))

/-- Art. 80: the Regulation entered into force on 21 August 2003. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2003, 8, 21⟩ := by decide

/-- Art. 80 second paragraph: the Regulation applies from 18 August 2006. -/
def applicationDate : Date := ⟨2006, 8, 18⟩

/-- Art. 80 second paragraph: whether the Regulation applies on a date. -/
def applies (d : Date) : Bool := decide (applicationDate.toDays ≤ d.toDays)

/-- Art. 79: the Commission report was due five years at the latest after entry into force. -/
def reviewReportDeadline : Date := entryIntoForce.addMonths 60

/-- Art. 79: the review report deadline is 21 August 2008. -/
theorem reviewReportDeadline_eq : reviewReportDeadline = ⟨2008, 8, 21⟩ := by
  unfold reviewReportDeadline
  rw [entryIntoForce_eq]
  decide

/-- Art. 80: entry into force precedes application. -/
theorem entryIntoForce_before_application :
    entryIntoForce.toDays < applicationDate.toDays := by decide

/-! ## Form and name (Arts. 1 and 10) -/

/-- Art. 1(2) third subparagraph: the liability cap of a member, the amount subscribed, unless the
    statutes at formation provide otherwise (`none`: no cap from the Regulation). -/
def memberLiabilityCap (statutesProvideOtherwise : Bool) (subscribedCents : Nat) : Option Nat :=
  if statutesProvideOtherwise then none else some subscribedCents

/-- Art. 1(2): by default a member's liability is limited to the amount subscribed. -/
theorem liability_limited_by_default (s : Nat) : memberLiabilityCap false s = some s := rfl

/-- Art. 1(4): non-members may benefit from the SCE's activities only where the statutes so
    provide. -/
def nonMembersMayBenefit (statutesProvide : Bool) : Bool := statutesProvide

/-- Helper for Arts. 1(2) and 10(1): the words of a name. -/
def nameWords (name : String) : List String := name.splitOn " "

/-- Art. 1(2): the name ends in the word "limited". -/
def endsInLimited (name : String) : Bool := (nameWords name).getLast? == some "limited"

/-- Helper for Art. 10(1): the words of the name without a final "limited" (Art. 5(4) first
    indent puts "limited" after the abbreviation). -/
def coreWords (name : String) : List String :=
  if endsInLimited name then (nameWords name).dropLast else nameWords name

/-- Art. 10(1): the abbreviation "SCE" precedes or follows the name. -/
def hasSCEAbbreviation (name : String) : Bool :=
  (coreWords name).head? == some "SCE" || (coreWords name).getLast? == some "SCE"

/-- Art. 10(2): the name uses the acronym "SCE" as a word. -/
def mentionsSCE (name : String) : Bool := (nameWords name).contains "SCE"

/-- Arts. 1(2) and 10(1) to (3): an SCE bears the abbreviation, and "limited" if its members have
    limited liability; any other entity may not use "SCE" unless it was registered before the
    entry into force of the Regulation. -/
def nameLawful (isSCE limitedLiability : Bool) (registeredOn : Date) (name : String) : Bool :=
  if isSCE then hasSCEAbbreviation name && (!limitedLiability || endsInLimited name)
  else !mentionsSCE name || decide (registeredOn.toDays < entryIntoForce.toDays)

/-- Art. 10(3): a non-SCE registered before 21 August 2003 keeps its name whatever it is. -/
theorem grandfathered (l : Bool) (d : Date) (n : String) (h : d.toDays < entryIntoForce.toDays) :
    nameLawful false l d n = true := by
  simp [nameLawful, h]

/-! ## Formation (Art. 2) -/

/-- Art. 2(1): the kinds of founder. -/
inductive FounderKind where
  /-- A natural person. -/
  | naturalPerson
  /-- A company or firm within Art. 48 EC, or another legal body governed by public or private
      law. -/
  | legalBody
  /-- A cooperative (also a legal body). -/
  | cooperative
  deriving DecidableEq, Repr

/-- Art. 2(1) fifth indent: an establishment or a subsidiary. -/
inductive PresenceKind where
  /-- An establishment. -/
  | establishment
  /-- A subsidiary. -/
  | subsidiary
  deriving DecidableEq, Repr

/-- Art. 2(1) fifth indent: an establishment or subsidiary held since a date. -/
structure Presence where
  /-- Establishment or subsidiary. -/
  kind : PresenceKind
  /-- The Member State whose law governs it. -/
  state : String
  /-- Since when it has been held. -/
  since : Date
  deriving DecidableEq, Repr

/-- Art. 2(1) fifth indent: the presence is governed by the law of another Member State and has
    been held for at least two years at the reference date. Establishments and subsidiaries count
    alike. -/
def Presence.qualifies (area : List String) (home : String) (asOf : Date) (p : Presence) :
    Bool :=
  decide (p.state ∈ area) && p.state != home && SocietasEuropaea.twoYears p.since asOf

/-- Art. 2(1) fifth indent: an establishment counts exactly as a subsidiary (contrast with
    Art. 2(4) of the SE Regulation, `SocietasEuropaea.branches_do_not_convert`). -/
theorem establishment_counts (area : List String) (home : String) (asOf : Date) (p : Presence) :
    Presence.qualifies area home asOf { p with kind := .establishment } =
      Presence.qualifies area home asOf { p with kind := .subsidiary } := rfl

/-- Art. 2(1) fifth indent: a qualifying presence still qualifies at a later date. -/
theorem Presence.qualifies_mono {area : List String} {home : String} {a b : Date}
    (hab : a ≤ b) {p : Presence} (h : p.qualifies area home a = true) :
    p.qualifies area home b = true := by
  simp only [Presence.qualifies, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, SocietasEuropaea.twoYears_mono hab h.2⟩

/-- Art. 2: a founder of an SCE. -/
structure Founder where
  /-- Name. -/
  name : String
  /-- Natural person, legal body or cooperative. -/
  kind : FounderKind
  /-- Member State of residence (natural person) or whose law governs the body. -/
  state : String
  /-- State of the registered office (legal bodies). -/
  registeredOffice : String := state
  /-- State of the head office (legal bodies; any code outside the area if outside the Union). -/
  headOffice : String := state
  /-- Art. 2(2): real and continuous link with a Member State's economy. -/
  realLink : Bool := false
  /-- Art. 2(1) fifth indent: establishments and subsidiaries in other Member States. -/
  presences : List Presence := []
  deriving Repr

/-- Art. 2(1) second and third indents, Art. 2(2): a legal body is formed under the law of a
    Member State and has its head office in the Union, unless that State applies Art. 2(2) and
    the body has its registered office there and a real and continuous link. -/
def Founder.legalSeated (area optionStates : List String) (f : Founder) : Bool :=
  decide (f.state ∈ area) &&
    (decide (f.headOffice ∈ area) ||
      (decide (f.state ∈ optionStates) && f.registeredOffice == f.state && f.realLink))

/-- Art. 2(1) fourth and fifth indents: a cooperative formed under the law of a Member State with
    its registered office and head office in the Union. -/
def Founder.coopSeated (area : List String) (f : Founder) : Bool :=
  decide (f.state ∈ area) && decide (f.registeredOffice ∈ area) && decide (f.headOffice ∈ area)

/-- Art. 2(1) fifth indent: the cooperative has a qualifying establishment or subsidiary. -/
def Founder.foreignPresence (area : List String) (asOf : Date) (c : Founder) : Bool :=
  c.presences.any (Presence.qualifies area c.state asOf)

/-- Art. 2(1): the five modes of formation. -/
inductive Route where
  /-- First indent: five or more natural persons. -/
  | naturalPersons
  /-- Second indent: five or more natural persons and legal bodies. -/
  | mixed
  /-- Third indent: legal bodies. -/
  | legalBodies
  /-- Fourth indent and Arts. 19 to 34: merger of cooperatives. -/
  | merger
  /-- Fifth indent and Art. 35: conversion of a cooperative. -/
  | conversion
  deriving DecidableEq, Repr

/-- Art. 2(1): the minimum number of founders of each mode (five in the first two indents; two
    bodies under two laws in the third and fourth; one cooperative for conversion). -/
def Route.minFounders : Route → Nat
  | .naturalPersons => 5
  | .mixed => 5
  | .legalBodies => 2
  | .merger => 2
  | .conversion => 1

/-- Art. 2(1) and (2): whether a founder may take part in the given mode. -/
def Founder.admitted (area optionStates : List String) (r : Route) (f : Founder) : Bool :=
  match r with
  | .naturalPersons => f.kind == .naturalPerson && decide (f.state ∈ area)
  | .mixed =>
    if f.kind == .naturalPerson then decide (f.state ∈ area) else f.legalSeated area optionStates
  | .legalBodies => f.kind != .naturalPerson && f.legalSeated area optionStates
  | .merger => f.kind == .cooperative && f.coopSeated area
  | .conversion => f.kind == .cooperative && f.coopSeated area

/-- Art. 2(1): at least two founders reside in, or are governed by the law of, different Member
    States. -/
def differentStates (fs : List Founder) : Bool :=
  fs.any fun p => fs.any fun q => p.state != q.state

/-- Art. 2: a proposed formation, assessed at a reference date. -/
structure Formation where
  /-- The mode of formation. -/
  route : Route
  /-- The founders (for conversion, the cooperative converted). -/
  founders : List Founder
  /-- Reference date (application of the Regulation, two-year test). -/
  asOf : Date
  deriving Repr

/-- Art. 2(1): number of founders (exactly one cooperative for conversion). -/
def Formation.countOk (f : Formation) : Bool :=
  decide (f.route.minFounders ≤ f.founders.length) &&
    (f.route != .conversion || f.founders.length == 1)

/-- Art. 2(1): the cross-border element: two Member States among the founders, or for conversion
    a qualifying establishment or subsidiary. -/
def Formation.crossBorderOk (area : List String) (f : Formation) : Bool :=
  if f.route = .conversion then f.founders.any (Founder.foreignPresence area f.asOf)
  else differentStates f.founders

/-- Arts. 2 and 80: decision procedure for the formation of an SCE. -/
def Formation.eligible (area optionStates : List String) (f : Formation) : Bool :=
  applies f.asOf && f.countOk && f.founders.all (Founder.admitted area optionStates f.route) &&
    f.crossBorderOk area

/-- Art. 2(1): every eligible formation other than conversion involves two Member States. -/
theorem crossBorder {area opts : List String} {f : Formation}
    (h : f.eligible area opts = true) (hr : f.route ≠ .conversion) :
    differentStates f.founders = true := by
  have h3 : f.crossBorderOk area = true := by
    simp only [Formation.eligible, Bool.and_eq_true] at h
    exact h.2
  unfold Formation.crossBorderOk at h3
  split at h3
  · contradiction
  · exact h3

/-- Art. 2(1) first and second indents: at least five founders. -/
theorem five_founders {area opts : List String} {f : Formation}
    (h : f.eligible area opts = true) (hr : f.route = .naturalPersons ∨ f.route = .mixed) :
    5 ≤ f.founders.length := by
  have h2 : f.countOk = true := by
    simp only [Formation.eligible, Bool.and_eq_true] at h
    exact h.1.1.2
  simp only [Formation.countOk, Bool.and_eq_true, decide_eq_true_eq] at h2
  rcases hr with hr | hr <;> rw [hr] at h2 <;> exact h2.1

/-- Art. 2(1) fifth indent: an eligible conversion rests on an establishment or subsidiary held
    for at least two years. -/
theorem conversion_two_years {area opts : List String} {f : Formation}
    (h : f.eligible area opts = true) (hr : f.route = .conversion) :
    ∃ c ∈ f.founders, ∃ p ∈ c.presences, SocietasEuropaea.twoYears p.since f.asOf = true := by
  have h3 : f.crossBorderOk area = true := by
    simp only [Formation.eligible, Bool.and_eq_true] at h
    exact h.2
  unfold Formation.crossBorderOk at h3
  have h4 : f.founders.any (Founder.foreignPresence area f.asOf) = true := by
    split at h3
    · exact h3
    · contradiction
  simp only [List.any_eq_true] at h4
  obtain ⟨c, hc, hp⟩ := h4
  simp only [Founder.foreignPresence, List.any_eq_true] at hp
  obtain ⟨p, hp, hq⟩ := hp
  simp only [Presence.qualifies, Bool.and_eq_true] at hq
  exact ⟨c, hc, p, hp, hq.2⟩

/-- Art. 80: no SCE can be formed before 18 August 2006. -/
theorem not_before_application {area opts : List String} {f : Formation}
    (h : f.asOf.toDays < applicationDate.toDays) : f.eligible area opts = false := by
  simp only [Formation.eligible, applies, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inl (Or.inl (Or.inl (by omega)))

/-! ## Capital and shares (Arts. 3, 4 and 16) -/

/-- Art. 3(2): the minimum subscribed capital, EUR 30 000, in cents. -/
def minimumCapitalCents : Nat := 3000000

/-- Art. 3(2): the figure is EUR 30 000. -/
theorem minimumCapital_euro : minimumCapitalCents = 30000 * 100 := rfl

/-- Art. 3(2), compared with Art. 45(1) of Directive 2017/1132 (`CompanyLaw`, EUR 25 000) and
    Art. 4(2) of the SE Regulation (EUR 120 000): the SCE minimum lies between them. -/
theorem minimumCapital_between :
    CompanyLaw.minimumCapital * 100 < minimumCapitalCents ∧
      minimumCapitalCents < SocietasEuropaea.minimumCapitalCents := by decide

/-- Art. 3(2) and (3): the subscribed capital is sufficient if it reaches EUR 30 000 and any
    higher national minimum for the activity carried on. -/
def capitalSufficient (sectorMinimumCents : Option Nat) (subscribedCents : Nat) : Bool :=
  decide (minimumCapitalCents ≤ subscribedCents) &&
    decide (sectorMinimumCents.getD 0 ≤ subscribedCents)

/-- Art. 3(2): sufficient capital is at least EUR 30 000. -/
theorem capitalSufficient_floor {s : Option Nat} {x : Nat} (h : capitalSufficient s x = true) :
    minimumCapitalCents ≤ x := by
  simp only [capitalSufficient, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 3(2) and (3): more capital never makes it insufficient. -/
theorem capitalSufficient_mono (s : Option Nat) {x y : Nat} (hxy : x ≤ y)
    (h : capitalSufficient s x = true) : capitalSufficient s y = true := by
  simp only [capitalSufficient, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 3(4): the statutory floor below which repayments may not bring the capital must be at
    least EUR 30 000. -/
def statutoryFloorValid (floorCents : Nat) : Bool := decide (minimumCapitalCents ≤ floorCents)

/-- Art. 3(4): a repayment is suspended while it would bring the subscribed capital below the
    statutory floor. -/
def repaymentSuspended (floorCents capitalCents repaymentCents : Nat) : Bool :=
  decide (capitalCents < floorCents + repaymentCents)

/-- Art. 3(4): a repayment that is not suspended leaves at least EUR 30 000. -/
theorem repayment_keeps_minimum {fl c r : Nat} (hf : statutoryFloorValid fl = true)
    (hs : repaymentSuspended fl c r = false) : minimumCapitalCents ≤ c - r := by
  simp only [statutoryFloorValid, decide_eq_true_eq] at hf
  simp only [repaymentSuspended, decide_eq_false_iff_not] at hs
  omega

/-- Art. 4(3) to (5): shares are issued at no less than nominal value; shares for cash are paid
    up to at least 25 % of nominal value on subscription, other shares fully. -/
def subscriptionPaymentOk (forCash : Bool) (nominalCents issuePriceCents paidCents : Nat) : Bool :=
  decide (nominalCents ≤ issuePriceCents) &&
    (if forCash then decide (nominalCents ≤ 4 * paidCents)
     else decide (issuePriceCents ≤ paidCents))

/-- Art. 4(4): the balance of shares issued for cash is paid within five years, or within the
    shorter period set by the statutes. -/
def balanceDeadline (subscription : Date) (statutesMonths : Option Nat) : Date :=
  subscription.addMonths (min (statutesMonths.getD 60) 60)

/-- Art. 4(7): where natural persons form the majority at general meetings and a subscription
    requirement applies, membership may not require more than one share. -/
def membershipSharesOk (naturalPersonMajority subscriptionRequirement : Bool)
    (minimumShares : Nat) : Bool :=
  !(naturalPersonMajority && subscriptionRequirement) || decide (minimumShares ≤ 1)

/-- Art. 4(12): dealings of an SCE in its own shares. -/
inductive OwnShareDealing where
  /-- Subscribing for its own shares. -/
  | subscribe
  /-- Purchasing them. -/
  | purchase
  /-- Accepting them as security. -/
  | security
  deriving DecidableEq, Repr

/-- Art. 4(12): prohibited, except acceptance as security in the ordinary transactions of SCE
    credit institutions. -/
def ownSharesAllowed (creditInstitutionOrdinaryTransaction : Bool) : OwnShareDealing → Bool
  | .security => creditInstitutionOrdinaryTransaction
  | _ => false

/-- Art. 16(1): the repayment due on loss of membership: the member's part of the subscribed
    capital reduced in proportion to the losses charged against the capital. -/
def repaymentCents (shareCents capitalCents lossesCents : Nat) : Nat :=
  if capitalCents = 0 then 0
  else shareCents - shareCents * min lossesCents capitalCents / capitalCents

/-- Art. 16(1): the repayment never exceeds the member's part. -/
theorem repayment_le_share (s c l : Nat) : repaymentCents s c l ≤ s := by
  unfold repaymentCents
  split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

/-- Art. 16(1): more losses never increase the repayment. -/
theorem repayment_antitone (s c : Nat) {l l' : Nat} (h : l ≤ l') :
    repaymentCents s c l' ≤ repaymentCents s c l := by
  unfold repaymentCents
  split
  · omega
  · have h1 : min l c ≤ min l' c := by omega
    have h2 : s * min l c ≤ s * min l' c := Nat.mul_le_mul_left s h1
    have h3 : s * min l c / c ≤ s * min l' c / c := Nat.div_le_div_right h2
    exact Nat.sub_le_sub_left h3 s

/-- Art. 16(3) first sentence: the statutory repayment period may not exceed three years. -/
def repaymentPeriodValid (months : Nat) : Bool := decide (months ≤ 36)

/-- Art. 16(3) first sentence: the latest repayment date under the statutory period, counted
    from loss of membership (capped at three years). -/
def latestRepayment (lossOfMembership : Date) (statutesMonths : Nat) : Date :=
  lossOfMembership.addMonths (min statutesMonths 36)

/-- Art. 16(3) second sentence and Art. 3(4): the SCE must repay only from six months after
    approval of the balance sheet, and not while the repayment is suspended. -/
def repaymentExigible (balanceApproved asOf : Date) (suspended : Bool) : Bool :=
  decide ((balanceApproved.addMonths 6).toDays ≤ asOf.toDays) && !suspended

/-! ## Statutes and law applicable (Arts. 5, 8 and 9) -/

/-- Art. 5(4): the mandatory particulars of the statutes. -/
inductive StatutesParticular where
  /-- The name with "SCE" and, where appropriate, "limited". -/
  | name
  /-- The objects. -/
  | objects
  /-- The founder members. -/
  | founders
  /-- The address of the registered office. -/
  | registeredOffice
  /-- Admission, expulsion and resignation. -/
  | membershipRules
  /-- Rights and obligations of members and categories. -/
  | memberRights
  /-- Nominal value, subscribed capital, variable capital. -/
  | capital
  /-- Allocation to the legal reserve. -/
  | legalReserve
  /-- Powers and responsibilities of the organs. -/
  | organPowers
  /-- Appointment and removal of organ members. -/
  | appointment
  /-- Majority and quorum requirements. -/
  | majorities
  /-- Duration, where limited. -/
  | duration
  deriving DecidableEq, Repr

/-- Art. 5(4): the particulars required (duration only for an SCE of limited duration). -/
def statutesParticulars (limitedDuration : Bool) : List StatutesParticular :=
  [.name, .objects, .founders, .registeredOffice, .membershipRules, .memberRights, .capital,
    .legalReserve, .organPowers, .appointment, .majorities] ++
    (if limitedDuration then [.duration] else [])

/-- Art. 5(2) and (4): the statutes are in writing, signed by the founders and include every
    required particular. -/
def statutesComplete (writtenAndSigned limitedDuration : Bool)
    (included : List StatutesParticular) : Bool :=
  writtenAndSigned && (statutesParticulars limitedDuration).all fun p => decide (p ∈ included)

/-- Art. 8(1): the sources governing an SCE, in order. -/
inductive Source where
  /-- (a) this Regulation. -/
  | regulation
  /-- (b) the statutes, where expressly authorised by the Regulation. -/
  | authorisedStatutes
  /-- (c)(i) national law adopted specifically for SCEs. -/
  | nationalSCELaw
  /-- (c)(ii) national cooperative law of the registered office. -/
  | nationalCooperativeLaw
  /-- (c)(iii) the statutes, as for a national cooperative. -/
  | statutesAsCooperative
  deriving DecidableEq, Repr

/-- Art. 8(1): the order of the sources (Art. 9: national cooperative law applies as to a
    cooperative of the registered office). -/
def sourceOrder : List Source :=
  [.regulation, .authorisedStatutes, .nationalSCELaw, .nationalCooperativeLaw,
    .statutesAsCooperative]

/-- Art. 8(1): the governing source for a matter is the first one that regulates it. -/
def governingSource (regulates : Source → Bool) : Option Source := sourceOrder.find? regulates

/-- Art. 8(1)(a): where the Regulation regulates a matter, it governs. -/
theorem regulation_prevails (regulates : Source → Bool) (h : regulates .regulation = true) :
    governingSource regulates = some .regulation := by
  simp [governingSource, sourceOrder, h]

/-! ## Registered office (Arts. 6 and 73) -/

/-- Art. 6: registered and head office in the same Member State, in the Union; a Member State may
    require the same place (same wording as Art. 7 of the SE Regulation, reused). -/
def seatsOk (area samePlaceStates : List String) (registered head : SocietasEuropaea.Seat) :
    Bool :=
  SocietasEuropaea.seatsOk area samePlaceStates registered head

/-- Art. 73(2) to (4): the stage of the procedure for an SCE in breach of Art. 6 (same scheme as
    Art. 64 of the SE Regulation, reused): regularise, suspended by a remedy, or liquidate. -/
def art73Stage (art6Ok remedyPending periodExpired : Bool) : SocietasEuropaea.Art64Stage :=
  SocietasEuropaea.art64Stage art6Ok remedyPending periodExpired

/-- Art. 73(1): the court or authority orders winding-up for a breach of Art. 2(1) or 3(2), or in
    the cases of Art. 34, unless the SCE rectifies within the time allowed (`rectification`:
    `none` if no time was allowed, `some r` with `r` the outcome). -/
def courtWindingUp (breachArt2 breachArt3 art34Case : Bool) (rectification : Option Bool) :
    Bool :=
  (breachArt2 || breachArt3 || art34Case) && rectification != some true

/-- Art. 73(1): an SCE whose capital fell below EUR 30 000 and did not rectify is wound up. -/
theorem capital_shortfall_windingUp (x : Nat) (h : x < minimumCapitalCents) :
    courtWindingUp false (!capitalSufficient none x) false (some false) = true := by
  have : capitalSufficient none x = false := by
    simp only [capitalSufficient, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    exact Or.inl (by omega)
  simp [courtWindingUp, this]

/-! ## General meeting decisions (Art. 61) -/

/-- Art. 61(2) and (4): votes validly cast. -/
structure Ballot where
  /-- Votes in favour. -/
  inFavour : Nat
  /-- Votes against. -/
  against : Nat
  deriving DecidableEq, Repr

/-- Art. 61(2): a majority of the votes validly cast. -/
def ordinaryAdopted (b : Ballot) : Bool := decide (b.against < b.inFavour)

/-- Art. 61(4): attendance at a meeting called to amend the statutes. -/
structure Attendance where
  /-- Total number of members on the date the meeting is convened. -/
  totalMembers : Nat
  /-- Members present or represented. -/
  presentOrRepresented : Nat
  /-- The meeting is the second one convened on the same agenda. -/
  secondConvocation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 61(4) first subparagraph: half of the members at the first convocation, no quorum at
    the second. -/
def amendmentQuorumOk (a : Attendance) : Bool :=
  a.secondConvocation || decide (a.totalMembers ≤ 2 * a.presentOrRepresented)

/-- Art. 61(4) second subparagraph: at least two thirds of the votes validly cast, or the greater
    majority required by national cooperative law (`nationalBps`, in basis points). -/
def amendmentMajorityOk (nationalBps : Option Nat) (b : Ballot) : Bool :=
  decide (0 < b.inFavour) && decide (2 * (b.inFavour + b.against) ≤ 3 * b.inFavour) &&
    decide (nationalBps.getD 0 * (b.inFavour + b.against) ≤ 10000 * b.inFavour)

/-- Art. 61(4): amendment of the statutes (also the transfer decision, Art. 7(6)). -/
def amendmentAdopted (nationalBps : Option Nat) (a : Attendance) (b : Ballot) : Bool :=
  amendmentQuorumOk a && amendmentMajorityOk nationalBps b

/-- Art. 61(2) and (4): an amendment adopted also has a simple majority. -/
theorem ordinary_of_amendment {n : Option Nat} {a : Attendance} {b : Ballot}
    (h : amendmentAdopted n a b = true) : ordinaryAdopted b = true := by
  simp only [amendmentAdopted, amendmentMajorityOk, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [ordinaryAdopted, decide_eq_true_eq]
  omega

/-- Art. 61(4): national law may only raise the majority: a decision meeting it also meets the
    two-thirds rule of the Regulation alone. -/
theorem national_only_raises {n : Nat} {b : Ballot} (h : amendmentMajorityOk (some n) b = true) :
    amendmentMajorityOk none b = true := by
  simp only [amendmentMajorityOk, Option.getD_some, Option.getD_none, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 61(4): at the second convocation no quorum is needed. -/
theorem second_convocation_no_quorum (t p : Nat) :
    amendmentQuorumOk ⟨t, p, true⟩ = true := rfl

/-- Art. 61(4): more votes in favour (others unchanged) never defeat an amendment. -/
theorem amendmentMajority_mono {n : Option Nat} {f f' g : Nat} (hf : f ≤ f')
    (h : amendmentMajorityOk n ⟨f, g⟩ = true) : amendmentMajorityOk n ⟨f', g⟩ = true := by
  simp only [amendmentMajorityOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨⟨by omega, by omega⟩, ?_⟩
  have h3 := h.2
  have : n.getD 0 * (f' + g) = n.getD 0 * (f + g) + n.getD 0 * (f' - f) := by
    rw [← Nat.mul_add]; congr 1; omega
  have h4 : n.getD 0 * (f' - f) ≤ 10000 * (f' - f) ∨ 10000 < n.getD 0 := by
    by_cases hn : n.getD 0 ≤ 10000
    · exact Or.inl (Nat.mul_le_mul_right _ hn)
    · exact Or.inr (by omega)
  rcases h4 with h4 | h4
  · have h5 : 10000 * f' = 10000 * f + 10000 * (f' - f) := by
      rw [← Nat.mul_add]; congr 1; omega
    omega
  · have h6 : 10000 * (f + g) < n.getD 0 * (f + g) ∨ f + g = 0 := by
      by_cases hz : f + g = 0
      · exact Or.inr hz
      · exact Or.inl (Nat.mul_lt_mul_of_pos_right h4 (by omega))
    have h7 : 10000 * f ≤ 10000 * (f + g) := Nat.mul_le_mul_left _ (by omega)
    omega

/-- Art. 61(4): 60 % of the votes adopts an ordinary resolution but not an amendment. -/
theorem sixty_percent_not_enough :
    ordinaryAdopted ⟨60, 40⟩ = true ∧ amendmentAdopted none ⟨100, 100, false⟩ ⟨60, 40⟩ = false :=
  by decide

/-- Art. 61(4): without half of the members, the first meeting cannot amend the statutes, even
    unanimously. -/
theorem first_convocation_quorum :
    amendmentAdopted none ⟨1000, 499, false⟩ ⟨499, 0⟩ = false := by decide

/-! ## Transfer of the registered office (Arts. 7 and 35(2)) -/

/-- Art. 7(2)(a) to (e): the particulars of the transfer proposal. -/
inductive TransferParticular where
  /-- (a) the proposed registered office. -/
  | newOffice
  /-- (b) the proposed statutes, with any new name. -/
  | statutes
  /-- (c) the proposed timetable. -/
  | timetable
  /-- (d) implications for employee involvement. -/
  | employeeInvolvement
  /-- (e) rights for the protection of members, creditors and holders of other rights. -/
  | protectionRights
  deriving DecidableEq, Repr

/-- Art. 7(2): the particulars the proposal must cover. -/
def transferParticulars : List TransferParticular :=
  [.newOffice, .statutes, .timetable, .employeeInvolvement, .protectionRights]

/-- Art. 7(2): a proposal is complete when it covers every particular. -/
def proposalComplete (covered : List TransferParticular) : Bool :=
  transferParticulars.all fun x => decide (x ∈ covered)

/-- Art. 7: a proposed transfer of the registered office. -/
structure Transfer where
  /-- Current State of the registered office. -/
  origin : String
  /-- Proposed State. -/
  destination : String
  /-- Art. 7(2): publication of the proposal under Art. 12. -/
  proposalPublished : Date
  /-- Art. 7(4): date from which the proposal and report are open to inspection. -/
  documentsAvailable : Date
  /-- Art. 7(6): the general meeting deciding the transfer. -/
  meeting : Date
  /-- Art. 61(4): attendance. -/
  attendance : Attendance
  /-- Art. 61(4): the votes validly cast. -/
  ballot : Ballot
  /-- Art. 7(15): winding-up, liquidation, insolvency, suspension of payments or similar
      proceedings brought against the SCE. -/
  insolvencyProceedings : Bool := false
  /-- Art. 35(2): the transfer would coincide with the SCE's formation by conversion. -/
  duringConversion : Bool := false
  /-- Art. 7(14): date of an opposition by a competent authority, if any. -/
  opposition : Option Date := none
  deriving Repr

/-- Arts. 7(1), 7(15) and 35(2): the transfer may be proposed at all. -/
def Transfer.permitted (area : List String) (t : Transfer) : Bool :=
  decide (t.destination ∈ area) && t.destination != t.origin && !t.insolvencyProceedings &&
    !t.duringConversion

/-- Art. 7(4) and (6): documents open at least one month before the meeting, and no decision for
    two months after publication of the proposal (the EEIG Art. 14(1) period, reused). -/
def Transfer.timingOk (hol : List Date) (t : Transfer) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 t.documentsAvailable t.meeting &&
    decide (EEIG.earliestTransferDecision hol t.proposalPublished ≤ t.meeting.toDays)

/-- Art. 7: the transfer decision is valid: permitted, in time, and adopted as laid down in
    Art. 61(4) (Art. 7(6) second sentence, as corrected). -/
def Transfer.decisionValid (hol : List Date) (area : List String) (nationalBps : Option Nat)
    (t : Transfer) : Bool :=
  t.permitted area && t.timingOk hol && amendmentAdopted nationalBps t.attendance t.ballot

/-- Art. 7(14): an authority of the State of origin opposed the transfer within the two-month
    period, where that State provides for it (`oppositionStates`). -/
def Transfer.opposed (hol : List Date) (oppositionStates : List String) (t : Transfer) : Bool :=
  decide (t.origin ∈ oppositionStates) &&
    match t.opposition with
    | none => false
    | some d => decide (d.toDays ≤ EEIG.transferWaitingEnd hol t.proposalPublished)

/-- Art. 7(7) and (8): the certificate may be issued once the decision is valid, creditors are
    adequately protected, and no timely opposition stands (Art. 7(14)). -/
def Transfer.certificate (hol : List Date) (area oppositionStates : List String)
    (nationalBps : Option Nat) (t : Transfer) (creditorsProtected : Bool) : Bool :=
  t.decisionValid hol area nationalBps && creditorsProtected && !t.opposed hol oppositionStates

/-- Art. 7(9): the new registration needs the certificate and the destination formalities. -/
def mayRegisterNewOffice (certificate destinationFormalities : Bool) : Bool :=
  certificate && destinationFormalities

/-- Art. 7(15): no transfer while winding-up or insolvency proceedings are brought. -/
theorem transfer_barred_insolvency (hol : List Date) (area : List String) (n : Option Nat)
    (t : Transfer) (h : t.insolvencyProceedings = true) :
    t.decisionValid hol area n = false := by
  simp [Transfer.decisionValid, Transfer.permitted, h]

/-- Art. 35(2): no transfer at the same time as a conversion. -/
theorem transfer_barred_conversion (hol : List Date) (area : List String) (n : Option Nat)
    (t : Transfer) (h : t.duringConversion = true) :
    t.decisionValid hol area n = false := by
  simp [Transfer.decisionValid, Transfer.permitted, h]

/-- Art. 7(6): no valid decision within two calendar months of publication of the proposal. -/
theorem decision_after_two_months (hol : List Date) (area : List String) (n : Option Nat)
    (t : Transfer) (h : t.decisionValid hol area n = true) :
    (t.proposalPublished.addMonths 2).toDays < t.meeting.toDays := by
  have h1 : t.timingOk hol = true := by
    simp only [Transfer.decisionValid, Bool.and_eq_true] at h
    exact h.1.2
  have h2 : EEIG.earliestTransferDecision hol t.proposalPublished ≤ t.meeting.toDays := by
    simp only [Transfer.timingOk, Bool.and_eq_true, decide_eq_true_eq] at h1
    exact h1.2
  have h3 := lastDay_le_periodEnd hol t.proposalPublished (.months 2)
  simp only [Period.lastDay] at h3
  simp only [EEIG.earliestTransferDecision, EEIG.transferWaitingEnd] at h2
  omega

/-- Art. 7(4): the documents are open at least one month before a valid decision. -/
theorem documents_month_before (hol : List Date) (area : List String) (n : Option Nat)
    (t : Transfer) (h : t.decisionValid hol area n = true) :
    (t.documentsAvailable.addMonths 1).toDays ≤ t.meeting.toDays := by
  simp only [Transfer.decisionValid, Transfer.timingOk, CompanyLaw.atLeastMonthsBefore,
    Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2.1

/-- Arts. 7(6) and 61(4): a valid transfer decision has at least two thirds of the votes cast. -/
theorem transfer_two_thirds (hol : List Date) (area : List String) (n : Option Nat)
    (t : Transfer) (h : t.decisionValid hol area n = true) :
    2 * (t.ballot.inFavour + t.ballot.against) ≤ 3 * t.ballot.inFavour := by
  simp only [Transfer.decisionValid, amendmentAdopted, amendmentMajorityOk, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact h.2.2.1.2

/-- Art. 7(14): a timely opposition prevents the certificate, hence the transfer. -/
theorem opposition_blocks (hol : List Date) (area os : List String) (n : Option Nat)
    (t : Transfer) (c : Bool) (h : t.opposed hol os = true) :
    t.certificate hol area os n c = false := by
  simp [Transfer.certificate, h]

/-- Art. 7(7): without adequate creditor protection no certificate is issued. -/
theorem creditors_first (hol : List Date) (area os : List String) (n : Option Nat)
    (t : Transfer) : t.certificate hol area os n false = false := by
  simp [Transfer.certificate]

/-- Arts. 7(5) and 15(2): a resignation tendered within two months of the general meeting's
    decision (Regulation 1182/71). -/
def resignationInTime (hol : List Date) (decision tendered : Date) : Bool :=
  decide (decision.toDays ≤ tendered.toDays) &&
    decide (tendered.toDays ≤ periodEnd hol decision (.months 2))

/-- Art. 7(10) and (11): the old registration is deleted only once the new one is effected and
    the new registry's notification is received (SE Art. 8(11), reused). -/
def oldRegistrationMayBeDeleted (newRegistered notificationReceived : Bool) : Bool :=
  SocietasEuropaea.oldRegistrationMayBeDeleted newRegistered notificationReceived

/-- Art. 7(13): third parties may rely on the old registered office until the deletion is
    publicised, unless the SCE proves they knew of the new office. -/
def mayRelyOnOldOffice (deletionPublicised thirdPartyAware : Bool) : Bool :=
  SocietasEuropaea.mayRelyOnOldOffice deletionPublicised thirdPartyAware

/-- Art. 7(16): for a cause of action arising before the transfer took effect (Art. 7(10)), the
    SCE is considered as having its registered office in the State of origin. -/
def officeForCause (origin destination : String) (transferEffective causeArose : Date) :
    String :=
  SocietasEuropaea.officeForCause origin destination transferEffective causeArose

/-! ## Registration and membership (Arts. 11, 13 to 16 and 18) -/

/-- Art. 11(2) and (3): registration only after an agreement, a decision under Art. 3(6) or the
    expiry of the negotiation period of Directive 2003/72/EC; in a State using its Art. 7(3),
    a merger SCE needs an agreement including participation or no participating cooperative
    governed by participation rules (same scheme as Art. 12 of the SE Regulation, reused). -/
def mayRegister (art7_3State : Bool) (inv : SocietasEuropaea.Involvement)
    (agreementCoversParticipation anyParticipationRules : Bool) : Bool :=
  SocietasEuropaea.mayRegister art7_3State inv agreementCoversParticipation anyParticipationRules

/-- Art. 11(2): no registration while the involvement procedure is pending. -/
theorem pending_blocks (s a b : Bool) : mayRegister s .pending a b = false :=
  SocietasEuropaea.pending_blocks s a b

/-- Art. 13(3): the particulars go to the Publications Office within one month of the
    publication under Art. 12(1) (Regulation 1182/71). -/
def publicationsOfficeDeadline (hol : List Date) (nationalPublication : Date) : Nat :=
  periodEnd hol nationalPublication (.months 1)

/-- Art. 14(5): a change in the capital is entered on the index of members no later than the end
    of the month following that of the change. -/
def indexEntryDeadline (change : Date) : Date :=
  Date.ofDays (((⟨change.year, change.month, 1⟩ : Date).addMonths 2).toDays - 1)

/-- Art. 14(6): the change takes effect towards the SCE and interested third parties only once
    entered on the index. -/
def changeEffective (entered : Bool) : Bool := entered

/-- Art. 15(1): grounds for loss of membership. -/
inductive LossGround where
  /-- Resignation. -/
  | resignation
  /-- Expulsion for serious breach or conduct contrary to the SCE's interests (Art. 15(3)). -/
  | expulsion
  /-- Transfer of all shares, where the statutes authorise it. -/
  | transferOfShares
  /-- Winding-up of a member that is not a natural person. -/
  | windingUp
  /-- Bankruptcy. -/
  | bankruptcy
  /-- Death. -/
  | death
  /-- Other cases under the statutes or national cooperative law. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(1): a ground applies to a member (transfer of shares only if the statutes authorise
    it; winding-up only for a member that is not a natural person; death only for a natural
    person). -/
def lossGroundApplies (naturalPerson statutesAuthoriseTransfer : Bool) : LossGround → Bool
  | .transferOfShares => statutesAuthoriseTransfer
  | .windingUp => !naturalPerson
  | .death => naturalPerson
  | _ => true

/-- Art. 15(2): amendments of the statutes giving opposing minority members a right to resign. -/
inductive StatuteChange where
  /-- (i) new obligations in respect of payments or other services. -/
  | newObligations
  /-- (ii) existing obligations substantially extended. -/
  | extendedObligations
  /-- (iii) the notice period for resignation extended, to the given number of months. -/
  | longerNotice (newNoticeMonths : Nat)
  /-- Any other amendment. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(2) first subparagraph: a member who opposed the amendment may resign in the cases
    (i), (ii), and (iii) where the notice period exceeds five years. -/
def minorityMayResign (opposed : Bool) : StatuteChange → Bool
  | .newObligations | .extendedObligations => opposed
  | .longerNotice m => opposed && decide (60 < m)
  | .other => false

/-- Art. 15(2) second subparagraph: membership ends at the end of the current financial year
    ((i), (ii)) or of the notice period that applied before the amendment ((iii)). -/
def minorityMembershipEnds (c : StatuteChange) (financialYearEnd oldNoticeEnd : Date) : Date :=
  match c with
  | .longerNotice _ => oldNoticeEnd
  | _ => financialYearEnd

/-- Art. 15(2)(iii): extending the notice period to exactly five years gives no right to resign. -/
theorem five_years_notice_no_right : minorityMayResign true (.longerNotice 60) = false := rfl

/-- Art. 18(1): legal personality from the day of registration. -/
def hasLegalPersonality (registration asOf : Date) : Bool :=
  SocietasEuropaea.hasLegalPersonality registration asOf

/-- Art. 18(2): persons who acted in the SCE's name before registration are jointly and severally
    liable without limit if the SCE does not assume the obligations, absent agreement. -/
def promotersLiable (assumedBySCE agreementOtherwise : Bool) : Bool :=
  SocietasEuropaea.promotersLiable assumedBySCE agreementOtherwise

/-! ## Formation by merger and by conversion (Arts. 19 to 35) -/

/-- Art. 22(1)(a) to (k): the particulars of the draft terms of merger. -/
inductive MergerParticular where
  /-- (a) names and registered offices. -/
  | names
  /-- (b) share-exchange ratio and cash payment, or division of assets. -/
  | exchangeRatio
  /-- (c) allotment of shares in the SCE. -/
  | allotment
  /-- (d) date of entitlement to surplus. -/
  | surplusDate
  /-- (e) accounting date. -/
  | accountingDate
  /-- (f) advantages attached to debentures or securities under Art. 64. -/
  | securitiesAdvantages
  /-- (g) rights of holders of special shares and other securities. -/
  | specialRights
  /-- (h) protection of creditors. -/
  | creditorProtection
  /-- (i) special advantages to experts and organ members. -/
  | advantages
  /-- (j) the statutes of the SCE. -/
  | statutes
  /-- (k) procedures for employee involvement under Directive 2003/72/EC. -/
  | employeeInvolvement
  deriving DecidableEq, Repr

/-- Art. 22(1): all the particulars required. -/
def mergerParticulars : List MergerParticular :=
  [.names, .exchangeRatio, .allotment, .surplusDate, .accountingDate, .securitiesAdvantages,
    .specialRights, .creditorProtection, .advantages, .statutes, .employeeInvolvement]

/-- Art. 22(1) and (2): the draft terms are complete when they include every particular (further
    items may be added). -/
def draftTermsComplete (included : List MergerParticular) : Bool :=
  mergerParticulars.all fun p => decide (p ∈ included)

/-- Art. 25(1): the documents are open to members at least one month before the meeting. -/
def mergerDocumentsInTime (available meeting : Date) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 available meeting

/-- Art. 30(2): each merging cooperative submits its Art. 29(2) certificate within six months of
    its issue (SE helper reused). -/
def certificateInTime (hol : List Date) (issued submitted : Date) : Bool :=
  SocietasEuropaea.certificateInTime hol issued submitted

/-- Arts. 30(3), (4) and 31(2): the SCE may be registered once every certificate is submitted in
    time, the draft terms were approved in the same terms, employee involvement is determined
    and the SCE is formed lawfully; the merger then takes effect on registration (Art. 31(1)). -/
def mergerMayRegister (certificatesInTime : List Bool) (sameTerms : Bool)
    (inv : SocietasEuropaea.Involvement) (formedLawfully : Bool) : Bool :=
  certificatesInTime.all id && sameTerms && inv != .pending && formedLawfully

/-- Arts. 19 and 33(1)(c), (2)(c): whether a merging cooperative ceases to exist (merger by
    acquisition: all but the acquiring one; formation of a new legal person: all). -/
def ceasesToExist (proc : SocietasEuropaea.MergerProcedure) (isAcquiring : Bool) : Bool :=
  SocietasEuropaea.ceasesToExist proc isAcquiring

/-- Art. 34(1): a merger may not be declared null and void once the SCE is registered. -/
def mayBeDeclaredNull (registered : Bool) : Bool := !registered

/-- Arts. 34(2) and 73(1): a registered merger SCE whose merger was not scrutinised under
    Arts. 29 and 30 is wound up unless it rectifies. -/
theorem unscrutinised_merger_windingUp :
    courtWindingUp false false true none = true ∧
      courtWindingUp false false true (some true) = false := by decide

/-- Art. 35(3) to (7) and (2): conversion: draft terms published at least one month before the
    meeting, the expert certification under Art. 35(5), the approval of the employee organ
    where the Member State so requires (Art. 35(7)), and no simultaneous transfer. -/
def conversionOk (draftPublished meeting : Date) (expertCertified employeeOrganOk
    transferAtSameTime : Bool) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 draftPublished meeting && expertCertified && employeeOrganOk &&
    !transferAtSameTime

/-- Art. 76(1): no decision to convert an SCE into a national cooperative before two years from
    registration or before two sets of annual accounts are approved (same as Art. 66(1) of the
    SE Regulation, reused). -/
def reconversionAllowed (registration decision : Date) (approvedAccounts : Nat) : Bool :=
  SocietasEuropaea.reconversionAllowed registration decision approvedAccounts

/-- Art. 76(1), (4) and (5): reconversion allowed, draft terms published one month before the
    meeting, and assets at least equivalent to capital (SE Art. 66 helper reused). -/
def reconversionOk (registration draftPublished meeting : Date)
    (approvedAccounts assets capital : Nat) : Bool :=
  SocietasEuropaea.reconversionOk registration draftPublished meeting approvedAccounts assets
    capital

/-! ## Organs (Arts. 36 to 51) -/

/-- Art. 36: the organs under each system (the SE structure, reused): a general meeting and
    either supervisory and management organs or an administrative organ. -/
def organs (s : SocietasEuropaea.BoardSystem) : List SocietasEuropaea.Organ :=
  SocietasEuropaea.organs s

/-- Art. 36(b): the two systems are exclusive. -/
theorem systems_exclusive (s : SocietasEuropaea.BoardSystem) :
    (SocietasEuropaea.Organ.administrative ∈ organs s ↔ s = .oneTier) ∧
      (SocietasEuropaea.Organ.supervisory ∈ organs s ↔ s = .twoTier) :=
  SocietasEuropaea.systems_exclusive s

/-- Arts. 39(3) and 42(2): not more than one quarter of the posts may be filled by non-user
    members. -/
def nonUserPostsOk (posts nonUserMembers : Nat) : Bool := decide (4 * nonUserMembers ≤ posts)

/-- Art. 42(2): the administrative organ: size within national limits, at least three members
    where employee participation is regulated, at most one quarter non-user members. -/
def administrativeOrganOk (members nonUsers : Nat) (participation : Bool)
    (nationalMin nationalMax : Option Nat) : Bool :=
  SocietasEuropaea.administrativeSizeOk members participation nationalMin nationalMax &&
    nonUserPostsOk members nonUsers

/-- Art. 37(3): nobody sits on both two-tier organs, except a supervisory member nominated to
    fill a management vacancy, whose supervisory functions are suspended (SE helper reused). -/
def incompatibilityOk (management supervisory suspendedNominees : List String) : Bool :=
  SocietasEuropaea.incompatibilityOk management supervisory suspendedNominees

/-- Arts. 38, 41 and 44: the organs whose meetings are called by their chairman. -/
inductive OrganKind where
  /-- Art. 38: the management organ. -/
  | management
  /-- Art. 41: the supervisory organ. -/
  | supervisory
  /-- Art. 44: the administrative organ. -/
  | administrative
  deriving DecidableEq, Repr

/-- Arts. 38(2), 41(2) and 44(2): who may request a meeting: any member of the management organ;
    at least one third of the members of the supervisory organ, or the management organ; at
    least one third of the members of the administrative organ. -/
def meetingRequestValid (k : OrganKind) (members requesters : Nat) (byManagementOrgan : Bool) :
    Bool :=
  match k with
  | .management => decide (1 ≤ requesters)
  | .supervisory => byManagementOrgan || decide (members ≤ 3 * requesters)
  | .administrative => decide (members ≤ 3 * requesters)

/-- Arts. 38(2), 41(2) and 44(2): if no action is taken on a request within 15 days, the
    requesters may call the meeting themselves. -/
def requestersMayCall (request asOf : Date) (actionTaken : Bool) : Bool :=
  !actionTaken && decide (request.toDays + 15 < asOf.toDays)

/-- Arts. 40(1) and 43(1): consecutive reports (two-tier) or meetings (one-tier) at most three
    months apart (SE helper reused). -/
def everyThreeMonths (dates : List Date) : Bool := SocietasEuropaea.everyThreeMonths dates

/-- Arts. 41(1) and 44(1): if half of the members are appointed by employees, only a member
    appointed by the general meeting may be chairman (SE helper reused). -/
def chairEligible (members : List SocietasEuropaea.Member) (c : SocietasEuropaea.Member) : Bool :=
  SocietasEuropaea.chairEligible members c

/-- Art. 45(1): the term of office fixed by the statutes does not exceed six years (72 months). -/
def termValid (months : Nat) : Bool := SocietasEuropaea.termValid months

/-- Art. 45(2): reappointment, subject to a limit on the number of terms in the statutes. -/
def mayReappoint (statutesMaxTerms : Option Nat) (termsServed : Nat) : Bool :=
  SocietasEuropaea.mayReappoint statutesMaxTerms termsServed

/-- Art. 45(1): six years are valid, six years and a month are not. -/
theorem six_years_limit : termValid 72 = true ∧ termValid 73 = false := by decide

/-- Art. 46(2): disqualification under the law of the registered office or by a judicial or
    administrative decision of a Member State bars membership of an organ. -/
def mayServe (disqualifiedAtSeat disqualifiedByDecision : Bool) : Bool :=
  SocietasEuropaea.mayServe disqualifiedAtSeat disqualifiedByDecision

/-- Art. 50(2): the chairman has a casting vote unless the statutes exclude it, which they may
    not where half of the supervisory organ consists of employees' representatives. -/
def castingVote (statutesExclude halfEmployeeSupervisory : Bool) : Bool :=
  SocietasEuropaea.castingVote statutesExclude halfEmployeeSupervisory

/-- Art. 50(1) and (2): quorum of half the members with voting rights present or represented,
    majority of those present or represented, the chairman's casting vote in a tie (same
    wording as Art. 50 of the SE Regulation, reused). -/
def organAdopted (casting chairInFavour : Bool) (members present inFavour : Nat) : Bool :=
  SocietasEuropaea.organAdopted casting chairInFavour members present inFavour

/-- Art. 50(1)(a): no decision without a quorum. -/
theorem organ_needs_quorum (c ch : Bool) (m p k : Nat) (h : 2 * p < m) :
    organAdopted c ch m p k = false :=
  SocietasEuropaea.organ_needs_quorum c ch m p k h

/-! ## General meeting (Arts. 54 to 63) -/

/-- Art. 54(1): the annual general meeting is held within six months of the end of the financial
    year (SE helper reused). -/
def annualMeetingInTime (financialYearEnd meeting : Date) : Bool :=
  SocietasEuropaea.annualMeetingInTime financialYearEnd meeting

/-- Art. 54(1) second sentence: the first general meeting may be held within 18 months of
    incorporation where the Member State so provides. -/
def firstMeetingInTime (option : Bool) (incorporation financialYearEnd meeting : Date) : Bool :=
  SocietasEuropaea.firstMeetingInTime option incorporation financialYearEnd meeting

/-- Arts. 55 and 57: the thresholds for requesting a meeting or agenda items: more than a number
    of members, or a share of the votes in basis points. -/
structure MinorityThresholds where
  /-- Number of members to be exceeded (5 000 in the Regulation). -/
  members : Nat := 5000
  /-- Share of the total votes (10 % in the Regulation). -/
  votesBps : Nat := 1000
  deriving DecidableEq, Repr

/-- Arts. 55 and 57: the statutes may only reduce the proportions. -/
def MinorityThresholds.valid (t : MinorityThresholds) : Bool :=
  decide (t.members ≤ 5000) && decide (t.votesBps ≤ 1000)

/-- Arts. 55 and 57: members numbering more than the threshold, or holding the share of votes,
    may require a meeting or additional agenda items. -/
def minorityMayRequest (t : MinorityThresholds) (members votesBps : Nat) : Bool :=
  decide (t.members < members) || decide (t.votesBps ≤ votesBps)

/-- Arts. 55 and 57: whoever qualifies under the Regulation's figures qualifies under any valid
    statutory thresholds. -/
theorem minority_statutes_only_lower {t : MinorityThresholds} (ht : t.valid = true)
    {m v : Nat} (h : minorityMayRequest {} m v = true) : minorityMayRequest t m v = true := by
  simp only [MinorityThresholds.valid, Bool.and_eq_true, decide_eq_true_eq] at ht
  simp only [minorityMayRequest, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Arts. 55 and 57: exactly 5 000 members with less than 10 % of the votes do not qualify. -/
theorem exactly_5000_not_enough : minorityMayRequest {} 5000 999 = false := by decide

/-- Art. 56(3): at least 30 days between dispatch of the notice and the opening of the meeting,
    15 in urgent cases. -/
def noticeOk (urgent : Bool) (dispatch opening : Date) : Bool :=
  decide (dispatch.toDays + (if urgent then 15 else 30) ≤ opening.toDays)

/-- Art. 56(3): a notice good for an ordinary meeting is good in an urgent case. -/
theorem notice_urgent_weaker {d o : Date} (h : noticeOk false d o = true) :
    noticeOk true d o = true := by
  simp [noticeOk] at h ⊢
  omega

/-- Art. 59: the voting regimes. -/
inductive VotingRegime where
  /-- Art. 59(1): one member, one vote. -/
  | oneMemberOneVote
  /-- Art. 59(2) first subparagraph: votes by participation in the cooperative activity. -/
  | activity
  /-- Art. 59(2) second subparagraph: financial or insurance SCEs, participation including
      capital. -/
  | financialActivity
  /-- Art. 59(2) third subparagraph: SCEs whose members are mostly cooperatives. -/
  | cooperativeMembers
  deriving DecidableEq, Repr

/-- Art. 59: the national and factual conditions of the regimes. -/
structure VotingContext where
  /-- Art. 59(2): the law of the registered office permits plural votes. -/
  nationalPermits : Bool := false
  /-- Art. 59(2) second subparagraph: the SCE carries on financial or insurance activities. -/
  financialOrInsurance : Bool := false
  /-- Art. 59(2) third subparagraph: the majority of members are cooperatives. -/
  cooperativeMajority : Bool := false
  /-- Art. 59(4): the law of the registered office permitted employees' representatives on the
      entry into force of the Regulation and still applies. -/
  employeeRepsPermitted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 59(2): whether a regime is available to the SCE. -/
def regimeAvailable (ctx : VotingContext) : VotingRegime → Bool
  | .oneMemberOneVote => true
  | .activity => ctx.nationalPermits
  | .financialActivity => ctx.nationalPermits && ctx.financialOrInsurance
  | .cooperativeMembers => ctx.nationalPermits && ctx.cooperativeMajority

/-- Art. 59: the kinds of persons voting at the general meeting. -/
inductive VoterKind where
  /-- A user member. -/
  | user
  /-- A non-user (investor) member (Arts. 14(1) and 59(3)). -/
  | investor
  /-- Employees' representatives (Art. 59(4)). -/
  | employeeRep
  deriving DecidableEq, Repr

/-- Art. 59: a voter and the votes attributed. -/
structure Voter where
  /-- Name. -/
  name : String
  /-- Kind of voter. -/
  kind : VoterKind
  /-- Number of votes. -/
  votes : Nat
  deriving DecidableEq, Repr

/-- Art. 59: total voting rights. -/
def totalVotes (vs : List Voter) : Nat := vs.foldr (fun v acc => v.votes + acc) 0

/-- Art. 59(3) and (4): votes of one kind of voter. -/
def votesOfKind (k : VoterKind) (vs : List Voter) : Nat :=
  totalVotes (vs.filter fun v => v.kind == k)

/-- Art. 59(2): a plural attribution of at most five votes and at most `capBps` of total voting
    rights, whichever is lower; the single vote of Art. 59(1) is always allowed. -/
def cappedOk (capBps total v : Nat) : Bool :=
  decide (v = 1) || (decide (1 ≤ v) && decide (v ≤ 5) && decide (10000 * v ≤ capBps * total))

/-- Art. 59(1) and (2): the votes of one user member under each regime (30 % for activity,
    20 % for financial or insurance SCEs, no cap in the Regulation where most members are
    cooperatives). -/
def userVotesOk (r : VotingRegime) (total v : Nat) : Bool :=
  match r with
  | .oneMemberOneVote => decide (v = 1)
  | .activity => cappedOk 3000 total v
  | .financialActivity => cappedOk 2000 total v
  | .cooperativeMembers => decide (1 ≤ v)

/-- Art. 59(1) and (2): the voter complies (only user members are capped individually). -/
def voterOk (r : VotingRegime) (total : Nat) (v : Voter) : Bool :=
  v.kind != .user || userVotesOk r total v.votes

/-- Art. 59(3): investor members together hold at most 25 % of total voting rights. -/
def investorsOk (vs : List Voter) : Bool :=
  decide (10000 * votesOfKind .investor vs ≤ 2500 * totalVotes vs)

/-- Art. 59(4): employees' representatives only where permitted, together at most 15 %. -/
def employeesOk (ctx : VotingContext) (vs : List Voter) : Bool :=
  decide (votesOfKind .employeeRep vs = 0) ||
    (ctx.employeeRepsPermitted &&
      decide (10000 * votesOfKind .employeeRep vs ≤ 1500 * totalVotes vs))

/-- Art. 59: the allocation of votes complies with the Regulation. -/
def votingOk (ctx : VotingContext) (r : VotingRegime) (vs : List Voter) : Bool :=
  regimeAvailable ctx r && vs.all (voterOk r (totalVotes vs)) && investorsOk vs &&
    employeesOk ctx vs

/-- Art. 59(2) first subparagraph: under the activity regime a user member with plural votes has
    at most five votes and at most 30 % of total voting rights. -/
theorem plural_within_cap {ctx : VotingContext} {vs : List Voter} {v : Voter}
    (h : votingOk ctx .activity vs = true) (hv : v ∈ vs) (hk : v.kind = .user)
    (hp : 1 < v.votes) : v.votes ≤ 5 ∧ 10 * v.votes ≤ 3 * totalVotes vs := by
  simp only [votingOk, Bool.and_eq_true, List.all_eq_true] at h
  have h1 := h.1.1.2 v hv
  simp only [voterOk, hk, bne_self_eq_false, Bool.false_or, userVotesOk, cappedOk,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h1
  omega

/-- Art. 59(2) second subparagraph: in financial or insurance SCEs the cap is 20 %. -/
theorem financial_within_cap {ctx : VotingContext} {vs : List Voter} {v : Voter}
    (h : votingOk ctx .financialActivity vs = true) (hv : v ∈ vs) (hk : v.kind = .user)
    (hp : 1 < v.votes) : v.votes ≤ 5 ∧ 5 * v.votes ≤ totalVotes vs := by
  simp only [votingOk, Bool.and_eq_true, List.all_eq_true] at h
  have h1 := h.1.1.2 v hv
  simp only [voterOk, hk, bne_self_eq_false, Bool.false_or, userVotesOk, cappedOk,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h1
  omega

/-- Art. 59(3): investor members never hold more than a quarter of the votes. -/
theorem investors_capped {ctx : VotingContext} {r : VotingRegime} {vs : List Voter}
    (h : votingOk ctx r vs = true) : 4 * votesOfKind .investor vs ≤ totalVotes vs := by
  simp only [votingOk, investorsOk, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 59(1): without national permission only one member, one vote is available. -/
theorem plural_needs_permission {ctx : VotingContext} {r : VotingRegime} {vs : List Voter}
    (hn : ctx.nationalPermits = false) (h : votingOk ctx r vs = true) :
    r = .oneMemberOneVote := by
  simp only [votingOk, Bool.and_eq_true] at h
  have h1 := h.1.1.1
  cases r with
  | oneMemberOneVote => rfl
  | activity => simp [regimeAvailable, hn] at h1
  | financialActivity => simp [regimeAvailable, hn] at h1
  | cooperativeMembers => simp [regimeAvailable, hn] at h1

/-- Art. 60(4): within the 10 days preceding the meeting on the financial year, members may
    examine the accounts and reports. -/
def accountsInspectable (meeting asOf : Date) : Bool :=
  decide (asOf.toDays < meeting.toDays) && decide (meeting.toDays ≤ asOf.toDays + 10)

/-- Art. 62(3): the minutes and annexed documents are kept for at least five years. -/
def mayDiscardMinutes (meeting asOf : Date) : Bool :=
  decide ((meeting.addMonths 60).toDays ≤ asOf.toDays)

/-- Art. 63(1): sectorial or section meetings, where national law permits and the SCE has
    different activities, several territorial units or establishments, or more than 500
    members. -/
def sectorialMeetingsAllowed (nationalPermits differentActivities severalTerritorialUnits
    severalEstablishments : Bool) (members : Nat) : Bool :=
  nationalPermits &&
    (differentActivities || severalTerritorialUnits || severalEstablishments ||
      decide (500 < members))

/-- Art. 63(2): delegates are elected for at most four years (48 months). -/
def delegateTermValid (months : Nat) : Bool := decide (0 < months) && decide (months ≤ 48)

/-- Arts. 45(1) and 63(2): five years is a valid organ term but too long for a delegate. -/
theorem delegate_shorter : delegateTermValid 60 = false ∧ termValid 60 = true := by decide

/-! ## Allocation of profits (Arts. 65 to 67) and net assets (Art. 75) -/

/-- Art. 65(2): the two readings of "the capital referred to in Article 3(2)". -/
inductive ReserveTarget where
  /-- The minimum capital of EUR 30 000. -/
  | minimumCapital
  /-- The SCE's subscribed capital. -/
  | subscribedCapital
  deriving DecidableEq, Repr

/-- Art. 65(2): the level up to which the minimum allocation applies, in cents. -/
def reserveTargetCents (t : ReserveTarget) (subscribedCents : Nat) : Nat :=
  match t with
  | .minimumCapital => minimumCapitalCents
  | .subscribedCapital => subscribedCents

/-- Art. 65(2) with Art. 3(2): for a lawfully capitalised SCE the subscribed-capital reading
    never gives a lower target. -/
theorem subscribed_target_ge {s : Option Nat} {x : Nat} (h : capitalSufficient s x = true) :
    reserveTargetCents .minimumCapital x ≤ reserveTargetCents .subscribedCapital x :=
  capitalSufficient_floor h

/-- Art. 65(2) second subparagraph: until the legal reserve equals the target, the allocation is
    at least 15 % of the surplus after deduction of losses carried over. -/
def reserveAllocationOk (targetCents reserveCents surplusCents lossesCarriedCents
    allocationCents : Nat) : Bool :=
  !decide (reserveCents < targetCents) ||
    decide (15 * (surplusCents - lossesCarriedCents) ≤ 100 * allocationCents)

/-- Art. 65(2): once the reserve reaches the target, no minimum applies. -/
theorem reserve_reached (t r s l : Nat) (h : t ≤ r) : reserveAllocationOk t r s l 0 = true := by
  simp only [reserveAllocationOk, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not]
  exact Or.inl (by omega)

/-- Art. 65(2): a larger allocation is never insufficient. -/
theorem reserveAllocation_mono {t r s l a a' : Nat} (ha : a ≤ a')
    (h : reserveAllocationOk t r s l a = true) : reserveAllocationOk t r s l a' = true := by
  simp only [reserveAllocationOk, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    decide_eq_true_eq] at h ⊢
  omega

/-- Art. 65(2): where losses carried over absorb the surplus, nothing need be allocated. -/
theorem losses_absorb (t r s l : Nat) (h : s ≤ l) : reserveAllocationOk t r s l 0 = true := by
  simp only [reserveAllocationOk, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    decide_eq_true_eq]
  exact Or.inr (by omega)

/-- Art. 65(2) and Art. 3(2): the two readings differ: a reserve of EUR 40 000 in an SCE with
    EUR 100 000 capital still needs an allocation on the subscribed-capital reading. -/
theorem readings_differ :
    reserveAllocationOk (reserveTargetCents .minimumCapital 10000000) 4000000 1000000 0 0 = true ∧
      reserveAllocationOk (reserveTargetCents .subscribedCapital 10000000) 4000000 1000000 0 0 =
        false := by decide

/-- Arts. 65 to 67: the result of a financial year, in cents. -/
structure YearResult where
  /-- The surplus of the year. -/
  surplus : Nat
  /-- Losses carried over. -/
  lossesCarried : Nat := 0
  /-- Surpluses carried over. -/
  surplusesCarried : Nat := 0
  /-- Sums drawn from the reserves. -/
  drawnFromReserves : Nat := 0
  /-- Allocation to the legal reserve (Art. 65(2)). -/
  reserveAllocation : Nat
  /-- Dividends to members in proportion to their business (Art. 66). -/
  dividends : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 67(1): the profits available for distribution. -/
def YearResult.distributable (y : YearResult) : Nat :=
  y.surplus + y.surplusesCarried + y.drawnFromReserves -
    (y.reserveAllocation + y.dividends + y.lossesCarried)

/-- Art. 66: a member's dividend in proportion to his or her business with the SCE. -/
def patronageShare (poolCents memberBusiness totalBusiness : Nat) : Nat :=
  if totalBusiness = 0 then 0 else poolCents * memberBusiness / totalBusiness

/-- Art. 66: a member's dividend never exceeds the pool. -/
theorem patronage_le_pool (p m t : Nat) (h : m ≤ t) : patronageShare p m t ≤ p := by
  unfold patronageShare
  split
  · exact Nat.zero_le _
  · rename_i ht
    have h1 : p * m / t ≤ p * t / t := Nat.div_le_div_right (Nat.mul_le_mul_left p h)
    rw [Nat.mul_div_cancel p (Nat.pos_of_ne_zero ht)] at h1
    exact h1

/-- Art. 66: more business never lowers the dividend. -/
theorem patronage_mono (p t : Nat) {m m' : Nat} (h : m ≤ m') :
    patronageShare p m t ≤ patronageShare p m' t := by
  unfold patronageShare
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left p h)

/-- Art. 75: net assets are the residual assets after payment of creditors and reimbursement of
    members' capital contributions; they are distributed disinterestedly or as the statutes
    provide where national law permits. -/
def netAssets (assetsCents debtsCents capitalCents : Nat) : Nat :=
  assetsCents - debtsCents - capitalCents

end EuLaw.Company.SCE
