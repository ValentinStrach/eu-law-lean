import EuLawLean.Environment.IndustrialEmissionsPortal

namespace EuLaw.Environment.IndustrialEmissionsPortal

-- Arts. 20 to 22: entry into force, application, repeal and the saved reporting year.
#guard entryIntoForce == ⟨2024, 5, 22⟩
#guard applicationStart == ⟨2028, 1, 1⟩
#guard predecessorRepealDate == ⟨2028, 1, 1⟩
#guard savedReportingYear == 2026

private def hazardousRecovery : WasteTransfer := ⟨.hazardous, .recovery, ⟨1_500, by decide⟩⟩
private def hazardousDisposal : WasteTransfer := ⟨.hazardous, .otherDisposal, ⟨500, by decide⟩⟩
private def hazardousFraction : WasteTransfer :=
  ⟨.hazardous, .recovery, ⟨Rat.mk' 1 2, by decide⟩⟩
private def landTreatment : WasteTransfer := ⟨.hazardous, .landTreatment, ⟨4_000, by decide⟩⟩
private def deepInjection : WasteTransfer := ⟨.hazardous, .deepInjection, ⟨4_000, by decide⟩⟩
private def nonHazardousRecovery : WasteTransfer :=
  ⟨.nonHazardous, .recovery, ⟨2_000_000, by decide⟩⟩
private def nonHazardousExcess : WasteTransfer :=
  ⟨.nonHazardous, .otherDisposal, ⟨2_000_001, by decide⟩⟩

-- Art. 6(1)(b): sums by class, strict comparisons and separate land releases.
#guard !wasteThresholdLimbMet []
#guard !wasteThresholdLimbMet [hazardousRecovery, hazardousDisposal]
#guard wasteThresholdLimbMet [hazardousRecovery, hazardousDisposal, hazardousFraction]
#guard !wasteThresholdLimbMet [hazardousRecovery, landTreatment, deepInjection]
#guard !wasteThresholdLimbMet [nonHazardousRecovery, hazardousRecovery]
#guard wasteThresholdLimbMet [nonHazardousExcess]

-- Art. 6(2), Decision (EU) 2026/2267, Art. 6(3): a measured hazardous
-- waste total is an equivalent declaration only in the specified national system.
#guard annualWasteThresholdStatus .hazardous [hazardousRecovery] == .below
#guard annualWasteThresholdStatus .hazardous [hazardousRecovery, hazardousDisposal] == .equal
#guard annualWasteThresholdStatus .hazardous
  [hazardousRecovery, hazardousDisposal, hazardousFraction] == .above
#guard operatorDeclaration .below true true == .satisfiedByNationalData
#guard operatorDeclaration .below true false == .separateDeclarationRequired
#guard operatorDeclaration .below false true == .separateDeclarationRequired
#guard operatorDeclaration .equal true true == .separateDeclarationRequired
#guard operatorDeclaration .above true true == .aboveThreshold
#guard operatorDeclaration .unknown true true == .unresolved

-- Art. 6(2), Decision (EU) 2026/2267, Arts. 4 and 6(1)-(2): the first
-- year may be staggered. Later observations follow the Member State's choice.
#guard memberStateStatusReportRequired .below 2029 2030 .annually false == some false
#guard memberStateStatusReportRequired .equal 2030 2030 .firstObservation false == some true
#guard memberStateStatusReportRequired .below 2028 2027 .firstObservation false == some true
#guard memberStateStatusReportRequired .below 2029 2027 .firstObservation true == some false
#guard memberStateStatusReportRequired .below 2029 2027 .annually true == some true
#guard memberStateStatusReportRequired .above 2027 2027 .annually false == some false
#guard memberStateStatusReportRequired .unknown 2027 2027 .annually false == none

end EuLaw.Environment.IndustrialEmissionsPortal
