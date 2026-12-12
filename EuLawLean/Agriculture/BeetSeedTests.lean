import EuLawLean.Agriculture.BeetSeed

/-!
# Tests for the marketing of beet seed, Directive 2002/54/EC

Realistic cases for the Annex I crop and seed standards, the categories and the Art. 5
derogations, the marketing decision (Arts. 3, 4, 6 and 24), small EC packages, sealing and labels
(Arts. 2(1)(h), 11 to 14, 21, Annexes II to IV), and seed harvested elsewhere (Arts. 22 and 25).
Percentages in basis points.
-/

namespace EuLaw.Agriculture.BeetSeed.Tests

open EuLaw.Time
open EuLaw.Agriculture.BeetSeed

/-! ## Annex I(B): seed standards -/

-- Monogerm sugar beet at 81 % germination, 92 % single seedlings, 3 % multiples.
def sugarMono : Lot := ⟨.sugar, .monogerm, false, true, true, 9850, 8100, 1200, 10, 40, 9200, 300⟩
-- The same lot at 79 % germination (minimum 80 %).
def sugarMonoLow : Lot := { sugarMono with germination := 7900 }
-- Sugar beet precision seed at 76 % germination, 72 % single seedlings.
def sugarPrecision : Lot := ⟨.sugar, .precision, false, true, true, 9800, 7600, 1300, 0, 40, 7200, 400⟩
-- Fodder beet precision seed of a mainly tetraploid variety: 60 % single seedlings (minimum 63 %).
def fodderPrecision : Lot := ⟨.fodder, .precision, false, true, true, 9800, 7400, 1300, 0, 40, 6000, 300⟩
-- The same at 85 %+ diploids: minimum 58 %.
def fodderPrecisionDiploid : Lot := { fodderPrecision with diploidOver85 := true }
-- Multigerm fodder beet at 70 % germination (other seed: 68 %).
def fodderMulti : Lot := ⟨.fodder, .multigerm, false, true, true, 9700, 7000, 1500, 30, 50, 0, 0⟩
-- Too moist: 15.5 % moisture.
def moistLot : Lot := { sugarMono with moisture := 1550 }
-- 0.4 % other seeds (maximum 0.3 %).
def weedyLot : Lot := { sugarMono with otherSeeds := 40 }

#guard minGermination .sugar .monogerm false == 8000
#guard minGermination .sugar .precision true == 7500
#guard minGermination .sugar .multigerm true == 7300
#guard minGermination .fodder .monogerm false == 7300
#guard minGermination .fodder .multigerm false == 6800
#guard annexIB false sugarMono == true
#guard annexIB false sugarMonoLow == false
#guard annexIBQuality false sugarMonoLow == true
#guard annexIB false sugarPrecision == true
#guard annexIB false fodderPrecision == false
#guard annexIB false fodderPrecisionDiploid == true
#guard annexIB false fodderMulti == true
#guard annexIB false moistLot == false
#guard annexIB false weedyLot == false
-- Annex I(B)(3)(b)(dd): 0.8 % inert matter is fine for basic seed, not for certified seed.
#guard annexIB true inertBasicLot == true
#guard annexIB false inertBasicLot == false
#guard mayEnterRhizomaniaFreeZone inertBasicLot == false
#guard mayEnterRhizomaniaFreeZone sugarMono == true

/-! ## Annex I(A): isolation and inspections -/

-- A diploid-pollinated sugar beet seed crop: tetraploid sugar beet at 650 m, diploid at 320 m.
def cropSugar : Crop :=
  ⟨.sugar, .includesDiploid, true, true, true, true, true, 0, 1, false, false,
    [(⟨.beet .sugar .tetraploid, false⟩, 650), (⟨.beet .sugar .diploid, false⟩, 320)]⟩
-- Red beet (other Beta) at 900 m.
def cropRedBeet : Crop := { cropSugar with sources := [(⟨.otherBeta, false⟩, 900)] }
-- Unknown-ploidy sugar beet at 550 m, but fully protected (e.g. under isolation tents).
def cropProtected : Crop :=
  { cropSugar with sources := [(⟨.beet .sugar .unknown, false⟩, 550)], protectedFromPollen := true }
-- A crop with the same pollinator next door.
def cropSamePollinator : Crop := { cropSugar with sources := [(⟨.beet .sugar .tetraploid, true⟩, 50)] }
-- A basic-seed crop: two official inspections, sources beyond 1 000 m.
def cropBasic : Crop :=
  ⟨.sugar, .includesDiploid, true, true, true, true, true, 2, 0, true, false,
    [(⟨.otherBeta, false⟩, 1100)]⟩

#guard certifiedDistance .sugar .includesDiploid (.beet .sugar .tetraploid) == 600
#guard certifiedDistance .sugar .exclusivelyTetraploid (.beet .sugar .tetraploid) == 300
#guard certifiedDistance .sugar .exclusivelyTetraploid (.beet .sugar .diploid) == 600
#guard certifiedDistance .sugar .includesDiploid (.beet .fodder .diploid) == 1000
#guard certifiedDistance .fodder .includesDiploid (.beet .fodder .unknown) == 600
#guard ploidyFromCatalogue none == .unknown
#guard annexIA false cropSugar == true
#guard annexIA true cropSugar == false
#guard annexIA false cropRedBeet == false
#guard annexIA false cropProtected == true
#guard annexIA false cropSamePollinator == true
#guard annexIA true cropBasic == true
#guard annexIA false cropBasic == true
-- Annex I(A)(4): a basic-seed crop with only one official inspection.
#guard annexIA true { cropBasic with officialInspections := 1 } == false

/-! ## Categories (Art. 2(1)(c), (d)) and Art. 5 -/

def certFacts : SeedFacts :=
  ⟨false, false, true, true, cropSugar, sugarMono, .underOfficialSupervision, .underOfficialSupervision⟩
def basicFacts : SeedFacts :=
  ⟨true, true, false, false, cropBasic, sugarMono, .official, .underOfficialSupervision⟩
def basicLowGerm : SeedFacts := { basicFacts with lot := sugarMonoLow }
def certLowGerm : SeedFacts := { certFacts with lot := sugarMonoLow }

#guard meetsCategory .none .certified certFacts == true
#guard meetsCategory .none .basic basicFacts == true
#guard meetsCategory .none .basic basicLowGerm == false
#guard meetsCategory .art5a .basic basicLowGerm == true
#guard meetsCategory .art5a .certified certLowGerm == false
#guard meetsCategory .art5b .certified certLowGerm == true
-- Art. 2(1)(c)(iv): crop of basic seed examined only under official supervision.
#guard meetsCategory .none .basic { basicFacts with cropExam := .underOfficialSupervision } == false
#guard meetsCategory .none .preBasic basicFacts == false

/-! ## Placing on the market (Arts. 3 to 6 and 24) -/

def sale : Supply := ⟨true, false, false, false, false⟩
def exportSale : Supply := { sale with exportToThirdCountry := true }
def toTestingBody : Supply := { sale with toOfficialTesting := true }

def base : MarketingCase := ⟨sale, .uncertified, false, false, false, false, false, false⟩

#guard verdict base == .prohibited .notCertified
#guard verdict { base with supply := exportSale } == .permitted .outOfScope
#guard verdict { base with supply := toTestingBody } == .permitted .outOfScope
#guard verdict { base with status := .certified .certified .none certFacts } == .permitted .art3Certified
#guard verdict { base with status := .certified .certified .none certLowGerm } == .prohibited .categoryNotMet
-- Art. 5(b): provisional certification with the safeguards.
#guard verdict { base with status := .certified .certified .art5b certLowGerm, art5Safeguards := true } == .permitted .art5Derogation
#guard verdict { base with status := .certified .certified .art5b certLowGerm } == .prohibited .derogationUnavailable
-- Art. 5, second subparagraph: imported from a third country.
#guard verdict { base with status := .certified .basic .art5a basicLowGerm, art5Safeguards := true, importedFromThirdCountry := true } == .prohibited .derogationUnavailable
#guard verdict { base with status := .certified .basic .art5a basicLowGerm, art5Safeguards := true, importedFromThirdCountry := true, multipliedUnderArt22 := true } == .permitted .art5Derogation
#guard verdict { base with status := .preBasicBred true } == .permitted .art4PreBasic
#guard verdict { base with status := .asGrownForProcessing false } == .prohibited .identityNotEnsured
#guard verdict { base with status := .scientific, authorised := true } == .permitted .art6Scientific
#guard verdict { base with status := .scientific, authorised := true, gm := true } == .prohibited .gmMeasuresMissing
#guard verdict { base with status := .trial true, authorised := true, gm := true, gmMeasures := true } == .permitted .art6Trial
#guard verdict { base with status := .trial false, authorised := true } == .prohibited .noApplication
#guard verdict { base with status := .supplyDifficulty true } == .permitted .art24SupplyDifficulty

-- Art. 6(3): an authorisation of 1 June 1998 stays valid; one of 1 January 1999 does not.
#guard priorAuthorisationValid ⟨1998, 6, 1⟩ false false == true
#guard priorAuthorisationValid ⟨1999, 1, 1⟩ false false == false
#guard priorAuthorisationValid ⟨1998, 6, 1⟩ true false == false

/-! ## Lots, small EC packages, sealing and labels -/

#guard lotWeightOk 20000 == true
#guard lotWeightOk 21000 == true
#guard lotWeightOk 21001 == false
#guard sampleOk 500 == true
#guard sampleOk 450 == false
-- A pack of 100 000 pelleted monogerm seeds; 2.6 kg of precision seed; 10 kg of multigerm seed.
#guard isSmallEcPackage .certified .monogerm (.clusters 100000) == true
#guard isSmallEcPackage .certified .precision (.netGrams 2600) == false
#guard isSmallEcPackage .certified .multigerm (.netGrams 10000) == true
#guard isSmallEcPackage .basic .multigerm (.netGrams 5000) == false
#guard sealingFor true false == .tamperEvident
#guard sealingFor true true == .officialOrSupervised
#guard sealingFor false false == .officialOrSupervised
#guard sealingSystemOk false false true == true
#guard resealingOk .none == false
#guard labelFor .basic false false == (.official, .white)
#guard labelFor .certified true false == (.supplier, .blue)
#guard labelFor .preBasic false false == (.official, .whiteVioletDiagonal)
#guard officialDocument .certified false false false == some .blue
#guard officialDocument .certified false false true == none
#guard art24Colour .certified true == .brown
#guard art24Colour .basic false == .white
#guard notFinallyCertifiedColour == .grey
#guard officialDimensionsOk 110 67 == true
#guard officialDimensionsOk 100 67 == false

-- Annex III(A): a precision-seed label without the word "precision" is incomplete.
def precisionLabel : List OfficialItem :=
  [.ecRules, .authority, .serialNumber, .lotReference, .sealedOrSampled, .species, .variety,
    .category, .countryOfProduction, .declaredQuantity]
#guard labelComplete (requiredOfficialItems .precision false) precisionLabel == false
#guard labelComplete (requiredOfficialItems .precision false) (precisionLabel ++ [.precisionWord]) == true
#guard requiredDocumentItems .monogerm == [.lotReference, .species, .variety, .monogermWord]
#guard (requiredSmallPackageItems .multigerm true false).length == 8
#guard requiredStatements true true false false false == [.germinationNotMet, .geneticallyModified]
#guard art21Ok true true requiredPreBasicItems .whiteVioletDiagonal == true
#guard art21Ok true true requiredPreBasicItems .white == false

/-! ## Seed harvested elsewhere (Arts. 22, 23, 25) -/

def frenchHarvest : ForeignSeed := ⟨.otherMemberState, true, false, true, false, true⟩
def chileanHarvest : ForeignSeed := ⟨.thirdCountry, true, false, false, true, true⟩
def chileanNoEquivalence : ForeignSeed := { chileanHarvest with fieldInspectionEquivalent := false }

#guard art22Certifiable frenchHarvest .certified false == true
#guard art22Certifiable { frenchHarvest with fromPreBasic := true } .basic true == true
#guard art22Certifiable { frenchHarvest with fromPreBasic := true } .basic false == false
#guard art22Certifiable chileanHarvest .certified false == true
#guard art22Certifiable chileanNoEquivalence .certified false == false
#guard art22PackingRequired false false == true
#guard art22PackingRequired true false == false
#guard (importParticulars true 2500).length == 7
#guard importParticulars true 2000 == []
#guard importParticulars false 5000 == []

/-! ## Other provisions -/

#guard experimentDurationOk 7 == true
#guard experimentDurationOk 8 == false
#guard art30aReleasable true "12" == true
#guard art30aReleasable true "20" == false
#guard samplingOk .art25Control .underOfficialSupervision == false
#guard samplingOk .certification .underOfficialSupervision == true
#guard officialCheckShareOk 500 == true
#guard officialCheckShareOk 450 == false
#guard mayActOnLot false false true == true
#guard mayActOnLot false false false == false

end EuLaw.Agriculture.BeetSeed.Tests
