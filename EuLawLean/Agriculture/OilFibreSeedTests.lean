import EuLawLean.Agriculture.OilFibreSeed

/-!
# Tests for the marketing of seed of oil and fibre plants, Directive 2002/57/EC

Realistic cases for the categories (Art. 2), the marketing decision (Arts. 3 to 6, 18, 21, 28),
the Annex II seed standards and RNQPs, the Annex I field conditions, the Annex III lots, labels
(Arts. 12, 14, 15, 18, Annexes IV and V), Art. 19 certification and varietal associations
(Art. 19a). Percentages in basis points, distances in metres.
-/

namespace EuLaw.Agriculture.OilFibreSeed.Tests

open EuLaw.Time
open EuLaw.Agriculture.OilFibreSeed

/-! ## Crops -/

def sunflower : Crop := { species := .helianthusAnnuus }
def sunflowerHybrid : Crop := { species := .helianthusAnnuus, hybrid := true }
def rape : Crop := { species := .brassicaNapus }
def rapeHybridWinter : Crop := { species := .brassicaNapus, hybrid := true, winter := true }
def flax : Crop := { species := .linumUsitatissimum }
def linseed : Crop := { species := .linumUsitatissimum, linseed := true }
def hempMono : Crop := { species := .cannabisSativa, monoecious := true }
def hempDio : Crop := { species := .cannabisSativa }
def soya : Crop := { species := .glycineMax }
def whiteMustard : Crop := { species := .sinapisAlba }
def caraway : Crop := { species := .carumCarvi }
def safflower : Crop := { species := .carthamusTinctorius }
def poppy : Crop := { species := .papaverSomniferum }
def cottonCms : Crop := { species := .gossypium, hybrid := true, cms := true }
def cottonBarb : Crop := { species := .gossypium, cotton := .barbadense }

/-! ## Categories (Art. 2(1)(c) to (j)) -/

-- Art. 2(1)(e): sunflower has "certified seed"; (f) flax has generations; (i) only flax a third.
#guard available sunflower .certified == true
#guard available sunflower .certified1 == false
#guard available flax .certified3 == true
#guard available soya .certified3 == false
#guard available hempMono .certified2 == true
#guard available hempDio .certified2 == false
-- Art. 3(1), (2): commercial seed of white mustard, soya and poppy; not of sunflower or flax.
#guard available whiteMustard .commercial == true
#guard available soya .commercial == true
#guard available poppy .commercial == true
#guard available sunflower .commercial == false
#guard available flax .commercial == false

-- Sunflower seed grown from basic seed for oil production.
def oilSeedFacts : SeedFacts := { parent := .basic, use := .notForSeed, meetsAnnexes := true, examined := true }
#guard qualifies sunflower oilSeedFacts .certified == true
-- The same lot intended for further seed multiplication is not certified seed.
def multiplyFacts : SeedFacts := { oilSeedFacts with use := .nextGeneration }
#guard qualifies sunflower multiplyFacts .certified == false
-- Flax first generation intended for second generation production qualifies.
#guard qualifies flax multiplyFacts .certified1 == true
-- Flax second generation from first generation, for a third generation: allowed for flax only.
def flax2Facts : SeedFacts := { oilSeedFacts with parent := .certified1, use := .nextGeneration }
#guard qualifies flax flax2Facts .certified2 == true
#guard qualifies soya flax2Facts .certified2 == false
-- Monoecious hemp second generation: from controlled first generation, harvested in flower.
def hempFacts : SeedFacts := { parent := .certified1, controlledForSecond := true, use := .hempInFlower, meetsAnnexes := true, examined := true }
#guard qualifies hempMono hempFacts .certified2 == true
#guard qualifies hempMono { hempFacts with controlledForSecond := false } .certified2 == false
-- Art. 2(1)(e)(i): pre-basic parent at the breeder's request, officially examined.
def preBasicParent : SeedFacts := { oilSeedFacts with parent := .preBasic, breederRequest := true, parentExamined := true }
#guard qualifies sunflower preBasicParent .certified == true
#guard qualifies sunflower { preBasicParent with parentExamined := false } .certified == false
-- Art. 2(1)(d)(2): basic seed of a simple hybrid for three-way crosses.
def simpleHybridFacts : SeedFacts := { basicKind := .simpleHybrid, use := .hybridCross, meetsAnnexes := true, examined := true }
#guard qualifies sunflowerHybrid simpleHybridFacts .basic == true
#guard qualifies sunflower simpleHybridFacts .basic == false

/-! ## Marketing decision (Arts. 3 to 6, 18, 21 and 28) -/

def trade : Supply := ⟨true, false, false, false, false⟩
def toTesting : Supply := ⟨true, true, false, false, false⟩
def forExport : Supply := ⟨true, false, false, false, true⟩

def certifiedSunflower : MarketingCase := { supply := trade, crop := sunflower, category := some .certified, satisfiesAnnexII := true }
#guard verdict certifiedSunflower == .permitted .art3Certified
-- Art. 3(1): commercial sunflower seed is prohibited.
#guard verdict { certifiedSunflower with category := some .commercial } == .prohibited .commercialNotAllowed
-- Art. 3(2): commercial white mustard seed meeting Annex II may be marketed.
#guard verdict { certifiedSunflower with crop := whiteMustard, category := some .commercial } == .permitted .art3Commercial
-- Art. 2(1)(f): sunflower has no first generation category.
#guard verdict { certifiedSunflower with category := some .certified1 } == .prohibited .categoryNotAvailable
-- Annex II failed.
#guard verdict { certifiedSunflower with satisfiesAnnexII := false } == .prohibited .annexII
-- Uncertified seed.
#guard verdict { certifiedSunflower with category := none } == .prohibited .notCertified
-- Art. 1: ornamental use, export and supply to testing bodies are outside the Directive.
#guard verdict { certifiedSunflower with ornamental := true } == .outOfScope
#guard verdict { certifiedSunflower with supply := forExport } == .outOfScope
#guard verdict { certifiedSunflower with supply := toTesting } == .outOfScope
-- Art. 4: seed as grown for processing, identity ensured or not.
#guard verdict { certifiedSunflower with category := none, asGrownForProcessing := true, identityEnsured := true } == .permitted .art4Processing
#guard verdict { certifiedSunflower with category := none, asGrownForProcessing := true } == .prohibited .identityNotEnsured
-- Art. 18: pre-basic seed packed and labelled.
#guard verdict { certifiedSunflower with category := some .preBasic, preBasicConditions := true } == .permitted .art4PreBasic
#guard verdict { certifiedSunflower with category := some .preBasic } == .prohibited .preBasicConditions
-- Art. 6(1)(b): trial seed with a catalogue application; GM material needs measures.
#guard verdict { certifiedSunflower with category := none, art6Trial := true, catalogueApplication := true } == .permitted .art6Trial
#guard verdict { certifiedSunflower with category := none, art6Trial := true, catalogueApplication := true, gm := true } == .prohibited .notCertified
-- Art. 21: supply difficulties decision.
#guard verdict { certifiedSunflower with category := none, art21Decision := true } == .permitted .art21Supply
-- Art. 28: release for safflower; no release for sunflower unless not normally reproduced.
#guard verdict { certifiedSunflower with crop := safflower, art28Release := true } == .released
#guard verdict { certifiedSunflower with art28Release := true } == .permitted .art3Certified
#guard verdict { certifiedSunflower with art28Release := true, notNormallyReproduced := true } == .released

/-! ## Annex II -/

-- A sunflower lot: 92 % germination, 99 % purity, 2 other seeds, varietal purity 99.5 %.
def sunLot : Analysis := { germination := 9200, purity := 9900, otherCount := 2, varietalPurity := 9950 }
#guard meetsAnnexII sunflower .certified .variety sunLot false == true
-- Basic seed of a sunflower variety needs 99.7 % varietal purity.
#guard meetsAnnexII sunflower .basic .variety sunLot false == false
-- 84 % germination fails; an Art. 5 derogation waives the germination figure.
def sunLow : Analysis := { sunLot with germination := 8400 }
#guard meetsAnnexII sunflower .certified .variety sunLow false == false
#guard meetsAnnexII sunflower .certified .variety sunLow true == true
-- Six other seeds exceed the 5 of column 5.
#guard meetsAnnexII sunflower .certified .variety { sunLot with otherCount := 6 } false == false
-- Downy mildew (Plasmopara halstedii) found: 0 % tolerated.
#guard meetsAnnexII sunflower .certified .variety { sunLot with health := { plasmopara := 10 } } false == false
-- Note (a): four Avena-free weeds counted separately push the total above 5.
#guard meetsAnnexII sunflower .certified .variety { sunLot with otherCount := 3, raphanus := 6 } false == false

-- Flax: 92 % germination needed; linseed 85 %.
def flaxLot : Analysis := { germination := 9000, purity := 9950, otherCount := 10, alopecurus := 3, loliumRemotum := 2, varietalPurity := 9800 }
#guard meetsAnnexII flax .certified1 .variety flaxLot false == false
#guard meetsAnnexII linseed .certified1 .variety flaxLot false == true
-- Second generation linseed needs only 97.5 % varietal purity.
#guard meetsAnnexII linseed .certified2 .variety { flaxLot with varietalPurity := 9760 } false == true
#guard meetsAnnexII linseed .certified1 .variety { flaxLot with varietalPurity := 9760 } false == false
-- Lolium remotum: 3 seeds exceed the 2 of column 11.
#guard meetsAnnexII linseed .certified1 .variety { flaxLot with loliumRemotum := 3 } false == false
-- Flax with 2 % Boeremia exigua (1 % allowed); linseed allows 5 %.
#guard meetsAnnexII linseed .certified1 .variety { flaxLot with health := { boeremia := 200, linumAffected := 200 } } false == true
#guard meetsAnnexII flax .certified1 .variety { flaxLot with germination := 9300, health := { boeremia := 200, linumAffected := 200 } } false == false

-- Rape: 0.3 % other species by weight, Rumex 2 (basic) or 5 (certified), Raphanus 10.
def rapeLot : Analysis := { germination := 9000, purity := 9850, otherWeight := 20, otherCount := 15, rumex := 4, raphanus := 5, varietalPurity := 9995 }
#guard meetsAnnexII rape .certified .variety rapeLot false == true
#guard meetsAnnexII rape .basic .variety rapeLot false == false
#guard meetsAnnexII rape .certified .variety { rapeLot with otherWeight := 40 } false == false
-- Note (d): one Cuscuta seed tolerated when the second sample is free.
#guard meetsAnnexII rape .certified .variety { rapeLot with cuscuta := 1, cuscutaSecondFree := true } false == true
#guard meetsAnnexII rape .certified .variety { rapeLot with cuscuta := 1 } false == false
-- Soya has no note (d): one Cuscuta seed fails.
def soyaLot : Analysis := { germination := 8500, purity := 9900, otherCount := 1, varietalPurity := 9950 }
#guard meetsAnnexII soya .certified1 .variety soyaLot false == true
#guard meetsAnnexII soya .certified1 .variety { soyaLot with cuscuta := 1, cuscutaSecondFree := true } false == false
-- Tobacco ringspot virus in soya (0 %); Phomopsis complex up to 15 %.
#guard meetsAnnexII soya .certified1 .variety { soyaLot with health := { trsv := 1 } } false == false
#guard meetsAnnexII soya .certified1 .variety { soyaLot with health := { phomopsis := 1500 } } false == true
-- Hybrid winter rape certified seed: 90 % varietal purity.
#guard meetsAnnexII rapeHybridWinter .certified .variety { rapeLot with varietalPurity := 9100 } false == true
#guard meetsAnnexII rapeHybridWinter .certified .variety { rapeLot with varietalPurity := 8900 } false == false
-- Hemp: Orobanche note (e).
def hempLot : Analysis := { germination := 8000, purity := 9850, otherCount := 20 }
#guard meetsAnnexII hempDio .certified .variety hempLot false == true
#guard meetsAnnexII hempDio .certified .variety { hempLot with orobanche := 1, orobancheSecondFree := true } false == true
#guard meetsAnnexII hempDio .certified .variety { hempLot with orobanche := 1 } false == false
-- Commercial white mustard: no varietal purity check (Annex II(II)).
#guard meetsAnnexII whiteMustard .commercial .variety { rapeLot with varietalPurity := 5000 } false == true
-- Caraway: Alopecurus myosuroides at most 3, Raphanus at most 10; purity 97 %.
def carawayLot : Analysis := { germination := 7200, purity := 9720, otherCount := 20, alopecurus := 3, raphanus := 10 }
#guard meetsAnnexII caraway .certified .variety carawayLot false == true
#guard meetsAnnexII caraway .certified .variety { carawayLot with alopecurus := 4 } false == false

#guard (seedRow .cannabisSativa false false).otherCount == some 30
#guard (seedRow .papaverSomniferum false false).countOnDoubt == true

/-! ## Art. 5 derogations -/

def guaranteeA : DerogationFacts := ⟨.basicGuaranteed, true, true, true, false, false, false, false⟩
#guard germinationDerogationOk .basic guaranteeA == true
#guard germinationDerogationOk .certified guaranteeA == false
def provisionalB : DerogationFacts := ⟨.provisional, true, true, true, true, true, true, false⟩
#guard germinationDerogationOk .certified1 provisionalB == true
#guard germinationDerogationOk .commercial provisionalB == true
#guard germinationDerogationOk .certified1 { provisionalB with imported := true } == false

/-! ## Annex I -/

-- Sunflower hybrid basic seed: 1 500 m; certified seed 500 m.
#guard isolationOk sunflowerHybrid true 1200 false == false
#guard isolationOk sunflowerHybrid true 1200 true == true
#guard isolationOk sunflowerHybrid false 600 false == true
-- Monoecious hemp basic seed 5 000 m; dioecious hemp 400 m.
#guard isolationOk hempMono true 4000 false == false
#guard isolationOk hempDio true 450 false == true
-- Cotton: CMS hybrids for certified seed 800 m; Gossypium barbadense certified 150 m.
#guard isolationOk cottonCms false 500 false == false
#guard isolationOk cottonBarb false 150 false == true
-- Soya and flax have no isolation distance.
#guard isolationOk soya true 0 false == true

-- Caraway basic seed: 12 off-types on 300 m2 exceed one per 30 m2; fine for certified seed.
def carawayField : FieldFacts := { distance := 400, offTypes := 12, areaM2 := 300, inspections := 1 }
#guard cropOk caraway true carawayField == false
#guard cropOk caraway false carawayField == true
-- Hybrid sunflower certified seed: female line off-types 0.8 % (1 % allowed), two inspections.
def sunField : FieldFacts := { distance := 600, line := .female, lineOffTypes := 80, femaleShedders := 30, inspections := 2, official := false }
#guard cropOk sunflowerHybrid false sunField == true
#guard cropOk sunflowerHybrid false { sunField with inspections := 1 } == false
#guard cropOk sunflowerHybrid false { sunField with femaleShedders := 60 } == false
#guard cropOk sunflowerHybrid true { sunField with distance := 1500 } == false
-- Hybrid rape basic seed: rotation of five years, male sterility 99 %.
def rapeField : FieldFacts := { yearsSinceBrassicaceae := 5, distance := 500, line := .female, lineOffTypes := 15, maleSterility := 9920, inspections := 3 }
#guard cropOk rapeHybridWinter true rapeField == true
#guard cropOk rapeHybridWinter true { rapeField with yearsSinceBrassicaceae := 4 } == false
#guard cropOk rapeHybridWinter true { rapeField with maleSterility := 9850 } == false
#guard cropOk rapeHybridWinter false { rapeField with maleSterility := 9850 } == true
-- Basic seed crops are inspected officially.
#guard cropOk rapeHybridWinter true { rapeField with official := false } == false

/-! ## Annex III -/

-- A 26 250 kg sunflower lot is within 25 t plus 5 %; 26 300 kg is not.
#guard lotWeightOk .helianthusAnnuus 26250 == true
#guard lotWeightOk .helianthusAnnuus 26300 == false
#guard lotWeightOk .papaverSomniferum 10500 == true
#guard sampleOk .linumUsitatissimum 300 == true
#guard sampleOk .linumUsitatissimum 250 == false
#guard (lotRow .brassicaRapa).countSampleG == 70

/-! ## Labels -/

#guard labelColour (.category .basic) == .plain .white
#guard labelColour (.category .certified1) == .plain .blue
#guard labelColour (.category .certified3) == .plain .red
#guard labelColour (.category .commercial) == .plain .brown
#guard labelColour (.category .preBasic) == .plain .whiteVioletLine
#guard labelColour .varietalAssociation == .blueDiagonalGreen
#guard labelColour .notFinallyCertified == .plain .grey
#guard documentColour .varietalAssociation == .blueDiagonalGreen
#guard art21LabelColour true .certified == .plain .blue
#guard documentRequired false false false == true
#guard documentRequired false true false == false
#guard labelDimensionsOk 110 67 == true
#guard labelDimensionsOk 100 67 == false
-- Hybrid sunflower certified seed treated with a solid additive.
#guard (requiredItems .certified true true false).contains .componentName == true
#guard (requiredItems .certified true true false).contains .additive == true
#guard (requiredItems .commercial false false false).contains .regionOfProduction == true
#guard (requiredItems .preBasic false false false).contains .preBasicDescription == true
#guard (requiredItems .certified false false true).contains .associationComposition == true
#guard requiredStatements { gm := true, treated := true } == [.geneticallyModified, .chemicallyTreated]
#guard requiredStatements { art5aBelowGermination := true } == [.germinationNotMet]

/-! ## Arts. 19, 19a and 22 -/

def frenchHarvest : Art19Case := ⟨.basic, .memberState, false, .otherMemberState, true, true⟩
#guard art19Certifiable frenchHarvest == true
#guard art19Certifiable { frenchHarvest with parent := .certified2 } == false
#guard art19Certifiable { frenchHarvest with parentCertifiedIn := .elsewhere } == false
#guard art19Certifiable { frenchHarvest with harvestedIn := .thirdCountry, parentCertifiedIn := .equivalentThirdCountry } == true
#guard art19BasicAuthorised { frenchHarvest with parent := .preBasic } true == true

def association : VarietalAssociation := ⟨true, true, true, 1, 2⟩
#guard associationOk association == true
#guard associationOk { association with maleDressing := 1 } == false

#guard (importParticulars 2500).length == 7
#guard importParticulars 2000 == []

/-! ## Controls and dates -/

#guard checkShareOk 5 100 == true
#guard checkShareOk 4 100 == false
#guard mayActOn .seedTrade false true == true
#guard samplingAllowed true false == false
#guard experimentOk 7 == true
#guard experimentOk 8 == false
#guard entryIntoForce == ⟨2002, 8, 9⟩
#guard readReference "69/208/EEC" == "2002/57/EC"

end EuLaw.Agriculture.OilFibreSeed.Tests
