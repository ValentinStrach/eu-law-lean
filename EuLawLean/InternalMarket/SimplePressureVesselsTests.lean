import EuLawLean.InternalMarket.SimplePressureVessels

/-!
# Directive 2014/29/EU (simple pressure vessels): tests

Realistic cases run through `EuLaw.InternalMarket.SimplePressureVessels`: compressor receivers,
air brake reservoirs and small air tanks against the scope of Art. 1, the PS x V bands and the
modules of Art. 13, the duties of manufacturers, importers and distributors, the Annex I and
Annex II figures, the CE marking and inscriptions, the safeguard procedure, the emergency
procedures and the dates of Arts. 41 to 44.
-/

namespace EuLaw.InternalMarket.SimplePressureVesselsTests

open EuLaw.Time EuLaw.InternalMarket.SimplePressureVessels

/-- A 50-litre steel compressor receiver at 10 bar: 500 bar.L. -/
def receiver : Vessel := {}

/-- A 20-litre air brake reservoir for a lorry at 10 bar: 200 bar.L. -/
def brakeReservoir : Vessel := { capacityMl := 20000 }

/-- A 5-litre air tank for a portable compressor at 8 bar: 40 bar.L. -/
def smallTank : Vessel := { psMbar := 8000, capacityMl := 5000 }

/-- A 500-litre workshop receiver at 11 bar: 5 500 bar.L. -/
def workshopReceiver : Vessel := { psMbar := 11000, capacityMl := 500000 }

/-! ## Scope (Art. 1) -/

-- Art. 1(1): the four vessels are within the Directive.
#guard inScope receiver && inScope brakeReservoir && inScope smallTank && inScope workshopReceiver
-- Art. 1(1)(d): a 1 000-litre receiver at 11 bar (11 000 bar.L) is outside (it falls under the
-- Pressure Equipment Directive).
#guard !inScope { psMbar := 11000, capacityMl := 1000000 }
-- Art. 1(1)(d): a 1-litre vessel at 35 bar is outside, although PS x V is only 35 bar.L.
#guard !inScope { psMbar := 35000, capacityMl := 1000 }
-- Art. 1(1)(a): a vessel for carbon dioxide, a fired vessel, an unwelded vessel are outside.
#guard !inScope { fluid := .other }
#guard !inScope { fired := true }
#guard !inScope { welded := false }
-- Art. 1(1)(a): a nitrogen accumulator is within.
#guard inScope { fluid := .nitrogen }
-- Art. 1(1)(b), (e): an aluminium alloy vessel up to 100 degrees is in, at 120 degrees out.
#guard inScope { material := .aluminiumAlloy, tmaxC := 100 }
#guard !inScope { material := .aluminiumAlloy, tmaxC := 120 }
-- Art. 1(1)(e): a steel vessel at 250 degrees is in; at -60 degrees minimum it is out.
#guard inScope { tmaxC := 250 }
#guard !inScope { tminC := -60 }
-- Art. 1(1)(c): a spherical vessel is outside.
#guard !inScope { shape := .other }
-- Art. 1(2): a fire extinguisher and a ship's starting-air vessel are excluded.
#guard !inScope { exclusion := some .fireExtinguisher }
#guard !inScope { exclusion := some .shipsOrAircraft }

/-! ## Bands, requirements and conformity assessment (Arts. 4, 12, 13) -/

#guard receiver.psv == barL 500
#guard band receiver.psv == .upTo3000
#guard band brakeReservoir.psv == .upTo200
#guard band smallTank.psv == .upTo50
#guard band workshopReceiver.psv == .above3000
-- Art. 4: Annex I for the receiver, sound engineering practice for the small tank.
#guard requirement receiver.psv == .essentialSafety
#guard requirement smallTank.psv == .soundEngineering
-- Art. 13(2)(b): the receiver may use C1 or C2, not C.
#guard modules (band receiver.psv) == [.c1, .c2]
-- Art. 13(2)(c): the brake reservoir (exactly 200 bar.L) may use C1 or C.
#guard modules (band brakeReservoir.psv) == [.c1, .c]
-- Art. 13(2)(a): the workshop receiver only C1.
#guard modules (band workshopReceiver.psv) == [.c1]
-- Art. 13(1): following harmonised standards in full, design type or production type; else
-- production type only. Two times two procedures for the receiver.
#guard (procedures receiver.psv true).length == 4
#guard procedures receiver.psv false == [⟨.productionType, .c1⟩, ⟨.productionType, .c2⟩]
-- Arts. 4(2), 13: no procedure at all for the small tank.
#guard procedures smallTank.psv true == []
-- Art. 12: presumption from harmonised standards only above 50 bar.L.
#guard presumedConforming receiver.psv true
#guard !presumedConforming smallTank.psv true
-- Annex II: in Module C the notified body examines the documents before manufacture.
#guard (Procedure.notifiedBodyRoles ⟨.designType, .c⟩) == [.typeExamination, .examinesDocuments]

/-! ## Annex I and Annex II figures -/

-- Annex I, point 2.1: the workshop receiver needs the calculation method; the receiver may also
-- use the experimental method, but not if its maximum temperature is 120 degrees.
#guard thicknessMethods workshopReceiver.psv 100 == [.calculation]
#guard thicknessMethods receiver.psv 100 == [.calculation, .experimental]
#guard thicknessMethods receiver.psv 120 == [.calculation]
-- Annex I, point 2.1.1: calculated 2.4 mm with a manual longitudinal weld needs 2.8 mm
-- (2.76 rounded up); a 2.7 mm wall fails, 2.8 mm passes.
#guard requiredThickness 24 true == 28
#guard !wallThicknessOk .nonAlloySteel 27 24 true
#guard wallThicknessOk .nonAlloySteel 28 24 true
-- Annex I, point 2.1: an aluminium wall of 2.5 mm fails the 3 mm minimum even if the
-- calculation gives 2 mm.
#guard !wallThicknessOk .aluminiumAlloy 25 20 false
-- Annex I, point 2.1.1(b): ReT 235 and Rm 360 N/mm2: the limit is 0,3 Rm = 108 N/mm2.
#guard membraneStressOk 108 235 360
#guard !membraneStressOk 109 235 360
-- Annex I, point 2.1.2: PS 10 bar, burst test held at 50 bar with 0.8 % deformation.
#guard experimentalOk 10000 50000 80
#guard !experimentalOk 10000 49000 80
-- Annex I, point 2(c)(ii): 10.9 bar momentarily on a 10 bar vessel is allowed, 11.1 bar is not;
-- permanently, 10.1 bar is not.
#guard pressureOk 10000 10900 true
#guard !pressureOk 10000 11100 true
#guard !pressureOk 10000 10100 false
-- Annex I, point 2(a): a vessel designed for 0 degrees minimum is checked at -10 degrees.
#guard qualityTemperature 0 == -10
#guard qualityTemperature (-30) == -30
-- Annex I, point 1.1.1: an S235-type sheet of 3 mm, 0.17 % carbon, Rm,max 510 N/mm2, 26 %.
#guard ({ carbon := 17, elongation := 26 } : Steel).ok
-- Carbon 0.25 % is too much; a 2 mm sheet tested across the rolling direction needs 15 %.
#guard !({ carbon := 25 } : Steel).ok
#guard ({ thicknessTenthMm := 20, parallel := false, elongation := 15 } : Steel).ok
#guard !({ thicknessTenthMm := 30, parallel := false, elongation := 19 } : Steel).ok
-- Annex I, point 1.1.1(c)(iii): KCV 40, 32, 38 passes; 40, 24, 50 fails (below 25).
#guard kcvOk 40 32 38
#guard !kcvOk 40 24 50
-- Annex I, point 1.1.2: non-alloy aluminium at 99.5 %, annealed, Rm,max 120, 20 % passes.
#guard aluminiumOk true 995 true 120 true 20
#guard !aluminiumOk true 994 true 120 true 20
#guard !aluminiumOk false 0 true 360 true 20
-- Annex II, point 2.3.1(b): design pressure 11 bar, test pressure 16.5 bar.
#guard testPressure 11000 == 16500
-- Annex III, point 3.1(g): a batch of 3 000 is allowed, 3 001 is not.
#guard batchOk 3000 && !batchOk 3001
-- Annex II, point 2.3.1(d), (e): the experimental method uses the five-vessel test; a vessel
-- of an accepted batch that failed its hydrostatic test may not be placed.
#guard weldCheck .experimental == .fiveVesselHydrostatic
#guard !c1MayPlace true false

/-! ## Economic operators (Arts. 6 to 11) -/

#guard manufacturerDuties smallTank.psv == [.soundEngineering, .inscriptions]
#guard Duty.ceMarking ∈ manufacturerDuties receiver.psv
-- Art. 10: a distributor selling under its own brand is a manufacturer.
#guard effectiveRole .distributor true false == .manufacturer
-- Arts. 6(3), 8(8): receiver placed on 15 June 2020: documents kept until 15 June 2030.
#guard mustKeep .manufacturer .technicalDocumentation receiver.psv ⟨2020, 6, 15⟩
  ⟨2030, 6, 15⟩
#guard !mustKeep .manufacturer .technicalDocumentation receiver.psv ⟨2020, 6, 15⟩
  ⟨2030, 6, 16⟩
#guard mustKeep .importer .declaration receiver.psv ⟨2020, 6, 15⟩ ⟨2025, 1, 1⟩
#guard !mustKeep .importer .technicalDocumentation receiver.psv ⟨2020, 6, 15⟩ ⟨2025, 1, 1⟩
-- Small tank: no declaration exists, nothing to keep.
#guard !mustKeep .manufacturer .declaration smallTank.psv ⟨2020, 6, 15⟩ ⟨2021, 1, 1⟩
-- Art. 11: supplied on 1 March 2018, the supplier is identified until 1 March 2028.
#guard mustIdentify ⟨2018, 3, 1⟩ ⟨2028, 3, 1⟩
#guard !mustIdentify ⟨2018, 3, 1⟩ ⟨2028, 3, 2⟩
-- Art. 8(2): an importer of the receiver without CE marking may not place it; an importer of
-- the small tank needs no CE marking but needs the inscriptions.
#guard !({ ceMarking := false } : ImporterChecks).mayPlace receiver.psv
#guard ({ ceMarking := false } : ImporterChecks).mayPlace smallTank.psv
#guard !({ inscriptions := false } : ImporterChecks).mayPlace smallTank.psv
-- Art. 8(2) second subparagraph: reason to believe the receiver does not conform: hold back.
#guard !({ reasonToBelieveNonConforming := true } : ImporterChecks).mayPlace receiver.psv
#guard actionsBefore .importer receiver.psv true == [.holdBack, .informSupplier,
  .informAuthorities]
-- Art. 9(2): a distributor of the small tank checks inscriptions and instructions, not CE.
#guard ({ ceMarking := false } : DistributorChecks).mayMakeAvailable smallTank.psv
#guard !({ ceMarking := false } : DistributorChecks).mayMakeAvailable receiver.psv
-- Art. 3(2): a national rule requiring periodic inspection by the user is allowed; one requiring
-- a different safety valve fitted to the vessel itself is not.
#guard workerProtectionAllowed false && !workerProtectionAllowed true

/-! ## CE marking and inscriptions (Arts. 15, 16, Annex III) -/

#guard requiredMarkings receiver.psv false == [.ce, .notifiedBodyNumber, .inscriptions]
#guard requiredMarkings smallTank.psv false == [.inscriptions]
/-- The CE marking facts of the receiver, affixed by its manufacturer in 2026. -/
def receiverCE : CEFacts :=
  { affixing := ceAffixing receiver.psv .manufacturer, yearDigits := some 26 }

-- Annex III, point 1.1: CE marking affixed in 2026 shows "26".
#guard ceMarkingOk receiverCE
#guard !ceMarkingOk { receiverCE with yearDigits := none }
-- Art. 16(3): without the notified body number the marking is not correct.
#guard !ceMarkingOk { receiverCE with numberFollows := false }
-- Art. 30(2) of Regulation 765/2008: a CE marking on the small tank is unlawful.
#guard !(ceAffixing smallTank.psv .manufacturer).lawful
-- Annex III, points 1.2, 1.3: a data plate without the capacity fails; a reusable plate fails.
#guard ({} : Plate).ok
#guard !({ capacity := false } : Plate).ok
#guard !({ dataPlate := true, dataPlateNonReusable := false } : Plate).ok
#guard instructionsParticulars.length == 5

/-! ## Notified bodies (Arts. 25(5), 29) -/

-- Art. 25(5): notified on Monday 2 March 2026 with accreditation: may act from 17 March.
#guard !mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ true true false
#guard mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true true false
-- Without accreditation, two months: not yet on 17 March.
#guard !mayActAsNotified [] ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true false false
-- Art. 29(3) to (5).
#guard bodySteps false false false == [.requireCorrection, .refuseCertificate]
#guard bodySteps true false false == [.requireCorrection, .suspendOrWithdraw]
#guard bodySteps true true false == []

/-! ## Safeguard procedure (Arts. 35 to 38) -/

-- Art. 35(7): information received on Monday 2 March 2026: three months end on Tuesday 2 June;
-- the measure is deemed justified from 3 June.
#guard !deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false
#guard deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false
#guard !deemedJustified [] ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ true
-- Art. 35(4): the operator did not correct in time: provisional measures.
#guard LowVoltage.Step.provisionalMeasures ∈ nationalSteps {}
#guard LowVoltage.Step.provisionalMeasures ∉ nationalSteps { correctedInTime := true }
-- Art. 36.
#guard unionProcedure true false
#guard art36Outcome true .harmonisedShortcoming == .allWithdrawAndStandardObjection
#guard art36Outcome true .failsRequirements == .allWithdraw
#guard art36Outcome false .failsRequirements == .measureWithdrawn
-- Art. 38: a receiver without inscriptions and without declaration.
#guard findings { inscriptionsIrregular := true, noDeclaration := true } ==
  [.inscriptionsIrregular, .noDeclaration]
#guard art38Response { inscriptionsIrregular := true } false == .requireEnd
#guard art38Response { inscriptionsIrregular := true } true == .restrict
#guard art38Response {} true == .nothing
-- Art. 38(1)(b): a missing CE marking matters for the receiver, not for the small tank.
#guard findings (ceFacts receiver.psv false) == [.ceMissing]
#guard findings (ceFacts smallTank.psv false) == []

/-! ## Emergency procedures (Arts. 38a to 38d) -/

/-- Art. 38c: an authorisation by Member State 5, recognised by Member State 9, valid until
    30 June 2027. -/
def authorisation : Authorisation :=
  { grantedBy := 5, recognisedBy := [9], endDate := ⟨2027, 6, 30⟩ }

#guard emergencyApplies {}
#guard !emergencyApplies { modeActive := false }
-- Art. 38a(3): Art. 38c(7) still applies after the mode ended.
#guard art38c7Applies { modeActive := false } true
#guard art38bApplies {} true receiver.psv
#guard !art38bApplies {} true smallTank.psv
-- Art. 38c: authorised by Member State 5, recognised by 9, valid to 30 June 2027 within a mode
-- ending on 31 July 2027.
#guard authorisation.validIn 5 && authorisation.validIn 9
#guard !authorisation.validIn 3
#guard ({ authorisation with unionExtension := true }).validIn 3
#guard authorisation.endDateOk ⟨2027, 7, 31⟩
#guard !({ authorisation with endDate := ⟨2027, 8, 1⟩ }).endDateOk ⟨2027, 7, 31⟩
-- Art. 38c(7): no CE marking or inscriptions, and no free movement guarantee.
#guard requiredMarkings receiver.psv true == []
#guard !freeMovement true true
-- Art. 38d.
#guard art38dAvailable true true false
#guard emergencyPresumption true ⟨2027, 7, 31⟩ ⟨2027, 7, 31⟩
#guard !emergencyPresumption true ⟨2027, 7, 31⟩ ⟨2027, 8, 1⟩
#guard deemedConformingAfter true ⟨2027, 7, 1⟩ ⟨2027, 7, 31⟩ false

/-! ## Dates (Arts. 41 to 44) -/

#guard inForce == ⟨2014, 4, 18⟩
-- Art. 41: a vessel certified under Directive 2009/105/EC and placed on 1 March 2016 may still be
-- made available; one placed on 1 May 2016 must comply with Directive 2014/29/EU.
#guard mayBeMadeAvailable ⟨2016, 3, 1⟩ false true
#guard !mayBeMadeAvailable ⟨2016, 5, 1⟩ false true
#guard mayBeMadeAvailable ⟨2016, 5, 1⟩ true false

end EuLaw.InternalMarket.SimplePressureVesselsTests
