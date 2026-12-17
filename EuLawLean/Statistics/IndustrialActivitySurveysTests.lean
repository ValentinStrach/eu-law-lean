import EuLawLean.Statistics.IndustrialActivitySurveys

/-!
# Directive 72/221/EEC: tests

Worked cases for `IndustrialActivitySurveys.lean`.
-/

namespace EuLaw.Statistics.IndustrialActivitySurveysTests

open EuLaw.Statistics.IndustrialActivitySurveys

#guard surveyYear 1973 == 1974
#guard surveyYear 2025 == 2026
#guard !covered 19
#guard covered 20
#guard covered 250
#guard samplingAllowed 19
#guard !samplingAllowed 20
#guard (statisticalUnits false).length == 2
#guard (statisticalUnits true).length == 3
#guard StatisticalUnit.localUnit ∈ statisticalUnits true
#guard StatisticalUnit.localUnit ∉ statisticalUnits false
#guard !variableRequired 99 .other
#guard variableRequired 100 .other
#guard variableRequired 50 .turnover
#guard variableRequired 50 .grossWages
#guard !variableRequired 50 .other
#guard variableRequired 99 .personsEmployed

end EuLaw.Statistics.IndustrialActivitySurveysTests
