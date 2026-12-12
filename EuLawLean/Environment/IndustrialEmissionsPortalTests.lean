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
#guard memberStateStatusReportRequired .below 2029 2030 .annually none == some false
#guard memberStateStatusReportRequired .equal 2030 2030 .firstObservationOrReturn none == some true
#guard memberStateStatusReportRequired .below 2028 2027 .firstObservationOrReturn none == some true
#guard memberStateStatusReportRequired .below 2029 2027 .firstObservationOrReturn
  (some .below) == some false
#guard memberStateStatusReportRequired .below 2029 2027 .firstObservationOrReturn
  (some .above) == some true
#guard memberStateStatusReportRequired .equal 2029 2027 .firstObservationOrReturn
  (some .unknown) == none
#guard memberStateStatusReportRequired .below 2029 2027 .annually (some .below) == some true
#guard memberStateStatusReportRequired .above 2027 2027 .annually none == some false
#guard memberStateStatusReportRequired .unknown 2027 2027 .annually none == none

-- Art. 7(1), Decision (EU) 2026/2267, Arts. 1-2: reuse administrative
-- information already reported under the IED and keep the two dates separate.
#guard !administrativeItemRequired true true
#guard administrativeItemRequired true false
#guard administrativeItemRequired false true

private def septemberSubmission : MemberStateSubmission := {
  submittedOn := ⟨2028, 9, 30⟩
  allRequiredDataIncluded := true
  prescribedFormatUsed := true
  harmonisedElectronicToolUsed := true
}

#guard septemberSubmission.safeguardsMet 2027 .administrative
#guard !({ septemberSubmission with submittedOn := ⟨2028, 10, 1⟩ }).safeguardsMet
  2027 .administrative
#guard ({ septemberSubmission with submittedOn := ⟨2028, 11, 30⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with submittedOn := ⟨2028, 12, 1⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with submittedOn := ⟨2028, 11, 31⟩ }).safeguardsMet 2027 .thematic
#guard !({ septemberSubmission with allRequiredDataIncluded := false }).safeguardsMet
  2027 .administrative
#guard !({ septemberSubmission with prescribedFormatUsed := false }).safeguardsMet
  2027 .administrative
#guard !({ septemberSubmission with harmonisedElectronicToolUsed := false }).safeguardsMet
  2027 .administrative

-- Art. 7(2): the period runs from actual completion, with weekend rollover.
#guard portalIncorporationDeadline [] ⟨2028, 11, 30⟩ == ⟨2029, 1, 1⟩
#guard portalIncorporationDeadline [⟨2029, 1, 1⟩] ⟨2028, 11, 30⟩ == ⟨2029, 1, 2⟩
#guard portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2029, 1, 1⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2029, 1, 2⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 11, 29⟩ true true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 12, 4⟩ false true
#guard !portalIncorporationMet [] ⟨2028, 11, 30⟩ ⟨2028, 12, 4⟩ true false

-- Art. 8: the existing reported data go into the Portal, and the absence
-- of reported data alone cannot establish that no diffuse-source data exist.
private def diffusePublication : DiffuseDataPublication := ⟨true, true, true, true⟩
#guard diffusePublication.safeguardsMet .availableAndReported == some true
#guard ({ diffusePublication with methodologyTypeAvailable := false }).safeguardsMet
  .availableAndReported == some false
#guard diffusePublication.safeguardsMet .unknown == none
#guard !diffuseReportingDelegationPermitted .availableButNotReported true false false
#guard diffuseReportingDelegationPermitted .noDataAfterCommissionDetermination true true true
#guard !diffuseReportingDelegationPermitted .noDataAfterCommissionDetermination true true false

-- Art. 9: detecting a deficiency does not prove that it was corrected promptly.
private def qualityReview : ReportingQuality := {
  operatorEnsuredHighQuality := true
  accuracyAssessed := true
  completenessAssessed := true
  consistencyAssessed := true
  credibilityAssessed := true
}
#guard qualityReview.safeguardsMet
#guard !({ qualityReview with credibilityAssessed := false }).safeguardsMet
#guard ({ qualityReview with qualitativeDeficiencyFound := true }).correctionDutyMet
#guard !({ qualityReview with
  qualitativeDeficiencyFound := true
  authorityRequestedCorrection := true }).correctionDutyMet
#guard ({ qualityReview with
  qualitativeDeficiencyFound := true
  authorityRequestedCorrection := true
  correctedDataProvidedWithoutDelay := true }).correctionDutyMet

-- Art. 10: the period runs from submission. Both actors must facilitate access.
#guard portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 15⟩ true true true
#guard !portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 16⟩ true true true
#guard !portalPublicAccessMet [] ⟨2028, 11, 15⟩ ⟨2028, 12, 15⟩ true false true
#guard !publicLocationAccessMet false true false
#guard publicLocationAccessMet false true true
#guard publicLocationAccessMet true false false
#guard memberStatePublicAccessMet true true true true false
#guard !memberStatePublicAccessMet true true true true true
#guard !memberStatePublicAccessMet true false true true false

-- Art. 11: a lawful commercial ground for non-emissions information still
-- requires the installation-specific entry and reasons. Emissions override it.
private def confidentialityTransposition : EnvironmentalInformation.Transposition := {
  grounds := [.g2d_commercial, .g1e_internalCommunications]
}
private def commercialDatum : WithheldPortalDatum :=
  ⟨51, 2, false, ⟨.g2d_commercial, true, 2, 1⟩⟩
#guard portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨52, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 3, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition [commercialDatum] [⟨51, 2, false⟩]
#guard !portalConfidentialityMet confidentialityTransposition
  [{ commercialDatum with onEmissions := true }] [⟨51, 2, true⟩]
#guard !portalConfidentialityMet confidentialityTransposition
  [{ commercialDatum with claim := ⟨.g1e_internalCommunications, true, 2, 1⟩ }] [⟨51, 2, true⟩]

-- Art. 12: accepting submissions is only one part of participation.
private def consultation : PortalParticipation := ⟨true, true, true, true, true, true, true⟩
#guard consultation.safeguardsMet
#guard !({ consultation with earlyAndEffectiveOpportunities := false }).safeguardsMet
#guard !({ consultation with allOfficialUnionLanguagesAccepted := false }).safeguardsMet
#guard !({ consultation with commissionTookDueAccount := false }).safeguardsMet
#guard !({ consultation with publicInformedOfOutcome := false }).safeguardsMet

end EuLaw.Environment.IndustrialEmissionsPortal
