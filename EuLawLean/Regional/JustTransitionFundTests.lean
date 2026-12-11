import EuLawLean.Regional.JustTransitionFund

/-!
# Tests: Just Transition Fund, Regulation (EU) 2021/1056

Annex I figures, the resources of Arts. 3 and 4, the distribution of additional resources under
Art. 5 (with illustrative emissions data, not real reported figures), conditional access under
Art. 7, scope and exclusions under Arts. 8 and 9, the programming rules of Art. 10, plans under
Art. 11 and the corrections of Art. 13.
-/

namespace EuLaw.Regional.JustTransitionFund.Tests

open EuLaw.Time EuLaw.Regional.JustTransitionFund

/-! ## Annex I -/

#guard (annexI .poland).total == 3500
#guard (annexI .germany) == ⟨1288, 966, 2254, 1288⟩
#guard (annexI .romania).shareBp == 1112
#guard (annexI .luxembourg).total == 8
-- Luxembourg: 5 + 4 = 9, published total 8 (rounding).
#guard (annexI .luxembourg).euri + (annexI .luxembourg).mff == 9
#guard sumBy (fun m => (annexI m).euri) EuLaw.Institutions.allStates == 10000

/-! ## Resources (Arts. 3 and 4) -/

#guard mffResources == 7500000000
#guard euriResources == 10000000000
#guard euriTranche 2022 == 4000000000
#guard euriTranche 2024 == 0
#guard euriAdministrative == 15600000
-- Art. 4(5): a payment of EUR 50 million with EUR 30 million of EURI commitments still open.
#guard postPayment 30000000 500000000 50000000 == (30000000, 20000000)
#guard postPayment 80000000 500000000 50000000 == (50000000, 0)

/-! ## Art. 5: additional resources -/

#guard increaseRule ⟨2024, 6, 1⟩ == some .annexShares
#guard increaseRule ⟨2025, 1, 1⟩ == some .greenReward
#guard increaseRule ⟨2024, 12, 31⟩ == none
-- Art. 5(1): EUR 1 billion by Annex I shares.
#guard annexSharePart 1000000000 .poland == 200000000
#guard annexSharePart 1000000000 .luxembourg == 500000
#guard sumBy (annexSharePart 1000000000) EuLaw.Institutions.allStates == 1000000000

-- Illustrative data: Poland reduced the emissions of its identified regions to 80 %
-- (a region not identified in a plan is ignored), Czechia did not reduce them, Germany halved.
/-- Art. 5(2): illustrative Polish regions, one identified (80 % of 2018), one not. -/
def plRegions : List Nuts3Emissions := [⟨100, 80, true⟩, ⟨50, 60, false⟩]
/-- Art. 5(2): illustrative Czech region without a reduction. -/
def czRegions : List Nuts3Emissions := [⟨200, 250, true⟩]
/-- Art. 5(2): illustrative German region with emissions halved. -/
def deRegions : List Nuts3Emissions := [⟨400, 200, true⟩]
/-- Art. 5(2): the three Member States of the example. -/
def inputs : List RewardInput := [⟨.poland, plRegions⟩, ⟨.czechia, czRegions⟩, ⟨.germany, deRegions⟩]

#guard percentagePpm (aggregate2018 plRegions) (aggregateLatest plRegions) == 800000
#guard percentagePpm 200 250 == 1000000
#guard inputs.map RewardInput.weight == [2500000000, 853000000, 2576000000]
#guard greenReward 1000000000 inputs == [421656265, 143869117, 434474616]
-- Rounding down leaves EUR 2 undistributed.
#guard listSum (greenReward 1000000000 inputs) == 999999998
-- Germany (12,88 %) overtakes Poland (20 %) by halving its emissions.
#guard annexSharePart 1000000000 .germany == 128800000
-- A reduction to zero emissions (1 ppm floor, see the Assumptions) takes almost everything.
#guard greenReward 1000000000 [⟨.poland, [⟨100, 0, true⟩]⟩, ⟨.czechia, czRegions⟩] == [999999573, 426]

/-! ## Art. 7: conditional access -/

#guard programmable 1000000000 false == 500000000
#guard nonProgrammed 1000000000 false == 500000000
#guard programmable 1000000001 false == 500000000
#guard programmable 1000000000 true == 1000000000
-- Commitment made on 1 January 2024: the 2021 and 2022 non-programmed commitments lapse,
-- in 2023 and 2024; those of 2023 can be reinstated.
#guard nonProgrammedDecommitted (some ⟨2024, 1, 1⟩) 2021 == true
#guard decommitmentYear 2021 == 2023
#guard nonProgrammedDecommitted (some ⟨2024, 1, 1⟩) 2022 == true
#guard nonProgrammedDecommitted (some ⟨2024, 1, 1⟩) 2023 == false
#guard reinstatable (some ⟨2024, 1, 1⟩) 2023 == true
#guard reinstatable (some ⟨2024, 1, 1⟩) 2022 == false
-- Commitment on 31 December 2022 itself is in time for the 2021 commitments.
#guard nonProgrammedDecommitted (some ⟨2022, 12, 31⟩) 2021 == false
#guard nonProgrammedDecommitted none 2025 == true
#guard reinstatable none 2025 == false

/-! ## Arts. 8 and 9: scope and exclusions -/

/-- Art. 8(2)(a): productive investment in an SME. -/
def smeOp : Operation := { route := .listed .smeProductive }
/-- Art. 9(d): clean energy project involving fossil fuels. -/
def coalPlant : Operation := { route := .listed .cleanEnergy, fossilFuels := true }
/-- Art. 8(2)(q), Art. 9(d): storage of fossil fuels. -/
def gasStorage : Operation := { route := .listed .storage, fossilFuels := true }
/-- Art. 8(2)(q): energy storage system (battery). -/
def batteryStorage : Operation := { route := .listed .storage }
/-- Art. 9(a): construction of a nuclear power station. -/
def nuclearOp : Operation := { route := .listed .cleanEnergy, nuclearStation := true }
/-- Art. 9(b): tobacco manufacturing SME. -/
def tobaccoOp : Operation := { route := .listed .smeProductive, tobacco := true }
/-- Art. 9(c): undertaking in difficulty without exception. -/
def ailing : Operation := { route := .listed .smeProductive, undertakingInDifficulty := true }
/-- Art. 9(c): undertaking in difficulty under temporary crisis State aid rules. -/
def ailingCrisis : Operation :=
  { route := .listed .smeProductive, undertakingInDifficulty := true,
    crisisAidOrEnergyDeMinimis := true }
/-- Art. 8(2)(g): heat production not exclusively from renewables. -/
def fossilHeat : Operation := { route := .listed .districtHeating, heatFromRenewablesOnly := false }
/-- Art. 8(2) third subparagraph: large enterprise meeting the conditions. -/
def bigFirm : Operation :=
  { route := .largeEnterprise, necessaryForPlan := true, necessaryForJobCreation := true }
/-- Art. 8(2) third subparagraph: large enterprise investment leading to relocation. -/
def bigFirmRelocating : Operation :=
  { route := .largeEnterprise, necessaryForPlan := true, necessaryForJobCreation := true,
    leadsToRelocation := true }
/-- Art. 8(2) second subparagraph: ETS reduction approved in the plan. -/
def etsOp : Operation := { route := .etsReduction, approvedInPlan := true, necessaryForPlan := true }
/-- Art. 8(2) second subparagraph: ETS reduction not approved in the plan. -/
def etsNotInPlan : Operation := { route := .etsReduction, necessaryForPlan := true }

#guard smeOp.eligible ⟨2022, 5, 1⟩ == true
#guard coalPlant.eligible ⟨2022, 5, 1⟩ == false
#guard gasStorage.eligible ⟨2026, 1, 1⟩ == false
#guard batteryStorage.eligible ⟨2026, 1, 1⟩ == true
#guard batteryStorage.eligible ⟨2025, 1, 1⟩ == false
-- Point (q) is new, but storage technologies were already covered by point (d) (base text).
#guard ({ route := .listed .cleanEnergy } : Operation).eligible ⟨2025, 1, 1⟩ == true
#guard nuclearOp.eligible ⟨2026, 1, 1⟩ == false
#guard tobaccoOp.eligible ⟨2026, 1, 1⟩ == false
#guard ailing.eligible ⟨2026, 1, 1⟩ == false
#guard ailingCrisis.eligible ⟨2026, 1, 1⟩ == true
#guard fossilHeat.eligible ⟨2026, 1, 1⟩ == false
#guard bigFirm.eligible ⟨2026, 1, 1⟩ == true
#guard bigFirmRelocating.eligible ⟨2026, 1, 1⟩ == false
#guard etsOp.eligible ⟨2026, 1, 1⟩ == true
#guard etsNotInPlan.eligible ⟨2026, 1, 1⟩ == false
#guard ({ smeOp with contributesToPlan := false } : Operation).eligible ⟨2026, 1, 1⟩ == false
#guard directAward true true true == true
#guard directAward true true false == false

/-! ## Art. 10 -/

#guard maxCoFinancingBp .lessDeveloped false == 8500
#guard maxCoFinancingBp .moreDeveloped true == 10000
#guard (Priority.mk 100000000 50000000 300000000).transferOk == true
#guard (Priority.mk 100000000 50000000 300000001).transferOk == false
-- EURI support does not count for the cap.
#guard (Priority.mk 100000000 900000000 400000000).transferOk == false
#guard exceptionalPreFinancing 1000000000 200000000 == 360000000
#guard exceptionalPayable ⟨2024, 2, 29⟩ == false
#guard exceptionalPayable ⟨2024, 3, 1⟩ == true
#guard approvable true true 500000000 1000000000 false == true
#guard approvable true true 600000000 1000000000 false == false
#guard approvable true false 500000000 1000000000 true == false

-- Art. 10(6): programme of EUR 1 000 million, of which EUR 400 million EURI; EUR 60 million
-- reallocated to a housing priority meets the threshold (10 % of EUR 600 million).
/-- Art. 10(6): dedicated programme meeting the 10 % threshold. -/
def prog : DedicatedProgramme :=
  { resources := 1000000000, euri := 400000000, reallocated := 60000000,
    jtfSupport := 1000000000, submitted := ⟨2025, 11, 30⟩, approved := true }
/-- Art. 10(6): the same programme with a request submitted in 2026. -/
def progLate : DedicatedProgramme := { prog with submitted := ⟨2026, 1, 15⟩ }
/-- Art. 10(6): the same programme just below the threshold. -/
def progSmall : DedicatedProgramme := { prog with reallocated := 59999999 }

#guard prog.meetsThreshold == true
-- Counting EURI would fail the threshold.
#guard decide (prog.resources ≤ 10 * prog.reallocated) == false
#guard prog.extraPreFinancing == 15000000
#guard prog.countsAs2025Payment == true
#guard progLate.countsAs2025Payment == false
#guard progLate.extended == true
#guard prog.eligibilityEnd == ⟨2030, 12, 31⟩
#guard prog.finalAccountingYear == (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩)
#guard prog.finalDate CPR2021.finalReportDeadline == ⟨2032, 2, 15⟩
#guard progSmall.extraPreFinancing == 0
#guard progSmall.eligibilityEnd == ⟨2029, 12, 31⟩
#guard ({ prog with approved := false } : DedicatedProgramme).extended == false

/-! ## Art. 11 -/

/-- Art. 11(2): a plan with the nine elements always required. -/
def basePlan : Plan :=
  ⟨[.transitionProcess, .justification, .challenges, .contribution, .consistency, .governance,
    .operations, .unionSynergies, .pillarSynergies], true, true, false, false, false, false⟩
/-- Art. 11(2)(h): support to large enterprises without element (h). -/
def largePlanMissing : Plan := { basePlan with largeEnterpriseSupport := true }
/-- Art. 11(2)(h): support to large enterprises with element (h). -/
def largePlan : Plan :=
  { largePlanMissing with elements := .largeEnterprises :: basePlan.elements }

#guard basePlan.complete == true
#guard largePlanMissing.complete == false
#guard largePlan.complete == true
#guard ({ basePlan with nuts3Territories := false } : Plan).complete == false
#guard ({ basePlan with otherPillars := true } : Plan).complete == false
#guard programmingOk basePlan true == true
#guard gapAnalysisShowsNeed 1200 800 == true
#guard gapAnalysisShowsNeed 800 800 == false
#guard etsOperationJustified 90 100 true == true
#guard etsOperationJustified 100 100 true == false

/-! ## Arts. 12 to 14 -/

/-- Art. 12(2): yearly achievements of an output indicator. -/
def outputs : List (Nat × Nat) := [(2022, 10), (2023, 20), (2024, 30), (2027, 100)]

#guard cumulative outputs milestoneYear == 60
#guard cumulative outputs targetYear == 160
#guard cumulative [] 2029 == 0
#guard participantDataTransmitted .skills false == false
#guard participantDataTransmitted .digital false == true
-- Art. 13: 64 % of the target achieved: correction possible; 65 %: not.
#guard correctionPossible 64 100 false == true
#guard correctionPossible 65 100 false == false
#guard correctionPossible 10 100 true == false
#guard reviewDeadline == ⟨2025, 6, 30⟩
#guard inForce == ⟨2021, 7, 1⟩

end EuLaw.Regional.JustTransitionFund.Tests
