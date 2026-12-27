import EuLawLean.Energy.RenewableFinancingMechanism

/-!
# Union renewable energy financing mechanism, Implementing Regulation (EU) 2020/1294: tests

The scenarios are illustrative, loosely shaped on the first call of the mechanism (a solar call
with Luxembourg contributing and Finland hosting): two contributing Member States paying
EUR 600 000 and EUR 400 000, a Finnish host, a ceiling price of 58 (EUR per MWh, any unit) and
invented bids. Energy is in kWh.
-/

namespace EuLaw.Energy.RenewableFinancingMechanismTests

open EuLaw.Time EuLaw.Energy.RenewableFinancingMechanism

/-! ## Art. 31: dates -/

#guard inForce == ⟨2020, 10, 7⟩
#guard decide (published < inForce)

/-! ## Arts. 2 to 4: functions, payments, sources -/

#guard PaymentKind.voluntary.function == .gapFilling
#guard PaymentKind.additional.governanceParagraph == 2
#guard PaymentKind.voluntary.gapMeasure == some .financingMechanismPayment
#guard PaymentKind.additional.gapMeasure == none
#guard (Source.memberState .additional).givesStatisticalBenefits
#guard !Source.unionFunds.givesStatisticalBenefits
#guard !Source.privateSector.givesStatisticalBenefits
-- Art. 4(4): final elements received on 30 November 2021: pay by 28 February 2022.
#guard privateContributionDeadline ⟨2021, 11, 30⟩ == ⟨2022, 2, 28⟩

/-! ## Art. 7: expressions of interest -/

-- Art. 3(5): a Member State that only hosts is a participating Member State.
#guard ({ contributing := false, hosting := true } : Roles).participating
#guard !({ contributing := false, hosting := false } : Roles).participating

/-- A Finnish expression of interest as host (Art. 7(2)). -/
def finnishInterest : HostInterest :=
  { maxTotal := 400000, preferences := true, maxPerProject := some 100000,
    siteRestrictions := none, minHostShareBp := 2000, integrationCostEstimate := true,
    gridCostRegime := true }

#guard finnishInterest.complete
#guard !{ finnishInterest with gridCostRegime := false }.complete

/-- A Luxembourg expression of interest as contributor (Art. 7(3)). -/
def luxInterest : ContributorInterest :=
  { volumeKWh := 10000, maxPricePerUnit := 60, maxContribution := 600000,
    minContributingShareBp := 8000 }

#guard luxInterest.consistent
#guard !{ luxInterest with maxContribution := 500000 }.consistent
#guard !mayPublishInterest false

/-! ## Art. 27(3), (4): distribution -/

#guard admissible defaultContributingBp
#guard hostBp defaultContributingBp == 2000
#guard admissible 5000 && admissible 10000
#guard !admissible 4999
#guard !admissible 10001
-- Art. 7(2)(e), (3)(e): a host asking 20 % and a contributor asking 80 % are compatible (80/20).
#guard admissible 8000 && decide (8000 ≥ luxInterest.minContributingShareBp) &&
  decide (hostBp 8000 ≥ finnishInterest.minHostShareBp)

/-! ## Arts. 8 to 11, 25: timeline -/

-- Art. 8(1): final elements on 15 March 2022, host commitment by 15 June 2022.
#guard hostCommitmentDeadline ⟨2022, 3, 15⟩ == ⟨2022, 6, 15⟩
-- Art. 10: ceiling prices on 31 March 2022, contributing commitment by 30 June 2022.
#guard contributingCommitmentDeadline ⟨2022, 3, 31⟩ == ⟨2022, 6, 30⟩

/-- A lawful call timeline. -/
def timeline : Timeline :=
  { finalElements := ⟨2022, 1, 14⟩, hostCommitted := ⟨2022, 3, 30⟩,
    ceilingCommunicated := ⟨2022, 4, 8⟩, contributingCommitted := ⟨2022, 6, 30⟩,
    debitNote := ⟨2022, 7, 15⟩, debitNoteLimit := ⟨2022, 8, 31⟩,
    paymentsTransferred := ⟨2022, 8, 25⟩, callPublished := ⟨2022, 9, 20⟩ }

#guard decide timeline.lawful
-- Art. 8(1): a host commitment after the three months (deadline 14 April 2022).
#guard !decide { timeline with hostCommitted := ⟨2022, 4, 15⟩ }.lawful
-- Art. 11(2): the call cannot be published before the payments are transferred.
#guard !decide { timeline with callPublished := ⟨2022, 8, 24⟩ }.lawful
-- Art. 25: payment after the time limit of the debit note.
#guard !decide { timeline with paymentsTransferred := ⟨2022, 9, 1⟩ }.lawful
#guard mayDecideNotToLaunch true false && !mayDecideNotToLaunch false false

/-! ## Arts. 8 and 10: commitments -/

/-- Finland's binding host commitment (Art. 8). -/
def finnishCommitment : HostCommitment :=
  { host := .memberState .FI, confirmed := ⟨2022, 3, 30⟩, unconditional := true,
    maxCapacity := 400000, maxEnergy := none, gridCostRegime := true }

#guard finnishCommitment.valid ⟨2022, 1, 14⟩
#guard !{ finnishCommitment with unconditional := false }.valid ⟨2022, 1, 14⟩

/-- Luxembourg's binding contribution commitment (Art. 10). -/
def luxCommitment : ContributionCommitment :=
  { memberState := .LU, confirmed := ⟨2022, 6, 30⟩, unconditional := true,
    volume := .euro 600000, paymentDate := some ⟨2022, 8, 31⟩, kind := some .voluntary,
    contributingShareBp := some 8000 }

#guard luxCommitment.valid ⟨2022, 4, 8⟩
-- Art. 10(b): no payment timing.
#guard !{ luxCommitment with paymentDate := none }.valid ⟨2022, 4, 8⟩
-- Art. 27(4): a 45/55 split is outside the range.
#guard !{ luxCommitment with contributingShareBp := some 4500 }.valid ⟨2022, 4, 8⟩
-- Art. 10: confirmed after the three months.
#guard !{ luxCommitment with confirmed := ⟨2022, 7, 9⟩ }.valid ⟨2022, 4, 8⟩
-- Art. 10(a): 10 000 MWh at a ceiling of 58 capped by a budget of 500 000.
#guard (Volume.units 10000 500000).maxPayment 58 == 500000
#guard (Volume.units 8000 500000).maxPayment 58 == 464000

/-! ## Arts. 13 to 15: failure and allocation rules -/

#guard FailureOption.keepForNewCall.needsNewCommitment
#guard !FailureOption.recover.needsNewCommitment
#guard failureOptionsOffered true false && !failureOptionsOffered false false
#guard deemedMeasure 1000 800 .voluntary == some .financingMechanismPayment
#guard deemedMeasure 1000 1000 .voluntary == none
#guard mayAllocate .voluntary .lowestPriceOnly false
#guard !mayAllocate .voluntary .otherCriteria true
#guard mayAllocate .additional .otherCriteria true
#guard Scope.multiTechnology.uniformPeriodsAllowed
#guard !Scope.technologySpecific.uniformPeriodsAllowed

/-! ## Arts. 3(18), (19), 19: premiums -/

-- Awarded 58, wholesale 41: floating premium 17, fixed premium 58 on top of the market.
#guard premium .floatingPremium 58 41 == 17
#guard premium .fixedPremium 58 41 == 58
#guard premium .floatingPremium 58 70 == 0
#guard Support.investment.unit == .kW && Support.floatingPremium.unit == .kWh

/-! ## Arts. 3(13), 12, 22: award -/

/-- Five bids: price per unit and volume. -/
def bids : List Bid :=
  [⟨1, 52, 40000⟩, ⟨2, 47, 30000⟩, ⟨3, 61, 50000⟩,
   ⟨4, 47, 20000⟩, ⟨5, 55, 25000⟩]

-- Art. 3(13): bid 3 (61) is above the ceiling of 58; Art. 12(2): lowest price first, ties in
-- order of submission.
#guard (ranked 58 bids).map (·.id) == [2, 4, 1, 5]

/-- A volume-defined call of 80 000 units (Art. 22(2)). -/
def volumeCall : Call := { ceiling := 58, target := .volume 80000, pricing := .payAsBid }

#guard (volumeCall.awards bids).map (·.2) == [30000, 20000, 30000, 0]
#guard awardedVolume (volumeCall.awards bids) == 80000
#guard volumeCall.cost bids == 3910000
-- Art. 3(17): pay-as-clear at the clearing price 52.
#guard clearingPrice (volumeCall.awards bids) == 52
#guard { volumeCall with pricing := .payAsClear }.cost bids == 4160000

/-- A budget-defined call of EUR 3 000 000 (Art. 22(3)). -/
def budgetCall : Call := { ceiling := 58, target := .budget 3000000, pricing := .payAsBid }

#guard (budgetCall.awards bids).map (·.2) == [30000, 20000, 12500, 0]
#guard budgetCall.cost bids == 3000000

/-! ## Art. 24: combined funding -/

/-- A project also supported by another Union programme. -/
def funding : ProjectFunding :=
  { totalCost := 1000000, mechanismGrant := 400000, otherUnion := 300000,
    otherNational := 200000, stateAidCompliant := true, doubleUnionFunding := false,
    nationalSchemeSameUnits := false, prefinancesGrant := false, grantReimbursesLoan := false }

#guard funding.lawful
#guard !{ funding with otherNational := 400000 }.lawful
#guard !{ funding with nationalSchemeSameUnits := true }.lawful
#guard !{ funding with grantReimbursesLoan := true }.lawful

/-! ## Arts. 26 to 28: statistical benefits -/

/-- One year of production, financed only by LU (600 000) and BE (400 000), hosted in Finland. -/
def year1 : ProjectYear :=
  { energy := 1000000, contributions := [600000, 400000], otherFunds := 0,
    function := .gapFilling, host := .memberState .FI, inPeriod := true,
    contributingBp := defaultContributingBp }

-- Art. 27(3): 80 % to the contributors, split 60/40, 20 % to Finland.
#guard year1.allocate == { contributors := [480000, 320000], host := 200000, unionOnly := 0 }
-- Art. 26(5), (3): a quarter of Union funds on top, enabling function: Finland gets 20 % of
-- the Union funded 200 000 as well.
#guard { year1 with otherFunds := 250000, function := .enabling }.allocate ==
  { contributors := [384000, 256000], host := 200000, unionOnly := 160000 }
-- Same under the gap filling function: the Union funded part goes only to the Union target.
#guard { year1 with otherFunds := 250000 }.allocate ==
  { contributors := [384000, 256000], host := 160000, unionOnly := 200000 }
-- Art. 27(6): a third country host: all to the contributors.
#guard { year1 with host := .thirdCountry }.allocate ==
  { contributors := [600000, 400000], host := 0, unionOnly := 0 }
-- Art. 27(2): after the period all goes to the host.
#guard { year1 with inPeriod := false }.allocate ==
  { contributors := [0, 0], host := 1000000, unionOnly := 0 }
-- Art. 27(4): a 60/40 split proposed for the call.
#guard { year1 with contributingBp := 6000 }.allocate ==
  { contributors := [360000, 240000], host := 400000, unionOnly := 0 }
-- Art. 26(2), (3): only Union funds, enabling function: 20 % to the host, the rest Union only.
#guard
  { year1 with contributions := [], otherFunds := 5000000, function := .enabling }.allocate ==
  { contributors := [], host := 200000, unionOnly := 800000 }
-- Rounding: 1 001 kWh, three equal contributors: the parts still add up to 1 001.
#guard { year1 with energy := 1001, contributions := [1, 1, 1] }.allocate ==
  { contributors := [266, 267, 267], host := 201, unionOnly := 0 }
-- Art. 14(2): the project produced only 700 000 kWh: benefits on the actual production.
#guard { year1 with energy := 700000 }.allocate ==
  { contributors := [336000, 224000], host := 140000, unionOnly := 0 }

/-! ## Link with Directive 2018/2001, Art. 7 -/

/-- Host figures (Finland, illustrative, in GWh). -/
def hostInputs : Renewables.ShareInputs :=
  { electricityProduced := 50000, pumpedStorage := 0, electricityForRfnbo := 0,
    heatingCooling := 60000, transport := 8000, transfersIn := 0, transfersOut := 0,
    grossFinal := 250000, aviation := 6000, cyprusOrMalta := false }

/-- Contributor figures (Luxembourg, illustrative, in GWh). -/
def contribInputs : Renewables.ShareInputs :=
  { electricityProduced := 1500, pumpedStorage := 0, electricityForRfnbo := 0,
    heatingCooling := 1200, transport := 600, transfersIn := 0, transfersOut := 0,
    grossFinal := 40000, aviation := 2000, cyprusOrMalta := false }

-- 480 GWh allocated: the host loses and the contributor gains exactly that amount.
#guard Renewables.renewableTotal (debitHost hostInputs 480) == 117520
#guard Renewables.renewableTotal (creditContributor contribInputs 480) == 3780
#guard Renewables.renewableTotal (debitHost hostInputs 480) +
    Renewables.renewableTotal (creditContributor contribInputs 480) ==
  Renewables.renewableTotal hostInputs + Renewables.renewableTotal contribInputs

/-! ## Arts. 28, 30: reporting -/

#guard firstProductionReport 2024 == ⟨2025, 1, 1⟩
#guard secondProductionReport 2024 == ⟨2025, 7, 1⟩
#guard benefitsCommunication 2024 == ⟨2025, 10, 1⟩
#guard annualReport 2025 == ⟨2025, 10, 31⟩

end EuLaw.Energy.RenewableFinancingMechanismTests
