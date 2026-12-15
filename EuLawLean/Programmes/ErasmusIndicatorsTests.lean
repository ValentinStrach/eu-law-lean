import EuLawLean.Programmes.ErasmusIndicators

/-! Tests for Delegated Regulation (EU) 2023/2710 on Erasmus+ indicators. -/

namespace EuLaw.Programmes.ErasmusIndicators

open EuLaw.Time

-- Art. 1: measurement of the groups.
#guard measuredAnnually .output == true
#guard measuredAnnually .result == true
#guard measuredAnnually .impact == false
#guard measuredInEvaluation "interim" == true
#guard evaluations.length == 2
#guard evaluationArticle == 24

-- Annex, point 1: output indicators.
#guard outputIndicators.length == 5
#guard measureOf "share of activities addressing digital transformation (KA1)" == .share
#guard measureOf "number of less experienced organisations (KA1 and KA2)" == .count

-- Annex: disaggregation.
#guard disaggregationDimensions.length == 3
#guard shareValid 5 10 == true
#guard shareValid 11 10 == false

end EuLaw.Programmes.ErasmusIndicators
