import EuLawLean.Agriculture.DogsAndCatsWelfare

/-!
# Tests for Regulation (EU) 2026/1818 on the welfare of dogs and cats

Concrete cases for the dates, thresholds, breeding limits, housing dimensions, identification
and registration deadlines, mutilations, import traceability and staged application timeline of
`EuLaw.Agriculture.DogsAndCatsWelfare`.
-/

open EuLaw.Time
open EuLaw.Agriculture.DogsAndCatsWelfare

/-! ## Dates and staged application -/

#guard inForce == ⟨2026, 8, 30⟩
#guard inForce.toDays < generalApplication.toDays
#guard generalApplication == ⟨2028, 8, 31⟩
#guard art16Application == ⟨2029, 8, 31⟩
#guard art8_2Application == ⟨2030, 7, 1⟩
#guard art21_3_23_1Application == ⟨2030, 8, 31⟩
#guard art2031Application == ⟨2031, 8, 31⟩
#guard art12Application == ⟨2033, 8, 31⟩
#guard art10Application == ⟨2034, 8, 31⟩
#guard art8_1Application == ⟨2036, 7, 1⟩
#guard art26_4Application == ⟨2036, 8, 31⟩
#guard art8_1Application.toDays < art26_4Application.toDays
#guard art31EvaluationDeadline == ⟨2040, 8, 31⟩
#guard art24ReportDue 0 == ⟨2032, 8, 31⟩
#guard art24ReportDue 1 == ⟨2035, 8, 31⟩
#guard art24ReportDue 2 == ⟨2038, 8, 31⟩
#guard art31MonitoringDue 0 == ⟨2033, 8, 31⟩
#guard art31MonitoringDue 1 == ⟨2036, 8, 31⟩
#guard (art31MonitoringDue 2).toDays < art31EvaluationDeadline.toDays
#guard art31EvaluationDeadline.toDays < (art31MonitoringDue 3).toDays
#guard identificationOperators == ⟨2030, 8, 31⟩
#guard identificationNonOperatorsDogs == ⟨2036, 8, 31⟩
#guard identificationNonOperatorsCats == ⟨2041, 8, 31⟩
#guard identificationOperators.toDays < identificationNonOperatorsDogs.toDays
#guard identificationNonOperatorsDogs.toDays < identificationNonOperatorsCats.toDays
#guard art8ConformationDeadline == ⟨2030, 6, 30⟩
#guard art8GenotypeDeadline == ⟨2036, 6, 30⟩
#guard art12ImplementingDeadline == ⟨2029, 8, 31⟩
#guard art21ProofDeadline == ⟨2028, 8, 31⟩
#guard art21ProofDeadline.toDays < art21SystemDeadline.toDays
#guard art23ContentDeadline.toDays < art23InteroperabilityDeadline.toDays
#guard art26ImplementingDeadline == ⟨2034, 8, 31⟩
#guard art30NotificationDeadline == ⟨2028, 8, 31⟩
#guard delegationStart == ⟨2026, 8, 30⟩
#guard objectionMonths + objectionExtensionMonths == 4
#guard revocationEffective ⟨2026, 9, 1⟩ none == ⟨2026, 9, 2⟩
#guard revocationEffective ⟨2026, 9, 1⟩ (some ⟨2026, 10, 1⟩) == ⟨2026, 10, 1⟩
#guard initialVisitDeadline ⟨2029, 1, 1⟩ == ⟨2030, 1, 1⟩
#guard initialVisitDeadline ⟨2028, 1, 1⟩ == ⟨2029, 8, 31⟩
#guard art13RetentionEnd ⟨2029, 9, 1⟩ == ⟨2033, 9, 1⟩
#guard art13DelegatedDeadline == ⟨2028, 8, 31⟩

/-! ## Scope, definitions and thresholds -/

#guard activityInScope .ordinary false false false == true
#guard activityInScope .scientific false false false == false
#guard activityInScope .clinicalTrial false false false == false
#guard activityInScope .ordinary true false false == false
#guard activityInScope .ordinary true true false == true
#guard farmerRefugeExempt true false false == true
#guard farmerRefugeExempt true true false == false
#guard farmerRefugeExempt true false true == false
#guard isHybridGeneration 1 == true
#guard isHybridGeneration 4 == true
#guard isHybridGeneration 5 == false
#guard (Intervention.mk false false false true).isMutilation == true
#guard (Intervention.mk false true false true).isMutilation == false
#guard (Intervention.mk false false true true).isMutilation == false
#guard (Intervention.mk true false false true).isMutilation == false
#guard smallBreedingExemption ⟨.breeding, 4, 2, 2⟩ == true
#guard smallBreedingExemption ⟨.breeding, 4, 3, 2⟩ == false
#guard smallBreedingExemption ⟨.selling, 4, 2, 2⟩ == false
#guard smallShelterOrFosterExemption ⟨.shelter, 15, 0, 0⟩ == true
#guard smallShelterOrFosterExemption ⟨.shelter, 16, 0, 0⟩ == false
#guard smallShelterOrFosterExemption ⟨.fosterHome, 50, 2, 0⟩ == true
#guard fosterPlacementAllowed 5 0 == true
#guard fosterPlacementAllowed 6 2 == false
#guard fosterPlacementAllowed 9 1 == true
#guard fosterPlacementAllowedWithDerogation true false false 9 2 == false
#guard fosterPlacementAllowedWithDerogation true true true 9 2 == true
#guard approvalRequired ⟨.breeding, 5, 6, 5⟩ == true
#guard approvalRequired ⟨.breeding, 5, 5, 5⟩ == false
#guard approvalRequired ⟨.breeding, 5, 5, 6⟩ == true
#guard approvalRequired ⟨.selling, 100, 10, 10⟩ == false
#guard smallBreedingExemption ⟨.breeding, 6, 2, 6⟩ == true
#guard approvalRequired ⟨.breeding, 6, 2, 6⟩ == true

/-! ## Notification, information, carers and breeding -/

#guard (EstablishmentNotification.mk true true true true true true).complete == true
#guard (EstablishmentNotification.mk true true true true false true).complete == false
#guard (ApprovalListEntry.mk true true true true true).complete == true
#guard (ApprovalListEntry.mk true true true true false).complete == false
#guard (AcquirerInformation.mk true true true true true true true true true true).complete == true
#guard (AcquirerInformation.mk true true true true true true true false true true).complete == false
#guard hasTrainedCarerOtherThanVolunteerOrIntern
  [⟨true, true, true, true, true, true, true, false⟩] == false
#guard hasTrainedCarerOtherThanVolunteerOrIntern
  [⟨true, true, true, true, true, true, false, true⟩] == false
#guard hasTrainedCarerOtherThanVolunteerOrIntern
  [⟨true, true, true, true, true, false, false, false⟩,
   ⟨true, true, true, true, true, true, false, false⟩] == true
#guard breedingStrategyOk true == true
#guard conformationalSelectionAllowed true false == false
#guard conformationalSelectionAllowed true true == true
#guard conformationalSelectionAllowed false false == true
#guard pairingAllowed .parentOffspring false == false
#guard pairingAllowed .siblings false == false
#guard pairingAllowed .halfSiblings false == false
#guard pairingAllowed .grandparents false == false
#guard pairingAllowed .unrelated false == true
#guard pairingAllowed .parentOffspring true == true
#guard hybridBreedingAllowed == false

/-! ## Feeding, weaning, housing and dimensions -/

#guard mealsPerDayOk false 1 == false
#guard mealsPerDayOk false 2 == true
#guard mealsPerDayOk true 2 == false
#guard mealsPerDayOk true 3 == true
#guard waterAdLibitumOk false == false
#guard waterAdLibitumOk true == true
#guard (Weaning.mk 6 7).ok == false
#guard (Weaning.mk 7 6).ok == true
#guard (Weaning.mk 10 5).ok == false
#guard colostrumOk 1 == false
#guard colostrumOk 2 == true
#guard (HousingConditions.mk true true true true true true true).compliant == true
#guard (HousingConditions.mk true true true true true false true).compliant == false
#guard containerAllowed .generalKeeping true true true == false
#guard containerAllowed .transport true true true == true
#guard containerAllowed .transport true true false == false
#guard dogOutdoorOk 8 0 false == true
#guard dogOutdoorOk 9 59 false == false
#guard dogOutdoorOk 9 60 false == true
#guard dogOutdoorOk 12 0 true == true
#guard circadianLightOk 7 8 == true
#guard circadianLightOk 6 8 == false
#guard circadianLightOk 7 7 == false
#guard circadianLightOk 17 8 == false
#guard artificialLightOk true 79 == false
#guard artificialLightOk true 80 == true
#guard artificialLightOk false 80 == false
#guard whelpingTemperatureOk 21 == false
#guard whelpingTemperatureOk 22 == true
#guard whelpingTemperatureOk 28 == true
#guard whelpingTemperatureOk 29 == false
#guard kitteningTemperatureOk 17 == false
#guard kitteningTemperatureOk 18 == true
#guard kitteningTemperatureOk 27 == true
#guard kitteningTemperatureOk 28 == false
#guard requiredDogAreaTenths 25 1 == 40
#guard requiredDogAreaTenths 35 2 == 75
#guard requiredDogAreaTenths 50 2 == 90
#guard requiredDogAreaTenths 65 3 == 180
#guard requiredDogAreaTenths 75 4 == 280
#guard requiredDogAreaTenths 50 0 == 0
#guard requiredDogAreaTenths 50 2 ≤ requiredDogAreaTenths 50 3
#guard requiredCatAreaTenths 1 == 30
#guard requiredCatAreaTenths 2 == 50
#guard requiredCatAreaTenths 3 == 70
#guard housingAnnexReference .shelter == 22
#guard housingAnnexReference .breeding == 2
#guard housingExemptionApplies .companion true == false
#guard housingExemptionApplies .livestockGuardian true == true
#guard housingExemptionApplies .herding true == true
#guard housingExemptionApplies .herding false == false

/-! ## Health, reproduction and behaviour -/

#guard dailyInspectionOk 1 false == true
#guard dailyInspectionOk 0 false == false
#guard dailyInspectionOk 1 true == false
#guard dailyInspectionOk 2 true == true
#guard euthanasiaAllowed true true false true == false
#guard euthanasiaAllowed true true true true == true
#guard euthanasiaAllowed false false false false == true
#guard emergencyEuthanasiaAllowed true false true == false
#guard emergencyEuthanasiaAllowed true true false == false
#guard emergencyEuthanasiaAllowed true true true == true
#guard queenAgeOk 10 == true
#guard queenAgeOk 9 == false
#guard bitchOestrusOk 1 == false
#guard bitchOestrusOk 2 == true
#guard littersInTwoYearsOk 3 == true
#guard littersInTwoYearsOk 4 == false
#guard recuperationOk 3 11 == false
#guard recuperationOk 3 12 == true
#guard recuperationOk 2 0 == true
#guard caesareanOk 1 == true
#guard caesareanOk 2 == false
#guard preBreedingExamRequired .dog 7 == false
#guard preBreedingExamRequired .dog 8 == true
#guard preBreedingExamRequired .cat 5 == false
#guard preBreedingExamRequired .cat 6 == true
#guard confirmationRetentionEnd ⟨2030, 1, 1⟩ == ⟨2033, 1, 1⟩
#guard breedingHealthOk .cat 9 0 true == false
#guard breedingHealthOk .cat 10 0 true == true
#guard breedingHealthOk .dog 24 1 true == false
#guard breedingHealthOk .dog 24 2 true == true
#guard breedingHealthOk .dog 24 2 false == false
#guard matingAllowed true == false
#guard matingAllowed false == true
#guard dispositionAllowed .kept == true
#guard dispositionAllowed .rehomed == true
#guard dispositionAllowed .killed == false
#guard dispositionAllowed .abandoned == false
#guard tetheringAllowed 1 false false false == true
#guard tetheringAllowed 2 false false false == false
#guard tetheringAllowed 4 false true false == true
#guard tetheringAllowed 4 false false true == true
#guard movementRestrictionAllowed .identification == true
#guard movementRestrictionAllowed .medicalTreatment == true
#guard socialisationOk 2 false == true
#guard socialisationOk 3 false == false
#guard socialisationOk 3 true == true
#guard aggressiveAnimalsSeparationOk true false == false
#guard aggressiveAnimalsSeparationOk true true == true
#guard aggressiveAnimalsSeparationOk false false == true
#guard enrichmentsOk false == false
#guard catEnrichmentOk true false true == false
#guard catEnrichmentOk true true true == true
#guard documentedSocialisationStrategyOk false == false

/-! ## Mutilations, neutering and shows -/

#guard mutilationAllowed false true true true == false
#guard mutilationAllowed true true false true == false
#guard mutilationAllowed true true true false == false
#guard mutilationAllowed true true true true == true
#guard art18RetentionEnd ⟨2030, 3, 1⟩ == ⟨2033, 3, 1⟩
#guard tnrEarTippingAllowed true true true == true
#guard tnrEarTippingAllowed false true true == false
#guard tnrEarTippingAllowed true false true == false
#guard neuteringAllowed true false true true false false == false
#guard neuteringAllowed true true true false false false == true
#guard neuteringAllowed true true false true true true == true
#guard neuteringAllowed true true false false true true == false
#guard neuteringAllowed true true false true false true == false
#guard HandlingPractice.prongCollar.allowedWith false false false false false false == false
#guard HandlingPractice.chokeCollar.allowedWith false false false false false false == false
#guard HandlingPractice.chokeCollar.allowedWith false false false false true false == true
#guard HandlingPractice.violence.allowedWith true true true true true false == false
#guard HandlingPractice.tying.allowedWith false false true true true false == false
#guard HandlingPractice.tying.allowedWith true false true true true false == true
#guard HandlingPractice.muzzle.allowedWith false true true false true false == false
#guard HandlingPractice.liftingByExtremities.allowedWith false false false false true false == false
#guard HandlingPractice.prongCollar.allowedWith false false false false false true == true
#guard showEligible true false == false
#guard showEligible false true == false
#guard showEligible false false == true

/-! ## Identification, advertising, databases and retention -/

#guard bornIdentificationDeadline ⟨2030, 1, 1⟩ == ⟨2030, 4, 1⟩
#guard bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 2⟩ == true
#guard bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ ⟨2030, 4, 3⟩ == false
#guard bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 1⟩ == false
#guard arrivalIdentificationDeadline ⟨2030, 3, 1⟩ == ⟨2030, 3, 31⟩
#guard arrivalIdentifiedInTime ⟨2030, 3, 1⟩ ⟨2030, 3, 31⟩ ⟨2030, 4, 1⟩ == true
#guard arrivalIdentifiedInTime ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 2⟩ == false
#guard petOwnershipIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 5, 1⟩ == true
#guard petOwnershipIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ ⟨2030, 5, 1⟩ == false
#guard legacyMicrochipCompliant true false == false
#guard legacyMicrochipCompliant true true == true
#guard legacyMicrochipCompliant false true == false
#guard registrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 9⟩ == true
#guard registrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 10⟩ == false
#guard ownershipChangeInTime ⟨2030, 1, 1⟩ ⟨2030, 1, 15⟩ == true
#guard ownershipChangeInTime ⟨2030, 1, 1⟩ ⟨2030, 1, 16⟩ == false
#guard unreadableTransponderResolved true true == true
#guard unreadableTransponderResolved true false == false
#guard (Transponder.mk true true true true).compliant == true
#guard (Transponder.mk true true false true).compliant == false
#guard (OnlineAdvertisement.mk true false true true true true true true true true true true).compliant
  == false
#guard (OnlineAdvertisement.mk false true true false true true true true true true true true).compliant
  == true
#guard (OnlineAdvertisement.mk true true true false true true true true true true true true).compliant
  == false
#guard (OnlineAdvertisement.mk true true true true true true true true true true false true).compliant
  == false
#guard (OnlineAdvertisement.mk true true true true true true true true true true true false).compliant
  == false
#guard (OnlineAdvertisement.mk true true true true true true true false true false true true).compliant
  == false
#guard (OnlineAdvertisement.mk true true true true true true true true true true true true).compliant
  == true
#guard (OnlinePlatform.mk true true true).compliant == false
#guard (OnlinePlatform.mk true true false).compliant == true
#guard platformResponsibleForAccuracy == false
#guard verificationSystemFree == true
#guard (TrainingProvision.mk true false true).compliant == false
#guard (TrainingProvision.mk true true true).compliant == true
#guard (NationalDatabase.mk false true true true true).compliant == false
#guard (NationalDatabase.mk true true true true true).compliant == true
#guard reportSubmittedInTime 0 ⟨2032, 8, 31⟩ == true
#guard reportSubmittedInTime 0 ⟨2032, 9, 1⟩ == false
#guard reportSubmittedInTime 1 ⟨2035, 9, 1⟩ == false
#guard dataUseAllowed .officialControls == true
#guard dataUseAllowed .commissionReporting == true
#guard dataUseAllowed .other == false
#guard divulgingPersonalDataAllowed == false
#guard art25EstablishmentRetentionEnd ⟨2034, 8, 31⟩ == ⟨2044, 8, 31⟩
#guard art25TokenRetentionEnd ⟨2031, 1, 1⟩ == ⟨2032, 7, 1⟩
#guard databaseRetentionEnd ⟨2020, 1, 1⟩ ⟨2043, 1, 1⟩ == ⟨2048, 1, 1⟩
#guard databaseRetentionEnd ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ == ⟨2045, 1, 1⟩
#guard art25PreNotificationRetentionEnd ⟨2036, 7, 1⟩ == ⟨2041, 7, 1⟩

/-! ## Entry into the Union, annexes, delegation and final provisions -/

#guard (ImportedAnimal.mk false true false false true true true).entryAllowed == false
#guard (ImportedAnimal.mk true false false false true true true).entryAllowed == false
#guard (ImportedAnimal.mk true true false false false true true).entryAllowed == false
#guard (ImportedAnimal.mk true true false false true false true).entryAllowed == false
#guard (ImportedAnimal.mk true true false false true true true).entryAllowed == true
#guard preNotificationRequired false false == true
#guard preNotificationRequired true false == false
#guard preNotificationRequired false true == false
#guard preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 14⟩ == true
#guard preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 13⟩ == false
#guard importRegistrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 14⟩ == true
#guard importRegistrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 15⟩ == false
#guard sixthMonthExpiry ⟨2030, 1, 1⟩ == ⟨2030, 7, 1⟩
#guard longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 7, 8⟩ true == true
#guard longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 7, 9⟩ true == false
#guard longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 12, 31⟩ false == true
#guard annexTopics.length == 13
#guard (AnnexAmendment.mk true false true).allowed == false
#guard (AnnexAmendment.mk true true false).allowed == false
#guard (AnnexAmendment.mk true true true).allowed == true
#guard committeeContext.noOpinionBars == true
#guard committeeContext.subject.sensitive == true
#guard (NationalRule.mk true true false).allowed == false
#guard (NationalRule.mk true false true).allowed == false
#guard (NationalRule.mk true false false).allowed == true
#guard (NationalRule.mk false true true).allowed == true
#guard crossBorderProhibitionAllowed true == false
#guard crossBorderProhibitionAllowed false == true
#guard stricterRulesNotifiedInTime ⟨2028, 8, 31⟩ == true
#guard stricterRulesNotifiedInTime ⟨2028, 9, 1⟩ == false
#guard (EvaluationReport.mk true true).complete == true
#guard (EvaluationReport.mk true false).complete == false
#guard (PenaltyRules.mk true true false true true).compliant == false
#guard (PenaltyRules.mk true true true false true).compliant == false
#guard (PenaltyRules.mk true true true true true).compliant == true
#guard art33ApplicationDates.length == 9
#guard generalApplication ∈ art33ApplicationDates
#guard art26_4Application ∈ art33ApplicationDates

/-! ## `by decide` cases -/

example : inForce = ⟨2026, 8, 30⟩ := by decide
example : art24ReportDue 0 = ⟨2032, 8, 31⟩ := by decide
example : inForce.toDays < generalApplication.toDays := by decide
example : generalApplication.toDays < art16Application.toDays := by decide
example : art8_2Application.toDays < art21_3_23_1Application.toDays := by decide
example : art26_4Application.toDays < art31EvaluationDeadline.toDays := by decide
example : activityInScope .scientific false false false = false := by decide
example : approvalRequired ⟨.breeding, 5, 6, 5⟩ = true := by decide
example : approvalRequired ⟨.breeding, 5, 5, 5⟩ = false := by decide
example : fosterPlacementAllowed 6 2 = false := by decide
example : pairingAllowed .parentOffspring false = false := by decide
example : Weaning.ok ⟨7, 6⟩ = true := by decide
example : dogOutdoorOk 9 59 false = false := by decide
example : dogOutdoorOk 9 60 false = true := by decide
example : requiredDogAreaTenths 75 4 = 280 := by decide
example : requiredCatAreaTenths 3 = 70 := by decide
example : queenAgeOk 10 = true := by decide
example : queenAgeOk 9 = false := by decide
example : littersInTwoYearsOk 3 = true := by decide
example : littersInTwoYearsOk 4 = false := by decide
example : recuperationOk 3 12 = true := by decide
example : caesareanOk 2 = false := by decide
example : preBreedingExamRequired .dog 8 = true := by decide
example : tetheringAllowed 2 false false false = false := by decide
example : mutilationAllowed true true true true = true := by decide
example : neuteringAllowed true true false true true true = true := by decide
example : showEligible false true = false := by decide
example : bornIdentificationDeadline ⟨2030, 1, 1⟩ = ⟨2030, 4, 1⟩ := by decide
example : registrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 9⟩ = true := by decide
example : ownershipChangeInTime ⟨2030, 1, 1⟩ ⟨2030, 1, 16⟩ = false := by decide
example : (OnlineAdvertisement.mk true true true true true true true true true true true true).compliant
    = true := by decide
example : preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 14⟩ = true := by decide
example : preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 13⟩ = false := by decide
example : ImportedAnimal.entryAllowed (ImportedAnimal.mk true true false false true true true) = true := by
  decide
example : databaseRetentionEnd ⟨2020, 1, 1⟩ ⟨2043, 1, 1⟩ = ⟨2048, 1, 1⟩ := by decide
example : art25TokenMonths < art25EstablishmentMonths := by decide
example : annexTopics.length = 13 := by decide
example : (PenaltyRules.mk true true true true true).compliant = true := by decide
