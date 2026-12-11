import EuLawLean.Environment.Landfill

/-! Tests for Council Directive 1999/31/EC (Landfill Directive), consolidated 01999L0031-20240804. -/

namespace EuLaw.Environment.Landfill

open EuLaw.Time

/-! ### Arts. 18 and 19: dates -/

#guard transpositionDate == entryIntoForce.addMonths 24
#guard transpositionDate == ⟨2001, 7, 16⟩

/-! ### Art. 2(g) and Art. 3: scope -/

-- A municipal landfill: deposit into land, no storage.
#guard inScope { depositOntoOrIntoLand := true } .other
-- A transfer station is not a landfill.
#guard !inScope { depositOntoOrIntoLand := true, transferFacility := true } .other
-- Storage before recycling for 30 months is excluded; for 40 months it is a landfill.
#guard !inScope { depositOntoOrIntoLand := true, storage := .priorToRecoveryOrTreatment, storageMonths := 30 } .other
#guard inScope { depositOntoOrIntoLand := true, storage := .priorToRecoveryOrTreatment, storageMonths := 40 } .other
-- Storage before disposal: 11 months excluded, 12 months a landfill.
#guard !inScope { depositOntoOrIntoLand := true, storage := .priorToDisposal, storageMonths := 11 } .other
#guard inScope { depositOntoOrIntoLand := true, storage := .priorToDisposal, storageMonths := 12 } .other
-- Art. 3(2) and (3): exclusions.
#guard !inScope { depositOntoOrIntoLand := true } .sludgeSpreading
#guard !inScope { depositOntoOrIntoLand := true } .inertWasteForConstruction
#guard !inScope { depositOntoOrIntoLand := true } (.extractiveWaste true)
#guard inScope { depositOntoOrIntoLand := true } (.extractiveWaste false)

/-! ### Art. 2(r): isolated settlements -/

-- A mountain hamlet: 300 inhabitants on 100 km², 60 km from a town.
private def hamlet : Settlement := { inhabitants := 300, areaKm2 := 100, distanceKm := 60 }
#guard hamlet.isolated false
-- 30 km away but snowbound in winter.
private def snowbound : Settlement := { inhabitants := 300, areaKm2 := 100, distanceKm := 30, difficultRoadAccess := true }
#guard snowbound.isolated false
-- Too dense: 600 inhabitants on 100 km².
#guard !({ inhabitants := 600, areaKm2 := 100, distanceKm := 60 } : Settlement).isolated false
-- Outermost region: 4 000 inhabitants on 1 000 km², 2 500 t of waste, 120 km, no road.
private def outermost : Settlement := { inhabitants := 4000, areaKm2 := 1000, distanceKm := 120, noRoadAccess := true, wasteTonnesPerYear := 2500, outermostRegion := true }
#guard outermost.isolated true
#guard !outermost.isolated false

/-! ### Art. 3(4): small sites -/

#guard ({ cls := .nonHazardous, totalCapacityT := 12000, annualIntakeT := 2000, onlyLandfillServingIsland := true } : SmallSite).exemptible
#guard ({ cls := .inert, totalCapacityT := 50000, annualIntakeT := 900, onlyLandfillServingIsland := true } : SmallSite).exemptible
#guard !({ cls := .nonHazardous, totalCapacityT := 50000, annualIntakeT := 2000, onlyLandfillServingIsland := true } : SmallSite).exemptible
#guard !({ cls := .hazardous, totalCapacityT := 1000, annualIntakeT := 100, onlyLandfillServingIsland := true } : SmallSite).exemptible

/-! ### Art. 5(2): biodegradable municipal waste -/

#guard bmwCapBp {} ⟨2006, 7, 15⟩ == 10000
#guard bmwCapBp {} ⟨2006, 7, 16⟩ == 7500
#guard bmwCapBp {} ⟨2009, 7, 16⟩ == 5000
#guard bmwCapBp {} ⟨2016, 7, 16⟩ == 3500
-- A derogating Member State (over 80 % landfilled in 1995) postponing each target by four years.
private def derog : BmwDerogation := { a := 4, b := 4, c := 4 }
#guard derog.valid (bmwDerogationEligible 9000)
#guard !derog.valid (bmwDerogationEligible 7000)
#guard bmwCapBp derog ⟨2010, 7, 15⟩ == 10000
#guard bmwCapBp derog ⟨2016, 7, 16⟩ == 5000
#guard bmwCapBp derog ⟨2020, 7, 16⟩ == 3500
-- A five-year postponement counts for four only.
#guard (BmwTarget.c.deadline 5) == ⟨2020, 7, 16⟩
-- 1995: 1 000 000 t of biodegradable municipal waste; 2017: 340 000 t landfilled meets 35 %.
#guard bmwTargetMet {} ⟨2017, 1, 1⟩ 340000 1000000
#guard !bmwTargetMet {} ⟨2017, 1, 1⟩ 360000 1000000

/-! ### Art. 5(3) and (4), Art. 6: acceptance -/

private def today : Date := ⟨2026, 12, 11⟩
-- Treated mixed municipal waste at a non-hazardous landfill.
private def mixedMunicipal : WasteLoad := { municipal := true, treated := true }
#guard accepted .nonHazardous mixedMunicipal today
#guard !accepted .inert mixedMunicipal today
#guard !accepted .hazardous mixedMunicipal today
-- Untreated municipal waste: Art. 6(a).
#guard !accepted .nonHazardous { municipal := true } today
-- Leachate tanker: liquid waste.
#guard !accepted .hazardous { liquid := true, properties := [.hp14], treated := true } today
-- Solvent residues, flammable: banned everywhere.
#guard !accepted .hazardous { properties := [.hp3, .hp6], treated := true } today
-- Treated fly ash, toxic (HP 6): hazardous landfill only.
private def flyAsh : WasteLoad := { properties := [.hp6], treated := true }
#guard accepted .hazardous flyAsh today
#guard !accepted .nonHazardous flyAsh today
-- Vitrified fly ash, stable and non-reactive: also at a non-hazardous landfill.
private def vitrified : WasteLoad := { properties := [.hp6], stableNonReactive := true, treated := true }
#guard accepted .nonHazardous vitrified today
-- Infectious hospital waste.
#guard !accepted .hazardous { clinical := true, properties := [.hp9], treated := true } today
-- Construction rubble, inert, treatment not feasible.
private def rubble : WasteLoad := { inert := true, treatmentExempt := true }
#guard accepted .inert rubble today
#guard accepted .nonHazardous rubble today
-- Tyres.
#guard !accepted .nonHazardous { tyre := .whole, treated := true } today
#guard accepted .nonHazardous { tyre := .wholeEngineering, treated := true } today
#guard !accepted .nonHazardous { tyre := .shredded, treated := true } today
#guard accepted .nonHazardous { tyre := .shredded, treated := true } ⟨2006, 7, 15⟩
#guard accepted .nonHazardous { tyre := .whole, bicycleOrLargeTyre := true, treated := true } today
-- Separately collected paper: banned from 5 July 2020; sorting residues with best outcome allowed.
#guard !accepted .nonHazardous { separatelyCollected := true, treated := true } today
#guard accepted .nonHazardous { separatelyCollected := true, treated := true } ⟨2020, 7, 4⟩
#guard accepted .nonHazardous { separatelyCollected := true, residueBestOutcome := true, treated := true } today
-- Annex II criteria not met; dilution.
#guard !accepted .nonHazardous { municipal := true, treated := true, meetsAnnexII := false } today
#guard !accepted .nonHazardous { municipal := true, treated := true, diluted := true } today
-- Art. 5(3a): endeavour from 2030.
#guard recoveryEndeavourApplies 2030 true false
#guard !recoveryEndeavourApplies 2029 true false
#guard !recoveryEndeavourApplies 2031 true true

/-! ### Art. 5(5) to (8) and Art. 5a: the 10 % target -/

#guard municipalCapBp 0 2034 == 10000
#guard municipalCapBp 0 2035 == 1000
#guard municipalCapBp 5 2035 == 2500
#guard municipalCapBp 5 2039 == 2500
#guard municipalCapBp 5 2040 == 1000
#guard municipalCapBp 9 2040 == 1000
#guard municipalCapBp 3 2038 == 1000
-- A Member State that landfilled 70 % in 2013 notifies on 1 June 2033 with an Annex IV plan.
#guard postponementAvailable 7000 ⟨2033, 6, 1⟩ true
#guard effectiveDelay 5 (postponementAvailable 7000 ⟨2033, 6, 1⟩ true) == 5
-- Notified in March 2034: too late.
#guard !postponementAvailable 7000 ⟨2034, 3, 1⟩ true
#guard effectiveDelay 5 (postponementAvailable 7000 ⟨2034, 3, 1⟩ true) == 0
-- Notified in June 2033: timely under the main reading, late under the strict one.
#guard !(decide ((⟨2033, 6, 1⟩ : Date).key ≤ postponementNotificationDeadlineStrict.key))
-- 50 % in 2013: not eligible.
#guard !postponementAvailable 5000 ⟨2030, 1, 1⟩ true
-- Art. 5(7): revision request and revised plan.
#guard revisionRequestDeadline ⟨2033, 6, 1⟩ == ⟨2033, 9, 1⟩
#guard revisedPlanDeadline ⟨2033, 8, 31⟩ == ⟨2033, 11, 30⟩
-- Art. 5a: 5 Mt generated; 300 kt landfilled directly, 100 kt sorting residues, 50 kt
-- incinerated for disposal, 60 kt recycling rejects (not counted), 40 kt shipped for landfill.
private def country2035 : MunicipalData := { generatedKg := 5000000000, landfilledKg := 300000000, preTreatmentResidueKg := 100000000, incinerationDisposalKg := 50000000, recoveryResidueKg := 60000000, shippedForLandfillKg := 40000000 }
#guard country2035.reportedLandfilledKg == 490000000
#guard municipalTargetMet 0 2035 country2035
-- Shipping 100 kt more abroad changes nothing.
#guard (country2035.shipAbroad 100000000).reportedLandfilledKg == country2035.reportedLandfilledKg
-- 15 % landfilled: fails 10 %, passes the 25 % floor under postponement.
private def country15 : MunicipalData := { generatedKg := 1000, landfilledKg := 150 }
#guard !municipalTargetMet 0 2035 country15
#guard municipalTargetMet 5 2035 country15
#guard !municipalTargetMet 5 2040 country15
-- Art. 5b: early warning three years before.
#guard earlyWarningYear 2035 == 2032

/-! ### Art. 8: permit -/

private def permitBase : PermitFacts := { cls := .nonHazardous, compliesWithDirective := true, competentManager := true, accidentPrevention := true, financialSecurity := true, inLineWithPlan := true }
#guard permitBase.mayIssue
private def noSecurity : PermitFacts := { permitBase with financialSecurity := false }
#guard !noSecurity.mayIssue
private def inertWaived : PermitFacts := { noSecurity with cls := .inert, inertSecurityWaiver := true }
#guard inertWaived.mayIssue
#guard !mayCommenceDisposal true false

/-! ### Art. 10: costs -/

private def plan30 : CostPlan := { setupAndOperationCents := 4000000000, financialSecurityCents := 50000000, closureAndAftercareCents := 1500000000, aftercareYearsCosted := 30, priceRevenueCents := 5600000000 }
#guard plan30.compliant
#guard plan30.coversSecurity
private def plan20 : CostPlan := { plan30 with aftercareYearsCosted := 20 }
#guard !plan20.compliant
private def underpriced : CostPlan := { plan30 with priceRevenueCents := 5000000000 }
#guard !underpriced.compliant

/-! ### Art. 11: acceptance procedures -/

#guard ({ documentation := true, documentsChecked := true, visualInspection := true, registerKept := true, acknowledgement := true } : Reception).complete
#guard !({ documentation := true, documentsChecked := true, visualInspection := false, registerKept := true, acknowledgement := true } : Reception).complete
#guard samplesKeptLongEnough ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩
#guard !samplesKeptLongEnough ⟨2026, 1, 15⟩ ⟨2026, 2, 14⟩
#guard mustNotifyNonAcceptance false

/-! ### Art. 13: closure -/

private def closedSite : Closure := { trigger := some .permitConditionsMet, finalInspection := true, reportsAssessed := true, approvalCommunicated := true }
#guard closedSite.definitelyClosed
#guard closedSite.aftercareDuty true
#guard !({ closedSite with approvalCommunicated := false } : Closure).definitelyClosed
#guard !({ closedSite with trigger := none } : Closure).definitelyClosed

/-! ### Art. 14: existing landfills -/

private def oldSite : ExistingLandfill := { planPresentedOnTime := true, decision := .pending, compliant := false }
#guard oldSite.mayOperate ⟨2002, 1, 1⟩
#guard oldSite.mayOperate ⟨2005, 1, 1⟩
#guard !oldSite.mayOperate ⟨2010, 1, 1⟩
private def refusedSite : ExistingLandfill := { oldSite with decision := .refused }
#guard !refusedSite.mayOperate ⟨2003, 1, 1⟩
private def upgraded : ExistingLandfill := { oldSite with decision := .approved, compliant := true }
#guard upgraded.mayOperate ⟨2026, 1, 1⟩
#guard !({ upgraded with planPresentedOnTime := false } : ExistingLandfill).mayOperate ⟨2003, 1, 1⟩

/-! ### Art. 15: reporting -/

#guard reportingDeadline 2025 == ⟨2027, 6, 30⟩

end EuLaw.Environment.Landfill
