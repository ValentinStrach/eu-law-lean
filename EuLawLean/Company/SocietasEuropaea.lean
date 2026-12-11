import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Company.CompanyLaw
import EuLawLean.Company.EEIG

/-!
# Council Regulation (EC) No 2157/2001 on the Statute for a European company (SE)

Council Regulation (EC) No 2157/2001 of 8 October 2001 on the Statute for a European company
(SE), OJ L 294, 10.11.2001, p. 1, ELI <http://data.europa.eu/eli/reg/2001/2157/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32001R2157>.

## Version used

Consolidated version 02001R2157-20130701, retrieved from CELLAR on 11 December 2026. It includes
the three amending acts recorded by CELLAR, all earlier than that version: Regulation (EC)
No 885/2004 (2004 accession), Regulation (EC) No 1791/2006 (Bulgaria and Romania) and Regulation
(EU) No 517/2013 (Croatia), which only add national company forms to Annexes I and II. No
amendment after that version is recorded. Pending proposals were not checked against their
text; none is modelled.

Case law (operative part read on CELLAR, 62022CJ0706): C-706/22 Konzernbetriebsrat der O SE,
judgment of 16 May 2024. Art. 12(2), with Arts. 3 to 7 of Directive 2001/86/EC, does not
require that negotiations on employee involvement be opened after registration where a holding
SE formed by participating companies which neither employed employees nor had subsidiaries
employing employees was registered without negotiations, on the ground that it later acquired
control of subsidiaries employing employees (`subsequentNegotiationsRequired`). The two other
judgments linked by CELLAR (C-635/11, C-210/06) concern Directive 2005/56 and Art. 49 and 54
TFEU and only cite the Regulation; they are not modelled.

## Checked figures and rules

* Art. 1(2): capital divided into shares; no shareholder liable beyond the amount subscribed.
* Art. 2: the four ways of formation, each as a decision procedure (`Formation.eligible`):
  merger of Annex I public limited-liability companies, at least two governed by the law of
  different Member States (Art. 2(1)); holding SE promoted by Annex II public or private
  companies (Art. 2(2)) and subsidiary SE formed by companies, firms and other legal bodies
  (Art. 2(3)), each of at least two of them (a) governed by the law of a different Member State
  or (b) having for at least two years a subsidiary governed by the law, or a branch situated
  in, another Member State; conversion of a public limited-liability company that has had for
  at least two years a subsidiary (a branch does not count) governed by the law of another
  Member State (Art. 2(4)); the national option for head offices outside the Union with a real
  and continuous link (Art. 2(5)). Theorem `crossBorder`: every eligible formation under
  Art. 2 involves a second Member State.
* Art. 3(1): an SE counts as a public limited-liability company of the State of its registered
  office for Art. 2(1) to (3); Art. 3(2): an SE may set up a subsidiary SE alone, with no
  plurality-of-shareholders rule (counterexample `seSubsidiary_singleState`).
* Art. 4: capital in euro, at least EUR 120 000, higher national minima for certain activities.
* Art. 7: registered office and head office in the same Member State, optional same place;
  Art. 64: regularisation, liquidation, suspensory judicial remedy.
* Art. 8: transfer of the registered office: proposal particulars (Art. 8(2)), documents open
  for at least one month before the meeting (Art. 8(4)), no decision for two months after
  publication of the proposal (Art. 8(6), the EEIG two-month period reused), decision by the
  Art. 59 majority, creditor protection before the certificate (Art. 8(7), (8)), new
  registration only on the certificate (Art. 8(9)), effect on registration (Art. 8(10)),
  deletion only after notification (Art. 8(11)), reliance by third parties (Art. 8(13)),
  public-interest opposition within the two months (Art. 8(14)), bar during winding up,
  liquidation, insolvency or suspension of payments (Art. 8(15)), forum for earlier causes of
  action (Art. 8(16)). Art. 37(3): no transfer at the same time as a conversion.
* Art. 11: the abbreviation SE before or after the name, reserved to SEs, grandfathering of
  names registered before 8 October 2004.
* Art. 12(2), (3): registration only after an employee involvement outcome.
* Art. 14(3): particulars sent to the Publications Office within one month.
* Art. 16: legal personality on registration; unlimited joint and several liability for acts
  before registration not assumed by the SE.
* Arts. 17, 20, 26, 27, 29 to 31: merger procedures, draft terms particulars, certificate within
  six months, effect on registration, consequences, no nullity after registration, wholly owned
  and 90 % subsidiaries.
* Arts. 32 and 33: holding SE: minimum contribution of more than 50 % of the permanent voting
  rights, publicity one month before the meeting, three-month contribution period, further
  month.
* Arts. 37 and 66: conversion into an SE and back (two years and two sets of approved accounts).
* Arts. 38 to 46: two-tier and one-tier systems, appointment, incompatibility, reporting every
  three months, chairman, at least three administrative members with participation, terms of
  office of at most six years and reappointment.
* Arts. 47(2), 50, 54 to 60: disqualification, quorum and majority in organs with the casting
  vote, annual meeting within six months, 10 % requests, majority of votes cast, two-thirds
  majority for amendments and its national derogation, separate class votes.
* Arts. 69 and 70: review report within five years, entry into force on 8 October 2004.

Not modelled (renvoi to national law, or qualitative duties): Arts. 5, 6, 9 (only the order
of sources), 10, 13, 15, 18, 19, 21 to 25 (beyond the certificate), 28, 34, 36, 48, 49, 51 to
53, 61 to 63, 65, 67 (only the currency), 68, and the lists of national forms in Annexes I
and II (abstracted as `LegalForm`).

## Assumptions

* Art. 2(2)(a) and (3)(a) are relational: a participant meets (a) if some other participant is
  governed by the law of another Member State. "Each of at least two of them" is read as at
  least two participants meeting (a) or (b); theorem `eachOfTwo_of_differentLaws` shows that two
  participants from different States always suffice.
* "For at least two years" is tested at a reference date chosen by the user (`Formation.asOf`,
  for instance the date of the draft terms) as 24 calendar months (`Date.addMonths`).
* The Annex I and II lists are abstracted: `publicLimited` stands for the Annex I form of the
  State, `privateLimited` for the additional Annex II form.
* Art. 2(5) is exercised by the Member State under whose law the company is formed.
* Art. 42 and 45: "half of the members are appointed by employees" is read as at least half.
* Art. 50: a tie is the case where exactly half of the members present vote in favour; the
  casting vote then decides. Abstentions are not modelled in organs.
* Periods "within n months of" an event use Reg. 1182/71 (`periodEnd`); "at least one month
  before" uses `CompanyLaw.atLeastMonthsBefore`; amounts are in euro cents, proportions in basis
  points.
-/

namespace EuLaw.Company.SocietasEuropaea

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 69 and 70) -/

/-- Art. 70: the Regulation entered into force on 8 October 2004. -/
def entryIntoForce : Date := ⟨2004, 10, 8⟩

/-- Art. 69: the Commission report was due five years at the latest after entry into force. -/
def reviewReportDeadline : Date := entryIntoForce.addMonths 60

/-- Art. 69: the review report deadline is 8 October 2009. -/
theorem reviewReportDeadline_eq : reviewReportDeadline = ⟨2009, 10, 8⟩ := by decide

/-! ## Capital (Arts. 1(2), 4 and 67) -/

/-- Art. 4(2): the minimum subscribed capital, EUR 120 000, in cents. -/
def minimumCapitalCents : Nat := 12000000

/-- Art. 4(2): the figure is EUR 120 000. -/
theorem minimumCapital_euro : minimumCapitalCents = 120000 * 100 := rfl

/-- Art. 4(2), compared with Art. 45(1) of Directive 2017/1132: the SE minimum is above the
    Union floor for public limited-liability companies (EUR 25 000, `CompanyLaw`). -/
theorem minimumCapital_above_plc_floor : CompanyLaw.minimumCapital * 100 < minimumCapitalCents := by
  decide

/-- Art. 4(2) and (3): the subscribed capital is sufficient if it reaches EUR 120 000 and any
    higher national minimum for the activity carried on in the State of the registered office. -/
def capitalSufficient (sectorMinimumCents : Option Nat) (subscribedCents : Nat) : Bool :=
  decide (max minimumCapitalCents (sectorMinimumCents.getD 0) ≤ subscribedCents)

/-- Art. 4(2): no SE has less than EUR 120 000 of subscribed capital. -/
theorem capitalSufficient_floor (s : Option Nat) (x : Nat) (h : capitalSufficient s x = true) :
    minimumCapitalCents ≤ x := by
  simp only [capitalSufficient, decide_eq_true_eq] at h
  have := Nat.le_max_left minimumCapitalCents (s.getD 0)
  omega

/-- Art. 4(2) and (3): more capital never makes a sufficient capital insufficient. -/
theorem capitalSufficient_mono (s : Option Nat) {x y : Nat} (hxy : x ≤ y)
    (h : capitalSufficient s x = true) : capitalSufficient s y = true := by
  simp only [capitalSufficient, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 4(3): a higher national sector minimum binds (EUR 5 million against EUR 120 000). -/
theorem sector_minimum_binds : capitalSufficient (some 500000000) 12000000 = false := by decide

/-- Art. 4(1) and Art. 67(1): currency in which the capital is expressed. -/
inductive Currency where
  /-- The euro. -/
  | euro
  /-- The national currency of a Member State outside the euro area. -/
  | national
  deriving DecidableEq, Repr

/-- Art. 4(1) and Art. 67(1): the capital is expressed in euro; a Member State to which the
    third phase of EMU does not apply may require or allow its national currency, as for its
    public limited-liability companies, and the SE may always express it in euro as well. -/
def currencyOk (stateInEuroArea nationalRuleApplies : Bool) : Currency → Bool
  | .euro => true
  | .national => !stateInEuroArea && nationalRuleApplies

/-- Art. 1(2): a shareholder is liable at most for the amount he has subscribed. -/
def shareholderLiabilityCap (subscribedCents : Nat) : Nat := subscribedCents

/-- Art. 1(2): the liability of a shareholder never exceeds the subscription. -/
theorem shareholderLiability_le (subscribed claim : Nat) :
    min claim (shareholderLiabilityCap subscribed) ≤ subscribed := Nat.min_le_right _ _

/-! ## Formation (Arts. 2 and 3) -/

/-- Art. 2 and Annexes I and II: the legal form of a participating entity. -/
inductive LegalForm where
  /-- A public limited-liability company (Annex I; also in Annex II). -/
  | publicLimited
  /-- A private limited-liability company listed in Annex II. -/
  | privateLimited
  /-- An existing SE, treated as a public limited-liability company (Art. 3(1)). -/
  | se
  /-- Another company or firm within the second paragraph of Art. 48 EC (Art. 54 TFEU). -/
  | otherCompany
  /-- Another legal body governed by public or private law. -/
  | otherLegalBody
  deriving DecidableEq, Repr

/-- Art. 2(2)(b), (3)(b) and (4): kind of establishment in another Member State. -/
inductive EstablishmentKind where
  /-- A subsidiary company governed by the law of another Member State. -/
  | subsidiary
  /-- A branch situated in another Member State. -/
  | branch
  deriving DecidableEq, Repr

/-- Helper for Art. 2(4): only subsidiaries count for conversion. -/
def EstablishmentKind.isSubsidiary : EstablishmentKind → Bool
  | .subsidiary => true
  | .branch => false

/-- Art. 2(2)(b), (3)(b) and (4): a subsidiary or branch held since a date. -/
structure Establishment where
  /-- Subsidiary or branch. -/
  kind : EstablishmentKind
  /-- The State whose law governs the subsidiary, or where the branch is situated. -/
  state : String
  /-- Since when it has been held. -/
  since : Date
  deriving DecidableEq, Repr

/-- Art. 2: a company or other legal body taking part in the formation of an SE. -/
structure Participant where
  /-- Name. -/
  name : String
  /-- Legal form (Annexes I and II, Art. 3(1)). -/
  form : LegalForm
  /-- The Member State under whose law it is formed (for an SE, its registered office,
      Art. 3(1)). -/
  lawState : String
  /-- State of the registered office. -/
  registeredOffice : String
  /-- State of the head office (any code outside the area if outside the Union). -/
  headOffice : String
  /-- Subsidiaries and branches in other States. -/
  establishments : List Establishment := []
  /-- Art. 2(5): real and continuous link with a Member State's economy. -/
  realLink : Bool := false
  deriving Repr

/-- Art. 2(5): Member States that let companies with a head office outside the Union take part
    in the formation of an SE. -/
structure NationalOptions where
  /-- States having exercised the Art. 2(5) option. -/
  art2_5 : List String := []
  deriving Repr

/-- Art. 2(1) to (5) and Art. 3(1): the registered office is in the Union, and so is the head
    office unless the State of incorporation applies Art. 2(5) and the company has its
    registered office there and a real and continuous link. For an SE, the governing law is
    that of its registered office (Art. 3(1)). -/
def Participant.officesOk (area : List String) (opts : NationalOptions) (p : Participant) :
    Bool :=
  decide (p.registeredOffice ∈ area) &&
  (p.form != .se || p.registeredOffice == p.lawState) &&
  (decide (p.headOffice ∈ area) ||
    (decide (p.lawState ∈ opts.art2_5) && p.registeredOffice == p.lawState && p.realLink))

/-- Art. 2: formed under the law of a Member State, with offices as required. -/
def Participant.seated (area : List String) (opts : NationalOptions) (p : Participant) : Bool :=
  decide (p.lawState ∈ area) && p.officesOk area opts

/-- Art. 2: two years held, as 24 calendar months up to the reference date. -/
def twoYears (since asOf : Date) : Bool := decide ((since.addMonths 24).toDays ≤ asOf.toDays)

/-- Art. 2(2)(b), (3)(b) and (4): an establishment qualifies if it is in (or governed by the law
    of) another Member State and has been held for at least two years; branches count only
    when `branchCounts` (not for conversion). -/
def Establishment.qualifies (area : List String) (home : String) (asOf : Date)
    (branchCounts : Bool) (e : Establishment) : Bool :=
  (e.kind.isSubsidiary || branchCounts) && decide (e.state ∈ area) && e.state != home &&
    twoYears e.since asOf

/-- Art. 2(2)(b), (3)(b) and (4): the participant has a qualifying foreign establishment. -/
def Participant.foreignPresence (area : List String) (asOf : Date) (branchCounts : Bool)
    (p : Participant) : Bool :=
  p.establishments.any (Establishment.qualifies area p.lawState asOf branchCounts)

/-- Art. 2(1): at least two participants are governed by the law of different Member States. -/
def differentLaws (ps : List Participant) : Bool :=
  ps.any fun p => ps.any fun q => p.lawState != q.lawState

/-- Art. 2(2)(a) and (3)(a): the participant is governed by the law of a Member State different
    from that of another participant. -/
def Participant.limbA (ps : List Participant) (p : Participant) : Bool :=
  ps.any fun q => q.lawState != p.lawState

/-- Art. 2(2) and (3): "each of at least two of them" meets (a) or (b). -/
def eachOfTwo (area : List String) (asOf : Date) (ps : List Participant) : Bool :=
  decide (2 ≤ (ps.filter fun p => p.limbA ps || p.foreignPresence area asOf true).length)

/-- Arts. 2 and 3(2): the ways of forming an SE. -/
inductive Route where
  /-- Art. 2(1) and Arts. 17 to 31: merger. -/
  | merger
  /-- Art. 2(2) and Arts. 32 to 34: holding SE. -/
  | holding
  /-- Art. 2(3) and Arts. 35 and 36: subsidiary SE. -/
  | subsidiary
  /-- Art. 2(4) and Art. 37: conversion of a public limited-liability company. -/
  | conversion
  /-- Art. 3(2): subsidiary SE set up by an existing SE. -/
  | subsidiaryOfSE
  deriving DecidableEq, Repr

/-- Arts. 2(1) to (4) and 3: the legal forms admitted for each route (Annex I for mergers,
    Annex II for holdings, any company, firm or legal body for subsidiaries, a public
    limited-liability company for conversion, an SE for Art. 3(2)). -/
def Route.formOk : Route → LegalForm → Bool
  | .merger, .publicLimited => true
  | .merger, .se => true
  | .holding, .publicLimited => true
  | .holding, .privateLimited => true
  | .holding, .se => true
  | .subsidiary, _ => true
  | .conversion, .publicLimited => true
  | .subsidiaryOfSE, .se => true
  | _, _ => false

/-- Art. 2: a proposed formation, assessed at a reference date. -/
structure Formation where
  /-- The route chosen. -/
  route : Route
  /-- The participating companies. -/
  participants : List Participant
  /-- Reference date for the two-year tests. -/
  asOf : Date
  deriving Repr

/-- Art. 2(1) to (4) and Art. 3(2): the cross-border requirement of each route. -/
def Formation.crossBorderOk (area : List String) (f : Formation) : Bool :=
  match f.route with
  | .merger => differentLaws f.participants
  | .holding => eachOfTwo area f.asOf f.participants
  | .subsidiary => eachOfTwo area f.asOf f.participants
  | .conversion => f.participants.any (Participant.foreignPresence area f.asOf false)
  | .subsidiaryOfSE => true

/-- Art. 2 and Art. 3(2): number of participants (two or more for a merger, holding or
    subsidiary SE; one company for conversion or an SE's own subsidiary). -/
def Formation.countOk (f : Formation) : Bool :=
  match f.route with
  | .merger | .holding | .subsidiary => decide (2 ≤ f.participants.length)
  | .conversion | .subsidiaryOfSE => f.participants.length == 1

/-- Arts. 2 and 3: decision procedure for the formation of an SE: number, form and seat of the
    participants, and the cross-border requirement of the route. -/
def Formation.eligible (area : List String) (opts : NationalOptions) (f : Formation) : Bool :=
  f.countOk && f.participants.all (fun p => f.route.formOk p.form && p.seated area opts) &&
    f.crossBorderOk area

/-- Helper for Art. 2: a qualifying establishment is in another Member State. -/
theorem qualifies_spec {area : List String} {home : String} {asOf : Date} {b : Bool}
    {e : Establishment} (h : e.qualifies area home asOf b = true) :
    e.state ∈ area ∧ e.state ≠ home := by
  simp only [Establishment.qualifies, Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne] at h
  exact ⟨h.1.1.2, h.1.2⟩

/-- Helper for Art. 2: a foreign presence is in another Member State. -/
theorem foreignPresence_spec {area : List String} {asOf : Date} {b : Bool} {p : Participant}
    (h : p.foreignPresence area asOf b = true) :
    ∃ e ∈ p.establishments, e.state ∈ area ∧ e.state ≠ p.lawState := by
  simp only [Participant.foreignPresence, List.any_eq_true] at h
  obtain ⟨e, he, hq⟩ := h
  exact ⟨e, he, qualifies_spec hq⟩

/-- Helper for Art. 2: a list with at least two elements has a member. -/
theorem exists_mem_of_two_le {α : Type} {l : List α} (h : 2 ≤ l.length) : ∃ x, x ∈ l := by
  match l, h with
  | x :: _, _ => exact ⟨x, List.mem_cons_self⟩

/-- Helper for Art. 2(2) and (3): two different members make a list of length at least two. -/
theorem two_le_length_of_ne {α : Type} {l : List α} {a b : α} (ha : a ∈ l) (hb : b ∈ l)
    (hab : a ≠ b) : 2 ≤ l.length := by
  match l, ha, hb with
  | [_], ha, hb =>
    simp only [List.mem_singleton] at ha hb
    exact absurd (ha.trans hb.symm) hab
  | _ :: _ :: _, _, _ => simp

/-- Art. 2: the cross-border requirement. Every eligible formation under Art. 2 (all routes but
    an SE's own subsidiary, Art. 3(2)) links a participant with a second Member State, through
    another participant's law or through a subsidiary or branch. -/
theorem crossBorder (area : List String) (opts : NationalOptions) (f : Formation)
    (h : f.eligible area opts = true) (hr : f.route ≠ .subsidiaryOfSE) :
    ∃ p ∈ f.participants, ∃ s ∈ area, s ≠ p.lawState ∧
      ((∃ q ∈ f.participants, q.lawState = s) ∨ ∃ e ∈ p.establishments, e.state = s) := by
  simp only [Formation.eligible, Bool.and_eq_true] at h
  obtain ⟨⟨_, hall⟩, hcb⟩ := h
  have seatedOf : ∀ q ∈ f.participants, q.lawState ∈ area := by
    intro q hq
    have hq' := List.all_eq_true.mp hall q hq
    simp only [Participant.seated, Bool.and_eq_true, decide_eq_true_eq] at hq'
    exact hq'.2.1
  have viaB : ∀ p ∈ f.participants, ∀ b, p.foreignPresence area f.asOf b = true →
      ∃ p ∈ f.participants, ∃ s ∈ area, s ≠ p.lawState ∧
        ((∃ q ∈ f.participants, q.lawState = s) ∨ ∃ e ∈ p.establishments, e.state = s) := by
    intro p hp b hb
    obtain ⟨e, he, hs, hne⟩ := foreignPresence_spec hb
    exact ⟨p, hp, e.state, hs, hne, Or.inr ⟨e, he, rfl⟩⟩
  have viaTwo : eachOfTwo area f.asOf f.participants = true →
      ∃ p ∈ f.participants, ∃ s ∈ area, s ≠ p.lawState ∧
        ((∃ q ∈ f.participants, q.lawState = s) ∨ ∃ e ∈ p.establishments, e.state = s) := by
    intro h2
    simp only [eachOfTwo, decide_eq_true_eq] at h2
    obtain ⟨x, hx⟩ := exists_mem_of_two_le h2
    rw [List.mem_filter, Bool.or_eq_true] at hx
    obtain ⟨hxp, hab⟩ := hx
    rcases hab with ha | hb
    · simp only [Participant.limbA, List.any_eq_true, bne_iff_ne] at ha
      obtain ⟨q, hq, hne⟩ := ha
      exact ⟨x, hxp, q.lawState, seatedOf q hq, hne, Or.inl ⟨q, hq, rfl⟩⟩
    · exact viaB x hxp true hb
  unfold Formation.crossBorderOk at hcb
  cases hroute : f.route with
  | merger =>
    rw [hroute] at hcb
    simp only [differentLaws, List.any_eq_true, bne_iff_ne] at hcb
    obtain ⟨p, hp, q, hq, hne⟩ := hcb
    exact ⟨p, hp, q.lawState, seatedOf q hq, fun e => hne e.symm, Or.inl ⟨q, hq, rfl⟩⟩
  | holding => rw [hroute] at hcb; exact viaTwo hcb
  | subsidiary => rw [hroute] at hcb; exact viaTwo hcb
  | conversion =>
    rw [hroute] at hcb
    simp only [List.any_eq_true] at hcb
    obtain ⟨p, hp, hb⟩ := hcb
    exact viaB p hp false hb
  | subsidiaryOfSE => exact absurd hroute hr

/-- Art. 2(2)(a) and (3)(a): two participants governed by the laws of different Member States
    always meet the "each of at least two" test, whatever their subsidiaries. -/
theorem eachOfTwo_of_differentLaws (area : List String) (asOf : Date) (ps : List Participant)
    (h : differentLaws ps = true) : eachOfTwo area asOf ps = true := by
  simp only [differentLaws, List.any_eq_true, bne_iff_ne] at h
  obtain ⟨p, hp, q, hq, hne⟩ := h
  simp only [eachOfTwo, decide_eq_true_eq]
  have hpq : p ≠ q := fun e => hne (congrArg Participant.lawState e)
  apply two_le_length_of_ne (a := p) (b := q) _ _ hpq
  · rw [List.mem_filter, Bool.or_eq_true]
    refine ⟨hp, Or.inl ?_⟩
    simp only [Participant.limbA, List.any_eq_true, bne_iff_ne]
    exact ⟨q, hq, fun e => hne e.symm⟩
  · rw [List.mem_filter, Bool.or_eq_true]
    refine ⟨hq, Or.inl ?_⟩
    simp only [Participant.limbA, List.any_eq_true, bne_iff_ne]
    exact ⟨p, hp, hne⟩

/-- Art. 2(1): adding merging companies never removes the cross-border element. -/
theorem differentLaws_append (ps qs : List Participant) (h : differentLaws ps = true) :
    differentLaws (ps ++ qs) = true := by
  simp only [differentLaws, List.any_eq_true, bne_iff_ne] at h ⊢
  obtain ⟨p, hp, q, hq, hne⟩ := h
  exact ⟨p, List.mem_append_left _ hp, q, List.mem_append_left _ hq, hne⟩

/-- Art. 2(1): companies all governed by the law of one Member State cannot merge into an SE. -/
theorem merger_sameState (ps : List Participant) (s : String)
    (h : ∀ p ∈ ps, p.lawState = s) : differentLaws ps = false := by
  rw [Bool.eq_false_iff]
  intro hc
  simp only [differentLaws, List.any_eq_true, bne_iff_ne] at hc
  obtain ⟨p, hp, q, hq, hne⟩ := hc
  exact hne ((h p hp).trans (h q hq).symm)

/-- Art. 2: a two-year holding stays a two-year holding at any later reference date. -/
theorem twoYears_mono {since a b : Date} (hab : a ≤ b) (h : twoYears since a = true) :
    twoYears since b = true := by
  have hab' : a.toDays ≤ b.toDays := hab
  simp only [twoYears, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 2(2)(b), (3)(b) and (4): a qualifying foreign presence persists at later dates. -/
theorem foreignPresence_mono {area : List String} {a b : Date} {br : Bool} {p : Participant}
    (hab : a ≤ b) (h : p.foreignPresence area a br = true) :
    p.foreignPresence area b br = true := by
  simp only [Participant.foreignPresence, List.any_eq_true] at h ⊢
  obtain ⟨e, he, hq⟩ := h
  refine ⟨e, he, ?_⟩
  simp only [Establishment.qualifies, Bool.and_eq_true] at hq ⊢
  exact ⟨hq.1, twoYears_mono hab hq.2⟩

/-- Art. 2(4): branches never qualify a public limited-liability company for conversion. -/
theorem branches_do_not_convert (area : List String) (asOf : Date) (p : Participant)
    (h : ∀ e ∈ p.establishments, e.kind = .branch) :
    p.foreignPresence area asOf false = false := by
  rw [Bool.eq_false_iff]
  intro hc
  simp only [Participant.foreignPresence, List.any_eq_true] at hc
  obtain ⟨e, he, hq⟩ := hc
  simp [Establishment.qualifies, h e he, EstablishmentKind.isSubsidiary] at hq

/-- Art. 3(2): unlike the Art. 2 routes, an SE's own subsidiary SE needs no second State. -/
theorem seSubsidiary_singleState :
    (Formation.eligible ["DE", "FR"] {}
      ⟨.subsidiaryOfSE, [⟨"Parent SE", .se, "DE", "DE", "DE", [], false⟩], ⟨2026, 1, 1⟩⟩) =
      true := by decide

/-- Art. 3(2): rules requiring more than one shareholder do not apply to a subsidiary SE. -/
def minimumShareholders (subsidiarySE : Bool) (nationalMinimum : Nat) : Nat :=
  if subsidiarySE then 1 else nationalMinimum

/-! ## Registered office and head office (Arts. 7 and 64) -/

/-- Art. 7: a registered or head office: State and place. -/
structure Seat where
  /-- Member State. -/
  state : String
  /-- Place (municipality). -/
  place : String
  deriving DecidableEq, Repr

/-- Art. 7: the registered office is in the Union, in the same Member State as the head office;
    a Member State may also require the same place (`samePlaceStates`). -/
def seatsOk (area samePlaceStates : List String) (registered head : Seat) : Bool :=
  decide (registered.state ∈ area) && registered.state == head.state &&
    (!decide (registered.state ∈ samePlaceStates) || registered.place == head.place)

/-- Art. 7: compliance implies that both offices are in the same Member State. -/
theorem seatsOk_sameState {area sp : List String} {r h : Seat}
    (ok : seatsOk area sp r h = true) : r.state = h.state := by
  simp only [seatsOk, Bool.and_eq_true, beq_iff_eq] at ok
  exact ok.1.2

/-- Art. 64: the stage of the procedure for an SE in breach of Art. 7. -/
inductive Art64Stage where
  /-- Art. 7 is complied with. -/
  | compliant
  /-- Art. 64(3): a judicial remedy against the finding is pending, with suspensory effect. -/
  | suspended
  /-- Art. 64(1): the SE must regularise (move the head office back, or transfer the
      registered office under Art. 8) within the period set. -/
  | regularise
  /-- Art. 64(2): the SE failed to regularise and is liquidated. -/
  | liquidate
  deriving DecidableEq, Repr

/-- Art. 64(1) to (3): the stage reached. -/
def art64Stage (art7Ok remedyPending periodExpired : Bool) : Art64Stage :=
  if art7Ok then .compliant
  else if remedyPending then .suspended
  else if periodExpired then .liquidate
  else .regularise

/-- Art. 64(2) and (3): liquidation requires a breach of Art. 7, no pending remedy and the
    expiry of the period to regularise. -/
theorem liquidate_iff (a r p : Bool) :
    art64Stage a r p = .liquidate ↔ a = false ∧ r = false ∧ p = true := by
  cases a <;> cases r <;> cases p <;> decide

/-! ## The general meeting (Arts. 54 to 60) -/

/-- Arts. 57 and 58: votes at a general meeting. -/
structure Vote where
  /-- Votes in favour. -/
  inFavour : Nat
  /-- Votes against. -/
  against : Nat
  /-- Abstentions and shares not voting. -/
  abstentions : Nat := 0
  /-- Blank or spoilt ballot papers. -/
  blank : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 58: votes cast exclude abstentions and blank or spoilt ballots. -/
def Vote.cast (v : Vote) : Nat := v.inFavour + v.against

/-- Art. 57: a majority of the votes validly cast. -/
def ordinaryAdopted (v : Vote) : Bool := decide (v.cast < 2 * v.inFavour)

/-- Art. 57: a majority of votes cast means more votes in favour than against. -/
theorem ordinaryAdopted_iff (v : Vote) : ordinaryAdopted v = true ↔ v.against < v.inFavour := by
  simp only [ordinaryAdopted, decide_eq_true_eq]
  unfold Vote.cast
  constructor <;> intro h <;> omega

/-- Art. 59(1) and (2): amendment of the statutes needs at least two thirds of the votes cast;
    where the State of the registered office applies Art. 59(2) and at least half of the
    subscribed capital is represented, a simple majority suffices. -/
def amendmentAdopted (simpleMajorityOption : Bool) (capitalRepresentedBps : Nat) (v : Vote) :
    Bool :=
  if simpleMajorityOption && decide (5000 ≤ capitalRepresentedBps) then ordinaryAdopted v
  else decide (0 < v.inFavour) && decide (2 * v.cast ≤ 3 * v.inFavour)

/-- Art. 58: abstentions and blank ballots never change the outcome. -/
theorem amendment_abstentions (o : Bool) (r : Nat) (v : Vote) (k m : Nat) :
    amendmentAdopted o r { v with abstentions := k, blank := m } = amendmentAdopted o r v := rfl

/-- Arts. 57 and 59: an amendment adopted is also adopted by a simple majority. -/
theorem ordinary_of_amendment (o : Bool) (r : Nat) (v : Vote)
    (h : amendmentAdopted o r v = true) : ordinaryAdopted v = true := by
  unfold amendmentAdopted at h
  split at h
  · exact h
  · simp only [ordinaryAdopted, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    unfold Vote.cast at h ⊢
    omega

/-- Art. 59(1): two thirds of the votes cast always suffice. -/
theorem amendment_of_twoThirds (o : Bool) (r : Nat) (v : Vote) (h0 : 0 < v.inFavour)
    (h : 2 * v.cast ≤ 3 * v.inFavour) : amendmentAdopted o r v = true := by
  unfold amendmentAdopted
  split
  · simp only [ordinaryAdopted, decide_eq_true_eq]
    unfold Vote.cast at h ⊢
    omega
  · simp only [Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨h0, h⟩

/-- Art. 59(1): a 60 % majority adopts an ordinary resolution but not an amendment. -/
theorem sixty_percent_not_enough :
    ordinaryAdopted ⟨60, 40, 0, 0⟩ = true ∧ amendmentAdopted false 10000 ⟨60, 40, 0, 0⟩ = false :=
  by decide

/-- Art. 60: a decision affecting class rights also needs the same majority in a separate vote
    of each class whose rights are affected. -/
def withClassVotes (rule : Vote → Bool) (general : Vote) (affectedClasses : List Vote) : Bool :=
  rule general && affectedClasses.all rule

/-- Art. 60: one affected class voting against blocks the decision. -/
theorem class_veto (rule : Vote → Bool) (g c : Vote) (cs : List Vote) (hc : c ∈ cs)
    (h : rule c = false) : withClassVotes rule g cs = false := by
  rw [Bool.eq_false_iff]
  intro hw
  simp only [withClassVotes, Bool.and_eq_true, List.all_eq_true] at hw
  rw [hw.2 c hc] at h
  exact Bool.noConfusion h

/-- Art. 54(1): the annual general meeting is held within six months of the end of the
    financial year. -/
def annualMeetingInTime (financialYearEnd meeting : Date) : Bool :=
  decide (financialYearEnd.toDays < meeting.toDays) &&
    decide (meeting.toDays ≤ (financialYearEnd.addMonths 6).toDays)

/-- Art. 54(1) second sentence: the first general meeting may be held within 18 months of
    incorporation where the Member State so provides. -/
def firstMeetingInTime (option : Bool) (incorporation financialYearEnd meeting : Date) : Bool :=
  annualMeetingInTime financialYearEnd meeting ||
    (option && decide (meeting.toDays ≤ (incorporation.addMonths 18).toDays))

/-- Arts. 55(1) and 56: the statutory proportion for requesting a meeting or agenda items is 10 %
    of the subscribed capital; statutes or national law may only lower it. -/
def requestThresholdValid (thresholdBps : Nat) : Bool := decide (thresholdBps ≤ 1000)

/-- Arts. 55(1) and 56: shareholders holding the threshold may request a meeting or items. -/
def mayRequest (thresholdBps heldBps : Nat) : Bool := decide (thresholdBps ≤ heldBps)

/-- Arts. 55(1) and 56: holders of 10 % may always request, whatever valid threshold applies. -/
theorem ten_percent_may_request (t held : Nat) (ht : requestThresholdValid t = true)
    (h : 1000 ≤ held) : mayRequest t held = true := by
  simp only [requestThresholdValid, mayRequest, decide_eq_true_eq] at ht ⊢
  omega

/-- Art. 55(3): if no meeting is held within two months of the request, the competent authority
    may order it or authorise the shareholders to convene it. -/
def authorityMayIntervene (request asOf : Date) (meetingHeld : Bool) : Bool :=
  !meetingHeld && decide ((request.addMonths 2).toDays < asOf.toDays)

/-! ## Transfer of the registered office (Arts. 8 and 37(3)) -/

/-- Art. 8(2)(a) to (e): the particulars of the transfer proposal. -/
inductive TransferParticular where
  /-- (a) the proposed registered office. -/
  | newOffice
  /-- (b) the proposed statutes, with any new name. -/
  | statutes
  /-- (c) implications for employee involvement. -/
  | employeeInvolvement
  /-- (d) the proposed timetable. -/
  | timetable
  /-- (e) rights for the protection of shareholders and creditors. -/
  | protectionRights
  deriving DecidableEq, Repr

/-- Art. 8(2): all particulars the proposal must cover. -/
def transferParticulars : List TransferParticular :=
  [.newOffice, .statutes, .employeeInvolvement, .timetable, .protectionRights]

/-- Art. 8(2): a proposal is complete when it covers every particular. -/
def proposalComplete (covered : List TransferParticular) : Bool :=
  transferParticulars.all fun x => decide (x ∈ covered)

/-- Arts. 8(14) and 59(2): national options of the State of the registered office. -/
structure TransferOptions where
  /-- Art. 8(14): States whose authorities may oppose a transfer on public-interest grounds. -/
  oppositionStates : List String := []
  /-- Art. 59(2): States allowing a simple majority if half the capital is represented. -/
  simpleMajorityStates : List String := []
  deriving Repr

/-- Art. 8: a proposed transfer of the registered office. -/
structure Transfer where
  /-- Current State of the registered office. -/
  origin : String
  /-- Proposed State. -/
  destination : String
  /-- Art. 8(2): publication of the proposal under Art. 13. -/
  proposalPublished : Date
  /-- Art. 8(4): date from which the proposal and report are open to inspection. -/
  documentsAvailable : Date
  /-- Art. 8(6): the general meeting deciding the transfer. -/
  meeting : Date
  /-- Art. 8(6) and 59: the vote. -/
  vote : Vote
  /-- Art. 59(2): subscribed capital represented, in basis points. -/
  capitalRepresentedBps : Nat
  /-- Art. 8(15): winding-up, liquidation, insolvency, suspension of payments or similar
      proceedings brought against the SE. -/
  insolvencyProceedings : Bool := false
  /-- Art. 37(3): the transfer would coincide with the SE's formation by conversion. -/
  duringConversion : Bool := false
  /-- Art. 8(14): date of an opposition by a competent authority, if any. -/
  opposition : Option Date := none
  deriving Repr

/-- Arts. 8(1), 8(15) and 37(3): the transfer may be proposed at all. -/
def Transfer.permitted (area : List String) (t : Transfer) : Bool :=
  decide (t.destination ∈ area) && t.destination != t.origin && !t.insolvencyProceedings &&
    !t.duringConversion

/-- Art. 8(4) and (6): documents open at least one month before the meeting, and no decision for
    two months after publication of the proposal (the EEIG Art. 14(1) period, reused). -/
def Transfer.timingOk (hol : List Date) (t : Transfer) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 t.documentsAvailable t.meeting &&
    decide (EEIG.earliestTransferDecision hol t.proposalPublished ≤ t.meeting.toDays)

/-- Art. 8(6) second sentence and Art. 59: the decision is taken as for an amendment of the
    statutes. -/
def Transfer.voteOk (opts : TransferOptions) (t : Transfer) : Bool :=
  amendmentAdopted (decide (t.origin ∈ opts.simpleMajorityStates)) t.capitalRepresentedBps t.vote

/-- Art. 8: the transfer decision is valid. -/
def Transfer.decisionValid (hol : List Date) (area : List String) (opts : TransferOptions)
    (t : Transfer) : Bool :=
  t.permitted area && t.timingOk hol && t.voteOk opts

/-- Art. 8(14): an authority of the State of origin opposed the transfer within the two-month
    period, where that State provides for it. -/
def Transfer.opposed (hol : List Date) (opts : TransferOptions) (t : Transfer) : Bool :=
  decide (t.origin ∈ opts.oppositionStates) &&
    match t.opposition with
    | none => false
    | some d => decide (d.toDays ≤ EEIG.transferWaitingEnd hol t.proposalPublished)

/-- Art. 8(7) and (8): the certificate may be issued once the decision is valid, creditors are
    adequately protected, and no timely opposition stands (Art. 8(14)). -/
def Transfer.certificate (hol : List Date) (area : List String) (opts : TransferOptions)
    (t : Transfer) (creditorsProtected : Bool) : Bool :=
  t.decisionValid hol area opts && creditorsProtected && !t.opposed hol opts

/-- Art. 8(9): the new registration needs the certificate and the destination formalities. -/
def mayRegisterNewOffice (certificate destinationFormalities : Bool) : Bool :=
  certificate && destinationFormalities

/-- Art. 8(15): no transfer while winding-up or insolvency proceedings are brought. -/
theorem transfer_barred_insolvency (hol : List Date) (area : List String)
    (opts : TransferOptions) (t : Transfer) (h : t.insolvencyProceedings = true) :
    t.decisionValid hol area opts = false := by
  simp [Transfer.decisionValid, Transfer.permitted, h]

/-- Art. 37(3): no transfer at the same time as a conversion. -/
theorem transfer_barred_conversion (hol : List Date) (area : List String)
    (opts : TransferOptions) (t : Transfer) (h : t.duringConversion = true) :
    t.decisionValid hol area opts = false := by
  simp [Transfer.decisionValid, Transfer.permitted, h]

/-- Art. 8(6): no valid decision within two calendar months of publication of the proposal. -/
theorem decision_after_two_months (hol : List Date) (area : List String)
    (opts : TransferOptions) (t : Transfer) (h : t.decisionValid hol area opts = true) :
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

/-- Art. 8(4): the documents are open at least one month before a valid decision. -/
theorem documents_month_before (hol : List Date) (area : List String)
    (opts : TransferOptions) (t : Transfer) (h : t.decisionValid hol area opts = true) :
    (t.documentsAvailable.addMonths 1).toDays ≤ t.meeting.toDays := by
  simp only [Transfer.decisionValid, Transfer.timingOk, CompanyLaw.atLeastMonthsBefore,
    Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2.1

/-- Art. 8(14): a timely opposition prevents the certificate, hence the transfer. -/
theorem opposition_blocks (hol : List Date) (area : List String) (opts : TransferOptions)
    (t : Transfer) (c : Bool) (h : t.opposed hol opts = true) :
    t.certificate hol area opts c = false := by
  simp [Transfer.certificate, h]

/-- Art. 8(7): without adequate creditor protection no certificate is issued. -/
theorem creditors_first (hol : List Date) (area : List String) (opts : TransferOptions)
    (t : Transfer) : t.certificate hol area opts false = false := by
  simp [Transfer.certificate]

/-- Art. 8(10) and (11): the new registration takes effect first; the old one is deleted only on
    receipt of the notification from the new registry. -/
def oldRegistrationMayBeDeleted (newRegistered notificationReceived : Bool) : Bool :=
  newRegistered && notificationReceived

/-- Art. 8(13): third parties may rely on the old registered office until the deletion is
    publicised, unless the SE proves they knew of the new office. -/
def mayRelyOnOldOffice (deletionPublicised thirdPartyAware : Bool) : Bool :=
  !deletionPublicised && !thirdPartyAware

/-- Art. 8(13) first sentence: the new office may be relied on once the new registration is
    published. -/
def mayRelyOnNewOffice (newRegistrationPublished : Bool) : Bool := newRegistrationPublished

/-- Art. 8(16): for a cause of action arising before the transfer took effect (Art. 8(10)), the
    SE is considered as having its registered office in the State of origin. -/
def officeForCause (origin destination : String) (transferEffective causeArose : Date) :
    String :=
  if causeArose.toDays < transferEffective.toDays then origin else destination

/-! ## Name, registration and publication (Arts. 11, 12, 14 and 16) -/

/-- Helper for Art. 11: the words of a name. -/
def nameWords (name : String) : List String := name.splitOn " "

/-- Art. 11(1): the abbreviation SE precedes or follows the name. -/
def hasSEAbbreviation (name : String) : Bool :=
  (nameWords name).head? == some "SE" || (nameWords name).getLast? == some "SE"

/-- Art. 11(2): the name includes the abbreviation SE. -/
def mentionsSE (name : String) : Bool := (nameWords name).contains "SE"

/-- Art. 11: an SE's name bears the abbreviation; another entity may include it only if
    registered before the entry into force of the Regulation (Art. 11(3)). -/
def nameLawful (isSE : Bool) (registeredOn : Date) (name : String) : Bool :=
  if isSE then hasSEAbbreviation name
  else !mentionsSE name || decide (registeredOn.toDays < entryIntoForce.toDays)

/-- Art. 12(2): the outcome of the employee involvement procedure under Directive 2001/86/EC. -/
inductive Involvement where
  /-- An agreement under Art. 4 of the Directive. -/
  | agreement
  /-- A decision of the special negotiating body under Art. 3(6) of the Directive. -/
  | snbDecision
  /-- The negotiation period of Art. 5 of the Directive expired without agreement. -/
  | periodExpired
  /-- None of these yet. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 12(2) and (3): registration is possible after an agreement, a decision of the special
    negotiating body or the expiry of the negotiation period; in a State using Art. 7(3) of the
    Directive, only after an agreement including participation, or if no participating company
    was governed by participation rules. -/
def mayRegister (art7_3State : Bool) (inv : Involvement) (agreementCoversParticipation
    anyParticipationRules : Bool) : Bool :=
  inv != .pending &&
    (!art7_3State || (inv == .agreement && agreementCoversParticipation) ||
      !anyParticipationRules)

/-- Art. 12(2): no registration while the involvement procedure is pending. -/
theorem pending_blocks (s : Bool) (a b : Bool) : mayRegister s .pending a b = false := by
  simp [mayRegister]

/-- C-706/22: facts about employee involvement at the formation of an SE. -/
structure EmployeeFacts where
  /-- The route of formation. -/
  route : Route
  /-- Some participating company employed employees. -/
  participantsEmployEmployees : Bool
  /-- Some participating company had subsidiaries employing employees. -/
  subsidiariesEmployEmployees : Bool
  /-- Negotiations were conducted before registration. -/
  negotiatedBeforeRegistration : Bool
  deriving Repr

/-- Art. 12(2) as interpreted in C-706/22: for a holding SE formed by participating companies
    without employees and without subsidiaries employing employees, registered without
    negotiations, no negotiations need to be opened later, even after it acquires control of
    subsidiaries employing employees (`some false`). Other situations are not decided here
    (`none`). -/
def subsequentNegotiationsRequired (f : EmployeeFacts) : Option Bool :=
  if f.route = .holding && !f.participantsEmployEmployees && !f.subsidiariesEmployEmployees &&
      !f.negotiatedBeforeRegistration then some false
  else none

/-- Art. 14(3): the particulars go to the Publications Office within one month of the
    publication under Art. 13 (Reg. 1182/71). -/
def opoceDeadline (hol : List Date) (nationalPublication : Date) : Nat :=
  periodEnd hol nationalPublication (.months 1)

/-- Art. 16(2): persons who acted in the SE's name before registration are jointly and severally
    liable without limit if the SE does not assume the obligations, absent agreement. -/
def promotersLiable (assumedBySE agreementOtherwise : Bool) : Bool :=
  !assumedBySE && !agreementOtherwise

/-- Art. 16(1): legal personality from the date of registration. -/
def hasLegalPersonality (registration asOf : Date) : Bool :=
  decide (registration.toDays ≤ asOf.toDays)

/-! ## Formation by merger (Arts. 17 to 31) -/

/-- Art. 17(2): the two merger procedures. -/
inductive MergerProcedure where
  /-- (a) merger by acquisition: the acquiring company becomes the SE. -/
  | acquisition
  /-- (b) merger by formation of a new company: the SE is the new company. -/
  | newCompany
  deriving DecidableEq, Repr

/-- Art. 29(1)(c) and (2)(c): whether a merging company ceases to exist. -/
def ceasesToExist (proc : MergerProcedure) (isAcquiring : Bool) : Bool :=
  match proc with
  | .acquisition => !isAcquiring
  | .newCompany => true

/-- Art. 29(1)(d): in a merger by acquisition the acquiring company survives as the SE. -/
theorem acquiring_survives : ceasesToExist .acquisition true = false := rfl

/-- Art. 20(1)(a) to (i): the particulars of the draft terms of merger. -/
inductive DraftParticular where
  /-- (a) names and registered offices. -/
  | names
  /-- (b) share-exchange ratio and compensation. -/
  | exchangeRatio
  /-- (c) terms for the allotment of shares. -/
  | allotment
  /-- (d) date of entitlement to profits. -/
  | profitDate
  /-- (e) accounting date. -/
  | accountingDate
  /-- (f) rights of holders of special shares and other securities. -/
  | specialRights
  /-- (g) special advantages to experts and organ members. -/
  | advantages
  /-- (h) the statutes of the SE. -/
  | statutes
  /-- (i) procedures for employee involvement. -/
  | employeeInvolvement
  deriving DecidableEq, Repr

/-- Art. 31: the regime applicable to a merger by acquisition according to the holding of the
    acquiring company in the other company, in basis points of the voting securities. -/
inductive MergerRegime where
  /-- The general rules. -/
  | standard
  /-- Art. 31(2): 90 % or more but not all: reports and documents only as national law
      requires. -/
  | ninetyPercent
  /-- Art. 31(1): all the voting securities: no Art. 20(1)(b) to (d), 22 or 29(1)(b). -/
  | whollyOwned
  deriving DecidableEq, Repr

/-- Art. 31: the regime for a merger by acquisition. -/
def mergerRegime (proc : MergerProcedure) (heldBps : Nat) : MergerRegime :=
  match proc with
  | .newCompany => .standard
  | .acquisition =>
    if 10000 ≤ heldBps then .whollyOwned else if 9000 ≤ heldBps then .ninetyPercent
    else .standard

/-- Art. 20(1) and Art. 31(1): particulars required in the draft terms of merger. -/
def mergerParticulars (r : MergerRegime) : List DraftParticular :=
  match r with
  | .whollyOwned => [.names, .accountingDate, .specialRights, .advantages, .statutes,
      .employeeInvolvement]
  | _ => [.names, .exchangeRatio, .allotment, .profitDate, .accountingDate, .specialRights,
      .advantages, .statutes, .employeeInvolvement]

/-- Arts. 22 and 31(1): an expert report on the draft terms is required unless wholly owned. -/
def expertReportRequired (r : MergerRegime) (nationalLawRequires : Bool) : Bool :=
  match r with
  | .whollyOwned => false
  | .ninetyPercent => nationalLawRequires
  | .standard => true

/-- Art. 26(2): each merging company submits its Art. 25(2) certificate within six months of its
    issue. -/
def certificateInTime (hol : List Date) (issued submitted : Date) : Bool :=
  decide (submitted.toDays ≤ periodEnd hol issued (.months 6))

/-- Art. 27(2): the SE may be registered only once the Art. 25 and 26 formalities are done;
    the merger then takes effect on registration (Art. 27(1)). -/
def mergerMayRegister (certificates : List Bool) (art26Scrutiny : Bool) (inv : Involvement) :
    Bool :=
  certificates.all id && art26Scrutiny && inv != .pending

/-- Art. 30: a merger may not be declared null and void once the SE is registered. -/
def mayBeDeclaredNull (registered : Bool) : Bool := !registered

/-! ## Holding SE (Arts. 32 and 33) -/

/-- Art. 32(2): the minimum proportion fixed in the draft terms must confer more than 50 % of
    the permanent voting rights. -/
def minimumProportionValid (bps : Nat) : Bool := decide (5000 < bps) && decide (bps ≤ 10000)

/-- Art. 32(2): particulars of the draft terms of a holding SE (Art. 20(1)(a), (b), (c), (f),
    (g), (h) and (i)). -/
def holdingParticulars : List DraftParticular :=
  [.names, .exchangeRatio, .allotment, .specialRights, .advantages, .statutes,
    .employeeInvolvement]

/-- Art. 32(2): the holding draft terms omit the profit and accounting dates of a merger. -/
theorem holding_omits_dates :
    DraftParticular.profitDate ∉ holdingParticulars ∧
      DraftParticular.accountingDate ∉ holdingParticulars := by decide

/-- Art. 32(3): publicity at least one month before the general meeting. -/
def draftPublishedInTime (published meeting : Date) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 published meeting

/-- Art. 33(1): end of the three-month period for shareholders to declare their intention,
    running from the final determination of the terms. -/
def contributionPeriodEnd (hol : List Date) (termsFinal : Date) : Nat :=
  periodEnd hol termsFinal (.months 3)

/-- Art. 33(3) second subparagraph: the further month for shareholders who have not declared,
    running from the publication that the conditions are fulfilled. -/
def furtherMonthEnd (hol : List Date) (fulfilmentPublished : Date) : Nat :=
  periodEnd hol fulfilmentPublished (.months 1)

/-- Art. 33(2): the shares contributed in one promoting company reach the minimum proportion
    (`contributed` and `total` in permanent voting rights). -/
def reachesMinimum (minBps contributed total : Nat) : Bool :=
  decide (minBps * total ≤ 10000 * contributed)

/-- Art. 33(2): the holding SE is formed only if the minimum is reached in each promoting
    company within the period, with all other conditions fulfilled. -/
def holdingFormed (minBps : Nat) (promoters : List (Nat × Nat)) (inTime otherConditions : Bool) :
    Bool :=
  minimumProportionValid minBps && promoters.all (fun c => reachesMinimum minBps c.1 c.2) &&
    inTime && otherConditions

/-- Arts. 32(2) and 33(2): a holding SE controls a majority of the permanent voting rights of
    each promoting company. -/
theorem holding_majority (minBps c t : Nat) (hv : minimumProportionValid minBps = true)
    (h : reachesMinimum minBps c t = true) (ht : 0 < t) : t < 2 * c := by
  simp only [minimumProportionValid, reachesMinimum, Bool.and_eq_true, decide_eq_true_eq]
    at hv h
  have hm : 5001 * t ≤ minBps * t := Nat.mul_le_mul_right t hv.1
  generalize minBps * t = m at hm h
  omega

/-! ## Conversion into an SE and back (Arts. 37 and 66) -/

/-- Art. 37(5) to (8): the conversion decision: draft terms published at least one month
    before the meeting, net assets at least equal to capital plus undistributable reserves, and
    the approval of the employee participation organ where the Member State so requires. -/
def conversionOk (draftPublished meeting : Date) (netAssets capital reserves : Nat)
    (employeeOrganApproval : Bool) : Bool :=
  CompanyLaw.atLeastMonthsBefore 1 draftPublished meeting &&
    decide (capital + reserves ≤ netAssets) && employeeOrganApproval

/-- Art. 66(1): no decision to convert an SE into a public limited-liability company before two
    years from registration or before the first two sets of annual accounts are approved. -/
def reconversionAllowed (registration decision : Date) (approvedAccounts : Nat) : Bool :=
  decide ((registration.addMonths 24).toDays ≤ decision.toDays) && decide (2 ≤ approvedAccounts)

/-- Art. 66(4) and (5): draft terms published one month before the meeting, and assets at least
    equal to capital. -/
def reconversionOk (registration draftPublished meeting : Date) (approvedAccounts assets
    capital : Nat) : Bool :=
  reconversionAllowed registration meeting approvedAccounts &&
    CompanyLaw.atLeastMonthsBefore 1 draftPublished meeting && decide (capital ≤ assets)

/-- Art. 66(1): both conditions are needed: two years without two approved accounts do not
    suffice. -/
theorem reconversion_needs_accounts (r d : Date) (n : Nat) (h : n < 2) :
    reconversionAllowed r d n = false := by
  simp only [reconversionAllowed, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr (by omega)

/-! ## Structure of the SE (Arts. 38 to 50) -/

/-- Art. 38(b): the board system chosen in the statutes. -/
inductive BoardSystem where
  /-- Supervisory organ and management organ. -/
  | twoTier
  /-- Administrative organ. -/
  | oneTier
  deriving DecidableEq, Repr

/-- Art. 38: the organs of an SE. -/
inductive Organ where
  /-- (a) the general meeting of shareholders. -/
  | generalMeeting
  /-- Art. 39: the management organ (two-tier). -/
  | management
  /-- Art. 40: the supervisory organ (two-tier). -/
  | supervisory
  /-- Art. 43: the administrative organ (one-tier). -/
  | administrative
  deriving DecidableEq, Repr

/-- Art. 38: the organs under each system. -/
def organs : BoardSystem → List Organ
  | .twoTier => [.generalMeeting, .management, .supervisory]
  | .oneTier => [.generalMeeting, .administrative]

/-- Art. 38(b): the systems are exclusive: an administrative organ exists only in the one-tier
    system, a supervisory organ only in the two-tier system. -/
theorem systems_exclusive (s : BoardSystem) :
    (Organ.administrative ∈ organs s ↔ s = .oneTier) ∧
      (Organ.supervisory ∈ organs s ↔ s = .twoTier) := by
  cases s <;> decide

/-- Art. 38(a): every SE has a general meeting. -/
theorem generalMeeting_always (s : BoardSystem) : Organ.generalMeeting ∈ organs s := by
  cases s <;> decide

/-- Art. 46(1): the maximum term of office, six years, in months. -/
def maxTermMonths : Nat := 72

/-- Art. 46(1): the statutes fix a term not exceeding six years. -/
def termValid (months : Nat) : Bool := decide (0 < months) && decide (months ≤ maxTermMonths)

/-- Art. 46(1): a term of six years is valid, one of six years and a day (73 months) is not. -/
theorem six_years_limit : termValid 72 = true ∧ termValid 73 = false := by decide

/-- Art. 46(2): members may be reappointed, once or more, subject to limits in the statutes
    (`statutesMaxTerms`, the maximum number of terms). -/
def mayReappoint (statutesMaxTerms : Option Nat) (termsServed : Nat) : Bool :=
  match statutesMaxTerms with
  | none => true
  | some k => decide (termsServed < k)

/-- Art. 46: total time in office after `n` terms of a valid length is at most `6 n` years. -/
theorem total_office_le (months n : Nat) (h : termValid months = true) :
    n * months ≤ n * maxTermMonths := by
  simp only [termValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.mul_le_mul_left n h.2

/-- Arts. 39(2), 40(2) and 43(3): who appoints organ members. -/
inductive Appointer where
  /-- The general meeting. -/
  | generalMeeting
  /-- The supervisory organ (Art. 39(2)). -/
  | supervisoryOrgan
  /-- The statutes (first organ, Arts. 40(2) and 43(3)). -/
  | statutes
  /-- Employees, under participation arrangements (Directive 2001/86/EC). -/
  | employees
  /-- Minority shareholders or other persons under national law (Art. 47(4)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 39(2): management members are appointed by the supervisory organ, or by the general
    meeting where the Member State requires or permits the statutes so to provide. -/
def managementAppointer (generalMeetingRule : Bool) : Appointer :=
  if generalMeetingRule then .generalMeeting else .supervisoryOrgan

/-- Arts. 42 and 45: an organ member and who appointed him or her. -/
structure Member where
  /-- Name. -/
  name : String
  /-- Appointing body. -/
  appointedBy : Appointer
  deriving DecidableEq, Repr

/-- Arts. 42 and 45: if (at least) half of the members are appointed by employees, only a
    member appointed by the general meeting may be chairman. -/
def chairEligible (members : List Member) (c : Member) : Bool :=
  decide (c ∈ members) &&
    (decide (2 * (members.filter (·.appointedBy == .employees)).length < members.length) ||
      c.appointedBy == .generalMeeting)

/-- Art. 39(3): nobody sits on both two-tier organs, except a supervisory member nominated to
    fill a vacancy in the management organ, whose supervisory functions are then suspended. -/
def incompatibilityOk (management supervisory suspendedNominees : List String) : Bool :=
  management.all fun m => !decide (m ∈ supervisory) || decide (m ∈ suspendedNominees)

/-- Art. 43(2): the administrative organ has the number of members set by the statutes, within
    national limits, and at least three where employee participation is regulated. -/
def administrativeSizeOk (members : Nat) (participation : Bool) (nationalMin nationalMax :
    Option Nat) : Bool :=
  decide (1 ≤ members) && (!participation || decide (3 ≤ members)) &&
    decide (nationalMin.getD 0 ≤ members) && decide (members ≤ nationalMax.getD members)

/-- Arts. 41(1) and 44(1): consecutive reports (two-tier) or meetings (one-tier) are at most
    three months apart. -/
def everyThreeMonths : List Date → Bool
  | a :: b :: t => decide (b.toDays ≤ (a.addMonths 3).toDays) && everyThreeMonths (b :: t)
  | _ => true

/-- Art. 47(2): disqualification under the law of the registered office, or by a judicial or
    administrative decision of a Member State, bars membership of an SE organ. -/
def mayServe (disqualifiedAtSeat disqualifiedByDecision : Bool) : Bool :=
  !disqualifiedAtSeat && !disqualifiedByDecision

/-- Art. 50(2): the chairman has a casting vote unless the statutes exclude it, which they may
    not where half of the supervisory organ consists of employees' representatives. -/
def castingVote (statutesExclude halfEmployeeSupervisory : Bool) : Bool :=
  !statutesExclude || halfEmployeeSupervisory

/-- Art. 50(1) and (2): quorum of half the members present or represented, majority of those
    present or represented, the chairman's casting vote in a tie. -/
def organAdopted (casting chairInFavour : Bool) (members present inFavour : Nat) : Bool :=
  decide (members ≤ 2 * present) &&
    (decide (present < 2 * inFavour) ||
      (casting && chairInFavour && decide (2 * inFavour = present)))

/-- Art. 50(1)(a): no decision without a quorum. -/
theorem organ_needs_quorum (c ch : Bool) (m p k : Nat) (h : 2 * p < m) :
    organAdopted c ch m p k = false := by
  simp only [organAdopted, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inl (by omega)

/-- Art. 50(1)(b) and (2): more votes in favour never turn adoption into rejection. -/
theorem organAdopted_mono (c ch : Bool) (m p : Nat) {k k' : Nat} (hk : k ≤ k')
    (h : organAdopted c ch m p k = true) : organAdopted c ch m p k' = true := by
  simp only [organAdopted, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨hq, hm⟩ := h
  refine ⟨hq, ?_⟩
  rcases hm with hm | ⟨hc, hm⟩
  · exact Or.inl (by omega)
  · by_cases he : k = k'
    · subst he
      exact Or.inr ⟨hc, hm⟩
    · exact Or.inl (by omega)

/-- Art. 50(2): in a tie the casting vote decides; without it the proposal fails. -/
theorem tie_casting : organAdopted true true 6 6 3 = true ∧ organAdopted false true 6 6 3 = false :=
  by decide

/-! ## Sources of law (Art. 9(1)) -/

/-- Art. 9(1): the sources governing an SE, in order. -/
inductive Source where
  /-- (a) this Regulation. -/
  | regulation
  /-- (b) the statutes, where expressly authorised by the Regulation. -/
  | authorisedStatutes
  /-- (c)(i) national law adopted specifically for SEs. -/
  | nationalSELaw
  /-- (c)(ii) national law on public limited-liability companies of the registered office. -/
  | nationalPLCLaw
  /-- (c)(iii) the statutes, as for a public limited-liability company. -/
  | statutesAsPLC
  deriving DecidableEq, Repr

/-- Art. 9(1): the order of the sources. -/
def sourceOrder : List Source :=
  [.regulation, .authorisedStatutes, .nationalSELaw, .nationalPLCLaw, .statutesAsPLC]

/-- Art. 9(1): the governing source for a matter is the first one that regulates it. -/
def governingSource (regulates : Source → Bool) : Option Source := sourceOrder.find? regulates

/-- Art. 9(1)(a): where the Regulation regulates a matter, it governs. -/
theorem regulation_prevails (regulates : Source → Bool) (h : regulates .regulation = true) :
    governingSource regulates = some .regulation := by
  simp [governingSource, sourceOrder, h]

end EuLaw.Company.SocietasEuropaea
