import EuLawLean.Food.OfficialControls

/-!
# Tests for the Official Controls Regulation (EU) 2017/625

Realistic cases for Arts. 1, 2, 3, 9, 35, 47 to 49, 54 to 56, 66, 72, 79 to 84, 139 and 167
and Annex IV.
-/

namespace EuLaw.Food.OfficialControlsTests

open EuLaw.Time EuLaw.Food.OfficialControls

-- Art. 1(2), (4): scope.
#guard inScope { rules := .area .food }
#guard inScope { rules := .area .qualitySchemes, flow := .export }
#guard !inScope { rules := .area .plantProtectionProducts, pesticideApplicationEquipment := true }
#guard inScope { rules := .area .plantProtectionProducts }
-- A wine marketing standards check: only when an Art. 89 check finds possible fraud.
#guard !inScope { rules := .excluded .cmo }
#guard inScope { rules := .excluded .cmo, cmoFraudCheck := true }
-- Regulation 2019/6: only the antimicrobials rule of its Art. 118(1).
#guard !inScope { rules := .excluded .veterinaryMedicines }
#guard inScope { rules := .excluded .veterinaryMedicines, vmpArticle118 := true }
#guard !inScope { rules := .excluded .scientificAnimals }
#guard !inScope { rules := .other }
-- Purely national rules not applying Union legislation.
#guard !inScope { rules := .area .food, appliesUnionLegislation := false }

-- Art. 1(5): Art. 35 (second expert opinion) is not listed; Art. 37 (official laboratories) is.
#guard !appliesToOtherActivities 35 && appliesToOtherActivities 37
#guard appliesToOtherActivities 100 && !appliesToOtherActivities 110

-- Art. 2: issuing an export certificate is an other official activity.
#guard !Activity.certification.isOfficialControl && Activity.verifyOperatorCompliance.isOfficialControl

-- Art. 3(12) with Regulation 178/2002: a yoghurt is food, a compound feed is not.
def yoghurt : GeneralFoodLaw.Substance := { intendedForIngestion := true, reasonablyExpected := true }
def compoundFeed : GeneralFoodLaw.Substance :=
  { intendedForIngestion := false, reasonablyExpected := false, exclusion := some .feed }
#guard isFood yoghurt && !isFood compoundFeed

-- Art. 9(1): risk scores.
def butcher : RiskFactors := ⟨3, 1, 2, 1, 0⟩
def repeatOffender : RiskFactors := { butcher with pastRecord := 8, nonComplianceInfo := 4 }
#guard butcher.score == 7 && repeatOffender.score == 17

-- Art. 9(4): prior notice.
#guard noticeLawful {} .unannounced
#guard !noticeLawful {} .prior
#guard noticeLawful { operatorRequest := true } .prior
#guard noticeLawful { necessaryAndJustified := true } .prior

-- Art. 9(7) and C-626/24.
#guard !arrivalReportingLawful pragon
#guard arrivalReportingLawful { strictlyNecessary := true, exceptionalCircumstances := true }
#guard !arrivalReportingLawful { strictlyNecessary := true, exceptionalCircumstances := false }

-- Art. 35(2): a perishable fish sample where a sufficient quantity is impossible.
#guard sampleDuty { sufficientPossible := false } == .informOperator
#guard sampleDuty { operatorRequest := true } == .takeSufficient
#guard sampleDuty {} == .noDuty
#guard sampleDuty { operatorRequest := true, feasible := false } == .noDuty
-- Quarantine pest on plants: no quantity duty, but the right remains.
#guard sampleDuty { operatorRequest := true, quarantinePest := true } == .noDuty
#guard secondOpinionRight { quarantinePest := true }
#guard secondOpinionPayer == .operator
-- Art. 35(3): only where the Member State has opted in and there is a dispute.
#guard disputeReviewAvailable true true && !disputeReviewAvailable false true

-- Art. 47 and 48: consignments.
#guard subjectToBCP { category := .animalProducts }
#guard !subjectToBCP { category := .animalProducts, exemption := some .personalLuggage }
#guard subjectToBCP { category := .animals, nonCommercial := true }
#guard !subjectToBCP { category := .increasedControls, nonCommercial := true }

-- Art. 54: checks and frequency.
#guard checksFor false false == ⟨true, false, false⟩
#guard frequencyRateLawful 100 && !frequencyRateLawful 0 && !frequencyRateLawful 10001
#guard art54ApplicationDate true == ⟨2022, 12, 14⟩

-- Art. 49(2) and Art. 55.
#guard !mayPerformPhysical .meat .trainedStaff
#guard mayPerformPhysical .germinalProducts .trainedStaff
#guard mayPerformPhysical .plants .plantHealthOfficer && !mayPerformPhysical .plants .officialVeterinarian
#guard mayDecide true .fisheryProducts .trainedStaff
#guard !mayDecide false .fisheryProducts .trainedStaff
#guard !mayDecide true .meat .trainedStaff
#guard welfareControlSystematic .terrestrialAnimals && !welfareControlSystematic .meat

-- Art. 56: a container of frozen shrimps pre-notified at minute 100, arriving at minute 1440.
def shrimps : CHED :=
  { submittedAt := some 100, arrival := 1440, documentaryDone := true, identityRequired := true,
    identityDone := true, physicalRequired := true, physicalDone := true }
#guard shrimps.preNotified
#guard !shrimps.mayFinalise
def shrimpsDone : CHED := { shrimps with physicalResults := true, decisionRecorded := true }
#guard shrimpsDone.mayFinalise
def lateNotice : CHED := { shrimps with submittedAt := some 1500 }
#guard !lateNotice.preNotified
#guard mustDetain true lateNotice.preNotified true

-- Art. 66: hearing, partial action, notification.
#guard hearingRequired false && !hearingRequired true
#guard !partialActionAllowed true true false
#guard notificationAddressees true == [] && (notificationAddressees false).length == 5

-- Art. 72: re-dispatch of beef to a third country other than the origin.
def beefRedispatch : Redispatch :=
  { destinationAgreed := true, thirdCountryInformed := true, destinationIsOrigin := false,
    destinationAccepts := false }
#guard !redispatchAllowed beefRedispatch
#guard redispatchAllowed { beefRedispatch with destinationAccepts := true }
#guard redispatchAllowed { beefRedispatch with destinationIsOrigin := true }
#guard !redispatchAllowed { beefRedispatch with destinationIsOrigin := true, animals := true, welfareCompliant := false }

-- Annex IV, Chapter I, standard scale (thousandths of a euro).
#guard standardScale 3000 == 55000
#guard standardScale 6000 == 55000
#guard standardScale 20000 == 181000
#guard standardScale 46000 == 415000
#guard standardScale 46001 == 420000
#guard entryFee .meat 20000 == 181000
#guard entryFee .otherAnimals 20000 == 55000
#guard entryFee (.fishery true) 800000 == 1200000
#guard entryFee (.fishery false) 800000 == 420000
#guard transitFee 6 == 150000
#guard liveAnimalClass .bovine == some .listedAnimals
#guard liveAnimalClass .dog == some .otherAnimals
#guard liveAnimalClass .cervine == none

-- Annex IV, Chapter I, point VIII: plants.
#guard PlantCategory.cutFlowers.scale.fee 45000 == 21000
#guard PlantCategory.cutFlowers.scale.fee 20500 == 17640
#guard PlantCategory.cuttings.scale.fee 300000 == 140000
#guard PlantCategory.grain.scale.fee 60000000 == 700000
#guard PlantCategory.potatoes.scale.fee 60000 == 157500
#guard PlantCategory.seeds.scale.fee 50 == 7500
#guard PlantCategory.other.scale.fee 999999 == 17500
#guard plantDocumentaryFee + plantIdentityFee true == 21000

-- Annex IV, Chapter II.
#guard slaughterFee (pigClass 95) 1000 == 1000000
#guard slaughterFee .gallusGuineaFowl 50000 == 250000
#guard smallRuminantClass 10 == .smallRuminantUnder12
#guard CuttingClass.ratites.perTonne == 3000
#guard GameClass.boar.perAnimal == 1500
#guard fisheryMonthlyFee .firstPlacing 120 == 85000
#guard fisheryMonthlyFee .fishMarket 30 == 15000

-- Arts. 79 to 84: fees.
#guard feeRegime .food .borderCore == .mandatoryCostOrAnnex
#guard feeRegime .feed .feedApproval == .mandatoryCost
#guard feeRegime .qualitySchemes .followUp == .optional
#guard feeRegime .animalWelfare .other == .optional
#guard chargedFee .annexIVChapterII .annexIV 0 5000 1000 == 4000
#guard chargedFee .borderCore .annexIV 0 55000 10000 == 55000
#guard collectible 300 500 == 0 && collectible 800 500 == 800
#guard eligibleCosts [(.salaries, 100000), (.training true, 5000), (.training false, 2000)] == 102000
#guard !chargeable true false && chargeable true true && chargeable false false
#guard refundAllowed true && !refundAllowed false
#guard proofOfPaymentDue true false && !proofOfPaymentDue true true
#guard withinCostCap .flatRate 900 1000 && !withinCostCap .actualCost 1100 1000

-- Arts. 138 and 139.
#guard !(MeasureNotice.complete ⟨true, true, false⟩)
#guard !penaltyFloorMet true 50000 (.turnoverShare 10000000 100)
#guard penaltyFloorMet true 120000 (.turnoverShare 10000000 100)
#guard penaltyFloorMet false 0 (.economicAdvantage 500)

-- Art. 167.
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == ⟨2017, 4, 27⟩
#guard applicationDate .general == ⟨2019, 12, 14⟩
#guard applicationDate .referenceLaboratories == ⟨2018, 4, 29⟩

end EuLaw.Food.OfficialControlsTests
