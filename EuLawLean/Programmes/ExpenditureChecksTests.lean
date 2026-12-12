import EuLawLean.Programmes.ExpenditureChecks

/-!
# Checks on declarations and closed programme files

The financial cases use cents. Project counts refer to distinct projects.
-/

namespace EuLaw.Programmes.ExpenditureChecks.Tests

open EuLaw.Time

/-! ## Art. 1. Every declaration remains subject to checks. -/

private def declaration : Declaration :=
  { formAndArithmeticChecked := true, achievementOrProgressChecked := true,
    relevanceAndComplianceReviewed := true, inconsistencyOrIrregularity := false,
    detailedLegalityAndRegularityChecks := false }
private def audited : Declaration :=
  { declaration with requiredAudit := some ⟨true, true, true, true, true⟩ }

#guard administrative [declaration, audited]
#guard !administrative [audited, { declaration with formAndArithmeticChecked := false }]
#guard !administrative [{ audited with achievementOrProgressChecked := false }]
#guard !administrative [{ audited with requiredAudit := some ⟨false, true, true, true, true⟩ }]
#guard !administrative [{ audited with requiredAudit := some ⟨true, true, true, true, false⟩ }]
#guard !administrative [{ declaration with inconsistencyOrIrregularity := true }]
#guard administrative [{ declaration with
  inconsistencyOrIrregularity := true, detailedLegalityAndRegularityChecks := true }]

/-! ## Arts. 2 and 3. Source records, notice and checks of underlying expenditure -/

#guard visit true false false false
#guard visit true true true true
#guard !visit false false true true
#guard !visit true true false true
#guard !visit true true true false
#guard financialChecks true true true true
#guard !financialChecks true true true false

/-! ## Art. 4. In year N the sample is EUR 10,000 of EUR 100,000. -/

private def previous : Coverage := ⟨1000000, 10000000⟩
private def below : Year := { annual := previous, errors := 19999 }
private def atTwo : Year := { below with errors := 20000 }

/- Both the first year's accounts and the year after a documented empty population
   start at the ordinary floor. Missing accounts cannot certify even a ten-percent sample. -/
private def noFinalised : Year := { annual := ⟨0, 0⟩, errors := 0 }

#guard financialSample .firstYear ⟨999999, 10000000⟩ == some false
#guard financialSample .firstYear previous == some true
#guard financialSample .firstYear ⟨101, 100⟩ == none
#guard financialSample .firstYear ⟨0, 0⟩ == none
#guard financialSample (.previous noFinalised previous) ⟨999999, 10000000⟩ == some false
#guard financialSample (.previous noFinalised previous) previous == some true
#guard financialSample (.previous { noFinalised with errors := 1 } previous) previous == none
#guard financialSample (.previous noFinalised ⟨101, 100⟩) previous == none
#guard financialSample .missing previous == none

#guard followingRule below previous == .mayReduce
#guard financialSample (.previous below previous) ⟨500000, 10000000⟩ == some true
#guard followingRule below ⟨1999999, 20000000⟩ == .ordinary
#guard followingRule atTwo previous == .mustIncrease
#guard followingRule { atTwo with errors := 20001 } previous == .mustIncrease
#guard followingRule { below with increasedUnderArt4 := true } previous == .ordinary
#guard financialSample (.previous { below with increasedUnderArt4 := true } previous) ⟨999999, 10000000⟩ ==
  some false
#guard financialSample (.previous { below with increasedUnderArt4 := true } previous) previous == some true
#guard errorResponse below false false false
#guard !errorResponse atTwo true false true
#guard !errorResponse atTwo true true false
#guard errorResponse atTwo true true true

/- More money with lower or identical coverage fails. A one-cent increase at unchanged
   population meets the strict increase. -/
#guard financialSample (.previous atTwo previous) ⟨1500000, 20000000⟩ == some false
#guard financialSample (.previous atTwo previous) ⟨2000000, 20000000⟩ == some false
#guard financialSample (.previous atTwo previous) ⟨1000001, 10000000⟩ == some true
#guard financialSample (.previous atTwo previous) ⟨600000, 5000000⟩ == some true

/- Earlier undercoverage. Ten percent for N+1 still leaves the programme below ten
   percent. Twelve percent restores both floors. -/
private def reduced : Year := { annual := ⟨800000, 10000000⟩, errors := 16000 }
#guard financialSample (.previous reduced reduced.annual) previous == some false
#guard financialSample (.previous reduced reduced.annual) ⟨1199999, 10000000⟩ == some false
#guard financialSample (.previous reduced reduced.annual) ⟨1200000, 10000000⟩ == some true
#guard financialSample (.previous reduced ⟨3000000, 20000000⟩) ⟨900000, 10000000⟩ == some false
#guard financialSample (.previous reduced ⟨3000000, 20000000⟩) previous == some true

/- No inferred zero error rate for a missing denominator. Reject inconsistent populations. -/
#guard followingRule { annual := ⟨0, 100⟩, errors := 0 } previous == .undetermined
#guard followingRule { below with errors := 1000001 } previous == .undetermined
#guard followingRule below ⟨1500000, 10000000⟩ == .undetermined
#guard financialSample (.previous atTwo previous) ⟨0, 0⟩ == none
#guard financialSample (.previous atTwo previous) ⟨101, 100⟩ == none

/-! ## Arts. 5 and 6. In a programme with 11 ongoing projects, at least 3 are needed. -/

#guard minimumVisits 0 == 0
#guard minimumVisits 1 == 1
#guard minimumVisits 10 == 2
#guard minimumVisits 11 == 3
#guard operationalChecks true true true
#guard !operationalChecks true false true
#guard operationalSample ⟨2019, 10, 15⟩ 11 2 1 false false == .shortfall 1
#guard operationalSample ⟨2020, 7, 14⟩ 11 2 1 true true == .shortfall 1
#guard operationalSample ⟨2020, 7, 15⟩ 11 2 0 true true == .deferred 1
#guard operationalSample ⟨2020, 10, 15⟩ 11 1 1 true false == .shortfall 1
#guard operationalSample ⟨2020, 10, 15⟩ 11 1 2 true false == .complete
#guard operationalSample ⟨2020, 10, 15⟩ 11 1 2 false true == .shortfall 2
#guard operationalSample ⟨2023, 10, 15⟩ 11 3 0 false false == .complete
#guard operationalSample ⟨2023, 10, 15⟩ 11 11 1 false false == .invalidData
#guard sampleDesign true true true true true true true true
#guard !sampleDesign true true true true true true false true

/-! ## Arts. 7 and 8. Combined visit reported by checklist. -/

private def checklist : Report :=
  ⟨true, true, true, true, false, false, true, true, true, true⟩

#guard reportsComplete [some checklist, some { checklist with checklist := false }]
#guard !reportsComplete [some checklist, none]
#guard !reportsComplete [some { checklist with scopeRequired := true }]
#guard !reportsComplete [some { checklist with controllerNameAndSignature := false }]
#guard !independence true false
#guard independence true true
#guard independence false false

/-! ## Art. 9. A declaration on 16 October belongs to the new financial year. -/

private def file : FileHistory := { finalPaymentDeclared := some ⟨2020, 10, 15⟩ }
private def nextFile : FileHistory := { finalPaymentDeclared := some ⟨2020, 10, 16⟩ }
private def disputed : FileHistory :=
  { file with
    recovery := .completed 2023, clearance := .completed 2024,
    proceedings := .completed 2026 }

#guard file.baseline ⟨2024, 10, 15⟩
#guard !file.keep ⟨2024, 10, 16⟩
#guard nextFile.baseline ⟨2025, 10, 15⟩
#guard !nextFile.baseline ⟨2025, 10, 16⟩
#guard { file with finalPaymentDeclared := none }.baseline ⟨2026, 12, 12⟩
#guard { file with recovery := .pending }.keep ⟨2030, 1, 1⟩
#guard { file with recovery := .completed 2023 }.keep ⟨2026, 12, 31⟩
#guard !{ file with recovery := .completed 2023 }.keep ⟨2027, 1, 1⟩
#guard { file with clearance := .completed 2024 }.keep ⟨2025, 12, 31⟩
#guard !{ file with clearance := .completed 2024 }.keep ⟨2026, 1, 1⟩
#guard disputed.keep ⟨2027, 12, 31⟩
#guard !disputed.keep ⟨2028, 1, 1⟩
#guard { disputed with nationalThrough := some ⟨2030, 12, 31⟩ }.keep ⟨2028, 1, 1⟩

/- During the extension the Commission still needs access. The ordinary Court of
   Auditors access floor has elapsed. National evidence rules govern electronic-only files. -/
#guard !disputed.compliant ⟨2026, 12, 12⟩ true false true false true false
#guard disputed.compliant ⟨2026, 12, 12⟩ true false true true true false
#guard disputed.compliant ⟨2026, 12, 12⟩ true true false false true false
#guard !disputed.compliant ⟨2026, 12, 12⟩ true true false false false true
#guard !disputed.compliant ⟨2022, 1, 1⟩ true true false false true false

/-! ## Art. 10 and the subsequent amendment -/
#guard inForce == (⟨2015, 5, 31⟩ : Date)
#guard amendment == (⟨2020, 7, 15⟩ : Date)

end EuLaw.Programmes.ExpenditureChecks.Tests
