import EuLawLean.Chemicals.ChemicalsDataPlatform

/-!
# Tests for Regulation (EU) 2025/2455 (common data platform on chemicals)

Realistic cases for Arts. 3 to 6, 9, 10, 13, 17 to 26, 28, 29, 31 and 33.
-/

namespace EuLaw.Chemicals.ChemicalsDataPlatform.Tests

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal
open EuLaw.Chemicals.ChemicalsDataPlatform

/-! ## Art. 33: entry into force -/

-- Published 12 December 2025; the twentieth day following publication is 1 January 2026.
#guard entryIntoForce published (some .twentiethDay) == inForce
#guard inForce == ⟨2026, 1, 1⟩
example : inForce.toDays = published.toDays + 20 := inForce_toDays
example : adopted < published ∧ published < inForce := by decide

/-! ## Phased integration timeline (Arts. 3, 4, 9, 22, 23, 26, 31) -/

example : inForce < fullIntegrationDeadline := by
  have := application_timeline
  decide
-- The implementation plan (Art. 4(1)) and the observatory list (Art. 23(3)) share 2 July 2026.
#guard implementationPlanDeadline == observatoryListDeadline
-- Study notification duties (Art. 26(6)), the database (Art. 9(1)) and the penalties
-- notification (Art. 31(2)) share 2 November 2027.
#guard studyNotificationsDbDeadline == notificationObligationsStart
#guard notificationObligationsStart == penaltiesNotificationDeadline
-- Full incorporation (Art. 3(14)) is by 2 January 2036, the day after ten years from entry into force.
#guard fullIntegrationDeadline == ⟨2036, 1, 2⟩
example : fullIntegrationDeadline = (inForce.addMonths 120).addDays 1 := by decide
-- The 90-day rule of Art. 3(14) for an already incorporated dataset.
#guard platformAvailabilityDeadline ⟨2029, 5, 1⟩ == ⟨2029, 7, 30⟩
example : (platformAvailabilityDeadline ⟨2030, 3, 1⟩).toDays = (⟨2030, 3, 1⟩ : Date).toDays + 90 :=
  availability_within_90_days ⟨2030, 3, 1⟩

/-! ## Delegation (Art. 28) -/

example : delegationEnd = ⟨2031, 1, 1⟩ := delegation_period_five_years
example : delegationStart < delegationReportDeadline ∧ oppositionDeadline < delegationEnd :=
  ⟨delegation_timeline.1, delegation_timeline.2.2⟩
#guard delegationReportDeadline == ⟨2030, 4, 1⟩
#guard oppositionDeadline == ⟨2030, 10, 1⟩
#guard delegationEnd == ⟨2031, 1, 1⟩
example : objectionPeriodMonths + objectionExtensionMonths = 6 := objection_period_max_six_months

/-! ## Art. 3(3): medicinal-product data conditions -/

def pbtMedicinal : MedicinalChemicalsData :=
  { heldByEMA := true, cond := some .pbtProperties, category := some .envRiskAssessment }
#guard medicinalDataAdmissible pbtMedicinal == true
#guard medicinalDataAdmissible { pbtMedicinal with heldByEMA := false } == false
#guard medicinalDataAdmissible { pbtMedicinal with cond := none } == false
#guard medicinalDataAdmissible { pbtMedicinal with category := none } == false
-- A high-residues substance with maximum residue level data is admissible (Art. 3(3)(b)(iii), (c)(iii)).
#guard medicinalDataAdmissible
    { heldByEMA := true, cond := some .highEnvironmentalResidues,
      category := some .maximumResidueLevels } == true

-- Art. 3(5): both excluded information kinds are out of the platform.
#guard excludedFromPlatform .clpArt45Info && excludedFromPlatform .cosmeticCpnpInfo
-- Art. 3(8): the nine dedicated services.
#guard dedicatedServices.length == 9
#guard dedicatedServices.contains .ipchem && dedicatedServices.contains .sustainability

/-! ## Art. 4(2): steering committee -/

#guard steeringCommitteeValid 5 5 && steeringCommitteeValid 7 7
#guard !(steeringCommitteeValid 4 4) && !(steeringCommitteeValid 5 6)
example (a c : Nat) (h : steeringCommitteeValid a c = true) : 5 ≤ a :=
  steering_needs_all_five_agencies h

/-! ## Art. 5: researcher duties from 1 January 2026 -/

#guard mustProvideHbmToEEA .unionFramework ⟨2025, 12, 31⟩ == false
#guard mustProvideHbmToEEA .unionFramework ⟨2026, 1, 1⟩ == true
#guard mustProvideHbmToEEA .nationalProgramme ⟨2026, 1, 1⟩ == true
#guard mustProvideHbmToEEA .other ⟨2026, 1, 1⟩ == false
#guard mustProvideSustainabilityToECHA .unionFramework ⟨2026, 1, 1⟩ == true
#guard mustProvideSustainabilityToECHA .nationalProgramme ⟨2026, 1, 1⟩ == false

/-! ## Art. 6: human biomonitoring purposes -/

#guard (hbmPurposes .echa).length == 9
#guard hbmProcessingAllowed .ema .indicators == false
#guard hbmProcessingAllowed .eea .needForAction == false
#guard hbmProcessingAllowed .commission .studiesArt24_25 == true
#guard hbmProcessingAllowed .euOsha .indicators == true
example : (hbmPurposes .eea).length = 7 ∧ (hbmPurposes .ema).length = 6 :=
  ⟨hbm_purpose_counts.1, hbm_purpose_counts.2.2.2.2.1⟩

/-! ## Arts. 9, 10, 13, 19 and 20: services, access and confidentiality -/

#guard studyNotificationsPublic == false
#guard studyNotificationsAuthorityAccess == true
#guard regProcessFields.length == 6
#guard regulatoryProcessPublic false == false && regulatoryProcessPublic true == true
-- Art. 13(2): at least annual updates; 1 January 2027 to 1 January 2028 is exactly one year.
#guard obligationsUpdateTimely ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩
#guard !(obligationsUpdateTimely ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩)
-- Art. 19(1) and (2): flagged data are out for the public but open to the Authorities.
def flagged : PlatformData := { indicatedNotPublic := true }
def unflagged : PlatformData := { indicatedNotPublic := false }
#guard publicAccess flagged == false && authorityAccess flagged == true
#guard publicAccess unflagged == true
-- Art. 20(3): no disclosure of flagged data without the originator's consent.
#guard disclosureAllowed flagged false == false
#guard disclosureAllowed flagged true == true
#guard disclosureAllowed unflagged false == true
-- Art. 20(2): no use for duty holders' obligations without an exception.
#guard useForDutyHolderObligations false false == false
#guard useForDutyHolderObligations true false == true

/-! ## Arts. 17 and 18: standard formats and vocabularies -/

def goodFormat : StandardFormat :=
  { avoidsProprietary := true, reusesExisting := true, oecdOrInternational := true,
    consistentWithOthers := true, interoperableWithSubmission := true,
    interoperableWithPlatform := true, userFriendly := true }
def proprietaryFormat : StandardFormat := { goodFormat with interoperableWithPlatform := false }
#guard formatMandatoryQualities goodFormat == true
#guard formatMandatoryQualities proprietaryFormat == false
#guard formatDesirableQualities goodFormat == true
#guard iuclidDossierActs.length == 11
#guard divergenceHandled true false false == false
#guard divergenceHandled true true false == true
#guard divergenceHandled false false false == true
#guard vocabulariesOpenData && vocabularyPriorities.length == 2

/-! ## Arts. 21 to 23: indicators, early warning, observatory -/

#guard indicatorPurposes.length == 3
#guard aggregatedRiskIndicatorComplete true false == false
#guard warningSignalSources.length == 7
#guard actionConsiderationDeadline ⟨2027, 7, 2⟩ == ⟨2028, 4, 2⟩
#guard observatorySelectionOk true false == false
#guard observatorySelectionOk true true == true
example : firstEarlyWarningReportDeadline < actionConsiderationDeadline firstEarlyWarningReportDeadline :=
  report_presented_before_deadline

/-! ## Art. 24: data generation preconditions -/

def nonAnimalStudy : CommissionedStudy :=
  { obtainableThroughExistingProvisions := false, predominantResearchObjective := false,
    usesVertebrateAnimals := false, validatedNonAnimalMethodAvailable := true }
#guard studyCommissionAllowed nonAnimalStudy == true
#guard studyCommissionAllowed { nonAnimalStudy with obtainableThroughExistingProvisions := true }
    == false
#guard studyCommissionAllowed { nonAnimalStudy with predominantResearchObjective := true } == false
-- Vertebrate animal testing only as a last resort (Art. 24(4)).
#guard studyCommissionAllowed
    { nonAnimalStudy with usesVertebrateAnimals := true } == false
#guard verificationRequestGrounds true false && verificationRequestGrounds false true
#guard !(verificationRequestGrounds false false)
-- Art. 24(8): 30 days to comment on a sample request.
#guard sampleRequestCommentDeadline ⟨2026, 3, 2⟩ == ⟨2026, 4, 1⟩

/-! ## Arts. 25 and 32(3): human biomonitoring study and review -/

#guard hbmStudyDeadline == ⟨2030, 1, 2⟩
#guard hbmRegularityReviewDeadline hbmStudyDeadline == ⟨2032, 1, 2⟩
#guard medicinalDataReportDeadline == ⟨2032, 1, 2⟩
#guard generalReviewDeadline == ⟨2032, 1, 2⟩
#guard sustainabilityDbDeadline == ⟨2032, 1, 2⟩

/-! ## Art. 26: study notification duties -/

def ordinaryStudy : Study := { notifiedUnder178Art32b := false, defenceExemption := false }
#guard notificationRequired .businessOperator ordinaryStudy ⟨2027, 11, 1⟩ == false
#guard notificationRequired .businessOperator ordinaryStudy ⟨2027, 11, 2⟩ == true
#guard notificationRequired .laboratory ordinaryStudy ⟨2027, 11, 2⟩ == true
#guard notificationRequired .laboratory ordinaryStudy ⟨2030, 6, 15⟩ == true
#guard notificationRequired .businessOperator
    { notifiedUnder178Art32b := true, defenceExemption := false } ⟨2027, 11, 2⟩ == false
#guard notificationRequired .laboratory
    { notifiedUnder178Art32b := false, defenceExemption := true } ⟨2027, 11, 2⟩ == false
example : ∀ n s d, notificationRequired n s d = notificationRequired .businessOperator s d := by
  intro n s d
  exact same_duty_for_both_notifiers s d

/-! ## Art. 31: penalties -/

#guard penaltiesAdequate true true true == true
#guard penaltiesAdequate true true false == false

/-! ## Art. 29: examination procedure -/

-- A negative opinion of the committee bars adoption of the draft implementing act.
example (ctx : EuLaw.Institutions.Comitology.Context) (b : EuLaw.Institutions.Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion ctx.allParticipate b = .negative) :
    EuLaw.Institutions.Comitology.examinationOutcome ctx b = .cannotAdopt :=
  examination_negative_bars_adoption ctx b h

end EuLaw.Chemicals.ChemicalsDataPlatform.Tests
