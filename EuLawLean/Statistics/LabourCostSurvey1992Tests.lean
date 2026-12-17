import EuLawLean.Statistics.LabourCostSurvey1992

/-!
# Regulation (EEC) No 3949/92: tests

Worked cases for `LabourCostSurvey1992.lean`.
-/

namespace EuLaw.Statistics.LabourCostSurvey1992Tests

open EuLaw.Time EuLaw.Statistics.LabourCostSurvey1992

#guard surveyYear 1992 == 1993
#guard !covered 9
#guard covered 10
#guard naceSections.length == 7
#guard "D" ∈ naceSections
#guard "A" ∉ naceSections
#guard partialEntries.length == 3
#guard items.length == 3
#guard permitted .statistics
#guard !permitted .taxation
#guard !permitted .thirdParties
#guard publication == ⟨1992, 12, 31⟩
#guard entryOn publication == ⟨1993, 1, 1⟩

end EuLaw.Statistics.LabourCostSurvey1992Tests
