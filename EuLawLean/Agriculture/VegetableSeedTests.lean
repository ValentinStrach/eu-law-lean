import EuLawLean.Agriculture.VegetableSeed

/-!
# Tests for the marketing of vegetable seed, Directive 2002/55/EC

Realistic cases for the Annex II standards, the Annex I isolation distances, the categories
(Art. 2(1)(c) to (e), Art. 22), the marketing decision procedure (Arts. 3, 20 to 23, 38),
variety acceptance and its duration (Arts. 4, 5, 7, 12, 15), packages and labels (Arts. 2(1)(g),
27, 28, 35, Annexes III and IV). Percentages in basis points.
-/

namespace EuLaw.Agriculture.VegetableSeed.Tests

open EuLaw.Time
open EuLaw.Agriculture.VegetableSeed

/-! ## Annex II -/

-- A tomato lot: 97.5 % purity, 0.2 % other species, 88 % germination.
def tomatoLot : Lot := ⟨.solanumLycopersicum, false, true, true, [], false, 9750, 20, 8800⟩
-- A carrot lot exactly at the minima: 95 % purity, 1 % other species, 65 % germination.
def carrotLot : Lot := ⟨.daucusCarota, false, true, true, [], false, 9500, 100, 6500⟩
-- A lettuce lot germinating at 74 % (minimum 75 %).
def lettuceLow : Lot := ⟨.lactucaSativa, false, true, true, [], false, 9800, 10, 7400⟩
-- Super-sweet sweet corn at 82 % germination; the same lot of an ordinary maize variety.
def superSweetCorn : Lot := ⟨.zeaMays, true, true, true, [], false, 9900, 0, 8200⟩
def ordinaryCorn : Lot := { superSweetCorn with superSweet := false }
-- Dwarf French beans with bean weevil found; tomato seed with ToBRFV; resistant pepper with ToBRFV.
def weevilBeans : Lot := ⟨.phaseolusVulgaris, false, true, true, [.acanthoscelidesObtectus], false, 9900, 0, 9000⟩
def tobrfvTomato : Lot := { tomatoLot with rnqpsFound := [.tomatoBrownRugose] }
def resistantPepper : Lot := ⟨.capsicumAnnuum, false, true, true, [.tomatoBrownRugose], true, 9800, 10, 7000⟩
-- Pea weevil found on onion seed is not an Annex II(3)(b) pest for onions.
def onionWithPeaWeevil : Lot := ⟨.alliumCepa, false, true, true, [.bruchusPisorum], false, 9700, 50, 7000⟩

#guard annexII tomatoLot
#guard annexII carrotLot
#guard !annexII lettuceLow
#guard annexII superSweetCorn
#guard !annexII ordinaryCorn
#guard !annexII weevilBeans
#guard !annexII tobrfvTomato
#guard annexII resistantPepper
#guard annexII onionWithPeaWeevil
-- Annex II(3)(a): sample rows.
#guard annexIIStandard .betaGardenBeet == ⟨9700, 50, 5000⟩
#guard annexIIStandard .cichoriumIntybusLeaf == ⟨9500, 150, 6500⟩
#guard annexIIStandard .cichoriumIntybusIndustrial == ⟨9700, 100, 8000⟩
#guard annexIIStandard .pisumSativum == ⟨9800, 10, 8000⟩
#guard minGermination .zeaMays true == 8000
#guard minGermination .lactucaSativa true == 7500

/-! ## Annex I -/

#guard isolationDistance .betaOtherSource false == 1000
#guard isolationDistance .brassicaSerious true == 1000
#guard isolationDistance .brassicaSerious false == 600
#guard isolationDistance .otherCrossing false == 100
-- A cauliflower crop 700 m from a serious Brassica source: fine for certified, not for basic seed.
def cauliflowerCrop : Crop := ⟨true, 1, 0, 0, true, [(.brassicaSerious, 700)], false, true⟩
#guard annexI .brassicaOleraceaCauliflower false cauliflowerCrop
#guard !annexI .brassicaOleraceaCauliflower true cauliflowerCrop
-- The same neighbour is irrelevant for a tomato crop (heading D applies).
#guard annexI .solanumLycopersicum true cauliflowerCrop
-- Sufficient protection disregards the distances.
#guard annexI .brassicaOleraceaCauliflower true { cauliflowerCrop with protectedCrop := true }
-- Certified seed: supervised inspection with 15 % official check inspection is not enough.
def supervisedCrop : Crop := ⟨true, 0, 1, 1500, true, [], false, true⟩
#guard !annexI .lactucaSativa false supervisedCrop
#guard annexI .lactucaSativa false { supervisedCrop with checkInspectedShare := 2000 }
#guard !annexI .lactucaSativa true { supervisedCrop with checkInspectedShare := 2000 }

/-! ## Categories (Art. 2(1)(c) to (e), Art. 22) -/

def tomatoFacts : SeedFacts := ⟨tomatoLot, cauliflowerCrop, true, false, true, true, true, true⟩
#guard certifiedOk .none tomatoFacts
#guard standardOk tomatoFacts
#guard !basicOk .none tomatoFacts
-- Basic seed below the germination minimum: allowed only under Art. 22(a) or (b).
def basicLowGerm : SeedFacts :=
  ⟨lettuceLow, supervisedCrop, true, true, false, false, true, false⟩
#guard !basicOk .none { basicLowGerm with crop := cauliflowerCrop }
#guard basicOk .art22a { basicLowGerm with crop := cauliflowerCrop }
#guard !certifiedOk .art22a { basicLowGerm with crop := cauliflowerCrop, fromBasicOrEarlier := true, mainlyForVegetables := true, postControl := true }
#guard derogationAvailable .art22a true == false
#guard derogationAvailable .none true

/-! ## Marketing decision (Arts. 3, 20 to 23, 38) -/

def sale : Supply := ⟨true, false, false, false, false⟩
def toTestingStation : Supply := ⟨true, true, false, false, false⟩
def exportSale : Supply := ⟨true, false, false, false, true⟩
def standardCarrot : MarketingCase :=
  ⟨sale, .daucusCarota, .verifiedStandard, true, false, false, false, false, false, false⟩

#guard verdict standardCarrot == .permitted .art20Standard
#guard verdict { standardCarrot with species := .cichoriumIntybusIndustrial } == .prohibited .certificationRequired
#guard verdict { standardCarrot with certificationRequiredMeasure := true } == .prohibited .certificationRequired
#guard verdict { standardCarrot with varietyAccepted := false } == .prohibited .varietyNotAccepted
#guard verdict { standardCarrot with varietyAccepted := false, art23bAuthorised := true } == .permitted .art23bPendingVariety
#guard verdict { standardCarrot with varietyAccepted := false, art38Authorised := true } == .permitted .art38SupplyDifficulties
#guard verdict { standardCarrot with supply := toTestingStation } == .outOfScope
#guard verdict { standardCarrot with supply := exportSale } == .outOfScope
#guard verdict { standardCarrot with status := .certifiedCertified, standardOnlyVariety := true } == .prohibited .standardOnlyVariety
#guard verdict { standardCarrot with status := .certifiedCertified } == .permitted .art20Certified
#guard verdict { standardCarrot with status := .preBasic, species := .cichoriumIntybusIndustrial } == .permitted .art21PreBasic
#guard verdict { standardCarrot with status := .asGrownForProcessing } == .prohibited .identityNotEnsured
#guard verdict { standardCarrot with status := .asGrownForProcessing, identityEnsured := true } == .permitted .art21Processing
#guard verdict { standardCarrot with status := .uncertified } == .prohibited .noCategory
#guard verdict { standardCarrot with status := .uncertified, art23aAuthorised := true } == .permitted .art23aScientific
#guard marketableCategories .cichoriumIntybusIndustrial false false == [.preBasic, .basic, .certified]
#guard marketableCategories .lactucaSativa true false == [.standard]
#guard marketableCategories .cichoriumIntybusIndustrial true false == []

/-! ## Variety acceptance and duration (Arts. 4, 5, 7, 12, 15) -/

#guard acceptable witnessApplication
-- Industrial chicory needs satisfactory value for cultivation and use.
#guard !acceptable { witnessApplication with industrialChicory := true }
#guard acceptable { witnessApplication with industrialChicory := true, vcuSatisfactory := true }
-- Not stable, but accepted as a conservation variety on unofficial results (Arts. 4(4), 44(3)(a)).
#guard !acceptable { witnessApplication with stable := false }
#guard acceptable { witnessApplication with stable := false, conservation := true, officiallyExamined := false, unofficialSufficient := true }
-- Accepted 15 March 2026: valid to 31 December 2036; renewal applications by 31 December 2034.
#guard acceptanceExpiry ⟨2026, 3, 15⟩ == ⟨2036, 12, 31⟩
#guard renewalDeadline ⟨2026, 3, 15⟩ == ⟨2034, 12, 31⟩
#guard acceptanceState ⟨2026, 3, 15⟩ none false none ⟨2036, 12, 31⟩ == .valid
#guard acceptanceState ⟨2026, 3, 15⟩ none false none ⟨2037, 1, 1⟩ == .expired
#guard acceptanceState ⟨2026, 3, 15⟩ (some ⟨2034, 6, 1⟩) false none ⟨2037, 1, 1⟩ == .provisionallyExtended
-- Late application (2035) fails except for plant genetic resources (Art. 44).
#guard acceptanceState ⟨2026, 3, 15⟩ (some ⟨2035, 6, 1⟩) false none ⟨2037, 1, 1⟩ == .expired
#guard acceptanceState ⟨2026, 3, 15⟩ (some ⟨2035, 6, 1⟩) true none ⟨2037, 1, 1⟩ == .provisionallyExtended
-- Art. 15(2): a national period asked to 31 December 2040 is capped at 30 June 2039.
#guard sellOffEnd ⟨2036, 12, 31⟩ ⟨2040, 12, 31⟩ == ⟨2039, 6, 30⟩
#guard acceptedForMarketing ⟨2036, 12, 31⟩ false (some ⟨2037, 6, 30⟩) ⟨2037, 5, 1⟩
#guard !acceptedForMarketing ⟨2036, 12, 31⟩ true (some ⟨2037, 6, 30⟩) ⟨2036, 5, 1⟩
#guard restrictionProcedure true == .art46_3
#guard continuedAcceptance true true
#guard !nationalRestrictionLawful true false
#guard freeFromVarietalRestrictions (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩

/-! ## Packages, samples and labels -/

#guard isEcSmallPackage .pisumSativum 5000
#guard !isEcSmallPackage .daucusCarota 600
#guard isEcSmallPackage .daucusCarota 500
#guard !isEcSmallPackage .lactucaSativa 250
#guard lotWeightOk .viciaFaba true 31500
#guard !lotWeightOk .viciaFaba true 31600
#guard lotWeightOk .lactucaSativa false 10500
#guard !lotWeightOk .lactucaSativa false 10600
-- Annex III(2): tomato F1 hybrid sample of 5 g with 1 500 seeds; ordinary variety needs 20 g.
#guard sampleOk .solanumLycopersicum true 5 1500
#guard !sampleOk .solanumLycopersicum false 5 1500
#guard !sampleOk .solanumLycopersicum true 5 300
#guard sealingFor .basic true == .official
#guard sealingFor .standard false == .supplierWithLead
#guard labelFor .basic false == (.official, .white)
#guard labelFor .certified false == (.official, .blue)
#guard labelFor .certified true == (.supplier, .blue)
#guard labelFor .standard true == (.supplier, .darkYellow)
#guard labelFor .preBasic false == (.official, .whiteVioletDiagonal)
#guard art38Colour .standard false true == .brown
#guard art38Colour .standard false false == .darkYellow
#guard officialDocumentColour .certified false == some .blue
#guard officialDocumentColour .standard false == none
#guard notFinallyCertifiedColour == .grey
#guard smallPackageMarks .standard == ["ST"]
-- An official label for an F1 hybrid lot lacking the component or hybrid indication.
def hybridItems : List OfficialItem := [.ecRules, .authority, .serialNumber, .sealedOrSampled, .lotReference, .species, .variety, .category, .countryOfProduction, .declaredQuantity]
#guard labelComplete (requiredOfficialItems false false) hybridItems
#guard !labelComplete (requiredOfficialItems false true) hybridItems
#guard labelComplete (requiredOfficialItems false true) (hybridItems ++ [.componentOrHybrid])
#guard (requiredSupplierItems .certified true 250 false).length == 7
#guard dimensionsOk .official false 110 67
#guard dimensionsOk .supplier true 60 40
#guard !dimensionsOk .official true 60 40
#guard !dimensionsOk .supplier false 100 67
#guard requiredStatements true true false false false == [.geneticallyModified, .chemicalTreatment]
#guard importParticularsRequired 2500
#guard !importParticularsRequired 2000

end EuLaw.Agriculture.VegetableSeed.Tests
