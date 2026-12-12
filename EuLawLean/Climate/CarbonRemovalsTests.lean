import EuLawLean.Climate.CarbonRemovals

/-! # Regulation 2024/3012. Signed balances and the two carbon farming accounts -/

namespace EuLaw.Climate.CarbonRemovals.Tests

-- Art. 4(1), (5)-(6). Negative removals, positive additional emissions, kg CO2e.
#guard (Removal.mk (-40000) (-50000) 2500).net == 7500
#guard !(Claim.permanent ⟨-40000, -50000, 10000⟩).positive
#guard (Claim.permanent ⟨-40000, -50000, 9999⟩).positive
#guard (Claim.product ⟨-40000, -35000, 0⟩).net == some (-5000)
#guard !(Claim.product ⟨0, 1000, 0⟩).positive
#guard (Gases.mk 1000 500 170 [("other gas", 30)]).total == 1700

private def captured : Comparison := ⟨{co2 := -10000}, {co2 := -16000}⟩
private def unchanged : Comparison := ⟨{}, {}⟩
private def soils : Soil :=
  ⟨⟨{co2 := 3000}, {co2 := 4000}⟩, ⟨{nitrousOxide := 4000}, {nitrousOxide := 2000}⟩⟩

-- Art. 4(2)-(4). The land pool emits 1000 more. Agricultural soil emits
-- 2000 less. Allocate 750 and 250 of a further 1000 in associated emissions.
private def joint : Farming := ⟨captured, soils, {co2 := 900, methane := 100}, 750, 250⟩
#guard joint.balanced
#guard joint.account.activity == -15000
#guard joint.account.associated == 750
#guard (Claim.sequestration joint).net == some 4250
#guard (Claim.jointSoil joint).net == some 1750
#guard (Claim.sequestration joint).kind != (Claim.jointSoil joint).kind
#guard (Claim.jointSoil {joint with shareForSoil := 251}).net == none
#guard (Claim.sequestration {joint with shareForRemovals := 0}).net == none
#guard (Claim.jointSoil {joint with removals := unchanged}).net == none

-- Art. 4(4). Higher agricultural soil emissions are part of GHGassociated,
-- without entering CRtotal a second time.
private def worse : Soil :=
  ⟨unchanged, ⟨{nitrousOxide := 2000}, {nitrousOxide := 4000}⟩⟩
private def single : Farming := ⟨captured, worse, {co2 := 1000}, 1000, 0⟩
#guard single.account.activity == -16000
#guard single.account.associated == 3000
#guard (Claim.sequestration single).net == some 3000
#guard !(Claim.jointSoil single).positive
#guard !({single with shareForRemovals := 0, shareForSoil := 1000} : Farming).balanced

-- Art. 2(2)-(3) and Art. 4(2)(b). A positive numerical soil balance alone
-- does not show improvement in the required carbon pools.
#guard soils.net 100 == 900
#guard (Claim.soilOnly soils unchanged {co2 := 100}).net == none
#guard (Claim.soilOnly soils captured {co2 := 100}).net == some 900
private def restored : Soil := ⟨⟨{co2 := 2000}, {co2 := 500}⟩, unchanged⟩
#guard (Claim.soilOnly restored unchanged {co2 := 100}).net == some 1400
#guard (Claim.soilOnly restored unchanged {co2 := -100}).net == none

-- Recital 15. Mixed signs cannot hide a non-soil lifecycle saving inside a
-- positive total. Reject the input instead of crediting a spurious 700 kg.
private def improvement : Soil := ⟨⟨{co2 := 1200}, {}⟩, unchanged⟩
private def mixed : Gases := {co2 := 1500, methane := -1000}
#guard mixed.total == 500
#guard (Claim.soilOnly improvement unchanged mixed).net == none
#guard (Claim.soilOnly improvement unchanged {co2 := 1500}).net == some (-300)
#guard !({joint with lifecycle := mixed, shareForRemovals := 250} : Farming).balanced
#guard !({co2 := 20, other := [("another gas", -1)]} : Gases).increasesOnly

-- Art. 4(4). There is no temporary storage to which the 2000 kg increase
-- could be allocated. The actual soil result is a loss of 500 kg.
private def noCapture : Soil := ⟨restored.land, worse.agricultural⟩
#guard (Claim.soilOnly noCapture unchanged {}).net == some (-500)
#guard (Claim.jointSoil ⟨unchanged, noCapture, {}, 0, 0⟩).net == none

-- Art. 4(8)-(11), Art. 5. Neither a stale baseline nor a missing incentive
-- demonstration can be cured by evidence of an above-statutory practice alone.
#guard (Baseline.standardised true true).additional false false
#guard !(Baseline.standardised true false).additional true true
#guard !(Baseline.specific false true false).additional true true
#guard !(Baseline.specific true false false).additional true true
#guard (Baseline.specific true false true).additional true true
#guard !(Baseline.specific true false true).additional true false
#guard !(Baseline.specific true true false).additional false true
#guard (Baseline.specific true true false).additional true true

end EuLaw.Climate.CarbonRemovals.Tests
