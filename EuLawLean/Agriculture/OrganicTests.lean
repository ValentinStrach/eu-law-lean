import EuLawLean.Agriculture.Organic

/-!
# Tests: organic production Regulation (EU) 2018/848

Concrete cases checked at build time. Weights in grams, amounts in cents, areas in square
metres.
-/

namespace EuLaw.Agriculture.Organic.Tests

open EuLaw.Time
open EuLaw.Agriculture.Organic

/-! ## Dates (Arts. 48 and 61) -/

-- Art. 61: published 14 June 2018, in force 17 June 2018, applicable 1 January 2022.
#guard entryIntoForce == ⟨2018, 6, 17⟩
#guard decide (entryIntoForce < application)
#guard decide (application < equivalenceExpiry)

/-! ## Scope (Art. 2) -/

def honey : ScopeCase := ⟨.liveOrUnprocessed, true, false⟩
def woolCase : ScopeCase := ⟨.annexI, false, false⟩
def canteenMeal : ScopeCase := ⟨.processedFood, true, true⟩
def cosmetics : ScopeCase := ⟨.other, false, false⟩

#guard inScope honey
#guard inScope woolCase
#guard !inScope canteenMeal                         -- Art. 2(3)
#guard !inScope cosmetics
#guard annexIList.contains .beeswax

/-! ## Split production (Art. 9(7) to (9)) -/

def dairyAndPigs : SplitHolding :=
  { sector := .livestock, clearSeparation := true, sameSpecies := false,
    easilyDifferentiated := false, researchNurseryBreeding := false,
    perennialThreeYears := false, conversionPlan := false, planMonths := 0 }
def twoDairyHerds : SplitHolding := { dairyAndPigs with sameSpecies := true }
def breedingStation : SplitHolding := { twoDairyHerds with researchNurseryBreeding := true }
def appleOrchard : SplitHolding :=
  { sector := .plants, clearSeparation := true, sameSpecies := true,
    easilyDifferentiated := false, researchNurseryBreeding := false,
    perennialThreeYears := true, conversionPlan := true, planMonths := 48 }
def slowOrchard : SplitHolding := { appleOrchard with planMonths := 72 }
def troutFarm : SplitHolding := { dairyAndPigs with sector := .algaeAquaculture, sameSpecies := true }

#guard splitAllowed dairyAndPigs
#guard !splitAllowed twoDairyHerds                  -- Art. 9(7)(a)
#guard splitAllowed breedingStation                 -- Art. 9(9)
#guard splitAllowed appleOrchard                    -- Art. 9(8), four years
#guard !splitAllowed slowOrchard                    -- beyond five years
#guard splitAllowed troutFarm                       -- Art. 9(7), second subparagraph
#guard harvestNoticeOk 100 148                      -- Art. 9(8)(a): 48 hours
#guard !harvestNoticeOk 100 147

/-! ## Conversion (Art. 10 and Annex II) -/

def notified : Date := ⟨2024, 3, 15⟩

-- Annual crops: sowing on or after 15 March 2026.
#guard !plantOrganic .annual notified ⟨2026, 3, 14⟩
#guard plantOrganic .annual notified ⟨2026, 3, 15⟩
-- Grassland: two years before use as organic feed, not three.
#guard plantOrganic .grasslandOrPerennialForage notified ⟨2026, 4, 1⟩
-- Perennial crops other than forage: first harvest on or after 15 March 2027.
#guard !plantOrganic .perennialOther notified ⟨2026, 9, 1⟩
#guard plantOrganic .perennialOther notified ⟨2027, 3, 15⟩
-- Point 1.7.5(b): one year for pasturage of non-herbivores.
#guard plantOrganic .nonHerbivorePasture notified ⟨2025, 3, 15⟩

-- Art. 10(4): in-conversion wheat flour from a harvest 12 months after notification.
#guard inConversionLabelAllowed .singleCropPlantFoodOrFeed notified ⟨2025, 7, 20⟩
#guard !inConversionLabelAllowed .singleCropPlantFoodOrFeed notified ⟨2025, 3, 1⟩
#guard !inConversionLabelAllowed .multiCropPlantProduct notified ⟨2026, 7, 20⟩
#guard retroactiveRecognition false 3
#guard !retroactiveRecognition false 2
#guard retroactiveRecognition true 0

-- Annex II, Part II, point 1.2.2.
def calf : Animal := ⟨.bovineEquineMeat, ⟨2024, 1, 1⟩, false⟩
def oldSteer : Animal := ⟨.bovineEquineMeat, ⟨2020, 1, 1⟩, false⟩
def broiler : Animal := ⟨.poultryMeat, ⟨2024, 3, 14⟩, true⟩
def olderBroiler : Animal := { broiler with broughtInYoung := false }
def hive : Animal := ⟨.bees, ⟨2023, 5, 1⟩, false⟩

-- Calf born 1 January 2024, conversion from 15 March 2024, slaughter 1 April 2025.
#guard livestockOrganic calf notified ⟨2025, 4, 1⟩
-- Steer born 2020: 12 months elapsed but less than three quarters of its lifetime.
#guard !livestockOrganic oldSteer notified ⟨2025, 4, 1⟩
-- Same steer on simultaneous conversion with grassland: organic after two years.
#guard animalOrganicSimultaneous oldSteer .grasslandOrPerennialForage notified ⟨2026, 3, 15⟩
-- Broilers: 10 weeks (70 days).
#guard livestockOrganic broiler notified ⟨2024, 5, 24⟩
#guard !livestockOrganic broiler notified ⟨2024, 5, 23⟩
#guard !livestockOrganic olderBroiler notified ⟨2024, 12, 1⟩
#guard livestockOrganic hive notified ⟨2025, 3, 15⟩
#guard !livestockOrganic hive notified ⟨2025, 3, 14⟩

-- Annex II, Part III.
#guard aquaMonths .notDrainable == 24
#guard aquaMonths .openWater == 3
#guard algaeCultivationMonths 4 == 6
#guard algaeCultivationMonths 9 == 9

/-! ## Arts. 28 and 29 -/

#guard operatorMayMarket ⟨false, false, false⟩
#guard !operatorMayMarket ⟨true, false, false⟩     -- Art. 28(2)(c)
#guard operatorMayMarket ⟨true, false, true⟩
#guard operatorMustInform ⟨true, true, false⟩       -- Art. 28(2)(d)
#guard !operatorMustInform ⟨true, false, true⟩
#guard investigationTriggered false true false
#guard !authorityPermits false true .pending        -- Art. 29(1)(b)
#guard authorityPermits false true (.concluded false false false)
#guard !authorityPermits false true (.concluded false true false)
#guard !authorityPermits true true (.concluded false false false)  -- Art. 29(5)
#guard authorityPermits true false (.concluded false false false)

/-! ## Art. 30 -/

def jam95 : ProcessedFood :=
  { agriculturalWeight := 2000, organicWeight := 1900, compliesPartIV := true,
    compliesPartIVCore := true, flavouringsOk := true, organicIngredientsComply := true,
    mainIngredientHuntingFishing := false, termRelatesToOtherOrganic := false,
    otherAgriculturalOrganic := false, gmoLabelling := false }
def jam94 : ProcessedFood := { jam95 with organicWeight := 1899 }
def gmoJam : ProcessedFood := { jam95 with gmoLabelling := true }
def artificialFlavour : ProcessedFood := { jam95 with flavouringsOk := false }

#guard meets95 jam95                                -- exactly 95 %
#guard placement jam95 == .salesDescription
#guard placement jam94 == .ingredientsListOnly      -- Art. 30(5)(b)
#guard percentageRequired jam94
#guard !percentageRequired jam95
#guard placement gmoJam == .none                    -- Art. 30(4)
#guard placement artificialFlavour == .none         -- Art. 30(5)(a)(iii), 95 % met
#guard placement wildSalmonPie == .salesDescription -- Art. 30(5)(c)
#guard percentageRequired wildSalmonPie

-- Art. 30(6): processed feed.
#guard feedTermAllowed ⟨true, true, 1000, 950⟩
#guard !feedTermAllowed ⟨true, true, 1000, 949⟩
#guard !feedTermAllowed ⟨true, false, 1000, 990⟩

/-! ## Arts. 32 and 33 -/

def prepackedOrganic : LabelCase :=
  { kind := .organic, compliesRegulation := true, food := true, prepacked := true,
    importedFromThirdCountry := false, massCatering := false }
def importedOrganic : LabelCase := { prepackedOrganic with importedFromThirdCountry := true }
def inConvFlour : LabelCase := { prepackedOrganic with kind := .inConversion }

#guard euLogoMandatory prepackedOrganic
#guard euLogoAllowed importedOrganic && !euLogoMandatory importedOrganic  -- Art. 33(3)
#guard !euLogoAllowed inConvFlour
#guard !euLogoAllowed { prepackedOrganic with massCatering := true }      -- Art. 2(3)

-- Art. 32(2): 1 kg of raw materials.
#guard originPermitted 960 40 .eu                   -- 4 % non-EU disregarded
#guard originPermitted 950 50 .eu                   -- exactly 5 %
#guard !originPermitted 940 60 .eu
#guard originPermitted 940 60 .euNonEu
#guard originPermitted 0 1000 .nonEu
#guard !originPermitted 1000 0 .euNonEu

/-! ## Arts. 34 and 35 -/

def marketStall : Seller :=
  { prepacked := false, feed := false, directToFinalConsumer := true, otherActivities := false,
    salesKg := 4000, turnoverCents := 2500000, certCostCents := 30000 }
def bigStall : Seller := { marketStall with salesKg := 9000 }
def costlyStall : Seller := { bigStall with certCostCents := 60000 }
def shop : Seller := { marketStall with prepacked := true, salesKg := 100000 }

#guard art35_8Exemptable euLimits marketStall        -- 4 000 kg
#guard !art35_8Exemptable euLimits bigStall          -- 9 000 kg, EUR 25 000, 1.2 %
#guard art35_8Exemptable euLimits costlyStall        -- cost 2.4 % of turnover
#guard art34_2Exempt shop
#guard !mayPlaceAsOrganic false false euLimits marketStall
#guard mayPlaceAsOrganic false true euLimits marketStall
#guard (⟨3000, 1000000, 300⟩ : ExemptionLimits).stricter
#guard !art35_8Exemptable ⟨3000, 1000000, 300⟩ marketStall
#guard singleBodyOk [("FR", .feed, "FR-BIO-01"), ("FR", .wine, "FR-BIO-10")]
#guard !singleBodyOk [("FR", .feed, "FR-BIO-01"), ("FR", .feed, "FR-BIO-10")]
#guard !individualCertificateAllowed true true

/-! ## Art. 36 -/

def smallFarmer : Member :=
  { farmerOrAquaculture := true, certCostCents := 60000, turnoverCents := 2000000,
    standardOutputCents := 1800000, holdingArea := 80000, holdingType := .general }
def largeFarmer : Member := { smallFarmer with certCostCents := 20000 }
def greenhouseGrower : Member :=
  { largeFarmer with holdingArea := 4000, holdingType := .greenhouse }
def bigGrassland : Member :=
  { largeFarmer with holdingArea := 140000, holdingType := .permanentGrassland }

#guard memberEligible smallFarmer                    -- 3 % cost, EUR 20 000 turnover
#guard !memberEligible largeFarmer                   -- 8 ha, cost 1 %
#guard memberEligible greenhouseGrower               -- 0.4 ha greenhouse
#guard memberEligible bigGrassland                   -- 14 ha permanent grassland

def coop : Group :=
  { members := [smallFarmer, greenhouseGrower], establishedWithLegalPersonality := true,
    proximity := true, jointMarketing := true, ics := true, managerAndInspector := true,
    positionsCombined := false }

#guard groupValid coop
#guard !groupValid { coop with members := [smallFarmer, largeFarmer] }
#guard withdrawGroupCertificate [.noAnnualInspection] true
#guard !withdrawGroupCertificate [] true

/-! ## Arts. 45 to 48 -/

def usImport : ImportCase := { herbariaCase with compliesChaptersIIToIV := true }
def lateImport : ImportCase := { usImport with date := ⟨2027, 1, 1⟩ }
def compliantImport : ImportCase :=
  { lateImport with route := .compliance, recognisedCertificates := true }

#guard importableAsOrganic usImport && importEuLogoAllowed usImport
#guard !importableAsOrganic lateImport              -- Art. 48(1): expired
#guard importEuLogoAllowed compliantImport
#guard !thirdCountryLogoAllowed compliantImport
#guard !importEuLogoAllowed herbariaCase            -- C-240/23
#guard rotationOk 3 && !rotationOk 4
#guard periodWithdrawalGround 31 0 && periodWithdrawalGround 0 48 && !periodWithdrawalGround 30 47

end EuLaw.Agriculture.Organic.Tests
