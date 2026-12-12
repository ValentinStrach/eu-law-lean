import EuLawLean.Climate.IncumbentAllocation

/-! # Incumbent free-allocation cases under Delegated Regulation 2019/331 -/

namespace EuLaw.Climate.IncumbentAllocation.Tests

open EuLaw.Time

private def whole (n : Nat) : Quantity := ⟨n, Rat.natCast_nonneg⟩
private def active (n : Nat) : Option AnnualObservation := some (.operating (whole n))

-- Article 1, 27 and 28: date of entry, repeal, and year of allocation serve distinct purposes.
#guard !inForceOn ⟨2019, 2, 27⟩
#guard inForceOn ⟨2019, 2, 28⟩
#guard predecessorApplies 2020 && !predecessorApplies 2021
#guard !inScope .electricityModernisationArt10c 2026
#guard inScope .stationaryChapterIII 2031 && (periodFor 2031).isNone
#guard periodFor 2020 == none && periodFor 2021 == some .first
#guard periodFor 2025 == some .first && periodFor 2026 == some .second
#guard periodFor 2030 == some .second

-- The mill's newsprint line has zero production twice, but other lines operated.
-- GD2 §6.1 (paper mill example). The older baseline also illustrates the change to a median.
private def newsprint : History where
  normalStart := ⟨2006, 3, 10⟩
  assessment := .verifiedSatisfactory
  reported year := match year with
    | 2014 | 2019 => active 800
    | 2015 | 2020 => active 0
    | 2016 | 2021 => active 500
    | 2017 | 2022 => active 700
    | 2018 | 2023 => active 0
    | _ => none

#guard historicalActivity .first newsprint == some 400
#guard historicalActivity .second newsprint == some 500
-- Whole-site shutdown removes a year. A missing required entry cannot be removed that way.
#guard historicalActivity .second {newsprint with
  reported := fun y => if y == 2020 then some .installationIdle else newsprint.reported y}
    == some 600
#guard historicalActivity .second {newsprint with
  reported := fun y => if y == 2020 then none else newsprint.reported y} == none
-- The first year of the new line counts, including partial-year production. Before start,
-- there is no imputed zero even where the rest of the mill was already operating.
private def newLine : History := {newsprint with
  normalStart := ⟨2020, 7, 1⟩
  reported := fun y => if y == 2019 then none else if y == 2020 then active 101
    else newsprint.reported y}
#guard historicalActivity .second newLine == some (601/2)
#guard historicalActivity .second {newsprint with assessment := .gaps true true true} == some 500
#guard historicalActivity .second {newsprint with assessment := .gaps true true false} == none
#guard historicalActivity .second {newsprint with assessment := .gaps true false true} == none
#guard historicalActivity .second {newsprint with assessment := .gaps false true true} == none

-- Just two calendar years vs a day too late: median of 700 and 0, or the 2023 report.
#guard historicalActivity .second {newsprint with normalStart := ⟨2022, 1, 1⟩} == some 350
#guard historicalActivity .second {newsprint with normalStart := ⟨2022, 1, 2⟩} == some 0
-- A January 2023 start in the revised regime still requires the 2024 report.
private def latestLine : History := {newsprint with normalStart := ⟨2023, 1, 1⟩}
#guard historicalActivity .second latestLine == none
#guard historicalActivity .second {latestLine with
  reported := fun y => if y == 2024 then active 975 else latestLine.reported y} == some 975
#guard Period.firstReportingYear .first ⟨2018, 1, 1⟩ == 2018
#guard Period.firstReportingYear .first ⟨2018, 1, 2⟩ == 2019

private def mill : Application := ⟨.stationaryChapterIII, true, ⟨2005, 1, 1⟩, true, false⟩
private def product : Basis := .product (whole 2)

-- Art. 16(2)-(4a). Illustrative product benchmark 2: 500 units x 2, then applicable factors.
#guard benchmarkContribution 2020 mill newsprint product true true == none
#guard benchmarkContribution 2025 mill newsprint product true true == some 800
#guard benchmarkContribution 2031 mill newsprint product true false == none
#guard benchmarkContribution 2026 mill {newsprint with assessment := .gaps true true false}
  product true false == none
#guard benchmarkContribution 2026 mill latestLine product true false == none
#guard benchmarkContribution 2026 mill newsprint product true true == some 975
#guard benchmarkContribution 2027 mill newsprint product false false == some 225
#guard benchmarkContribution 2028 mill newsprint product false false == some 150
#guard benchmarkContribution 2029 mill newsprint product false false == some 75
#guard benchmarkContribution 2030 mill newsprint product false false == some 0
#guard benchmarkContribution 2030 mill newsprint (.heat (whole 2)) false false == some 0
#guard benchmarkContribution 2030 mill newsprint (.districtHeating (whole 2)) false false == some 300
#guard benchmarkContribution 2027 mill newsprint .processEmissions true false == some 485
#guard benchmarkContribution 2028 mill newsprint .processEmissions true false == some 455
#guard benchmarkContribution 2027 mill newsprint (.fuel ⟨Rat.mk' 1 3, by decide⟩) false false == some (75/2)
#guard benchmarkContribution 2026 {mill with validApplication := false} newsprint product true false == none
#guard benchmarkContribution 2026 {mill with route := .electricityModernisationArt10c}
  newsprint product true false == none
#guard benchmarkContribution 2026 {mill with listedOrOptedInActivity := false}
  newsprint product true false == none
#guard benchmarkContribution 2026 {mill with permitObtained := ⟨2024, 7, 1⟩}
  latestLine product true false == none
private def juneLine : History where
  normalStart := ⟨2024, 6, 30⟩
  assessment := .verifiedSatisfactory
  reported y := if y == 2025 then active 100 else none
#guard benchmarkContribution 2026 {mill with permitObtained := ⟨2024, 6, 30⟩}
  juneLine product true false == some 200
#guard benchmarkContribution 2026 mill {juneLine with normalStart := ⟨2024, 7, 1⟩}
  product true false == none
#guard benchmarkContribution 2026 {mill with restartedAfterCessation := true}
  juneLine product true false == none

-- Arts. 22b and 22c. One high-emitting product contributes 20% or 20.1% to the installation.
private def high (allocation : Nat) : BenchmarkHistory :=
  ⟨allocation, .nationalComparison (whole 101) (whole 100)⟩
private def other (allocation : Nat) : BenchmarkHistory := ⟨allocation, .nonProduct⟩
private def units : List BenchmarkHistory := [high 201, other 799]
private def plan : ClimatePlan := ⟨⟨2024, 5, 1⟩, ⟨2024, 5, 30⟩, true, true⟩
#guard climatePlanRequired [high 200, other 800] == some false
#guard climatePlanRequired [high 150, high 150, other 700] == some false
#guard climatePlanRequired units == some true
#guard climatePlanRequired [⟨201, .nationalComparison (whole 100) (whole 100)⟩, other 799]
  == some false
-- T-180/25: an entry on the Commission list alone cannot replace national assessment.
#guard conditionality2026 false [⟨201, .undetermined⟩, other 799] none == none
#guard climatePlanRequired [⟨200, .undetermined⟩, other 800] == some false
#guard climatePlanRequired [high 300, ⟨300, .undetermined⟩, other 400] == some true
#guard conditionality2026 false units none == some 800
#guard conditionality2026 false units (some plan) == some 1000
#guard conditionality2026 false units (some {plan with established := ⟨2024, 5, 2⟩}) == some 800
#guard conditionality2026 false units (some {plan with submitted := ⟨2024, 5, 31⟩}) == some 800
#guard conditionality2026 false units (some {plan with submitted := ⟨2024, 6, 30⟩}) ⟨2024, 6, 30⟩
  == some 1000
#guard conditionality2026 false units (some plan) ⟨2024, 4, 30⟩ == some 800
#guard conditionality2026 false units (some plan) ⟨2024, 7, 1⟩ == none
#guard conditionality2026 false units (some {plan with competentAuthorityDeemedCompliant := false})
  == some 800
#guard conditionality2026 false units (some {plan with milestonesAndTargetsVerified := false}) == some 800
#guard conditionality2026 true units none == some 800
#guard conditionality2026 true [⟨500, .undetermined⟩] none == some 800
#guard conditionality2026 false [high 200, other 800] none == some 1000

end EuLaw.Climate.IncumbentAllocation.Tests
