import EuLawLean.Environment.IndustrialEmissionsPortal

namespace EuLaw.Environment.IndustrialEmissionsPortal

-- Arts. 20 to 22: vigour, application, repeal and the saved reporting year.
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

end EuLaw.Environment.IndustrialEmissionsPortal
