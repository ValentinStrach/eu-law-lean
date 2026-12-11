import EuLawLean.Agriculture.ForestReproductive

/-!
# Tests for the marketing of forest reproductive material, Directive 1999/105/EC

Realistic cases for the Annex VI table, approval of basic material (Arts. 4, 5), the national
list (Art. 10), lot identity and mixing (Arts. 12, 13), labels and colours (Arts. 14, 15),
Annex VII, the marketing decision (Arts. 3, 6, 17), supply difficulties (Art. 18), imports
(Art. 19) and the transitional rules (Arts. 27, 28, 30). Percentages in basis points.
-/

namespace EuLaw.Agriculture.ForestReproductive.Tests

open EuLaw.Time
open EuLaw.Agriculture.ForestReproductive

/-! ## Annex I and Annex VI -/

#guard Species.listed .piceaAbies == true
#guard Species.listed .notListed == false
#guard Species.artificialHybrid .larixEurolepis == true
#guard Species.artificialHybrid .larixDecidua == false
#guard Species.botanicalName .quercusRobur == "Quercus robur L."
#guard annexVI .seedSource .sourceIdentified == true
#guard annexVI .seedSource .selected == false
#guard annexVI .stand .selected == true
#guard annexVI .stand .tested == true
#guard annexVI .seedOrchard .qualified == true
#guard annexVI .seedOrchard .sourceIdentified == false
#guard annexVI .clonalMixture .selected == false
#guard annexVI .clone .tested == true
-- Art. 4(3)(b): re-inspection for the higher categories only.
#guard needsReinspection .sourceIdentified == false
#guard needsReinspection .qualified == true
#guard needsRegionOfProvenance .tested == false

/-! ## Approval (Arts. 4, 5) -/

-- A Douglas fir seed orchard approved for qualified material on the Annex IV basis.
def orchard : Approval := ⟨.seedOrchard, .qualified, true, some 4711, .annex, true, false, false, false⟩
#guard orchard.approved ⟨2026, 12, 11⟩ == true
-- The same orchard after the requirements cease to be met (Art. 4(3)(a)).
def orchardLapsed : Approval := { orchard with stillMet := false }
#guard orchardLapsed.approved ⟨2026, 12, 11⟩ == false
-- A poplar clone provisionally approved for tested material on 1 March 2018 (Art. 4(5)).
def poplarClone : Approval := ⟨.clone, .tested, true, some 88, .provisional ⟨2018, 3, 1⟩, true, false, false, false⟩
#guard poplarClone.approved ⟨2026, 12, 11⟩ == true
#guard poplarClone.approved ⟨2028, 3, 1⟩ == true
#guard poplarClone.approved ⟨2028, 3, 2⟩ == false
-- Provisional approval is not available for qualified material.
def poplarQualified : Approval := { poplarClone with category := .qualified }
#guard poplarQualified.approved ⟨2026, 12, 11⟩ == false
-- A stand cannot be approved for the qualified category (Annex VI).
def standQualified : Approval := ⟨.stand, .qualified, true, some 5, .annex, true, false, false, false⟩
#guard standQualified.approved ⟨2026, 12, 11⟩ == false
-- A genetically modified clone, safe but not authorised under Directive 90/220/EEC (Art. 5(2)(b)).
def gmClone : Approval := ⟨.clone, .tested, true, some 9, .annex, true, true, true, false⟩
#guard gmClone.approved ⟨2026, 12, 11⟩ == false
#guard ({ gmClone with gmAuthorised := true } : Approval).approved ⟨2026, 12, 11⟩ == true
-- Art. 4(4): conservation derogation only once the conditions are established.
def relict : Approval := ⟨.stand, .selected, true, some 12, .conservation false, true, false, false, false⟩
#guard relict.approved ⟨2026, 12, 11⟩ == false
#guard ({ relict with basis := .conservation true } : Approval).approved ⟨2026, 12, 11⟩ == true
-- Annex V(4): re-examination due ten years after an early assessment of 15 June 2020.
#guard reexaminationDue ⟨2020, 6, 15⟩ == (⟨2030, 6, 15⟩ : Date).toDays

/-! ## National list (Art. 10) -/

def beechStand : ListEntry := ⟨.fagusSylvatica, .selected, .stand, .unit 301, .regionAndPosition, some 25, .autochthonous, none⟩
#guard beechStand.ok == true
-- Summarised by region of provenance: allowed for selected.
#guard ({ beechStand with ref := .region 81007 } : ListEntry).ok == true
-- Qualified seed orchard must give exact positions and the area.
def pineOrchard : ListEntry := ⟨.pinusSylvestris, .qualified, .seedOrchard, .unit 17, .exactPositions, some 4, .nonAutochthonous, none⟩
#guard pineOrchard.ok == true
#guard ({ pineOrchard with location := .regionAndRange } : ListEntry).ok == false
#guard ({ pineOrchard with ref := .region 3 } : ListEntry).ok == false
-- A tested clone must state whether it is genetically modified (Art. 10(2)(j)); no area for clones.
def cloneEntry : ListEntry := ⟨.populusHybrid, .tested, .clone, .unit 55, .exactPositions, none, .unknown, some false⟩
#guard cloneEntry.ok == true
#guard ({ cloneEntry with gmStated := none } : ListEntry).ok == false

/-! ## Lot identity and mixing (Arts. 12, 13) -/

-- Two source-identified Norway spruce lots from the same region: a seed source and a stand.
def spruceA : LotId := ⟨1001, .piceaAbies, .sourceIdentified, .seedSource, .unit 11, some 840, .nonAutochthonous, [2025], false, false⟩
def spruceB : LotId := ⟨1002, .piceaAbies, .sourceIdentified, .stand, .unit 12, some 840, .unknown, [2026], false, false⟩
#guard spruceA.wellFormed == true
#guard (mix spruceA spruceB 2000).isSome == true
-- Art. 13(3)(b), (c), (d): seed source, unknown origin, region code.
#guard (mix spruceA spruceB 2000).map (·.basicType) == some .seedSource
#guard (mix spruceA spruceB 2000).map (·.origin) == some .unknown
#guard (mix spruceA spruceB 2000).map (·.ref) == some (.region 840)
#guard (mix spruceA spruceB 2000).map (·.years) == some [2025, 2026]
-- Another region of provenance: no mixing.
def spruceC : LotId := { spruceB with region := some 841 }
#guard (mix spruceA spruceC 2001).isNone == true
-- Autochthonous with non-autochthonous: no origin rule, refused.
def spruceD : LotId := { spruceB with origin := .autochthonous, basicType := .seedSource }
#guard (mix spruceA spruceD 2002).isNone == true
-- Art. 13(3)(e): one tested seed orchard, two years of ripening.
def larch2024 : LotId := ⟨3001, .larixEurolepis, .tested, .seedOrchard, .unit 77, none, .nonAutochthonous, [2024], false, false⟩
def larch2025 : LotId := { larch2024 with certificate := 3002, years := [2025] }
#guard (mix larch2024 larch2025 3100).map (·.ref) == some (.unit 77)
-- Two different tested orchards cannot be mixed.
def larchOther : LotId := { larch2025 with ref := .unit 78 }
#guard (mix larch2024 larchOther 3101).isNone == true
-- Art. 12: master certificate needed after harvest; other document possible after mixing.
#guard acceptableDocument .harvest .otherDocument == false
#guard acceptableDocument .mixing .otherDocument == true
#guard vegetativePropagationAllowed .sourceIdentified == false

/-! ## Labels (Arts. 14, 15) -/

#guard labelColour .sourceIdentified == .yellow
#guard labelColour .selected == .green
#guard labelColour .qualified == .pink
#guard labelColour .tested == .blue

def spruceSeed : SeedInfo := ⟨9600, 100, 300, some 8500, 7800, some 120000⟩
def seedCtx : LabelContext := ⟨.seedUnit, false, false, false, false⟩
def spruceLabel : SupplierLabel := ⟨spruceA, [1001], "Forstbaumschule Muster", 25, false, some spruceSeed, none, false, false, some .yellow⟩
#guard labelOk seedCtx spruceLabel == true
-- Green label for source-identified material: wrong colour.
#guard labelOk seedCtx { spruceLabel with colour := some .green } == false
-- No colour used: allowed.
#guard labelOk seedCtx { spruceLabel with colour := none } == true
-- Germination not yet known: only to the first buyer (Art. 14(3)) or for small quantities (14(4)).
def pendingSeed : SeedInfo := { spruceSeed with germinationBp := none, perKg := none }
#guard labelOk seedCtx { spruceLabel with seed := some pendingSeed } == false
#guard labelOk { seedCtx with germinationPendingToFirstBuyer := true } { spruceLabel with seed := some pendingSeed } == true
#guard labelOk { seedCtx with smallQuantity := true } { spruceLabel with seed := some pendingSeed } == true
-- Purity fractions not summing to 100 %.
#guard labelOk seedCtx { spruceLabel with seed := some { spruceSeed with inertBp := 200 } } == false
-- Poplar cuttings of a provisionally approved tested clone (Art. 14(1)(d), 14(5)).
def poplarLot : LotId := ⟨5001, .populusHybrid, .tested, .clone, .unit 88, none, .unknown, [], true, false⟩
def cuttingCtx : LabelContext := ⟨.partsOfPlants, true, false, false, false⟩
def poplarLabel : SupplierLabel := ⟨poplarLot, [5001], "Pioppi Srl", 2000, true, none, some "I-214", false, false, some .blue⟩
#guard labelOk cuttingCtx poplarLabel == true
#guard labelOk cuttingCtx { poplarLabel with provisionallyApproved := false } == false
#guard labelOk cuttingCtx { poplarLabel with populusClassNo := none } == false
-- Art. 18(1): the label must state the less stringent requirements.
#guard labelOk { cuttingCtx with art18 := true } poplarLabel == false
#guard labelOk { cuttingCtx with art18 := true } { poplarLabel with lessStringent := true } == true
-- Art. 15: seed units sealed.
#guard packagingOk .seedUnit false == false
#guard packagingOk .plantingStock false == true

/-! ## Annex VII -/

#guard speciesPurityOk .pinusSylvestris 9900 false false == true
#guard speciesPurityOk .quercusPetraea 9700 true true == true
#guard speciesPurityOk .quercusPetraea 9700 true false == false
#guard StemCutting.ok ⟨1, 3, 20, false⟩ == true
#guard StemCutting.ok ⟨1, 3, 19, false⟩ == false
#guard StemCutting.ok ⟨1, 1, 25, false⟩ == false
#guard PopulusSet.ok ⟨3, 6, false⟩ == true
#guard PopulusSet.ok ⟨4, 6, false⟩ == false
-- Mediterranean lot of 1 000 cork oak seedlings: 950 fair suffices, 949 does not.
#guard mediterraneanLotOk 950 1000 == true
#guard mediterraneanLotOk 949 1000 == false

/-! ## Marketing (Arts. 3, 6, 17) -/

def spruceConsignment : Consignment :=
  ⟨spruceA, .seedUnit, .forestry, true, true, false, true, true, true, true, false, false, false, false⟩
#guard verdict spruceConsignment == .permitted
#guard verdict { spruceConsignment with purpose := .export } == .outOfScope
#guard verdict { spruceConsignment with supplierRegistered := false } == .refused .supplierNotRegistered
#guard verdict { spruceConsignment with sealed := false } == .refused .notSealed
#guard verdict { spruceConsignment with endUserProhibited := true } == .refused .prohibited
-- Seed units not for forestry need an Art. 6(5)(b) authorisation.
#guard verdict { spruceConsignment with purpose := .nonForestry } == .refused .notAuthorised
#guard verdict { spruceConsignment with purpose := .nonForestry, art65Authorised := true } == .permitted
-- Ornamental planting stock: outside the Directive (Art. 3(3)).
#guard verdict { spruceConsignment with purpose := .nonForestry, form := .plantingStock } == .outOfScope
-- Source-identified hybrid larch: not permitted (Art. 6(1)(b)).
def hybridLarchSI : LotId := { spruceA with species := .larixEurolepis }
#guard verdict { spruceConsignment with lot := hybridLarchSI } == .refused .categoryNotPermitted
-- Genetically modified material of the qualified category: refused (Art. 6(1)(d)).
def gmOrchardLot : LotId := { larch2024 with category := .qualified, gm := true }
#guard verdict { spruceConsignment with lot := gmOrchardLot } == .refused .categoryNotPermitted
-- Category requirements not met, rescued by an Art. 18 authorisation.
#guard verdict { spruceConsignment with meetsCategoryAnnex := false } == .refused .categoryRequirements
#guard verdict { spruceConsignment with meetsCategoryAnnex := false, art18 := true } == .permitted
-- Species not listed in Annex I: outside the Directive (Art. 3(2)).
#guard verdict { spruceConsignment with lot := { spruceA with species := .notListed } } == .outOfScope
-- Art. 8 and 17(4).
#guard mayProhibitEndUser true .sourceIdentified == true
#guard mayProhibitEndUser true .selected == false

/-! ## Supply difficulties (Art. 18) and imports (Art. 19) -/

def droughtShortage : SupplyDerogation := ⟨2, true, false, true, ⟨2026, 9, 1⟩, ⟨2027, 6, 30⟩⟩
#guard art18Active droughtShortage ⟨2026, 12, 11⟩ == true
#guard art18Active droughtShortage ⟨2027, 7, 1⟩ == false
#guard art18Active { droughtShortage with overcomableInCommunity := true } ⟨2026, 12, 11⟩ == false

def interimImport : ImportCase := ⟨false, false, true, true, true⟩
#guard importAllowed interimImport == true
#guard importAllowed { interimImport with supplierRecords := false } == false
#guard importAllowed { interimImport with councilDecided := true } == false
#guard importAllowed { interimImport with councilDecided := true, coveredByCouncil := true } == true

/-! ## Dates (Arts. 21, 27, 28, 30) -/

#guard inForce == ⟨2000, 1, 15⟩
#guard oldStockMarketable ⟨2002, 12, 31⟩ == true
#guard oldStockMarketable ⟨2003, 1, 1⟩ == false
#guard art27TestsUsable ⟨1995, 5, 1⟩ ⟨2010, 4, 1⟩ true false == true
#guard art27TestsUsable ⟨1995, 5, 1⟩ ⟨2013, 4, 1⟩ true false == false
#guard art27TestsUsable ⟨1995, 5, 1⟩ ⟨2013, 4, 1⟩ true true == true
#guard art27TestsUsable ⟨2003, 2, 1⟩ ⟨2010, 4, 1⟩ true false == false
#guard experimentDurationOk ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ == true
#guard experimentDurationOk ⟨2020, 1, 1⟩ ⟨2027, 1, 2⟩ == false

end EuLaw.Agriculture.ForestReproductive.Tests
