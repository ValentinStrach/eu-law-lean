import EuLawLean.Agriculture.FodderSeed

/-!
# Tests for the marketing of fodder plant seed, Directive 66/401/EEC

Realistic cases for the categories (Art. 2(1)(B) to (D), Art. 5a), the marketing decision
(Arts. 3, 3a, 4a, 14a, 17), the Annex II standards for certified, basic and commercial seed,
the Art. 4 germination derogations, labels and small packages (Arts. 2(1)(F), (G), 10, 10a,
13(2), 14a, 17(2)), mixtures (Art. 13) and imports (Art. 19(2)). Percentages in basis points.
-/

namespace EuLaw.Agriculture.FodderSeed.Tests

open EuLaw.Agriculture.FodderSeed

/-! ## Categories -/

-- Lucerne has two certified generations; perennial ryegrass and sand lucerne one.
#guard available .medicagoSativa false .certified1 == true
#guard available .medicagoSativa false .certified2 == true
#guard available .medicagoSativa false .certified == false
#guard available .loliumPerenne false .certified == true
#guard available .loliumPerenne false .certified1 == false
#guard available .medicagoVaria false .certified == true
-- Art. 5a: a Member State restricting field pea to the first generation.
#guard available .pisumSativum true .certified2 == false
#guard available .pisumSativum true .certified1 == true

-- Art. 2(1)(Ca), (Cb): a field pea lot grown from basic seed, sold for feed; a lot grown from
-- first-generation seed qualifies only as second generation.
def peaFromBasic : SeedFacts := ⟨false, false, .basic, false, false, .notForSeed, true, true, true⟩
def peaFromC1 : SeedFacts := { peaFromBasic with parent := .certified1 }
#guard qualifies .pisumSativum peaFromBasic .certified1 == true
#guard qualifies .pisumSativum peaFromBasic .certified2 == true
#guard qualifies .pisumSativum peaFromC1 .certified1 == false
#guard qualifies .pisumSativum peaFromC1 .certified2 == true
-- Art. 2(1)(C): ryegrass from basic seed is certified seed; not if intended for seed production.
#guard qualifies .loliumPerenne peaFromBasic .certified == true
#guard qualifies .loliumPerenne { peaFromBasic with use := .otherSeedProduction } .certified == false
-- Art. 2(1)(C)(a): seed of a generation prior to basic seed, at the breeder's request.
def ryegrassFromPreBasic : SeedFacts := { peaFromBasic with parent := .preBasic, breederRequest := true, parentExamined := true }
#guard qualifies .loliumPerenne ryegrassFromPreBasic .certified == true
#guard qualifies .loliumPerenne { ryegrassFromPreBasic with breederRequest := false } .certified == false
-- Art. 2(1)(B)(2): basic seed of a local variety, grown under official control.
def localBasic : SeedFacts := ⟨false, true, .other, false, false, .certifiedSeedProduction, true, true, true⟩
#guard qualifies .trifoliumPratense localBasic .basic == true
#guard qualifies .trifoliumPratense { localBasic with localVarietyControl := false } .basic == false

/-! ## Marketing decision -/

def sale : Supply := ⟨true, false, false, false, false⟩
def exportSale : Supply := { sale with exportToThirdCountry := true }

-- Certified perennial ryegrass of a listed variety meeting Annex II.
def ryegrassCase : MarketingCase :=
  ⟨sale, .loliumPerenne, some .certified, false, true, false, false, false, true, false, false,
   false, false, false, false⟩
#guard verdict ryegrassCase == .permitted .art3Certified
#guard verdict { ryegrassCase with supply := exportSale } == .outOfScope
#guard verdict { ryegrassCase with category := none } == .prohibited .notCertified
#guard verdict { ryegrassCase with satisfiesAnnexII := false } == .prohibited .annexII
#guard verdict { ryegrassCase with varietyListed := false } == .prohibited .varietyNotListed
-- Art. 3(1): ryegrass may not be sold as commercial seed; Art. 3(2): birdsfoot trefoil may.
#guard verdict { ryegrassCase with category := some .commercial } == .prohibited .commercialNotAllowed
#guard verdict { ryegrassCase with species := .lotusCorniculatus, category := some .commercial, varietyListed := false } == .permitted .art3Commercial
-- Art. 2(1)(Cb): ryegrass has no second generation.
#guard verdict { ryegrassCase with category := some .certified2 } == .prohibited .categoryNotAvailable
-- Art. 3a and 14a: pre-basic lucerne seed, labelled or not.
def preBasicLucerne : MarketingCase := { ryegrassCase with species := .medicagoSativa, category := some .preBasic, preBasicPackedLabelled := true }
#guard verdict preBasicLucerne == .permitted .art3aPreBasic
#guard verdict { preBasicLucerne with preBasicPackedLabelled := false } == .prohibited .preBasicConditions
-- Art. 3a, second indent: seed as grown sent for processing.
#guard verdict { ryegrassCase with category := none, asGrownForProcessing := true, identityEnsured := true } == .permitted .art3aProcessing
#guard verdict { ryegrassCase with category := none, asGrownForProcessing := true } == .prohibited .identityNotEnsured
-- Art. 4a(1)(b): trial quantities of a variety under application; GM material needs measures.
def trialCase : MarketingCase := { ryegrassCase with category := none, varietyListed := false, art4aTrial := true, catalogueApplication := true }
#guard verdict trialCase == .permitted .art4aTrial
#guard verdict { trialCase with gm := true } == .prohibited .notCertified
#guard verdict { trialCase with gm := true, gmMeasures := true } == .permitted .art4aTrial
-- Art. 17(1): a supply difficulties decision.
#guard verdict { ryegrassCase with varietyListed := false, art17Decision := true } == .permitted .art17Supply

/-! ## Annex II -/

-- A perennial ryegrass lot: 88 % germination, 97.5 % purity, 0.8 % other species, 2 docks.
def ryegrassLot : Analysis :=
  { germinated := 8800, purity := 9750, otherSpecies := 80, rumex := 2 }
#guard meetsAnnexII .loliumPerenne .certified ryegrassLot false == true
-- The same lot as basic seed: 0.8 % of other species exceeds 0.3 %.
#guard meetsAnnexII .loliumPerenne .basic ryegrassLot false == false
#guard meetsAnnexII .loliumPerenne .basic { ryegrassLot with otherSpecies := 30 } false == true
-- 78 % germination fails the 80 % minimum; 2 fresh ungerminated seeds count under note (a).
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with germinated := 7800 } false == false
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with germinated := 7800, freshUngerminated := 200 } false == true
-- Column 14: six Rumex seeds exceed five.
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with rumex := 6 } false == false

-- Lucerne: 55 % germinated plus 30 % hard seed counts 85 %; 50 % hard seed counts only 40 %.
def lucerneLot : Analysis :=
  { germinated := 5500, hardSeed := 3000, purity := 9800, otherSpecies := 100, rumex := 3 }
#guard effectiveGermination (row .medicagoSativa) lucerneLot == 8500
#guard effectiveGermination (row .medicagoSativa) { lucerneLot with germinated := 3500, hardSeed := 5000 } == 7500
#guard meetsAnnexII .medicagoSativa .certified1 lucerneLot false == true
#guard meetsAnnexII .medicagoSativa .certified1 { lucerneLot with germinated := 3500, hardSeed := 5000 } false == false
-- One dodder seed: tolerated for certified lucerne if a second sample is clean, never for basic.
def dodderLucerne : Analysis := { lucerneLot with cuscuta := 1, cuscutaRetestClean := true, otherSpecies := 20 }
#guard meetsAnnexII .medicagoSativa .certified1 dodderLucerne false == true
#guard meetsAnnexII .medicagoSativa .certified1 { dodderLucerne with cuscutaRetestClean := false } false == false
#guard meetsAnnexII .medicagoSativa .basic dodderLucerne false == false
-- Annex II(I)(3): Ditylenchus dipsaci found in lucerne.
#guard meetsAnnexII .medicagoSativa .certified1 { lucerneLot with ditylenchus := true } false == false

-- Birdsfoot trefoil: 2.5 % other species, of which 1 % red clover (note (d)) for certified seed;
-- as commercial seed note (d) does not apply but the maximum is 2.8 %.
def lotusLot : Analysis :=
  { germinated := 8000, purity := 9600, otherSpecies := 250, toleratedSpecies := 100, rumex := 5 }
#guard meetsAnnexII .lotusCorniculatus .certified lotusLot false == true
#guard meetsAnnexII .lotusCorniculatus .commercial lotusLot false == true
#guard meetsAnnexII .lotusCorniculatus .commercial { lotusLot with otherSpecies := 290 } false == false

-- Sweet white lupin: 1.5 % seeds of another colour fail certified (1 %) but pass commercial
-- (2 %); 97.5 % purity passes commercial (97 %) but not certified (98 %).
def lupinLot : Analysis :=
  { germinated := 8500, purity := 9850, otherSpecies := 40, rumex := 2, otherColour := 150, bitterSeeds := 100 }
#guard meetsAnnexII .lupinusAlbus .certified1 lupinLot false == false
#guard meetsAnnexII .lupinusAlbus .commercial lupinLot false == true
#guard meetsAnnexII .lupinusAlbus .commercial { lupinLot with purity := 9750 } false == true
#guard meetsAnnexII .lupinusAlbus .certified1 { lupinLot with otherColour := 80, purity := 9750 } false == false
-- Basic seed: 1 % bitter seeds at most (note (k) of Section II).
#guard meetsAnnexII .lupinusAlbus .basic { lupinLot with otherColour := 80, bitterSeeds := 150, otherSpecies := 20 } false == false
-- A bitter lupin variety: the bitter seed limit does not apply; other colour up to 2 %.
#guard meetsAnnexII .lupinusAlbus .basic { lupinLot with bitterLupin := true, bitterSeeds := 150, otherSpecies := 20 } false == true

-- Field pea: varietal purity 99 % for the first generation, 98 % for the second.
def peaLot : Analysis :=
  { germinated := 8500, purity := 9900, otherSpecies := 30, rumex := 2, varietalPurity := 9850 }
#guard meetsAnnexII .pisumSativum .certified1 peaLot false == false
#guard meetsAnnexII .pisumSativum .certified2 peaLot false == true

-- Annex II(III)(9): Lathyrus cicera as commercial seed at 91 % purity.
#guard purityOk .lathyrusCicera .commercial 9100 == true
#guard purityOk .lathyrusCicera .certified 9100 == false

/-! ## Annex II(I)(2)(A) columns 6 to 11 (certified and commercial seed) -/

-- Column 6: a single other species at 1.1 % fails ryegrass (1 %).
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with singleSpecies := 110 } false == false
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with singleSpecies := 100 } false == true
-- Column 6 with Annex II(III)(1): birdsfoot trefoil with 1.5 % of one weed fails certified (1 %)
-- and passes commercial (2 %).
#guard meetsAnnexII .lotusCorniculatus .certified { lotusLot with singleSpecies := 150 } false == false
#guard meetsAnnexII .lotusCorniculatus .commercial { lotusLot with singleSpecies := 150 } false == true
-- Column 6 with note (d): 2.5 % red clover in birdsfoot trefoil; 1 % is tolerated, the 1.5 %
-- excess exceeds the single species maximum.
#guard meetsAnnexII .lotusCorniculatus .certified { lotusLot with toleratedSpecies := 250 } false == false
-- Column 7: Elymus repens at 0.6 % fails ryegrass (0.5 %); column 8: Alopecurus myosuroides at
-- 0.4 % fails (0.3 %).
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with elymus := 60 } false == false
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with elymus := 50 } false == true
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with alopecurus := 40 } false == false
-- Column 9: Melilotus at 0.4 % fails lucerne (0.3 %); column 7 is empty for lucerne: no limit.
#guard meetsAnnexII .medicagoSativa .certified1 { lucerneLot with melilotus := 40 } false == false
#guard meetsAnnexII .medicagoSativa .certified1 { lucerneLot with elymus := 90 } false == true
-- Columns 10 and 11: wild radish and charlock in swede (0.3 % each), also for basic seed.
def swedeLot : Analysis := { germinated := 8500, purity := 9850, otherSpecies := 50, rumex := 1, varietalPurity := 9900 }
#guard meetsAnnexII .brassicaNapobrassica .certified swedeLot false == true
#guard meetsAnnexII .brassicaNapobrassica .certified { swedeLot with raphanus := 40 } false == false
#guard meetsAnnexII .brassicaNapobrassica .certified { swedeLot with sinapis := 40 } false == false
def basicSwede : Analysis := { swedeLot with otherSpecies := 20, varietalPurity := 9980 }
#guard meetsAnnexII .brassicaNapobrassica .basic basicSwede false == true
#guard meetsAnnexII .brassicaNapobrassica .basic { basicSwede with raphanus := 40 } false == false

/-! ## Annex II(II)(2)(A) columns 3 to 7 (basic seed) -/

def basicRyegrass : Analysis := { ryegrassLot with otherSpecies := 30 }
#guard meetsAnnexII .loliumPerenne .basic basicRyegrass true == true
-- Column 4: three docks reject basic ryegrass (2), though certified seed allows five.
#guard meetsAnnexII .loliumPerenne .basic { basicRyegrass with rumex := 3 } false == false
#guard meetsAnnexII .loliumPerenne .certified { ryegrassLot with rumex := 3 } false == true
-- Column 3: 21 seeds of one other species; note (a): 90 Poa seeds count as 10.
#guard meetsAnnexII .loliumPerenne .basic { basicRyegrass with singleCount := 21 } false == false
#guard meetsAnnexII .loliumPerenne .basic { basicRyegrass with poaSeeds := 90 } false == true
-- Brown top has no note (a): 25 Poa seeds exceed 20.
def basicBrownTop : Analysis := { germinated := 8000, purity := 9500, otherSpecies := 20, rumex := 1 }
#guard meetsAnnexII .agrostisCapillaris .basic basicBrownTop false == true
#guard meetsAnnexII .agrostisCapillaris .basic { basicBrownTop with poaSeeds := 25 } false == false
-- Note (b): basic smooth-stalk meadowgrass with two seeds of another Poa species in 500.
def basicPoa : Analysis := { germinated := 8000, purity := 9000, otherSpecies := 20, rumex := 1 }
#guard meetsAnnexII .poaPratensis .basic basicPoa false == true
#guard meetsAnnexII .poaPratensis .basic { basicPoa with poaSeeds := 30 } false == true
#guard meetsAnnexII .poaPratensis .basic { basicPoa with otherPoaPer500 := 2 } false == false
-- Column 5: six couch grass seeds in basic ryegrass (5); column 6: two blackgrass seeds in
-- basic timothy (1).
#guard meetsAnnexII .loliumPerenne .basic { basicRyegrass with elymusCount := 6 } false == false
#guard meetsAnnexII .loliumPerenne .basic { basicRyegrass with elymusCount := 5 } false == true
def basicTimothy : Analysis := { germinated := 9000, purity := 9700, otherSpecies := 20, rumex := 2 }
#guard meetsAnnexII .phleumPratense .basic basicTimothy false == true
#guard meetsAnnexII .phleumPratense .basic { basicTimothy with alopecurusCount := 2 } false == false
-- Column 7 with note (e): one melilot seed in basic lucerne, tolerated if a second sample is
-- clean; basic field pea has no note (e).
def basicLucerne : Analysis := { lucerneLot with otherSpecies := 20 }
#guard meetsAnnexII .medicagoSativa .basic basicLucerne false == true
#guard meetsAnnexII .medicagoSativa .basic { basicLucerne with melilotusCount := 1 } false == false
#guard meetsAnnexII .medicagoSativa .basic { basicLucerne with melilotusCount := 1, melilotusRetestClean := true } false == true
def basicPea : Analysis := { peaLot with otherSpecies := 20, varietalPurity := 9980 }
#guard meetsAnnexII .pisumSativum .basic basicPea false == true
#guard meetsAnnexII .pisumSativum .basic { basicPea with melilotusCount := 1, melilotusRetestClean := true } false == false
-- Subterranean clover: columns 5 to 7 are dashes, so no limit.
def basicSubClover : Analysis := { germinated := 8500, purity := 9800, otherSpecies := 20, rumex := 5 }
#guard meetsAnnexII .trifoliumSubterraneum .basic { basicSubClover with melilotusCount := 50 } false == true
#guard meetsAnnexII .trifoliumSubterraneum .basic { basicSubClover with rumex := 6 } false == false

/-! ## Art. 4 germination derogations -/

def guarantee : DerogationFacts := ⟨false, true, false, false, false, false⟩
#guard germinationDerogationOk .loliumPerenne .basic guarantee .art4a == true
#guard germinationDerogationOk .loliumPerenne .certified guarantee .art4a == false
#guard germinationDerogationOk .trifoliumPratense .certified { guarantee with furtherCertifiedProduction := true } .art4a == true
#guard germinationDerogationOk .loliumPerenne .basic { guarantee with importedFromThirdCountry := true } .art4a == false
def provisional : DerogationFacts := ⟨false, true, true, true, false, false⟩
#guard germinationDerogationOk .lotusCorniculatus .commercial provisional .art4b == true
#guard germinationDerogationOk .lotusCorniculatus .commercial { provisional with beyondFirstBuyer := true } .art4b == false
-- A basic ryegrass lot at 70 % germination, marketed under Art. 4(a).
#guard meetsAnnexII .loliumPerenne .basic { ryegrassLot with germinated := 7000, otherSpecies := 20 } true == true

/-! ## Labels and packages -/

#guard labelColour (.category .basic) == .white
#guard labelColour (.category .certified) == .blue
#guard labelColour (.category .certified1) == .blue
#guard labelColour (.category .certified2) == .red
#guard labelColour (.category .commercial) == .brown
#guard labelColour (.category .preBasic) == .whiteVioletLine
#guard labelColour .mixture == .green
#guard labelColour .notFinallyCertified == .grey
#guard documentColour (.category .certified2) == .red
#guard art17LabelColour true .certified == .blue

-- A 1 kg lawn mixture is a small EC A package; a 5 kg bag of certified clover a B package;
-- a 25 kg bag is no small package.
#guard smallPackage (.mixture true) 1000 == some .a
#guard smallPackage (.mixture true) 5000 == some .b
#guard smallPackage (.mixture false) 1000 == some .b
#guard smallPackage (.seed .certified) 5000 == some .b
#guard smallPackage (.seed .certified) 25000 == none
#guard smallPackage (.seed .preBasic) 1000 == none
#guard officialLabelRequired (.seed .certified) 5000 == false
#guard officialLabelRequired (.seed .certified) 25000 == true
#guard officialLabelRequired (.seed .basic) 5000 == true
#guard serialNumberRequired (.mixture true) 1000 == false
#guard serialNumberRequired (.seed .commercial) 1000 == true
#guard labelDimensionsOk 110 67 == true
#guard labelDimensionsOk 100 67 == false

def c2Label : LabelFacts := ⟨.certified2, false, false, true, true, false, false⟩
#guard requiredStatements c2Label == [.geneticallyModified, .chemicalTreatment, .generationsAfterBasic]
#guard requiredStatements { c2Label with category := .commercial, gm := false, chemicallyTreated := false } == [.commercialNotVariety]
-- Annex IV(A)(I)(a)(11): basic seed of a grass variety not tested for value for cultivation and use.
#guard requiredStatements ⟨.basic, false, false, false, false, false, true⟩ == [.notForFodderProduction]

/-! ## Mixtures -/

def compliant : Component := ⟨true, false, true⟩
def wildflower : Component := ⟨false, false, false⟩
#guard mixtureAllowed .fodder [compliant, compliant] false == true
#guard mixtureAllowed .fodder [compliant, wildflower] false == false
#guard mixtureAllowed .notFodder [compliant, wildflower] false == true
#guard mixtureAllowed .notFodder [{ compliant with compliedBeforeMixing := false }] false == false
-- Art. 13(1), second indent: a grass variety of Art. 4(2)(a) of Directive 70/457 is excluded.
#guard mixtureAllowed .fodder [{ compliant with excludedVariety := true }] false == false
#guard mixtureAllowed .conservation [wildflower] true == true
#guard mixtureAllowed .conservation [wildflower] false == false

/-! ## Controls and imports -/

#guard shareOk 5 100 == true
#guard shareOk 4 100 == false
#guard experimentOk 7 == true
#guard experimentOk 8 == false
#guard importParticulars 2000 == []
#guard (importParticulars 2500).length == 7

end EuLaw.Agriculture.FodderSeed.Tests
