import EuLawLean.Competition.FisheryDeMinimis

/-! # Fishery de minimis aid, including the 2023 amendment and the national caps -/

namespace EuLaw.Competition.FisheryDeMinimis.Tests

open EuLaw.Time

private def musselFarm : Measure :=
  { operation := .fishingRearingOrCultivation, coveredFisheryProduct := true }

-- The undertaking uses an April to March fiscal year in the granting Member State.
private def year2025 : FiscalYears :=
  ⟨⟨2023, 4, 1⟩, ⟨2024, 4, 1⟩, ⟨2025, 4, 1⟩, ⟨2026, 4, 1⟩⟩
private def year2026 : FiscalYears :=
  ⟨⟨2024, 4, 1⟩, ⟨2025, 4, 1⟩, ⟨2026, 4, 1⟩, ⟨2027, 4, 1⟩⟩
private def april : Date := ⟨2026, 4, 1⟩
private def ireland : Jurisdiction := .memberState .IE
private def slovakia : Jurisdiction := .memberState .SK
private def award (state : Jurisdiction) (group : Nat) (d : Date) (cents : Nat) : Award :=
  ⟨state, group, d, cents⟩

private def springHistory := [
  award ireland 7 ⟨2024, 3, 31⟩ 1_000_000, -- oldest fiscal year drops out on 1 April 2026
  award ireland 7 ⟨2024, 4, 1⟩ 500_000,    -- first day of the oldest year still counted
  award ireland 18 april 900_000,           -- only national, conferred before the proposed award
  award (.memberState .FR) 7 april 700_000, -- from a different granting State
  award ireland 7 ⟨2026, 4, 2⟩ 1_000_000]  -- later legal entitlement
private def expansionGrant := award ireland 7 april 2_500_000
#guard totalsWithProposed springHistory year2026 expansionGrant == ⟨3_000_000, 3_900_000⟩
#guard passesFisheryCeilingCheck musselFarm year2026 springHistory expansionGrant false .absentOrIncomplete
#guard !passesFisheryCeilingCheck musselFarm year2025 springHistory
  { expansionGrant with grantDate := ⟨2026, 3, 31⟩ } false .absentOrIncomplete
#guard !passesFisheryCeilingCheck musselFarm year2025 [] expansionGrant false .absentOrIncomplete
#guard !passesFisheryCeilingCheck musselFarm { year2026 with previous := year2026.current }
  [] expansionGrant false .absentOrIncomplete

-- EUR 40,000 needs both State opt-in and a complete register. A newly complete register
-- can support opt-in before it has enough history to dispense with notices and declarations.
private def forty := award ireland 7 april 4_000_000
#guard !passesFisheryCeilingCheck musselFarm year2026 [] forty false .completeThreeFiscalYearsOrMore
#guard !passesFisheryCeilingCheck musselFarm year2026 [] forty true .absentOrIncomplete
#guard passesFisheryCeilingCheck musselFarm year2026 [] forty true .completeUnderThreeFiscalYears
#guard !passesFisheryCeilingCheck musselFarm year2026 [] { forty with cents := 4_000_001 }
  true .completeThreeFiscalYearsOrMore
#guard noticeAndDeclarationRequired .completeUnderThreeFiscalYears
#guard !noticeAndDeclarationRequired .completeThreeFiscalYearsOrMore

-- Slovakia's EUR 344,000 national cap: 11 unrelated farms used EUR 30,000 each and
-- another used EUR 13,500. An actual EUR 500 grant fits. A scheme notice for EUR 500.01
-- charges the extra cent to BOTH ceilings, even though the new undertaking has had no aid.
private def slovakHistory :=
  (award slovakia 80 ⟨2025, 5, 2⟩ 1_350_000) ::
    (List.range 11).map (fun n => award slovakia n ⟨2024, 9, 3⟩ 3_000_000)
private def lastGrant := award slovakia 90 april 50_000
#guard totalsWithProposed slovakHistory year2026 lastGrant == ⟨50_000, 34_400_000⟩
#guard passesFisheryCeilingCheck musselFarm year2026 slovakHistory lastGrant false .absentOrIncomplete
#guard !passesFisheryCeilingCheck musselFarm year2026 slovakHistory lastGrant false
  .completeUnderThreeFiscalYears 1
#guard (chargeableAward lastGrant .completeThreeFiscalYearsOrMore 1).cents == 50_000
#guard nationalCapCents .ukAsRegardsNorthernIreland == 120_633_600
#guard nationalCapCents ireland == 1_196_952_900
#guard !passesFisheryCeilingCheck musselFarm year2026 [] (award (.memberState .LU) 3 april 1)
  true .completeThreeFiscalYearsOrMore

-- Main registration and operations in Madeira, 11.99 m overall. Only Art. 1(1)(d)-(g) are
-- disapplied; a separate export condition still bars this measure and 12.00 m does not qualify.
private def madeiraVessel : Measure :=
  { musselFarm with
    restrictions := [.vesselPurchase, .mainOrAncillaryEngineModernisationOrReplacement]
    mainRegistrationIn := some .madeira
    activeIn := [.madeira]
    overallVesselLengthCm := some 1199 }
#guard passesFisheryCeilingCheck madeiraVessel year2026 [] (award (.memberState .PT) 5 april 400_000)
  false .absentOrIncomplete
#guard !({ madeiraVessel with overallVesselLengthCm := some 1200 } : Measure).withinFisheryScope
#guard !({ madeiraVessel with activeIn := [.azores] } : Measure).withinFisheryScope
#guard !({ madeiraVessel with restrictions := [.vesselPurchase, .directlyExportLinked] } : Measure).withinFisheryScope
#guard !({ madeiraVessel with alsoPrimaryAgriculture := true } : Measure).withinFisheryScope
#guard ({ madeiraVessel with alsoPrimaryAgriculture := true, agricultureExcludedFromAid := true } : Measure).withinFisheryScope

#guard ({ musselFarm with operation := .onFarmOrBoardPreparationForFirstSale } : Measure).withinFisheryScope
#guard ({ musselFarm with operation := .firstSaleToResellerOrProcessor } : Measure).withinFisheryScope
#guard !({ musselFarm with operation := .subsequentProcessingOrMarketing } : Measure).withinFisheryScope
#guard !({ musselFarm with restrictions := [.priceOrQuantityPurchasedOrMarketed] } : Measure).withinFisheryScope
#guard !({ musselFarm with restrictions := [.cessation false] } : Measure).withinFisheryScope
#guard ({ musselFarm with restrictions := [.cessation true] } : Measure).withinFisheryScope
#guard !({ musselFarm with restrictions := [.directRestocking false false] } : Measure).withinFisheryScope
#guard ({ musselFarm with restrictions := [.directRestocking true false] } : Measure).withinFisheryScope
#guard ({ musselFarm with restrictions := [.directRestocking false true] } : Measure).withinFisheryScope

#guard !currentRulesApply ⟨2023, 10, 24⟩ true
#guard currentRulesApply ⟨2023, 10, 25⟩ false
#guard currentRulesApply ⟨2029, 12, 31⟩ false
#guard !currentRulesApply ⟨2030, 1, 1⟩ false
#guard currentRulesApply ⟨2030, 6, 30⟩ true
#guard !currentRulesApply ⟨2030, 7, 1⟩ true

end EuLaw.Competition.FisheryDeMinimis.Tests
