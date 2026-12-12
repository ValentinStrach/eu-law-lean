import EuLawLean.Climate.ETSMonitoring

/-!
# Stationary installation monitoring cases, Regulation 2018/2066
-/

namespace EuLaw.Climate.ETSMonitoring.Tests

open EuLaw.Time

private def emissions (kg : Nat) : AnnualEmissions := { nonZeroRatedRetainedKg := kg }
private def history (kg : Nat) : EmissionsBasis := .verified ⟨emissions kg, []⟩

-- A cement works retains 45 kt, transfers 5 kt and also generates 9 kt from zero-rated
-- carbon. A further kilogram transferred in one of two verified years moves the mean to B.
private def cement : AnnualEmissions := ⟨45000000, 5000000, 9000000⟩
#guard (EmissionsBasis.verified ⟨cement, []⟩).category == .a
#guard (EmissionsBasis.verified ⟨cement, [{cement with nonZeroRatedTransferredKg := 5000001}]⟩).category == .b
#guard (history 500000000).category == .b
#guard (history 500000001).category == .c
#guard (history 24999999).lowEmissions
#guard !(history 25000000).lowEmissions

-- A new installation has no preceding trading-period reports. All five projected
-- years count separately, even if a single installation-wide average looks small.
private def forecasts (fifth : Nat) : Vector AnnualEmissions 5 :=
  #v[emissions 21000000, emissions 22000000, emissions 23000000, emissions 24000000, emissions fifth]
private def newWorks (fifth : Nat) : EmissionsBasis :=
  .unavailableOrChanged (emissions 23000000) (some (forecasts fifth))
#guard (newWorks 24999999).lowEmissions
#guard !(newWorks 25000000).lowEmissions
#guard (newWorks 26000000).category == .a
#guard !(EmissionsBasis.unavailableOrChanged (emissions 20000000) none).lowEmissions
private def otherChange := EmissionsBasis.otherwiseUnrepresentative
  ⟨emissions 90000000, []⟩ (emissions 20000000)
#guard otherChange.category == .a
#guard !otherChange.lowEmissions

-- Separate selected groups with their own joint budgets. A 150 kt total comprises
-- 100 kt of calculated items (the outgoing stream counts positively) and a 50 kt stack.
private def steel : List SourceStream :=
  [⟨83000000, .major⟩, ⟨-14200000, .minor⟩, ⟨2800000, .deMinimis⟩]
#guard monitoredKg steel [50000000] == 150000000
#guard streamSelectionValid steel [50000000]
#guard !streamSelectionValid steel []
-- Two small gas lines are each below 5 kt. Together they are exactly 10% and
-- reach neither strict route for minor streams at a 60 kt installation.
#guard !streamSelectionValid [⟨3000000, .minor⟩, ⟨3000000, .minor⟩] [54000000]
#guard streamSelectionValid [⟨3000000, .minor⟩, ⟨2999999, .minor⟩] [54000001]
-- Above 1 Mt, the percentage ceiling binds. At exactly 1 Mt, equality to 2% fails.
#guard streamSelectionValid [⟨20000000, .deMinimis⟩] [1980000000]
#guard !streamSelectionValid [⟨20000001, .deMinimis⟩] [1980000000]
#guard !streamSelectionValid [⟨20000000, .deMinimis⟩] [980000000]
#guard measuredSourceIsMinor 100000000 2000000000
#guard !measuredSourceIsMinor 100000001 2000000000
-- A pair of independently measured 3 kt stacks can each qualify as minor here.
#guard measuredSourceIsMinor 3000000 60000000

private def isolated : ExceedanceEvidence := ⟨#v[false,false,false,false,false], true⟩
private def repeated : ExceedanceEvidence := ⟨#v[true,false,false,false,false], true⟩
#guard keepPlanAfterVerifiedExceedance isolated true
#guard !keepPlanAfterVerifiedExceedance isolated false
#guard !keepPlanAfterVerifiedExceedance repeated true
-- A reserve boiler causes one year of 26 kt emissions. Notification remains mandatory.
#guard actionForSimplifiedInstallation (emissions 26000000) isolated == .notifyAndContinue
#guard actionForSimplifiedInstallation (emissions 26000000) repeated == .notifyAndSubmitModification
#guard actionForSimplifiedInstallation (emissions 26000000)
  {isolated with noFurtherExceedanceShown := false} == .notifyAndSubmitModification
#guard actionForSimplifiedInstallation (emissions 25000000) isolated == .noExceedance
#guard simplifiedPlanApproved (history 24000000) false true true true
#guard !simplifiedPlanApproved (history 24000000) true true true true
#guard !simplifiedPlanApproved (history 24000000) false true false true
#guard !simplifiedPlanApproved (history 25000000) false true true true
#guard tierOneUnderLowEmissionsRule (history 24000000) false
#guard !tierOneUnderLowEmissionsRule (history 24000000) true
#guard laboratoryUnderLowEmissionsRule (history 24000000) true true true
#guard !laboratoryUnderLowEmissionsRule (history 24000000) true true false

-- The operator reports for 2027 in leap year 2028. 28 February remains the earliest.
private def feb28 : Date := ⟨2028,2,28⟩
private def feb29 : Date := ⟨2028,2,29⟩
#guard annualReportDeadline 2027 == some ⟨2028,3,31⟩
#guard annualReportDeadline 2027 (some feb28) == some feb28
#guard annualReportDeadline 2027 (some feb29) == some feb29
#guard annualReportDeadline 2027 (some ⟨2028,2,27⟩) == none
#guard annualReportDeadline 2027 (some ⟨2028,4,1⟩) == none
#guard annualReportDeadline 2026 (some ⟨2027,2,29⟩) == none
private def filed : FiledAnnualReport := ⟨feb29, true, true, false⟩
#guard estimateAtDeadline 2027 (some feb29) (some filed) == some .noTrigger
#guard estimateAtDeadline 2027 (some feb28) (some filed) == some .required
#guard estimateAtDeadline 2027 none (some {filed with verifiedUnderAVR := false}) == some .required
#guard estimateAtDeadline 2027 none (some {filed with compliesWithMRR := false}) == some .required
#guard estimateAtDeadline 2027 none (some {filed with verifierFoundUncorrectedNonmaterialMisstatement := true})
  == some .assessMisstatement
#guard estimateAtDeadline 2027 none none == some .required
#guard !wasteCorrectionNotice 2027 ⟨2028,4,30⟩
#guard wasteCorrectionNotice 2027 ⟨2028,5,1⟩

-- The low-emissions exemption from responding to recommendations leaves nonconformities
-- and applicable periodic obligations in place. Approval alone cannot exceed the interval.
#guard !verifierImprovementReportRequired true false true false
#guard verifierImprovementReportRequired true true true false
#guard verifierImprovementReportRequired false false true false
#guard !verifierImprovementReportRequired false true true true
#guard periodicIntervalAllowed .c 3 true
#guard !periodicIntervalAllowed .c 3 false
#guard !periodicIntervalAllowed .c 4 true
#guard periodicIntervalAllowed .b 4 true
#guard !periodicIntervalAllowed .a 6 true
#guard improvementReportDeadline 2026 == some ⟨2026,6,30⟩
#guard improvementReportDeadline 2026 (some ⟨2026,9,30⟩) == some ⟨2026,9,30⟩
#guard improvementReportDeadline 2026 (some ⟨2026,10,1⟩) == none

-- 55,001.45 t CO2 plus 2,000.45 t CO2e as N2O report as 57,001 t, although
-- rounding the combined mass would produce 57,002 t.
#guard (AnnualGasTotals.mk 55001450 2000450 0).reportedTonnes == 57001
#guard roundedTonnes (55001450 + 2000450) == 57002

end EuLaw.Climate.ETSMonitoring.Tests
