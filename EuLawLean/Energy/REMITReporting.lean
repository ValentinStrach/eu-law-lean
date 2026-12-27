import EuLawLean.Energy.REMIT
import EuLawLean.Energy.ElectricityTransparency
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# REMIT data reporting: Commission Implementing Regulation (EU) 2026/256

Source: Commission Implementing Regulation (EU) 2026/256 of 30 January 2026 on data reporting
implementing Article 7c(2), Article 8(1a), Article 8(2) and Article 8(6) of Regulation (EU)
No 1227/2011 of the European Parliament and of the Council on wholesale energy market integrity
and transparency and repealing Commission Implementing Regulation (EU) No 1348/2014, C/2026/85,
OJ L, 2026/256, 9.4.2026, ELI <http://data.europa.eu/eli/reg_impl/2026/256/oj>, CELEX
32026R0256.

## Version used

Consolidated version 02026R0256-20260409, the only one listed on EUR-Lex on 25 December 2026; it
is the original text (no amendment). EUR-Lex status: "In force". Implementing Regulation (EU)
No 1348/2014 (CELEX 32014R1348) is shown as no longer in force since 29 April 2026, repealed by
this Regulation; the provisions of it kept alive by Art. 16(2) were read on EUR-Lex the same day.

The Regulation implements Regulation (EU) No 1227/2011 (REMIT) as amended by Regulations (EU)
2024/1106 and 2024/1789, modelled in `EuLaw.Energy.REMIT`: wholesale energy products
(`REMIT.Contract.isWEP`), reporters (`REMIT.Reporter`), the fulfilment of the reporting
obligation (`REMIT.reportingFulfilled`, `REMIT.doubleReportingExempt`) and the dates of
Delegated Regulation (EU) 2026/255 (`REMIT.authorisationApplication`,
`REMIT.reauthorisationLimit`) are reused here.

## Checked figures and rules

* Art. 2(2), (3), (5): standard contract (admitted to trading at an OMP), non-standard contract,
  intragroup transaction.
* Art. 3: continuous reporting of supply and storage of electricity, supply of natural gas
  (delivery in the Union or via single day-ahead and intraday coupling), transportation of
  electricity and gas, and their derivatives.
* Art. 4: periodic reporting: supply to a single consumption unit of 600 GWh/year or more unless
  concluded on an OMP (every six months, by the last day of the first month of the next
  semester); capacity mechanisms (yearly, by the end of January); electricity balancing
  services (monthly, by the end of the second month); gas storage of 12 months or longer from
  primary or secondary allocation and gas storage derivatives (monthly, by the end of the next
  month); hydrogen (yearly, by the end of January), with the exemptions for a single facility of
  50 MW or less, geographically confined networks and consumption units below 600 GWh/year;
  no registration for participants engaging only in the first two; records for five years.
* Art. 5: the nine categories reportable only upon reasoned request of the Agency (intragroup,
  production of 10 MW or less of electricity and 20 MW or less of gas, upstream pipelines, all
  unless concluded on an OMP; other gas storage; redispatching; voice broker orders; gas
  balancing; primary allocations without bids or allocation); no registration for participants
  engaging only in points (b) to (d); records for five years.
* Art. 6: quarterly exposure reports by the end of the month after the quarter, first in
  October 2027, covering 18 months, with the 600 GWh threshold computed as a sum of absolute
  monthly values per commodity, and system operators reporting only upon request.
* Art. 7(1) to (3): the Annex table per kind of transaction and the hydrogen details.
* Arts. 8 and 9: OMPs report order book data for all participants active on them, participants
  report what occurred outside an OMP and the exposure, MiFIR and EMIR reports count, reports on
  behalf of both counterparties are complete, trade-matching systems connecting two or more OMPs.
* Art. 10: two working days for standard contracts and hidden auctions, ten for non-standard
  contracts and their executions, LNG market data as close to real time as possible.
* Arts. 11 and 12: fundamental data reporters and deadlines (next working day, two working days,
  end of the third month for imbalance settlement data, before the month for planned LNG
  unloading).
* Art. 13: everything through RRMs, inside information through IIPs.
* Art. 14: responsibility, shifting to the third party or the IIP for failures attributable
  to them.
* Art. 15: Agency review by 1 November 2030.
* Art. 16: repeal of Regulation 1348/2014 from 29 April 2026; its Art. 3, Art. 11(1) and Annex
  kept until 29 October 2027, its Arts. 9(5), 9(9) and 10(1) until 29 April 2028; 90 days of
  backloading for outstanding Art. 4 transactions.
* Art. 17: entry into force on 29 April 2026 (twentieth day after publication on 9 April 2026),
  Art. 6 from 1 January 2027, the first wave on 29 October 2027, the second on 29 April 2028,
  Art. 4(8) on 1 July 2028, with the Agency's guidance deadlines.

## Assumptions

* "Until" in Art. 16(2) is exclusive: the old provision applies up to the day before the date,
  and the new provision applies from that date ("shall apply from"). The inclusive reading would
  give a one-day overlap, never a gap.
* Provisions that Art. 17 does not list apply from entry into force, including Art. 4(9) to (11),
  although Art. 4(9) and (10) only qualify Art. 4(8).
* A supply contract with a final customer is reportable only if it is a wholesale energy product
  under REMIT Art. 2(4) and (5) (consumption capacity over 600 GWh/year). A supply of such a
  customer to a single consumption unit below 600 GWh/year, not on an OMP, is read as falling
  under Art. 3(a)(i) ("any transactions related to the supply"), not under Art. 4(2).
* Exposure (Art. 6): the first report is the one for the quarter ending on 30 September 2027
  (due in October 2027); the 600 GWh exemption applies per commodity. Positions are in MWh.
* Art. 4(4) "the second month from the month" is the month two months after the month of the
  transaction.
* Working days are those of the Agency, given as a holiday list; working-day deadlines count
  from the day after the event (`AccessToDocuments.addWorkingDays`); the 90 days of Art. 16(3)
  are computed under Regulation 1182/71.
* During the transition, transactions reported under the old Art. 3 follow the timing of Art. 10
  (which applies from entry into force; Art. 16(1), second subparagraph, construes references to
  the old Regulation as references to this one). The LNG cargo data kept by Art. 16(2) (old
  Art. 9(5)) follow the two working days of Art. 12(6), since old Art. 9(6) was not kept; the
  per-participant storage data (old Art. 9(9)) keep their own "following working day".

Not modelled: the field lists of the Annex tables, the user manual and electronic formats
(Arts. 7(4), 13(4)), the Agency's requests for clarifications and its order book access
(Arts. 8(2), 8(9), 8(13), 11(5), 12(10)), the list of OMPs (Art. 8(10) to (12)), the content of
the guidance, the forecasts of Art. 6(4), and the Agency's monitoring duty (Art. 14(4)).
-/

namespace EuLaw.Energy.REMITReporting

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-- Working-day counting reused from `EuLaw.Institutions.AccessToDocuments`: the `k`-th working
    day strictly after a day number. -/
abbrev addWorkingDays := EuLaw.Institutions.AccessToDocuments.addWorkingDays

/-! ## Key dates (Arts. 15 to 17) -/

/-- Adoption of the Regulation (30 January 2026). -/
def adoption : Date := ⟨2026, 1, 30⟩
/-- Publication in the Official Journal (OJ L, 2026/256, 9.4.2026). -/
def publication : Date := ⟨2026, 4, 9⟩
/-- Art. 17(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)
/-- Art. 16(1): Implementing Regulation 1348/2014 is repealed with effect from 29 April 2026. -/
def repeal1348 : Date := ⟨2026, 4, 29⟩
/-- Art. 17(2), second subparagraph, and 17(3), third subparagraph: first guidance deadline
    (29 October 2026). -/
def guidance1 : Date := ⟨2026, 10, 29⟩
/-- Art. 17(2): Art. 6 (exposure reporting) applies from 1 January 2027. -/
def exposureStart : Date := ⟨2027, 1, 1⟩
/-- Art. 17(4), second subparagraph: second guidance deadline (29 April 2027). -/
def guidance2 : Date := ⟨2027, 4, 29⟩
/-- Art. 17(3): Arts. 3, 4(2), 7(2), 8(5), 10(6) and the Annex apply from 29 October 2027; it is
    also the guidance deadline for Art. 4(8) (Art. 17(4), fourth subparagraph). -/
def firstWave : Date := ⟨2027, 10, 29⟩
/-- Art. 17(4): Arts. 4(1), 4(3) to (7), 9, 11(4), 12(5), 12(9) and 13(2) apply from
    29 April 2028. -/
def secondWave : Date := ⟨2028, 4, 29⟩
/-- Art. 17(4), third subparagraph: Art. 4(8) (hydrogen) applies from 1 July 2028. -/
def hydrogenStart : Date := ⟨2028, 7, 1⟩
/-- Art. 15: the Agency's review report is due by 1 November 2030. -/
def reviewReport : Date := ⟨2030, 11, 1⟩

/-- Art. 17(1): the Regulation entered into force on 29 April 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 4, 29⟩ := by decide

/-- Art. 16(1) and 17(1): the repeal takes effect on the day of entry into force, so the old
    Regulation and this one never both apply in full, and never both lapse. -/
theorem repeal_at_entryIntoForce : repeal1348 = entryIntoForce := by
  rw [entryIntoForce_eq]; decide

/-- The Regulation entered into force on the same day as Delegated Regulation 2026/255, from
    which REMIT Arts. 4a(1) to (7) and 9a(1) to (5) (IIP and RRM authorisation) apply. -/
theorem entryIntoForce_with_delegated : entryIntoForce = REMIT.authorisationApplication := by
  rw [entryIntoForce_eq]; decide

/-- Art. 17: the staggering is six, twelve, eighteen and twenty-four months after entry into
    force (guidance, guidance, first wave, second wave). -/
theorem staggering_months :
    entryIntoForce.addMonths 6 = guidance1 ∧ entryIntoForce.addMonths 12 = guidance2 ∧
    entryIntoForce.addMonths 18 = firstWave ∧ entryIntoForce.addMonths 24 = secondWave := by
  rw [entryIntoForce_eq]; decide

/-- Art. 17(4) and Delegated Regulation 2026/255, Art. 8(1): the second wave of reporting starts
    on the day by which registered RRMs had to apply for authorisation under REMIT Art. 9a. -/
theorem secondWave_eq_reauthorisation : secondWave = REMIT.reauthorisationLimit := rfl

/-- Arts. 15 to 17: all the dates of the Regulation are in strict chronological order, after
    REMIT II and the coverage of hydrogen by REMIT. -/
theorem dates_in_order :
    REMIT.remit2InForce < REMIT.hydrogenApplication ∧
    REMIT.hydrogenApplication < adoption ∧ adoption < publication ∧
    publication < entryIntoForce ∧ entryIntoForce < guidance1 ∧ guidance1 < exposureStart ∧
    exposureStart < guidance2 ∧ guidance2 < firstWave ∧ firstWave < secondWave ∧
    secondWave < hydrogenStart ∧ hydrogenStart < reviewReport := by
  rw [entryIntoForce_eq]; decide

/-! ## Application of each provision (Art. 17) -/

/-- A provision of the Regulation: paragraph `p` of Art. `n` (`p = 0` for an article without
    numbered paragraphs or taken as a whole), or the Annex. -/
inductive Provision where
  /-- Paragraph `p` of Art. `n`. -/
  | at (n p : Nat)
  /-- The Annex (Tables 1 to 5). -/
  | annex
  deriving DecidableEq, Repr

/-- The five application stages of Art. 17. -/
inductive Stage where
  /-- Art. 17(1): from entry into force. -/
  | inForce
  /-- Art. 17(2): Art. 6. -/
  | exposure
  /-- Art. 17(3): Arts. 3, 4(2), 7(2), 8(5), 10(6) and the Annex. -/
  | wave1
  /-- Art. 17(4), first subparagraph. -/
  | wave2
  /-- Art. 17(4), third subparagraph: Art. 4(8). -/
  | hydrogen
  deriving DecidableEq, Repr

/-- Art. 17: the date from which a stage applies. -/
def Stage.date : Stage → Date
  | .inForce => entryIntoForce
  | .exposure => exposureStart
  | .wave1 => firstWave
  | .wave2 => secondWave
  | .hydrogen => hydrogenStart

/-- Art. 17(2) to (4), second and fourth subparagraphs: the Agency's guidance deadline for a
    stage. -/
def Stage.guidance : Stage → Option Date
  | .inForce => none
  | .exposure => some guidance1
  | .wave1 => some guidance1
  | .wave2 => some guidance2
  | .hydrogen => some firstWave

/-- Art. 17: the stage of each provision. Art. 4(1), 4(3) to (7) are in the second wave, 4(2) in
    the first and 4(8) in the hydrogen stage; unlisted provisions (Art. 4(9) to (11) included)
    apply from entry into force. -/
def stage : Provision → Stage
  | .annex => .wave1
  | .at 3 _ => .wave1
  | .at 6 _ => .exposure
  | .at 9 _ => .wave2
  | .at 4 p =>
      if p = 2 then .wave1 else if p = 8 then .hydrogen
      else if 1 ≤ p ∧ p ≤ 7 then .wave2 else .inForce
  | .at 7 2 | .at 8 5 | .at 10 6 => .wave1
  | .at 11 4 | .at 12 5 | .at 12 9 | .at 13 2 => .wave2
  | _ => .inForce

/-- Art. 17: the date from which a provision applies. -/
def applicationDate (p : Provision) : Date := (stage p).date

/-- Whether the provision applies on the date. -/
def applies (p : Provision) (d : Date) : Bool := decide (applicationDate p ≤ d)

/-- Art. 17: the guidance deadline for a provision. The Annex (Art. 17(3), second subparagraph)
    and Art. 13(2) (Art. 17(4), first subparagraph) apply at a later date but are not named in
    the guidance subparagraphs. -/
def guidanceDeadline (p : Provision) : Option Date :=
  if p = .annex ∨ p = .at 13 2 then none else (stage p).guidance

/-- Art. 17: no provision applies before entry into force. -/
theorem entryIntoForce_le (p : Provision) : entryIntoForce ≤ applicationDate p := by
  unfold applicationDate
  cases stage p <;> simp only [Stage.date, entryIntoForce_eq] <;> decide

/-- Applicability is monotone in time: once a provision applies, it keeps applying. -/
theorem applies_mono (p : Provision) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h₁ : applies p d₁ = true) : applies p d₂ = true := by
  simp only [applies, decide_eq_true_eq] at *
  exact Nat.le_trans h₁ h

/-- Art. 17: every guidance deadline falls before the provision applies, with at least 64 days
    of lead time; the shortest is Art. 6 (29 October 2026 to 1 January 2027). -/
theorem guidance_before (p : Provision) (g : Date) (h : guidanceDeadline p = some g) :
    g.toDays + 64 ≤ (applicationDate p).toDays := by
  unfold guidanceDeadline at h
  split at h
  · simp at h
  · unfold applicationDate
    revert h
    cases stage p <;> simp [Stage.guidance, Stage.date] <;> intro h <;> subst h <;> decide

/-- Art. 17(3): Art. 4(2) applies six months before the rest of Art. 4, including its own
    chapeau, Art. 4(1). -/
theorem art4_2_first : applicationDate (.at 4 2) < applicationDate (.at 4 1) ∧
    applicationDate (.at 4 1) < applicationDate (.at 4 8) := by decide

/-! ## Transactions (Arts. 2 to 5) -/

/-- Special categories of transactions named in Arts. 4, 5 and 7(2). -/
inductive Category where
  /-- Any other transaction. -/
  | ordinary
  /-- Art. 4(4) (electricity), 4(8)(e) (hydrogen), 5(1)(h) (gas): balancing services. -/
  | balancingService
  /-- Art. 4(3): capacity mechanisms resulting in an obligation to offer electricity supply. -/
  | capacityMechanism
  /-- Art. 5(1)(f): market-based redispatching between TSOs and market participants. -/
  | redispatching
  /-- Art. 5(1)(d): upstream pipeline networks. -/
  | upstreamPipeline
  /-- Art. 5(1)(g): orders in brokers' voice services not appearing on electronic screens. -/
  | voiceBrokerOrder
  /-- Art. 5(1)(i): primary capacity allocations without bids and without allocation. -/
  | emptyPrimaryAllocation
  /-- Art. 4(9)(b): hydrogen in geographically confined networks (Art. 52 of Directive
      2024/1788). -/
  | confinedHydrogenNetwork
  /-- Arts. 7(2), 10(6): LNG market data under REMIT Arts. 7c and 7d. -/
  | lngMarketData
  deriving DecidableEq, Repr

/-- A transaction relating to a wholesale energy product (Art. 2(14)). -/
structure Transaction where
  /-- Electricity, natural gas or hydrogen (`REMIT.Commodity`). -/
  commodity : REMIT.Commodity
  /-- Supply, transportation or storage (`REMIT.ContractType`). -/
  type : REMIT.ContractType
  /-- Options, futures, forwards, swaps or other derivatives (Arts. 3(a)(ii), 3(b)(iii), 4(7)). -/
  derivative : Bool := false
  /-- The special category, if any. -/
  category : Category := .ordinary
  /-- Art. 2(2): the contract is admitted to trading at an OMP (standard contract). -/
  standard : Bool := false
  /-- The transaction is concluded on an OMP (Arts. 4(2), 5(1)(a) to (d), 8(1)). -/
  onOMP : Bool := false
  /-- Delivery, transportation or storage in the Union (Arts. 3, 4). -/
  inUnion : Bool := true
  /-- Art. 3(a): electricity which may be delivered in the Union through market coupling. -/
  viaCoupling : Bool := false
  /-- Art. 2(5): intragroup transaction. -/
  intragroup : Bool := false
  /-- Arts. 4(2), 4(9)(c): supply to a single consumption unit with this technical capability
      (GWh per year). -/
  consumptionUnit : Option Nat := none
  /-- REMIT Art. 2(5): the plants of the final customer (for the wholesale energy product test). -/
  plants : List REMIT.Plant := []
  /-- Arts. 4(9)(a), 5(1)(b), (c): physical delivery of energy produced by a unit, or units, of
      this (combined) capacity in MW. -/
  producedByMW : Option Nat := none
  /-- Art. 4(9)(a): the hydrogen comes from a single production facility. -/
  singleFacility : Bool := true
  /-- Art. 4(5), (6): duration of a gas storage contract in months. -/
  durationMonths : Nat := 0
  /-- Art. 4(5): primary allocation by or on behalf of the SSO (else secondary, Art. 4(6)). -/
  primaryAllocation : Bool := true
  /-- Date of conclusion. -/
  date : Date
  deriving Repr

/-- The transaction seen as a REMIT contract, for the test of REMIT Art. 2(4) and (5). -/
def Transaction.toContract (t : Transaction) : REMIT.Contract :=
  { commodity := t.commodity, type := t.type, derivative := t.derivative, inUnion := t.inUnion,
    viaCoupling := t.viaCoupling, finalCustomer := t.consumptionUnit.isSome, plants := t.plants,
    date := t.date }

/-- Arts. 4(2) and 4(9)(c): the 600 GWh/year technical capability of a consumption unit. -/
def unitThresholdGWh : Nat := 600

/-- Art. 4(9)(a): hydrogen production facilities of 50 MW or less. -/
def hydrogenFacilityMW : Nat := 50

/-- Art. 5(1)(b): electricity production units of 10 MW or less (alone or combined). -/
def electricityUnitMW : Nat := 10

/-- Art. 5(1)(c): natural gas production facilities of 20 MW or less (alone or combined). -/
def gasUnitMW : Nat := 20

/-- Art. 4(9): the three hydrogen exemptions. -/
inductive HydrogenExemption where
  /-- (a) single production facility of 50 MW or less. -/
  | smallFacility
  /-- (b) geographically confined hydrogen network. -/
  | confinedNetwork
  /-- (c) single consumption unit below 600 GWh/year. -/
  | smallConsumptionUnit
  deriving DecidableEq, Repr

/-- Art. 5(1): the nine points of transactions reportable only upon request. -/
inductive OnRequest where
  /-- (a) intragroup transactions not on OMPs. -/
  | intragroup
  /-- (b) electricity from production units of 10 MW or less, not on OMPs. -/
  | smallElectricity
  /-- (c) natural gas from production facilities of 20 MW or less, not on OMPs. -/
  | smallGas
  /-- (d) upstream pipeline networks, not on OMPs. -/
  | upstreamPipeline
  /-- (e) gas storage not covered by Art. 4. -/
  | gasStorage
  /-- (f) market-based redispatching. -/
  | redispatching
  /-- (g) voice broker orders. -/
  | voiceBroker
  /-- (h) gas balancing services. -/
  | gasBalancing
  /-- (i) primary capacity allocations without bids or allocation. -/
  | emptyAllocation
  deriving DecidableEq, Repr

/-- The reporting regime of a transaction. -/
inductive Regime where
  /-- Art. 3: continuous reporting within the time limits of Art. 10. -/
  | continuous
  /-- Arts. 7(2), 10(6): LNG market data, as close to real time as possible. -/
  | lngRealTime
  /-- Art. 4(2): every six months. -/
  | semiannual
  /-- Art. 4(3): capacity mechanisms, yearly. -/
  | annualCapacity
  /-- Art. 4(4): electricity balancing services, monthly. -/
  | monthlyBalancing
  /-- Art. 4(5), (6) or (7) (the paragraph): gas storage, monthly. -/
  | monthlyGasStorage (para : Nat)
  /-- Art. 4(8): hydrogen, yearly. -/
  | annualHydrogen
  /-- Art. 4(9): exempted hydrogen transaction. -/
  | exemptHydrogen (why : HydrogenExemption)
  /-- Art. 5(1): only upon reasoned request of the Agency. -/
  | onRequest (point : OnRequest)
  /-- Not reportable under this Regulation (not a wholesale energy product, or no rule). -/
  | notReportable
  deriving DecidableEq, Repr

/-- Art. 4(9): the hydrogen exemption that applies, if any (in the order of the points). -/
def Transaction.hydrogenExemption (t : Transaction) : Option HydrogenExemption :=
  if t.singleFacility && (t.producedByMW.any (· ≤ hydrogenFacilityMW)) then some .smallFacility
  else if t.category = .confinedHydrogenNetwork then some .confinedNetwork
  else if t.consumptionUnit.any (· < unitThresholdGWh) then some .smallConsumptionUnit
  else none

/-- Art. 5(1)(a) to (d), (g), (i): the request-only categories that do not depend on the kind
    of service. Points (a) to (d) do not apply to transactions concluded on an OMP. -/
def Transaction.onRequestPoint (t : Transaction) : Option OnRequest :=
  if t.intragroup && !t.onOMP then some .intragroup
  else if t.commodity = .electricity && t.producedByMW.any (· ≤ electricityUnitMW) && !t.onOMP
  then some .smallElectricity
  else if t.commodity = .naturalGas && t.producedByMW.any (· ≤ gasUnitMW) && !t.onOMP
  then some .smallGas
  else if t.category = .upstreamPipeline && !t.onOMP then some .upstreamPipeline
  else if t.category = .voiceBrokerOrder then some .voiceBroker
  else if t.category = .emptyPrimaryAllocation then some .emptyAllocation
  else none

/-- Arts. 4(5) to (7), 5(1)(e): natural gas storage. Derivatives are under Art. 4(7) whatever
    their term; other contracts of 12 months or longer under Art. 4(5) (primary) or 4(6)
    (secondary); shorter ones only upon request. -/
def Transaction.gasStorageRegime (t : Transaction) : Regime :=
  if t.derivative then .monthlyGasStorage 7
  else if 12 ≤ t.durationMonths then .monthlyGasStorage (if t.primaryAllocation then 5 else 6)
  else .onRequest .gasStorage

/-- Arts. 3 to 5, for electricity and natural gas, once the transaction is known to concern a
    wholesale energy product and not LNG market data. -/
def Transaction.powerGasRegime (t : Transaction) : Regime :=
  match t.onRequestPoint with
  | some p => .onRequest p
  | none =>
    match t.category with
    | .balancingService =>
        if t.commodity = .electricity then .monthlyBalancing else .onRequest .gasBalancing
    | .capacityMechanism => if t.commodity = .electricity then .annualCapacity else .notReportable
    | .redispatching => .onRequest .redispatching
    | _ =>
      if t.commodity = .naturalGas ∧ t.type = .storage then t.gasStorageRegime
      else match t.consumptionUnit with
        | some c => if unitThresholdGWh ≤ c && !t.onOMP then .semiannual else .continuous
        | none => .continuous

/-- Arts. 3 to 5 and 7(2): the reporting regime. Only wholesale energy products within REMIT
    Art. 2(4), as it stood when the transaction was concluded, are reportable; hydrogen is
    reported under Art. 4(8) and (9) and is outside Art. 5, which concerns electricity and
    natural gas only. -/
def Transaction.regime (t : Transaction) : Regime :=
  if !t.toContract.isWEP then .notReportable
  else if t.category = .lngMarketData then .lngRealTime
  else if t.commodity = .hydrogen then
    match t.hydrogenExemption with
    | some e => .exemptHydrogen e
    | none => .annualHydrogen
  else t.powerGasRegime

/-- The provision that lays down the regime. -/
def Regime.provision : Regime → Provision
  | .continuous => .at 3 0
  | .lngRealTime => .at 7 2
  | .semiannual => .at 4 2
  | .annualCapacity => .at 4 3
  | .monthlyBalancing => .at 4 4
  | .monthlyGasStorage p => .at 4 p
  | .annualHydrogen => .at 4 8
  | .exemptHydrogen _ => .at 4 9
  | .onRequest _ => .at 5 1
  | .notReportable => .at 1 0

/-- Whether the regime is a duty to report without a request (Arts. 3, 4(2) to (8), 7(2)). -/
def Regime.isDuty : Regime → Bool
  | .exemptHydrogen _ | .onRequest _ | .notReportable => false
  | _ => true

/-- Whether the transaction must be reported, without a request, under this Regulation on the
    date (Art. 17 applied to the provision laying down the regime). -/
def Transaction.dutyOn (t : Transaction) (d : Date) : Bool :=
  t.regime.isDuty && applies t.regime.provision d

/-- REMIT Art. 2(4): what is not a wholesale energy product is never reportable here. -/
theorem not_wep_not_reportable (t : Transaction) (h : t.toContract.isWEP = false) :
    t.regime = .notReportable := by
  simp [Transaction.regime, h]

/-- REMIT (as amended by Regulation 2024/1789): a hydrogen transaction concluded before
    5 February 2025 is not reportable, whatever its date of reporting. -/
theorem hydrogen_before_remit (t : Transaction) (hc : t.commodity = .hydrogen)
    (hd : t.date < REMIT.hydrogenApplication) : t.regime = .notReportable :=
  not_wep_not_reportable t (REMIT.hydrogen_before t.toContract hc hd)

/-- REMIT (as amended by Regulation 2024/1106): a storage transaction concluded before
    7 May 2024 is not reportable. -/
theorem storage_before_remit2 (t : Transaction) (ht : t.type = .storage)
    (hd : t.date < REMIT.remit2InForce) : t.regime = .notReportable :=
  not_wep_not_reportable t (REMIT.storage_before t.toContract ht hd)

/-- Art. 5(1): only electricity and natural gas transactions can be request-only; hydrogen never
    is. -/
theorem onRequest_not_hydrogen (t : Transaction) (p : OnRequest)
    (h : t.regime = .onRequest p) : t.commodity ≠ .hydrogen := by
  intro hc
  unfold Transaction.regime at h
  split at h
  · cases h
  split at h
  · cases h
  cases hx : t.hydrogenExemption <;> simp [hx] at h

/-- Art. 4(9): hydrogen exemptions concern hydrogen only. -/
theorem exempt_is_hydrogen (t : Transaction) (e : HydrogenExemption)
    (h : t.regime = .exemptHydrogen e) : t.commodity = .hydrogen := by
  unfold Transaction.regime at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · assumption
  unfold Transaction.powerGasRegime at h
  split at h
  · cases h
  split at h
  · split at h <;> cases h
  · split at h <;> cases h
  · cases h
  · split at h
    · unfold Transaction.gasStorageRegime at h
      split at h
      · cases h
      split at h <;> cases h
    · split at h
      · split at h <;> cases h
      · cases h

/-- Art. 4(2): a transaction concluded on an OMP is never under the six-monthly regime (it is
    reported continuously under Art. 3 through the OMP). -/
theorem semiannual_not_omp (t : Transaction) (h : t.regime = .semiannual) :
    t.onOMP = false ∧ ∃ c, t.consumptionUnit = some c ∧ unitThresholdGWh ≤ c := by
  unfold Transaction.regime at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · split at h <;> cases h
  unfold Transaction.powerGasRegime at h
  split at h
  · cases h
  split at h
  · split at h <;> cases h
  · split at h <;> cases h
  · cases h
  · split at h
    · unfold Transaction.gasStorageRegime at h
      split at h
      · cases h
      split at h <;> cases h
    · split at h
      · rename_i c hc
        split at h
        · rename_i hb
          simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hb
          exact ⟨hb.2, c, hc, hb.1⟩
        · cases h
      · cases h

/-- REMIT Art. 2(4), (5) against Art. 4(2) at the boundary: a single plant of exactly
    600 GWh/year meets the "600 GWh/year or more" of Art. 4(2), but a final customer whose
    consumption capacity is not "greater than" 600 GWh is outside REMIT, so its supply contract
    is not reportable at all. -/
theorem boundary_600 :
    unitThresholdGWh ≤ 600 ∧
    ({ commodity := .electricity, type := .supply, consumptionUnit := some 600,
       plants := [⟨600, false⟩], date := ⟨2028, 1, 10⟩ } : Transaction).regime =
      .notReportable ∧
    ({ commodity := .electricity, type := .supply, consumptionUnit := some 601,
       plants := [⟨601, false⟩], date := ⟨2028, 1, 10⟩ } : Transaction).regime =
      .semiannual := by decide

/-- Art. 5(1)(a): concluded on an OMP, an intragroup power trade is reported continuously;
    off the OMP it is reportable only upon request. -/
theorem intragroup_omp :
    ({ commodity := .electricity, type := .supply, intragroup := true, onOMP := true,
       standard := true, date := ⟨2028, 1, 10⟩ } : Transaction).regime = .continuous ∧
    ({ commodity := .electricity, type := .supply, intragroup := true,
       date := ⟨2028, 1, 10⟩ } : Transaction).regime = .onRequest .intragroup := by decide

/-! ## Registration and records (Arts. 4(10), 4(11), 5(2), 5(3)) -/

/-- Arts. 4(10) and 5(2): transactions that do not, alone, oblige a participant to register with
    its national regulatory authority under REMIT Art. 9(1): hydrogen exemptions (a) and (b), and
    request-only points (b), (c) and (d). Not hydrogen exemption (c), nor intragroup
    transactions. -/
def Regime.registrationExempt : Regime → Bool
  | .exemptHydrogen .smallFacility | .exemptHydrogen .confinedNetwork => true
  | .onRequest .smallElectricity | .onRequest .smallGas | .onRequest .upstreamPipeline => true
  | .notReportable => true
  | _ => false

/-- REMIT Art. 9(1) as qualified by Arts. 4(10) and 5(2): registration is needed unless every
    transaction of the participant is in an exempted category or not reportable at all. -/
def registrationRequired (ts : List Transaction) : Bool :=
  ts.any fun t => !t.regime.registrationExempt

/-- Adding transactions never removes the need to register. -/
theorem registration_mono (ts us : List Transaction) (h : registrationRequired ts = true) :
    registrationRequired (ts ++ us) = true := by
  simp only [registrationRequired, List.any_append, Bool.or_eq_true]
  exact Or.inl h

/-- Arts. 4(11) and 5(3): records are kept for at least five years after conclusion; not for the
    hydrogen transactions exempted by Art. 4(9), nor for transactions outside Arts. 4 and 5. -/
def recordsUntil (t : Transaction) : Option Date :=
  match t.regime with
  | .semiannual | .annualCapacity | .monthlyBalancing | .monthlyGasStorage _ | .annualHydrogen
  | .onRequest _ => some (t.date.addMonths 60)
  | _ => none

/-- Art. 4(11), second sentence: no record-keeping duty for exempted hydrogen transactions. -/
theorem exempt_no_records (t : Transaction) (e : HydrogenExemption)
    (h : t.regime = .exemptHydrogen e) : recordsUntil t = none := by
  simp [recordsUntil, h]

/-! ## Reporting deadlines (Arts. 4 and 10) -/

/-- The last day of the `n`-th month after the month of `d` (`n = 0`: the month of `d`). -/
def monthEnd (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) + n
  ⟨idx / 12, idx % 12 + 1, daysInMonth (idx / 12) (idx % 12 + 1)⟩

/-- The last day of a month is a valid date. -/
theorem monthEnd_valid (d : Date) (n : Nat) (hy : 1 ≤ d.year) : (monthEnd d n).Valid := by
  have h12 : (d.year * 12 + (d.month - 1) + n) % 12 < 12 := Nat.mod_lt _ (by omega)
  have hp := daysInMonth_pos ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1) (by omega) (by omega)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [monthEnd] <;> omega

/-- Each later month ends strictly later. -/
theorem monthEnd_lt (d : Date) (n : Nat) (hy : 1 ≤ d.year) :
    monthEnd d n < monthEnd d (n + 1) := by
  show (monthEnd d n).toDays < (monthEnd d (n + 1)).toDays
  apply Date.toDays_lt_of_key_lt (monthEnd_valid d n hy) (monthEnd_valid d (n + 1) hy)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have h12 : (d.year * 12 + (d.month - 1) + (n + 1)) % 12 < 12 := Nat.mod_lt _ (by omega)
  have h2 := daysInMonth_pos ((d.year * 12 + (d.month - 1) + (n + 1)) / 12)
    ((d.year * 12 + (d.month - 1) + (n + 1)) % 12 + 1) (by omega) (by omega)
  simp only [monthEnd, Date.key]
  omega

/-- Art. 4(2): last day of the first month of the following semester. -/
def semiannualDeadline (d : Date) : Date :=
  if d.month ≤ 6 then ⟨d.year, 7, 31⟩ else ⟨d.year + 1, 1, 31⟩

/-- Arts. 4(3), 4(8): last day of the first month of the following year. -/
def annualDeadline (d : Date) : Date := ⟨d.year + 1, 1, 31⟩

/-- Art. 4: the deadline of the periodic regimes for a transaction concluded on `d`
    (`none` for the other regimes). -/
def Regime.periodicDeadline (r : Regime) (d : Date) : Option Date :=
  match r with
  | .semiannual => some (semiannualDeadline d)
  | .annualCapacity | .annualHydrogen => some (annualDeadline d)
  | .monthlyBalancing => some (monthEnd d 2)
  | .monthlyGasStorage _ => some (monthEnd d 1)
  | _ => none

/-- Art. 4(4) to (7): gas storage transactions are due a month before balancing transactions of
    the same month; Art. 11(4): imbalance settlement data a month later still. -/
theorem monthly_deadlines_order (d : Date) (hy : 1 ≤ d.year) :
    monthEnd d 1 < monthEnd d 2 ∧ monthEnd d 2 < monthEnd d 3 :=
  ⟨monthEnd_lt d 1 hy, monthEnd_lt d 2 hy⟩

/-- Art. 4(2) and (8): the six-monthly deadline never falls after the yearly one. -/
theorem semiannual_le_annual (d : Date) (hy : 1 ≤ d.year) :
    semiannualDeadline d ≤ annualDeadline d := by
  unfold semiannualDeadline annualDeadline
  split
  · show Date.toDays _ ≤ Date.toDays _
    apply Nat.le_of_lt
    refine Date.toDays_lt_of_key_lt (a := ⟨d.year, 7, 31⟩) (b := ⟨d.year + 1, 1, 31⟩)
      ?_ ?_ ?_
    · refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]
    · refine ⟨Nat.succ_le_succ (Nat.zero_le _), ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]
    · show d.year * 10000 + 7 * 100 + 31 < (d.year + 1) * 10000 + 1 * 100 + 31
      omega
  · exact Nat.le_refl _

/-- Art. 10: the working-day limit for continuous reporting: two for standard contracts
    (Art. 10(1), (4)) and for auctions with hidden orders (Art. 10(2)), ten for non-standard
    contracts and their executions (Art. 10(3), (5)). -/
def workingDayLimit (t : Transaction) (hiddenAuction : Bool := false) : Nat :=
  if t.standard || hiddenAuction then 2 else 10

/-- Art. 10(1) to (5): the last day (day number) to report a continuous transaction, counted
    from the conclusion, order, lifecycle event, auction or allocation results (`event`);
    `none` for LNG market data, due as close to real time as possible (Art. 10(6)). -/
def continuousDeadline (hol : List Date) (t : Transaction) (event : Date)
    (hiddenAuction : Bool := false) : Option Nat :=
  if t.category = .lngMarketData then none
  else some (addWorkingDays hol event.toDays (workingDayLimit t hiddenAuction))

/-- Art. 10: a standard contract is never due later than the same contract would be if it were
    non-standard. -/
theorem standard_not_later (hol : List Date) (t : Transaction) (event : Date) :
    addWorkingDays hol event.toDays (workingDayLimit { t with standard := true }) ≤
      addWorkingDays hol event.toDays (workingDayLimit { t with standard := false }) := by
  apply EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono
  simp [workingDayLimit]

/-- Art. 10: every continuous deadline is at least two calendar days after the event. -/
theorem continuous_at_least_two (hol : List Date) (t : Transaction) (event : Date) (n : Nat)
    (h : continuousDeadline hol t event = some n) : event.toDays + 2 ≤ n := by
  unfold continuousDeadline at h
  split at h
  · cases h
  · cases h
    have h2 : 2 ≤ workingDayLimit t false := by unfold workingDayLimit; split <;> omega
    have := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol event.toDays
      (workingDayLimit t false)
    exact Nat.le_trans (by omega) this

/-! ## Reporting channels (Arts. 8, 9, 13 and 14) -/

/-- The persons who send transaction data to the Agency under Arts. 8 and 9. -/
inductive Channel where
  /-- Art. 8(1): the OMP, for all participants active on it. -/
  | omp
  /-- Art. 9(2)(a): the operator of a trade-matching system connecting two or more OMPs, for
      the information not available to the OMPs. -/
  | tradeMatchingSystem
  /-- Art. 8(4): the market participant, for transactions outside an OMP (through an RRM). -/
  | marketParticipant
  /-- Art. 8(6)(a): a trade repository (EMIR). -/
  | tradeRepository
  /-- Art. 8(6)(b): an approved reporting mechanism (MiFIR). -/
  | approvedReportingMechanism
  /-- Art. 8(6)(c), (d): a competent authority or ESMA. -/
  | authority
  deriving DecidableEq, Repr

/-- The corresponding reporter of REMIT Art. 8(4). -/
def Channel.toRemit : Channel → REMIT.Reporter
  | .omp | .tradeMatchingSystem => .omp
  | .marketParticipant => .participant
  | .tradeRepository => .tradeRepository
  | .approvedReportingMechanism => .tradeReportingSystem
  | .authority => .authority

/-- How a transaction already reported under financial regulation was reported (Art. 8(6)). -/
inductive FinancialReport where
  /-- Not reported under MiFIR or EMIR. -/
  | none
  /-- Art. 9 of EMIR (Regulation 648/2012), to a trade repository. -/
  | emir
  /-- Art. 26 of MiFIR (Regulation 600/2014), through an ARM. -/
  | mifirARM
  /-- Art. 26 of MiFIR, directly to the competent authority. -/
  | mifirAuthority
  deriving DecidableEq, Repr

/-- Arts. 8(1), 8(4), 8(6) and 9(2): who sends the transaction data. Data of transactions on an
    OMP come from the OMP (or, for what the OMPs lack, from a trade-matching system connecting
    two or more OMPs); other transactions reported under EMIR or MiFIR come from the trade
    repository, ARM or authority; the rest from the participant. -/
def Transaction.channel (t : Transaction) (fin : FinancialReport)
    (tmsHoldsMissingData : Bool := false) : Channel :=
  if t.onOMP then (if tmsHoldsMissingData then .tradeMatchingSystem else .omp)
  else match fin with
    | .emir => .tradeRepository
    | .mifirARM => .approvedReportingMechanism
    | .mifirAuthority => .authority
    | .none => .marketParticipant

/-- Art. 8(1), last subparagraph: participants never report the data of their OMP trades
    themselves. -/
theorem omp_trades_not_by_participant (t : Transaction) (fin : FinancialReport) (b : Bool)
    (h : t.onOMP = true) : t.channel fin b ≠ .marketParticipant := by
  simp only [Transaction.channel, h, ite_true]
  split <;> simp

/-- Arts. 8(1), 8(7) and REMIT Art. 8(1): whenever someone other than the participant sends the
    data, the participant's own reporting obligation under REMIT is fulfilled. -/
theorem others_fulfil (c : Channel) (h : c ≠ .marketParticipant) :
    REMIT.reportingFulfilled c.toRemit false = true := by
  cases c <;> simp_all [Channel.toRemit, REMIT.reportingFulfilled]

/-- Art. 8(7) agrees with REMIT Art. 8(3): a participant that reported under MiFIR or EMIR is
    exempt from reporting the same details again. -/
theorem mifir_emir_agrees : REMIT.doubleReportingExempt Channel.marketParticipant.toRemit true =
    true := rfl

/-- Art. 13(1): the information that goes to the Agency through RRMs: Arts. 3 to 6, 7(2), 9, 11
    and 12. Art. 13(2): inside information goes through IIPs. -/
def throughRRM : Provision → Bool
  | .at 3 _ | .at 4 _ | .at 5 _ | .at 6 _ | .at 7 2 | .at 9 _ | .at 11 _ | .at 12 _ => true
  | _ => false

/-- Every duty to report a transaction runs through an RRM (Art. 13(1)). -/
theorem duties_through_rrm (t : Transaction) (h : t.regime.isDuty = true) :
    throughRRM t.regime.provision = true := by
  cases hr : t.regime <;> rw [hr] at h <;> simp_all [Regime.isDuty, Regime.provision, throughRRM]

/-- Art. 8(8): a report made by an RRM or one counterparty on behalf of `onBehalf`
    counterparties is complete only with a full set of counterparty data for each. -/
def reportComplete (onBehalf counterpartyDataSets : Nat) : Bool :=
  onBehalf ≤ counterpartyDataSets

/-- Who bears a reporting failure (Art. 14(1) and (3)). -/
inductive Party where
  /-- The person required to report (or the participant disclosing inside information). -/
  | reportingPerson
  /-- A third party (an RRM or other) to which the failure is attributable. -/
  | thirdParty
  /-- The IIP to which the failure is attributable. -/
  | iip
  deriving DecidableEq, Repr

/-- Art. 14(1), second subparagraph, and 14(3), second subparagraph: the person required to
    report is responsible, except for failures attributable to a third party or the IIP. -/
def responsible (attributable : Party) : Party := attributable

/-- Art. 14(1): a failure attributable to a third party is never borne by the reporting person. -/
theorem third_party_failure : responsible .thirdParty ≠ .reportingPerson := by decide

/-! ## Exposure reporting (Art. 6) -/

/-- Art. 6(1): a reference period, the quarter `q` (1 to 4) of a year. -/
structure Quarter where
  /-- The year. -/
  year : Nat
  /-- The quarter, 1 to 4. -/
  q : Nat
  deriving DecidableEq, Repr

/-- The last day of the reference period. -/
def Quarter.lastDay (r : Quarter) : Date := ⟨r.year, 3 * r.q, daysInMonth r.year (3 * r.q)⟩

/-- Art. 6(1): the report is due by the last day of the month following the quarter. -/
def Quarter.due (r : Quarter) : Date := monthEnd r.lastDay 1

/-- Art. 6(2), (3)(e): the report covers positions for the 18 months following the last day of
    the reference period, month by month, up to the end of the eighteenth month. -/
def horizonMonths : Nat := 18

/-- The last day of the horizon of a report. -/
def Quarter.horizonEnd (r : Quarter) : Date := monthEnd r.lastDay horizonMonths

/-- Art. 6(1): the first report takes place in October 2027, read as the report for the third
    quarter of 2027. -/
def firstReferencePeriod : Quarter := ⟨2027, 3⟩

/-- Whether a report is due for the reference period (from the first one on). -/
def Quarter.reported (r : Quarter) : Bool :=
  decide (firstReferencePeriod.year < r.year) ||
    (r.year == firstReferencePeriod.year && decide (firstReferencePeriod.q ≤ r.q))

/-- Art. 6(1): the first report is due on 31 October 2027, in October 2027 as the text says, and
    the third quarter of 2027 is the first whose report falls on or after Art. 6 applies. -/
theorem first_report_october :
    firstReferencePeriod.due = ⟨2027, 10, 31⟩ ∧
    exposureStart ≤ firstReferencePeriod.due ∧
    (⟨2027, 2⟩ : Quarter).due < ⟨2027, 10, 1⟩ := by
  decide

/-- Art. 6(5): the 600 GWh threshold, in MWh. -/
def exposureThresholdMWh : Nat := 600000

/-- Art. 6(5), second subparagraph: the sum of absolute monthly values (MWh). -/
def sumAbs : List Int → Nat
  | [] => 0
  | x :: xs => x.natAbs + sumAbs xs

/-- Art. 6(5): for one commodity, the report is required unless the positions are below
    600 GWh. -/
def exposureRequired (monthly : List Int) : Bool := exposureThresholdMWh ≤ sumAbs monthly

/-- Art. 6(1), (5), (6): whether a participant must report the exposure for a commodity, given
    its monthly positions; system operators purchasing solely for system needs report only upon
    request. -/
def mustReportExposure (systemNeedsOnly : Bool) (monthly : List Int) : Bool :=
  !systemNeedsOnly && exposureRequired monthly

/-- Art. 6(5): no netting across months: the absolute value of the net position never exceeds
    the sum of absolute monthly values. -/
theorem no_netting (l : List Int) : (l.foldr (· + ·) 0).natAbs ≤ sumAbs l := by
  induction l with
  | nil => simp [sumAbs]
  | cons x xs ih =>
    simp only [List.foldr_cons, sumAbs]
    exact Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add_left ih _)

/-- Art. 6(5): opposite positions never cancel: a participant long 400 GWh in one month and short
    400 GWh in another must report, although its net position is nil. -/
theorem opposite_positions_report :
    exposureRequired [400000, -400000] = true ∧
    ([400000, -400000] : List Int).foldr (· + ·) 0 = 0 := by decide

/-- Art. 6(5): adding months of positions can only bring a participant above the threshold. -/
theorem exposure_mono (l m : List Int) (h : exposureRequired l = true) :
    exposureRequired (l ++ m) = true := by
  have key : ∀ l : List Int, sumAbs (l ++ m) = sumAbs l + sumAbs m := by
    intro l
    induction l with
    | nil => simp [sumAbs]
    | cons x xs ih => simp only [List.cons_append, sumAbs, ih]; omega
  simp only [exposureRequired, decide_eq_true_eq] at *
  rw [key]; omega

/-! ## Details and tables (Art. 7) -/

/-- Art. 7(1) and (2): the Annex table for a transaction reported under Art. 3 or LNG data;
    `none` outside those (hydrogen details are those of Art. 7(3)). Executions of non-standard
    contracts specifying at least an outright volume and price use Table 1. -/
def Transaction.table (t : Transaction) (viaTMS outrightVolumeAndPrice : Bool) : Option Nat :=
  if t.category = .lngMarketData then some 1
  else if t.commodity = .hydrogen then none
  else if viaTMS && t.standard && t.type != .storage then some 5
  else if t.type = .transportation then
    some (if t.commodity = .electricity then 3 else 4)
  else if t.standard || outrightVolumeAndPrice then some 1
  else some 2

/-- Art. 7(3): the details of hydrogen transactions. -/
inductive HydrogenDetail where
  /-- (a) the Agency's registration code of the market participants. -/
  | registrationCode
  /-- (b) the timestamp. -/
  | timestamp
  /-- (c) the delivery profile, where applicable. -/
  | deliveryProfile
  /-- (d) the type of hydrogen (renewable, low-carbon), where applicable. -/
  | hydrogenType
  /-- (e) price and quantity. -/
  | priceQuantity
  /-- (f) delivery point or zone. -/
  | deliveryPoint
  /-- (g) the traded contract. -/
  | tradedContract
  deriving DecidableEq, Repr

/-- Art. 7(3): points (c) and (d) apply only "where applicable". -/
def HydrogenDetail.always : HydrogenDetail → Bool
  | .deliveryProfile | .hydrogenType => false
  | _ => true

/-- Art. 7(3): a hydrogen report is complete if it has every unconditional detail and the
    conditional details that apply. -/
def hydrogenReportComplete (provided applicable : List HydrogenDetail) : Bool :=
  [HydrogenDetail.registrationCode, .timestamp, .deliveryProfile, .hydrogenType, .priceQuantity,
    .deliveryPoint, .tradedContract].all
    fun x => !(x.always || applicable.contains x) || provided.contains x

/-! ## Fundamental data (Arts. 11 and 12) -/

/-- The fundamental data flows of Arts. 11 and 12. -/
inductive Fundamental where
  /-- Art. 11(1), (2): transparency platform data of Arts. 6 to 17 of Regulation 543/2013. -/
  | entsoeData
  /-- Art. 11(2), second subparagraph: unavailability of consumption units (Art. 7(1) of
      Regulation 543/2013), disaggregated. -/
  | consumptionUnavailability
  /-- Art. 11(2), third subparagraph: actual generation per unit (Art. 16(1)(a) of Regulation
      543/2013). -/
  | actualGeneration
  /-- Art. 11(3): final nominations between bidding zones. -/
  | electricityNominations
  /-- Art. 11(4): imbalance settlement data per balance responsible party. -/
  | imbalanceSettlement
  /-- Art. 12(1): Union-wide central platform data. -/
  | entsogData
  /-- Art. 12(2): day-ahead nominations and final re-nominations. -/
  | gasNominations
  /-- Art. 12(3), (4): LNG capacity, send-out and inventory. -/
  | lngCapacity
  /-- Art. 12(5)(a), (6): LNG unloading and reloading. -/
  | lngCargo
  /-- Art. 12(5)(b), (6): planned LNG unloading and reloading for the next month. -/
  | lngPlanned
  /-- Art. 12(7), (8): storage capacity, stock, injections and withdrawals. -/
  | storageFacility
  /-- Art. 12(9): gas stored by each market participant. -/
  | storagePerParticipant
  deriving DecidableEq, Repr

/-- The reporting entities of Arts. 11 and 12. -/
inductive FundamentalReporter where
  /-- The ENTSO for Electricity. -/
  | entsoE
  /-- The ENTSO for Gas. -/
  | entsoG
  /-- An electricity TSO. -/
  | electricityTSO
  /-- A gas TSO. -/
  | gasTSO
  /-- An LNG system operator. -/
  | lngSystemOperator
  /-- A storage system operator. -/
  | storageSystemOperator
  deriving DecidableEq, Repr

/-- Arts. 11 and 12: who reports each flow. -/
def Fundamental.reporter : Fundamental → FundamentalReporter
  | .entsoeData | .consumptionUnavailability | .actualGeneration => .entsoE
  | .electricityNominations | .imbalanceSettlement => .electricityTSO
  | .entsogData => .entsoG
  | .gasNominations => .gasTSO
  | .lngCapacity | .lngCargo | .lngPlanned => .lngSystemOperator
  | .storageFacility | .storagePerParticipant => .storageSystemOperator

/-- The provision of each flow, for Art. 17. -/
def Fundamental.provision : Fundamental → Provision
  | .entsoeData | .consumptionUnavailability | .actualGeneration => .at 11 2
  | .electricityNominations => .at 11 3
  | .imbalanceSettlement => .at 11 4
  | .entsogData => .at 12 1
  | .gasNominations => .at 12 2
  | .lngCapacity => .at 12 3
  | .lngCargo | .lngPlanned => .at 12 5
  | .storageFacility => .at 12 7
  | .storagePerParticipant => .at 12 9

/-- Arts. 11 and 12: the working days after the event within which the flow is due, `none` for
    flows due as soon as available, monthly or in advance. -/
def Fundamental.workingDays : Fundamental → Option Nat
  | .consumptionUnavailability | .actualGeneration => some 1
  | .electricityNominations | .gasNominations | .lngCapacity | .lngCargo | .storageFacility
  | .storagePerParticipant => some 2
  | _ => none

/-- Art. 12(9) with Art. 16(2), third subparagraph: until 28 April 2028 old Art. 9(9) applies,
    with its "following working day"; from 29 April 2028, two working days. -/
def storagePerParticipantDays (reportingDay : Date) : Nat :=
  if reportingDay < secondWave then 1 else 2

/-- Arts. 11, 12 and 16(2): the last day (day number) for a fundamental data flow about an
    event of `event`, reported under the rules applicable on `event`; for imbalance settlement
    the end of the third month after the month of settlement, for planned LNG unloading the day
    before the month concerned (`event` is then any day of that month). -/
def fundamentalDeadline (hol : List Date) (f : Fundamental) (event : Date) : Option Nat :=
  match f with
  | .storagePerParticipant =>
      some (addWorkingDays hol event.toDays (storagePerParticipantDays event))
  | .imbalanceSettlement => some (monthEnd event 3).toDays
  | .lngPlanned => some (Date.toDays ⟨event.year, event.month, 1⟩ - 1)
  | _ => f.workingDays.map (addWorkingDays hol event.toDays)

/-- Art. 12(9) against old Art. 9(9): the change on 29 April 2028 never shortens the time to
    report the gas stored by a participant. -/
theorem storage_deadline_relaxed (e₁ e₂ : Date) (h₁ : e₁ < secondWave)
    (h₂ : ¬ e₂ < secondWave) :
    storagePerParticipantDays e₁ < storagePerParticipantDays e₂ := by
  simp [storagePerParticipantDays, h₁, h₂]

/-- Art. 12(2) to (9) compared with Regulation 1348/2014, Art. 9(2), (4), (6), (8) and (9): two
    following working days instead of the following working day, always strictly later. -/
theorem gas_fundamental_later (hol : List Date) (event : Date) :
    addWorkingDays hol event.toDays 1 < addWorkingDays hol event.toDays 2 := by
  have h := EuLaw.Institutions.AccessToDocuments.addWorkingDays_add hol event.toDays 1 1
  have h2 := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol
    (addWorkingDays hol event.toDays 1) 1
  show EuLaw.Institutions.AccessToDocuments.addWorkingDays hol event.toDays 1 <
    EuLaw.Institutions.AccessToDocuments.addWorkingDays hol event.toDays (1 + 1)
  rw [h]; exact h2

/-- Art. 11(2), second subparagraph, reuses Art. 7(1) of Regulation 543/2013: only consumption
    units of 100 MW or more are in the disaggregated next-working-day data. -/
def inDisaggregatedData (unitMW : Nat) : Bool := ElectricityTransparency.reportable unitMW

/-- A 90 MW consumption unit is not in that data; a 100 MW unit is. -/
theorem disaggregated_threshold :
    inDisaggregatedData 90 = false ∧ inDisaggregatedData 100 = true := by decide

/-! ## Repeal and transition (Art. 16) -/

/-- The provisions of Implementing Regulation 1348/2014 distinguished by Art. 16. -/
inductive OldProvision where
  /-- Art. 3 (list of reportable contracts), kept until 29 October 2027. -/
  | art3
  /-- Art. 11(1) (technical and organisational requirements for reporting parties), kept until
      29 October 2027. -/
  | art11_1
  /-- The Annex (reportable details), kept until 29 October 2027. -/
  | annex
  /-- Art. 9(5) (LNG unloading and reloading), kept until 29 April 2028. -/
  | art9_5
  /-- Art. 9(9) (gas stored per participant), kept until 29 April 2028. -/
  | art9_9
  /-- Art. 10(1) (web feeds of inside information), kept until 29 April 2028. -/
  | art10_1
  /-- Any other provision, repealed on 29 April 2026. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 16(1), (2): the date on which the old provision ceases to apply ("until", exclusive). -/
def OldProvision.untilDate : OldProvision → Date
  | .art3 | .art11_1 | .annex => firstWave
  | .art9_5 | .art9_9 | .art10_1 => secondWave
  | .other => repeal1348

/-- Whether the old provision still applies on the date (it applied since before 2026). -/
def OldProvision.appliesOn (o : OldProvision) (d : Date) : Bool := decide (d < o.untilDate)

/-- The provision of this Regulation that takes over each old provision kept by Art. 16(2):
    Art. 3 by Art. 3, the Annex by the Annex, Art. 9(5) by Art. 12(5), Art. 9(9) by Art. 12(9),
    and the web feeds of Art. 10(1) by the IIP reports of Art. 13(2). Old Art. 11(1) has no
    counterpart here: the requirements for RRMs move to REMIT Art. 9a and Delegated Regulation
    2026/255. -/
def OldProvision.successor : OldProvision → Option Provision
  | .art3 => some (.at 3 0)
  | .annex => some .annex
  | .art9_5 => some (.at 12 5)
  | .art9_9 => some (.at 12 9)
  | .art10_1 => some (.at 13 2)
  | _ => none

/-- Arts. 16(2) and 17: each kept provision ceases on the very day its successor applies. -/
theorem seamless (o : OldProvision) (p : Provision) (h : o.successor = some p) :
    applicationDate p = o.untilDate := by
  cases o <;> simp [OldProvision.successor] at h <;> subst h <;> decide

/-- Arts. 16 and 17: the repeal leaves no gap: on every date, either the old provision or its
    successor applies. -/
theorem no_gap (o : OldProvision) (p : Provision) (h : o.successor = some p) (d : Date) :
    (o.appliesOn d || applies p d) = true := by
  have hs := seamless o p h
  simp only [OldProvision.appliesOn, applies, hs, Bool.or_eq_true, decide_eq_true_eq]
  show d.toDays < _ ∨ _ ≤ d.toDays
  omega

/-- Arts. 16 and 17: and no overlap: the old provision and its successor never apply on the same
    day (with "until" read as exclusive). -/
theorem no_overlap (o : OldProvision) (p : Provision) (h : o.successor = some p) (d : Date) :
    (o.appliesOn d && applies p d) = false := by
  have hs := seamless o p h
  simp only [OldProvision.appliesOn, applies, hs, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  show ¬ d.toDays < _ ∨ ¬ _ ≤ d.toDays
  omega

/-- Arts. 16(1) and 17(1): the general repeal and the provisions of this Regulation that apply
    from entry into force meet on the same day. -/
theorem general_repeal_seamless : OldProvision.other.untilDate = Stage.inForce.date := by
  simp only [OldProvision.untilDate, Stage.date, entryIntoForce_eq]; decide

/-- Art. 16(2): old Art. 11(1) (requirements for reporting parties) is kept exactly until the new
    Art. 3 continuous reporting applies. -/
theorem art11_1_until_art3 : OldProvision.art11_1.untilDate = applicationDate (.at 3 0) := by
  decide

/-- Arts. 16(2) and 17(3): continuous reporting of a transaction concluded on any date is
    governed by old Art. 3 or new Art. 3, never by neither (the coverage of each list is that of
    its own text: electricity storage, for instance, is only in the new list). -/
theorem continuous_no_gap (d : Date) :
    (OldProvision.art3.appliesOn d || applies Regime.continuous.provision d) = true :=
  no_gap .art3 (.at 3 0) rfl d

/-- Art. 16(2), second subparagraph: the rules governing a transaction. -/
inductive Rules where
  /-- Implementing Regulation 1348/2014. -/
  | old
  /-- This Regulation. -/
  | new
  deriving DecidableEq, Repr

/-- Art. 16(2), second subparagraph: transactions reported under old Art. 3 stay under the old
    requirements; updates made from the date of application (of the new Art. 3, 29 October 2027)
    follow this Regulation. -/
def rulesFor (reportedUnderOldArt3 : Bool) (update : Option Date) : Rules :=
  if !reportedUnderOldArt3 then .new
  else match update with
    | some u => if firstWave ≤ u then .new else .old
    | none => .old

/-- Art. 16(2): an old report is never re-done; only later updates follow the new rules. -/
theorem old_report_kept : rulesFor true none = .old := rfl

/-- Art. 13(2) and old Art. 10(1): who passes inside information to the Agency on the date: web
    feeds of the disclosing participant until 28 April 2028, then reports of the IIP. -/
def insideInformationToAgency (d : Date) : Party :=
  if OldProvision.art10_1.appliesOn d then .reportingPerson else .iip

/-- REMIT Art. 4(1) requires disclosure through an IIP; from 29 April 2028 that IIP also reports
    the information to the Agency (Art. 13(2)). -/
theorem iip_reports_from_second_wave (d : Date) (h : secondWave ≤ d) :
    insideInformationToAgency d = .iip := by
  have : ¬ d < secondWave := Nat.not_lt.mpr h
  simp [insideInformationToAgency, OldProvision.appliesOn, OldProvision.untilDate, this]

/-- Art. 16(3): last day (day number) to backload transactions of the Art. 4 paragraph `para`
    concluded before it applied, outstanding then and not yet reported: 90 days after it
    applies, under Regulation 1182/71. -/
def backloadingDeadline (hol : List Date) (para : Nat) : Nat :=
  periodEnd hol (applicationDate (.at 4 para)) (.days 90)

/-- Art. 16(3): whether a transaction must be backloaded. -/
def mustBackload (t : Transaction) (outstanding alreadyReported : Bool) : Bool :=
  match t.regime.provision with
  | .at 4 p =>
      t.regime.isDuty && decide (t.date < applicationDate (.at 4 p)) && outstanding &&
        !alreadyReported
  | _ => false

/-- Art. 16(3): the backloading period is never shorter than 90 days. -/
theorem backloading_ge (hol : List Date) (para : Nat) :
    (applicationDate (.at 4 para)).toDays + 90 ≤ backloadingDeadline hol para :=
  lastDay_le_periodEnd hol _ (.days 90)

/-- Art. 16(3): a transaction already reported (for instance under old Art. 3(1)(a)(vii), the
    600 GWh contracts) is not backloaded. -/
theorem reported_not_backloaded (t : Transaction) (o : Bool) : mustBackload t o true = false := by
  unfold mustBackload
  split <;> simp

/-- Arts. 4(4), 16(3), 17(4): an electricity balancing transaction is under no reporting duty of
    this Regulation before 29 April 2028 (none of its provisions on such transactions applies,
    and Art. 16(2) keeps old Art. 3 only, which lists supply and transportation contracts); if
    outstanding then, it is backloaded instead. -/
theorem balancing_holiday (t : Transaction) (h : t.regime = .monthlyBalancing) (d : Date)
    (hd : d < secondWave) : t.dutyOn d = false := by
  have : ¬ secondWave.toDays ≤ d.toDays := Nat.not_le.mpr hd
  simp [Transaction.dutyOn, h, Regime.isDuty, Regime.provision, applies, applicationDate, stage,
    Stage.date]
  exact this

end EuLaw.Energy.REMITReporting
