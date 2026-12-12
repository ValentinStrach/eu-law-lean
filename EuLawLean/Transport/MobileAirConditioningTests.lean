import EuLawLean.Transport.MobileAirConditioning

/-! # Directive 2006/40/EC: vehicle, type-approval and workshop cases -/

namespace EuLaw.Transport.MobileAirConditioningTests

open EuLaw.Time EuLaw.Transport.MobileAirConditioning

private def hfc134a : Substance := ⟨.hfc 2, false, 1300⟩
private def hfc32 : Substance := ⟨.hfc 1, false, 550⟩
private def hfc125 : Substance := ⟨.hfc 2, false, 3400⟩
private def co2 : Substance := ⟨.other, false, 1⟩

private def pureGas (s : Substance) : Refrigerant := ⟨⟨s, 1, by decide⟩, [], false⟩

-- Art. 3(5)-(9), Annex Part 2: reproduce the exact OJ blend and avoid whole-number rounding.
private def exampleBlend : Refrigerant :=
  { first := ⟨hfc32, 23, by decide⟩
    rest := [⟨hfc125, 25, by decide⟩, ⟨hfc134a, 52, by decide⟩] }
#guard exampleBlend.gwp == 3305 / 2
#guard exampleBlend.highGwp
-- Weighted 149 parts HFC-32 plus 400 parts CO₂: exactly 150. One more part HFC crosses it.
private def thresholdBlend (hfcMass : Nat) (positive : 0 < hfcMass) : Refrigerant :=
  { first := ⟨hfc32, hfcMass, positive⟩, rest := [⟨co2, 400, by decide⟩] }
#guard (thresholdBlend 149 (by decide)).gwp == 150
#guard !(thresholdBlend 149 (by decide)).highGwp
#guard (thresholdBlend 150 (by decide)).highGwp
#guard !(pureGas co2).isFGas
#guard !(pureGas { hfc134a with ozoneControlled := true }).highGwp
#guard !({ exampleBlend with ozoneControlled := true }).isFGas
#guard (GasFamily.pfc 6).fluorinated && !(GasFamily.pfc 7).fluorinated
#guard GasFamily.sulphurHexafluoride.fluorinated

private def single : System := ⟨true, false, true, pureGas hfc134a⟩
private def dual : System := { single with engineCompartmentEvaporator := true }
private def car : Vehicle := ⟨.M1, 2000, single⟩
private def van : Vehicle := ⟨.N1, 1305, dual⟩

-- Arts. 2 and 3: M1 has no 1 305 kg limit; N1 class II, minibuses and cargo cooling are out.
#guard car.covered && van.covered
#guard !({ van with referenceMassKg := 1306 }).covered
#guard !({ car with category := .M2 }).covered
#guard assessDesign { van with system := { dual with passengerCooling := false } }
  .newVehicle ⟨2025, 1, 1⟩ none == .outsideScope
#guard refrigerantDisclosureRequired car true && !refrigerantDisclosureRequired car false

-- Arts. 5, 7, 10 and 11: deadlines run from adoption, not publication or national application.
#guard testAdopted ≤ testMeasuresDue
#guard entryIntoForce == ⟨2006, 7, 4⟩
#guard transpositionBy == ⟨2008, 1, 4⟩
#guard nationalApplication == ⟨2008, 1, 5⟩
#guard !protectedAgainstRefusal car .newType ⟨2007, 12, 20⟩ none true
#guard protectedAgainstRefusal car .newType ⟨2007, 12, 21⟩ none true
#guard !protectedAgainstRefusal car .newType ⟨2007, 12, 21⟩ none false
#guard assessDesign car .newType ⟨2008, 6, 20⟩ (some 40001) == .noDesignBar
#guard assessDesign car .newType ⟨2008, 6, 21⟩ (some 40001) == .excessiveLeakage
#guard assessDesign car .newType ⟨2008, 6, 21⟩ (some 39999) == .noDesignBar
#guard assessDesign car .newType ⟨2008, 6, 21⟩ (some 40000) == .atTestBoundary
#guard !DesignResult.atTestBoundary.mandatoryRefusal
#guard mandatoryAction car .newType ⟨2008, 6, 21⟩ (some 40001) == some .refuseTypeApproval
#guard assessDesign van .newVehicle ⟨2009, 6, 20⟩ (some 60001) == .noDesignBar
#guard assessDesign van .newVehicle ⟨2009, 6, 21⟩ (some 60000) == .atTestBoundary
#guard assessDesign van .newVehicle ⟨2009, 6, 21⟩ (some 60001) == .excessiveLeakage
#guard assessDesign van .newVehicle ⟨2009, 6, 21⟩ (some 59999) == .noDesignBar
#guard assessDesign van .newVehicle ⟨2009, 6, 21⟩ none == .needsTestEvidence
#guard assessDesign car .newType ⟨2010, 12, 31⟩ (some 10000) == .noDesignBar
#guard assessDesign car .newType ⟨2011, 1, 1⟩ (some 0) == .prohibitedDesign
#guard !protectedAgainstRefusal car .newType ⟨2011, 1, 1⟩ (some 0) true
#guard assessDesign car .newVehicle ⟨2016, 12, 31⟩ (some 10000) == .noDesignBar
#guard assessDesign car .newVehicle ⟨2017, 1, 1⟩ (some 0) == .prohibitedDesign
#guard assessDesign { car with system := { single with designCharge := thresholdBlend 149 (by decide) } }
  .newVehicle ⟨2017, 1, 1⟩ none == .noDesignBar
#guard mandatoryAction car .newVehicle ⟨2017, 1, 1⟩ (some 0) == some .invalidateCertificateAndBarNewVehicle
#guard !mayPromote true false true true && mayPromote true true true true

-- Art. 5(4), C-668/16: a pre-2017 vehicle made under a new type approved for another refrigerant.
private def approvedLowGwpCar : Vehicle := { car with system := { single with designCharge := pureGas co2 } }
#guard mustRestoreApprovedRefrigerant approvedLowGwpCar ⟨2012, 6, 1⟩ (pureGas hfc134a)
#guard !mustRestoreApprovedRefrigerant approvedLowGwpCar ⟨2012, 6, 1⟩ (pureGas co2)
#guard !mustRestoreApprovedRefrigerant car ⟨2010, 12, 31⟩ (pureGas hfc134a)

private def oldType : Option Date := some ⟨2010, 12, 31⟩
private def newType : Option Date := some ⟨2011, 1, 1⟩

-- Art. 6(1): original type approval, installation date and position relative to registration.
#guard retrofitProhibited car newType ⟨2011, 1, 1⟩ true
#guard !retrofitProhibited car oldType ⟨2016, 12, 31⟩ true
#guard retrofitProhibited car oldType ⟨2017, 1, 1⟩ true
#guard !retrofitProhibited car oldType ⟨2017, 1, 1⟩ false

private def historicRefill : Filling :=
  ⟨pureGas hfc134a, ⟨2016, 12, 31⟩, true, true, false, false⟩

-- Art. 6(2): a workshop can refill the old system. A first fill, conversion to high GWP,
-- installation on the cutoff, or a type originally approved from 2011 gives another answer.
#guard !fillingProhibited car oldType ⟨2017, 1, 1⟩ historicRefill
#guard fillingProhibited car oldType ⟨2017, 1, 1⟩ { historicRefill with refillingSystemContainingHighGwp := false }
#guard fillingProhibited car oldType ⟨2017, 1, 1⟩ { historicRefill with fittedOn := ⟨2017, 1, 1⟩ }
#guard fillingProhibited car newType ⟨2017, 1, 1⟩ historicRefill
#guard fillingProhibited car newType ⟨2016, 12, 31⟩ historicRefill

-- Art. 6(3): the loss assessment is independent of the original type's passing laboratory test.
#guard fillingProhibited car oldType ⟨2026, 1, 5⟩ { historicRefill with abnormalLoss := true }
#guard !fillingProhibited car oldType ⟨2026, 1, 5⟩
  { historicRefill with abnormalLoss := true, necessaryRepairCompleted := true }
#guard fillingProhibited car oldType ⟨2026, 1, 5⟩
  { historicRefill with proposed := thresholdBlend 149 (by decide), abnormalLoss := true }
#guard !fillingProhibited car oldType ⟨2026, 1, 5⟩
  { historicRefill with proposed := pureGas co2, abnormalLoss := true }

end EuLaw.Transport.MobileAirConditioningTests
