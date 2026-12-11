import EuLawLean.InternalMarket.Lifts

/-!
# Directive 2014/33/EU (lifts): tests

Realistic cases run through `EuLaw.InternalMarket.Lifts`: passenger, goods and platform lifts
against the scope of Art. 1, the safety components of Annex III, the duties of installers,
importers and distributors, the choice of conformity assessment procedure under Arts. 15 and 16,
the CE marking, the safeguard procedure, the emergency procedures and the transitional rule of
Art. 44.
-/

namespace EuLaw.InternalMarket.LiftsTests

open EuLaw.Time EuLaw.InternalMarket.Lifts

/-! ## Scope (Arts. 1 and 2(1)) -/

-- Art. 1(1)(a): a passenger lift in an office building at 1 m/s.
#guard liftScope {} == .covered
-- Art. 1(1)(b): a bed lift in a hospital carrying persons and goods.
#guard liftScope { transport := .personsAndGoods, speedMmS := 630 } == .covered
-- Art. 1(1)(c): a goods lift in a warehouse that a person can enter, with car controls.
#guard liftScope { transport := .goodsOnly, speedMmS := 500 } == .covered
-- Art. 1(1)(c): a kitchen dumbwaiter, too small to enter, is outside.
#guard liftScope { transport := .goodsOnly, carrierAccessible := false, speedMmS := 300 } == .outside
-- Art. 1(2)(a): a home platform lift at 0.15 m/s is outside; at 0.3 m/s it is inside.
#guard liftScope { speedMmS := 150 } == .outside
#guard liftScope { speedMmS := 300 } == .covered
-- Art. 1(2)(b): a construction site hoist.
#guard liftScope { exclusion := some .constructionSiteHoist, permanentlyServesBuilding := false } == .outside
-- Art. 1(2)(c): a funicular railway.
#guard liftScope { exclusion := some .cableway, guideAngleTenthDeg := 300 } == .outside
-- Art. 1(2)(f): mine winding gear.
#guard liftScope { exclusion := some .mineWindingGear } == .outside
-- Art. 1(2)(g): a theatre stage elevator lifting performers.
#guard liftScope { exclusion := some .theatreElevator } == .outside
-- Art. 1(2)(h): a lift on a cruise ship.
#guard liftScope { exclusion := some .inMeansOfTransport } == .outside
-- Art. 1(2)(k): an escalator.
#guard liftScope { exclusion := some .escalatorOrWalkway } == .outside
-- Art. 2(1): an inclined lift along a staircase at 30 degrees is a lift; at 12 degrees it is not.
#guard liftScope { guideAngleTenthDeg := 300 } == .covered
#guard liftScope { guideAngleTenthDeg := 120 } == .outside
-- Art. 2(1): a scissor lift moving along a fixed course without rigid guides.
#guard liftScope { rigidGuides := false, fixedCourse := true, speedMmS := 200 } == .covered
-- Art. 1(1): a lift that does not permanently serve a building is outside.
#guard liftScope { permanentlyServesBuilding := false } == .outside
-- Art. 1(3): risks partly covered by specific Union law.
#guard liftScope { specificLaw := .partly } == .coveredForOtherRisks

/-! ## Safety components (Art. 1(1), Annex III) -/

-- Annex III, points 1, 3: a landing door lock and an overspeed governor for a passenger lift.
#guard componentInScope .landingDoorLock true
#guard componentInScope .overspeedLimiter true
-- Annex III, point 4: a polyurethane buffer with non-linear characteristic; a linear spring
-- buffer without return damping is not listed; an oil buffer is.
#guard componentInScope (.buffer (.accumulating true false)) true
#guard !componentInScope (.buffer (.accumulating false false)) true
#guard componentInScope (.buffer .dissipating) true
-- Annex III, point 6: a programmable electronic safety circuit (PESSRAL) is listed.
#guard componentInScope (.electricSafetyCircuit true) true
-- Art. 1(1): a door lock for an excluded mine hoist is outside.
#guard !componentInScope .landingDoorLock false
-- A car lighting fitting is not a safety component.
#guard Component.annexIIIPoint .other == none

/-! ## Economic operators (Arts. 7 to 13) -/

-- Art. 7(3): the installer keeps the technical documentation 10 years after placing.
#guard mustKeep .installer .technicalDocumentation ⟨2020, 3, 1⟩ ⟨2030, 3, 1⟩
#guard !mustKeep .installer .technicalDocumentation ⟨2020, 3, 1⟩ ⟨2030, 3, 2⟩
-- Art. 10(8): the importer keeps the declaration, not the technical documentation.
#guard mustKeep .importer .declaration ⟨2020, 3, 1⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .importer .technicalDocumentation ⟨2020, 3, 1⟩ ⟨2025, 1, 1⟩
-- Art. 12: a distributor rebranding a door lock becomes its manufacturer.
#guard effectiveOperator .distributor true false == .manufacturer
#guard effectiveOperator .distributor false false == .distributor
-- Art. 12: an installer is never requalified.
#guard effectiveOperator .installer true true == .installer
-- Art. 10(2): an importer lacking the manufacturer's address may not place the component.
#guard !({ manufacturerContact := false } : ImporterChecks).mayPlace
#guard ({} : ImporterChecks).mayPlace
-- Art. 11(2): a distributor without instructions in the national language may not sell.
#guard !({ instructionsInLanguage := false } : DistributorChecks).mayMakeAvailable
-- Arts. 7(8), 11(4): an installer brings the lift into conformity and informs the authorities
-- of a risk; a distributor makes sure the measures are taken.
#guard actionsOnNonConformity .installer true == [.bringIntoConformity, .informAuthorities]
#guard actionsOnNonConformity .distributor false == [.makeSureMeasuresTaken]
-- Art. 13: identification of a supplier ten years after supply.
#guard identificationEnd ⟨2021, 6, 30⟩ == ⟨2031, 6, 30⟩

/-! ## Conformity assessment (Arts. 14 to 17, Annexes IV to XII) -/

-- Art. 14: EN 81-20 as a harmonised standard with its reference published.
#guard presumed .harmonisedStandard true
-- Art. 16(1)(c), (d): a one-off lift in a listed building, no prior certificate: two routes.
#guard procedureChoice {} {} == [.unitVerification, .fullQADesign]
-- Art. 16(1)(a): a series lift built to a type-examined model lift: three more routes.
/-- Art. 16(1)(a): facts of a series lift built to a type-examined model lift. -/
def seriesLift : LiftFacts := { typeExaminedModel := true }
#guard (procedureChoice {} seriesLift).contains (.modelLift .finalInspection)
#guard !(procedureChoice {} seriesLift).contains (.qualitySystem .finalInspection)
-- Art. 16(1)(a)(i): model lift plus final inspection uses Annexes IV Part B and V.
#guard (LiftProcedure.modelLift .finalInspection).annexes == [.IVB, .V]
-- Art. 16(1)(b)(iii): approved Annex XI quality system plus production QA (module D).
#guard (LiftProcedure.qualitySystem .productionQA).annexes.map Annex.module == [some "H1", some "D"]
-- Art. 15(a): a door lock type-examined and randomly checked (modules B and C 2).
#guard ComponentProcedure.typeExamRandomChecking.annexes.map Annex.module == [some "B", some "C 2"]
-- Art. 15: all three procedures for an overspeed governor.
#guard (componentChoice .overspeedLimiter true).length == 3
-- Art. 16(2): a lift designed by one company and installed by another.
#guard mustSupplyDocuments (.modelLift .finalInspection) false
#guard !mustSupplyDocuments .unitVerification false
-- Art. 17(4): the installer declares the lift, the manufacturer the component.
#guard declarant .lift == .installer
-- Annex IV, Part B, point 2(d): a specimen serving two levels is not enough.
#guard !specimenOk 2
#guard specimenOk 3
-- Annex V, point 3.3(c): an 8-person 630 kg lift is statically tested at 787.5 kg.
#guard staticTestLoadGrams 630 == 787500
-- Annex IV, Part A, point 5: a certificate issued on 29 February 2024 is kept to 28 Feb 2039.
#guard notifiedBodyRetentionEnd ⟨2024, 2, 29⟩ == ⟨2039, 2, 28⟩

/-! ## CE marking (Arts. 18, 19) -/

-- Art. 19(1), (3): CE marking in the car with the notified body number after final inspection.
#guard ceMarkingOk {} ((LiftProcedure.modelLift .finalInspection).annexes.any Annex.numberOnLift)
-- Art. 19(3): without the number it is wrong.
#guard !ceMarkingOk { numberFollows := false } true
-- Art. 19(2): affixed after placing on the market.
#guard !ceMarkingOk { beforePlacing := false } true

/-! ## Safeguard procedure (Arts. 38 to 41) -/

/-- Art. 38(7): date of receipt of the information of Art. 38(4). -/
def received : Date := ⟨2026, 3, 2⟩
-- Art. 38(7): no objection within three months: deemed justified after 2 June 2026.
#guard !deemedJustified [] received ⟨2026, 6, 2⟩ false
#guard deemedJustified [] received ⟨2026, 6, 3⟩ false
-- Art. 39(2): a justified measure on a lift; an unjustified one on a component.
#guard art39Outcome .lift true == .allRestrictOrRecallLift
#guard art39Outcome .component false == .measureWithdrawn
-- Art. 39(3): shortcoming in a harmonised standard.
#guard standardObjection true true
-- Art. 41: CE marking missing, then persisting.
/-- Art. 41(1)(b): a lift without CE marking. -/
def noCE : FormalFacts := { ceMissing := true }
#guard findings noCE == [.ceMissing]
#guard art41Response noCE false == .requireEnd
#guard art41Response noCE true == .restrict
#guard art41Response {} true == .nothing

/-! ## Emergency procedures (Arts. 41a to 41d) -/

-- Art. 41a: all three conditions; without emergency mode, nothing applies.
#guard emergencyApplies {}
#guard !emergencyApplies { modeActive := false }
-- Art. 41a(3): Art. 41c(8) still applies after the mode ended.
#guard art41c8Applies { modeActive := false } true
-- Art. 41c(5): an authorisation granted by Member State 1, recognised by 5.
/-- Art. 41c(1), (5): an authorisation granted by Member State 1 and recognised by 5. -/
def auth : Authorisation := { grantedBy := 1, recognisedBy := [5], endDate := ⟨2027, 6, 30⟩ }
#guard auth.validIn 1 && auth.validIn 5 && !auth.validIn 2
#guard ({ auth with unionExtension := true } : Authorisation).validIn 2
-- Art. 41c(7)(c): end date beyond the mode is not allowed.
#guard auth.endDateOk ⟨2027, 6, 30⟩
#guard !auth.endDateOk ⟨2027, 5, 31⟩
-- Art. 41c(8): no CE marking.
#guard !ceAllowed true
-- Art. 41d(5), (6): presumption ends; products placed earlier stay deemed conforming.
#guard !emergencyPresumption true ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩
#guard deemedConformingAfter true ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ false

/-! ## Dates (Arts. 44 to 48) -/

-- Art. 44: a lift placed under Directive 95/16/EC on 1 March 2016.
#guard mayBePutIntoService ⟨2016, 3, 1⟩ false true
#guard !mayBePutIntoService ⟨2016, 5, 1⟩ false true
#guard inForce == ⟨2014, 4, 18⟩

end EuLaw.InternalMarket.LiftsTests
