import EuLawLean.Transport.HeavyDutyEmissions

/-!
# Regulation (EC) No 595/2009: concrete cases

Vehicles, engines, measurements and incentive amounts are realistic illustrations; the measured
emission values are invented. Masses in kg, emissions in mg/kWh (NH3 in ppm, particle numbers
per kWh), money in cents.
-/

namespace EuLaw.Transport.HeavyDutyEmissionsTests

open EuLaw.Time
open EuLaw.Transport
open EuLaw.Transport.HeavyDutyEmissions

/-! ## Art. 2: scope -/

-- Art. 2: a 40-tonne N3 tractor and a city bus (M3) are always covered.
#guard inScope .N3 8000 && inScope .M3 12000
-- Art. 2: a large van (N2) with a reference mass of 2 800 kg is covered; at 2 610 kg it is not.
#guard inScope .N2 2800 && !inScope .N2 2610
-- Art. 2 and Art. 2(1) of Regulation 715/2007: the 2 610 kg van falls under 715/2007 instead.
#guard VehicleEmissions.inScope .N2 2610 false
-- Art. 2: a heavy M1 motorhome of 2 900 kg reference mass is covered.
#guard inScope .M1 2900
-- Art. 2: trailers are covered only for Arts. 5a to 5c.
#guard !inScope .O4 9000 && trailerInScopeFor5a5c .O4 && !trailerInScopeFor5a5c .O2
-- Art. 3(15): a vehicle of 2 700 kg in running order has a reference mass of 2 725 kg.
#guard referenceMass 2700 == 2725
-- Art. 2, third paragraph: an incomplete chassis cab of 2 500 kg, every bodywork above 2 610 kg.
#guard incompleteExtensionDue true 2500 true
#guard !incompleteExtensionDue true 2500 false && !incompleteExtensionDue false 2500 true
-- Art. 2, fourth paragraph: a variant of 2 450 kg meeting the 715/2007 CO2 rules; 2 300 kg not.
#guard variantExtensionDue true 2450 true && !variantExtensionDue true 2300 true

/-! ## Art. 4(2): durability periods -/

-- Art. 4(2)(c): a 44-tonne N3 tractor: 700 000 km or seven years.
#guard band .N3 44000 none == some .c && Band.c.km == 700000 && Band.c.years == 7
-- Art. 4(2)(b): a 12-tonne N3 rigid truck and an N2 delivery truck: 300 000 km or six years.
#guard band .N3 12000 none == some .b && band .N2 7000 none == some .b
-- Art. 4(2)(a): a heavy M2 minibus: 160 000 km or five years.
#guard band .M2 5000 none == some .a && Band.a.km == 160000 && Band.a.years == 5
-- Art. 4(2)(b), (c): a Class I city bus, a Class III coach, a small and a large Class B bus.
#guard band .M3 18000 (some .I) == some .b && band .M3 19000 (some .III) == some .c
#guard band .M3 7500 (some .B) == some .b && band .M3 8000 (some .B) == some .c
-- Art. 4(2): an M3 with no class given has no band; a trailer has none.
#guard band .M3 18000 none == none && band .O4 30000 none == none
-- Art. 4(2): tested on 1 March 2025 at 650 000 km, a tractor first registered on 1 June 2019 is
-- within its period; at 710 000 km it is not; on 1 June 2026 it is not either.
#guard Band.c.within ⟨2019, 6, 1⟩ ⟨2025, 3, 1⟩ 650000
#guard !Band.c.within ⟨2019, 6, 1⟩ ⟨2025, 3, 1⟩ 710000
#guard !Band.c.within ⟨2019, 6, 1⟩ ⟨2026, 6, 1⟩ 400000
-- Art. 4(2): the seven years of point (c) end on 1 June 2026.
#guard Band.c.periodEnd ⟨2019, 6, 1⟩ == ⟨2026, 6, 1⟩

/-! ## Annex I: Euro VI limits -/

-- Annex I: the WHTC (CI) NOx limit is 460 mg/kWh, the WHSC (CI) one 400 mg/kWh.
#guard limit .whtcCI .nox == some 460 && limit .whscCI .nox == some 400
-- Annex I: NH3 10 ppm on every row; PM mass 10 mg/kWh.
#guard [Row.whscCI, .whtcCI, .whtcPI].all (fun r => limit r .nh3 == some 10 && limit r .pmMass == some 10)
-- Annex I: units.
#guard Pollutant.nh3.unit == .ppm && Pollutant.pmNumber.unit == .perKWh && Pollutant.co.unit == .mgPerKWh

/-- A diesel engine on the WHTC: CO 1 200, THC 40, NOx 350, NH3 4 ppm, PM 3, PN 2 x 10^11. -/
def dieselWhtc : Pollutant → Nat
  | .co => 1200
  | .thc => 40
  | .nox => 350
  | .nh3 => 4
  | .pmMass => 3
  | .pmNumber => 200000000000
  | _ => 0

/-- The same engine with NOx at 480 mg/kWh (for instance after reagent tampering). -/
def dieselTampered : Pollutant → Nat
  | .nox => 480
  | p => dieselWhtc p

/-- A natural gas engine on the WHTC: CH4 620 mg/kWh, PN 7 x 10^11. -/
def gasWhtc : Pollutant → Nat
  | .co => 2000
  | .nmhc => 50
  | .ch4 => 620
  | .nox => 300
  | .nh3 => 6
  | .pmMass => 2
  | .pmNumber => 700000000000
  | _ => 0

/-- The gas engine with CH4 at 420 mg/kWh. -/
def gasClean : Pollutant → Nat
  | .ch4 => 420
  | p => gasWhtc p

-- Art. 5(1), Annex I: the diesel engine complies on the WHTC; the tampered one does not.
#guard complies .whtcCI dieselWhtc false
#guard !complies .whtcCI dieselTampered false
-- Annex I: the diesel engine also complies on the WHSC (NOx 350 below 400).
#guard complies .whscCI dieselWhtc false
-- Annex I: the gas engine fails on CH4 (620 above 500).
#guard !complies .whtcPI gasWhtc true
-- Annex I, footnote (2): with CH4 at 420, PN 7 x 10^11 fails once the PI limit applies.
#guard !complies .whtcPI gasClean true && complies .whtcPI gasClean false
-- Annex I: THC is not limited for PI engines: a gas engine with 5 000 mg THC still passes.
#guard complies .whtcPI (fun p => if p = .thc then 5000 else gasClean p) false

/-! ## Arts. 3(8), 5(3), 5a, 5b -/

-- Art. 3(8), Art. 5(3): software that cuts EGR at motorway speed is a prohibited defeat strategy.
#guard ({ reducesEffectiveness := true, inNormalOperation := true, outsideTestProcedures := false } : Strategy).prohibited
-- Art. 3(8): a strategy that does not reduce effectiveness is not a defeat strategy.
#guard !({ reducesEffectiveness := false, inNormalOperation := true, outsideTestProcedures := true } : Strategy).prohibited

/-- A new N3 tractor with all the Art. 5a(2) devices and its range determined. -/
def fittedTractor : EnvPerformance := { monitoringDevices := true, rangeDetermined := true }

-- Art. 5a(2), Art. 5b: the fitted tractor passes; an O4 trailer without payload device is refused.
#guard art5aMet .N3 fittedTractor && !art5bRefusal .N3 fittedTractor true
#guard art5bRefusal .O4 { trailerInfluenceDetermined := true } true
-- Art. 5b: no refusal while the implementing measures do not apply.
#guard !art5bRefusal .O4 {} false

/-! ## Arts. 7 and 11 -/

-- Art. 11(2): a repairer removing the AdBlue system is penalised; an operator driving without
-- reagent is penalised; a repairer is not penalised for false declarations.
#guard penaltyRequired .repairer .noxTampering && penaltyRequired .operator .drivingWithoutReagent
#guard !penaltyRequired .repairer .falseDeclaration && penaltyRequired .manufacturer .defeatStrategy
-- Art. 7(2): only operators must keep reagent in the vehicle.
#guard reagentDuty .operator && !reagentDuty .manufacturer

/-! ## Art. 8: timetable -/

/-- A Euro V truck (not compliant with this Regulation). -/
def euroVTruck : NewItem := {}

/-- A Euro V engine sold as a replacement for an in-service truck. -/
def euroVReplacement : NewItem := { engine := true, replacementForInService := true }

/-- A Euro VI truck. -/
def euroVITruck : NewItem := { compliesEuroVI := true }

-- Art. 8(1): a Euro V type is refused from 31 December 2012, not on 30 December 2012.
#guard mustRefuseNewType euroVTruck ⟨2012, 12, 31⟩ && !mustRefuseNewType euroVTruck ⟨2012, 12, 30⟩
-- Art. 8(2): a Euro V truck can still be registered on 30 December 2013, not on 31 December 2013.
#guard !vehicleProhibited euroVTruck ⟨2013, 12, 30⟩ && vehicleProhibited euroVTruck ⟨2013, 12, 31⟩
-- Art. 8(2): a Euro V replacement engine stays available in 2020; a new Euro V engine does not.
#guard !engineProhibited euroVReplacement ⟨2020, 5, 1⟩
#guard engineProhibited { engine := true } ⟨2020, 5, 1⟩
-- Art. 8(1): a pre-Euro VI certificate for export to a third country, marked as such.
#guard preEuroVICertificateAllowed true true && !preEuroVICertificateAllowed true false
-- Art. 8(3), Art. 18: early Euro VI approval requested in March 2011, measures in force.
#guard earlyProtection euroVITruck true true ⟨2011, 3, 1⟩
#guard !earlyProtection euroVITruck true false ⟨2011, 3, 1⟩ && !earlyProtection euroVITruck true true ⟨2009, 8, 6⟩
-- Art. 8 and Regulation 2024/1257: this Regulation stops prohibiting on 1 July 2031.
#guard vehicleProhibited euroVTruck ⟨2031, 6, 30⟩ && !vehicleProhibited euroVTruck ⟨2031, 7, 1⟩
#guard repealedFrom == ⟨2031, 7, 1⟩

/-! ## Art. 9 -/

-- Art. 9: an unapproved aftermarket SCR catalyst for a Euro VI truck is prohibited.
#guard replacementDeviceProhibited true false && !replacementDeviceProhibited true true

/-! ## Art. 10: incentives -/

/-- A purchase premium of EUR 3 000 for a new Euro VI truck, cost of devices EUR 5 000. -/
def premium : Incentive :=
  { kind := .newVehicle, measuresInForce := true, conditionMet := true,
    amountCents := 300000, additionalCostCents := 500000 }

-- Art. 10(1): granted in 2012, it is permitted; in 2014 it is not.
#guard premium.permitted ⟨2012, 6, 1⟩ && !premium.permitted ⟨2014, 1, 1⟩
-- Art. 10(3): EUR 6 000 exceeds the EUR 5 000 additional cost.
#guard !({ premium with amountCents := 600000 }).permitted ⟨2012, 6, 1⟩
-- Art. 10(2): a retrofit grant for a bus in 2016 is permitted; a scrapping grant for a
-- Euro VI vehicle is not.
#guard ({ premium with kind := .retrofit }).permitted ⟨2016, 9, 1⟩
#guard !({ premium with kind := .scrapping, conditionMet := false }).permitted ⟨2016, 9, 1⟩
-- Art. 18: Art. 10 applies from 7 August 2009, not before.
#guard !premium.permitted ⟨2009, 8, 6⟩ && premium.permitted ⟨2009, 8, 7⟩

/-! ## Arts. 13a, 14, 17, 18 -/

#guard !mayAdopt .none && mayAdopt .positive && !mayAdopt .negative
#guard implementingMeasuresBy == ⟨2010, 4, 1⟩ && penaltiesNotifiedBy == ⟨2011, 2, 7⟩
#guard RepealedDirective.dir2005_55.repealedFrom == ⟨2013, 12, 31⟩
#guard Provision.art10.appliesFrom == ⟨2009, 8, 7⟩ && Provision.other.appliesFrom == ⟨2012, 12, 31⟩
#guard inForceOn ⟨2020, 1, 1⟩ && !inForceOn ⟨2009, 8, 6⟩

end EuLaw.Transport.HeavyDutyEmissionsTests
