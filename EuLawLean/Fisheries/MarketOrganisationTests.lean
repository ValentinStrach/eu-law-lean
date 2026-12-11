import EuLawLean.Fisheries.MarketOrganisation

/-!
# Tests for Regulation (EU) No 1379/2013 (CMO in fishery and aquaculture products)

Realistic cases for `EuLaw.Fisheries.MarketOrganisation`.
-/

namespace EuLaw.Fisheries.MarketOrganisation.Tests

open EuLaw.Time EuLaw.Fisheries.MarketOrganisation

-- Art. 49: dates
#guard inForce == ⟨2013, 12, 29⟩
#guard Part.other.applies ⟨2014, 1, 1⟩
#guard !Part.other.applies ⟨2013, 12, 31⟩
#guard !Part.chapterIV.applies ⟨2014, 12, 12⟩
#guard Part.chapterIV.applies ⟨2014, 12, 13⟩
#guard Part.art45.applies ⟨2015, 1, 1⟩

-- Annex I headings
#guard headingPoint 302 == some .a
#guard headingPoint 305 == some .b
#guard headingPoint 307 == some .c
#guard headingPoint 1604 == some .h
#guard headingPoint 1902 == none
#guard AnnexIPoint.e.consumerInfo
#guard !AnnexIPoint.d.consumerInfo

-- Art. 7, 14: recognition of a Breton fishery producer organisation
def goodRules : InternalRules := { membersComply := true, nonDiscrimination := true, contributions := true, democratic := true, penalties := true, membershipRules := true, accountingRules := true }
def bretonObjectives : Objectives := { fisheryCore := true, aquacultureCore := false, extra := [.marketing, .stabilising] }
def bretonPO : POApplication := { producerInitiative := true, kind := .fishery, rules := goodRules, economicallyActive := true, seatInMemberState := true, objectives := bretonObjectives, competitionRules := true, noAbuse := true, disclosure := true }
def oneExtra : POApplication := { bretonPO with objectives := { bretonObjectives with extra := [.marketing, .marketing] } }
def jointMissingAqua : POApplication := { bretonPO with kind := .joint }
def noDemocracy : POApplication := { bretonPO with rules := { goodRules with democratic := false } }

#guard bretonPO.mayRecognise
#guard oneExtra.objectives.extraCount == 1
#guard !oneExtra.mayRecognise
#guard !jointMissingAqua.mayRecognise
#guard !noDemocracy.mayRecognise
#guard poDeemed ⟨2005, 6, 1⟩
#guard !poDeemed ⟨2013, 12, 29⟩

-- Art. 8
#guard POMeasure.fisheryStorage.availableTo .fishery
#guard !POMeasure.fisheryStorage.availableTo .aquaculture
#guard POMeasure.aquacultureStorage.availableTo .joint
#guard !POMeasure.planAquaculture.availableTo .fishery

-- Art. 16: inter-branch organisation
def iboApp : IBOApplication := { onTerritory := true, rules := goodRules, significantProduction := true, significantProcessing := false, significantMarketing := true, engagedItself := false, seatInMemberState := true, capable := true, consumerInterest := true, hindersCMO := false, competitionRules := true }
def iboNoDownstream : IBOApplication := { iboApp with significantMarketing := false }

#guard iboApp.mayRecognise
#guard !iboNoDownstream.mayRecognise
#guard iboStanding (some ⟨2010, 3, 1⟩) iboNoDownstream == .deemed
#guard iboStanding (some ⟨2014, 3, 1⟩) iboNoDownstream == .notRecognisable
#guard iboStanding none iboApp == .mayBeRecognised

-- Arts. 9, 18, 19
#guard associationMayBeEstablished [true, true]
#guard !associationMayBeEstablished [true, false]
#guard !associationMayBeEstablished []
#guard multinational [5, 5, 12]
#guard !multinational [5, 5]
#guard mayWithdrawRecognition false true
#guard !mayWithdrawRecognition true true

-- Art. 22: extension of rules of a fishery PO
def ext : POExtension := { kind := .fishery, farmedProduct := false, established := ⟨2020, 3, 1⟩, applied := ⟨2026, 2, 1⟩, shareBp := 5600, smallScaleRepresented := true, measures := [.adjustProduction, .planFishing], competitionRules := true, start := ⟨2026, 4, 1⟩, expiry := ⟨2027, 1, 1⟩ }
def extLowShare : POExtension := { ext with shareBp := 5400 }
def extAqua : POExtension := { ext with kind := .aquaculture, farmedProduct := true, shareBp := 4100, measures := [.planAquaculture] }
def extTooShort : POExtension := { ext with expiry := ⟨2026, 5, 20⟩ }
def extTooLong : POExtension := { ext with expiry := ⟨2027, 4, 2⟩ }
def extTwelveMonths : POExtension := { ext with expiry := ⟨2027, 4, 1⟩ }
def extYoung : POExtension := { ext with established := ⟨2025, 6, 1⟩ }
def extStorage : POExtension := { ext with measures := [.fisheryStorage] }
def extWrongKind : POExtension := { ext with measures := [.planAquaculture] }

#guard ext.eligible
#guard !extLowShare.eligible
#guard extAqua.eligible
#guard !extTooShort.eligible
#guard !extTooLong.eligible
#guard extTwelveMonths.eligible
#guard !extYoung.eligible
#guard !extStorage.eligible
#guard !extWrongKind.eligible
#guard poThresholdBp .joint true == 4000
#guard poThresholdBp .joint false == 5500

-- Art. 23: extension of rules of an inter-branch organisation
def iboExt : IBOExtension := { productionBp := 7000, processingBp := 6600, marketingBp := 1000, measures := [.standardContracts, .quality], noDamage := true, start := ⟨2026, 1, 1⟩, expiry := ⟨2029, 1, 1⟩ }
#guard iboExt.eligible
#guard !({ iboExt with expiry := ⟨2029, 1, 2⟩ } : IBOExtension).eligible
#guard !({ iboExt with processingBp := 6499 } : IBOExtension).eligible
#guard !({ iboExt with measures := [.controlMembers] } : IBOExtension).eligible
#guard coversTwoOfThree 1000 6500 6500

-- Art. 24
#guard liabilityLawful 30000 30000
#guard !liabilityLawful 30001 30000

-- Art. 25(3): receipt on Saturday 28 February 2026; one month later is Saturday 28 March,
-- so the deadline moves to Monday 30 March (Reg 1182/71 Art. 3(4))
def receipt : Date := ⟨2026, 2, 28⟩
#guard decisionDeadline [] receipt == (⟨2026, 3, 30⟩ : Date).toDays
#guard authorisation [] receipt ⟨2026, 3, 20⟩ none == .pending
#guard authorisation [] receipt ⟨2026, 3, 31⟩ none == .authorised
#guard authorisation [] receipt ⟨2026, 4, 10⟩ (some (⟨2026, 3, 30⟩, false)) == .refused
#guard authorisation [] receipt ⟨2026, 4, 10⟩ (some (⟨2026, 3, 31⟩, false)) == .authorised
#guard authorisation [] receipt ⟨2026, 3, 10⟩ (some (⟨2026, 3, 5⟩, true)) == .authorised
#guard authorisation [] receipt ⟨2026, 3, 4⟩ (some (⟨2026, 3, 5⟩, false)) == .pending

-- Art. 25(4)
#guard continuationOk ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ false
#guard !continuationOk ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ false
#guard !continuationOk ⟨2027, 4, 1⟩ ⟨2027, 2, 1⟩ true

-- Art. 28
def plan : ProductionMarketingPlan := { coversMainSpecies := true, productionProgramme := true, marketingStrategy := true, contributionMeasures := true, anticipatoryMeasures := true, penalties := true, undersizedSafeguard := true }
#guard plan.complete
#guard !({ plan with undersizedSafeguard := false } : ProductionMarketingPlan).complete

-- Art. 30: frozen plaice (Annex II) not sold at the trigger price
def plaice : StorageOperation := { annexII := true, point := some .a, cnHeading := 302, emffConditions := true, placedByPO := true, bestOfferCents := some 90, triggerCents := 100, standardApplies := true, meetsStandard := true, fitForHumanConsumption := true, method := some .freezing, aquaculture := false, storedAlive := false, reintroduced := true, stored := ⟨2026, 3, 1⟩, released := ⟨2026, 3, 6⟩ }
def plaiceFourDays : StorageOperation := { plaice with released := ⟨2026, 3, 5⟩ }
def plaiceBuyer : StorageOperation := { plaice with bestOfferCents := some 100 }
def turbotFresh : StorageOperation := { plaice with annexII := false }
def frozenNotAnnexII : StorageOperation := { plaice with annexII := false, cnHeading := 303 }
def liveBream : StorageOperation := { plaice with aquaculture := true, storedAlive := true }
def noProcess : StorageOperation := { plaice with method := none }

#guard plaice.eligible
#guard !plaiceFourDays.eligible
#guard !plaiceBuyer.eligible
#guard turbotFresh.eligible
#guard !frozenNotAnnexII.eligible
#guard !liveBream.eligible
#guard !noProcess.eligible

-- Art. 31(2): 2023: 2.00 EUR x 100 kg, 2024: 2.50 x 100, 2025: 3.00 x 200; average 2.625,
-- 80 % = 2.10 EUR; the 2022 record is outside the reference period
def prices : List PriceRecord := [⟨2022, 900, 1000⟩, ⟨2023, 200, 100⟩, ⟨2024, 250, 100⟩, ⟨2025, 300, 200⟩]
#guard refQuantity 2026 prices == 400
#guard refValue 2026 prices == 105000
#guard triggerPriceOk 2026 prices 210
#guard !triggerPriceOk 2026 prices 211
#guard !triggerPriceOk 2030 prices 0

-- Arts. 34 and 47(2): North Sea cod, MCRS 35 cm
def smallCod : Lot := { point := .a, standardLaidDown := true, meetsStandard := true, mcrs := EuLaw.Fisheries.TechnicalMeasures.mcrs { waters := .northSea } .cod, measured := [(.totalLength, 340)] }
def bigCod : Lot := { smallCod with measured := [(.totalLength, 420)] }
def offGradeCod : Lot := { bigCod with meetsStandard := false }
#guard !smallCod.forHumanConsumption
#guard smallCod.useAllowed .fishMeal
#guard smallCod.useAllowed .petFood
#guard bigCod.forHumanConsumption
#guard !offGradeCod.useAllowed .directHumanConsumption
#guard offGradeCod.useAllowed .cosmetics

-- Art. 35: consumer information
def national : List (String × String) := [("Atlantic cod", "Gadus morhua"), ("Skipjack tuna", "Katsuwonus pelamis"), ("Atlantic salmon", "Salmo salar"), ("Blue mussel", "Mytilus edulis"), ("Gilthead seabream", "Sparus aurata")]

def codBatch : Batch := { method := .caught, provenance := .sea 27 "27.4", gear := some .trawls, quantityKg := 600 }
def cod : Offer := { point := .a, designation := "Atlantic cod", scientificName := "Gadus morhua", batches := [codBatch], defrosted := false, prepacked := false, buyer := .finalConsumer, date := ⟨2026, 5, 4⟩, labelledOn := ⟨2026, 5, 4⟩ }
def codLabel : FishLabel := { designation := some "Atlantic cod", scientificName := some "Gadus morhua", methods := [.caught], area := some (.faoSubArea "27.4" true), gears := [.trawls] }
def codLabelArea27 : FishLabel := { codLabel with area := some (.faoArea 27) }
def codLabelNoFriendlyName : FishLabel := { codLabel with area := some (.faoSubArea "27.4" false) }
def codLabelNoGear : FishLabel := { codLabel with gears := [] }
def codLabelUnlisted : FishLabel := { codLabel with designation := some "Cabillaud royal" }

#guard cod.art35Applies none
#guard mayOffer none national cod codLabel false
#guard !mayOffer none national cod codLabelArea27 false
#guard !mayOffer none national cod codLabelNoFriendlyName false
#guard !mayOffer none national cod codLabelNoGear false
#guard !mayOffer none national cod codLabelUnlisted false
#guard !mayOffer none national cod codLabel true
#guard mayOffer none national cod { codLabel with durabilityShown := true } true

-- Skipjack from the Western Central Pacific (FAO 71): the area name suffices
def skipjack : Offer := { cod with designation := "Skipjack tuna", scientificName := "Katsuwonus pelamis", batches := [{ method := .caught, provenance := .sea 71 "71", gear := some .surroundingLiftNets, quantityKg := 900 }] }
def skipjackLabel : FishLabel := { designation := some "Skipjack tuna", scientificName := some "Katsuwonus pelamis", methods := [.caught], area := some (.faoArea 71), gears := [.surroundingLiftNets] }
#guard mayOffer none national skipjack skipjackLabel false
-- A caught batch with a farming provenance is inconsistent (Art. 35(1)(b), 38(1))
#guard !mayOffer none national { skipjack with batches := [{ method := .caught, provenance := .farmed 0 [⟨"PH", ⟨2025, 1, 1⟩, ⟨2025, 6, 1⟩, 1000⟩] false, gear := some .surroundingLiftNets, quantityKg := 900 }] } { skipjackLabel with area := some (.country "PH") } false

-- Defrosted cod: indication needed, unless defrosted before smoking (exception (d))
def defrostedCod : Offer := { cod with defrosted := true }
def smokedCod : Offer := { cod with defrosted := true, defrostException := some .beforeProcessing, point := .b }
#guard !mayOffer none national defrostedCod codLabel false
#guard mayOffer none national defrostedCod { codLabel with defrostedShown := true } false
#guard mayOffer none national smokedCod codLabel false

-- Scope: preserved tuna, business buyers, dates, Mayotte, small direct sales
#guard !({ cod with point := .h } : Offer).art35Applies none
#guard !({ cod with buyer := .business } : Offer).art35Applies none
#guard ({ cod with buyer := .massCaterer } : Offer).art35Applies none
#guard !({ cod with date := ⟨2014, 6, 1⟩, labelledOn := ⟨2014, 6, 1⟩ } : Offer).art35Applies none
#guard !({ cod with date := ⟨2015, 2, 1⟩, labelledOn := ⟨2014, 11, 30⟩ } : Offer).art35Applies none
#guard !({ cod with mayotte := true, date := ⟨2021, 12, 31⟩ } : Offer).art35Applies none
#guard ({ cod with mayotte := true, date := ⟨2022, 1, 1⟩ } : Offer).art35Applies none
#guard ({ cod with mayotte := true, date := ⟨2021, 6, 1⟩, buyer := .massCaterer } : Offer).art35Applies none
#guard !({ cod with directFromVesselCents := some 3000 } : Offer).art35Applies (some 5000)
#guard ({ cod with directFromVesselCents := some 6000 } : Offer).art35Applies (some 5000)
#guard ({ cod with directFromVesselCents := some 3000 } : Offer).art35Applies none

-- Art. 35(2): billboards only for non-prepacked products
#guard mayOffer none national cod { codLabel with viaBillboard := true } false
#guard !mayOffer none national { cod with prepacked := true } { codLabel with viaBillboard := true } false

-- Art. 35(3): mixed product from two areas, 600 kg from 27.4 and 400 kg from 27.7
def mixedCod : Offer := { cod with batches := [codBatch, { codBatch with provenance := .sea 27 "27.7", quantityKg := 400 }] }
#guard mayOffer none national mixedCod { codLabel with otherAreasNote := true } false
#guard !mayOffer none national mixedCod codLabel false
#guard !mayOffer none national mixedCod { codLabel with area := some (.faoSubArea "27.7" true), otherAreasNote := true } false

-- Art. 35(3): same species, caught and farmed
def bream : Offer := { cod with designation := "Gilthead seabream", scientificName := "Sparus aurata", batches := [{ method := .farmed, provenance := .farmed 2 [⟨"GR", ⟨2025, 1, 1⟩, ⟨2026, 3, 1⟩, 400⟩] false, gear := none, quantityKg := 500 }, { method := .caught, provenance := .sea 37 "37.3.1", gear := some .hooksLines, quantityKg := 50 }] }
def breamLabel : FishLabel := { designation := some "Gilthead seabream", scientificName := some "Sparus aurata", methods := [.farmed, .caught], area := some (.country "GR"), otherAreasNote := true, gears := [.hooksLines] }
#guard mayOffer none national bream breamLabel false
#guard !mayOffer none national bream { breamLabel with methods := [.farmed] } false
#guard !mayOffer none national bream { breamLabel with otherAreasNote := false } false

-- Art. 38(1)(c): salmon reared one year in Norway (4 kg) then 200 days in Scotland (0.5 kg)
def salmonStages : List RearingStage := [⟨"NO", ⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, 4000⟩, ⟨"UK", ⟨2025, 1, 1⟩, ⟨2025, 7, 20⟩, 500⟩]
#guard qualifyingCountry 100 salmonStages false "NO"
#guard !qualifyingCountry 100 salmonStages false "UK"
-- Mussels: most weight and time in Ireland, final seven months in the Netherlands
def musselStages : List RearingStage := [⟨"IE", ⟨2024, 4, 1⟩, ⟨2025, 6, 1⟩, 10⟩, ⟨"NL", ⟨2025, 6, 1⟩, ⟨2026, 1, 1⟩, 5⟩]
#guard qualifyingCountry 0 musselStages true "IE"
#guard qualifyingCountry 0 musselStages true "NL"
#guard !qualifyingCountry 0 musselStages false "NL"
#guard areaOk (.farmed 0 musselStages true) (.country "NL")
#guard !areaOk (.farmed 0 musselStages true) (.country "FR")
#guard areaOk (.freshwater "Lough Neagh" "UK") (.waterBody "Lough Neagh" "UK")

-- Annex III and Art. 39
#guard gearCategoryOf "OTB" == some .trawls
#guard gearCategoryOf "FPO" == some .potsTraps
#guard gearCategoryOf "XYZ" == none
#guard Method.farmed.words == "farmed"
#guard VoluntaryItem.ok cod codLabel { kind := .gearDetail "OTB", clear := true, verifiable := true, encroaches := false }
#guard !VoluntaryItem.ok cod codLabel { kind := .gearDetail "PS", clear := true, verifiable := true, encroaches := false }
#guard !VoluntaryItem.ok cod codLabel { kind := .environmental, clear := true, verifiable := false, encroaches := false }
#guard !VoluntaryItem.ok cod codLabel { kind := .catchDate, clear := true, verifiable := true, encroaches := true }
#guard VoluntaryItem.ok bream breamLabel { kind := .flagState, clear := true, verifiable := true, encroaches := false }
#guard !VoluntaryItem.ok { bream with batches := bream.batches.take 1 } breamLabel { kind := .flagState, clear := true, verifiable := true, encroaches := false }
#guard fishDesignationAllowed false

-- Art. 35 with Regulation 1169/2011: prepacked, chilled cod fillets
def codFood : EuLaw.Food.FoodInformation.Food := { name := "Atlantic cod fillets", ingredients := [{ name := "cod", allergen := some .fish }], ingredientListExempt := true, nameRefersTo := [.fish], largestSurface := 20000, netQuantity := 400, highlyPerishable := true }
def codFoodLabel : EuLaw.Food.FoodInformation.Label := { shown := codFood.required, xHeight := 120 }
def prepackedCod : Offer := { cod with prepacked := true }
#guard durabilityRequired prepackedCod codFood
#guard !mayOfferPrepacked none national prepackedCod codLabel codFood codFoodLabel
#guard mayOfferPrepacked none national prepackedCod { codLabel with durabilityShown := true } codFood codFoodLabel
#guard !mayOfferPrepacked none national prepackedCod { codLabel with durabilityShown := true } codFood { codFoodLabel with xHeight := 80 }

-- Art. 41
#guard POAgreement.exempt { necessary := true, identicalPrices := false, partitions := false, excludesCompetition := false, eliminatesCompetition := false }
#guard !IBOAgreement.exempt { necessary := true, fixedPrice := true, partitions := false, discriminates := false, eliminatesCompetition := false, unnecessaryRestriction := false }

end EuLaw.Fisheries.MarketOrganisation.Tests
