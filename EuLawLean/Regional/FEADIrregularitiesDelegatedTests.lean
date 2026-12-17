import EuLawLean.Regional.FEADIrregularitiesDelegated

/-!
# Regulation (EU) 2015/1972: tests

Worked cases for `FEADIrregularitiesDelegated.lean`: the EUR 10 000 boundary, the field list,
the exclusion and the consent rules.
-/

namespace EuLaw.Regional.FEADIrregularitiesDelegatedTests

open EuLaw.Time EuLaw.Regional.FEADIrregularitiesDelegated

/-! ## Entry into force (Art. 6) -/

#guard publication == ⟨2015, 11, 10⟩
#guard entryOn publication == ⟨2015, 11, 11⟩

/-! ## Definitions (Art. 2) -/

#guard suspectedFraud true true
#guard !suspectedFraud true false
#guard !suspectedFraud false true
#guard isPrimaryFinding ⟨true, true⟩
#guard !isPrimaryFinding ⟨true, false⟩
#guard !isPrimaryFinding ⟨false, true⟩

/-! ## The EUR 10 000 threshold (Art. 3(1)) -/

#guard thresholdCents == 1000000
#guard !exceedsThreshold thresholdCents
#guard exceedsThreshold (thresholdCents + 1)
#guard !reportable thresholdCents ⟨true, true⟩
#guard reportable (thresholdCents + 1) ⟨true, true⟩
#guard !reportable (thresholdCents + 1) ⟨true, false⟩
#guard reportable 4500000 ⟨true, true⟩

/-! ## The items of the initial report (Art. 3(2)) -/

#guard initialReportFields.length == 15
#guard initialReportFields.contains .programmeAndOperation
#guard initialReportFields.contains .suspensionAndRecovery
#guard conditionalFields.length == 4
#guard !conditionalFields.contains .provisionsInfringed

/-! ## Exclusion (Art. 3(3)) -/

#guard !reported (thresholdCents + 1) ⟨true, true⟩ true
#guard reported (thresholdCents + 1) ⟨true, true⟩ false

/-! ## Follow-up reports (Art. 4) -/

#guard !followUpRequired false false
#guard followUpRequired true false
#guard followUpRequired false true

/-! ## Use and disclosure (Art. 5) -/

#guard usePermitted false .riskAnalysis
#guard !usePermitted false .other
#guard usePermitted true .other
#guard !mayDisclose false false
#guard mayDisclose true false
#guard mayDisclose false true

end EuLaw.Regional.FEADIrregularitiesDelegatedTests
