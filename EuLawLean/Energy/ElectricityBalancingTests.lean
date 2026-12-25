import EuLawLean.Energy.ElectricityBalancing

/-!
# Tests for Commission Regulation (EU) 2017/2195 (electricity balancing guideline)

Worked cases: scope, the roles of TSOs, BSPs and BRPs, the dates of Arts. 64 and 65, the four
European platforms, cost sharing, gate closure, a common merit order list with marginal
pricing, payments under Tables 1 and 2, single and dual imbalance pricing with the bounds of
Art. 55, the imbalance settlement period, transfers, cross-zonal capacity caps, neutrality and
derogations. The approval dates of the platform frameworks are illustrative (see the module
docstring).
-/

namespace EuLaw.Energy.ElectricityBalancingTests

open EuLaw.Time EuLaw.Energy.ElectricityBalancing

/-! ## Scope and roles (Arts. 1, 14, 16, 18) -/

-- Art. 1(3): an interconnected Union system is covered; an isolated island system is not.
#guard TransmissionSystem.inScope ⟨true, false⟩ == true
#guard TransmissionSystem.inScope ⟨true, true⟩ == false
-- Art. 1(6): Switzerland with Union law and an agreement, or with an unscheduled flow risk.
#guard swissParticipationPossible true true false == true
#guard swissParticipationPossible true false false == false
#guard swissParticipationPossible false false true == true

-- Art. 14(2): a TSO with central dispatching in 2017 that notified may keep it.
#guard dispatchModelLawful .centralDispatching true true == true
#guard dispatchModelLawful .centralDispatching true false == false
#guard dispatchModelLawful .selfDispatching false false == true

-- Art. 16(6): a locally activated specific product with an exemption and a justification.
#guard predeterminedPriceLawful .specificLocal true true == true
#guard predeterminedPriceLawful .specificConverted true true == false

-- Art. 16 and Art. 18(4)(d): a prequalified BSP whose bid is assigned to two BRPs.
#guard BspBid.admissible ⟨true, true, 2⟩ == true
#guard BspBid.admissible ⟨false, true, 2⟩ == false
#guard BspBid.admissible ⟨true, false, 1⟩ == false

/-! ## Dates (Arts. 64, 65) -/

#guard entryDate == ⟨2017, 12, 18⟩
#guard appliesFrom 55 false == ⟨2018, 12, 18⟩
#guard appliesFrom 19 false == ⟨2017, 12, 18⟩
#guard appliesFrom 19 true == ⟨2019, 12, 31⟩
#guard afterEntry 36 == ⟨2020, 12, 18⟩

/-! ## Platforms (Arts. 19 to 22, 5) -/

-- Imbalance netting: framework approved on 24 June 2020, go-live by 24 June 2021.
#guard Platform.imbalanceNetting.implementationDeadline ⟨2020, 6, 24⟩ none == ⟨2021, 6, 24⟩
#guard Platform.imbalanceNetting.designationDeadline ⟨2020, 6, 24⟩ == ⟨2020, 12, 24⟩
-- Automatic FRR: approval on 24 January 2020, go-live by 24 July 2022.
#guard Platform.automaticFrr.implementationDeadline ⟨2020, 1, 24⟩ none == ⟨2022, 7, 24⟩
-- With a modification approved on 1 March 2021, twelve months after it instead.
#guard Platform.automaticFrr.implementationDeadline ⟨2020, 1, 24⟩ (some ⟨2021, 3, 1⟩) ==
  ⟨2022, 3, 1⟩
#guard Platform.manualFrr.modificationProposalDeadline ⟨2020, 1, 24⟩ == ⟨2021, 7, 24⟩
-- Replacement reserves: one year after approval, no modification procedure.
#guard Platform.replacementReserves.implementationDeadline ⟨2018, 7, 1⟩ none == ⟨2019, 7, 1⟩
#guard Platform.replacementReserves.modifiable == false
#guard Platform.replacementReserves.approver == .regionalAuthorities
#guard Platform.manualFrr.approver == .agency
#guard Platform.imbalanceNetting.usesCommonMeritOrder == false
#guard Platform.imbalanceNetting.functions ==
  [.imbalanceNettingProcess, .tsoTsoSettlement]

/-! ## Cost sharing (Art. 23(3)) -/

-- 80 000 EUR of common costs, four countries; one country with 100 of 400 TWh.
#guard countryShare 8000000 4 100 400 == 1500000
-- A large country with half the consumption pays more.
#guard countryShare 8000000 4 200 400 == 2750000
#guard perTsoShare 8000000 5 == 400000

/-! ## Gate closure and activation (Arts. 24, 29, 31) -/

-- Art. 24(2)(b): a 25-minute BEGCT with a 60-minute intraday gate closure is fine.
#guard begctLawful 25 60 == true
#guard begctLawful 70 60 == false
-- Art. 24(3): at 30 minutes before real time, a bid can still be updated; at 25 it cannot.
#guard bidUpdateAllowed 30 25 == true
#guard bidUpdateAllowed 25 25 == false
-- Art. 24(5): an integrated scheduling gate closure eight hours ahead is the limit.
#guard ispGctLawful 480 60 == true
#guard ispGctLawful 481 60 == false
#guard ispGctLawful 60 60 == false
-- Art. 29(2): early activation in the alert state when it helps.
#guard activationLawful false .alert true false == true
#guard activationLawful false .normal true true == true
-- Art. 31(11).
#guard localOnlyBalancingAllowed .emergency true true == true
#guard localOnlyBalancingAllowed .normal true true == false

/-! ## Common merit order list and marginal pricing (Arts. 29 to 31) -/

/-- Four upward mFRR bids in one market time unit (prices in cents per MWh). -/
def bids : List Bid :=
  [ ⟨1, 12000, 50, .balancing⟩, ⟨2, 8000, 100, .balancing⟩,
    ⟨3, 15000, 80, .balancing⟩, ⟨4, 9500, 40, .balancing⟩ ]

#guard (meritOrder bids).map (·.bsp) == [2, 4, 1, 3]
-- A demand of 170 MW activates BSPs 2 and 4 in full and 30 MW of BSP 1.
#guard (activate 170 (meritOrder bids)).map (fun b => (b.bsp, b.volume)) ==
  [(2, 100), (4, 40), (1, 30)]
#guard totalVolume (activate 170 (meritOrder bids)) == 170
-- Demand beyond the offered 270 MW activates all of it.
#guard totalVolume (activate 400 (meritOrder bids)) == 270
-- Pay-as-cleared: everyone is paid 120 EUR/MWh, the price of BSP 1.
#guard clearingPrice false (activate 170 (meritOrder bids)) == some 12000
-- A 300 EUR/MWh bid activated for internal congestion does not set the price.
#guard clearingPrice false
  (activate 170 (meritOrder bids) ++ [⟨5, 30000, 20, .internalCongestion⟩]) == some 12000
-- A bid for another purpose sets it only if the methodology says so.
#guard clearingPrice true
  (activate 170 (meritOrder bids) ++ [⟨6, 20000, 10, .other⟩]) == some 20000
#guard clearingPrice false
  (activate 170 (meritOrder bids) ++ [⟨6, 20000, 10, .other⟩]) == some 12000

/-! ## Payments (Tables 1 and 2) -/

-- Table 1: 30 MWh of upward energy at 120 EUR/MWh: the TSO pays the BSP 3 600 EUR.
#guard settlementAmount 30 12000 == 360000
#guard payer 30 12000 == .tso
-- Downward energy at a positive price: the BSP pays.
#guard payer (-30) 5000 == .counterparty
-- Downward energy at a negative price: the TSO pays.
#guard payer (-30) (-2000) == .tso
#guard payer 0 12000 == .nobody

/-! ## Imbalance settlement (Arts. 49, 52, 54, 55) -/

-- A BRP sold 500 MWh, its meters allocate 480 MWh: a 20 MWh shortage.
#guard imbalance 480 500 0 == -20
-- Its BSP delivered 30 MWh of upward energy, metered on top: the adjustment removes it.
#guard imbalance 530 500 (imbalanceAdjustment 30) == 0
-- With 510 MWh metered, the adjustment reveals the same 20 MWh shortage.
#guard imbalance 510 500 (imbalanceAdjustment 30) == -20
-- Single price of 150 EUR/MWh: the shortage costs 3 000 EUR.
#guard imbalanceSettlement (.single 15000) (-20) == -300000
#guard imbalanceSettlement (.single 15000) 20 == 300000
-- Dual pricing: 40 EUR/MWh for a surplus, 150 EUR/MWh for a shortage.
#guard imbalanceSettlement (.dual 4000 15000) 20 == 80000
#guard imbalanceSettlement (.dual 4000 15000) (-20) == -300000

/-- Upward activations only: 100 MWh at 100 EUR and 50 MWh at 130 EUR (average 110 EUR). -/
def upOnly : IspActivations := ⟨[(100, 10000), (50, 13000)], [], 7000⟩

#guard weightedAverage upOnly.upward == some 11000
#guard upOnly.negativeFloor == some 11000
#guard upOnly.positiveCeiling == none
-- A single price of 110 EUR complies, 109.99 EUR does not.
#guard upOnly.compliant 11000 11000 == true
#guard upOnly.compliant 10999 10999 == false

/-- Activations in both directions: upward at 110 EUR, downward 40 MWh at 30 EUR. -/
def both : IspActivations := ⟨[(100, 10000), (50, 13000)], [(40, 3000)], 7000⟩

-- Art. 55(6): a single price of 110 EUR meets the Art. 55(4) floor only, which suffices.
#guard both.compliant 11000 11000 == true
-- 30 EUR meets only the ceiling of Art. 55(5), which also suffices.
#guard both.compliant 3000 3000 == true
-- Dual prices outside both bounds fail.
#guard both.compliant 5000 9000 == false

/-! ## Imbalance settlement period (Art. 53) -/

#guard boundariesCoincide 60 15 == true
#guard boundariesCoincide 15 15 == true
#guard boundariesCoincide 15 30 == false
#guard ispCompliant ⟨2023, 3, 1⟩ 15 false false == true
-- A synchronous area exemption keeps 30 minutes lawful, combined with Reg. 2019/943.
#guard ispLawful ⟨2023, 3, 1⟩ 30 true false == true
#guard ispLawful ⟨2023, 3, 1⟩ 30 false false == false

/-! ## Procurement, transfers, TSO-BSP (Arts. 32, 34, 35) -/

#guard procurementLawful .aFrr true true false == true
#guard procurementLawful .aFrr true false true == true
#guard procurementLawful .aFrr true false false == false
#guard procurementLawful .fcr false false false == true
-- A transfer requested at 22:00 the day before (120 minutes ahead), all conditions met.
#guard CapacityTransfer.mustBeAllowed ⟨120, true, false, false⟩ == true
#guard CapacityTransfer.mustBeAllowed ⟨120, false, false, false⟩ == false
#guard transferExemptionPossible 24 == true
#guard transferExemptionPossible 168 == false
#guard capacityExchangeLawful ⟨2021, 12, 17⟩ .tsoBsp .aFrr false == true
#guard capacityExchangeLawful ⟨2023, 1, 1⟩ .tsoBsp .rr true == true
#guard capacityExchangeLawful ⟨2023, 1, 1⟩ .tsoTso .aFrr false == true

/-! ## Cross-zonal capacity (Arts. 38, 40 to 42) -/

-- Daily product contracted the day before: co-optimised and market-based.
#guard AllocationProcess.coOptimised.applies 24 12 == true
#guard AllocationProcess.marketBased.applies 24 120 == true
#guard AllocationProcess.coOptimised.applies 24 120 == false
-- Monthly product contracted a month ahead: economic efficiency only.
#guard AllocationProcess.economicEfficiency.applies 720 720 == true
#guard AllocationProcess.marketBased.applies 720 720 == false

/-- 1 000 MW available last year, 80 MW allocated a week ahead on an AC border. -/
def acBorder : CapacityAllocation := ⟨80, 1000, false, 0, 168, false, false⟩

#guard AllocationProcess.marketBased.withinCap acBorder == true
#guard AllocationProcess.economicEfficiency.withinCap acBorder == false
#guard AllocationProcess.economicEfficiency.withinCap { acBorder with allocated := 50 } == true
-- 120 MW market-based is over 10 %, unless contracted two days ahead at most.
#guard AllocationProcess.marketBased.withinCap { acBorder with allocated := 120 } == false
#guard AllocationProcess.marketBased.withinCap
  { acBorder with allocated := 120, leadHours := 48 } == true
-- A new 700 MW interconnector: 10 % of installed capacity under Art. 42(2) too.
#guard AllocationProcess.economicEfficiency.withinCap
  ⟨70, 0, true, 700, 720, false, false⟩ == true
-- A DC border before harmonisation is not capped.
#guard AllocationProcess.economicEfficiency.withinCap
  { acBorder with allocated := 300, dcBeforeHarmonisation := true } == true
#guard allocatedCapacityUsable .fcr false == false
#guard allocatedCapacityUsable .fcr true == true
#guard allocatedCapacityUsable .rr false == true

/-! ## Neutrality (Art. 44(2)) -/

#guard chargedToNetworkUsers 1200000 1000000 == 200000
#guard refundedToNetworkUsers 1000000 1200000 == 200000

/-! ## Derogations (Art. 62) -/

-- An imbalance settlement period derogation from 18 December 2020 to 1 January 2025.
#guard derogationGrantable .settlementPeriod ⟨2020, 12, 18⟩ ⟨2025, 1, 1⟩ false == true
#guard derogationGrantable .settlementPeriod ⟨2020, 12, 18⟩ ⟨2025, 1, 2⟩ false == false
-- Request filed on 18 June 2020 for the 18 December 2020 deadline: just in time.
#guard requestInTime ⟨2020, 6, 18⟩ ⟨2020, 12, 18⟩ == true
#guard requestInTime ⟨2020, 6, 19⟩ ⟨2020, 12, 18⟩ == false
#guard decisionDeadline ⟨2020, 7, 1⟩ false == ⟨2021, 1, 1⟩
#guard decisionDeadline ⟨2020, 7, 1⟩ true == ⟨2021, 4, 1⟩
-- Information asked on 1 September, supplied on 2 November: deemed withdrawn.
#guard deemedWithdrawn ⟨2020, 9, 1⟩ (some ⟨2020, 11, 2⟩) false false == true
#guard deemedWithdrawn ⟨2020, 9, 1⟩ (some ⟨2020, 11, 1⟩) false false == false
#guard deemedWithdrawn ⟨2020, 9, 1⟩ none false true == false

end EuLaw.Energy.ElectricityBalancingTests
