import EuLawLean.Customs.DutyRelief

/-!
# Reliefs from customs duty: worked examples (Regulation 1186/2009)

1. A family moving from Canada, with furniture, wine and a van.
2. A wedding present, a gift parcel and an inheritance.
3. A workshop moving from Switzerland.
4. Charity, disaster relief and disability articles.
5. A trade fair, tests, tourist leaflets and fuel.
-/

namespace EuLaw.Customs.DutyRelief.Tests

open EuLaw.Time EuLaw.Customs.DutyRelief

/-! ## 1. Removal -/

/-- Furniture used for two years, entered three months after arrival. -/
def sofa : Removal :=
  { goods := .householdEffects, monthsUsed := 24, samePurpose := true, monthsOutside := 30,
    established := ⟨2026, 9, 1⟩, entered := ⟨2026, 12, 1⟩ }

example : sofa.relief = true := by decide
example : { sofa with goods := .alcoholic }.relief = false := by decide
example : { sofa with goods := .commercialTransport }.relief = false := by decide
example : { sofa with goods := .commercialTransport, political := true }.relief = true := by decide
example : { sofa with goods := .rawMaterialStock, political := true }.relief = false := by decide
example : { sofa with monthsUsed := 5 }.relief = false := by decide
example : { sofa with entered := ⟨2027, 9, 1⟩ }.relief = true := by decide
example : { sofa with entered := ⟨2027, 9, 2⟩ }.relief = false := by decide

/-- Selling the sofa eight months after its entry: 5 % of EUR 600. -/
def sale : Disposal := { accepted := ⟨2026, 12, 1⟩, event := ⟨2027, 8, 1⟩, notified := false }

example : sale.lawful 12 = false := by decide
example : sale.duty 12 (fun _ => 50) (fun _ => 60000) = 3000 := by decide
example : { sale with event := ⟨2027, 12, 1⟩ }.duty 12 (fun _ => 50) (fun _ => 60000) = 0 := by
  decide

example : ({ entered := ⟨2026, 3, 1⟩, undertaking := true, security := true } : EarlyEntry).kept
    ⟨2026, 9, 1⟩ = true := by decide
example : ({ entered := ⟨2026, 3, 1⟩, undertaking := true, security := true } : EarlyEntry).kept
    ⟨2026, 9, 2⟩ = false := by decide
example : (useAnchor .occupational, entryAnchor .occupational, disposalAnchor .occupational)
    = (.broughtIn, .broughtIn, .establishment) := rfl

/-! ## 2. Marriage, parcels, inheritance -/

/-- A present of EUR 1 000 entered one month before the wedding, with a security. -/
def present : MarriageGoods :=
  { present := true, value := 100000, monthsOutside := 14, evidence := true,
    wedding := ⟨2026, 6, 20⟩, entered := ⟨2026, 5, 20⟩, security := true }

example : present.relief = true := by decide
example : { present with value := 100001 }.relief = false := by decide
example : { present with security := false }.relief = false := by decide
example : { present with entered := ⟨2026, 10, 20⟩, security := false }.relief = true := by decide
example : { present with entered := ⟨2026, 10, 21⟩ }.relief = false := by decide

/-- A parcel with a EUR 30 book, a EUR 20 scarf and 50 cigarettes. -/
def parcel : PrivateConsignment := { items := [3000, 2000], cigarettes := 50 }

example : parcel.relief [3000] = true := by decide
example : parcel.relief [3000, 2000] = false := by decide
example : { parcel with cigars := 1 }.relief [3000] = false := by decide
example : { parcel with fromHeligoland := true }.relief [2000] = false := by decide

example : inheritanceRelief .residentIndividual .householdEffects ⟨2025, 1, 15⟩ ⟨2027, 1, 15⟩ false
    = true := by decide
example : inheritanceRelief .residentIndividual .householdEffects ⟨2025, 1, 15⟩ ⟨2027, 1, 16⟩ false
    = false := by decide
example : inheritanceRelief .company .householdEffects ⟨2025, 1, 15⟩ ⟨2025, 2, 1⟩ false = false := by
  decide
example : studentRelief .roomFurnishing true true true = true := rfl

/-! ## 3. Undertaking -/

/-- Machines used for three years, moved within ten months of closing. -/
def lathe : CapitalTransfer :=
  { definitivelyCeased := true, similarActivity := true, monthsUsed := 36, samePurpose := true,
    appropriate := true, ceased := ⟨2026, 1, 31⟩, entered := ⟨2026, 11, 30⟩ }

example : lathe.relief = true := by decide
example : { lathe with goods := .rawMaterialStock }.relief = false := by decide
example : { lathe with entered := ⟨2027, 2, 1⟩ }.relief = false := by decide
example : capitalRestrictionMonths true true 48 = 36 := by decide
example : capitalRestrictionMonths false true 48 = 12 := by decide
example : livestockRelieved .farm false = true := rfl
example : livestockRelieved .undertaking false = false := rfl

/-! ## 4. Charity, disaster, disability -/

/-- Blankets for the needy. -/
def blankets : CharityImport :=
  { use := .basicNecessities, approved := true, distributedFree := true, accountingOk := true }

example : blankets.relief = true := by decide
example : { blankets with goods := .coffeeTea }.relief = false := by decide
example : { blankets with goods := .ambulance }.relief = true := by decide
example : disasterTreatment .distributedFree true true true .pending true = .suspended := rfl
example : disasterTreatment .distributedFree true true true .granted false = .relief := rfl
example : disasterTransfer true true false true true = .reliefContinues := rfl
example : disasterTransfer false true false true true = .dutyPaidFirst := rfl
example : disabilityRelief .blindAnnexIII .anyone false = true := rfl
example : disabilityRelief .blindAnnexIV .anyone false = false := rfl
example : disabilityRelief .otherHandicap (.institution true) true = false := rfl

/-! ## 5. Fair, tests, tourism, fuel, export -/

example : (FairGoods.demonstration true).relief .tradeExhibition .fuel true = false := rfl
example : (FairGoods.standMaterial true).relief .tradeExhibition .other false = true := rfl
example : ({ offerFromOutside := true, nameDisplayed := true, copies := 40, weight := 1200,
             grouped := false } : PrintedAdvertising).relief = false := by decide
example : ({ research := true, salesPromotion := false, quantity := 12, necessary := 10 }
    : TestGoods).relieved = 10 := by decide
example : remainderDuty .convertedToScrap 5000 200 = 200 := rfl
example : (TouristMaterial.promotional true 25 false).relief = true := by decide
example : (TouristMaterial.promotional true 26 false).relief = false := by decide
example : Document.ballotPaper.relief false false = true := rfl
example : Document.recordedMedia.relief true true = false := rfl

/-- A lorry with 600 litres where the Member State caps at 200, and a car with a 15-litre can. -/
example : tankFuelFree { commercialCap := some 200000 } .commercialVehicle false 100 600000 = 200000 := by
  decide
example : portableFuelFree .privateVehicle 15000 = 10000 := by decide
example : portableFuelFree .commercialVehicle 15000 = 0 := rfl
example : classifyVehicle 9 false false = .privateVehicle := by decide
example : classifyVehicle 10 false false = .commercialVehicle := by decide
example : exportParcelRelief true 1000 = true := by decide
example : exportParcelRelief true 1001 = false := by decide
example : mayKeepNationalAmount 10000 10499 = true := by decide
example : mayKeepNationalAmount 10000 10500 = false := by decide
example : notifyConvention .viennaConventions ⟨1990, 1, 1⟩ = false := by decide
example : notifyConvention .frontierTrade ⟨1990, 1, 1⟩ = true := by decide
example : seamenRelief true 21001 = false := by decide

end EuLaw.Customs.DutyRelief.Tests
