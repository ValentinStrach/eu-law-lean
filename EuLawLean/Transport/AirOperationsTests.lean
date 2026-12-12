import EuLawLean.Transport.AirOperations

/-!
# Regulation (EU) No 965/2012: concrete cases

Operators, aircraft, rosters and fuel figures are realistic illustrations; consumption rates are
invented. Times in minutes after 00:00 at reference time, masses and fuel in kg.
-/

namespace EuLaw.Transport.AirOperationsTests

open EuLaw.Time
open EuLaw.Transport.AirOperations

/-! ## Dates (Art. 10 and Regulation 2026/1979) -/

-- Art. 10: published 25 October 2012, in force and applicable on 28 October 2012.
#guard inForce == ⟨2012, 10, 28⟩
#guard inForce == application
-- Regulation 2026/1979: in force on 3 December 2026, Art. 8 replaced from 15 October 2028.
#guard ftlBInForce == ⟨2026, 12, 3⟩

/-! ## Art. 1: scope -/

/-- Art. 1(1): an A320 airline flight. -/
def a320 : Operation :=
  { aircraft := .aeroplane, purpose := .cat, complex := true, engines := 2, mctomKg := 78000 }

/-- Art. 1(7): a hot-air balloon pleasure flight. -/
def hotAir : Operation :=
  { aircraft := .balloon, purpose := .cat }

/-- Art. 1(7): a tethered gas balloon at a fair. -/
def tethered : Operation :=
  { aircraft := .balloon, purpose := .cat, tetheredGasBalloon := true }

/-- Art. 1(8)(a): a gyroplane sightseeing flight for paying passengers. -/
def gyroTour : Operation :=
  { aircraft := .gyroplane, purpose := .cat }

/-- Art. 1(8)(a) and Art. 6(4a)(a): a cost-shared gyroplane flight. -/
def gyroShared : Operation :=
  { aircraft := .gyroplane, purpose := .cat, art6_4a := true }

/-- Art. 1(1a): an air taxi flight with a piloted eVTOL aircraft by day. -/
def vcaFlight : Operation :=
  { aircraft := .vca, purpose := .cat }

/-- Art. 1(5): a police helicopter patrol. -/
def police : Operation :=
  { aircraft := .helicopter, purpose := .nonCommercial, stateOperation := true }

#guard scope a320 == .full
#guard scope hotAir == .oversightOnly
#guard scope tethered == .outside
#guard scope { aircraft := .sailplane, purpose := .nonCommercial : Operation } == .oversightOnly
#guard scope { aircraft := .airship, purpose := .cat : Operation } == .outside
#guard scope gyroTour == .outside
#guard scope gyroShared == .full
#guard scope police == .outside
-- Art. 1(1a): a VCA flight at night is outside.
#guard scope { vcaFlight with vfrDaySurfaceInSight := false } == .outside
#guard scope vcaFlight == .full

/-! ## Art. 2: definitions -/

-- Art. 2(1d): a flight sold to the public is commercial; a corporate flight under a contract
-- with a parent that controls the operator is not.
#guard (CommercialFacts.mk true true false false).isCommercial
#guard !(CommercialFacts.mk true false true true).isCommercial
#guard (CommercialFacts.mk true false true false).isCommercial
-- Art. 2(2): a PC-12 (9 seats, 4 740 kg, propeller turbine) and a Cessna 172 are class B; an
-- aeroplane of 6 800 kg or with 10 seats is not.
#guard performanceClassB true 9 4740
#guard performanceClassB true 3 1111
#guard !performanceClassB true 9 6800
#guard !performanceClassB true 10 5000
-- Art. 2(6), (18): a Citation with 8 seats on demand is air taxi; an A321 charter is not.
#guard ({ mopsc := 8 } : CatFlight).airTaxi
#guard ({ mopsc := 220 } : CatFlight).charter
#guard !({ mopsc := 220 } : CatFlight).airTaxi
#guard !({ mopsc := 19, scheduled := true, onDemand := false } : CatFlight).airTaxi
-- Art. 2(8): crop spraying over a village is high risk.
#guard highRiskCommercialSpecialised true true true false
#guard !highRiskCommercialSpecialised true true false false
-- Art. 2(1aa), (15): two power-driven rotors make a helicopter; a free rotor a gyroplane.
#guard rotorcraftKind 2 true == some .helicopter
#guard rotorcraftKind 1 false == some .gyroplane
#guard rotorcraftKind 3 true == none

/-! ## Art. 3 and Art. 4 -/

#guard empowered Power.all
#guard !empowered [.examine, .copies, .oralExplanation, .enter, .inspect]
#guard designationOk 2 true true
#guard !designationOk 2 true false
#guard !designationOk 0 true true
#guard !mayOversee true
#guard alcoholTestValid .rampInspector false
#guard !alcoholTestValid .otherOfficial false
#guard alcoholTestValid .otherOfficial true
#guard mustRecordInDatabase .otherOfficial && !mustRecordInDatabase .rampInspector
#guard !otherSubstanceTestingOk true false

/-! ## Art. 5 and Art. 6: Annexes and oversight -/

/-- Art. 5(2)(c): a two-engined A330 on ETOPS with RVSM. -/
def a330 : Operation :=
  { aircraft := .aeroplane, purpose := .cat, complex := true, engines := 2,
    specialOps := [.etops, .rvsm] }

/-- Art. 5(3): a business jet flown by a corporate flight department. -/
def corporateJet : Operation :=
  { aircraft := .aeroplane, purpose := .nonCommercial, complex := true, mctomKg := 16000 }

/-- Art. 6(8): a King Air 350 flown privately (complex, turboprop, 5 670 kg). -/
def kingAir : Operation :=
  { aircraft := .aeroplane, purpose := .nonCommercial, complex := true, turboprop := true,
    mctomKg := 5670 }

/-- Art. 5(4): a Cessna 172 private flight. -/
def c172 : Operation :=
  { aircraft := .aeroplane, purpose := .nonCommercial }

/-- Art. 5(6), Art. 2(8): aerial work with a helicopter, power line inspection over a town. -/
def powerLine : Operation :=
  { aircraft := .helicopter, purpose := .commercialSpecialised, highRisk := true }

/-- Art. 6(4a)(a): a cost-shared Cessna 172 flight. -/
def c172Shared : Operation :=
  { aircraft := .aeroplane, purpose := .cat, art6_4a := true }

/-- Art. 5(2)(f): an air ambulance helicopter. -/
def hems : Operation :=
  { aircraft := .helicopter, purpose := .cat, specialOps := [.hems] }

/-- Art. 5(5): training on a complex jet and on a King Air. -/
def trainingJet : Operation :=
  { aircraft := .aeroplane, purpose := .flightTraining, complex := true, mctomKg := 20000 }

#guard annexes a320 == [.iii, .iv] && regime a320 == .aoc
#guard annexes a330 == [.iii, .iv, .v]
-- Art. 5(2)(c): ETOPS is for two-engined aeroplanes only.
#guard !SpecialOp.etops.appliesTo { a330 with engines := 4 }
#guard annexes corporateJet == [.iii, .vi] && regime corporateJet == .declaration
#guard annexes kingAir == [.vii] && regime kingAir == .none
#guard annexes c172 == [.vii] && regime c172 == .none
#guard annexes powerLine == [.iii, .viii] && regime powerLine == .declarationAndAuthorisation
#guard annexes c172Shared == [.vii] && regime c172Shared == .none
#guard annexes hems == [.iii, .iv, .v]
#guard annexes trainingJet == [.vi] && regime trainingJet == .trainingOrganisation
#guard annexes { trainingJet with turboprop := true, mctomKg := 5670 } == [.vii]
#guard annexes { vcaFlight with specialOps := [.vems] } == [.iii, .ix, .v]
#guard annexes { aircraft := .vca, purpose := .flightTraining : Operation } == [.ix]
#guard annexes hotAir == [] && regime hotAir == .none
#guard annexes gyroShared == [.vii]

-- Art. 5(7): a photographer is indispensable on a survey flight, a friend is not.
#guard mayBeCarriedOnSpecialised false true && !mayBeCarriedOnSpecialised false false
-- Art. 6(2): a non-addressee Member State needs notification and a matching assessment.
#guard art6_2DerogationUsable true false false
#guard !art6_2DerogationUsable false true false
-- Art. 6(3): a ferry flight to a paint shop off the AOC stays under national law.
#guard art6_3National false true false
#guard !art6_3National false true true
-- Art. 6(4a): five sharing the costs, a seventh does not fit; a display prize over the cap.
#guard (Art6_4aCase.costShared true 5).ok
#guard !(Art6_4aCase.costShared false 2).ok
#guard !(Art6_4aCase.competitionOrDisplay true 150000 100000).ok
#guard (Art6_4aCase.clubFlight true true true true).ok
-- Art. 6(4), (5), (6).
#guard offshoreNationalAllowed ⟨2018, 6, 30⟩ && !offshoreNationalAllowed ⟨2018, 7, 1⟩
#guard exemptionIsApproval ⟨2016, 5, 1⟩ ⟨2017, 9, 2⟩
#guard !exemptionIsApproval ⟨2016, 5, 1⟩ ⟨2017, 9, 3⟩
#guard !exemptionIsApproval ⟨2017, 3, 22⟩ ⟨2017, 4, 1⟩
#guard pisDerogation true true ⟨2027, 1, 1⟩ && !pisDerogation true true ⟨2028, 5, 26⟩

/-! ## Art. 7 and Art. 9 -/

#guard legacyAocValid ⟨2014, 10, 28⟩ false && !legacyAocValid ⟨2014, 10, 29⟩ false
#guard legacyAocValid ⟨2015, 1, 1⟩ true
#guard (ConversionReport.mk true true true true true).complete
#guard !(ConversionReport.mk true true false true true).complete
-- Art. 9: OSD approved on 1 March 2015 gives 18 December 2017; on 1 June 2017, 1 June 2019.
#guard osdDeadline ⟨2015, 3, 1⟩ == ⟨2017, 12, 18⟩
#guard osdDeadline ⟨2017, 6, 1⟩ == ⟨2019, 6, 1⟩
#guard melChangeBasis true == .oroMlr105 && melChangeBasis false == .stateMmel
#guard mcfCreditUsable (some ⟨2019, 1, 10⟩) true
#guard !mcfCreditUsable (some ⟨2019, 1, 10⟩) false
#guard mcfCredit (some ⟨2019, 9, 24⟩) && !mcfCredit (some ⟨2019, 9, 25⟩) && !mcfCredit none
-- Art. 9b(1): a 12-hour night duty is a review item; a 9-hour day duty with 4 sectors is not.
#guard reviewItem 720 false false 2
#guard !reviewItem 540 true false 4
#guard reviewItem 300 true false 7
#guard ftlReviewByAgencyAlone ⟨2026, 12, 11⟩ && !ftlReviewByAgencyAlone ⟨2028, 10, 15⟩

/-! ## Art. 8: flight time rules by date -/

/-- Art. 8: a scheduled A320 flight. -/
def sched : CatFlight :=
  { scheduled := true, onDemand := false, mopsc := 180 }

/-- Art. 8(2), Art. 2(16): an aeroplane air ambulance (Learjet, 6 seats). -/
def aems : CatFlight :=
  { mopsc := 6, emergencyMedical := true }

/-- Art. 8(2): a single-pilot scheduled island hop (Islander, 9 seats). -/
def islander : CatFlight :=
  { scheduled := true, onDemand := false, mopsc := 9, singlePilot := true }

/-- Art. 8: a date in December 2026, under the version of Art. 8 now in force. -/
def today : Date := ⟨2026, 12, 11⟩

#guard ftlRegime today a320 sched == .ftlA
#guard ftlRegime ftlBApplication a320 sched == .ftlA
#guard ftlRegime today a320 aems == .subpartQ
#guard ftlRegime ftlBApplication a320 aems == .ftlB
-- Art. 8 as replaced: a single-pilot scheduled flight moves from Subpart Q to Subpart FTL (A).
#guard ftlRegime today a320 islander == .subpartQ
#guard ftlRegime ftlBApplication a320 islander == .ftlA
#guard ftlRegime today corporateJet sched == .nationalPPBOrEstablishment
#guard ftlRegime today c172 sched == .notCovered
#guard ftlRegime today powerLine sched == .nationalPPBOrEstablishment
#guard ftlRegime ftlBApplication hems sched == .nationalPPB

/-! ## ORO.FTL.105: definitions -/

-- Duty 22:00 to 06:30 next day: 4 hours in the WOCL, a night duty.
#guard woclEncroachment 1320 1830 == 240
#guard nightDuty 1320 1830
#guard woclEncroachment 360 1080 == 0 && !nightDuty 360 1080
-- Report at 05:30: early start for both types; at 06:30 only for the late type.
#guard earlyStart .early 330 && earlyStart .late 330
#guard !earlyStart .early 390 && earlyStart .late 390
#guard lateFinish .early 1400 && !lateFinish .late 1400
-- Table 1: 7 hours of difference, 3 days later: unknown; after 5 days: acclimatised.
#guard acclimatisation 420 4400 == some .unknown
#guard acclimatisation 420 7300 == some .next
#guard acclimatisation 180 3000 == some .next
#guard acclimatisation 600 1000 == some .departure
#guard acclimatisation 60 9000 == some .departure
#guard acclimatisation 780 3000 == none

/-! ## ORO.FTL.205: maximum daily FDP -/

-- Table 2: report 07:00 with 2 sectors: 13:00; 4 sectors: 12:00; report 18:00 with 4: 10:00.
#guard table2 420 2 == some 780
#guard table2 420 4 == some 720
#guard table2 1080 4 == some 600
#guard table2 320 1 == some 735
#guard table2 1350 10 == some 540
#guard table2 420 11 == none
-- Tables 3 and 4: unknown acclimatisation, 3 sectors: 10:30, under FRM 11:30.
#guard maxDailyFdp .unknown false 420 3 == some 630
#guard maxDailyFdp .unknown true 420 3 == some 690
#guard maxDailyFdp .unknown false 420 9 == none
#guard maxDailyFdp .departure false 845 1 == some 750
-- (c): cabin crew reporting 75 minutes earlier gain only 1 hour.
#guard cabinCrewExtension 75 == 60
-- (d): a third extension in 7 days, or 5 sectors through the WOCL, is not allowed.
#guard extensionAllowed 4 0 1 false
#guard !extensionAllowed 4 0 2 false
#guard !extensionAllowed 5 90 0 false
#guard !extensionAllowed 3 150 0 false
#guard !extensionAllowed 2 0 0 true
#guard extensionRestOk 120 120 && extensionRestOk 0 240 && !extensionRestOk 120 60
-- (f): discretion on a 12-hour FDP: 14 hours, or 15 with an augmented crew.
#guard discretionMax 720 false == 840 && discretionMax 720 true == 900
#guard discretionRestOk 600 && !discretionRestOk 590
#guard reportToAuthority 75 && !reportToAuthority 60
#guard reportDeadline ⟨2026, 12, 11⟩ == ⟨2027, 1, 8⟩

/-! ## ORO.FTL.210, 235 and 240 -/

/-- ORO.FTL.210: a busy summer month for a short-haul pilot. -/
def summer : Cumulative :=
  { duty7 := 55 * 60, duty14 := 100 * 60, duty28 := 185 * 60, flight28 := 95 * 60,
    flightYear := 700 * 60, flight12m := 890 * 60 }

#guard summer.ok
#guard !{ summer with duty7 := 61 * 60 }.ok
#guard !{ summer with flight12m := 1001 * 60 }.ok
-- ORO.FTL.235: after a 13-hour duty, 13 hours of rest; after 8 hours at home base, 12 hours;
-- away from home base, 10 hours.
#guard minRest true false (13 * 60) == 13 * 60
#guard minRest true false (8 * 60) == 720
#guard minRest false false (8 * 60) == 600
#guard minRest true true (8 * 60) == 600
#guard recoveryRestOk (36 * 60) 2 (160 * 60)
#guard !recoveryRestOk (36 * 60) 1 (160 * 60)
#guard !recoveryRestOk (40 * 60) 2 (170 * 60)
#guard mealEmphasis today false 400 && !mealEmphasis ftlBApplication true 290
#guard mealEmphasis ftlBApplication true 330 && !mealEmphasis today true 330

/-! ## Regulation 2026/1979: single-pilot and Subpart FTL (B) -/

/-- ORO.FTL.205(b)(4)(2): conditions of a VFR island shuttle. -/
def shuttle : TenHourConditions :=
  { daytime := true, vfr := true, preselected := true, shortSectors := true }

-- Table 5: report 08:30 with 3 sectors: 11:00; with 6 sectors: 09:45; 23:00 start: 08:00.
#guard singlePilotMaxFdp .departure 510 3 true { shuttle with vfr := false } == some 660
#guard singlePilotMaxFdp .departure 510 6 true { shuttle with vfr := false } == some 585
#guard singlePilotMaxFdp .departure 1380 2 true { shuttle with vfr := false } == some 480
-- (b)(4)(2): the 10-hour alternative beats Table 5 for a 12-sector shuttle at 07:00.
#guard singlePilotMaxFdp .departure 420 12 true shuttle == some 600
#guard singlePilotMaxFdp .departure 420 12 false { shuttle with vfr := false } == none
-- (b)(5): unknown acclimatisation, 8 hours.
#guard singlePilotMaxFdp .unknown 420 2 true shuttle == some 480
#guard singlePilotSectorOk true 230 && !singlePilotSectorOk false 130
#guard singlePilotDiscretionMax 600 == 660
-- Subpart FTL (B).
#guard ftlBBasicOk 780 && !ftlBBasicOk 790
#guard ftlBExtensionOk 60 1 && !ftlBExtensionOk 60 2
#guard aemsMissionMax 660 == 780
#guard ftlBSevenDayCap false false == 3600 && ftlBSevenDayCap true false == 4200
#guard ftlBSevenDayCap true true == 5400
#guard ftlBYearOk (1999 * 60) && !ftlBYearOk (2001 * 60)

/-! ## Annex III: AOC and declaration -/

#guard fdmRequired 78000 && !fdmRequired 27000
#guard DeclarationDuty.all.length == 5

/-! ## Annex IV and VI: fuel -/

/-- CAT.OP.MPA.181(c): an A320 flight with a destination alternate; holding consumption
    2 400 kg/h. -/
def a320Fuel : FuelPlan :=
  { taxi := 200, trip := 5200, contingency := 260, alternate := 1100, finalReserve := 1200 }

#guard a320Fuel.required == 7960
#guard a320Fuel.ok .turbine 2400 true
-- 1 100 kg covers only 27,5 minutes at 2 400 kg/h.
#guard !{ a320Fuel with finalReserve := 1100 }.ok .turbine 2400 true
-- No destination alternate: at least 15 minutes (600 kg) of holding.
#guard { a320Fuel with alternate := 600 }.ok .turbine 2400 false
#guard !{ a320Fuel with alternate := 500 }.ok .turbine 2400 false
-- A piston twin (60 kg/h): 45 minutes, 45 kg.
#guard coversMinutes 60 (catFinalReserveMin .reciprocating) 45
#guard !coversMinutes 60 (catFinalReserveMin .reciprocating) 44
#guard catHeliFinalReserveMin .vfrDayVisual == 20 && catHeliFinalReserveMin .ifr == 30
#guard heliAlternativeEligible 2250 true false && !heliAlternativeEligible 4000 true false
#guard heliAlternativeEligible 4000 false true
#guard heliAlternativeReserveMin true == 20 && heliAlternativeReserveMin false == 30
#guard nccAeroplaneFinalReserveMin .reciprocating false == 45
#guard nccHeliFinalReserveMin false == 20
#guard minimumFuel true true && !minimumFuel false true
#guard fuelEmergency 1100 1200 && !fuelEmergency 1200 1200

end EuLaw.Transport.AirOperationsTests
