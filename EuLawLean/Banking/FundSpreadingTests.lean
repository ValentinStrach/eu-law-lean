import EuLawLean.Banking.FundSpreading

/-! # Single Resolution Fund ex ante spreading, extension and rebuilding -/

namespace EuLaw.Banking.FundSpreading.Tests

open EuLaw.Time

-- Money examples use millions of euros converted to exact cents.
private def million (n : Nat) := n * 100_000_000
private def collective := requiredIndicators.map (fun i => Observation.mk i true)
private def nationalOnly := requiredIndicators.map (fun i => Observation.mk i false)
private def period : InitialPeriod := {}
private def initialDay : Date := ⟨2022, 4, 1⟩
private def rebuildingDay : Date := ⟨2025, 4, 1⟩

#guard hasAnnexAssessment collective
#guard !hasAnnexAssessment nationalOnly
#guard !hasAnnexAssessment (collective.filter (fun o => o.indicator != .esrbHousePurchaseCreditStandards))
#guard hasAnnexAssessment (nationalOnly ++ collective)
#guard period.phaseOn ⟨2017, 5, 18⟩ == .outsideReviewedPeriod
#guard period.phaseOn ⟨2017, 5, 19⟩ == .initial
#guard period.phaseOn ⟨2023, 12, 31⟩ == .initial
#guard period.phaseOn ⟨2024, 1, 1⟩ == .afterInitial
#guard ({ extendedYears := 2 } : InitialPeriod).phaseOn ⟨2025, 12, 31⟩ == .initial
#guard ({ extendedYears := 2 } : InitialPeriod).phaseOn ⟨2026, 1, 1⟩ == .afterInitial
#guard period.phaseOn ⟨2028, 5, 11⟩ == .outsideReviewedPeriod

-- EUR 80bn of projected covered deposits, EUR 800m target, EUR 100m cap.
-- For an EUR 80m year below the EUR 100m annual benchmark, the Board must verify a
-- conservative plan. All institutions follow the same timing decision.
private def sufficient : EndProjection := ⟨⟨million 800, million 80_000⟩, true, true⟩
private def low : InitialProposal :=
  ⟨million 80, million 800, million 800, 8, true, true, some sufficient⟩
#guard initialSpreadingPasses period initialDay collective low
#guard !initialSpreadingPasses period initialDay collective { low with projection := none }
#guard !initialSpreadingPasses period initialDay collective
  { low with projection := some { sufficient with conservative := false } }
#guard !initialSpreadingPasses period initialDay collective
  { low with projection := some { sufficient with verifiedByBoard := false } }
#guard !initialSpreadingPasses period initialDay collective
  { low with projection := some { sufficient with levelAtEnd := ⟨million 800, million 80_001⟩ } }
#guard !initialSpreadingPasses period initialDay collective { low with equalTimingForAll := false }
#guard initialSpreadingPasses period initialDay collective
  { low with annualCents := million 100, projection := none }
#guard !initialSpreadingPasses period initialDay collective { low with annualCents := million 100 + 1 }

-- At EUR 80bn in deposits the strict disbursement trigger is EUR 400m plus one cent.
-- At EUR 200m in remaining reserves the EUR 600m gap requires 3 years at twice the
-- initial EUR 100m mean. Three years is a factor for the Board; a different duration is
-- not ruled out solely by that figure.
private def ext : ExtensionEvidence :=
  { level := ⟨million 200, million 80_000⟩
    cumulativeDisbursementsCents := million 400 + 1
    initialContributionsCents := million 800
    observations := collective
    minimumYearsConsidered := some (some 3)
    nextFourYearsDisbursementsAfterESRBConsultation := some (million 100) }
#guard !excessDisbursements (million 400) (million 80_000)
#guard extensionPasses period initialDay ext 3
#guard extensionPasses period initialDay ext 4
#guard !extensionPasses period initialDay ext 5
#guard !extensionPasses period initialDay { ext with cumulativeDisbursementsCents := million 400 } 3
#guard !extensionPasses period initialDay { ext with minimumYearsConsidered := some (some 2) } 3
#guard !extensionPasses period initialDay { ext with nextFourYearsDisbursementsAfterESRBConsultation := none } 3
#guard extensionPasses period initialDay { ext with nextFourYearsDisbursementsAfterESRBConsultation := some 0 } 3
-- Two years already used. With ten years in the initial period, the EUR 800m aggregate
-- gives EUR 160m double average and a four-year arithmetic minimum. Only two new years fit.
#guard extensionPasses { extendedYears := 2 } rebuildingDay
  { ext with minimumYearsConsidered := some (some 4) } 2
#guard !extensionPasses { extendedYears := 2 } rebuildingDay
  { ext with minimumYearsConsidered := some (some 4) } 3
#guard minimumYearsAtDoubleAverage 2 7 8 == some 2
#guard minimumYearsAtDoubleAverage 0 0 8 == some 0
#guard minimumYearsAtDoubleAverage 1 0 8 == none

-- EUR 900m target. Exactly EUR 600m requires regular contributions, while a
-- one-cent loss below it after initial attainment activates the six-year condition.
private def boundary : FundLevel := ⟨million 600, million 90_000⟩
private def below : FundLevel := ⟨million 600 - 1, million 90_000⟩
private def rebuilt : FundLevel := ⟨million 900, million 90_000⟩
-- A 1.01-cent exact target rounds up to two cents to achieve it. One cent already
-- exceeds two thirds of 1.01; rounding first would wrongly impose the six-year route.
#guard rebuildingDuty ⟨1, 101⟩ (.previouslyReached true) == .raiseUntilTarget
#guard rebuildingDuty boundary (.previouslyReached true) == .raiseUntilTarget
#guard rebuildingDuty below .neverReached == .raiseUntilTarget
#guard rebuildingDuty below (.previouslyReached false) == .raiseUntilTarget
#guard rebuildingDuty below (.previouslyReached true) == .restoreWithin 6
#guard rebuildingDuty boundary (.openEpisode 4) == .restoreWithin 2
#guard rebuildingDuty rebuilt (.openEpisode 4) == .targetReached
#guard rebuildingPlanPasses period rebuildingDay collective below (.previouslyReached true) true
  (List.replicate 5 boundary ++ [rebuilt])
#guard !rebuildingPlanPasses period rebuildingDay collective below (.previouslyReached true) true
  (List.replicate 6 boundary ++ [rebuilt])
#guard !rebuildingPlanPasses period rebuildingDay nationalOnly below (.openEpisode 4) true [rebuilt]
#guard !rebuildingPlanPasses period rebuildingDay collective boundary (.openEpisode 4) true
  [boundary, boundary, rebuilt]
#guard rebuildingPlanPasses period rebuildingDay collective boundary (.openEpisode 4) true [boundary, rebuilt]
#guard !rebuildingPlanPasses period rebuildingDay collective boundary (.openEpisode 6) true [rebuilt]

end EuLaw.Banking.FundSpreading.Tests
