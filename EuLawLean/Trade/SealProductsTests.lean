import EuLawLean.Trade.SealProducts

/-!
# Tests for Regulation (EC) No 1007/2009 on trade in seal products

Realistic cases for Art. 2, 3, 4a, 7 and 8, as amended by Regulation (EU) 2015/1775.
-/

namespace EuLaw.Trade.SealProducts.Tests

open EuLaw.Time EuLaw.Trade.SealProducts

-- Fixtures

/-- Art. 3(1): a Greenlandic (Kalaallit) subsistence hunt meeting all conditions. -/
def greenlandHunt : Hunt :=
  { community := .inuit, traditional := true, subsistence := true,
    primarilyCommercial := false, animalWelfare := true, marineResourceManagement := false }

/-- Art. 3(1), 2(4a): a Sami-type indigenous hunt that is traditional but not for subsistence. -/
def nonSubsistenceHunt : Hunt := { greenlandHunt with community := .otherIndigenous, subsistence := false }

/-- Art. 3(1)(c): an Inuit hunt without due regard to animal welfare. -/
def crueltyHunt : Hunt := { greenlandHunt with animalWelfare := false }

/-- Art. 3(1)(b): an Inuit hunt conducted primarily for commercial reasons. -/
def inuitCommercialHunt : Hunt := { greenlandHunt with primarilyCommercial := true }

/-- Art. 3(1a): sealskin from the Greenland hunt with an attesting document. -/
def sealskin : Placement :=
  { hunt := greenlandHunt, attested := true, measure := .noMeasure, alreadyPlaced := 0,
    quantity := 200, nonProfit := false, commercialIndicated := false }

/-- Art. 3(1a): the same sealskin without an attesting document. -/
def sealskinNoDoc : Placement := { sealskin with attested := false }

/-- Art. 3(5): a delegated act limiting the hunt to 1000 skins, 900 already placed. -/
def sealskinQuota : Placement := { sealskin with measure := .quantityLimit 1000, alreadyPlaced := 900 }

/-- Art. 3(5): the same with 750 already placed. -/
def sealskinQuotaOk : Placement := { sealskin with measure := .quantityLimit 1000, alreadyPlaced := 750 }

/-- Art. 3(2): a traveller bringing a pair of sealskin boots from a commercial hunt. -/
def travellerBoots : Import :=
  { product := { sealskin with hunt := commercialHunt, attested := false },
    occasional := true, personalUseOfTravellers := true, commercialIndicated := false }

/-- Art. 3(2): a traveller with forty coats (quantity indicates commercial reasons). -/
def travellerCoats : Import := { travellerBoots with commercialIndicated := true }

/-- Art. 4a(5): a delegated act notified on 1 March 2021, extended, no objection. -/
def actExtended : DelegatedActProcedure :=
  { notified := ⟨2021, 3, 1⟩, extended := true, objection := false, noObjectionDeclared := none }

/-- Art. 4a(5): the same act, both institutions declaring no objection on 15 March 2021. -/
def actEarly : DelegatedActProcedure := { actExtended with noObjectionDeclared := some ⟨2021, 3, 15⟩ }

-- Art. 2: definitions
#guard isSealProduct (.pinniped .odobenidae) = true
#guard isSealProduct .other = false
#guard isPlacingOnMarket ⟨true, true, true⟩ = true
#guard isPlacingOnMarket ⟨true, true, false⟩ = false
#guard governedByArt3_1 (.pinniped .phocidae) ⟨true, true, true⟩ = true
#guard governedByArt3_1 .other ⟨true, true, true⟩ = false

-- Art. 3(1): the indigenous exception
#guard indigenousConditions greenlandHunt = true
#guard indigenousConditions nonSubsistenceHunt = false
#guard indigenousConditions crueltyHunt = false
#guard indigenousConditions inuitCommercialHunt = false
#guard indigenousConditions commercialHunt = false

-- Art. 3(1), 3(1a), 3(5): decision procedure with reasons
#guard refusal sealskin = none
#guard placingAllowed sealskin = true
#guard refusal sealskinNoDoc = some .noAttestingDocument
#guard refusal { sealskin with hunt := nonSubsistenceHunt } = some .noSubsistence
#guard refusal { sealskin with hunt := crueltyHunt } = some .noAnimalWelfare
#guard refusal { sealskin with hunt := inuitCommercialHunt } = some .primarilyCommercial
#guard refusal { sealskin with hunt := commercialHunt } = some .notIndigenous
#guard refusal sealskinQuota = some .delegatedAct
#guard refusal sealskinQuotaOk = none
#guard refusal { sealskin with measure := .prohibition } = some .delegatedAct

-- Art. 3(2): travellers' derogation
#guard importAllowed travellerBoots = true
#guard placingAllowed travellerBoots.product = false
#guard importAllowed travellerCoats = false
#guard importAllowed { travellerCoats with product := sealskin } = true

-- Removal of the marine resource management exception
#guard originalAllowed marineByProduct = true
#guard placingAllowed marineByProduct = false
#guard originalAllowed { marineByProduct with nonProfit := false } = false

-- Regimes by date (Art. 8, 2015/1775)
#guard regimeOn ⟨2010, 8, 19⟩ = .beforeArt3
#guard regimeOn ⟨2010, 8, 20⟩ = .original
#guard regimeOn ⟨2015, 10, 17⟩ = .original
#guard regimeOn ⟨2015, 10, 18⟩ = .amended
#guard art3Permits ⟨2014, 6, 1⟩ marineByProduct = true
#guard art3Permits ⟨2016, 6, 1⟩ marineByProduct = false
#guard art3Permits ⟨2016, 6, 1⟩ sealskin = true
#guard inForce = ⟨2009, 11, 20⟩
#guard amendInForce = ⟨2015, 10, 10⟩

-- Art. 4a(2): delegation periods
#guard delegationPeriodEnd 1 = ⟨2025, 10, 10⟩
#guard oppositionDeadline 1 = ⟨2025, 7, 10⟩

-- Art. 4a(5): objection period (no holidays in the list)
#guard objectionPeriodEnd [] actExtended = (Date.toDays ⟨2021, 7, 1⟩)
#guard earliestEntry [] actExtended = some ((Date.toDays ⟨2021, 7, 1⟩) + 1)
#guard earliestEntry [] actEarly = some (Date.toDays ⟨2021, 3, 15⟩)
#guard earliestEntry [] { actExtended with objection := true } = none

-- Art. 7: reports
#guard memberStateReport 0 = ⟨2018, 12, 31⟩
#guard memberStateReport 2 = ⟨2026, 12, 31⟩
#guard commissionReport 0 = ⟨2019, 12, 31⟩
#guard commissionReport 2 = ⟨2027, 12, 31⟩

end EuLaw.Trade.SealProducts.Tests
