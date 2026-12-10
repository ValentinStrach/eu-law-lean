import EuLawLean.Regional.ERDF

/-!
# Tests for Regulation (EU) 2021/1058 (ERDF and Cohesion Fund)

Realistic scenarios; amounts in euros, percentages in basis points. Hypothetical figures are
marked as such; GNI ratios are inputs and only illustrate the rules.
-/

namespace EuLaw.Regional.ERDF.Tests

open EuLaw.Time
open EuLaw.Regional.ERDF

/-! ## Dates and objectives -/

#guard inForce == ⟨2021, 7, 1⟩
#guard Amendment.step.inForce == ⟨2024, 3, 1⟩
#guard Amendment.restore.inForce == ⟨2024, 12, 24⟩
#guard Amendment.midTerm.inForce == ⟨2025, 9, 20⟩
#guard SO.all.length == 33
-- housing objective (b)(xi) did not exist before 20 September 2025
#guard SO.b11.existsOn ⟨2025, 9, 19⟩ == false
#guard SO.b11.existsOn ⟨2026, 12, 10⟩
#guard SO.a1.existsOn inForce
-- Cohesion Fund: PO 2 and PO 3 only
#guard mayTarget .cohesionFund .c3
#guard mayTarget .cohesionFund .b11
#guard !mayTarget .cohesionFund .a1
#guard !mayTarget .cohesionFund .d7
#guard SO.b5.dedicatedPriority && SO.a5.dedicatedPriority && !SO.a1.dedicatedPriority

/-! ## Pre-financing and co-financing -/

#guard stepPreFinancingBp ⟨2025, 3, 31⟩ == 3000
#guard stepPreFinancingBp ⟨2025, 4, 1⟩ == 2000
#guard stepPreFinancingBp ⟨2026, 1, 2⟩ == 0
#guard midTermPreFinancingBp ⟨2025, 12, 31⟩ == 2000
-- EUR 100 million STEP priority submitted in February 2025: EUR 30 million
#guard preFinancing (stepPreFinancingBp ⟨2025, 2, 14⟩) 100000000 == 30000000
#guard Date.ofDays (preFinancingPaymentDue ⟨2025, 11, 3⟩) == ⟨2026, 1, 2⟩
#guard maxCoFinancingBp .a6 .moreDeveloped == 10000
#guard maxCoFinancingBp .b10 .moreDeveloped == 9500
#guard maxCoFinancingBp .c3 .moreDeveloped == 5000
#guard maxCoFinancingBp .c3 .lessDeveloped == 9500
#guard maxCoFinancingBp .c3 .cohesionFund == 9500
#guard maxCoFinancingBp .a1 .transition == 6000

/-! ## Natural disasters -/

/-- A flood above the Solidarity Fund threshold in September 2024 (Central Europe). -/
def flood2024 : Disaster := ⟨⟨2024, 9, 14⟩, true, none⟩
#guard flood2024.qualifies
#guard Date.ofDays flood2024.submissionDeadline == ⟨2025, 6, 25⟩

/-- A smaller local storm on 10 March 2025, recognised 20 May 2025 (within 12 weeks). -/
def storm : Disaster := ⟨⟨2025, 3, 10⟩, false, some ⟨2025, 5, 20⟩⟩
#guard storm.qualifies
#guard Date.ofDays storm.submissionDeadline == ⟨2025, 9, 10⟩
-- recognised after 12 weeks (2 June 2025 is the last day)
#guard !(({ storm with recognised := some ⟨2025, 6, 3⟩ } : Disaster).qualifies)
#guard ({ storm with recognised := some ⟨2025, 6, 2⟩ } : Disaster).qualifies
-- a 2026 disaster is outside the window
#guard !(({ storm with firstDamage := ⟨2026, 1, 15⟩ } : Disaster).qualifies)
-- 10 % ceiling on ERDF + ESF+ initial allocation
#guard disasterCeilingOk 60 40 1000
#guard !disasterCeilingOk 70 40 1000
#guard disasterDeclarable 1000000 250000 == 750000

/-! ## Thematic concentration -/

#guard groupOfRatio 10000 == .g1
#guard groupOfRatio 9999 == .g2
#guard groupOfRatio 7500 == .g2
#guard groupOfRatio 7499 == .g3
#guard programmeGroup 11000 true false == .g3
#guard programmeGroup 9500 false (islandCfState .malta) == .g3
#guard categoryOfRatio 7499 == .lessDeveloped
#guard categoryOfRatio 7500 == .transition
#guard categoryOfRatio 10000 == .transition
#guard categoryOfRatio 10001 == .moreDeveloped
#guard po1CapBase .g1 == 5500

/-- Hypothetical group 1 Member State: EUR 1 000 million, 60 % PO 1, 28 % PO 2 plus 4 % urban
    mobility (counted at 50 %). -/
def richState : Allocation :=
  ⟨1000000000, 600000000, 0, 280000000, 40000000, 0, 0, 0⟩
-- PO 2 counted: 28 % + 2 % = 30 % exactly; PO 1 + PO 2 = 90 %
#guard complies .g1 richState
-- with only 3 % urban mobility, PO 2 counts 29.5 %: fails
#guard !complies .g1 { richState with urbanMobility := 30000000 }
-- flexible STEP amounts counted to PO 2 cure it
#guard complies .g1 { richState with urbanMobility := 30000000, flexToPo2 := 5000000 }

/-- Hypothetical group 3 Member State: 21 % PO 1, 10 % broadband (counts 4 %, capped at 40 % of
    25 % = 10 %), 30 % PO 2. -/
def poorState : Allocation :=
  ⟨1000000000, 210000000, 100000000, 300000000, 0, 0, 0, 0⟩
#guard complies .g3 poorState
-- the broadband cap: 40 % broadband still counts only 10 %, not enough with 10 % elsewhere
#guard !complies .g3 { poorState with po1Other := 100000000, broadband := 400000000 }
-- Cohesion Fund excess (Art. 4(7)): CF EUR 800 million, PO 2 EUR 520 million: EUR 120 million
#guard cfExcess 800000000 520000000 == 120000000
#guard complies .g3 { poorState with po2Other := 180000000, cfExcess := 120000000 }
#guard cfExcessShare 120000000 3000000 10000000 == 36000000

#guard interCategoryCountingOk .moreDeveloped .lessDeveloped
#guard !interCategoryCountingOk .lessDeveloped .transition
#guard !reassessed .decommitment && reassessed .midTermReview
#guard !subjectToConcentration .outermostAdditional

/-! ## Urban development, scope, exclusions -/

#guard urbanShareOk 80 1000
#guard !urbanShareOk 79 1000
#guard LargeInvestment.eligible { stepOrDefence := true, category := .transition }
#guard LargeInvestment.eligible
  { stepOrDefence := true, category := .moreDeveloped, stateBelowAverageGdp := true }
#guard LargeInvestment.eligible { category := .moreDeveloped, outermost := true }
#guard !LargeInvestment.eligible { category := .lessDeveloped }
#guard investEUCumulativeOk 50000000 && !investEUCumulativeOk 50000001
#guard workingCapitalOk true (some ⟨2026, 1, 1⟩) (some ⟨2026, 12, 31⟩) ⟨2026, 12, 10⟩
#guard !workingCapitalOk false (some ⟨2026, 1, 1⟩) (some ⟨2026, 12, 31⟩) ⟨2026, 12, 10⟩
#guard !cfSupports .other && cfSupports .tenT

#guard notExcluded (.airport true false)
#guard !notExcluded (.airport false false)
#guard notExcluded (.landfill false true)
#guard notExcluded (.fossil (some 2))
#guard !notExcluded (.fossil none)
#guard !notExcluded (.undertakingInDifficulty false)
-- fossil limits: GNI 55 % -> 1,55 %; 80 % with 30 % coal -> 1,55 %; 80 % -> 1 %; 95 % -> 0,2 %
#guard fossilLimitBp 5500 0 == 155
#guard fossilLimitBp 8000 3000 == 155
#guard fossilLimitBp 8000 1000 == 100
#guard fossilLimitBp 9500 5000 == 20
-- EUR 10 billion allocation, 1 %: EUR 100 million allowed
#guard fossilWithinLimit 8000 1000 100000000 10000000000
#guard !fossilWithinLimit 8000 1000 100000001 10000000000
#guard fossilSelectionOk ⟨2025, 12, 31⟩

/-! ## Mid-term review (Art. 7a) -/

/-- Hypothetical regional programme in eastern Poland (borders Belarus and Ukraine), EUR 2 000
    million, EUR 250 million reallocated, request of 15 December 2025. -/
def lubelskie : Programme :=
  ⟨2000000000, 250000000, ⟨2025, 12, 15⟩, true, false, false, false⟩
#guard lubelskie.meetsThreshold
#guard lubelskie.additionalPreFinancingBp == 950
#guard preFinancing lubelskie.additionalPreFinancingBp lubelskie.resources == 190000000
#guard lubelskie.eligibilityEnd == ⟨2030, 12, 31⟩
#guard lubelskie.finalAccountingYear == (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩)
#guard lubelskie.maxCoFinancingBp 8500 == 9500

/-- A national programme of a Member State whose bordering regions also have their own
    programme: no uplift; 9 % reallocated: no threshold. -/
def national : Programme :=
  ⟨1000000000, 90000000, ⟨2025, 11, 1⟩, true, true, false, false⟩
#guard !national.borderUplift
#guard national.additionalPreFinancingBp == 0
#guard national.eligibilityEnd == ⟨2029, 12, 31⟩
-- single four-fund programme: 7 % suffices for the extension
#guard ({ national with singleFourFundProgramme := true } : Programme).eligibilityEnd ==
  ⟨2030, 12, 31⟩

#guard climateTargetsMet 100 28 100 40
#guard !climateTargetsMet 100 28 100 38

/-! ## Indicators, EUI, I3, outermost regions, Cohesion Fund -/

#guard (OutputPlan.ok ⟨0, 120, 400⟩)
#guard !(OutputPlan.ok ⟨10, 120, 400⟩)
#guard !(OutputPlan.ok ⟨0, 500, 400⟩)
#guard coreIndicators .c1 == ([14, 15], [13, 14])
#guard Date.ofDays (objectionEnd ⟨2026, 3, 15⟩ false) == ⟨2026, 5, 15⟩
#guard Date.ofDays (objectionEnd ⟨2026, 3, 15⟩ true) == ⟨2026, 7, 15⟩
#guard !i3SplitOk 240000000 240000000 20000000 i3Amount
#guard reallocationToEuiOk .greece .greece && !reallocationToEuiOk .greece .italy

#guard OutermostRegion.canaryIslands.state == .spain
-- Réunion, about 885 000 inhabitants (illustrative): EUR 247.8 million over seven years
#guard additionalAllocation 885000 == 247800000
#guard outermostUseOk .operatingCosts && !outermostUseOk .taxOrSocialExemption

#guard cfEligible .portugal && !cfEligible .spain && !cfEligible .italy
#guard cfEligibleRatio 8999 && !cfEligibleRatio 9000

end EuLaw.Regional.ERDF.Tests
