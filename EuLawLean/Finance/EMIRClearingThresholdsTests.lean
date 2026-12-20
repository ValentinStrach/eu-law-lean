import EuLawLean.Finance.EMIRClearingThresholds

/-! Concrete cases for Regulation 149/2013. -/

open EuLaw.Finance.EMIRClearingThresholds
open EuLaw.Time

-- Art. 1: the definitions.
#guard definedTerms.length == 5

-- Art. 2: the indirect clearing conditions.
#guard mayProvide true true true == true
#guard mayProvide false true true == false

-- Arts. 11, 11a, 11b: the thresholds and indicators.
#guard aggregateThresholds.length == 2
#guard unclearedThresholds.length == 5
#guard unclearedThresholds.map (fun p => p.2) == [8, 7, 22, 30, 40]
#guard (unclearedThresholds.map (fun p => p.2)).foldl max 0 == 40
#guard reviewIndicators.length == 7
#guard derivativeClasses.length == 6

-- Art. 21: entry into force.
#guard inForceOn == ⟨2013, 3, 15⟩
#guard riskMitigationStart == ⟨2013, 9, 15⟩
