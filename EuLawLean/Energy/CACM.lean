import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Voting
import EuLawLean.Energy.Electricity

/-!
# Commission Regulation (EU) 2015/1222: guideline on capacity allocation and congestion management (CACM)

Source: Commission Regulation (EU) 2015/1222 of 24 July 2015 establishing a guideline on capacity
allocation and congestion management, OJ L 197, 25.7.2015, p. 24
(ELI: <http://data.europa.eu/eli/reg/2015/1222/oj>), consolidated version 02015R1222-20210315
retrieved from CELLAR (84 articles in force, none deleted). The only amending act recorded by
CELLAR is Commission Implementing Regulation (EU) 2021/280 of 22 February 2021 (OJ L 62,
23.2.2021, p. 24), which replaced Art. 9 (approval of terms and conditions or methodologies,
references to Regulation (EU) 2019/942); it is included in the consolidated version, and no later
amending act is recorded. Pending proposals were not checked against their text; none is
modelled.

The Regulation still refers to Regulation (EC) No 714/2009 (repealed and replaced by Regulation
(EU) 2019/943); the references are kept as written and not re-mapped here.

## Checked figures and rules (against the text; corrections to the brief)

* Art. 84: entry into force on the twentieth day following publication (25 July 2015), that is
  14 August 2015 (also stated in C-394/21 and C-648/18).
* Art. 4(1), (2): NEMOs designated by four months after entry into force, for an initial term of
  four years (the four years are the initial term only; renewal is not regulated).
* Art. 4(5): notice two months before starting coupling in another Member State; Art. 4(8):
  revocation is mandatory if compliance is not restored within six months of notification;
  Art. 4(9): suspension by a host authority is discretionary after three months.
* Art. 5(1): an existing national legal monopoly is notified within two months after entry into
  force; the Member State may then refuse more than one NEMO per bidding zone.
* Art. 9 (as replaced by Regulation 2021/280): the approver is the Agency (Art. 9(6)), all
  regulatory authorities of the region (Art. 9(7)) or each regulatory authority (Art. 9(8)); the
  decision is due within six months of receipt by the Agency or the last authority concerned,
  the period beginning on the following day (Art. 9(10)); the Agency decides within six months
  where the authorities disagree or on referral (Art. 9(11)); amendment requests: amended
  proposal within two months, decision within two months, Agency fallback within six months
  (Art. 9(12)). The approval and amendment rules are in Art. 9(10) to (13); Art. 10 concerns
  day-to-day management.
* Art. 9(2): Union-level qualified majority of 55 % of the Member States and 65 % of the Union
  population, blocking minority of at least four Member States. Art. 9(3): regional qualified
  majority of 72 % of the Member States concerned and 65 % of the region's population for regions
  of more than five Member States, consensus otherwise and for NEMOs.
* Art. 9(9): forwarding to the Agency within one week; Agency opinion within three months.
* Art. 12(1): consultation of at least one month.
* Arts. 15 to 29: capacity calculation regions by three months, generation and load data and
  common grid model methodologies by ten months, common capacity calculation methodology ten
  months after the approval of the regions, flow-based approach by default (Art. 20(1), (7)),
  available margins (Art. 29(7)(e)) and coordinated NTC (Art. 29(8)(e)).
* Arts. 32 to 34: proposal within 15 months of the launch decision, agreement within six months
  of receipt, regulators may require amendments within three months, scenarios over ten years
  from the year after the launch, Agency assessment every three years, technical report within
  nine months covering the last three full calendar years.
* Arts. 46, 47, 43(2): capacity published by 11:00 day-ahead, gate opening at the latest 11:00,
  gate closure at noon, late capacity notice one hour and delivery 30 minutes before gate
  closure, scheduled exchange information by 15:30.
* Arts. 58, 59, 63: intraday capacity 15 minutes before gate opening; intraday cross-zonal gate
  closure at most one hour before the market time unit; regional auctions stop continuous
  trading for at most 10 minutes.
* Arts. 69 to 72: day-ahead firmness deadline not shorter than half an hour before gate
  closure; intraday capacity firm once allocated; reimbursement or compensation under
  Art. 72(3).
* Arts. 68(8), 73(3): congestion income transferred within two weeks of settlement and
  distributed within one week of the transfer.
* Arts. 73 to 80: Art. 73 is congestion income and Art. 74 redispatching and countertrading cost
  sharing; cost recovery proper is Arts. 75 to 80, with the common cost key of Art. 80(3)
  (one eighth equally per country, five eighths by consumption, two eighths equally per NEMO).

## Case law (operative parts read on CELLAR in this run)

* C-394/21 Bursa Română de Mărfuri (2 March 2023): Regulation 2019/943 read with Directive
  2009/72 does not preclude maintaining a national legal monopoly for day-ahead and intraday
  intermediation services, provided that it existed at the entry into force of Regulation
  2015/1222, in accordance with its Art. 5 (`monopolyMayBeMaintained`).
* C-347/16 Balgarska energiyna borsa (26 October 2017): Art. 1(3) of Regulation 2015/1222 does
  not preclude national legislation limiting the number of holders of electricity transmission
  licences for a territory (context only, nothing to compute).
* C-648/18 Hidroelectrica (17 September 2020), para. 26: events before 14 August 2015 fall
  outside the temporal scope of the Regulation (`temporallyApplicable`).

## Assumptions

* "By N months after the entry into force" and the other periods are computed with Regulation
  1182/71 (Art. 3): the period runs from the day after the event and a deadline falling on a
  Saturday, Sunday or listed holiday moves to the next working day (so the Art. 15(1) deadline of
  Saturday 14 November 2015 becomes Monday 16 November 2015 with no holidays).
* Arts. 37(5), 41(2), 54(2) and 16(6) still speak of approval by "regulatory authorities"; the
  approval route follows Art. 9(6) as replaced by Regulation 2021/280 (the Agency).
* Art. 9(2): the ballot lists every Member State (one vote each, split internally as Art. 9(2)
  says); the 65 % is of the Union population, given as a parameter. As in the Council model
  (`Institutions.Voting`), every Member State not in favour counts towards the blocking minority.
* Art. 9(3): "consensus" is read as no Member State against and at least one in favour; for the
  articles excepted from qualified majority voting (Arts. 43(1), 44, 56(1), 63, 74(1)) no rule is
  stated and consensus is assumed.
* Art. 9(11): the start of the Agency's six months is not stated; it is the referral date, a
  parameter. Art. 9(11) is applied only to approvals by several authorities (Art. 9(7)).
* Art. 5(1): whether a late notification forfeits the right to refuse further NEMOs is not decided
  by the text or by C-394/21; the model treats timely notification as a separate input
  (`monopolyMayBeMaintained` takes both conditions, `mayRefuseFurtherNemos` the notification too).
* Times of day are minutes relative to 00:00 market time (CET or CEST, Art. 2(15)) on the delivery
  day, as integers; "after the firmness deadline" includes the deadline itself.
* Art. 59(3): "at most one hour before" bounds the distance between gate closure and the start of
  the market time unit at 60 minutes; gate closure is not after that start.
* Art. 72(3)(c): the "price difference" is taken in the direction of the curtailed capacity
  (destination zone price minus origin zone price) and may be negative; the text sets no floor.
* Art. 80(3): the two-eighths NEMO pot gets the remainder so that the three pots sum exactly to
  the common cost; each participating NEMO is counted once whatever the number of Member States
  in which it is active.
* Art. 83(1): "until 31 December 2017" is inclusive, so the requirements apply in Ireland and
  Northern Ireland from 1 January 2018.
* Qualitative duties (criteria of Art. 6, objectives of Arts. 38 and 51, methodology content of
  Arts. 21 to 25, 33, 74) are Boolean inputs; those articles are partly covered.

Not modelled: definitions beyond Art. 2(5) (Art. 2), objectives (Art. 3), confidentiality
(Art. 13), stakeholder involvement (Art. 11), the content of the individual grid models and
scenarios (Arts. 18, 19, 28), redispatching pricing (Art. 35(5), (6)), products (Arts. 40, 53)
beyond deadlines, explicit allocation details (Arts. 65 to 67), monitoring content (Art. 82(2)),
the methodologies adopted under the Regulation (ACER and NRA decisions).
-/

namespace EuLaw.Energy.CACM

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates and scope -/

/-- Publication in the Official Journal (OJ L 197, 25.7.2015, p. 24), relevant for Art. 84. -/
def publication : Date := ⟨2015, 7, 25⟩

/-- Art. 84: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2015, 8, 14⟩

/-- Art. 84 computed with the shared Official Journal rule (twentieth day following publication). -/
theorem entryIntoForce_eq :
    Institutions.OfficialJournal.entryIntoForce publication none = entryIntoForce := by
  decide

/-- Art. 84 (C-648/18, para. 26): the Regulation applies to events from its entry into force. -/
def temporallyApplicable (event : Date) : Bool := decide (entryIntoForce ≤ event)

/-- Art. 1(2): the Regulation applies to all transmission systems and interconnections, except
    island systems not connected with other systems via interconnections. -/
def inScope (island interconnected : Bool) : Bool := !island || interconnected

/-- Art. 1(4) and (5): Swiss participation in single day-ahead and intraday coupling requires
    national implementation of the main Union provisions, an intergovernmental agreement and a
    Commission decision based on an Agency opinion. -/
def swissParticipation (lawImplemented agreement commissionDecision : Bool) : Bool :=
  lawImplemented && agreement && commissionDecision

/-- Art. 83(1): the requirements apply in Ireland and Northern Ireland from 1 January 2018, except
    Arts. 4, 5 and 6 (and participation in developing methodologies), which apply on the general
    deadlines. -/
def appliesInIreland (article : Nat) (d : Date) : Bool :=
  article == 4 || article == 5 || article == 6 || decide ((⟨2017, 12, 31⟩ : Date) < d)

/-- Day number on which a period of `n` months from the entry into force ends (Regulation 1182/71
    Art. 3); used for "by N months after the entry into force" in Arts. 4(1), 7(3), 15(1), 16(1),
    17(1), 36(3), 37(1), 37(5), 40(1), 41(1), 43(1), 44, 53(1), 54(1), 55(3), 59(1), 63(1), 69,
    73(1) and 82(3). -/
def eifDeadline (hol : List Date) (n : Nat) : Nat := periodEnd hol entryIntoForce (.months n)

/-- The same deadline as a date (Arts. 4(1) to 82(3), see `eifDeadline`). -/
def eifDeadlineDate (hol : List Date) (n : Nat) : Date := Date.ofDays (eifDeadline hol n)

/-- Helper for Arts. 4(1) to 82(3): a deadline counted in more months never ends before the
    calendar end of the period. -/
theorem eifDeadline_ge (hol : List Date) (n : Nat) :
    (entryIntoForce.addMonths n).toDays ≤ eifDeadline hol n :=
  lastDay_le_periodEnd hol entryIntoForce (.months n)

/-- Art. 2(5): net position, the netted sum of exports and imports of a bidding zone for a market
    time unit (MWh). -/
def netPosition (exports imports : Int) : Int := exports - imports

/-! ## Art. 9: terms and conditions or methodologies -/

/-- Art. 9(6) to (8): who approves. -/
inductive Route where
  /-- Art. 9(6): the Agency. -/
  | agency
  /-- Art. 9(7): all regulatory authorities of the region concerned. -/
  | allRegionNRAs
  /-- Art. 9(8): each regulatory authority or competent authority individually. -/
  | eachNRA
  deriving DecidableEq, Repr

/-- The terms and conditions or methodologies listed in Art. 9(6), (7) and (8). -/
inductive Methodology where
  /-- Art. 9(6)(a), Art. 7(3). -/
  | mcoPlan
  /-- Art. 9(6)(b), Art. 15(1). -/
  | capacityCalculationRegions
  /-- Art. 9(6)(c), Art. 16(1). -/
  | generationLoadData
  /-- Art. 9(6)(d), Art. 17(1). -/
  | commonGridModel
  /-- Art. 9(6)(e), Art. 21(4). -/
  | harmonisedCapacityCalculation
  /-- Art. 9(6)(f), Art. 36(3). -/
  | backUp
  /-- Art. 9(6)(g), Art. 37(1) and (5). -/
  | algorithm
  /-- Art. 9(6)(h), Arts. 40 and 53. -/
  | products
  /-- Art. 9(6)(i), Arts. 41(1) and 54(2). -/
  | maxMinPrices
  /-- Art. 9(6)(j), Art. 55(1) and (3). -/
  | intradayCapacityPricing
  /-- Art. 9(6)(k), Art. 59(1). -/
  | intradayGateTimes
  /-- Art. 9(6)(l), Art. 69. -/
  | firmnessDeadline
  /-- Art. 9(6)(m), Art. 73(1). -/
  | congestionIncome
  /-- Art. 9(7)(a), Art. 20(2). -/
  | capacityCalculation
  /-- Art. 9(7)(b), Art. 20(2) to (7). -/
  | flowBasedDecisions
  /-- Art. 9(7)(c), Art. 35(1). -/
  | redispatchingCountertrading
  /-- Art. 9(7)(d), Arts. 43(1) and 56(1). -/
  | scheduledExchanges
  /-- Art. 9(7)(e), Art. 44. -/
  | fallback
  /-- Art. 9(7)(f), Art. 63(1). -/
  | regionalAuctions
  /-- Art. 9(7)(g), Art. 64(2). -/
  | explicitAllocation
  /-- Art. 9(7)(h), Art. 74(1). -/
  | costSharing
  /-- Art. 9(8)(a), Art. 4(2), (8), (9). -/
  | nemoDesignation
  /-- Art. 9(8)(b), Art. 5(1). -/
  | nemoFees
  /-- Art. 9(8)(c), Art. 32(1)(d). -/
  | singleZoneReview
  /-- Art. 9(8)(d), Arts. 45 and 57. -/
  | multiNemoArrangements
  /-- Art. 9(8)(e), Arts. 75 to 79. -/
  | cacmCosts
  /-- Art. 9(8)(f), Art. 80(4). -/
  | regionalCostSharing
  deriving DecidableEq, Repr

/-- Art. 9(6) to (8): approval route of each methodology (and of its amendments). -/
def Methodology.route : Methodology → Route
  | .mcoPlan | .capacityCalculationRegions | .generationLoadData | .commonGridModel
  | .harmonisedCapacityCalculation | .backUp | .algorithm | .products | .maxMinPrices
  | .intradayCapacityPricing | .intradayGateTimes | .firmnessDeadline | .congestionIncome =>
    .agency
  | .capacityCalculation | .flowBasedDecisions | .redispatchingCountertrading
  | .scheduledExchanges | .fallback | .regionalAuctions | .explicitAllocation | .costSharing =>
    .allRegionNRAs
  | .nemoDesignation | .nemoFees | .singleZoneReview | .multiNemoArrangements | .cacmCosts
  | .regionalCostSharing => .eachNRA

/-- Deadlines in months from the entry into force: Arts. 4(1) (4), 7(3) (8), 15(1) (3),
    16(1) and 17(1) (10), 36(3), 37(5), 40(1), 41(1), 53(1), 54(1) and 63(1) (18), 43(1), 44,
    56(1), 59(1) and 69 (16), 55(3) (24), 73(1) (12). -/
def Methodology.eifMonths : Methodology → Option Nat
  | .nemoDesignation => some 4
  | .mcoPlan => some 8
  | .capacityCalculationRegions => some 3
  | .generationLoadData | .commonGridModel => some 10
  | .backUp | .algorithm | .products | .maxMinPrices | .regionalAuctions => some 18
  | .intradayCapacityPricing => some 24
  | .intradayGateTimes | .firmnessDeadline | .scheduledExchanges | .fallback => some 16
  | .congestionIncome => some 12
  | _ => none

/-- Deadlines in months from the approval of the capacity calculation regions: Art. 20(2) (10),
    Art. 35(1) (16), Art. 74(1) (16). -/
def Methodology.ccrMonths : Methodology → Option Nat
  | .capacityCalculation => some 10
  | .redispatchingCountertrading | .costSharing => some 16
  | _ => none

/-- Art. 9(6): every Agency-approved methodology except the harmonised capacity calculation
    methodology of Art. 21(4) has a deadline counted from the entry into force. -/
theorem agency_has_eif_deadline (m : Methodology) (h : m.route = .agency)
    (h2 : m ≠ .harmonisedCapacityCalculation) : m.eifMonths.isSome = true := by
  cases m <;> simp_all [Methodology.route, Methodology.eifMonths]

/-- Who takes the decision (Art. 9(6) to (8), (11)). -/
inductive Decider where
  /-- The Agency. -/
  | agency
  /-- All regulatory authorities of the region, jointly. -/
  | regionNRAs
  /-- The individual regulatory authority. -/
  | nra
  deriving DecidableEq, Repr

/-- Art. 9(10) and (11): the Agency decides on Art. 9(6) items; for Art. 9(7) items it takes over
    if the authorities did not agree within the period, or on their joint request or the
    Agency's request under Art. 5(3) of Regulation 2019/942 (`referral`). -/
def decider : Route → (agreedInTime referral : Bool) → Decider
  | .agency, _, _ => .agency
  | .eachNRA, _, _ => .nra
  | .allRegionNRAs, agreed, referral => if agreed && !referral then .regionNRAs else .agency

/-- Art. 9(10): the last of several receipts (the period runs from receipt by the last
    regulatory authority concerned). -/
def latestReceipt : Date → List Date → Date
  | d, [] => d
  | d, r :: rs => latestReceipt (if d.toDays < r.toDays then r else d) rs

/-- Helper for Art. 9(10): the last receipt is not before the first one considered. -/
theorem le_latestReceipt (d : Date) (rs : List Date) :
    d.toDays ≤ (latestReceipt d rs).toDays := by
  induction rs generalizing d with
  | nil => exact Nat.le_refl _
  | cons r rs ih =>
    by_cases h : d.toDays < r.toDays
    · simp only [latestReceipt, h, ↓reduceIte]; exact Nat.le_trans (Nat.le_of_lt h) (ih r)
    · simp only [latestReceipt, h, ↓reduceIte]; exact ih d

/-- Art. 9(10): the last receipt is not before any receipt. -/
theorem mem_le_latestReceipt (d : Date) (rs : List Date) (r : Date) (hr : r ∈ rs) :
    r.toDays ≤ (latestReceipt d rs).toDays := by
  induction rs generalizing d with
  | nil => cases hr
  | cons x xs ih =>
    simp only [latestReceipt]
    rcases List.mem_cons.mp hr with h | h
    · subst h
      by_cases hc : d.toDays < r.toDays
      · simp only [hc, ↓reduceIte]; exact le_latestReceipt r xs
      · simp only [hc, ↓reduceIte]; exact Nat.le_trans (by omega) (le_latestReceipt d xs)
    · exact ih _ h

/-- Art. 9(10): day number by which the Agency or the regulatory authorities decide: six months,
    the period beginning on the day following receipt by the Agency or the last authority. -/
def decisionDeadline (hol : List Date) (firstReceipt : Date) (others : List Date) : Nat :=
  periodEnd hol (latestReceipt firstReceipt others) (.months 6)

/-- Art. 9(10): the deadline is never earlier than six calendar months after the last receipt. -/
theorem decisionDeadline_ge (hol : List Date) (d : Date) (rs : List Date) :
    ((latestReceipt d rs).addMonths 6).toDays ≤ decisionDeadline hol d rs :=
  lastDay_le_periodEnd hol _ (.months 6)

/-- Art. 9(11) and (12): the Agency decides within six months of the referral. -/
def agencyDecisionDeadline (hol : List Date) (referral : Date) : Nat :=
  periodEnd hol referral (.months 6)

/-- Art. 9(12): an amended proposal is due within two months of the request. -/
def amendedProposalDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 2)

/-- Art. 9(12): the decision on the amended proposal is due within two months of submission. -/
def amendedDecisionDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months 2)

/-- Art. 9(12): the two two-month steps in order: the decision deadline on an amended proposal
    submitted on the last day is not before the submission deadline. -/
theorem amendment_steps_in_order (hol : List Date) (request : Date) :
    amendedProposalDeadline hol request ≤
      amendedDecisionDeadline hol (Date.ofDays (amendedProposalDeadline hol request)) := by
  have h1 := lastDay_le_periodEnd hol (Date.ofDays (amendedProposalDeadline hol request))
    (.months 2)
  have h2 := Date.toDays_le_addMonths (Date.ofDays_valid (amendedProposalDeadline hol request)) 2
  have h3 := (Date.ofDays_spec (amendedProposalDeadline hol request)).2
  simp only [Period.lastDay] at h1
  unfold amendedDecisionDeadline
  omega

/-- Art. 9(9): proposals under Art. 9(7) are sent to the Agency within one week of their
    submission to the regulatory authorities. -/
def forwardToAgencyDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.weeks 1)

/-- Art. 9(9): the Agency's opinion, when requested, is due within three months. -/
def agencyOpinionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 12(1): a consultation lasts not less than one month. -/
def consultationLongEnough (start close : Date) : Bool :=
  decide ((start.addMonths 1).toDays ≤ close.toDays)

/-! ### Art. 9(2) and (3): voting of TSOs and NEMOs -/

/-- Art. 9(2): Union-level qualified majority: TSOs or NEMOs representing at least 55 % of the
    Member States and Member States with at least 65 % of the Union population; it is deemed
    attained if those not in favour represent fewer than four Member States. -/
def unionQualifiedMajority (b : Institutions.Ballot) (unionPop : Nat) : Bool :=
  (100 * Institutions.yesCount b ≥ 55 * Institutions.members b &&
      100 * Institutions.yesPop b ≥ 65 * unionPop) ||
    Institutions.members b - Institutions.yesCount b < 4

/-- Art. 9(3): consensus, read as no Member State against and at least one in favour. -/
def consensus (b : Institutions.Ballot) : Bool :=
  Institutions.againstCount b == 0 && Institutions.yesCount b ≥ 1

/-- Art. 9(3): regional qualified majority: 72 % of the Member States concerned and 65 % of the
    region's population; deemed attained unless those not in favour reach the minimum number
    representing more than 35 % of the population plus one Member State. -/
def regionalQualifiedMajority (b : Institutions.Ballot) : Bool :=
  (100 * Institutions.yesCount b ≥ 72 * Institutions.members b &&
      100 * Institutions.yesPop b ≥ 65 * Institutions.totalPop b) ||
    Institutions.members b - Institutions.yesCount b < Institutions.minBlockers b + 1

/-- Art. 9(3): TSO decision on an Art. 9(7) proposal: consensus, or failing agreement a regional
    qualified majority in regions of more than five Member States, except for Arts. 43(1), 44,
    56(1), 63 and 74(1) (`excepted`). -/
def regionalTsoDecision (b : Institutions.Ballot) (excepted : Bool) : Bool :=
  consensus b || (Institutions.members b > 5 && !excepted && regionalQualifiedMajority b)

/-- Art. 9(3): fewer than four Member States not in favour always yields a Union-level
    qualified majority (Art. 9(2)). -/
theorem union_no_blocking_minority (b : Institutions.Ballot) (p : Nat)
    (h : Institutions.members b - Institutions.yesCount b < 4) :
    unionQualifiedMajority b p = true := by
  simp [unionQualifiedMajority, h]

/-- Art. 9(3): in a region of five Member States or fewer one objection blocks the decision. -/
theorem small_region_needs_consensus (b : Institutions.Ballot) (e : Bool)
    (h : Institutions.members b ≤ 5) (hc : consensus b = false) :
    regionalTsoDecision b e = false := by
  simp [regionalTsoDecision, hc]
  intro h'; omega

/-! ## Arts. 4 to 6: NEMOs -/

/-- Art. 4(1): NEMOs designated by four months after the entry into force. -/
def designationDeadline (hol : List Date) : Date := eifDeadlineDate hol 4

/-- Art. 4(2): end of the initial term of four years of a designation. -/
def initialTermEnd (designation : Date) : Date := designation.addMonths 48

/-- Art. 4(2): the initial term is never shorter than its starting date. -/
theorem initialTerm_after (d : Date) (hd : d.Valid) : d.toDays ≤ (initialTermEnd d).toDays :=
  Date.toDays_le_addMonths hd 48

/-- Art. 6(1)(a) to (j): designation criteria (the qualitative assessments are inputs). -/
structure Applicant where
  /-- Art. 6(1)(a): adequate resources, or proof of availability before taking up tasks. -/
  resources : Bool
  /-- Art. 6(1)(b): open access to information. -/
  openInformation : Bool
  /-- Art. 6(1)(c): cost-efficient, separate accounts for MCO functions. -/
  costEfficientSeparateAccounts : Bool
  /-- Art. 6(1)(d): adequate business separation. -/
  businessSeparation : Bool
  /-- Art. 6(1)(e): only relevant for a national legal monopoly. -/
  monopolyFeesNotUsedAbroad : Bool
  /-- Whether the applicant would be designated as a national legal monopoly (Art. 6(1)(e)). -/
  isMonopoly : Bool
  /-- Art. 6(1)(f): non-discriminatory treatment. -/
  nonDiscrimination : Bool
  /-- Art. 6(1)(g): market surveillance. -/
  surveillance : Bool
  /-- Art. 6(1)(h): transparency and confidentiality agreements. -/
  confidentiality : Bool
  /-- Art. 6(1)(i): clearing and settlement. -/
  clearing : Bool
  /-- Art. 6(1)(j): communication with TSOs. -/
  communication : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): all criteria are met; point (e) applies only to a national legal monopoly. -/
def Applicant.meetsCriteria (a : Applicant) : Bool :=
  a.resources && a.openInformation && a.costEfficientSeparateAccounts && a.businessSeparation &&
    (!a.isMonopoly || a.monopolyFeesNotUsedAbroad) && a.nonDiscrimination && a.surveillance &&
    a.confidentiality && a.clearing && a.communication

/-- Art. 4(4): a designation may be refused only if the Art. 6 criteria are not met or under
    Art. 5(1). -/
def refusalLawful (a : Applicant) (art5Refusal : Bool) : Bool := !a.meetsCriteria || art5Refusal

/-- Art. 4(4): a compliant applicant outside Art. 5(1) must be designated. -/
theorem compliant_must_be_designated (a : Applicant) (h : a.meetsCriteria = true) :
    refusalLawful a false = false := by
  simp [refusalLawful, h]

/-- Art. 5(1): day number of the deadline for notifying an existing national legal monopoly
    (two months after the entry into force). -/
def monopolyNotificationDeadline (hol : List Date) : Nat := eifDeadline hol 2

/-- Art. 5(2): a national legal monopoly exists where national law expressly allows no more than
    one entity to carry out day-ahead and intraday trading services. -/
def nationalLegalMonopoly (maxEntitiesByLaw : Option Nat) : Bool :=
  match maxEntitiesByLaw with
  | some n => n ≤ 1
  | none => false

/-- Art. 5(1) as read in C-394/21: a national legal monopoly may be maintained if it existed at
    the entry into force (14 August 2015). -/
def monopolyMayBeMaintained (establishedOn : Date) (maxEntitiesByLaw : Option Nat) : Bool :=
  nationalLegalMonopoly maxEntitiesByLaw && decide (establishedOn ≤ entryIntoForce)

/-- Art. 5(1): refusal of more than one NEMO per bidding zone requires an existing monopoly and,
    in this model, notification to the Commission by the Art. 5(1) deadline. -/
def mayRefuseFurtherNemos (hol : List Date) (establishedOn : Date)
    (maxEntitiesByLaw : Option Nat) (notified : Option Date) : Bool :=
  monopolyMayBeMaintained establishedOn maxEntitiesByLaw &&
    match notified with
    | some n => decide (n.toDays ≤ monopolyNotificationDeadline hol)
    | none => false

/-- Art. 4(6) and Art. 5(1), third subparagraph: grounds invoked to refuse cross-border trading
    services of a NEMO designated in another Member State. -/
inductive RefusalGround where
  /-- Art. 4(6)(a): national legal monopoly in the Member State of delivery. -/
  | deliveryMonopoly
  /-- Art. 4(6)(b): established technical obstacles. -/
  | technicalObstacles
  /-- Art. 4(6)(c): incompatible trading rules. -/
  | incompatibleRules
  /-- Art. 4(6)(d): the NEMO is a national legal monopoly where designated. -/
  | homeMonopoly
  /-- Art. 5(1), third subparagraph: protection of existing power exchanges from competition. -/
  | protectExistingExchanges
  deriving DecidableEq, Repr

/-- Art. 4(6) and Art. 5(1): valid refusal grounds. -/
def RefusalGround.valid : RefusalGround → Bool
  | .protectExistingExchanges => false
  | _ => true

/-- Art. 4(7): for grounds (b) and (c) the refusal must say how and by when the obstacle can be
    overcome. -/
def RefusalGround.needsRemedyPlan : RefusalGround → Bool
  | .technicalObstacles | .incompatibleRules => true
  | _ => false

/-- Art. 4(5), second subparagraph: notice to the host authority two months before commencing
    single day-ahead or intraday coupling there. -/
def crossBorderNoticeInTime (notice start : Date) : Bool :=
  decide ((notice.addMonths 2).toDays ≤ start.toDays)

/-- Art. 4(8): the designation must be revoked if compliance is not restored within six months
    of the notification of the failure (mandatory). -/
def revocationRequired (hol : List Date) (notified : Date) (restored : Option Date) : Bool :=
  match restored with
  | none => true
  | some r => decide (periodEnd hol notified (.months 6) < r.toDays)

/-- Art. 4(9): a host authority may (discretion) suspend a NEMO not designated there if compliance
    is not restored within three months of notification. -/
def suspensionPermitted (hol : List Date) (notified : Date) (restored : Option Date) : Bool :=
  match restored with
  | none => true
  | some r => decide (periodEnd hol notified (.months 3) < r.toDays)

/-! ## Art. 7: MCO plan -/

/-- Art. 7(3): the implementation timescale in the MCO plan is not longer than 12 months. -/
def mcoTimescaleOk (months : Nat) : Bool := months ≤ 12

/-! ## Arts. 14 to 31: capacity calculation -/

/-- Art. 14(3): the day-ahead information update may not start before 15:00 market time two days
    before delivery (minutes relative to 00:00 of the delivery day). -/
def infoUpdateEarliest : Int := -2 * 1440 + 15 * 60

/-- Art. 14(3): an information update starting at minute `t` is allowed. -/
def infoUpdateAllowed (t : Int) : Bool := decide (infoUpdateEarliest ≤ t)

/-- Art. 15(2)(b): each bidding zone border is assigned to exactly one capacity calculation
    region (`assignment` pairs border and region). -/
def bordersAssignedOnce (borders : List Nat) (assignment : List (Nat × Nat)) : Bool :=
  borders.all fun b => (assignment.filter (fun p => p.1 == b)).length == 1

/-- Art. 15(3): flow-based regions must merge when the cumulative conditions are met. -/
def mustMerge (bothFlowBased directlyLinked sameCouplingArea moreEfficient : Bool) : Bool :=
  bothFlowBased && directlyLinked && sameCouplingArea && moreEfficient

/-- Art. 16(6): ENTSO for Electricity publishes the lists within two months of approval. -/
def dataListsDeadline (hol : List Date) (approval : Date) : Nat :=
  periodEnd hol approval (.months 2)

/-- Capacity calculation approach (Art. 2(8), (9), Art. 20). -/
inductive Approach where
  /-- Flow-based approach. -/
  | flowBased
  /-- Coordinated net transmission capacity approach. -/
  | cntc
  deriving DecidableEq, Repr

/-- Art. 20(1) and (7): flow-based is the default; the coordinated NTC approach requires a joint
    request with a demonstration of no greater efficiency and approval, and is not available in
    the regions of Art. 20(2) to (4). -/
def approachLawful (a : Approach) (regionOfParas2to4 demonstrated approved : Bool) : Bool :=
  match a with
  | .flowBased => true
  | .cntc => !regionOfParas2to4 && demonstrated && approved

/-- Art. 20(2): day number of the deadline for the common capacity calculation methodology, ten
    months after the approval of the capacity calculation regions. -/
def ccmDeadline (hol : List Date) (ccrApproval : Date) : Nat :=
  periodEnd hol ccrApproval (.months 10)

/-- Art. 20(3): the TSOs of the region including Italy may extend their flow-based proposal
    deadline up to six months after Switzerland joins single day-ahead coupling. -/
def italyExtensionDeadline (hol : List Date) (swissJoins : Date) : Nat :=
  periodEnd hol swissJoins (.months 6)

/-- Art. 20(4): flow-based proposal of at least Croatia, Romania, Bulgaria and Greece within six
    months after all South East Europe Energy Community Contracting Parties participate in single
    day-ahead coupling; implementation within two years of that participation. -/
def seeDeadlines (hol : List Date) (participation : Date) : Nat × Nat :=
  (periodEnd hol participation (.months 6), periodEnd hol participation (.years 2))

/-- Art. 20(5): a proposal for a common cross-regional flow-based methodology within six months
    of two adjacent regions implementing the flow-based approach. -/
def crossRegionalProposalDeadline (hol : List Date) (implementation : Date) : Nat :=
  periodEnd hol implementation (.months 6)

/-- Art. 20(5): cross-regional flow-based implementation within 12 months (day-ahead) or
    18 months (intraday) of the regional flow-based implementation. -/
def crossRegionalImplementationMonths (intraday : Bool) : Nat := if intraday then 18 else 12

/-- Art. 20(8): a new approach is run in parallel with market participants for at least six
    months. -/
def parallelRunOk (months : Nat) : Bool := months ≥ 6

/-- Art. 21(4): date by which all regions use a harmonised capacity calculation methodology. -/
def harmonisationDate : Date := ⟨2020, 12, 31⟩

/-- Art. 23(3): kinds of allocation constraints. -/
inductive ConstraintKind where
  /-- Art. 23(3)(a): needed for operational security, not efficiently transformable into
      maximum flows. -/
  | securityNotTransformable
  /-- Art. 23(3)(b): intended to increase economic surplus. -/
  | surplusIncreasing
  /-- Any other constraint. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 23(3): only the two listed kinds of allocation constraints may be applied. -/
def ConstraintKind.allowed : ConstraintKind → Bool
  | .other => false
  | _ => true

/-- Art. 29(7)(e): a critical network element with its maximum flow, adjusted reference flow
    (Art. 29(7)(d)), reliability margin and flow from previously allocated capacity (MW). -/
structure CriticalElement where
  /-- Maximum flow (Art. 29(7)(a)). -/
  fmax : Int
  /-- Adjusted flow assuming no cross-zonal exchanges in the region (Art. 29(7)(d)). -/
  fref : Int
  /-- Reliability margin (Arts. 22 and 29(7)(e)). -/
  frm : Int
  /-- Flow from previously allocated cross-zonal capacity (Art. 29(7)(c)). -/
  faac : Int
  deriving DecidableEq, Repr

/-- Art. 29(7)(e): available margin = maximum flow minus adjusted flow, reliability margin and
    flows from previously allocated capacity (before remedial actions, Art. 29(7)(f)). -/
def CriticalElement.ram (c : CriticalElement) : Int := c.fmax - c.fref - c.frm - c.faac

/-- Art. 29(7)(e): a larger reliability margin never increases the available margin. -/
theorem ram_antitone_frm (c : CriticalElement) (x : Int) (h : c.frm ≤ x) :
    ({ c with frm := x } : CriticalElement).ram ≤ c.ram := by
  show c.fmax - c.fref - x - c.faac ≤ c.fmax - c.fref - c.frm - c.faac
  omega

/-- Art. 29(8)(e): coordinated NTC = maximum power exchange adjusted for the reliability margin
    and previously allocated capacity (MW). -/
def ntc (maxExchange rm aac : Int) : Int := maxExchange - rm - aac

/-- Art. 29(8)(e): with non-negative margins the NTC never exceeds the maximum exchange. -/
theorem ntc_le_max (m rm aac : Int) (h1 : 0 ≤ rm) (h2 : 0 ≤ aac) : ntc m rm aac ≤ m := by
  unfold ntc; omega

/-- Art. 26 with Art. 16(8) of Regulation 2019/943 (`Electricity.meetsMinimum`): after validation,
    the available margin is at least 70 % of the maximum flow. -/
def ramMeetsMinimum (c : CriticalElement) : Bool :=
  Electricity.meetsMinimum c.ram.toNat c.fmax.toNat

/-- Art. 26(3): reasons for a TSO reducing cross-zonal capacity during validation. -/
inductive ReductionReason where
  /-- Operational security. -/
  | operationalSecurity
  /-- Any other reason, such as relieving internal congestion for commercial reasons. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 26(3): reductions during validation only for reasons of operational security. -/
def ReductionReason.allowed : ReductionReason → Bool
  | .operationalSecurity => true
  | .other => false

/-- Art. 26(5): the coordinated capacity calculator reports reductions every three months. -/
def nextReductionReport (last : Date) : Date := last.addMonths 3

/-- Art. 27(1): the merging process is organised within six months after the later of the
    decisions on the methodologies of Arts. 16 and 17. -/
def mergingProcessDeadline (hol : List Date) (gldpm cgmm : Date) : Nat :=
  periodEnd hol (latestReceipt gldpm [cgmm]) (.months 6)

/-- Art. 27(2): coordinated capacity calculators set up within four months of the decision on
    the capacity calculation methodology (Arts. 20 and 21). -/
def cccSetupDeadline (hol : List Date) (ccmDecision : Date) : Nat :=
  periodEnd hol ccmDecision (.months 4)

/-- Art. 27(4): the inputs are reviewed at least once a year. -/
def annualReviewOk (last next : Date) : Bool := decide (next.toDays ≤ (last.addMonths 12).toDays)

/-- Art. 21(4): the transition proposal is due within 12 months after two regions implement a
    common methodology under Art. 20(5). -/
def harmonisationProposalDeadline (hol : List Date) (secondImplementation : Date) : Nat :=
  periodEnd hol secondImplementation (.months 12)

/-- Art. 31(1) and (2): the biennial report on capacity calculation and allocation, first due
    two years after the entry into force, then every second year if the Agency requests it. -/
def biennialReportDue (hol : List Date) (k : Nat) : Nat := eifDeadline hol (24 * (k + 1))

/-- Art. 35(1) and (3): redispatching and countertrading methodology within 16 months and the
    harmonisation report within 26 months of the approval of the regions. -/
def redispatchingDeadlines (hol : List Date) (ccrApproval : Date) : Nat × Nat :=
  (periodEnd hol ccrApproval (.months 16), periodEnd hol ccrApproval (.months 26))

/-- Art. 74(7): further harmonisation of the cost sharing methodologies between regions by
    31 December 2018. -/
def costSharingHarmonisationDate : Date := ⟨2018, 12, 31⟩

/-! ## Arts. 32 to 34: bidding zone review -/

/-- Art. 32(1): who may launch a review. -/
inductive Launcher where
  /-- Art. 32(1)(a): the Agency (Art. 34(7)). -/
  | agency
  /-- Art. 32(1)(b): several regulatory authorities on an Agency recommendation. -/
  | severalNRAs
  /-- Art. 32(1)(c): TSOs of a capacity calculation region with all concerned TSOs. -/
  | ccrTSOs
  /-- Art. 32(1)(d): a single regulatory authority or TSO (TSO with NRA approval). -/
  | single
  /-- Art. 32(1)(e): Member States in a capacity calculation region. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 32(2): the launcher specifies the area, the TSOs and the regulators, except under
    Art. 32(1)(d), where Art. 32(3) fixes them. -/
def Launcher.specifiesArea : Launcher → Bool
  | .single => false
  | _ => true

/-- Art. 32(1)(d): a single launch requires (for a TSO) the approval of its regulator, negligible
    impact on neighbours and necessity for efficiency or operational security. -/
def singleLaunchAdmissible (byTso nraApproval negligibleImpact necessary : Bool) : Bool :=
  (!byTso || nraApproval) && negligibleImpact && necessary

/-- Art. 32(4)(b)(ii): a consultation and workshop are required unless the impact on neighbouring
    control areas is negligible. -/
def workshopRequired (negligibleImpact : Bool) : Bool := !negligibleImpact

/-- Art. 32(4)(a): regulators may require amendments within three months of the methodology
    proposal. -/
def methodologyAmendmentDeadline (hol : List Date) (submission : Date) : Nat :=
  periodEnd hol submission (.months 3)

/-- Art. 32(4)(b)(iii): joint proposal within 15 months of the decision to launch the review. -/
def jointProposalDeadline (hol : List Date) (launch : Date) : Nat :=
  periodEnd hol launch (.months 15)

/-- Art. 32(4)(c): agreement of the Member States (or regulators) within six months of
    receiving the joint proposal. -/
def zoneAgreementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 32(4)(c): a later receipt never brings the agreement deadline forward. -/
theorem zoneAgreementDeadline_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) : zoneAgreementDeadline hol a ≤ zoneAgreementDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Art. 33(2): first and last year of the ten-year infrastructure scenarios, starting from the
    year after the launch decision. -/
def scenarioYears (launchYear : Nat) : Nat × Nat := (launchYear + 1, launchYear + 10)

/-- Art. 33(2): the scenarios span exactly ten years. -/
theorem scenario_span (y : Nat) : (scenarioYears y).2 + 1 - (scenarioYears y).1 = 10 := by
  simp [scenarioYears]

/-- Art. 34(1): the Agency assesses the configuration every three years. -/
def nextAssessmentYear (lastYear : Nat) : Nat := lastYear + 3

/-- Art. 34(4): ENTSO for Electricity delivers the technical report within nine months of the
    Agency's request. -/
def technicalReportDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 9)

/-- Art. 34(5): the technical report covers the last three full calendar years preceding the
    request. -/
def technicalReportYears (request : Date) : List Nat :=
  [request.year - 3, request.year - 2, request.year - 1]

/-! ## Arts. 36 to 50: algorithm and single day-ahead coupling -/

/-- Art. 37(2) and (3): the algorithm proposal is due three months after the requirements, with
    at most two further months of joint work if needed. -/
def algorithmProposalDeadline (hol : List Date) (requirements : Date) (extended : Bool) : Nat :=
  periodEnd hol requirements (.months (if extended then 5 else 3))

/-- Arts. 37(6), 43(4) and 56(4): review within two years of approval (then every second year on
    request). -/
def reviewDeadline (hol : List Date) (approval : Date) : Nat := periodEnd hol approval (.years 2)

/-- Arts. 40(3) and 53(4): product consultations due two years after the entry into force and
    every second subsequent year (`k` = 0 for the first). -/
def productConsultationDue (hol : List Date) (k : Nat) : Nat := eifDeadline hol (24 * (k + 1))

/-- Art. 47(2): day-ahead gate closure at noon market time day-ahead (minutes from 00:00 of the
    delivery day). -/
def daGateClosure : Int := -720

/-- Art. 47(1): day-ahead gate opening at the latest 11:00 market time day-ahead. -/
def daGateOpeningLatest : Int := -780

/-- Art. 46(1): cross-zonal capacity published by 11:00 market time day-ahead. -/
def capacityPublication : Int := -780

/-- Art. 43(2): NEMO information for scheduled exchanges by 15:30 market time day-ahead. -/
def scheduledExchangeInfoLimit : Int := -1440 + 15 * 60 + 30

/-- Art. 47(1): the gate opening at minute `t` is in time. -/
def daGateOpeningOk (t : Int) : Bool := decide (t ≤ daGateOpeningLatest)

/-- Art. 46(2): if capacity is not available one hour before gate closure, NEMOs are notified. -/
def lateCapacityNoticeRequired (available : Int) : Bool := decide (daGateClosure - 60 < available)

/-- Art. 46(2): late capacity must still arrive no later than 30 minutes before gate closure. -/
def lateCapacityInTime (submitted : Int) : Bool := decide (submitted + 30 ≤ daGateClosure)

/-- Art. 47(3): an order submitted at minute `t` is accepted before gate closure. -/
def orderInTime (t : Int) : Bool := decide (t < daGateClosure)

/-- Art. 42(1): the day-ahead capacity charge is the clearing price difference (cents/MWh), from
    the exporting zone to the importing zone. -/
def daCapacityPrice (pFrom pTo : Int) : Int := pTo - pFrom

/-- Art. 42(1) and Art. 2(16): congestion income of a flow (MWh) for a market time unit. -/
def congestionIncome (flow : Nat) (pFrom pTo : Int) : Int := flow * daCapacityPrice pFrom pTo

/-- Art. 42(1): a flow from a cheaper to a dearer zone earns non-negative congestion income. -/
theorem congestionIncome_nonneg (f : Nat) (a b : Int) (h : a ≤ b) : 0 ≤ congestionIncome f a b := by
  unfold congestionIncome daCapacityPrice
  exact Int.mul_nonneg (Int.natCast_nonneg f) (by omega)

/-- Art. 42(2): no charge other than the price difference is applied. -/
def chargeLawful (charged pFrom pTo : Int) : Bool := charged == daCapacityPrice pFrom pTo

/-- Art. 50(1): fallback procedures apply if results are not delivered by the time set under
    Art. 37(1)(a). -/
def fallbackApplies (delivered deadline : Int) : Bool := decide (deadline < delivered)

/-- Art. 45(2) and Art. 57(2): proposal for multi-NEMO arrangements within four months of a second
    NEMO being designated or a new non-certified interconnector. -/
def multiNemoDeadline (hol : List Date) (trigger : Date) : Nat := periodEnd hol trigger (.months 4)

/-! ## Arts. 51 to 64: single intraday coupling -/

/-- Art. 58(1): intraday capacity reaches the NEMOs at least 15 minutes before the intraday
    cross-zonal gate opening. -/
def idCapacityInTime (provided gateOpening : Int) : Bool := decide (provided + 15 ≤ gateOpening)

/-- Art. 59(3): the intraday cross-zonal gate closure is at most one hour before the start of the
    market time unit (and not after it). -/
def idGateClosureOk (gct mtuStart : Int) : Bool := decide (mtuStart ≤ gct + 60 && gct ≤ mtuStart)

/-- Art. 59(4) and (5): trading for a market time unit is possible from gate opening until gate
    closure. -/
def idTradingOpen (t gateOpening gct : Int) : Bool := decide (gateOpening ≤ t && t < gct)

/-- Art. 59(3) expressed as minutes ahead of real time. -/
def idGateClosureWithinHour (minutesAhead : Nat) : Bool := minutesAhead ≤ 60

/-- Art. 59(3) combined with Art. 8(1) of Regulation 2019/943 (`Electricity.gateClosureCompliant`,
    30 minutes from 2026 subject to derogations). -/
def idGateClosureLawful (d : Date) (minutesAhead : Nat) (der : Electricity.GCTDerogation) : Bool :=
  idGateClosureWithinHour minutesAhead && Electricity.gateClosureCompliant d minutesAhead der

/-- Art. 59(3): before 2026 the CACM limit of one hour alone governs. -/
theorem idGateClosure_before_2026 (d : Date) (hd : d < (⟨2026, 1, 1⟩ : Date)) (m : Nat)
    (der : Electricity.GCTDerogation) :
    idGateClosureLawful d m der = idGateClosureWithinHour m := by
  simp [idGateClosureLawful, Electricity.gateClosureCompliant, hd]

/-- Art. 59(3): a gate closure of 30 minutes or less is always lawful. -/
theorem idGateClosure_30 (d : Date) (m : Nat) (hm : m ≤ 30) (der : Electricity.GCTDerogation) :
    idGateClosureLawful d m der = true := by
  have h60 : m ≤ 60 := by omega
  simp [idGateClosureLawful, idGateClosureWithinHour, Electricity.gateClosureCompliant, hm, h60]

/-- Art. 63(2): continuous trading stops for a regional auction for no longer than the minimum
    time required and in any case 10 minutes. -/
def auctionPauseOk (pause minRequired : Nat) : Bool := pause ≤ minRequired && pause ≤ 10

/-- Art. 62(2): aggregated volumes and prices remain public for at least five years. -/
def publicationPeriodOk (years : Nat) : Bool := years ≥ 5

/-- Art. 64(3) and Art. 67: an order or explicit capacity request in the capacity management
    module (price in cents/MWh, entrance time in seconds). -/
structure Request where
  /-- Price. -/
  price : Int
  /-- Time of entrance. -/
  time : Nat
  deriving DecidableEq, Repr

/-- Art. 64(3): ranking by price (higher first) and then time of entrance (earlier first). -/
def ranksBefore (a b : Request) : Bool :=
  decide (a.price > b.price) || (a.price == b.price && decide (a.time < b.time))

/-- Art. 64(3): the ranking is irreflexive. -/
theorem ranksBefore_irrefl (a : Request) : ranksBefore a a = false := by
  simp [ranksBefore]

/-! ## Art. 68 and Art. 73: clearing, settlement and congestion income -/

/-- Art. 68(5): net positions of all bidding zones balance for each market time unit. -/
def balanced (netPositions : List Int) : Bool := netPositions.foldl (· + ·) 0 == 0

/-- Art. 68(8): congestion income transferred to TSOs within two weeks of settlement. -/
def transferDeadline (hol : List Date) (settlement : Date) : Nat :=
  periodEnd hol settlement (.weeks 2)

/-- Art. 73(3): distribution within one week of the transfer under Art. 68(8). -/
def distributionDeadline (hol : List Date) (transfer : Date) : Nat :=
  periodEnd hol transfer (.weeks 1)

/-- Arts. 68(8) and 73(3): with a transfer on the last day, the distribution deadline is at least
    three weeks after settlement. -/
theorem distribution_after_three_weeks (hol : List Date) (s : Date) :
    s.toDays + 21 ≤ distributionDeadline hol (Date.ofDays (transferDeadline hol s)) := by
  have h1 : s.toDays + 7 * 2 ≤ transferDeadline hol s := lastDay_le_periodEnd hol s (.weeks 2)
  have h2 : (Date.ofDays (transferDeadline hol s)).toDays + 7 * 1 ≤
      distributionDeadline hol (Date.ofDays (transferDeadline hol s)) :=
    lastDay_le_periodEnd hol _ (.weeks 1)
  have h3 := (Date.ofDays_spec (transferDeadline hol s)).2
  omega

/-! ## Arts. 69 to 72 and 79: firmness -/

/-- Art. 69: the day-ahead firmness deadline is at least half an hour before gate closure. -/
def firmnessDeadlineLawful (fd : Int) : Bool := decide (fd + 30 ≤ daGateClosure)

/-- Art. 70(2): capacity is firm after the firmness deadline, or, in the Art. 46(2) case, as soon
    as submitted to the NEMOs. -/
def daCapacityFirm (fd : Int) (late : Bool) (submitted t : Int) : Bool :=
  if late then decide (submitted ≤ t) else decide (fd ≤ t)

/-- Arts. 69, 70(2) and 46(2): with a lawful firmness deadline and late capacity delivered in
    time, day-ahead capacity is firm at gate closure. -/
theorem firm_at_gate_closure (fd submitted : Int) (late : Bool)
    (hfd : firmnessDeadlineLawful fd = true)
    (hsub : late = true → lateCapacityInTime submitted = true) :
    daCapacityFirm fd late submitted daGateClosure = true := by
  cases late with
  | false =>
    have h : fd + 30 ≤ daGateClosure := of_decide_eq_true hfd
    show decide (fd ≤ daGateClosure) = true
    exact decide_eq_true (by unfold daGateClosure at *; omega)
  | true =>
    have h : submitted + 30 ≤ daGateClosure := of_decide_eq_true (hsub rfl)
    show decide (submitted ≤ daGateClosure) = true
    exact decide_eq_true (by unfold daGateClosure at *; omega)

/-- Art. 70(1) and (3): capacity may be adjusted before the firmness deadline, and afterwards only
    if not allocated (for subsequent allocations). -/
def mayAdjust (fd t : Int) (allocated : Bool) : Bool := decide (t < fd) || !allocated

/-- Art. 71: intraday capacity is firm as soon as it is allocated. -/
def idCapacityFirm (allocated : Bool) : Bool := allocated

/-- Art. 72(1): events allowing curtailment. -/
inductive Event where
  /-- Force majeure (Art. 2(45)). -/
  | forceMajeure
  /-- Emergency situation (Art. 16(2) of Regulation 714/2009). -/
  | emergency
  deriving DecidableEq, Repr

/-- Art. 72(1): allocated capacity may be curtailed only for force majeure or an emergency, where
    redispatching or countertrading is not possible. -/
def curtailmentAllowed (e : Option Event) (redispatchPossible : Bool) : Bool :=
  e.isSome && !redispatchPossible

/-- How the curtailed capacity was allocated (Art. 72(3)). -/
inductive Allocation where
  /-- Implicit allocation through coupling. -/
  | implicit
  /-- Explicit allocation of capacity rights. -/
  | explicit
  deriving DecidableEq, Repr

/-- Art. 72(3): remedies after curtailment. -/
inductive Remedy where
  /-- Art. 72(3)(a): central counter parties and shipping agents neither lose nor gain. -/
  | ccpNeutral
  /-- Art. 72(3)(b) and (d): reimbursement of the price paid for the capacity. -/
  | reimbursePrice
  /-- Art. 72(3)(c): compensation equal to the price difference. -/
  | priceDifference
  deriving DecidableEq, Repr

/-- Art. 72(3): remedy by allocation, event and whether both zone prices were calculated. -/
def remedy : Allocation → Event → (pricesCalculated : Bool) → Remedy
  | .implicit, _, _ => .ccpNeutral
  | .explicit, .forceMajeure, _ => .reimbursePrice
  | .explicit, .emergency, true => .priceDifference
  | .explicit, .emergency, false => .reimbursePrice

/-- Art. 72(3): compensation to the holder of explicit capacity (cents), for `mwh` curtailed, the
    price paid per MWh and the zone prices per MWh. -/
def compensation (r : Remedy) (mwh : Nat) (pricePaid pFrom pTo : Int) : Int :=
  match r with
  | .ccpNeutral => 0
  | .reimbursePrice => mwh * pricePaid
  | .priceDifference => mwh * daCapacityPrice pFrom pTo

/-- Art. 72(3)(b): under force majeure the explicit holder recovers exactly the price paid,
    whatever the market prices. -/
theorem forceMajeure_reimburses (mwh : Nat) (paid a b : Int) (pc : Bool) :
    compensation (remedy .explicit .forceMajeure pc) mwh paid a b = mwh * paid := rfl

/-- Art. 79: who bears the costs of ensuring firmness under Arts. 70(2) and 71. -/
def firmnessCostsBorneByTSOs : Bool := true

/-! ## Arts. 75 to 80: cost recovery -/

/-- Art. 75(1) and Art. 77(1): costs are recoverable (network tariffs or fees) only if assessed as
    reasonable, efficient and proportionate (Art. 77(1): reasonable and proportionate). -/
def recoverable (reasonable efficient proportionate : Bool) : Bool :=
  reasonable && efficient && proportionate

/-- Art. 75(3): information on costs within three months of the regulator's request. -/
def costInformationDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 76(2): a TSO may submit a cost contribution proposal within two months of the NEMOs'
    forecast. -/
def contributionProposalDeadline (hol : List Date) (forecast : Date) : Nat :=
  periodEnd hol forecast (.months 2)

/-- Art. 76(3): NEMOs recover, by fees, the coupling costs not borne by TSOs, if reasonable and
    proportionate (cents). -/
def nemoRecoverable (costs tsoContribution : Nat) (reasonableProportionate : Bool) : Nat :=
  if reasonableProportionate then costs - tsoContribution else 0

/-- Art. 76(3): the NEMOs never recover more than their costs. -/
theorem nemoRecoverable_le (c t : Nat) (r : Bool) : nemoRecoverable c t r ≤ c := by
  unfold nemoRecoverable; split <;> omega

/-- Art. 78: cost items of the capacity calculation process and of compliance. -/
inductive CostItem where
  /-- Art. 78(1): providing inputs to capacity calculation. -/
  | inputs
  /-- Art. 78(2), first subparagraph: merging the individual grid models. -/
  | merging
  /-- Art. 78(2), second subparagraph: coordinated capacity calculators. -/
  | calculators
  /-- Art. 78(3): market participants' compliance costs. -/
  | participantCompliance
  /-- Art. 79: ensuring firmness. -/
  | firmness
  /-- Art. 76(1): establishing and operating the coupling. -/
  | coupling
  deriving DecidableEq, Repr

/-- Who bears a cost (Arts. 76, 78, 79). -/
inductive Bearer where
  /-- Each TSO individually. -/
  | eachTso
  /-- All TSOs jointly. -/
  | allTsos
  /-- All TSOs of the capacity calculation region. -/
  | regionTsos
  /-- The market participants concerned. -/
  | participants
  /-- The relevant TSOs. -/
  | relevantTsos
  /-- All NEMOs (subject to TSO contributions under Art. 76(2)). -/
  | nemos
  deriving DecidableEq, Repr

/-- Arts. 76(1), 78 and 79: allocation of cost items. -/
def bearer : CostItem → Bearer
  | .inputs => .eachTso
  | .merging => .allTsos
  | .calculators => .regionTsos
  | .participantCompliance => .participants
  | .firmness => .relevantTsos
  | .coupling => .nemos

/-- Art. 80(3): one eighth of the common costs, divided equally between countries. -/
def equalPot (c : Nat) : Nat := c / 8

/-- Art. 80(3): five eighths, divided by consumption. -/
def consumptionPot (c : Nat) : Nat := 5 * c / 8

/-- Art. 80(3): two eighths, divided equally between NEMOs (the remainder, so that the pots sum
    to the common cost). -/
def nemoPot (c : Nat) : Nat := c - equalPot c - consumptionPot c

/-- Art. 80(3): the three pots sum exactly to the common cost. -/
theorem pots_sum (c : Nat) : equalPot c + consumptionPot c + nemoPot c = c := by
  unfold nemoPot equalPot consumptionPot; omega

/-- Art. 80(3): when the cost is a multiple of eight, the NEMO pot is exactly two eighths. -/
theorem nemoPot_exact (c : Nat) (h : c % 8 = 0) : nemoPot c = 2 * c / 8 := by
  unfold nemoPot equalPot consumptionPot; omega

/-- Art. 80(3): amount paid by the TSOs and NEMOs of one country (cents). -/
def countryShare (c countries consumption totalConsumption : Nat) : Nat :=
  equalPot c / countries + consumptionPot c * consumption / totalConsumption

/-- Art. 80(3): amount paid by one participating NEMO (cents). -/
def nemoShare (c nemos : Nat) : Nat := nemoPot c / nemos

/-- Art. 80(3): a country's consumption share never exceeds the consumption pot. -/
theorem consumption_share_le (c cons total : Nat) (h : cons ≤ total) :
    consumptionPot c * cons / total ≤ consumptionPot c := by
  rcases Nat.eq_zero_or_pos total with h0 | _
  · simp [h0]
  · apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul_left (consumptionPot c) h
    rw [Nat.mul_comm (consumptionPot c) total] at this
    exact this

/-- Art. 80(3): more consumption never lowers a country's share. -/
theorem countryShare_mono (c n a b t : Nat) (h : a ≤ b) :
    countryShare c n a t ≤ countryShare c n b t := by
  unfold countryShare
  have := Nat.div_le_div_right (c := t) (Nat.mul_le_mul_left (consumptionPot c) h)
  omega

/-! ## Arts. 81 and 82: delegation and monitoring -/

/-- Art. 81(1) to (3): delegation is lawful if the third party is at least as effective, has
    demonstrated its ability beforehand and confidentiality agreements are in place; the
    delegating entity stays responsible. -/
def delegationLawful (atLeastAsEffective demonstrated confidentiality : Bool) : Bool :=
  atLeastAsEffective && demonstrated && confidentiality

/-- Art. 82(3) and (4): the monitoring plan and the list of information are due six months after
    the entry into force. -/
def monitoringDeadline (hol : List Date) : Date := eifDeadlineDate hol 6

end EuLaw.Energy.CACM
