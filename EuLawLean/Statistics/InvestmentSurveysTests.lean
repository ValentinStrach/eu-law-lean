import EuLawLean.Statistics.InvestmentSurveys

/-!
# Directive 64/475/EEC: tests

Worked cases for `InvestmentSurveys.lean`.
-/

namespace EuLaw.Statistics.InvestmentSurveysTests

open EuLaw.Statistics.InvestmentSurveys

#guard surveyYear 1964 == 1965
#guard surveyYear 2025 == 2026
#guard surveyMethod true == .randomSample
#guard surveyMethod false == .census
#guard investmentItems.length == 3
#guard socialInvestmentsSeparate
#guard !mayForward ⟨false, true⟩
#guard !mayForward ⟨true, false⟩
#guard mayForward ⟨true, true⟩

end EuLaw.Statistics.InvestmentSurveysTests
