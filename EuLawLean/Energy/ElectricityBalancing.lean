import EuLawLean.Energy.Electricity
import EuLawLean.Energy.GasBalancing
import EuLawLean.Institutions.OfficialJournal

/-!
# Electricity balancing guideline (EBGL): Commission Regulation (EU) 2017/2195

Commission Regulation (EU) 2017/2195 of 23 November 2017 establishing a guideline on electricity
balancing, OJ L 312, 28.11.2017, p. 6. ELI <http://data.europa.eu/eli/reg/2017/2195/oj>,
CELEX 32017R2195.

## Version used

Consolidated version 02017R2195-20220619 (ELI
<http://data.europa.eu/eli/reg/2017/2195/2022-06-19>), read on EUR-Lex on 25 December 2026,
status "In force". Amended by Commission Implementing Regulation (EU) 2021/280 (OJ L 62,
23.2.2021, p. 24), which replaced Arts. 4 to 6 (approval of terms and conditions or
methodologies by the Agency or by the regulatory authorities), and listed with Commission
Implementing Regulation (EU) 2022/828 (OJ L 147, 30.5.2022, p. 27), which leaves no amendment
marker in the consolidated text. 65 articles, none deleted, no annex.

## Checked figures and rules

* Art. 1(3): all transmission systems and interconnections in the Union, except isolated
  islands; Art. 1(6): opening of the platforms to Swiss TSOs.
* Art. 14(2): self-dispatching model, central dispatching only if applied at entry into force
  and notified. Art. 16(1), (6), (8) and Art. 18(4)(d): the balancing service provider (BSP):
  prequalification, no predetermined energy price except for specific products activated
  locally, same scheduling area, assignment to balance responsible parties (BRPs).
  Art. 17(2): the BRP is financially responsible for its imbalances.
* Arts. 19 to 22: the four European platforms (replacement reserves, manual and automatic
  frequency restoration reserves, imbalance netting), their proposal deadlines (six months or
  one year after entry into force), the designation of the operating entity (six months after
  approval), the go-live deadlines (one year, thirty months, or twelve months after approval of
  a modification for the two frequency restoration platforms) and their minimum functions.
  Art. 5(2)(a) and (3)(a): approval by the Agency, or by all regulatory authorities of the
  region for the replacement reserves platform.
* Art. 23(3): sharing of the common costs, one eighth equally per country, five eighths by
  consumption, two eighths equally per participating TSO.
* Art. 24(2), (3), (5): the balancing energy gate closure time and the integrated scheduling
  process gate closure time (at most eight hours before real time).
* Arts. 29(2), 30(1), 31(2) and 31(11): activation, the common merit order list, marginal
  pricing (pay-as-cleared), internal congestion management bids never setting the price.
* Arts. 32(2)(a) and 32(3): market-based and separate upward and downward procurement.
  Art. 34(1) to (3): transfer of balancing capacity until one hour before the delivery day.
  Art. 35(7): TSO-TSO model for all exchanges of balancing capacity four years after entry into
  force.
* Arts. 38(4), 40(1), 41(1) and (2), 42(1) and (2): the three allocation processes of
  cross-zonal capacity for balancing capacity, their time windows and volume caps (10 % and
  5 %, 10 % of installed capacity for new interconnectors, DC and two-day exceptions).
* Art. 44(2): financial neutrality of the TSO, reusing the two-direction flows of the gas
  balancing network code (`EuLaw.Energy.GasBalancing`).
* Arts. 45(2), 46(2) Table 1, 54(6) and 55(1) Table 2: sign conventions and payment
  directions. Arts. 52(1), 52(2)(c), (d): single and dual imbalance pricing. Art. 55(4) to (6):
  the bounds on the imbalance price.
* Art. 53: the 15-minute imbalance settlement period by three years after entry into force,
  market time unit boundaries, synchronous area exemption; combined with Art. 8(4) of
  Regulation (EU) 2019/943 (`EuLaw.Energy.Electricity.imbalanceSettlementOk`).
* Art. 62(2), (4), (6), (7), (9): derogations, granted once, for at most two years, or until
  1 January 2025 for the cross-zonal volume caps and the imbalance settlement period.
* Arts. 64 and 65: entry into force on 18 December 2017 (OJ of 28 November 2017, twentieth
  day), deferred application of the listed articles from 18 December 2018, Ireland and
  Northern Ireland from 31 December 2019; all deadlines of the act expressed in months after
  entry into force.

## Assumptions

* "By n months after" a date is the same calendar day n months later (`Date.addMonths`, the
  last day of the month if shorter), which matches Art. 3(2)(c) of Regulation 1182/71.
* The informal project names TERRE (replacement reserves), MARI (manual frequency restoration
  reserves), PICASSO (automatic frequency restoration reserves) and IGCC (imbalance netting)
  are not in the act; they are given in docstrings only. The approval dates used in the tests
  (24 January 2020 for the two frequency restoration frameworks, 24 June 2020 for imbalance
  netting) come from the Agency decisions, not from the act, and are worked examples only.
* Prices are in euro cents per MWh (`Int`, they may be negative), energy in MWh, power in MW,
  times in minutes or hours as `Nat`. Integer divisions round down.
* Only the upward common merit order list is modelled for activation; the downward list is
  symmetric (Art. 31(2), (3)). Bids are divisible: the last activated bid may be partly
  activated.
* The imbalance is allocated volume plus imbalance adjustment minus final position (Art. 2(8)),
  and the imbalance adjustment is the opposite of the balancing energy activated from the
  BSP's bids assigned to the BRP (Art. 49); the harmonised calculation of Art. 52(2)(a) is left
  to the methodology.
* Art. 24(3): a bid may be submitted or updated strictly before the gate closure time.
* Art. 62(9): "only once" applies to every derogation; the 1 January 2025 limit replaces the
  two-year cap for the derogations of Art. 62(2)(c) and (d). The three-month extension of
  Art. 62(6) is added to the six months.

Not modelled: the objectives and the procedure for terms and conditions or methodologies
(Arts. 3 to 13 beyond Art. 5(2)(a), (3)(a)), cooperation with DSOs (Art. 15), the content of the
terms and conditions (Art. 18 beyond paragraphs 1 and 4(d)), the content of the platform
proposals (Arts. 19(3) to 22(3)), standard and specific product characteristics (Arts. 25 and
26 beyond the deadlines), central dispatch conversion (Art. 27), fall-back (Art. 28), bid
forwarding limits (Art. 29(9) to (14)), cross-zonal capacity pricing (Art. 30(3)), the
activation optimisation function (Art. 31(1), (6) to (10)), exchange of balancing capacity
(Art. 33), market value of cross-zonal capacity (Art. 39), use by BSPs (Art. 43), the
settlement procedures of Arts. 45, 47 to 51, 56 and 57 beyond the sign conventions, algorithms,
reports, cost-benefit analysis and monitoring (Arts. 58 to 61 and 63).
-/

namespace EuLaw.Energy.ElectricityBalancing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Scope (Art. 1) -/

/-- Art. 1(3): the facts about a transmission system that decide whether the act applies. -/
structure TransmissionSystem where
  /-- The system (or interconnection) is in the Union. -/
  inUnion : Bool
  /-- The system is on an island not connected with other transmission systems via
      interconnections. -/
  isolatedIsland : Bool
deriving DecidableEq, Repr

/-- Art. 1(3): the act applies to all transmission systems and interconnections in the Union,
    except transmission systems on islands that are not interconnected. -/
def TransmissionSystem.inScope (s : TransmissionSystem) : Bool :=
  s.inUnion && !s.isolatedIsland

/-- Art. 1(3): an isolated island system is never covered. -/
theorem isolated_island_excluded (s : TransmissionSystem) (h : s.isolatedIsland = true) :
    s.inScope = false := by
  simp [TransmissionSystem.inScope, h]

/-- Art. 1(6): the European platforms may be opened to Swiss TSOs if Swiss law implements the
    main provisions of Union electricity market legislation and there is an intergovernmental
    agreement, or if excluding Switzerland may lead to unscheduled flows endangering system
    security. Art. 1(7): the Commission decides. -/
def swissParticipationPossible (implementsUnionLaw agreement unscheduledFlowRisk : Bool) :
    Bool :=
  (implementsUnionLaw && agreement) || unscheduledFlowRisk

/-! ## Roles of TSOs, BSPs and BRPs (Arts. 14, 16, 17, 18) -/

/-- Art. 2(17) and (18), Art. 14(2): the two scheduling and dispatching models. -/
inductive DispatchModel where
  /-- Art. 2(17): schedules and dispatch decided by the scheduling agents of the facilities. -/
  | selfDispatching
  /-- Art. 2(18): schedules and dispatch decided by the TSO in the integrated scheduling
      process. -/
  | centralDispatching
deriving DecidableEq, Repr

/-- Art. 14(2): each TSO applies a self-dispatching model; a central dispatching model may be
    kept only by a TSO that applied it when the act entered into force and notified its
    regulatory authority. -/
def dispatchModelLawful (m : DispatchModel) (centralAtEntryIntoForce notified : Bool) :
    Bool :=
  match m with
  | .selfDispatching => true
  | .centralDispatching => centralAtEntryIntoForce && notified

/-- Art. 14(2): a TSO that did not apply central dispatching on 18 December 2017 cannot
    switch to it, even after notification. -/
theorem no_new_central_dispatch (n : Bool) :
    dispatchModelLawful .centralDispatching false n = false := by
  simp [dispatchModelLawful]

/-- Art. 26(3): the kinds of balancing energy products. -/
inductive ProductKind where
  /-- Art. 2(28) and Art. 25: a harmonised standard product. -/
  | standard
  /-- Art. 26(3)(a): a specific product converted into standard product bids. -/
  | specificConverted
  /-- Art. 26(3)(b): a specific product activated locally without exchange. -/
  | specificLocal
deriving DecidableEq, Repr

/-- Art. 16(6): the price of a balancing energy bid may be predetermined in a balancing
    capacity contract only under an exemption in the terms and conditions (Art. 18(7)(f)),
    only for specific products activated locally (Art. 26(3)(b)) and only with a justification
    of higher economic efficiency. -/
def predeterminedPriceLawful (k : ProductKind) (exemptionInTerms justified : Bool) : Bool :=
  k == .specificLocal && exemptionInTerms && justified

/-- Art. 16(6): a standard product bid price is never predetermined in a capacity contract. -/
theorem standard_price_never_predetermined (e j : Bool) :
    predeterminedPriceLawful .standard e j = false := by
  simp [predeterminedPriceLawful]

/-- Arts. 16 and 18(4)(d): the facts about a balancing energy bid submitted by a BSP. -/
structure BspBid where
  /-- Art. 16(1): the BSP passed the prequalification for the product. -/
  prequalified : Bool
  /-- Art. 16(8): the reserve providing unit or group and its BRPs are in the same scheduling
      area. -/
  sameSchedulingArea : Bool
  /-- Art. 18(4)(d): the number of BRPs to which the bid is assigned. -/
  assignedBrps : Nat
deriving DecidableEq, Repr

/-- Art. 16(1), (5), (8) and Art. 18(4)(d): a bid may be submitted to the connecting TSO only if
    the BSP is prequalified, the unit and its BRPs share the scheduling area, and the bid is
    assigned to at least one BRP (for the imbalance adjustment of Art. 49). -/
def BspBid.admissible (b : BspBid) : Bool :=
  b.prequalified && b.sameSchedulingArea && 0 < b.assignedBrps

/-- Art. 18(4)(d): a bid assigned to no BRP is inadmissible, whatever else holds. -/
theorem unassigned_bid_inadmissible (p s : Bool) :
    BspBid.admissible ⟨p, s, 0⟩ = false := by
  simp [BspBid.admissible]

/-! ## Dates (Arts. 64 and 65) -/

/-- Art. 65(1): publication in the Official Journal, OJ L 312 of 28 November 2017. -/
def published : Date := ⟨2017, 11, 28⟩

/-- Art. 65(1): entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 65(1): the act entered into force on 18 December 2017. -/
theorem entryDate_eq : entryDate = ⟨2017, 12, 18⟩ := by decide

/-- Art. 65(2): the articles that apply only from one year after entry into force: Arts. 14,
    16, 17, 28, 32, 34 to 36, 44 to 49 and 54 to 57. -/
def deferredArticles : List Nat :=
  [14, 16, 17, 28, 32, 34, 35, 36, 44, 45, 46, 47, 48, 49, 54, 55, 56, 57]

/-- Art. 64: the date from which the requirements apply in Ireland and Northern Ireland (except
    the participation in developing terms and conditions or methodologies). -/
def irelandDate : Date := ⟨2019, 12, 31⟩

/-- Arts. 64 and 65: the date from which an article applies, in Ireland and Northern Ireland
    or elsewhere. -/
def appliesFrom (article : Nat) (irelandOrNorthernIreland : Bool) : Date :=
  let base := if article ∈ deferredArticles then entryDate.addMonths 12 else entryDate
  if irelandOrNorthernIreland && decide (base < irelandDate) then irelandDate else base

/-- Art. 65(2): the role of the BSPs (Art. 16) applies from 18 December 2018. -/
theorem art16_applies : appliesFrom 16 false = ⟨2018, 12, 18⟩ := by decide

/-- Art. 65: the imbalance settlement period rule (Art. 53) is not deferred. -/
theorem art53_applies : appliesFrom 53 false = ⟨2017, 12, 18⟩ := by decide

/-- Art. 64: in Ireland and Northern Ireland, even Art. 16 waits until 31 December 2019. -/
theorem art16_ireland : appliesFrom 16 true = ⟨2019, 12, 31⟩ := by decide

/-- A deadline expressed in months after entry into force. -/
def afterEntry (months : Nat) : Date := entryDate.addMonths months

/-- Arts. 18(1), 19(1), 22(1): six months after entry into force is 18 June 2018. -/
theorem six_months : afterEntry 6 = ⟨2018, 6, 18⟩ := by decide

/-- Arts. 20(1), 21(1), 29(3), 30(1), 50(1), 52(2): one year after is 18 December 2018. -/
theorem one_year : afterEntry 12 = ⟨2018, 12, 18⟩ := by decide

/-- Arts. 50(3), (4), 51(1), (2): eighteen months after is 18 June 2019. -/
theorem eighteen_months : afterEntry 18 = ⟨2019, 6, 18⟩ := by decide

/-- Arts. 24(5), 25(2), 40(1), 41(1), 42(1): two years after is 18 December 2019. -/
theorem two_years : afterEntry 24 = ⟨2019, 12, 18⟩ := by decide

/-- Art. 53(1): three years after is 18 December 2020. -/
theorem three_years : afterEntry 36 = ⟨2020, 12, 18⟩ := by decide

/-- Art. 35(7): four years after is 18 December 2021. -/
theorem four_years : afterEntry 48 = ⟨2021, 12, 18⟩ := by decide

/-- Arts. 37(3), 38(3): five years after is 18 December 2022. -/
theorem five_years : afterEntry 60 = ⟨2022, 12, 18⟩ := by decide

/-! ## The European platforms (Arts. 19 to 22, 5(2) and 5(3)) -/

/-- Arts. 19 to 22: the four European platforms. -/
inductive Platform where
  /-- Art. 19: replacement reserves (the project known as TERRE). -/
  | replacementReserves
  /-- Art. 20: frequency restoration reserves with manual activation (known as MARI). -/
  | manualFrr
  /-- Art. 21: frequency restoration reserves with automatic activation (known as
      PICASSO). -/
  | automaticFrr
  /-- Art. 22: the imbalance netting process (known as IGCC). -/
  | imbalanceNetting
deriving DecidableEq, Repr

/-- Arts. 19 to 22: the article establishing each platform. -/
def Platform.article : Platform → Nat
  | .replacementReserves => 19
  | .manualFrr => 20
  | .automaticFrr => 21
  | .imbalanceNetting => 22

/-- Arts. 19(1), 20(1), 21(1), 22(1): months after entry into force for the proposal for the
    implementation framework. -/
def Platform.proposalMonths : Platform → Nat
  | .replacementReserves => 6
  | .manualFrr => 12
  | .automaticFrr => 12
  | .imbalanceNetting => 6

/-- Arts. 19(1), 20(1), 21(1), 22(1): the deadline for the implementation framework proposal. -/
def Platform.proposalDeadline (p : Platform) : Date := afterEntry p.proposalMonths

/-- Arts. 19(4), 20(4), 21(4), 22(4): the operating entity is designated six months after the
    approval of the implementation framework. -/
def Platform.designationDeadline (_p : Platform) (approval : Date) : Date :=
  approval.addMonths 6

/-- Arts. 19(5), 20(6), 21(6), 22(5): months after approval to make the platform operational. -/
def Platform.implementationMonths : Platform → Nat
  | .replacementReserves => 12
  | .manualFrr => 30
  | .automaticFrr => 30
  | .imbalanceNetting => 12

/-- Arts. 20(5) and 21(5): only the two frequency restoration platforms may be modified by a
    proposal backed by a cost-benefit analysis. -/
def Platform.modifiable : Platform → Bool
  | .manualFrr | .automaticFrr => true
  | _ => false

/-- Arts. 20(5) and 21(5): the modification proposal is due within eighteen months of the
    approval of the implementation framework. -/
def Platform.modificationProposalDeadline (_p : Platform) (approval : Date) : Date :=
  approval.addMonths 18

/-- Arts. 19(5), 20(6), 21(6), 22(5): the go-live deadline. For the frequency restoration
    platforms, where a modification was approved, twelve months after its approval
    (Arts. 20(6) and 21(6)); otherwise one year or thirty months after the approval of the
    implementation framework. -/
def Platform.implementationDeadline (p : Platform) (approval : Date)
    (modificationApproval : Option Date) : Date :=
  match p.modifiable, modificationApproval with
  | true, some m => m.addMonths 12
  | _, _ => approval.addMonths p.implementationMonths

/-- Arts. 19(2), 20(2), 21(2), 22(2): the functions a platform consists of, at least. -/
inductive PlatformFunction where
  /-- Art. 2(39): the activation optimisation function. -/
  | activationOptimisation
  /-- Art. 2(40): the imbalance netting process function. -/
  | imbalanceNettingProcess
  /-- Art. 2(41): the TSO-TSO settlement function. -/
  | tsoTsoSettlement
deriving DecidableEq, Repr

/-- Arts. 19(2) to 22(2): the minimum functions of each platform. -/
def Platform.functions : Platform → List PlatformFunction
  | .imbalanceNetting => [.imbalanceNettingProcess, .tsoTsoSettlement]
  | _ => [.activationOptimisation, .tsoTsoSettlement]

/-- Arts. 19(2), 20(2), 21(2): the energy platforms use common merit order lists; Art. 22(2):
    the imbalance netting platform does not. -/
def Platform.usesCommonMeritOrder : Platform → Bool
  | .imbalanceNetting => false
  | _ => true

/-- Every platform has a TSO-TSO settlement function. -/
theorem settlement_everywhere (p : Platform) : PlatformFunction.tsoTsoSettlement ∈ p.functions :=
  by cases p <;> simp [Platform.functions]

/-- Art. 5: who approves a terms and conditions or methodology proposal. -/
inductive Approver where
  /-- Art. 5(2): the Agency (ACER). -/
  | agency
  /-- Art. 5(3): all regulatory authorities of the concerned region. -/
  | regionalAuthorities
deriving DecidableEq, Repr

/-- Art. 5(2)(a) and (3)(a): the implementation frameworks of Arts. 20(1), 21(1) and 22(1) are
    approved by the Agency, that of the replacement reserves platform (Art. 19(1)) by all
    regulatory authorities of the region. -/
def Platform.approver : Platform → Approver
  | .replacementReserves => .regionalAuthorities
  | _ => .agency

/-- The two proposal deadlines are 18 June 2018 (replacement reserves, imbalance netting) and
    18 December 2018 (frequency restoration reserves). -/
theorem proposal_deadlines :
    Platform.replacementReserves.proposalDeadline = ⟨2018, 6, 18⟩ ∧
    Platform.imbalanceNetting.proposalDeadline = ⟨2018, 6, 18⟩ ∧
    Platform.manualFrr.proposalDeadline = ⟨2018, 12, 18⟩ ∧
    Platform.automaticFrr.proposalDeadline = ⟨2018, 12, 18⟩ := by decide

/-- Arts. 20(6) and 21(6): with an approval on 24 January 2020 (the date of the Agency decisions
    on the two frequency restoration frameworks) and no modification, the go-live deadline is
    24 July 2022, after the designation deadline of 24 July 2020. -/
theorem frr_go_live :
    Platform.manualFrr.implementationDeadline ⟨2020, 1, 24⟩ none = ⟨2022, 7, 24⟩ ∧
    Platform.manualFrr.designationDeadline ⟨2020, 1, 24⟩ = ⟨2020, 7, 24⟩ := by decide

/-- Art. 19(5): a modification approval is irrelevant for the replacement reserves platform,
    which has no modification procedure. -/
theorem rr_ignores_modification (a m : Date) :
    Platform.replacementReserves.implementationDeadline a (some m) = a.addMonths 12 := rfl

/-! ## Cost sharing (Art. 23(3)) -/

/-- Art. 23(3): the share of the common costs (cents) borne by the TSOs of one Member State or
    third country, before the per-TSO part: one eighth divided equally between the `countries`
    and five eighths in proportion to its `consumption` out of `totalConsumption`. -/
def countryShare (common countries consumption totalConsumption : Nat) : Nat :=
  common / (8 * countries) + 5 * common * consumption / (8 * totalConsumption)

/-- Art. 23(3): the two eighths divided equally between the participating TSOs, per TSO. -/
def perTsoShare (common tsos : Nat) : Nat := 2 * common / (8 * tsos)

/-- Art. 23(3): the three parts of the key add up to the whole: 1 + 5 + 2 = 8 eighths. -/
theorem key_complete : 1 + 5 + 2 = 8 := rfl

/-- Art. 23(3): with 8 000 000 cents of common costs, four countries of equal consumption and
    five TSOs, the shares exhaust the costs exactly. -/
theorem cost_sharing_exhausts :
    4 * countryShare 8000000 4 100 400 + 5 * perTsoShare 8000000 5 = 8000000 := by decide

/-! ## Gate closure times and activation (Arts. 24, 29, 31) -/

/-- Art. 24(2)(b): the balancing energy gate closure time, in minutes before real time, is not
    before the intraday cross-zonal gate closure time. -/
def begctLawful (begctMinutes idczGctMinutes : Nat) : Bool := begctMinutes ≤ idczGctMinutes

/-- Art. 24(3): a bid may be submitted or updated only before the gate closure time (strictly,
    since the gate closure time is the point where it is no longer permitted, Art. 2(27)). -/
def bidUpdateAllowed (minutesBeforeRealTime begctMinutes : Nat) : Bool :=
  begctMinutes < minutesBeforeRealTime

/-- Art. 24(5)(b) and (c): an integrated scheduling process gate closure time is at most eight
    hours (480 minutes) before real time and before the TSO energy bid submission gate
    closure time. -/
def ispGctLawful (ispGctMinutes tsoSubmissionMinutes : Nat) : Bool :=
  ispGctMinutes ≤ 480 && tsoSubmissionMinutes < ispGctMinutes

/-- Art. 18 of Regulation (EU) 2017/1485, to which Art. 1(8) refers: the system states. -/
inductive SystemState where
  /-- Normal state. -/
  | normal
  /-- Alert state. -/
  | alert
  /-- Emergency state. -/
  | emergency
  /-- Blackout state. -/
  | blackout
  /-- Restoration state. -/
  | restoration
deriving DecidableEq, Repr

/-- Art. 29(2): a balancing energy bid may be activated before its gate closure time only in
    the alert or emergency state when this alleviates the state, or for purposes other than
    balancing. -/
def activationLawful (afterGateClosure : Bool) (s : SystemState)
    (alleviates otherPurpose : Bool) : Bool :=
  afterGateClosure || otherPurpose || ((s == .alert || s == .emergency) && alleviates)

/-- Art. 29(2): in the normal state, an early activation for balancing is never lawful. -/
theorem no_early_activation_normal (a : Bool) :
    activationLawful false .normal a false = false := by
  simp [activationLawful]

/-- Art. 31(11): a TSO may balance with bids from its own control area only, except in the
    normal state, where this alleviates the system state (with a published justification). -/
def localOnlyBalancingAllowed (s : SystemState) (alleviates justificationPublished : Bool) :
    Bool :=
  s != .normal && alleviates && justificationPublished

/-! ## Common merit order list and marginal pricing (Arts. 29, 30, 31) -/

/-- Arts. 29(3), 29(4) and 30(1)(b): the activation purpose of a bid. -/
inductive Purpose where
  /-- Activated for balancing. -/
  | balancing
  /-- Activated for internal congestion management. -/
  | internalCongestion
  /-- Activated for another purpose under the classification methodology of Art. 29(3). -/
  | other
deriving DecidableEq, Repr

/-- Art. 31(2), (4): an upward balancing energy bid of a standard product, priced in euro
    (cents per MWh here). -/
structure Bid where
  /-- The BSP (an identifier). -/
  bsp : Nat
  /-- Art. 31(4): the bid price, in euro cents per MWh, possibly negative. -/
  price : Int
  /-- The offered volume, in MW. -/
  volume : Nat
  /-- Art. 29(4): the activation purpose. -/
  purpose : Purpose
deriving DecidableEq, Repr

/-- Art. 2(37), Art. 31(2): insertion of a bid into a list sorted by ascending price. -/
def insertBid (b : Bid) : List Bid → List Bid
  | [] => [b]
  | c :: cs => if b.price ≤ c.price then b :: c :: cs else c :: insertBid b cs

/-- Art. 2(37): the common merit order list, the bids sorted by price (upward list). -/
def meritOrder (bids : List Bid) : List Bid := bids.foldr insertBid []

/-- The total volume of a list of bids, in MW. -/
def totalVolume : List Bid → Nat
  | [] => 0
  | b :: bs => b.volume + totalVolume bs

/-- Arts. 29(1), 31(9): activation of the cheapest bids of a sorted list up to the demand, the
    last bid partly activated (divisible bids). -/
def activate (demand : Nat) : List Bid → List Bid
  | [] => []
  | b :: bs =>
    if demand = 0 then []
    else if demand ≤ b.volume then [{ b with volume := demand }]
    else b :: activate (demand - b.volume) bs

/-- Art. 29(1): the activated volume is the demand, or all the offered volume if the demand
    exceeds it. -/
theorem activated_volume (d : Nat) (l : List Bid) :
    totalVolume (activate d l) = min d (totalVolume l) := by
  induction l generalizing d with
  | nil => simp [activate, totalVolume]
  | cons b bs ih =>
    unfold activate
    by_cases h0 : d = 0
    · simp [h0, totalVolume]
    · by_cases h1 : d ≤ b.volume
      · simp [h0, h1, totalVolume]
        omega
      · simp [h0, h1, totalVolume, ih]
        omega

/-- Art. 30(1)(b): whether an activated bid sets the marginal price. Bids for internal
    congestion management never do; for other purposes the pricing methodology decides
    (`otherSetsPrice`). -/
def Purpose.setsPrice (otherSetsPrice : Bool) : Purpose → Bool
  | .balancing => true
  | .internalCongestion => false
  | .other => otherSetsPrice

/-- The largest of a list of prices, if any. -/
def maxPrice : List Int → Option Int
  | [] => none
  | x :: xs =>
    match maxPrice xs with
    | none => some x
    | some m => some (max x m)

/-- Art. 30(1)(a): marginal pricing (pay-as-cleared): the balancing energy price is the
    highest price among the activated bids that may set the price. -/
def clearingPrice (otherSetsPrice : Bool) (activated : List Bid) : Option Int :=
  maxPrice ((activated.filter (fun b => b.purpose.setsPrice otherSetsPrice)).map (·.price))

/-- Every price in a list is at most its maximum. -/
theorem le_maxPrice {l : List Int} {x : Int} (h : x ∈ l) :
    ∃ m, maxPrice l = some m ∧ x ≤ m := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    simp only [maxPrice]
    cases hm : maxPrice ys with
    | none =>
      cases h with
      | head => exact ⟨x, rfl, Int.le_refl x⟩
      | tail _ h' =>
        obtain ⟨m, hm', _⟩ := ih h'
        rw [hm] at hm'
        cases hm'
    | some m =>
      refine ⟨max y m, rfl, ?_⟩
      cases h with
      | head => exact Int.le_max_left x m
      | tail _ h' =>
        obtain ⟨m', hm', hx⟩ := ih h'
        rw [hm] at hm'
        cases hm'
        exact Int.le_trans hx (Int.le_max_right y m)

/-- Art. 30(1)(a): pay-as-cleared: every activated price-setting bid is paid at least its own
    bid price. -/
theorem pay_as_cleared (o : Bool) {activated : List Bid} {b : Bid} (hb : b ∈ activated)
    (hs : b.purpose.setsPrice o = true) :
    ∃ p, clearingPrice o activated = some p ∧ b.price ≤ p := by
  apply le_maxPrice
  exact List.mem_map.mpr ⟨b, List.mem_filter.mpr ⟨hb, hs⟩, rfl⟩

/-- Art. 30(1)(b): adding a bid activated for internal congestion management never changes the
    balancing energy price, however expensive it is. -/
theorem congestion_bid_sets_no_price (o : Bool) (activated : List Bid) (b : Bid)
    (hc : b.purpose = .internalCongestion) :
    clearingPrice o (activated ++ [b]) = clearingPrice o activated := by
  simp [clearingPrice, List.filter_append, hc, Purpose.setsPrice]

/-! ## Payment directions (Arts. 45(2), 46(2) Table 1, 54(6), 55(1) Table 2) -/

/-- Tables 1 and 2: who pays. -/
inductive Payer where
  /-- The TSO pays the BSP (Table 1) or the BRP (Table 2). -/
  | tso
  /-- The BSP or BRP pays the TSO. -/
  | counterparty
  /-- Nothing to pay (zero volume or zero price). -/
  | nobody
deriving DecidableEq, Repr

/-- Tables 1 and 2: the amount paid by the TSO to the BSP or BRP, in cents, for a signed
    volume (MWh; positive is injection or surplus, Arts. 45(2)(c) and 54(6)) and a signed price;
    negative means the counterparty pays. -/
def settlementAmount (volume price : Int) : Int := volume * price

/-- Tables 1 and 2: the payer for a given volume and price. -/
def payer (volume price : Int) : Payer :=
  if 0 < settlementAmount volume price then .tso
  else if settlementAmount volume price < 0 then .counterparty
  else .nobody

/-- Table 2: a surplus (positive imbalance) at a positive price is paid by the TSO to the BRP. -/
theorem surplus_positive_price {v p : Int} (hv : 0 < v) (hp : 0 < p) : payer v p = .tso := by
  simp [payer, settlementAmount, Int.mul_pos hv hp]

/-- Table 2: a shortage (negative imbalance) at a positive price is paid by the BRP. -/
theorem shortage_positive_price {v p : Int} (hv : v < 0) (hp : 0 < p) :
    payer v p = .counterparty := by
  have h : v * p < 0 := Int.mul_neg_of_neg_of_pos hv hp
  have h' : ¬ (0 < v * p) := by omega
  simp [payer, settlementAmount, h, h']

/-- Table 2: a surplus at a negative price is paid by the BRP to the TSO. -/
theorem surplus_negative_price {v p : Int} (hv : 0 < v) (hp : p < 0) :
    payer v p = .counterparty := by
  have h : v * p < 0 := Int.mul_neg_of_pos_of_neg hv hp
  have h' : ¬ (0 < v * p) := by omega
  simp [payer, settlementAmount, h, h']

/-! ## Imbalance and imbalance settlement (Arts. 2(8), 17(2), 49, 52, 54, 55) -/

/-- Art. 49: the imbalance adjustment applied to a BRP for balancing energy activated from bids
    assigned to it (Art. 18(4)(d)): the opposite of the activated energy (assumption on the
    sign, see the module docstring). -/
def imbalanceAdjustment (activatedEnergy : Int) : Int := -activatedEnergy

/-- Art. 2(8), Art. 54(1): the imbalance of a BRP for one imbalance settlement period, the
    allocated volume minus the final position, including the imbalance adjustment. Art. 54(6):
    negative is a shortage, positive a surplus. -/
def imbalance (allocated position adjustment : Int) : Int := allocated + adjustment - position

/-- Arts. 2(8) and 49: a BRP whose schedule was kept, and whose BSP delivered exactly the
    activated balancing energy on top of it, has no imbalance. -/
theorem delivered_balancing_energy_neutral (position e : Int) :
    imbalance (position + e) position (imbalanceAdjustment e) = 0 := by
  simp [imbalance, imbalanceAdjustment]
  omega

/-- Art. 52(2)(c) and (d): single or dual imbalance pricing in an imbalance price area and
    imbalance settlement period. -/
inductive PricingScheme where
  /-- Art. 52(2)(c): a single price for positive and negative imbalances. -/
  | single (price : Int)
  /-- Art. 52(2)(d): one price for positive and one for negative imbalances. -/
  | dual (positivePrice negativePrice : Int)
deriving DecidableEq, Repr

/-- Art. 55(3)(c): the imbalance price for an imbalance of the given sign (zero is treated as
    positive; its amount is zero anyway). -/
def PricingScheme.priceFor : PricingScheme → Int → Int
  | .single p, _ => p
  | .dual pp pn, i => if 0 ≤ i then pp else pn

/-- Arts. 17(2) and 52(1): the amount the TSO pays the BRP (negative: the BRP pays) for its
    imbalance at the applicable imbalance price (Table 2). -/
def imbalanceSettlement (s : PricingScheme) (imb : Int) : Int :=
  settlementAmount imb (s.priceFor imb)

/-- Art. 52(2)(c): under single pricing, the settlement is additive: two portfolios settled
    separately pay exactly what their netted sum pays. -/
theorem single_pricing_additive (p a b : Int) :
    imbalanceSettlement (.single p) (a + b) =
      imbalanceSettlement (.single p) a + imbalanceSettlement (.single p) b := by
  simp [imbalanceSettlement, PricingScheme.priceFor, settlementAmount, Int.add_mul]

/-- Art. 52(2)(d): under dual pricing additivity fails: a surplus of 10 MWh and a shortage of
    10 MWh net to zero, but settled separately at 30 and 50 cents they cost 200 cents. -/
theorem dual_pricing_not_additive :
    imbalanceSettlement (.dual 30 50) (10 + -10) ≠
      imbalanceSettlement (.dual 30 50) 10 + imbalanceSettlement (.dual 30 50) (-10) := by
  decide

/-- Art. 55(4), (5): the balancing energy activated in one imbalance settlement period from
    frequency restoration and replacement reserves, as (volume in MWh, price) pairs. -/
structure IspActivations where
  /-- Positive (upward) activated balancing energy. -/
  upward : List (Nat × Int)
  /-- Negative (downward) activated balancing energy. -/
  downward : List (Nat × Int)
  /-- Art. 55(2): the value of avoided activation, defined by the TSO's rules. -/
  avoidedActivationValue : Int
deriving DecidableEq, Repr

/-- Art. 55(4)(a), (5)(a): the volume-weighted average price (rounded down), if any volume. -/
def weightedAverage (l : List (Nat × Int)) : Option Int :=
  let vol := (l.map (·.1)).sum
  if vol = 0 then none
  else some ((l.map (fun x => (x.1 : Int) * x.2)).sum / (vol : Int))

/-- Art. 55(4): the floor of the price for negative imbalances: the weighted average price of
    upward activations, or the value of avoided activation if nothing was activated in either
    direction; no floor if only downward energy was activated. -/
def IspActivations.negativeFloor (a : IspActivations) : Option Int :=
  match weightedAverage a.upward, weightedAverage a.downward with
  | some w, _ => some w
  | none, none => some a.avoidedActivationValue
  | none, some _ => none

/-- Art. 55(5): the ceiling of the price for positive imbalances: the weighted average price of
    downward activations, or the value of avoided activation if nothing was activated. -/
def IspActivations.positiveCeiling (a : IspActivations) : Option Int :=
  match weightedAverage a.downward, weightedAverage a.upward with
  | some w, _ => some w
  | none, none => some a.avoidedActivationValue
  | none, some _ => none

/-- Art. 55(4), (5), (6): whether the prices for positive and negative imbalances respect the
    bounds; where energy was activated in both directions, at least one principle suffices
    (Art. 55(6)). -/
def IspActivations.compliant (a : IspActivations) (positivePrice negativePrice : Int) : Bool :=
  let negOk := match a.negativeFloor with
    | some f => decide (f ≤ negativePrice)
    | none => true
  let posOk := match a.positiveCeiling with
    | some c => decide (positivePrice ≤ c)
    | none => true
  if (weightedAverage a.upward).isSome && (weightedAverage a.downward).isSome then
    negOk || posOk
  else negOk && posOk

/-- Art. 55(6): why "at least one" principle: when the downward average is below the upward
    average, no single price meets both the floor of Art. 55(4) and the ceiling of
    Art. 55(5). -/
theorem no_single_price_meets_both {up down p : Int} (h : down < up) :
    ¬ (up ≤ p ∧ p ≤ down) := by
  omega

/-- Art. 55(4), (5): with no activation at all, a single price equal to the value of avoided
    activation complies, and one cent more does not. -/
theorem avoided_activation_exact :
    IspActivations.compliant ⟨[], [], 8000⟩ 8000 8000 = true ∧
    IspActivations.compliant ⟨[], [], 8000⟩ 8001 8001 = false := by decide

/-! ## Imbalance settlement period (Art. 53, with Art. 8(4) of Regulation 2019/943) -/

/-- Art. 53(1): the 15-minute imbalance settlement period applies three years after entry into
    force, from 18 December 2020. -/
def ispDeadline : Date := afterEntry 36

/-- Art. 62(9): the derogations of Art. 62(2)(c) and (d) may run until 1 January 2025. -/
def derogationLimit2025 : Date := ⟨2025, 1, 1⟩

/-- Art. 53(1): the market time unit boundaries coincide with imbalance settlement period
    boundaries, so the market time unit is a whole number of periods. -/
def boundariesCoincide (mtuMinutes ispMinutes : Nat) : Bool :=
  0 < ispMinutes && mtuMinutes % ispMinutes == 0

/-- Arts. 53 and 62(2)(d), (9): on date `d`, an imbalance settlement period of `minutes` is
    compliant with the act: 15 minutes, or before the deadline, or under an exemption of the
    synchronous area (Art. 53(2), (3)), or under a derogation in force before 1 January 2025. -/
def ispCompliant (d : Date) (minutes : Nat) (synchronousAreaExemption derogation : Bool) :
    Bool :=
  minutes == 15 || decide (d < ispDeadline) || synchronousAreaExemption ||
    (derogation && decide (d < derogationLimit2025))

/-- Art. 53 read with Art. 8(4) of Regulation (EU) 2019/943: the EBGL rule and the cap of the
    electricity market regulation (15 minutes, at most 30 with the exemption) both hold. -/
def ispLawful (d : Date) (minutes : Nat) (exemption derogation : Bool) : Bool :=
  ispCompliant d minutes exemption derogation &&
    EuLaw.Energy.Electricity.imbalanceSettlementOk minutes exemption

/-- Art. 53(1): on 18 December 2020, without exemption or derogation, a 60-minute period is
    no longer compliant; the day before it still was. -/
theorem isp_deadline_edge :
    ispCompliant ⟨2020, 12, 18⟩ 60 false false = false ∧
    ispCompliant ⟨2020, 12, 17⟩ 60 false false = true := by decide

/-- Art. 62(9): a derogation from the 15-minute period ends on 1 January 2025 at the latest. -/
theorem isp_derogation_ends :
    ispCompliant ⟨2024, 12, 31⟩ 30 false true = true ∧
    ispCompliant ⟨2025, 1, 1⟩ 30 false true = false := by decide

/-- Art. 8(4) of Regulation 2019/943 caps the exempted period at 30 minutes, so an exemption
    under Art. 53(2) never allows 60 minutes. -/
theorem exemption_capped (d : Date) (der : Bool) : ispLawful d 60 true der = false := by
  simp [ispLawful, EuLaw.Energy.Electricity.imbalanceSettlementOk]

/-! ## Procurement and transfer of balancing capacity (Arts. 32, 34, 35) -/

/-- Art. 38(4) and Part IV of Regulation 2017/1485: the reserve processes. -/
inductive Reserve where
  /-- Frequency containment reserves. -/
  | fcr
  /-- Frequency restoration reserves with manual activation. -/
  | mFrr
  /-- Frequency restoration reserves with automatic activation. -/
  | aFrr
  /-- Replacement reserves. -/
  | rr
deriving DecidableEq, Repr

/-- Art. 32(2)(a) and (3): market-based and separate upward and downward procurement are
    required for at least the frequency restoration and replacement reserves. -/
def Reserve.procurementRulesApply : Reserve → Bool
  | .fcr => false
  | _ => true

/-- Art. 32(2)(a), (3): the procurement of balancing capacity is lawful if, for frequency
    restoration and replacement reserves, it is market-based and upward and downward capacity
    are procured separately unless the regulatory authority granted an exemption. -/
def procurementLawful (r : Reserve) (marketBased separate exemption : Bool) : Bool :=
  !r.procurementRulesApply || (marketBased && (separate || exemption))

/-- Art. 32(2)(a): an exemption covers only the separation, never a non-market procurement. -/
theorem exemption_not_for_market (r : Reserve) (h : r.procurementRulesApply = true)
    (s e : Bool) : procurementLawful r false s e = false := by
  simp [procurementLawful, h]

/-- Art. 34: the facts about a requested transfer of balancing capacity. -/
structure CapacityTransfer where
  /-- Minutes between the request and the start of the delivery day (0 if later). -/
  minutesBeforeDeliveryDay : Nat
  /-- Art. 34(3)(a): the receiving BSP passed the qualification for that capacity. -/
  receiverQualified : Bool
  /-- Art. 34(3)(b): the transfer is expected to endanger operational security. -/
  endangersSecurity : Bool
  /-- Art. 34(3)(c): the transfer exceeds the operational limits. -/
  exceedsLimits : Bool
deriving DecidableEq, Repr

/-- Art. 34(2), (3): the TSO must allow the transfer when it is requested at least one hour
    before the delivery day and the three conditions are met (absent an Art. 34(1)
    exemption). -/
def CapacityTransfer.mustBeAllowed (t : CapacityTransfer) : Bool :=
  60 ≤ t.minutesBeforeDeliveryDay && t.receiverQualified && !t.endangersSecurity &&
    !t.exceedsLimits

/-- Art. 34(1): an exemption from allowing transfers may be requested only where the
    contracting periods are strictly less than one week (168 hours). -/
def transferExemptionPossible (contractingPeriodHours : Nat) : Bool :=
  contractingPeriodHours < 168

/-- Art. 34(2): fifty-nine minutes before the delivery day the transfer may be refused. -/
theorem transfer_too_late :
    CapacityTransfer.mustBeAllowed ⟨59, true, false, false⟩ = false := by decide

/-- Art. 2(21), (43): the two models for exchanging balancing services. -/
inductive ExchangeModel where
  /-- Art. 2(21): the BSP provides to its connecting TSO, which provides to the requesting
      TSO. -/
  | tsoTso
  /-- Art. 2(43): the BSP provides directly to the contracting TSO. -/
  | tsoBsp
deriving DecidableEq, Repr

/-- Art. 35(7): from four years after entry into force (18 December 2021) all exchanges of
    balancing capacity use the TSO-TSO model, except the TSO-BSP model for replacement reserves
    where one of the two TSOs does not operate the reserve replacement process. -/
def capacityExchangeLawful (d : Date) (m : ExchangeModel) (r : Reserve)
    (oneTsoWithoutRr : Bool) : Bool :=
  m == .tsoTso || decide (d < afterEntry 48) || (r == .rr && oneTsoWithoutRr)

/-- Art. 35(7): a TSO-BSP exchange of automatic frequency restoration capacity is unlawful on
    18 December 2021. -/
theorem tso_bsp_afrr_ended :
    capacityExchangeLawful ⟨2021, 12, 18⟩ .tsoBsp .aFrr true = false := by decide

/-! ## Cross-zonal capacity for balancing capacity (Arts. 38 to 42) -/

/-- Art. 38(1): the three allocation processes. -/
inductive AllocationProcess where
  /-- Art. 40: co-optimised allocation. -/
  | coOptimised
  /-- Art. 41: market-based allocation. -/
  | marketBased
  /-- Art. 42: allocation based on an economic efficiency analysis. -/
  | economicEfficiency
deriving DecidableEq, Repr

/-- Arts. 40(1), 41(1), 42(1): the contracting period (hours) and the lead time between the
    contracting and the provision (hours) for which each process applies: at most one day and
    one day ahead (co-optimised), at most one day and one week ahead (market-based), more than
    one day and more than one week ahead (economic efficiency). -/
def AllocationProcess.applies (p : AllocationProcess) (periodHours leadHours : Nat) : Bool :=
  match p with
  | .coOptimised => periodHours ≤ 24 && leadHours ≤ 24
  | .marketBased => periodHours ≤ 24 && leadHours ≤ 168
  | .economicEfficiency => 24 < periodHours && 168 < leadHours

/-- Arts. 40(1) and 42(1): the windows of the co-optimised and economic efficiency processes
    never overlap. -/
theorem windows_disjoint (ph lh : Nat) :
    !(AllocationProcess.coOptimised.applies ph lh &&
      AllocationProcess.economicEfficiency.applies ph lh) = true := by
  simp only [AllocationProcess.applies]
  by_cases h : ph ≤ 24 <;> simp [h] <;> omega

/-- Arts. 40(1) and 41(1): every case for the co-optimised process is also one for the
    market-based process. -/
theorem coOptimised_within_marketBased {ph lh : Nat}
    (h : AllocationProcess.coOptimised.applies ph lh = true) :
    AllocationProcess.marketBased.applies ph lh = true := by
  simp only [AllocationProcess.applies, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Arts. 41(2) and 42(2): the facts for the volume cap on cross-zonal capacity allocated for
    the exchange of balancing capacity or sharing of reserves. -/
structure CapacityAllocation where
  /-- The allocated cross-zonal capacity, in MW. -/
  allocated : Nat
  /-- The available capacity for the exchange of energy of the previous relevant calendar
      year on the border, in MW. -/
  previousYearCapacity : Nat
  /-- The border is a new interconnector. -/
  newInterconnector : Bool
  /-- The total installed technical capacity of the new interconnector, in MW. -/
  installedCapacity : Nat
  /-- Hours between contracting and provision of the balancing capacity. -/
  leadHours : Nat
  /-- The border is connected through DC interconnectors and the processes are not yet
      harmonised at Union level (Art. 38(3)). -/
  dcBeforeHarmonisation : Bool
  /-- Art. 62(2)(c): a derogation from the volume cap is in force. -/
  derogation : Bool
deriving DecidableEq, Repr

/-- Arts. 41(2), 42(2): the cap in percent: 10 % for market-based, 5 % for economic efficiency,
    10 % of installed capacity for new interconnectors under both; no cap for co-optimised. -/
def AllocationProcess.capPercent (p : AllocationProcess) (newInterconnector : Bool) :
    Option Nat :=
  match p with
  | .coOptimised => none
  | .marketBased => some 10
  | .economicEfficiency => some (if newInterconnector then 10 else 5)

/-- Arts. 41(2), 42(2), 62(2)(c): the allocation respects the volume cap, or the cap does not
    apply (DC borders before harmonisation, contracting at most two days ahead for the
    market-based process, a derogation). -/
def AllocationProcess.withinCap (p : AllocationProcess) (a : CapacityAllocation) : Bool :=
  let base := if a.newInterconnector then a.installedCapacity else a.previousYearCapacity
  let exempt := a.dcBeforeHarmonisation || a.derogation ||
    (p == .marketBased && a.leadHours ≤ 48)
  match p.capPercent a.newInterconnector with
  | none => true
  | some pct => exempt || 100 * a.allocated ≤ pct * base

/-- Arts. 41(2) and 42(2): on an existing border, what is within the 5 % cap of the economic
    efficiency process is within the 10 % cap of the market-based process. -/
theorem ee_cap_within_mb_cap (a : CapacityAllocation) (hn : a.newInterconnector = false)
    (h : AllocationProcess.economicEfficiency.withinCap a = true) :
    AllocationProcess.marketBased.withinCap a = true := by
  obtain ⟨al, py, ni, ic, lh, dc, dg⟩ := a
  simp only at hn
  subst hn
  cases dc <;> cases dg <;>
    simp_all [AllocationProcess.withinCap, AllocationProcess.capPercent] <;> omega

/-- Art. 38(4): capacity allocated for balancing capacity serves only frequency restoration and
    replacement reserves; frequency containment reserves use the reliability margin, except on
    DC interconnectors. -/
def allocatedCapacityUsable (r : Reserve) (dcInterconnector : Bool) : Bool :=
  match r with
  | .fcr => dcInterconnector
  | _ => true

/-! ## Financial neutrality (Art. 44(2), reusing Regulation 312/2014) -/

/-- Art. 44(2): the amount charged to network users when the settlement costs of the TSO exceed
    its revenues, as for gas balancing (`EuLaw.Energy.GasBalancing.chargedToUsers`). -/
def chargedToNetworkUsers (costs revenues : Nat) : Nat :=
  EuLaw.Energy.GasBalancing.chargedToUsers costs revenues

/-- Art. 44(2): the amount passed back to network users when revenues exceed costs. -/
def refundedToNetworkUsers (costs revenues : Nat) : Nat :=
  EuLaw.Energy.GasBalancing.paidToUsers costs revenues

/-- Art. 44(2): after passing the outcome on, the TSO neither gains nor loses. -/
theorem tso_neutral (costs revenues : Nat) :
    revenues + chargedToNetworkUsers costs revenues =
      costs + refundedToNetworkUsers costs revenues := by
  simp only [chargedToNetworkUsers, refundedToNetworkUsers,
    EuLaw.Energy.GasBalancing.chargedToUsers, EuLaw.Energy.GasBalancing.paidToUsers]
  omega

/-! ## Derogations (Art. 62) -/

/-- Art. 62(2): the requirements from which a TSO may request a derogation. -/
inductive DerogationGround where
  /-- Art. 62(2)(a): the platform deadlines of Arts. 19(5), 20(6), 21(6), 22(5). -/
  | platformDeadlines
  /-- Art. 62(2)(b): the integrated scheduling process gate closure time, Art. 24(5), (6). -/
  | ispGateClosure
  /-- Art. 62(2)(c): the cross-zonal volume caps of Arts. 41(2), 42(2). -/
  | crossZonalVolume
  /-- Art. 62(2)(d): the 15-minute imbalance settlement period of Art. 53(1). -/
  | settlementPeriod
  /-- Art. 62(2)(e): the settlement requirements of Arts. 45 to 51 and 54 to 57. -/
  | settlementRequirements
deriving DecidableEq, Repr

/-- Art. 62(9): the latest end of a derogation starting on `start`: two years, or 1 January
    2025 for the grounds of Art. 62(2)(c) and (d). -/
def DerogationGround.latestEnd (g : DerogationGround) (start : Date) : Date :=
  match g with
  | .crossZonalVolume | .settlementPeriod => derogationLimit2025
  | _ => start.addMonths 24

/-- Art. 62(9): a derogation may be granted only once and within its maximum duration. -/
def derogationGrantable (g : DerogationGround) (start finish : Date) (grantedBefore : Bool) :
    Bool :=
  !grantedBefore && decide (finish ≤ g.latestEnd start)

/-- Art. 62(4): the request is filed at the latest six months before the day of application of
    the provision concerned. -/
def requestInTime (request application : Date) : Bool :=
  decide (request.addMonths 6 ≤ application)

/-- Art. 62(6): the decision is due six months after receipt, nine months if extended. -/
def decisionDeadline (receipt : Date) (extended : Bool) : Date :=
  receipt.addMonths (if extended then 9 else 6)

/-- Art. 62(7): the request is deemed withdrawn when the information asked for is not
    supplied within two months, unless the authority extended the time limit or the TSO
    submitted a reasoned submission that the request is complete. -/
def deemedWithdrawn (asked : Date) (supplied : Option Date)
    (extension reasonedSubmission : Bool) : Bool :=
  !(extension || reasonedSubmission) &&
    match supplied with
    | some s => decide (asked.addMonths 2 < s)
    | none => true

/-- Art. 62(9): a second derogation is never grantable. -/
theorem derogation_only_once (g : DerogationGround) (s f : Date) :
    derogationGrantable g s f true = false := by
  simp [derogationGrantable]

/-- Art. 62(9): a derogation from a platform deadline starting on 1 July 2022 may run until
    1 July 2024, not a day longer. -/
theorem platform_derogation_two_years :
    derogationGrantable .platformDeadlines ⟨2022, 7, 1⟩ ⟨2024, 7, 1⟩ false = true ∧
    derogationGrantable .platformDeadlines ⟨2022, 7, 1⟩ ⟨2024, 7, 2⟩ false = false := by
  decide

end EuLaw.Energy.ElectricityBalancing
