import EuLawLean.Food.HygieneAnimalOrigin

/-!
# Tests for Regulation (EC) No 853/2004

Realistic cases for Arts. 1, 3, 4, 5, 6 and Annexes II and III (Sections V and IX).
-/

namespace EuLaw.Food.HygieneAnimalOriginTests

open EuLaw.Time EuLaw.Food.HygieneAnimalOrigin

-- Art. 1(3)(a): a family keeping hens for its own eggs is outside the Regulation.
#guard applies { exclusion := some .privatePrimaryProduction } = false
-- Art. 1(3)(e): a hunter selling a few hares to the village butcher.
#guard applies { exclusion := some .hunterSmallGame } = false
-- Art. 1(5)(a): a butcher selling only to consumers.
#guard applies { retail := true } = false
-- Art. 1(5)(b): a butcher supplying a restaurant chain's central kitchen.
#guard applies { retail := true, suppliesOtherEstablishment := true } = true
-- Art. 1(5)(b)(ii): marginal, localised supply to a neighbouring shop.
#guard applies { retail := true, suppliesOtherEstablishment := true, marginalRetailToRetail := true } = false
-- Art. 1(5)(b)(i): a retail cold store supplying other shops: temperature rules only.
#guard temperatureRulesOnly { retail := true, suppliesOtherEstablishment := true, storageOrTransportOnly := true } = true
-- Art. 1(5)(c): a Member State extends the Regulation to consumer retail.
#guard applies { retail := true, nationalExtension := true } = true
-- Art. 1(2): a pizza with ham (composite product).
#guard applies { compositeProduct := true } = false
-- A dairy plant.
#guard applies {} = true

-- Art. 3(2): carcase washing.
#guard decontaminationAllowed .potableWater false false = true
#guard decontaminationAllowed .cleanWater false false = false
#guard decontaminationAllowed .cleanWater true false = true
#guard decontaminationAllowed .approvedSubstance false true = true
#guard decontaminationAllowed .otherSubstance true true = false

-- Art. 4(2): a cheese dairy needs approval; a honey packer does not; a dry store of canned
-- meat does not; a cold store of fish does.
def dairy : Establishment := ⟨[.milkAndDairy], [.handling], true, true⟩
def honeyPacker : Establishment := ⟨[.otherAnimalOrigin], [.handling], true, true⟩
def dryStore : Establishment := ⟨[.meatProducts], [.ambientStorage, .transport], true, true⟩
def fishColdStore : Establishment := ⟨[.fisheryProducts], [.coldStorage], true, true⟩
def farmShop : Establishment := ⟨[.eggs], [.primaryProduction, .retailExempt], true, true⟩
#guard needsApproval dairy = true
#guard needsApproval honeyPacker = false
#guard needsApproval dryStore = false
#guard needsApproval fishColdStore = true
#guard needsApproval farmShop = false

-- Art. 4(3), (4): approval status.
#guard mayOperate dairy .none = false
#guard mayOperate dairy .conditional = true
#guard mayOperate dairy .full = true
#guard mayOperate dairy .conditionalLapsed = false
#guard mayOperate dairy .withdrawn = false
#guard mayOperate honeyPacker .none = true
#guard mayOperate { honeyPacker with registered := false } .none = false
#guard mayOperate { dairy with meetsRequirements := false } .full = false

-- Art. 4(1) with Art. 14 of 178/2002: spoiled cheese from an approved dairy.
#guard mayPlaceOnMarket dairy .full ⟨false, true⟩ = false
#guard mayPlaceOnMarket dairy .full ⟨false, false⟩ = true

-- Annex II Section I: identification marks.
def frenchMark : IdMark := ⟨.code "FR", "29.019.001", true, some "CE", true⟩
def germanMark : IdMark := ⟨.code "DE", "BY 12345", true, some "EG", true⟩
def irishMark : IdMark := ⟨.code "IE", "1234", true, some "EC", true⟩
def nzMark : IdMark := ⟨.fullName "New Zealand", "ME 42", false, none, true⟩
def nzMarkEU : IdMark := ⟨.fullName "New Zealand", "ME 42", true, some "EC", true⟩
def squareMark : IdMark := ⟨.code "IE", "1234", false, some "EC", true⟩
def ukMark : IdMark := ⟨.code "UK", "AB123", true, some "EC", true⟩
def niMark : IdMark := ⟨.code "UK(NI)", "9001", true, some "EC", true⟩
-- 'CE' and 'EG' are not abbreviations listed in point 8 of the version used.
#guard frenchMark.valid true = false
#guard germanMark.valid true = false
#guard irishMark.valid true = true
#guard { frenchMark with euAbbrev := some "UE" }.valid true = true
#guard nzMark.valid false = true
#guard nzMarkEU.valid false = false
#guard squareMark.valid true = false
#guard ukMark.valid true = false
#guard niMark.valid true = true
#guard { irishMark with approvalNumber := "" }.valid true = false
#guard memberStateCodes.length = 28
#guard euAbbreviations.length = 8

-- Art. 5(1): marking.
#guard markingOk true .identificationMark true false (some irishMark) = true
#guard markingOk true .identificationMark true false none = false
#guard markingOk true .healthMark true true none = true
#guard markingOk false .identificationMark true false none = true

-- Art. 6: import of Uruguayan beef.
def beefImport : ImportCase :=
  { countryListed := true, establishmentListed := some true, meatFromListedPlants := some true,
    meetsRegulation := true, meets852 := true, importConditions := true, certificates := true }
#guard importAllowed beefImport = true
#guard importAllowed { beefImport with establishmentListed := some false } = false
#guard importAllowed { beefImport with certificates := false } = false
#guard importAllowed { beefImport with countryListed := false } = false

-- Annex III Section IX: raw cows' milk.
#guard rawMilkCompliant .cow false witnessSamples ⟨2026, 11, 30⟩ = true
-- One high plate count (180 000) still averages within 100 000.
def oneHigh : List MilkSample :=
  [⟨⟨2026, 10, 10⟩, 180000, 200000⟩, ⟨⟨2026, 10, 20⟩, 30000, 200000⟩,
   ⟨⟨2026, 11, 10⟩, 40000, 200000⟩, ⟨⟨2026, 11, 20⟩, 50000, 200000⟩,
   ⟨⟨2026, 9, 10⟩, 50000, 200000⟩]
#guard cowPlateCount.met oneHigh ⟨2026, 11, 30⟩ = true
#guard cowSomaticCells.met oneHigh ⟨2026, 11, 30⟩ = true
-- Only one sample in November: frequency fails.
def thinSampling : List MilkSample :=
  [⟨⟨2026, 10, 10⟩, 30000, 200000⟩, ⟨⟨2026, 10, 20⟩, 30000, 200000⟩,
   ⟨⟨2026, 11, 10⟩, 30000, 200000⟩]
#guard cowPlateCount.met thinSampling ⟨2026, 11, 30⟩ = false
-- Persistent high counts: every sample at 150 000.
def highCounts : List MilkSample :=
  [⟨⟨2026, 10, 10⟩, 150000, 450000⟩, ⟨⟨2026, 10, 20⟩, 150000, 450000⟩,
   ⟨⟨2026, 11, 10⟩, 150000, 450000⟩, ⟨⟨2026, 11, 20⟩, 150000, 450000⟩,
   ⟨⟨2026, 9, 10⟩, 150000, 450000⟩]
#guard cowPlateCount.met highCounts ⟨2026, 11, 30⟩ = false
#guard cowSomaticCells.met highCounts ⟨2026, 11, 30⟩ = false
-- The same counts are within both limits for goats' milk (1 500 000, and 500 000 for
-- raw-milk cheese); two samples of 600 000 exceed the raw-milk cheese limit.
#guard rawMilkCompliant .other false highCounts ⟨2026, 11, 30⟩ = true
#guard rawMilkCompliant .other true highCounts ⟨2026, 11, 30⟩ = true
#guard geoMeanAtMost [600000, 600000] 500000 = false

-- Annex III Section IX Part II.B: chilling of raw milk (tenths of °C).
#guard chillingCompliant true 75 95 false = true
#guard chillingCompliant false 75 95 false = false
#guard chillingCompliant true 75 110 false = false
#guard chillingCompliant false 150 150 (chillExempt true true false) = true
#guard chillExempt false true true = false

-- Annex III Section V: minced meat.
#guard mincedTempOk .mincedMeat false 20 = true
#guard mincedTempOk .mincedMeat false 25 = false
#guard mincedTempOk .meatPreparation false 40 = true
#guard mincedTempOk .mincedMeat true (-200) = true
#guard mincedTempOk .mincedMeat true (-150) = false
#guard mincedInTime .poultry ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ = true
#guard mincedInTime .poultry ⟨2026, 12, 1⟩ ⟨2026, 12, 5⟩ = false
#guard mincedInTime .other ⟨2026, 12, 28⟩ ⟨2027, 1, 3⟩ = true
#guard mincedInTime .vacuumPackedBeefVeal ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = true
#guard mincedInTime .vacuumPackedBeefVeal ⟨2026, 12, 1⟩ ⟨2026, 12, 17⟩ = false

end EuLaw.Food.HygieneAnimalOriginTests
