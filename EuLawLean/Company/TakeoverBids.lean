import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Company.CompanyLaw

/-!
# Directive 2004/25/EC on takeover bids

Directive 2004/25/EC of the European Parliament and of the Council of 21 April 2004 on takeover
bids, OJ L 142, 30.4.2004, p. 12, ELI <http://data.europa.eu/eli/dir/2004/25/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32004L0025>.

## Version used

Consolidated version 02004L0025-20240109, retrieved from CELLAR on 11 December 2026. It
includes Regulation (EC) No 219/2009 (committee procedure, Arts. 6(4) and 18), Directive
2014/59/EU (BRRD: Art. 4(5) third subparagraph), Regulation (EU) 2021/23 (CCP resolution, same
subparagraph) and Directive (EU) 2023/2864 (ESAP: Art. 16a).

Amendment after that version, checked against its text on CELLAR: Directive (EU) 2025/1 (IRRD),
Art. 88, replaces the third subparagraph of Art. 4(5) to add the resolution tools of Title III
of that Directive; Member States apply it from 30 January 2027 (Art. 100(1) of Directive
2025/1). It is modelled by date (`ResolutionFramework.irrd`).

Case law (operative part read on CELLAR, 62016CJ0206): C-206/16 Marco Tronchetti Provera,
judgment of 20 July 2017. The second subparagraph of Art. 5(4) does not preclude a national law
that lets the supervisory authority adjust the equitable price upwards in the event of
collusion without listing the specific conduct, provided the notion can be deduced in a
sufficiently clear, precise and foreseeable manner from that law. Modelled as the requirement
that an adjustment rest on a clearly determined circumstance (`Adjustment.lawful`).

## Checked figures and rules

* Art. 1: scope, securities admitted to trading on a regulated market in one or more Member
  States; exclusion of open-ended collective investment undertakings (Art. 1(2)) and of central
  banks (Art. 1(3)).
* Art. 2(1)(g): multiple-vote securities carry more than one vote each.
* Art. 3: the six general principles, as Boolean inputs.
* Art. 4(2)(a) to (c): the competent authority (registered office if admitted there; otherwise
  the State of first admission; simultaneous first admission: the company chooses); the
  transitional four-week agreement period after 20 May 2006. Art. 4(2)(e): consideration and
  procedure follow the competent authority, employee information and company law (control
  threshold, defensive measures) follow the registered office. Art. 4(5) third subparagraph:
  no mandatory bid on the application of resolution tools.
* Art. 5: mandatory bid at the national control percentage (Art. 5(1), (3)); exemption after a
  voluntary bid to all holders for all holdings (Art. 5(2)); equitable price, the highest price
  paid over a national reference period of 6 to 12 months (Art. 5(4) first subparagraph), the
  increase for higher purchases during the offer, adjustment by the authority (second and third
  subparagraphs); cash alternative (Art. 5(5)), with the 5 % threshold.
* Art. 6(3): the fourteen items of the offer document.
* Art. 7: acceptance period of 2 to 10 weeks from publication of the offer document, the
  extension with two weeks' notice of closing, the national derogations.
* Art. 9(2) to (4): board neutrality, the period in which the general meeting must authorise
  frustrating action, pre-bid decisions, the two-week short-notice meeting.
* Art. 10(1): the eleven items of information on control structures.
* Art. 11: breakthrough: transfer restrictions during the acceptance period (Art. 11(2)), voting
  restrictions and one vote per multiple-vote security at the defensive meeting (Art. 11(3)),
  the 75 % post-bid breakthrough (Art. 11(4)), compensation (Art. 11(5)), exceptions
  (Art. 11(6), (7)).
* Art. 12: opt-out by the Member State, reversible opt-in by the company, reciprocity with the
  general meeting authorisation granted no earlier than 18 months before the bid is made public.
* Art. 13: the rules on the conduct of bids that national law must lay down (listed).
* Art. 15: squeeze-out at 90 % of capital carrying voting rights and of voting rights (holding
  basis, national threshold up to 95 %) or after acceptance of 90 % of the bid; exercise within
  three months of the end of the acceptance period; fair price, its form, the presumptions after
  voluntary and mandatory bids.
* Art. 16: sell-out in the same circumstances, with Art. 15(3) to (5) applying mutatis mutandis.
* Art. 16a: ESAP from 10 January 2030, collection bodies designated by 9 January 2030.
* Arts. 20 to 22: review, transposition by 20 May 2006, entry into force on 20 May 2004.

Not modelled: the organisation, secrecy and cooperation of the authorities (Art. 4(1), (3),
(4), (6)), "at the earliest opportunity" (Art. 5(1)), disclosure (Art. 8), the board opinion
(Art. 9(5), (6)), the company's decision procedure and disclosure of the arrangements
(Art. 12(2) second subparagraph, Art. 12(4)), the national calculation rules and the
class-by-class option (Art. 15(3)), employees' rights (Art. 14), sanctions (Art. 17), the
committees (Arts. 18, 19), communication of national provisions (Art. 21(2)), the annual report
of Art. 10(2), (3), and the content of national rules adopted under Arts. 3(2)(b), 5(6) and 13.

## Assumptions

* Percentages are compared exactly by cross-multiplication, thresholds in basis points.
* Art. 4(2)(b), (c): each Member State appears at most once in the list of admissions, with the
  date of first admission there.
* Art. 5(4): the reference period ends on the day the bid is made public (the date passed as
  `bid`); a purchase counts when it is made before that day and no more than the national
  number of months before it (`date.addMonths months ≥ bid`). Without any purchase in the
  period the Directive fixes no price (`none`): national law decides.
* Art. 5(4) second sentence: purchases from the day the bid is made public to the day the offer
  closes, both included, count.
* Art. 7: weeks are counted as 7 days from the date of publication of the offer document; the
  acceptance period of `n` days ends on `publication.addDays n`.
* Art. 9(2): the neutrality period runs from the day the board receives the information until
  the day before the result is made public or the bid lapses.
* Art. 11(2), (3): "entered into after the adoption of this Directive" qualifies both kinds of
  contractual agreements; adoption is 21 April 2004 and a later date is required.
* Art. 12(3): reciprocity is assessed article by article (Art. 9 and Art. 11 separately); the
  offeror's status, including that of its controlling company, is an input.
* Art. 15(4): "within three months" ends on `end.addMonths 3` (end-of-month clamping) and the
  last day is included.
* Art. 4(5): Regulation (EU) 2021/23 counts from its date of application, 12 August 2022
  (Art. 97 of that Regulation, read on CELLAR); BRRD resolution excludes the mandatory bid on
  every date (no start date is modelled).
* Art. 5(4): `mandatoryPriceOk` is the unadjusted rule; an offer at a lawfully lowered price
  fails it by design and is checked against `finalEquitablePrice` instead.
* Art. 15(2)(b): "comprised in the bid" qualifies both the capital and the voting-rights test.
* Art. 15(2): situation (b) is fixed at 90 %, since the option of a higher threshold (up to
  95 %) is worded for situation (a) only.
-/

namespace EuLaw.Company.TakeoverBids

open EuLaw.Time

/-- Art. 1(1): Member States, as ISO 3166 alpha-2 codes. -/
abbrev MemberState := String

/-! ## Dates (Arts. 4(2)(c), 16a, 20 to 22) -/

/-- Art. 11(2), (3): the Directive was adopted on 21 April 2004. -/
def adoption : Date := ⟨2004, 4, 21⟩

/-- Art. 22: publication in OJ L 142, 30.4.2004. -/
def published : Date := ⟨2004, 4, 30⟩

/-- Art. 22: entry into force on the twentieth day after publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 22: the Directive entered into force on 20 May 2004. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2004, 5, 20⟩ := by decide

/-- Art. 21(1): transposition by 20 May 2006. -/
def transposition : Date := ⟨2006, 5, 20⟩

/-- Art. 4(2)(c) second subparagraph: the authorities of the States of simultaneous admission
    agree on the competent one within four weeks of the date in Art. 21(1). -/
def transitionalAgreementDeadline : Date := transposition.addDays 28

/-- Art. 20: the Commission examines the Directive five years after the date in Art. 21(1). -/
def reviewDate : Date := transposition.addMonths 60

/-- Art. 16a(3): collection bodies designated by 9 January 2030. -/
def esapCollectionBodyBy : Date := ⟨2030, 1, 9⟩

/-- Art. 16a(1), (4): information is made accessible on ESAP from 10 January 2030. -/
def esapFrom : Date := ⟨2030, 1, 10⟩

/-- Art. 16a(1), (4): the information that must reach ESAP. -/
inductive EsapItem where
  /-- Art. 4(2)(c): the choice of the competent authority. -/
  | competentAuthorityChoice
  /-- Art. 6(1): the decision to make a bid. -/
  | decisionToBid
  /-- Art. 6(2): the offer document. -/
  | offerDocument
  /-- Art. 9(5): the board's opinion. -/
  | boardOpinion
  /-- Art. 5(4): the decision adjusting the equitable price. -/
  | priceAdjustment
  deriving DecidableEq, Repr

/-- Art. 16a(1), (4): who submits the item to the collection body: the company (Art. 16a(1)) or
    the supervisory authority acting as collection body (Art. 16a(4)). `true` = company. -/
def EsapItem.submittedByCompany : EsapItem → Bool
  | .priceAdjustment => false
  | _ => true

/-- Art. 16a(1), (4): whether information made public on `d` must also go to ESAP. -/
def esapRequired (d : Date) (_i : EsapItem) : Bool := decide (esapFrom ≤ d)

/-! ## Scope and definitions (Arts. 1, 2) -/

/-- Art. 1: an offeree company governed by the law of a Member State. -/
structure Company where
  /-- Name. -/
  name : String
  /-- Member State of the registered office. -/
  registeredOffice : MemberState
  /-- Art. 1(1), Art. 4(2): Member States of admission to trading on a regulated market, with
      the date of first admission there. -/
  admissions : List (MemberState × Date)
  /-- Art. 1(2): open-ended collective investment undertaking. -/
  collectiveInvestment : Bool := false
  /-- Art. 1(3): central bank of a Member State. -/
  centralBank : Bool := false

/-- Art. 4(2)(a): securities admitted to trading on a regulated market in the State `ms`. -/
def Company.admittedIn (c : Company) (ms : MemberState) : Bool := c.admissions.any (·.1 == ms)

/-- Art. 1: the Directive applies to bids for the company's securities. -/
def Company.inScope (c : Company) : Bool :=
  !c.admissions.isEmpty && !c.collectiveInvestment && !c.centralBank

/-- Art. 2(1)(g): multiple-vote securities carry more than one vote each. -/
def isMultipleVote (votesEach : Nat) : Bool := decide (1 < votesEach)

/-! ## General principles (Art. 3) -/

/-- Art. 3(1)(a) to (f): the general principles, as findings on a national rule or a bid. -/
structure Principles where
  /-- Art. 3(1)(a): equivalent treatment of holders of the same class, protection after control. -/
  equivalentTreatment : Bool
  /-- Art. 3(1)(b): sufficient time and information. -/
  timeAndInformation : Bool
  /-- Art. 3(1)(c): the board acts in the interest of the company, holders decide. -/
  boardInterest : Bool
  /-- Art. 3(1)(d): no false markets. -/
  noFalseMarkets : Bool
  /-- Art. 3(1)(e): cash consideration secured before announcement. -/
  financingSecured : Bool
  /-- Art. 3(1)(f): no hindrance longer than reasonable. -/
  noUndueHindrance : Bool

/-- Art. 3(1): all six principles are complied with. Arts. 4(5), 5(4) and 7(1) make national
    derogations conditional on this. -/
def Principles.respected (p : Principles) : Bool :=
  p.equivalentTreatment && p.timeAndInformation && p.boardInterest && p.noFalseMarkets &&
    p.financingSecured && p.noUndueHindrance

/-! ## Supervisory authority and applicable law (Art. 4) -/

/-- Art. 4(2)(b), (c): the earliest date of first admission, as a day number. -/
def firstAdmissionDay : List (MemberState × Date) → Option Nat
  | [] => none
  | (_, d) :: t =>
    match firstAdmissionDay t with
    | none => some d.toDays
    | some m => some (min d.toDays m)

/-- Art. 4(2): the outcome of the competence rules. -/
inductive Competence where
  /-- Art. 4(2)(a), (b): the authority of one Member State. -/
  | authority (ms : MemberState)
  /-- Art. 4(2)(c): simultaneous first admission: the company chooses among these States. -/
  | companyChooses (candidates : List MemberState)
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (c): the competent authority; `none` when the securities are not admitted
    to trading on any regulated market (Art. 1(1)). -/
def competence (c : Company) : Option Competence :=
  if c.admittedIn c.registeredOffice then some (.authority c.registeredOffice)
  else
    match firstAdmissionDay c.admissions with
    | none => none
    | some m =>
      match (c.admissions.filter (fun p => p.2.toDays == m)).map (·.1) with
      | [ms] => some (.authority ms)
      | l => some (.companyChooses l)

/-- Art. 4(2)(a) to (c): the competent State, given the company's choice under Art. 4(2)(c);
    a choice outside the candidates is ineffective. -/
def competentState (c : Company) (choice : Option MemberState) : Option MemberState :=
  match competence c with
  | some (.authority ms) => some ms
  | some (.companyChooses l) =>
    match choice with
    | some x => if l.contains x then some x else none
    | none => none
  | none => none

/-- Art. 4(2)(e): matters of a bid. -/
inductive Matter where
  /-- The consideration, in particular the price. -/
  | consideration
  /-- The bid procedure, offer document and disclosure. -/
  | procedure
  /-- Information to the employees of the offeree company. -/
  | employeeInformation
  /-- Company law: control threshold, derogations from the bid obligation, defensive action. -/
  | companyLaw
  deriving DecidableEq, Repr

/-- Art. 4(2)(e): matters governed by the law of the registered office. -/
def Matter.followsRegisteredOffice : Matter → Bool
  | .employeeInformation | .companyLaw => true
  | _ => false

/-- Art. 4(2)(e): the State whose rules (and authority) govern a matter. -/
def applicableState (c : Company) (choice : Option MemberState) (m : Matter) :
    Option MemberState :=
  if m.followsRegisteredOffice then some c.registeredOffice else competentState c choice

/-- Arts. 4(2)(e) and 5(3): the control threshold always follows the registered office. -/
theorem controlThreshold_registeredOffice (c : Company) (choice : Option MemberState) :
    applicableState c choice .companyLaw = some c.registeredOffice := rfl

/-- Art. 4(2)(a): when the securities are admitted in the State of the registered office, that
    State governs every matter. -/
theorem caseA_single_state (c : Company) (choice : Option MemberState)
    (h : c.admittedIn c.registeredOffice = true) (m : Matter) :
    applicableState c choice m = some c.registeredOffice := by
  unfold applicableState
  split
  · rfl
  · unfold competentState competence
    simp [h]

/-! ## Mandatory bid (Arts. 4(5), 5) -/

/-- Art. 5(1): the voting rights of the person and of persons acting in concert. -/
structure Holding where
  /-- Votes held by the person. -/
  ownVotes : Nat
  /-- Votes held by persons acting in concert (Art. 2(1)(d), (2)). -/
  concertVotes : Nat
  /-- All votes in the company. -/
  totalVotes : Nat

/-- Art. 5(1), (3): the holding reaches the national control percentage `thresholdBp` (basis
    points of voting rights). -/
def controlReached (thresholdBp : Nat) (h : Holding) : Bool :=
  decide (thresholdBp * h.totalVotes ≤ (h.ownVotes + h.concertVotes) * 10000)

/-- Art. 4(5) third subparagraph: resolution frameworks whose tools do not trigger Art. 5(1). -/
inductive ResolutionFramework where
  /-- Title IV of Directive 2014/59/EU. -/
  | brrd
  /-- Title V of Regulation (EU) 2021/23. -/
  | ccp
  /-- Title III of Directive (EU) 2025/1 (added by its Art. 88). -/
  | irrd
  deriving DecidableEq, Repr

/-- Art. 4(5): Regulation (EU) 2021/23, whose Art. 90 amended Art. 4(5), applies from
    12 August 2022 (its Art. 97). -/
def ccpFrom : Date := ⟨2022, 8, 12⟩

/-- Art. 4(5) as amended by Art. 88 of Directive 2025/1, applicable from 30 January 2027. -/
def irrdFrom : Date := CompanyLaw.d2025_1

/-- Art. 4(5) third subparagraph: whether resolution under the framework excludes Art. 5(1) on
    date `d`. -/
def ResolutionFramework.excludes (d : Date) : ResolutionFramework → Bool
  | .brrd => true
  | .ccp => decide (ccpFrom ≤ d)
  | .irrd => decide (irrdFrom ≤ d)

/-- Art. 5(1), (2) and Art. 4(5): the acquisition of a holding. -/
structure ControlEvent where
  /-- The resulting holding. -/
  holding : Holding
  /-- Art. 5(2): control acquired through a voluntary bid to all holders for all holdings. -/
  viaVoluntaryFullBid : Bool := false
  /-- Art. 4(5): acquisition by application of resolution tools. -/
  resolution : Option ResolutionFramework := none

/-- Art. 5(1), (2), (3) and Art. 4(5): a mandatory bid is required on date `d`. -/
def mandatoryBidRequired (thresholdBp : Nat) (d : Date) (e : ControlEvent) : Bool :=
  controlReached thresholdBp e.holding && !e.viaVoluntaryFullBid &&
    (match e.resolution with
     | none => true
     | some r => !r.excludes d)

/-- Art. 5(1): more votes held in concert never removes control. -/
theorem controlReached_mono_concert (t : Nat) (h : Holding) (extra : Nat)
    (hc : controlReached t h = true) :
    controlReached t { h with concertVotes := h.concertVotes + extra } = true := by
  simp only [controlReached, decide_eq_true_eq] at *
  exact Nat.le_trans hc (Nat.mul_le_mul_right _ (by omega))

/-- Art. 5(3): a lower national control percentage is reached whenever a higher one is. -/
theorem controlReached_antitone {t t' : Nat} (ht : t' ≤ t) (h : Holding)
    (hc : controlReached t h = true) : controlReached t' h = true := by
  simp only [controlReached, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ ht) hc

/-- Art. 5(1): a mandatory bid presupposes control. -/
theorem mandatoryBid_control (t : Nat) (d : Date) (e : ControlEvent)
    (h : mandatoryBidRequired t d e = true) : controlReached t e.holding = true := by
  simp only [mandatoryBidRequired, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 5(2): no mandatory bid after a voluntary bid to all holders for all holdings. -/
theorem voluntaryFullBid_exempt (t : Nat) (d : Date) (e : ControlEvent)
    (h : e.viaVoluntaryFullBid = true) : mandatoryBidRequired t d e = false := by
  simp [mandatoryBidRequired, h]

/-- Art. 5(4): a purchase of the same securities by the offeror or a person acting in concert. -/
structure Purchase where
  /-- Date of the purchase. -/
  date : Date
  /-- Price per security, in cents. -/
  priceCents : Nat
  /-- Votes carried by the securities purchased (Art. 5(5)). -/
  votes : Nat := 0
  /-- Purchase for cash (Art. 5(5)). -/
  forCash : Bool := true

/-- Art. 5(4) first subparagraph: the national reference period is 6 to 12 months. -/
def referencePeriodValid (months : Nat) : Bool := decide (6 ≤ months) && decide (months ≤ 12)

/-- Art. 5(4) first subparagraph: the purchase falls in the reference period before the bid. -/
def inReferencePeriod (months : Nat) (bid : Date) (p : Purchase) : Bool :=
  decide (p.date < bid) && decide (bid ≤ p.date.addMonths months)

/-- Art. 5(4) first subparagraph, second sentence: the purchase is made after the bid is made
    public and before the offer closes. -/
def inOfferPeriod (bid close : Date) (p : Purchase) : Bool :=
  decide (bid ≤ p.date) && decide (p.date ≤ close)

/-- Helper for Art. 5(4): the highest of a list of prices. -/
def maxPrice : List Nat → Option Nat
  | [] => none
  | x :: t =>
    match maxPrice t with
    | none => some x
    | some m => some (max x m)

/-- Helper for Art. 5(4): every price is at most the highest price. -/
theorem le_maxPrice : ∀ {l : List Nat} {x : Nat}, x ∈ l → ∃ m, maxPrice l = some m ∧ x ≤ m
  | [], _, h => by cases h
  | y :: t, x, h => by
    simp only [maxPrice]
    rcases List.mem_cons.mp h with hx | ht
    · subst hx
      split
      · exact ⟨_, rfl, Nat.le_refl _⟩
      · exact ⟨_, rfl, Nat.le_max_left _ _⟩
    · obtain ⟨m, hm, hxm⟩ := le_maxPrice ht
      rw [hm]
      exact ⟨_, rfl, Nat.le_trans hxm (Nat.le_max_right _ _)⟩

/-- Helper for Art. 5(4): the highest price is one of the prices paid. -/
theorem maxPrice_mem : ∀ {l : List Nat} {m : Nat}, maxPrice l = some m → m ∈ l
  | [], _, h => by simp [maxPrice] at h
  | x :: t, m, h => by
    simp only [maxPrice] at h
    split at h
    · cases h
      exact List.mem_cons.mpr (Or.inl rfl)
    · rename_i k hk
      cases h
      have hkm := maxPrice_mem hk
      by_cases hxk : x ≤ k
      · rw [Nat.max_eq_right hxk]
        exact List.mem_cons.mpr (Or.inr hkm)
      · rw [Nat.max_eq_left (by omega)]
        exact List.mem_cons.mpr (Or.inl rfl)

/-- Art. 5(4) first subparagraph: the equitable price, the highest price paid in the reference
    period; `none` if nothing was bought in it. -/
def equitablePrice (months : Nat) (bid : Date) (ps : List Purchase) : Option Nat :=
  maxPrice ((ps.filter (inReferencePeriod months bid)).map (·.priceCents))

/-- Art. 5(4): the equitable price is at least the highest price paid in the reference period. -/
theorem equitablePrice_ge (months : Nat) (bid : Date) (ps : List Purchase) (p : Purchase)
    (hp : p ∈ ps) (hw : inReferencePeriod months bid p = true) :
    ∃ e, equitablePrice months bid ps = some e ∧ p.priceCents ≤ e := by
  unfold equitablePrice
  exact le_maxPrice (List.mem_map.mpr ⟨p, List.mem_filter.mpr ⟨hp, hw⟩, rfl⟩)

/-- Art. 5(4) first subparagraph: the offer price of a mandatory bid is at least every price
    paid in the reference period and, after the increase, every price paid during the offer. -/
def mandatoryPriceOk (months : Nat) (bid close : Date) (ps : List Purchase) (offer : Nat) :
    Bool :=
  ps.all fun p =>
    !(inReferencePeriod months bid p || inOfferPeriod bid close p) || decide (p.priceCents ≤ offer)

/-- Art. 5(4): a lawful offer price is at least each relevant purchase price. -/
theorem mandatoryPriceOk_bound {months : Nat} {bid close : Date} {ps : List Purchase}
    {offer : Nat} (h : mandatoryPriceOk months bid close ps offer = true) {p : Purchase}
    (hp : p ∈ ps) (hr : (inReferencePeriod months bid p || inOfferPeriod bid close p) = true) :
    p.priceCents ≤ offer := by
  have := List.all_eq_true.mp h p hp
  simp only [hr, Bool.not_true, Bool.false_or, decide_eq_true_eq] at this
  exact this

/-- Art. 5(4): a lawful offer price is at least the equitable price. -/
theorem mandatoryPriceOk_ge_equitable {months : Nat} {bid close : Date} {ps : List Purchase}
    {offer e : Nat} (h : mandatoryPriceOk months bid close ps offer = true)
    (he : equitablePrice months bid ps = some e) : e ≤ offer := by
  unfold equitablePrice at he
  obtain ⟨p, hp, rfl⟩ := List.mem_map.mp (maxPrice_mem he)
  have hpf := List.mem_filter.mp hp
  exact mandatoryPriceOk_bound h hpf.1 (by simp [hpf.2])

/-- Art. 5(4) second and third subparagraphs: an adjustment of the equitable price by the
    supervisory authority. -/
structure Adjustment where
  /-- The adjusted price, in cents (upwards or downwards). -/
  newPrice : Nat
  /-- The circumstance and criteria are clearly determined in national law (C-206/16). -/
  clearlyDetermined : Bool
  /-- Third subparagraph: the decision is substantiated and made public. -/
  substantiatedAndPublic : Bool

/-- Art. 5(4) second and third subparagraphs: the adjustment is lawful where the Member State
    authorises its authority to adjust, the circumstance is clearly determined and the decision
    is substantiated and public. -/
def Adjustment.lawful (msAuthorises : Bool) (a : Adjustment) : Bool :=
  msAuthorises && a.clearlyDetermined && a.substantiatedAndPublic

/-- Art. 5(4): the equitable price after any lawful adjustment. -/
def finalEquitablePrice (base : Option Nat) (msAuthorises : Bool) : Option Adjustment → Option Nat
  | some a => if a.lawful msAuthorises then some a.newPrice else base
  | none => base

/-- Art. 5(4): without a lawful adjustment the equitable price is the highest price paid. -/
theorem finalEquitablePrice_unadjusted (base : Option Nat) (ms : Bool) :
    finalEquitablePrice base ms none = base := rfl

/-- Art. 5(4) second subparagraph, counterexample: after a lawful downward adjustment the
    equitable price may be below the highest price paid (here 1800 against 2000 cents). -/
theorem adjusted_below_highest :
    equitablePrice 6 ⟨2026, 6, 1⟩ [⟨⟨2026, 3, 1⟩, 2000, 0, true⟩] = some 2000 ∧
    finalEquitablePrice (some 2000) true (some ⟨1800, true, true⟩) = some 1800 := by
  decide

/-- Art. 5(5): the consideration offered. -/
inductive ConsiderationForm where
  /-- Cash. -/
  | cash
  /-- Securities. -/
  | securities
  /-- A combination of both. -/
  | mixed
  deriving DecidableEq, Repr

/-- Art. 5(5) third subparagraph: votes bought for cash from the start of the reference period
    until the offer closes. -/
def cashVotes (months : Nat) (bid close : Date) (ps : List Purchase) : Nat :=
  ((ps.filter fun p => p.forCash && decide (bid ≤ p.date.addMonths months) &&
      decide (p.date ≤ close)).map (·.votes)).sum

/-- Art. 5(5): a cash consideration must be offered at least as an alternative: when the
    securities offered are not liquid and admitted to a regulated market, when 5 % or more of
    the votes were bought for cash, or when national law always requires it. -/
def cashAlternativeRequired (liquidListedSecurities : Bool) (cashVotesBought totalVotes : Nat)
    (nationalAlways : Bool) : Bool :=
  !liquidListedSecurities || decide (5 * totalVotes ≤ 100 * cashVotesBought) || nationalAlways

/-- Art. 5(5): an offer satisfies the cash rule. -/
def considerationOk (form : ConsiderationForm) (cashAlternative required : Bool) : Bool :=
  !required || form == .cash || cashAlternative

/-! ## Offer document (Art. 6) -/

/-- Art. 6(3)(a) to (n): the minimum content of the offer document. -/
inductive OfferItem where
  /-- (a) terms of the bid. -/
  | terms
  /-- (b) identity of the offeror. -/
  | offerorIdentity
  /-- (c) the securities or classes. -/
  | securities
  /-- (d) consideration and, for a mandatory bid, its method. -/
  | consideration
  /-- (e) breakthrough compensation (Art. 11(4)). -/
  | breakthroughCompensation
  /-- (f) maximum and minimum percentages or quantities. -/
  | quantities
  /-- (g) existing holdings. -/
  | existingHoldings
  /-- (h) conditions. -/
  | conditions
  /-- (i) intentions, jobs and strategic plans. -/
  | intentions
  /-- (j) time allowed for acceptance. -/
  | acceptancePeriod
  /-- (k) securities offered as consideration. -/
  | securitiesOffered
  /-- (l) financing. -/
  | financing
  /-- (m) persons acting in concert. -/
  | concertParties
  /-- (n) governing law and courts. -/
  | governingLaw
  deriving DecidableEq, Repr

/-- Art. 6(3): the fourteen items. -/
def offerItems : List OfferItem :=
  [.terms, .offerorIdentity, .securities, .consideration, .breakthroughCompensation, .quantities,
   .existingHoldings, .conditions, .intentions, .acceptancePeriod, .securitiesOffered, .financing,
   .concertParties, .governingLaw]

/-- Art. 6(3): the list has fourteen items, (a) to (n). -/
theorem offerItems_length : offerItems.length = 14 := rfl

/-- Art. 6(3): the offer document states at least every item. -/
def offerDocumentComplete (stated : List OfferItem) : Bool := offerItems.all (stated.contains ·)

/-! ## Time allowed for acceptance (Art. 7) -/

/-- Art. 7: the national choices on the acceptance period. -/
structure AcceptanceRules where
  /-- Art. 7(1) second sentence: the 10 weeks may be extended. -/
  extensionAllowed : Bool := false
  /-- Art. 7(2): a rule or derogation for the specific case applies. -/
  specificCaseDerogation : Bool := false

/-- Art. 7(1): two weeks. -/
def minAcceptanceDays : Nat := 14

/-- Art. 7(1): ten weeks. -/
def maxAcceptanceDays : Nat := 70

/-- Art. 7(1), (2): the acceptance period of `days` days is lawful; `closingNoticeDays` is the
    notice given by the offeror of its intention to close the bid. -/
def acceptancePeriodValid (r : AcceptanceRules) (days : Nat) (closingNoticeDays : Option Nat) :
    Bool :=
  r.specificCaseDerogation ||
    (decide (minAcceptanceDays ≤ days) &&
      (decide (days ≤ maxAcceptanceDays) ||
        (r.extensionAllowed &&
          match closingNoticeDays with
          | some n => decide (14 ≤ n)
          | none => false)))

/-- Art. 7(1): the last day of the acceptance period. -/
def acceptanceEnd (publication : Date) (days : Nat) : Date := publication.addDays days

/-- Art. 7(1): without extension or derogation the period lasts 2 to 10 weeks. -/
theorem acceptance_bounds (r : AcceptanceRules) (h1 : r.extensionAllowed = false)
    (h2 : r.specificCaseDerogation = false) (days : Nat) (n : Option Nat)
    (h : acceptancePeriodValid r days n = true) : 14 ≤ days ∧ days ≤ 70 := by
  unfold acceptancePeriodValid at h
  rw [h2, h1, Bool.false_or, Bool.and_eq_true, Bool.false_and, Bool.or_false] at h
  exact ⟨of_decide_eq_true h.1, of_decide_eq_true h.2⟩

/-- Art. 7(1) second sentence, counterexample: with the extension, 12 weeks are lawful. -/
theorem extension_beyond_ten_weeks :
    acceptancePeriodValid { extensionAllowed := true } 84 (some 14) = true ∧
    acceptancePeriodValid {} 84 (some 14) = false := by decide

/-- Art. 7(1): the period ends at least two weeks after publication. -/
theorem acceptanceEnd_after (publication : Date) (r : AcceptanceRules)
    (h2 : r.specificCaseDerogation = false) (days : Nat) (n : Option Nat)
    (h : acceptancePeriodValid r days n = true) :
    publication.toDays + 14 ≤ (acceptanceEnd publication days).toDays := by
  unfold acceptancePeriodValid at h
  rw [h2, Bool.false_or, Bool.and_eq_true] at h
  have hd : 14 ≤ days := of_decide_eq_true h.1
  rw [acceptanceEnd, Date.addDays, (Date.ofDays_spec _).2]
  omega

/-! ## Board neutrality (Art. 9) -/

/-- Art. 9(2): actions of the board of the offeree company. -/
inductive BoardAction where
  /-- Seeking alternative bids (always allowed). -/
  | seekAlternativeBids
  /-- Issuing shares that may impede control lastingly. -/
  | issueShares
  /-- Any other action which may frustrate the bid. -/
  | otherFrustrating
  /-- Action that cannot frustrate the bid. -/
  | neutral
  deriving DecidableEq, Repr

/-- Art. 9(2): actions that need the general meeting's prior authorisation. -/
def BoardAction.frustrating : BoardAction → Bool
  | .issueShares | .otherFrustrating => true
  | _ => false

/-- Art. 9(2) second subparagraph: day `d` is in the neutrality period, from receipt of the
    information on the bid (or an earlier national start) until the result is made public or
    the bid lapses (`end`). -/
def inNeutralityPeriod (info : Date) (earlierStart : Option Date) (endDate d : Date) : Bool :=
  let start := match earlierStart with
    | some e => if e ≤ info then e else info
    | none => info
  decide (start ≤ d) && decide (d < endDate)

/-- Art. 9(2): the board needs prior authorisation of the general meeting. -/
def needsAuthorisation (art9Applies inPeriod : Bool) (a : BoardAction) : Bool :=
  art9Applies && inPeriod && a.frustrating

/-- Art. 9(3): a decision taken before the period, not yet implemented at all, outside the
    normal course of business and liable to frustrate the bid must be approved or confirmed. -/
def needsConfirmation (art9Applies implementationStarted normalCourse mayFrustrate : Bool) :
    Bool :=
  art9Applies && !implementationStarted && !normalCourse && mayFrustrate

/-- Art. 9(4) (and Art. 11(4) second subparagraph): a meeting at short notice is held at least
    two weeks after notification. -/
def shortNoticeOk (notification meeting : Date) : Bool :=
  decide (notification.toDays + 14 ≤ meeting.toDays)

/-- Art. 9(2): seeking alternative bids never needs authorisation. -/
theorem alternativeBids_free (a p : Bool) : needsAuthorisation a p .seekAlternativeBids = false := by
  cases a <;> cases p <;> rfl

/-! ## Information on control structures (Art. 10) -/

/-- Art. 10(1)(a) to (k): items to be published in the annual report. -/
inductive ControlInfo where
  | capitalStructure | transferRestrictions | significantHoldings | specialControlRights
  | employeeSchemes | votingRestrictions | shareholderAgreements | boardAppointmentRules
  | boardPowers | changeOfControlAgreements | severanceAgreements
  deriving DecidableEq, Repr

/-- Art. 10(1): the eleven items, (a) to (k). -/
def controlInfoItems : List ControlInfo :=
  [.capitalStructure, .transferRestrictions, .significantHoldings, .specialControlRights,
   .employeeSchemes, .votingRestrictions, .shareholderAgreements, .boardAppointmentRules,
   .boardPowers, .changeOfControlAgreements, .severanceAgreements]

/-- Art. 10(1): there are eleven items. -/
theorem controlInfoItems_length : controlInfoItems.length = 11 := rfl

/-! ## Breakthrough (Art. 11) and optional arrangements (Art. 12) -/

/-- Art. 11(2) to (4): where a restriction is laid down. -/
inductive RestrictionSource where
  /-- The articles of association. -/
  | articles
  /-- A contract between the offeree company and holders of its securities. -/
  | contractWithCompany
  /-- A contract between holders of the offeree company's securities. -/
  | contractBetweenHolders
  deriving DecidableEq, Repr

/-- Art. 11(2) to (4): what is restricted. -/
inductive RestrictionKind where
  /-- Transfer of securities (Art. 11(2)). -/
  | transfer
  /-- Voting rights (Art. 11(3)). -/
  | voting
  /-- Extraordinary rights on appointment or removal of board members (Art. 11(4)). -/
  | boardAppointment
  deriving DecidableEq, Repr

/-- Art. 11: a restriction or special right of the offeree company. -/
structure Restriction where
  /-- Source. -/
  source : RestrictionSource
  /-- Kind. -/
  kind : RestrictionKind
  /-- Date of conclusion (relevant for contracts). -/
  concluded : Date
  /-- Art. 11(6): voting restrictions compensated by specific pecuniary advantages. -/
  pecuniaryCompensation : Bool := false

/-- Art. 11(2), (3): the restriction is within the reach of the breakthrough rule: articles of
    association, or contracts entered into after the adoption of the Directive. -/
def Restriction.caught (r : Restriction) : Bool :=
  match r.source with
  | .articles => true
  | _ => decide (adoption < r.concluded)

/-- Art. 11: the stages of a bid at which breakthrough operates. -/
inductive Stage where
  /-- Art. 11(2): the time allowed for acceptance. -/
  | acceptancePeriod
  /-- Art. 11(3): the general meeting deciding on defensive measures under Art. 9. -/
  | defensiveMeeting
  /-- Art. 11(4): the first general meeting after the bid, called by the offeror. -/
  | postBidMeeting
  deriving DecidableEq, Repr

/-- Art. 11: the bid facts relevant to breakthrough. -/
structure Breakthrough where
  /-- Art. 12: Art. 11 applies to the offeree company for this bid. -/
  art11Applies : Bool
  /-- Art. 11(7): special rights of a Member State, national special rights, or a cooperative. -/
  excluded : Bool := false
  /-- Capital carrying voting rights held by the offeror after the bid. -/
  offerorCapital : Nat
  /-- Total capital carrying voting rights. -/
  totalCapital : Nat

/-- Art. 11(1), (7): the breakthrough rule operates. -/
def Breakthrough.active (b : Breakthrough) : Bool := b.art11Applies && !b.excluded

/-- Art. 11(4): the offeror holds 75 % or more of the capital carrying voting rights. -/
def Breakthrough.reached75 (b : Breakthrough) : Bool :=
  decide (75 * b.totalCapital ≤ 100 * b.offerorCapital)

/-- Art. 11(2) to (4), (6): the restriction does not apply at the given stage. -/
def suspended (b : Breakthrough) (s : Stage) (r : Restriction) : Bool :=
  b.active && r.caught &&
    match s, r.kind with
    | .acceptancePeriod, .transfer => true
    | .defensiveMeeting, .voting => !r.pecuniaryCompensation
    | .postBidMeeting, .transfer => b.reached75
    | .postBidMeeting, .voting => b.reached75 && !r.pecuniaryCompensation
    | .postBidMeeting, .boardAppointment => b.reached75 && r.source == .articles
    | _, _ => false

/-- Art. 11(3), (4): votes carried by a security at a meeting; multiple-vote securities carry
    one vote at the defensive meeting and at the post-bid meeting once 75 % is reached. -/
def votesAt (b : Breakthrough) (s : Stage) (votesEach : Nat) : Nat :=
  if b.active && isMultipleVote votesEach &&
      (s == .defensiveMeeting || (s == .postBidMeeting && b.reached75)) then 1
  else votesEach

/-- Art. 11(5): equitable compensation is due for every right removed. -/
def compensationDue (b : Breakthrough) (s : Stage) (r : Restriction) : Bool := suspended b s r

/-- Art. 11(4): more capital never undoes the 75 % threshold. -/
theorem reached75_mono (b : Breakthrough) (extra : Nat) (h : b.reached75 = true) :
    ({ b with offerorCapital := b.offerorCapital + extra } : Breakthrough).reached75 = true := by
  simp only [Breakthrough.reached75, decide_eq_true_eq] at *
  omega

/-- Art. 11(7): where the Article does not apply, no restriction is suspended. -/
theorem excluded_nothing_suspended (b : Breakthrough) (h : b.excluded = true) (s : Stage)
    (r : Restriction) : suspended b s r = false := by
  simp [suspended, Breakthrough.active, h]

/-- Art. 11(6): compensated voting restrictions survive the defensive meeting. -/
theorem pecuniary_survives (b : Breakthrough) (r : Restriction) (hk : r.kind = .voting)
    (hp : r.pecuniaryCompensation = true) : suspended b .defensiveMeeting r = false := by
  simp [suspended, hk, hp]

/-- Art. 12: the national and company choices on Arts. 9(2), (3) and 11. -/
structure OptionalArrangements where
  /-- Art. 12(1): the Member State does not require Art. 9(2), (3). -/
  msOptOut9 : Bool := false
  /-- Art. 12(1): the Member State does not require Art. 11. -/
  msOptOut11 : Bool := false
  /-- Art. 12(2): the company has opted into Art. 9(2), (3). -/
  companyOptIn9 : Bool := false
  /-- Art. 12(2): the company has opted into Art. 11. -/
  companyOptIn11 : Bool := false
  /-- Art. 12(3): the Member State allows the reciprocity exemption. -/
  reciprocity : Bool := false
  /-- Art. 12(5): date of the general meeting authorisation of the reciprocity measure. -/
  reciprocityAuthorisation : Option Date := none

/-- Art. 12(1), (2): Art. 9(2), (3) applies to the company. -/
def OptionalArrangements.applies9 (o : OptionalArrangements) : Bool :=
  !o.msOptOut9 || o.companyOptIn9

/-- Art. 12(1), (2): Art. 11 applies to the company. -/
def OptionalArrangements.applies11 (o : OptionalArrangements) : Bool :=
  !o.msOptOut11 || o.companyOptIn11

/-- Art. 12(5): the authorisation was granted no earlier than 18 months before the bid was made
    public (and not after). -/
def OptionalArrangements.authorisationValid (o : OptionalArrangements) (bidPublic : Date) :
    Bool :=
  match o.reciprocityAuthorisation with
  | some a => decide (a ≤ bidPublic) && decide (bidPublic ≤ a.addMonths 18)
  | none => false

/-- Art. 12(3), (5): Art. 9(2), (3) applies to this bid, given whether the offeror (or its
    controlling company) applies it. -/
def OptionalArrangements.effective9 (o : OptionalArrangements) (offerorApplies9 : Bool)
    (bidPublic : Date) : Bool :=
  o.applies9 && !(o.reciprocity && !offerorApplies9 && o.authorisationValid bidPublic)

/-- Art. 12(3), (5): Art. 11 applies to this bid. -/
def OptionalArrangements.effective11 (o : OptionalArrangements) (offerorApplies11 : Bool)
    (bidPublic : Date) : Bool :=
  o.applies11 && !(o.reciprocity && !offerorApplies11 && o.authorisationValid bidPublic)

/-- Art. 12(3): reciprocity never exempts a company from an Article the offeror also applies. -/
theorem reciprocity_needs_asymmetry (o : OptionalArrangements) (d : Date) :
    o.effective9 true d = o.applies9 ∧ o.effective11 true d = o.applies11 := by
  simp [OptionalArrangements.effective9, OptionalArrangements.effective11]

/-- Art. 12(1): without a national opt-out, Art. 9(2), (3) applies whatever the company does. -/
theorem no_optOut_applies9 (o : OptionalArrangements) (h : o.msOptOut9 = false) :
    o.applies9 = true := by
  simp [OptionalArrangements.applies9, h]

/-! ## Conduct of bids (Art. 13) -/

/-- Art. 13(a) to (e): matters national rules must govern. -/
inductive ConductRule where
  | lapsing | revision | competingBids | disclosureOfResults | irrevocabilityAndConditions
  deriving DecidableEq, Repr

/-- Art. 13: the five matters. -/
def conductRules : List ConductRule :=
  [.lapsing, .revision, .competingBids, .disclosureOfResults, .irrevocabilityAndConditions]

/-! ## Squeeze-out and sell-out (Arts. 15, 16) -/

/-- Art. 15(2): the situation chosen by the Member State. -/
inductive SqueezeOutBasis where
  /-- Art. 15(2)(a): holdings in the offeree company. -/
  | holding
  /-- Art. 15(2)(b): acceptances of the bid. -/
  | acceptance
  deriving DecidableEq, Repr

/-- Art. 15(2): the national squeeze-out rule. -/
structure SqueezeOutRule where
  /-- Situation (a) or (b). -/
  basis : SqueezeOutBasis
  /-- Threshold in basis points. -/
  thresholdBp : Nat

/-- Art. 15(2): situation (a) allows 90 % to 95 %; situation (b) is fixed at 90 %. -/
def SqueezeOutRule.valid (r : SqueezeOutRule) : Bool :=
  match r.basis with
  | .holding => decide (9000 ≤ r.thresholdBp) && decide (r.thresholdBp ≤ 9500)
  | .acceptance => r.thresholdBp == 9000

/-- Art. 15(2): the offeror's position after the bid. -/
structure Position where
  /-- (a): capital carrying voting rights held. -/
  capitalHeld : Nat
  /-- (a): total capital carrying voting rights. -/
  capitalTotal : Nat
  /-- (a): voting rights held. -/
  votesHeld : Nat
  /-- (a): total voting rights. -/
  votesTotal : Nat
  /-- (b): capital acquired or firmly contracted through acceptance. -/
  capitalAccepted : Nat
  /-- (b): capital comprised in the bid. -/
  capitalInBid : Nat
  /-- (b): votes acquired or firmly contracted through acceptance. -/
  votesAccepted : Nat
  /-- (b): votes comprised in the bid. -/
  votesInBid : Nat

/-- Helper for Art. 15(2): `num / den` reaches `bp` basis points. -/
def meets (bp num den : Nat) : Bool := decide (bp * den ≤ num * 10000)

/-- Art. 15(1), (2): the offeror may squeeze out the remaining holders; the bid must have been
    made to all holders for all their securities. -/
def squeezeOutAvailable (r : SqueezeOutRule) (bidToAllForAll : Bool) (p : Position) : Bool :=
  bidToAllForAll &&
    match r.basis with
    | .holding => meets r.thresholdBp p.capitalHeld p.capitalTotal &&
        meets r.thresholdBp p.votesHeld p.votesTotal
    | .acceptance => meets r.thresholdBp p.capitalAccepted p.capitalInBid &&
        meets r.thresholdBp p.votesAccepted p.votesInBid

/-- Art. 16(1), (2): a remaining holder may require the offeror to buy, in the same
    circumstances as in Art. 15(2). -/
def sellOutAvailable (r : SqueezeOutRule) (bidToAllForAll : Bool) (p : Position) : Bool :=
  squeezeOutAvailable r bidToAllForAll p

/-- Art. 15(4), Art. 16(3): the right is exercised within three months of the end of the
    acceptance period. -/
def exerciseDeadline (acceptanceEndDate : Date) : Date := acceptanceEndDate.addMonths 3

/-- Art. 15(4), Art. 16(3): exercise on `d` is in time. -/
def exercisedInTime (acceptanceEndDate d : Date) : Bool :=
  decide (acceptanceEndDate ≤ d) && decide (d ≤ exerciseDeadline acceptanceEndDate)

/-- Art. 5(1), Art. 15(5): voluntary or mandatory bid. -/
inductive BidKind where
  | voluntary
  | mandatory
  deriving DecidableEq, Repr

/-- Art. 15(5) second and third subparagraphs: the consideration is presumed fair after a
    mandatory bid, and after a voluntary bid where acceptances brought at least 90 % of the
    capital carrying voting rights comprised in the bid. -/
def presumedFair (k : BidKind) (capitalAccepted capitalInBid : Nat) : Bool :=
  match k with
  | .mandatory => true
  | .voluntary => meets 9000 capitalAccepted capitalInBid

/-- Art. 15(5) first subparagraph: the price takes the form of the bid consideration or is in
    cash; national law may require cash at least as an alternative. -/
def fairPriceFormOk (bidForm offered : ConsiderationForm) (cashAlternative nationalCash : Bool) :
    Bool :=
  (offered == bidForm || offered == .cash) && (!nationalCash || offered == .cash || cashAlternative)

/-- Art. 15(2): every valid national threshold lies between 90 % and 95 %. -/
theorem valid_bounds (r : SqueezeOutRule) (h : r.valid = true) :
    9000 ≤ r.thresholdBp ∧ r.thresholdBp ≤ 9500 := by
  cases r with
  | mk b t => cases b <;> simp [SqueezeOutRule.valid] at h ⊢ <;> omega

/-- Art. 15(2) second subparagraph: the higher threshold is not available in situation (b). -/
theorem acceptance_fixed (t : Nat) (h : (SqueezeOutRule.valid ⟨.acceptance, t⟩) = true) :
    t = 9000 := by
  simpa [SqueezeOutRule.valid] using h

/-- Helper for Art. 15(2): a lower threshold is met whenever a higher one is. -/
theorem meets_antitone {a b num den : Nat} (hab : a ≤ b) (h : meets b num den = true) :
    meets a num den = true := by
  simp only [meets, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right _ hab) h

/-- Art. 15(2): a squeeze-out available under a higher national threshold is available under a
    lower one. -/
theorem squeezeOut_antitone (b : SqueezeOutBasis) {t t' : Nat} (ht : t' ≤ t) (all : Bool)
    (p : Position) (h : squeezeOutAvailable ⟨b, t⟩ all p = true) :
    squeezeOutAvailable ⟨b, t'⟩ all p = true := by
  cases b <;>
    simp only [squeezeOutAvailable, Bool.and_eq_true] at h ⊢ <;>
    exact ⟨h.1, meets_antitone ht h.2.1, meets_antitone ht h.2.2⟩

/-- Art. 16(2): sell-out mirrors squeeze-out. -/
theorem sellOut_iff_squeezeOut (r : SqueezeOutRule) (all : Bool) (p : Position) :
    sellOutAvailable r all p = squeezeOutAvailable r all p := rfl

/-- Art. 15(1): no squeeze-out after a partial bid. -/
theorem partialBid_no_squeezeOut (r : SqueezeOutRule) (p : Position) :
    squeezeOutAvailable r false p = false := rfl

/-- Art. 15(4): the deadline is not before the end of the acceptance period. -/
theorem acceptanceEnd_le_deadline {e : Date} (he : e.Valid) : e ≤ exerciseDeadline e :=
  Date.toDays_le_addMonths he 3

/-- Art. 15(2)(a), counterexample: 90 % of the capital is not enough when the votes are below
    90 % (the two tests are cumulative). -/
theorem capital_alone_insufficient :
    squeezeOutAvailable ⟨.holding, 9000⟩ true ⟨90, 100, 89, 100, 0, 1, 0, 1⟩ = false := by decide

/-! ## Non-vacuity -/

/-- Arts. 5, 7, 15: a realistic bid: a 32 % holding against a 30 % threshold triggers a mandatory
    bid on 11 December 2026; the offer at EUR 21.00 covers the highest price paid (EUR 20.50)
    in a six-month period; a ten-week acceptance period is lawful; after it the offeror holds
    96 % of capital and votes, enough under a 95 % rule, and the consideration is presumed fair. -/
theorem witness :
    mandatoryBidRequired 3000 ⟨2026, 12, 11⟩ ⟨⟨2400, 800, 10000⟩, false, none⟩ = true ∧
    mandatoryPriceOk 6 ⟨2026, 12, 11⟩ ⟨2027, 2, 19⟩
      [⟨⟨2026, 9, 1⟩, 2050, 800, true⟩, ⟨⟨2025, 1, 1⟩, 2500, 10, true⟩] 2100 = true ∧
    equitablePrice 6 ⟨2026, 12, 11⟩
      [⟨⟨2026, 9, 1⟩, 2050, 800, true⟩, ⟨⟨2025, 1, 1⟩, 2500, 10, true⟩] = some 2050 ∧
    acceptancePeriodValid {} 70 none = true ∧
    squeezeOutAvailable ⟨.holding, 9500⟩ true ⟨96, 100, 96, 100, 0, 1, 0, 1⟩ = true ∧
    presumedFair .mandatory 0 1 = true := by
  decide

/-- Art. 4(5) as amended by Directive 2025/1: insurance resolution excludes the mandatory bid
    only from 30 January 2027. -/
theorem irrd_dates :
    mandatoryBidRequired 3000 ⟨2026, 12, 11⟩ ⟨⟨5000, 0, 10000⟩, false, some .irrd⟩ = true ∧
    mandatoryBidRequired 3000 ⟨2027, 1, 30⟩ ⟨⟨5000, 0, 10000⟩, false, some .irrd⟩ = false := by
  decide

end EuLaw.Company.TakeoverBids
