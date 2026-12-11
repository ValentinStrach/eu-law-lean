import EuLawLean.Agriculture.CerealSeed

/-!
# Tests for the marketing of cereal seed, Directive 66/402/EEC

Realistic cases for the categories per species (Art. 2), the marketing decision (Arts. 3, 3a,
4a, 17), the Annex II standards with the germination derogations (Art. 4(1)), the Annex I
isolation distances, the Annex III lot weights and the label colours (Arts. 10, 13, 14a, 17,
Annex V). Percentages in basis points.
-/

namespace EuLaw.Agriculture.CerealSeed.Tests

open EuLaw.Time
open EuLaw.Agriculture.CerealSeed

/-! ## Scope (Arts. 1a and 18) -/

def sale : Supply := ⟨true, false, false, false, false⟩
def toTestingStation : Supply := ⟨true, true, false, false, false⟩
def toCleaner : Supply := ⟨true, false, true, false, false⟩
def exportSale : Supply := ⟨true, false, false, false, true⟩

#guard inScope sale
#guard !inScope toTestingStation
#guard !inScope toCleaner
#guard !inScope exportSale

/-! ## Categories (Art. 2(1)(C) to (G), Art. 5a) -/

-- Wheat: basic seed, first and second generation, never "certified seed".
#guard available .triticumAestivum .nonHybrid .basic
#guard available .triticumAestivum .nonHybrid .certified1
#guard available .triticumAestivum .nonHybrid .certified2
#guard !available .triticumAestivum .nonHybrid .certified
-- Hybrid wheat: basic seed (Art. 2(1)(Ca)) and certified seed (Art. 2(1)(E)).
#guard available .triticumAestivum .simpleHybrid .basic
#guard available .triticumAestivum .simpleHybrid .certified
#guard !available .triticumAestivum .simpleHybrid .certified1
-- Rye: basic and certified seed, hybrids included.
#guard available .secaleCereale .nonHybrid .certified
#guard available .secaleCereale .otherHybrid .certified
#guard !available .secaleCereale .nonHybrid .certified2
-- Canary grass: no hybrids (Art. 2(1b)).
#guard available .phalarisCanariensis .nonHybrid .certified
#guard !available .phalarisCanariensis .simpleHybrid .basic
-- Maize: inbred lines and simple hybrids as basic seed; double hybrids only as certified seed.
#guard available .zeaMays .inbredLine .basic
#guard !available .zeaMays .inbredLine .certified
#guard available .zeaMays .simpleHybrid .basic
#guard !available .zeaMays .otherHybrid .basic
#guard available .zeaMays .otherHybrid .certified
#guard !available .zeaMays .nonHybrid .certified1
-- Sudan grass: basic and certified seed.
#guard available .sorghumSudanense .nonHybrid .basic
#guard available .sorghumSudanense .nonHybrid .certified
-- Art. 5a: barley C2 can be excluded; triticale C2 cannot.
#guard !certifiable .hordeumVulgare .nonHybrid true .certified2
#guard certifiable .hordeumVulgare .nonHybrid true .certified1
#guard certifiable .triticosecale .nonHybrid true .certified2
#guard certifiable .hordeumVulgare .nonHybrid false .certified2

/-! ## Marketing decision (Arts. 3, 3a, 4a, 14a, 17) -/

def c2Barley : MarketingCase :=
  { supply := sale, species := .hordeumVulgare, variety := .nonHybrid,
    category := some .certified2, preBasicPackedLabelled := false, asGrownForProcessing := false,
    identityEnsured := false, varietyListed := true, art4aScientific := false,
    art4aTrial := false, catalogueApplication := false, gm := false, gmMeasures := false,
    art17Decision := false }

def ryeAsC1 : MarketingCase := { c2Barley with species := .secaleCereale, category := some .certified1 }
def unlistedBarley : MarketingCase := { c2Barley with varietyListed := false }
def trialBarley : MarketingCase :=
  { c2Barley with varietyListed := false, category := none, art4aTrial := true, catalogueApplication := true }
def trialNoApplication : MarketingCase := { trialBarley with catalogueApplication := false }
def gmTrial : MarketingCase := { trialBarley with gm := true }
def gmTrialMeasures : MarketingCase := { gmTrial with gmMeasures := true }
def preBasicOat : MarketingCase :=
  { c2Barley with species := .avenaSativa, category := some .preBasic, preBasicPackedLabelled := true }
def preBasicUnlabelled : MarketingCase := { preBasicOat with preBasicPackedLabelled := false }
def asGrown : MarketingCase :=
  { c2Barley with category := none, asGrownForProcessing := true, identityEnsured := true }
def asGrownMixed : MarketingCase := { asGrown with identityEnsured := false }
def farmSaved : MarketingCase := { c2Barley with category := none }
def shortage : MarketingCase := { unlistedBarley with art17Decision := true }

#guard verdict c2Barley == .permitted .art3Certified
#guard verdict ryeAsC1 == .prohibited .categoryNotAvailable
#guard verdict unlistedBarley == .prohibited .varietyNotListed
#guard verdict trialBarley == .permitted .art4aTrial
#guard verdict trialNoApplication == .prohibited .notCertified
#guard verdict gmTrial == .prohibited .notCertified
#guard verdict gmTrialMeasures == .permitted .art4aTrial
#guard verdict preBasicOat == .permitted .art3aPreBasic
#guard verdict preBasicUnlabelled == .prohibited .preBasicConditions
#guard verdict asGrown == .permitted .art3aProcessing
#guard verdict asGrownMixed == .prohibited .identityNotEnsured
#guard verdict farmSaved == .prohibited .notCertified
#guard verdict shortage == .permitted .art17Supply
#guard verdict { c2Barley with supply := exportSale } == .outOfScope

/-! ## Variety acceptance (Directive 2002/53/EC, reused) -/

-- Accepted on 15 March 2020: listed until 31 December 2030.
def wheatExpiry : Date := VarietiesCatalogue.expiry ⟨2020, 3, 15⟩
#guard wheatExpiry == ⟨2030, 12, 31⟩
#guard varietyListedOn wheatExpiry false none ⟨2030, 12, 31⟩
#guard !varietyListedOn wheatExpiry false none ⟨2031, 1, 2⟩
-- A sell-off period granted to 30 June 2032 keeps seed marketable in 2032.
#guard varietyListedOn wheatExpiry false (some ⟨2032, 6, 30⟩) ⟨2032, 5, 1⟩
#guard !varietyListedOn wheatExpiry true (some ⟨2032, 6, 30⟩) ⟨2030, 5, 1⟩

/-! ## Annex II(2) -/

#guard (annexIIRow .triticumAestivum .basic false).minPurity == 9900
#guard (annexIIRow .triticumAestivum .certified1 false).minPurity == 9800
#guard (annexIIRow .zeaMays .certified false).minGermination == 9000
#guard (annexIIRow .avenaNuda .basic false).minGermination == 7500
#guard (annexIIRow .oryzaSativa .certified2 false).maxOtherSpecies == some 15
#guard (annexIIRow .hordeumVulgare .certified2 true).minGermination == 7500

-- A wheat C1 lot: 92 % germination, 98.6 % purity, 6 other seeds of which 3 other cereals.
def wheatLot : LotAnalysis := ⟨9200, 9860, 6, 0, 3, 3, 0, 0, 0, none, none⟩
#guard annexIIOk .triticumAestivum .certified1 false .none false wheatLot
-- Same lot is too impure for basic seed (99 %).
#guard !annexIIOk .triticumAestivum .basic false .none false wheatLot

-- Basic seed with 2 other cereal seeds: rejected, unless a second sample is free (note (b)).
def basicTwoCereals : LotAnalysis := ⟨9000, 9950, 2, 0, 2, 0, 0, 0, 0, none, none⟩
def basicTwoCerealsRetest : LotAnalysis := { basicTwoCereals with secondOtherCereals := some 0 }
#guard !annexIIOk .triticumAestivum .basic false .none false basicTwoCereals
#guard annexIIOk .triticumAestivum .basic false .none false basicTwoCerealsRetest

-- One wild oat seed: rejected, unless a second sample is free (note (c)).
def oneWildOat : LotAnalysis := ⟨9000, 9900, 1, 0, 0, 0, 1, 0, 0, none, none⟩
def oneWildOatRetest : LotAnalysis := { oneWildOat with secondWildOats := some 0 }
#guard !annexIIOk .hordeumVulgare .certified2 false .none false oneWildOat
#guard annexIIOk .hordeumVulgare .certified2 false .none false oneWildOatRetest

-- Basic barley with 80 % germination: only under Art. 4(1)(a), and never if imported.
def lowGermBasic : LotAnalysis := ⟨8000, 9950, 1, 0, 0, 1, 0, 0, 0, none, none⟩
#guard !annexIIOk .hordeumVulgare .basic false .none false lowGermBasic
#guard annexIIOk .hordeumVulgare .basic false .art4_1a false lowGermBasic
#guard !annexIIOk .hordeumVulgare .basic false .art4_1a true lowGermBasic
#guard !annexIIOk .hordeumVulgare .certified1 false .art4_1a false lowGermBasic
-- Naked barley certified seed at 80 % passes under note (d).
#guard annexIIOk .hordeumVulgare .certified1 true .none false lowGermBasic

-- Maize on a provisional analysis (Art. 4(1)(b)).
def maizeProvisional : LotAnalysis := ⟨8600, 9900, 0, 0, 0, 0, 0, 0, 0, none, none⟩
#guard !annexIIOk .zeaMays .certified false .none false maizeProvisional
#guard annexIIOk .zeaMays .certified false .art4_1b false maizeProvisional
#guard !annexIIOk .sorghumBicolor .certified false .art4_1b false { maizeProvisional with germination := 7000 }
-- Column 4 is 0 for maize and Sorghum spp.: one seed of another species fails the lot.
#guard (annexIIRow .zeaMays .basic false).maxOtherSpecies == some 0
#guard (annexIIRow .sorghumSudanense .certified false).maxOtherSpecies == some 0
#guard !annexIIOk .zeaMays .certified false .none false { maizeProvisional with germination := 9500, otherSpecies := 1 }

-- Rice C1 with 2 red seeds (column 5) and 3 Panicum seeds (column 10).
def riceLot : LotAnalysis := ⟨8500, 9850, 6, 2, 0, 0, 0, 0, 3, none, none⟩
#guard annexIIOk .oryzaSativa .certified1 false .none false riceLot
#guard !annexIIOk .oryzaSativa .basic false .none false riceLot

/-! ## Annex II(1) and (4) -/

#guard minVarietalPurity .triticumAestivum .nonHybrid false .basic == some 9990
#guard minVarietalPurity .triticosecale .nonHybrid false .certified2 == some 9800
#guard minVarietalPurity .hordeumVulgare .simpleHybrid true .certified == some 8500
#guard minVarietalPurity .avenaSativa .simpleHybrid false .certified == some 9000
#guard minVarietalPurity .zeaMays .nonHybrid false .basic == none
#guard fungusOk false false 3 none
#guard !fungusOk false false 4 none
#guard fungusOk true false 5 (some 4)
#guard !fungusOk true false 5 none
#guard !fungusOk true true 2 none

/-! ## Annex I -/

#guard isolationDistance .secaleCereale .nonHybrid false false true == some 300
#guard isolationDistance .secaleCereale .simpleHybrid true false true == some 1000
#guard isolationDistance .secaleCereale .simpleHybrid false false true == some 600
#guard isolationDistance .sorghumBicolor .nonHybrid false true true == some 800
#guard isolationDistance .zeaMays .simpleHybrid false false false == some 200
#guard isolationDistance .triticumAestivum .simpleHybrid true false true == some 300
#guard isolationDistance .hordeumVulgare .simpleHybrid true false false == some 50
#guard isolationDistance .triticumAestivum .nonHybrid false false true == none
#guard isolationOk (some 200) 150 true
#guard !isolationOk (some 200) 150 false
#guard minFieldInspections .zeaMays .simpleHybrid == 3
#guard minFieldInspections .zeaMays .nonHybrid == 1
#guard minFieldInspections .triticumAestivum .nonHybrid == 1

/-! ## Annex III -/

#guard (annexIII .triticumAestivum false).maxLotKg == 30000
#guard (annexIII .zeaMays true).minSampleG == 250
#guard lotWeightOk .triticumAestivum false 31500
#guard !lotWeightOk .triticumAestivum false 31600
#guard !lotWeightOk .phalarisCanariensis false 10600

/-! ## Labels -/

#guard labelColour (.category .basic) == .white
#guard labelColour (.category .certified1) == .blue
#guard labelColour (.category .certified2) == .red
#guard labelColour .mixture == .green
#guard labelColour (.category .preBasic) == .whiteVioletLine
#guard labelColour .notFinallyCertified == .grey
#guard art17LabelColour false .certified2 == .brown
#guard art17LabelColour true .certified2 == .red
#guard documentColour (.category .certified2) == .red
#guard labelDimensionsOk 110 67
#guard !labelDimensionsOk 105 70
#guard requiredStatements ⟨true, true, false, false, false⟩ == [.germinationNotMet, .geneticallyModified]

/-! ## Other rules -/

#guard officialShareOk 5 100
#guard !officialShareOk 4 100
#guard mixtureMarketable false false [true, true]
#guard !mixtureMarketable true false [true, true]
#guard !experimentDurationOk 8
#guard art15Certifiable ⟨true, .certified1, .equivalentThirdCountry, false, true, true⟩
#guard !art15Certifiable ⟨false, .basic, .other, false, true, true⟩
#guard art15BasicPossible ⟨false, .preBasic, .memberState, false, true, true⟩ true
#guard importParticularsRequired true 2500
#guard !importParticularsRequired true 2000
#guard decide (art14Deadline < generalDeadline)
#guard releasable .sorghumSudanense false
#guard !releasable .triticumAestivum false

end EuLaw.Agriculture.CerealSeed.Tests
