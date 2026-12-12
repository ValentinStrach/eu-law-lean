import EuLawLean.Agriculture.CAPTransition

/-!
# Tests for the CAP transitional Regulation (EU) 2020/2220

Realistic cases for the extension of the programmes (Arts. 1 and 2), payment entitlements
(Art. 5), the natural disaster support (Arts. 6a to 6e), the EURI resources and Annexes I and Ia
(Art. 7), Regulation 1306/2013 (Art. 8), direct payments and Annex III (Art. 9), the CMO rules for
olive oil, fruit and vegetables, apiculture, hops and wine (Art. 10, Annex IV) and Art. 11.
Amounts in cents, shares in basis points.
-/

namespace EuLaw.Agriculture.CAPTransition.Tests

open EuLaw.Time
open EuLaw.Agriculture.CAPTransition
open EuLaw.Agriculture.RuralDevelopment (eur pct)

/-! ## Art. 11 -/

#guard inForce == ⟨2020, 12, 29⟩
#guard applicationOf .euri == ⟨2021, 1, 1⟩
-- The EURI provisions enter into force with the EURI Regulation; the date is a hypothetical input.
#guard entryIntoForceOf ⟨2020, 12, 23⟩ .euri == ⟨2020, 12, 23⟩
#guard entryIntoForceOf ⟨2020, 12, 23⟩ .other == inForce

/-! ## Arts. 1 and 2 -/

#guard inProgrammePeriod ⟨2022, 12, 31⟩ == true
#guard inProgrammePeriod ⟨2023, 1, 1⟩ == false
-- A programme planning 40 % for environment, cut to 30 % after moving 10 points to disaster aid.
def cutTen : RingFence := ⟨4000, 3000, 1000⟩
-- The same cut with only 6 points reallocated.
def cutTenLow : RingFence := ⟨4000, 3000, 600⟩
-- A programme at 50 % cut to 34 % with 16 points reallocated (beyond 15 points).
def cutSixteen : RingFence := ⟨5000, 3400, 1600⟩
#guard cutTen.lawful == true
#guard cutTenLow.lawful == false
#guard cutSixteen.lawful == false
#guard RingFence.lawful ⟨3500, 3600, 0⟩ == true
#guard eligibilityEnd == ⟨2025, 12, 31⟩
#guard targetYear true == 2025
-- Storm of March 2024, restoration under Art. 18(1)(b): completed works may be selected.
#guard completedOperationSelectable .art18_1b ⟨2024, 3, 15⟩ == true
#guard completedOperationSelectable .art18_1b ⟨2023, 11, 2⟩ == false
#guard completedOperationSelectable .other ⟨2024, 3, 15⟩ == false

/-! ## Arts. 3 to 6 -/

-- A 2014-2020 agri-environment commitment paid in 2021, identified in the IACS and paid in time.
def aecCarryOver : TransitionalExpenditure := ⟨true, true, true, true, true⟩
def aecLate : TransitionalExpenditure := ⟨true, true, true, true, false⟩
#guard aecCarryOver.eligible true == true
#guard aecLate.eligible true == false
#guard clldPreparationEligible true true == true
#guard eligibleUnderNewFramework ⟨2023, 3, 1⟩ true == true
#guard eligibleUnderNewFramework ⟨2022, 12, 31⟩ true == false
-- Entitlements allocated in 2016: legal and regular from 1 January 2021, 2020 value.
#guard definitive ⟨2016, 5, 15⟩ false false false false == some ⟨⟨2021, 1, 1⟩, 2020⟩
#guard definitive ⟨2016, 5, 15⟩ true true false false == some ⟨⟨2020, 1, 1⟩, 2019⟩
-- A factually incorrect application the farmer could have detected.
#guard definitive ⟨2016, 5, 15⟩ false false true false == none
#guard definitive ⟨2016, 5, 15⟩ false false true true == some ⟨⟨2021, 1, 1⟩, 2020⟩
#guard definitive ⟨2020, 3, 1⟩ false false false false == none

/-! ## Arts. 6a to 6e -/

-- A vineyard hit by hail in May 2024, 45 % of production lost, EUR 30 000 approved in March 2025.
def hailVineyard : DisasterClaim :=
  ⟨true, ⟨2024, 5, 20⟩, .naturalDisaster, 4500, .farmer, true, eur 30000, ⟨2025, 3, 10⟩, ⟨2025, 9, 1⟩⟩
-- The same with EUR 45 000; with 25 % loss; paid in January 2026.
def hailOverCap : DisasterClaim := { hailVineyard with amount := eur 45000 }
def hailSmallLoss : DisasterClaim := { hailVineyard with destroyedBps := 2500 }
def hailLatePayment : DisasterClaim := { hailVineyard with paid := ⟨2026, 1, 5⟩ }
-- Xylella containment measures destroying 60 % of an olive SME's supply.
def xylellaSME : DisasterClaim :=
  ⟨true, ⟨2024, 7, 1⟩, .plantHealthMeasures, 6000, .agriSME false, true, eur 42000, ⟨2025, 6, 30⟩, ⟨2025, 12, 31⟩⟩
-- A State forest managed by the State after a 2024 windstorm.
def stateForest : DisasterClaim := { hailVineyard with applicant := .forestHolder true }
#guard hailVineyard.lawful == true
#guard hailOverCap.lawful == false
#guard hailSmallLoss.lawful == false
#guard hailLatePayment.lawful == false
#guard xylellaSME.lawful == true
#guard stateForest.lawful == false
#guard (Applicant.agriSME true).eligible == false
-- A programme with EUR 900 million for 2021-2022: disaster support up to EUR 90 million.
#guard withinProgrammeCap (eur 90000000) (eur 900000000) == true
#guard withinProgrammeCap (eur 90000001) (eur 900000000) == false
#guard gravelyAffected false true true == true
#guard gravelyAffected false true false == false
#guard committeeFor .checksPenalties == .agriculturalFunds
#guard committeeFor .annualReports == .ruralDevelopment

/-! ## Art. 7 and Annexes I and Ia -/

#guard unionSupport .france 2021 == eur 1782336917
#guard unionSupport .malta 2022 == eur 19984497
#guard unionSupport .france 2023 == 0
#guard euriResources .italy 2022 == eur 641181947
#guard euriResources .estonia 2021 == eur 18636494
-- A EURI envelope of EUR 100 million: 40 % environment, 56 % economic, 4 % technical assistance.
def plan : EuriPlan := ⟨eur 100000000, eur 40000000, eur 56000000, eur 4000000, false, true, false⟩
def planLowEnv : EuriPlan := { plan with environment := eur 36000000 }
def planTA5 : EuriPlan := { plan with technicalAssistance := eur 5000000, economic := eur 55000000 }
#guard plan.lawful == true
#guard planLowEnv.lawful == false
#guard planTA5.lawful == false
#guard ({ planTA5 with smallAllocation := true } : EuriPlan).lawful == true
-- Hypothetical 2014-2020 totals: EUR 99 million (below EUR 1 800 million) and EUR 11 384 million.
#guard technicalAssistanceMax (eur 99000000) true == 5
#guard technicalAssistanceMax (eur 11384000000) true == 4
#guard technicalAssistanceMax (eur 99000000) false == 4
#guard annualReportDeadline 2023 == some ⟨2023, 6, 30⟩
#guard annualReportCovers 2016 == [2014, 2015]
#guard annualReportCovers 2026 == [2025]
#guard euriContributionRate == pct 100

/-! ## Art. 8 -/

#guard agriculturalReserve 2022 == some (eur 400000000)
#guard agriculturalReserve 2023 == none
#guard preFinancingAllowed true true == false
#guard lastAccountsDeadline == ⟨2026, 6, 30⟩
#guard decommitted (some ⟨2026, 6, 30⟩) == false
#guard decommitted (some ⟨2026, 7, 1⟩) == true
#guard decommitted none == true

/-! ## Art. 9 and Annex III -/

#guard notificationDeadline .art14_1 2022 == some ⟨2021, 8, 1⟩
#guard notificationDeadline .art14_2 2023 == some ⟨2021, 8, 1⟩
#guard notificationDeadline .art51 2022 == some ⟨2021, 2, 19⟩
#guard notificationDeadline .art53_1 2022 == none
#guard notificationDeadline .art25_11 2020 == some ⟨2021, 2, 19⟩
-- France moves 15 % of a EUR 7 285 001 thousand ceiling to rural development.
#guard toEafrdLawful 15 == true
#guard toEafrdLawful 16 == false
#guard directPaymentsLeft 15 (nationalCeiling .france 2021) == eur 6192250850
#guard toDirectMax .poland == 25
#guard toDirectMax .germany == 15
#guard toDirectLawful .poland 25 false == true
#guard toDirectLawful .germany 20 false == false
#guard ceilingIncreaseLawful (eur 3000) (eur 130000) (eur 30000) == true
#guard ceilingIncreaseLawful (eur 3001) (eur 130000) (eur 30000) == false
-- Unit value: EUR 400 million minus a EUR 20 million reserve over 1 900 000 entitlements = EUR 200.
#guard unitValue2020 (eur 400000000) (eur 20000000) 1900000 == eur 200
#guard convergenceStepLawful (eur 150) (eur 180) (eur 200) == true
#guard convergenceStepLawful (eur 150) (eur 210) (eur 200) == false
#guard convergenceStepLawful (eur 320) (eur 260) (eur 200) == true
#guard convergenceStepLawful (eur 320) (eur 190) (eur 200) == false
#guard sapsApplies true 2022 == true
#guard transitionalAidMax 2022 true == some 50
#guard transitionalAidMax 2022 false == none
#guard youngFarmerShareLawful (eur 20000) (eur 1000000) == true
#guard youngFarmerShareLawful (eur 20001) (eur 1000000) == false
-- Greek cotton with a hypothetical yield of 3.2 t/ha: EUR 733.98 per ha in 2021, EUR 749.37 in 2020.
#guard cottonPerHectare .greece 2021 3200 == 73398
#guard cottonPerHectare .greece 2020 3200 == 74937
#guard cottonPerHectare .italy 2021 3200 == 0
#guard cottonReference .greece 2023 == none
#guard euriShareLawful cutTen 5000 4000 == true
#guard nationalCeiling .germany 2022 == eur 4915695000
#guard netCeiling .greece 2021 == eur 2075700000
#guard nationalCeiling .croatia 2022 == eur 374770000

/-! ## Art. 10 and Annex IV -/

#guard oliveFinancing .italy 2021 == some (eur 34590000)
#guard oliveFinancing .greece 2020 == some (eur 11098000)
#guard oliveFinancing .spain 2021 == none
#guard opMaxYears ⟨2020, 12, 29⟩ == 5
#guard opMaxYears ⟨2021, 3, 1⟩ == 3
#guard opExtensionLawful ⟨2021, 3, 1⟩ ⟨2023, 12, 31⟩ true == false
#guard opExtensionLawful ⟨2021, 3, 1⟩ ⟨2022, 12, 31⟩ true == true
#guard apicultureEnd ⟨2019, 8, 1⟩ == some ⟨2022, 12, 31⟩
#guard hopsFinancing 2022 == some (eur 2188000)
-- A planting authorisation expiring on 15 June 2020.
#guard authorisationExpiry ⟨2020, 6, 15⟩ false == ⟨2021, 12, 31⟩
#guard authorisationExpiry ⟨2020, 6, 15⟩ true == ⟨2020, 6, 15⟩
#guard authorisationExpiry ⟨2022, 6, 15⟩ false == ⟨2022, 6, 15⟩
#guard unusedPenaltyApplies ⟨2020, 6, 15⟩ (some ⟨2021, 2, 20⟩) false == false
#guard unusedPenaltyApplies ⟨2020, 6, 15⟩ (some ⟨2021, 3, 1⟩) false == true
#guard unusedPenaltyApplies ⟨2020, 6, 15⟩ none true == false
#guard conversionDeadline true == ⟨2022, 12, 31⟩
#guard convertedExpiry true == ⟨2025, 12, 31⟩
def oliveRules : OliveRules := ⟨true, false, false, false, true⟩
#guard oliveRules.lawful == true
#guard ({ oliveRules with priceFixing := true } : OliveRules).lawful == false
#guard stateAidRulesApply true == false
#guard finlandAidContinues 2022 true == true
#guard finlandAidContinues 2023 true == false
#guard wineLimit .italy 2021 == some (eur 323883000)
#guard wineLimit .spain 2014 == some (eur 353081000)
#guard wineLimit .spain 2019 == some (eur 210332000)
#guard wineLimit .croatia 2018 == some (eur 10832000)
#guard wineLimit .luxembourg 2014 == some (eur 588000)
#guard wineLimit .luxembourg 2015 == none
#guard wineLimit .belgium 2021 == none

end EuLaw.Agriculture.CAPTransition.Tests
