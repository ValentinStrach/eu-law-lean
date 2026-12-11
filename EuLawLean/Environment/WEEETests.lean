import EuLawLean.Environment.WEEE

/-! Tests for Directive 2012/19/EU (WEEE), consolidated 02012L0019-20240408. -/

namespace EuLaw.Environment.WEEE

open EuLaw.Time

-- Arts. 24 to 26: dates.
#guard entryIntoForce == ⟨2012, 8, 13⟩
#guard transpositionDeadline == ⟨2014, 2, 14⟩
#guard repealOf2002_96 == ⟨2014, 2, 15⟩
#guard reviewDeadline == ⟨2026, 12, 31⟩

-- Art. 16(6): 18 months after 31 December 2024 is Tuesday 30 June 2026.
#guard reportingDeadline [] 2024 == ⟨2026, 6, 30⟩
-- 30 June 2029 is a Saturday: the period ends on Monday 2 July 2029.
#guard reportingDeadline [] 2027 == ⟨2029, 7, 2⟩

-- Art. 2(1): scope regimes.
#guard scopeRegime ⟨2012, 8, 12⟩ == none
#guard scopeRegime ⟨2012, 8, 13⟩ == some .transitional
#guard scopeRegime ⟨2018, 8, 14⟩ == some .transitional
#guard scopeRegime ⟨2018, 8, 15⟩ == some .openScope

-- Annex III: classification.
def fridge : Features := { temperatureExchange := true, maxExternalDimensionMm := 1850 }
def television : Features := { screenSurfaceMm2 := 280000, maxExternalDimensionMm := 730 }
def smartphone : Features := { screenSurfaceMm2 := 9000, itTelecom := true, maxExternalDimensionMm := 150 }
def tablet : Features := { screenSurfaceMm2 := 30000, itTelecom := true, maxExternalDimensionMm := 250 }
def washingMachine : Features := { maxExternalDimensionMm := 850 }
def kettle : Features := { maxExternalDimensionMm := 250 }
def officePrinter : Features := { itTelecom := true, maxExternalDimensionMm := 600 }
def ledBulb : Features := { lamp := true, maxExternalDimensionMm := 110 }
def pvPanel : Features := { maxExternalDimensionMm := 1700 }
#guard classify fridge == .temperatureExchange
#guard classify television == .screens
-- A screen of 90 cm2 is not above 100 cm2: the phone stays in category 6.
#guard classify smartphone == .smallIT
#guard classify tablet == .screens
#guard classify washingMachine == .large
#guard classify kettle == .small
-- IT equipment above 50 cm is large equipment, not category 6.
#guard classify officePrinter == .large
#guard classify ledBulb == .lamps
#guard classify pvPanel == ListedItem.photovoltaicPanel.category
#guard (classify smartphone).number == 6
-- Exactly 50 cm is not "more than 50 cm".
#guard classify { maxExternalDimensionMm := 500 } == .small
#guard classify { maxExternalDimensionMm := 501 } == .large

-- Arts. 2 and 3(1)(a): scope of equipment.
-- C-369/14: a garage-door operator (Annex I, category 6) in the transitional period.
def garageDoorOperator : Equipment := { annexI := some .tools }
#guard inScope ⟨2015, 7, 16⟩ garageDoorOperator
#guard inScope ⟨2019, 1, 1⟩ garageDoorOperator
#guard !inScope ⟨2012, 1, 1⟩ garageDoorOperator
-- Open scope: equipment in no Annex I category comes in on 15 August 2018.
def eBikeCharger : Equipment := {}
#guard !inScope ⟨2018, 8, 14⟩ eBikeCharger
#guard inScope ⟨2018, 8, 15⟩ eBikeCharger
-- Art. 2(4)(a): space equipment leaves scope.
def satelliteSensor : Equipment := { annexI := some .monitoringControl, exclusions := [.space] }
#guard inScope ⟨2016, 1, 1⟩ satelliteSensor
#guard !inScope ⟨2019, 1, 1⟩ satelliteSensor
-- Art. 2(3)(c): filament bulbs are always out.
#guard !inScope ⟨2016, 1, 1⟩ { annexI := some .lighting, exclusions := [.filamentBulb] }
-- Art. 2(4)(d): an electric two-wheeler that is not type-approved is not excluded.
#guard !transportExclusionApplies true false
#guard transportExclusionApplies true true
#guard transportExclusionApplies false true
-- Art. 3(1)(a): 1 200 V is too high for AC but within the DC limit.
#guard !({ voltageRatingV := 1200 } : Equipment).isEEE
#guard ({ voltageRatingV := 1200, current := .direct } : Equipment).isEEE
#guard !({ voltageRatingV := 1600, current := .direct } : Equipment).isEEE
#guard !({ electrical := false } : Equipment).isEEE

-- Art. 3(1)(f): producers.
#guard ({ establishedInMS := true, ownBrandManufacturer := true } : Operator).isProducer
#guard ({ establishedInMS := false, distanceSeller := true } : Operator).isProducer
#guard !({ establishedInMS := true, distanceSeller := true } : Operator).isProducer
#guard ({ establishedInMS := true, importer := true } : Operator).isProducer
-- A lessor who only finances is not a producer.
#guard !({ establishedInMS := true } : Operator).isProducer
-- Art. 3(1)(h).
#guard Source.dualUse.isHousehold
#guard !Source.professional.isHousehold

-- Art. 5(2): take-back.
def bigShop : Shop := { eeeSalesAreaM2 := 400 }
def smallShop : Shop := { eeeSalesAreaM2 := 399 }
def oldPhone : Return := { maxExternalDimensionMm := 150 }
def oldFridge : Return := { maxExternalDimensionMm := 1850, buysNewProduct := true, equivalentType := true }
-- Zero-to-one: a phone at a 400 m2 shop, no purchase needed.
#guard mustTakeBack false bigShop oldPhone
#guard !mustTakeBack false smallShop oldPhone
-- 25 cm qualifies, 25.1 cm does not.
#guard zeroToOne bigShop { maxExternalDimensionMm := 250 }
#guard !zeroToOne bigShop { maxExternalDimensionMm := 251 }
-- A public assessment of equally effective schemes lifts the zero-to-one duty.
#guard !mustTakeBack false { eeeSalesAreaM2 := 2000, alternativeAssessment := true } oldPhone
-- One-to-one: an old fridge against a new one, at any shop.
#guard mustTakeBack false smallShop oldFridge
#guard !mustTakeBack true smallShop oldFridge
#guard !mustTakeBack false smallShop { oldFridge with equivalentType := false }
#guard !mustTakeBack false smallShop { oldFridge with buysNewProduct := false }
-- Art. 5(2)(e): contaminated WEEE may be refused.
#guard !mustTakeBack false bigShop { oldPhone with contaminationRisk := true }
-- Professional WEEE is outside Art. 5(2).
#guard !mustTakeBack false bigShop { oldPhone with source := .professional }
-- Arts. 6(1) and 8(2).
#guard disposalAllowed true true
#guard !disposalAllowed false true

-- Art. 7(1): rules by year.
#guard collectionRule 2015 == .perInhabitant
#guard collectionRule 2016 == .rate45
#guard collectionRule 2018 == .rate45
#guard collectionRule 2019 == .rate2019
-- Placed on the market 100 000 t per year, so 300 000 t over three years (in tonnes here).
def year2020 : CollectionData := ⟨65000, 100000, 100000, 100000, 90000⟩
#guard year2020.pomAverage == 100000
#guard meetsPomRate 6500 year2020
#guard meets2019 year2020
def short2020 : CollectionData := { year2020 with collectedKg := 64999 }
#guard !meetsPomRate 6500 short2020
#guard meetsGeneratedRate 8500 { short2020 with generatedKg := 76000 }
#guard meets2019 { short2020 with generatedKg := 76000 }
#guard !meets2019 short2020
-- 45 % in 2016 to 2018.
#guard meetsPomRate 4500 ⟨45000, 100000, 100000, 100000, 0⟩
#guard !meetsPomRate 4500 ⟨44999, 100000, 100000, 100000, 0⟩
-- Until 2015: 4 kg per inhabitant and the three-year average, whichever is greater.
def nl2015 : PerInhabitantData := ⟨70000000, 17000000, 65000000, 68000000, 70000000⟩
#guard meetsPerInhabitant nl2015
#guard !meetsPerInhabitant { nl2015 with prev3 := 80000000 }
#guard !meetsPerInhabitant { nl2015 with inhabitants := 18000000 }

-- Art. 7(3): derogations.
def plDerogation : Derogation := ⟨4200, ⟨2021, 8, 14⟩⟩
#guard plDerogation.valid
#guard !({ plDerogation with lowerRateBp := 4000 }).valid
#guard !({ plDerogation with lowerRateBp := 4500 }).valid
#guard !({ plDerogation with postponedUntil := ⟨2021, 8, 15⟩ }).valid
def at42 : CollectionData := ⟨42000, 100000, 100000, 100000, 100000⟩
#guard meetsCollectionRate .poland (some plDerogation) 2017 nl2015 at42
#guard !meetsCollectionRate .poland none 2017 nl2015 at42
#guard meetsCollectionRate .poland (some plDerogation) 2020 nl2015 at42
#guard !meetsCollectionRate .poland (some plDerogation) 2021 nl2015 at42
-- Germany cannot use the derogation.
#guard !meetsCollectionRate .germany (some plDerogation) 2017 nl2015 at42
#guard meetsCollectionRate .germany none 2020 nl2015 year2020
#guard derogationEligible .malta
#guard !derogationEligible .estonia

-- Art. 10(2): exports.
#guard countedExports [⟨100, true⟩, ⟨50, false⟩] == 100
#guard totalExports [⟨100, true⟩, ⟨50, false⟩] == 150

-- Annex V: targets by date.
#guard targetOn ⟨2019, 1, 1⟩ (.annexIII .temperatureExchange) == some ⟨some 8500, 8000, .reuseAndRecycled⟩
#guard targetOn ⟨2019, 1, 1⟩ (.annexIII .screens) == some ⟨some 8000, 7000, .reuseAndRecycled⟩
#guard targetOn ⟨2019, 1, 1⟩ (.annexIII .smallIT) == some ⟨some 7500, 5500, .reuseAndRecycled⟩
#guard targetOn ⟨2019, 1, 1⟩ (.annexIII .lamps) == some ⟨none, 8000, .recycled⟩
#guard targetOn ⟨2013, 1, 1⟩ (.annexI .largeHousehold) == some ⟨some 8000, 7500, .recycled⟩
#guard targetOn ⟨2015, 8, 14⟩ (.annexI .itTelecom) == some ⟨some 7500, 6500, .recycled⟩
#guard targetOn ⟨2015, 8, 15⟩ (.annexI .itTelecom) == some ⟨some 8000, 7000, .reuseAndRecycled⟩
#guard targetOn ⟨2016, 1, 1⟩ .gasDischarge == some ⟨none, 8000, .recycled⟩
#guard targetOn ⟨2019, 1, 1⟩ (.annexI .largeHousehold) == none
#guard targetOn ⟨2017, 1, 1⟩ (.annexIII .large) == none
#guard targetOn ⟨2012, 8, 12⟩ (.annexI .medical) == none
-- Art. 11(2): 1 000 t of screens collected.
#guard targetMet (part3 .screens) 1000 800 700
#guard !targetMet (part3 .screens) 1000 800 699
#guard !targetMet (part3 .screens) 1000 799 700
#guard targetMet (part3 .lamps) 1000 0 800

-- Arts. 12 and 13 as amended by Directive 2024/884; C-181/20.
#guard financer true .annexIOther ⟨2005, 8, 13⟩ false == .existingProducersCollectively
#guard financer true .annexIOther ⟨2005, 8, 14⟩ false == .producer
#guard financer false .annexIOther ⟨2000, 1, 1⟩ true == .producersOfNewProducts
#guard financer false .annexIOther ⟨2000, 1, 1⟩ false == .users
-- Photovoltaic panels placed in 2010: no producer duty (C-181/20, point 1).
#guard financer false .photovoltaic ⟨2010, 6, 1⟩ false == .notAllocated
#guard financer true .photovoltaic ⟨2012, 8, 12⟩ false == .notAllocated
#guard financer false .photovoltaic ⟨2012, 8, 13⟩ false == .producer
#guard financer false .openScopeOnly ⟨2018, 8, 14⟩ false == .notAllocated
#guard financer true .openScopeOnly ⟨2018, 8, 15⟩ false == .producer
-- Art. 15(2): marking.
#guard !markRequired .photovoltaic ⟨2011, 1, 1⟩
#guard markRequired .annexIOther ⟨2011, 1, 1⟩

-- Art. 17.
#guard representativeRule true false == .mustAppoint
#guard representativeRule false false == .mayAppoint
#guard representativeRule true true == .notApplicable

end EuLaw.Environment.WEEE
