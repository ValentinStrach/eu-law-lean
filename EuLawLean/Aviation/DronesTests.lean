import EuLawLean.Aviation.Drones

/-!
# Implementing Regulation (EU) 2019/947: concrete cases

Drones, pilots and figures are hypothetical but realistic. Masses in grams, distances in metres,
speeds in decimetres per second.
-/

namespace EuLaw.Aviation.Drones.Tests

open EuLaw.Time
open EuLaw.Aviation.Drones

-- Art. 23: entry into force, application and later dates.
#guard inForce == ⟨2019, 7, 1⟩
#guard !applies ⟨2020, 12, 30⟩
#guard applies ⟨2020, 12, 31⟩
#guard nationalDocumentValid ⟨2021, 12, 31⟩
#guard !nationalDocumentValid ⟨2022, 1, 1⟩
#guard clubsUnderNationalRules ⟨2022, 12, 31⟩
#guard !clubsUnderNationalRules ⟨2023, 1, 1⟩
#guard !greenLightRequired true ⟨2022, 6, 30⟩
#guard greenLightRequired true ⟨2022, 7, 1⟩
#guard !greenLightRequired false ⟨2026, 12, 11⟩
#guard !specificRemoteIdRequired ⟨2023, 12, 31⟩
#guard specificRemoteIdRequired ⟨2024, 1, 1⟩
#guard zonePublicationRequired ⟨2022, 1, 1⟩

-- Pilots: a hobbyist without exams, one with the online exam (A1/A3), one with the A2
-- certificate.
def hobbyist : Pilot := { ageYears := 35 }
def onlinePilot : Pilot := { ageYears := 22, onlineCompetency := some ⟨2024, 5, 2⟩ }
def a2PilotX : Pilot :=
  { ageYears := 41, onlineCompetency := some ⟨2024, 5, 2⟩, a2Certificate := some ⟨2024, 6, 1⟩ }
def today : Date := ⟨2026, 12, 11⟩

-- UAS.OPEN.070: five years from issue, the anniversary included.
#guard validFiveYears (some ⟨2021, 3, 10⟩) ⟨2026, 3, 10⟩
#guard !validFiveYears (some ⟨2021, 3, 10⟩) ⟨2026, 3, 11⟩
#guard !validFiveYears none today
#guard revalidationAccepted ⟨2022, 1, 15⟩ today .refresher
#guard !revalidationAccepted ⟨2021, 1, 15⟩ today .refresher
#guard revalidationAccepted ⟨2021, 1, 15⟩ today .demonstration

-- UAS.OPEN.020(4)(b) and 030(2)(c): 30 of 40 passes, 29 fails; 23 of 30 passes, 22 fails.
#guard onlineExamPassed 30 40
#guard !onlineExamPassed 29 40
#guard !onlineExamPassed 30 39
#guard a2ExamPassed 23 30
#guard !a2ExamPassed 22 30
#guard !a2ExamPassed 20 25

-- UAS.OPEN.030(2): the steps in order; self-practical before the online exam is out of order.
def a2Steps : A2Path :=
  { onlineExam := ⟨2024, 5, 2⟩, selfPractical := ⟨2024, 5, 20⟩,
    additionalExam := ⟨2024, 6, 1⟩, correct := 25, questions := 30 }
def a2StepsOutOfOrder : A2Path := { a2Steps with selfPractical := ⟨2024, 4, 20⟩ }
#guard a2Steps.obtainable
#guard !a2StepsOutOfOrder.obtainable

-- Aircraft: a 249 g C0 with a camera, a 249 g C0 toy, a 900 g C1, a 4 kg C2 with low-speed
-- mode, a 9 kg C3, a privately built 200 g racer at 25 m/s, legacy drones.
def miniC0 : Aircraft :=
  { provenance := .classMarked .c0, mtomGrams := 249, personalDataSensor := true }
def toyC0 : Aircraft :=
  { provenance := .classMarked .c0, mtomGrams := 80, personalDataSensor := true, toy := true }
def c1Drone : Aircraft :=
  { provenance := .classMarked .c1, mtomGrams := 895, kineticEnergyJ := 75,
    personalDataSensor := true, remoteId := true, geoAwareness := true }
def c2Drone : Aircraft :=
  { provenance := .classMarked .c2, mtomGrams := 3950, remoteId := true, geoAwareness := true,
    lowSpeedMode := true, personalDataSensor := true }
def c3Drone : Aircraft :=
  { provenance := .classMarked .c3, mtomGrams := 9000, remoteId := true, geoAwareness := true }
def racer : Aircraft := { provenance := .privatelyBuilt, mtomGrams := 200, maxSpeedDmps := 250 }
def legacy2023 : Aircraft := { provenance := .legacy ⟨2023, 6, 1⟩, mtomGrams := 240 }
def legacy2024 : Aircraft := { provenance := .legacy ⟨2024, 3, 1⟩, mtomGrams := 240 }
def legacyHeavy : Aircraft := { provenance := .legacy ⟨2019, 5, 1⟩, mtomGrams := 1500 }

-- UAS.OPEN.020: a park flight with the C0 at 100 m: A1 without any exam.
def parkC0 : Operation := { aircraft := miniC0, heightM := 100 }
#guard isOpen parkC0 hobbyist today
#guard subcategories parkC0 hobbyist today == [.A1]
#guard category parkC0 hobbyist today false false == .openCat

-- UAS.OPEN.020(4)(b): the C1 needs the online competency.
def parkC1 : Operation := { aircraft := c1Drone, heightM := 80 }
#guard !isOpen parkC1 hobbyist today
#guard category parkC1 hobbyist today false false == .specific
#guard isOpen parkC1 onlinePilot today
-- UAS.OPEN.020(1): with a C1 the pilot must expect no uninvolved person to be overflown.
#guard !isOpen { parkC1 with expectsNoUninvolvedOverflown := false } onlinePilot today
-- UAS.OPEN.020(3): follow-me at 40 m is fine, at 70 m it is not.
def followC1 : Operation := { parkC1 with vlos := false, followMe := true }
#guard isOpen { followC1 with followMeDistanceM := 40 } onlinePilot today
#guard !isOpen { followC1 with followMeDistanceM := 70 } onlinePilot today
-- Art. 4(1)(d): out of VLOS without follow-me or observer.
#guard !isOpen { parkC1 with vlos := false } onlinePilot today
-- UAS.OPEN.070: the online competency expired.
#guard !isOpen parkC1 { onlinePilot with onlineCompetency := some ⟨2021, 5, 2⟩ } today

-- UAS.OPEN.020(5)(a): a privately built racer at 25 m/s is too fast for A1.
#guard !isOpen { aircraft := racer, heightM := 50 } hobbyist today
#guard isOpen { aircraft := { racer with maxSpeedDmps := 180 }, heightM := 50 } hobbyist today

-- Art. 4(1)(e), UAS.OPEN.010: 130 m is too high; next to a 150 m mast at 30 m on request,
-- 165 m is allowed.
def mast : Obstacle := { heightM := 150, horizontalDistanceM := 30, requested := true }
#guard heightLimitM (some mast) == 165
#guard heightLimitM (some { mast with requested := false }) == 120
#guard heightLimitM (some { mast with horizontalDistanceM := 60 }) == 120
#guard !isOpen { parkC0 with heightM := 130 } hobbyist today
#guard isOpen { parkC0 with heightM := 160, obstacle := some mast } hobbyist today
-- UAS.OPEN.010(4): a 8 kg sailplane 300 m above the valley floor but 100 m above the pilot.
def glider : Aircraft :=
  { provenance := .privatelyBuilt, mtomGrams := 8000, sailplane := true }
def ridge : Operation :=
  { aircraft := glider, heightM := 300, heightAbovePilotM := 100,
    noUninvolvedEndangered := true, distanceAreasM := 500 }
#guard isOpen ridge onlinePilot today
#guard subcategories ridge onlinePilot today == [.A3]
#guard !isOpen { ridge with heightAbovePilotM := 130 } onlinePilot today

-- Art. 4(1)(f): dropping material leads to the specific category.
#guard category { parkC0 with dropsMaterial := true } hobbyist today false false == .specific

-- UAS.OPEN.030(1): the C2 at 20 m with low-speed mode after evaluation is A2; at 4 m it is
-- not; a C2 far from built-up areas also qualifies for A3.
def cityC2 : Operation :=
  { aircraft := c2Drone, heightM := 60, distanceUninvolvedM := 20, lowSpeedEvaluation := true }
#guard isOpen cityC2 a2PilotX today
#guard subcategories cityC2 a2PilotX today == [.A2]
#guard !isOpen { cityC2 with lowSpeedEvaluation := false } a2PilotX today
#guard !isOpen { cityC2 with distanceUninvolvedM := 4 } a2PilotX today
#guard !isOpen cityC2 onlinePilot today
def fieldC2 : Operation :=
  { cityC2 with distanceUninvolvedM := 200, noUninvolvedEndangered := true, distanceAreasM := 300 }
#guard subcategories fieldC2 a2PilotX today == [.A2, .A3]
#guard subcategories fieldC2 onlinePilot today == [.A3]

-- UAS.OPEN.040: the C3 at 160 m from a village is A3, at 140 m it is not.
def farmC3 : Operation :=
  { aircraft := c3Drone, heightM := 100, noUninvolvedEndangered := true, distanceAreasM := 160 }
#guard isOpen farmC3 onlinePilot today
#guard !isOpen { farmC3 with distanceAreasM := 140 } onlinePilot today
-- UAS.OPEN.040(4): a C1 in A3 conditions but with an uninvolved person overflown: no A3 for C1.
#guard !a3Aircraft c1Drone

-- Art. 20: a 240 g legacy drone placed on the market in 2023 flies in A1; one placed in 2024
-- does not.
#guard isOpen { aircraft := legacy2023, heightM := 50 } hobbyist today
#guard !isOpen { aircraft := legacy2024, heightM := 50 } hobbyist today
-- Art. 20(b): a 1.5 kg legacy drone only in A3.
def legacyFarm : Operation :=
  { aircraft := legacyHeavy, heightM := 90, noUninvolvedEndangered := true, distanceAreasM := 200 }
#guard isOpen legacyFarm onlinePilot today
#guard !isOpen { legacyFarm with distanceAreasM := 50 } onlinePilot today

-- Art. 22: in 2023, the same 1.5 kg drone at 60 m from people with national competency.
def nearPeople : Operation := { aircraft := legacyHeavy, heightM := 80, distanceUninvolvedM := 60 }
def nationalPilot : Pilot := { ageYears := 30, transitionalCompetency := true }
#guard isOpen nearPeople nationalPilot ⟨2023, 6, 1⟩
#guard isOpen nearPeople nationalPilot ⟨2023, 12, 31⟩
#guard !isOpen nearPeople nationalPilot ⟨2024, 1, 1⟩
#guard !isOpen { nearPeople with distanceUninvolvedM := 40 } nationalPilot ⟨2023, 6, 1⟩

-- Art. 4(1)(b): 25 kg is too heavy for the open category.
def sprayer : Aircraft := { provenance := .privatelyBuilt, mtomGrams := 25000 }
def sprayField : Operation :=
  { aircraft := sprayer, heightM := 10, noUninvolvedEndangered := true, distanceAreasM := 500 }
#guard category sprayField onlinePilot today false false == .specific

-- Art. 6: a certified UAS over a concert crowd is certified; uncertified it is specific;
-- Art. 6(2) on the authority's assessment.
def concert : Operation := { aircraft := c3Drone, heightM := 50, overAssembly := true }
#guard category concert onlinePilot today true false == .certified
#guard category concert onlinePilot today false false == .specific
#guard category concert onlinePilot today false true == .certified
def airTaxi : Operation := { concert with overAssembly := false, transportsPeople := true }
#guard category airTaxi onlinePilot today true false == .certified

-- Art. 9: minimum age.
#guard minimumAge .openCat 0 == 16
#guard minimumAge .openCat 4 == 12
#guard minimumAge .openCat 6 == 12
#guard minimumAge .specific 4 == 14
def teen : Pilot := { ageYears := 13 }
def lowered : AgeRules := { reduction := 4, inLoweringState := true }
#guard ageOk .openCat (some .A1) miniC0 teen lowered
#guard !ageOk .openCat (some .A1) miniC0 teen { lowered with inLoweringState := false }
#guard !ageOk .specific none c3Drone teen lowered
-- Art. 9(2)(a): an 8-year-old with a C0 toy in A1; Art. 9(2)(c): under direct supervision.
#guard ageOk .openCat (some .A1) toyC0 { ageYears := 8 } {}
#guard !ageOk .openCat (some .A1) miniC0 { ageYears := 8 } {}
#guard ageOk .openCat (some .A3) c3Drone { ageYears := 10, directSupervision := true } {}
-- Art. 9(5): a model club setting 12 years.
#guard ageOk .specific none sprayer { ageYears := 12 } { clubAge := some 12 }
#guard ageOk .certified none sprayer { ageYears := 12 } {}

-- Art. 14(5): registration.
#guard mustRegister .openCat miniC0
#guard !mustRegister .openCat toyC0
#guard !mustRegister .openCat { miniC0 with personalDataSensor := false }
#guard mustRegister .openCat { miniC0 with personalDataSensor := false, kineticEnergyJ := 90 }
#guard mustRegister .openCat { racer with mtomGrams := 250 }
#guard mustRegister .specific toyC0
#guard mustDisplayNumber .openCat c1Drone
#guard registrationState true "FR" "LU" == "FR"
#guard registrationState false "FR" "LU" == "LU"
#guard registrationsLawful ["BE"]
#guard !registrationsLawful ["BE", "NL"]
-- Regulation 2018/1139, Annex IX point 4.2(a): same answer on the energy limb.
#guard EuLaw.Transport.EASA.operatorRegistrationRequired { kineticEnergyJ := 90 }
#guard !EuLaw.Transport.EASA.operatorRegistrationRequired { kineticEnergyJ := 80 }

-- Art. 5: routes in the specific category.
#guard specificRoute { standardScenario := some .sts01 } ⟨2023, 12, 31⟩ == .authorisation
#guard specificRoute { standardScenario := some .sts01 } ⟨2024, 1, 1⟩ == .declaration
def national2023 : SpecificInputs := { nationalDeclaration := some ⟨2023, 10, 1⟩ }
#guard specificRoute national2023 ⟨2025, 6, 1⟩ == .nationalDeclaration
#guard specificRoute { nationalDeclaration := some ⟨2023, 10, 1⟩ } ⟨2026, 1, 1⟩ == .authorisation
#guard specificRoute { nationalDeclaration := some ⟨2024, 2, 1⟩ } ⟨2025, 6, 1⟩ == .authorisation
#guard specificRoute { lucWithPrivilege := true, standardScenario := some .sts02 } today == .luc
#guard specificRoute { modelClubAuthorised := true } today == .modelClub

-- UAS.SPEC.020(1): a 2.5 m VLOS aircraft over a controlled ground area at 100 m is declarable;
-- at 120 m it is not ("below"); 2.5 m BVLOS over a sparsely populated area is not.
#guard spec020Envelope 250 true true false false 100 true
#guard !spec020Envelope 250 true true false false 120 true
#guard !spec020Envelope 250 false false false true 100 true
#guard spec020Envelope 90 false false false true 100 true

-- Art. 12(5), UAS.SPEC.020(3), (4), UAS.SPEC.085: completeness, confirmation, two years.
def decl : Declaration := ⟨true, true, true, true⟩
#guard mayStartUnderDeclaration decl true
#guard !mayStartUnderDeclaration decl false
#guard !mayStartUnderDeclaration { decl with insurance := false } true
#guard declarationValid ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ false false false
#guard !declarationValid ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ false false false
#guard !declarationValid ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ false false true

-- Art. 12(2): grant; Art. 12(2)(b): a certified-type UAS with a restricted certificate and
-- noise certificate, or with flight conditions.
def evalOk : Evaluation :=
  { objectivesAccountForRisks := true, mitigationsRobust := true, complianceStatement := true }
#guard grantAuthorisation evalOk
#guard !grantAuthorisation { evalOk with mitigationsRobust := false }
#guard !grantAuthorisation { evalOk with controlledAirspace := true }
#guard grantAuthorisation { evalOk with controlledAirspace := true, coordination := true }
#guard !grantAuthorisation { evalOk with certifiedType := true }
#guard grantAuthorisation { evalOk with certifiedType := true, airworthiness := true }
def evalNoNoise : Evaluation :=
  { evalOk with certifiedType := true, airworthiness := true, noiseSubject := true }
#guard !grantAuthorisation evalNoNoise
#guard grantAuthorisation { evalOk with certifiedType := true, flightConditions := true }
#guard !authorisationTransferable
#guard !lucTransferable false
#guard lucValid true false false
#guard !lucValid true false true

-- Art. 13: operations in another Member State.
#guard crossBorderDuty .authorisation == .applyAndAwaitConfirmation
#guard !mayStartAbroad .authorisation false
#guard mayStartAbroad .authorisation true
#guard mayStartAbroad .declaration false
#guard mayStartAbroad .luc false
#guard !mayStartAbroad .modelClub true

-- Appendix 1, STS-01 ground risk buffer table.
#guard sts01Buffer 30 9000 == some 10
#guard sts01Buffer 30 12000 == some 20
#guard sts01Buffer 45 9000 == some 15
#guard sts01Buffer 90 12000 == some 45
#guard sts01Buffer 120 10000 == some 25
#guard sts01Buffer 120 10001 == some 60
#guard sts01Buffer 121 9000 == none

-- STS-01: a C5 inspecting a facade at 60 m, contingency 10 m, buffer 15 m, 4 m/s.
def c5Drone : Aircraft :=
  { provenance := .classMarked .c5, mtomGrams := 6000, remoteId := true }
def facade : StsOperation :=
  { aircraft := c5Drone, heightM := 60, opVolumeHeightM := 90, contingencyM := 10, bufferM := 15,
    groundSpeedDmps := 40 }
def stsCert : Option Date := some ⟨2024, 9, 1⟩
#guard sts01 facade stsCert true today
#guard !sts01 { facade with bufferM := 14 } stsCert true today
#guard !sts01 { facade with groundSpeedDmps := 50 } stsCert true today
#guard !sts01 { facade with opVolumeHeightM := 151 } stsCert true today
#guard !sts01 facade stsCert false today
#guard !sts01 { facade with aircraft := c3Drone } stsCert true today
-- Tethered: tether 40 m needs a 45 m radius.
def tethered0 : StsOperation := { facade with tethered := true, tetherLengthM := 40 }
def tetheredOp : StsOperation := { tethered0 with controlledRadiusM := 45, groundSpeedDmps := 80 }
#guard sts01 tetheredOp stsCert true today
#guard !sts01 { tetheredOp with controlledRadiusM := 44 } stsCert true today

-- STS-02: a C6 surveying a pipeline BVLOS, 900 m without observers, 1.8 km with one.
def c6Drone : Aircraft :=
  { provenance := .classMarked .c6, mtomGrams := 15000, remoteId := true }
def pipeline : StsOperation :=
  { aircraft := c6Drone, heightM := 110, opVolumeHeightM := 140, vlos := false,
    sparselyPopulated := true, contingencyM := 20, bufferM := 200, terminationDistanceM := 150,
    visibilityM := 8000, distanceFromPilotM := 900, preprogrammed := true, containment := true }
#guard sts02 pipeline stsCert true today
#guard !sts02 { pipeline with distanceFromPilotM := 1800 } stsCert true today
def pipelineFar : StsOperation :=
  { pipeline with distanceFromPilotM := 1800, airspaceObservers := 1 }
def pipelineObserver : StsOperation :=
  { pipelineFar with distanceFromObserverM := 900, observerPilotDistanceM := 1000 }
def pipelineObserverOk : StsOperation := { pipelineObserver with observerArrangements := true }
#guard sts02 pipelineObserverOk stsCert true today
#guard !sts02 pipelineObserver stsCert true today
#guard !sts02 { pipeline with visibilityM := 5000 } stsCert true today
#guard !sts02 { pipeline with terminationDistanceM := 250 } stsCert true today

-- Art. 15: geographical zones.
def airportZone : Zone := { allowedClasses := some [.c0], needsRemoteId := true }
#guard !zonePermits airportZone miniC0 false
#guard zonePermits airportZone { miniC0 with remoteId := true } false
#guard !zonePermits airportZone c1Drone false
#guard !zonePermits { needsFlightAuthorisation := true } c1Drone false
#guard zonePermits {} racer false

-- Art. 10: airworthiness rules for class drones, not for privately built or legacy ones.
#guard art10Applies c2Drone false
#guard !art10Applies racer false
#guard !art10Applies legacy2023 false
#guard !art10Applies c2Drone true

end EuLaw.Aviation.Drones.Tests
