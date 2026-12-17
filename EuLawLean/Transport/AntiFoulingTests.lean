import EuLawLean.Transport.AntiFouling

/-!
# Regulation (EC) No 782/2003: tests

Worked cases for `AntiFouling.lean`: the interim period, scope, the prohibitions, the survey
thresholds, port State control and the dates.
-/

namespace EuLaw.Transport.AntiFoulingTests

open EuLaw.Time EuLaw.Transport.AntiFouling

/-! ## Interim period (Art. 2(10)) -/

#guard !inInterimPeriod false ⟨2003, 6, 30⟩
#guard inInterimPeriod false ⟨2003, 7, 1⟩
#guard inInterimPeriod false ⟨2026, 12, 17⟩
#guard !inInterimPeriod true ⟨2026, 12, 17⟩

/-! ## Scope (Art. 3) -/

#guard inScope ⟨false, false, true, false⟩
#guard !inScope ⟨false, false, true, true⟩
#guard inScope ⟨true, false, false, false⟩
#guard inScope ⟨false, true, false, false⟩
#guard !inScope ⟨false, false, false, false⟩

/-! ## Application prohibition (Art. 4) -/

#guard !applicationProhibited false true
#guard applicationProhibited false false
#guard applicationProhibited true true

/-! ## Bearing (Art. 5) -/

#guard !bearingCompliant true false
#guard bearingCompliant true true
#guard bearingCompliant false false
#guard !bearingRuleApplies2003 true false
#guard bearingRuleApplies2003 true true
#guard platformException true true false
#guard !platformException true true true
#guard !platformException true false false

/-! ## Survey regimes (Art. 6(1)) -/

#guard surveyRegime 400 5 == .certificate
#guard surveyRegime 399 24 == .declaration
#guard surveyRegime 399 23 == .nationalMeasures
#guard surveyRegime 400 0 == .certificate
#guard surveyRegime 5000 300 == .certificate

/-! ## Port State control (Art. 7) -/

#guard portStateControlApplies true 400
#guard !portStateControlApplies true 399
#guard !portStateControlApplies false 400

/-! ## Dates (Arts. 10, 11) -/

#guard reportBy == ⟨2004, 5, 10⟩
#guard bearingProhibitionFrom == ⟨2008, 1, 1⟩
#guard publication == ⟨2003, 5, 9⟩
#guard entryOn publication == ⟨2003, 5, 10⟩
#guard reportBy < bearingProhibitionFrom
#guard entryOn publication < interimStart

end EuLaw.Transport.AntiFoulingTests
