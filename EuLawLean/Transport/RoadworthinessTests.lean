import EuLawLean.Transport.Roadworthiness

/-!
# Directive 2014/45/EU: concrete cases

Vehicles, dates and readings are invented illustrations.
-/

namespace EuLaw.Transport.RoadworthinessTests

open EuLaw.Time EuLaw.Transport.Roadworthiness

/-! ## Art. 2: scope -/

/-- Art. 5(1)(a): a private car first registered on 31 January 2020. -/
def privateCar : Vehicle :=
  { category := .mno .M1, designSpeedKmh := 190, firstRegistration := ⟨2020, 1, 31⟩ }

/-- Art. 5(1)(b): the same model used as a taxi. -/
def taxi : Vehicle := { privateCar with taxiOrAmbulance := true }

/-- Art. 5(1)(b): a city bus (M3) first registered on 1 July 2022. -/
def cityBus : Vehicle :=
  { category := .mno .M3, designSpeedKmh := 100, firstRegistration := ⟨2022, 7, 1⟩ }

/-- Art. 2(1): a light camping trailer (O1), outside the scope. -/
def campingTrailer : Vehicle :=
  { category := .mno .O1, designSpeedKmh := 100, firstRegistration := ⟨2021, 5, 1⟩ }

/-- Art. 2(1): a 650 cm3 motorcycle (L3e). -/
def motorcycle : Vehicle :=
  { category := .l .L3e, designSpeedKmh := 200, combustionEngine := true, engineCc := 650,
    firstRegistration := ⟨2019, 4, 1⟩ }

/-- Art. 2(1): a 125 cm3 scooter, not more than 125 cm3. -/
def scooter : Vehicle :=
  { motorcycle with engineCc := 125 }

/-- Art. 2(1): an electric motorcycle, no combustion engine. -/
def eMotorcycle : Vehicle :=
  { motorcycle with combustionEngine := false, engineCc := 0 }

/-- Art. 5(1)(c): a fast tractor (T1b, 60 km/h) used for commercial road haulage. -/
def haulageTractor : Vehicle :=
  { category := .t .T1b, designSpeedKmh := 60, mainlyPublicRoads := true,
    commercialHaulage := true, firstRegistration := ⟨2021, 9, 10⟩ }

/-- Art. 2(1): a 40 km/h tractor, not above 40 km/h. -/
def slowTractor : Vehicle := { haulageTractor with designSpeedKmh := 40 }

#guard inScope privateCar ⟨2024, 1, 1⟩
#guard !inScope campingTrailer ⟨2024, 1, 1⟩
#guard inScope motorcycle ⟨2022, 1, 1⟩
#guard !inScope motorcycle ⟨2021, 12, 31⟩
#guard !inScope scooter ⟨2024, 1, 1⟩
#guard !inScope eMotorcycle ⟨2024, 1, 1⟩
#guard inScope haulageTractor ⟨2024, 1, 1⟩
#guard !inScope slowTractor ⟨2024, 1, 1⟩

-- Art. 2(2): a Member State with alternative measures excludes the motorcycle, not the car.
#guard !subjectToTesting motorcycle ⟨2024, 1, 1⟩ (some .alternativeMeasures)
#guard subjectToTesting privateCar ⟨2024, 1, 1⟩ (some .alternativeMeasures)
#guard !subjectToTesting privateCar ⟨2024, 1, 1⟩ (some .diplomatic)
-- Art. 2(2): the circus exclusion stops above 40 km/h.
#guard subjectToTesting cityBus ⟨2024, 1, 1⟩ (some .circusFunfair)

/-! ## Art. 3: definitions -/

-- Art. 3(7): first registered on 1 June 1994, 30 years old on 1 June 2024, not the day before.
#guard thirtyYearsOld ⟨1994, 6, 1⟩ ⟨2024, 6, 1⟩
#guard !thirtyYearsOld ⟨1994, 6, 1⟩ ⟨2024, 5, 31⟩
#guard historicVehicle ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ true true true
#guard !historicVehicle ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ true false true
-- Art. 3(17) and (18).
#guard smallIsland 4999 false
#guard !smallIsland 5000 false
#guard !smallIsland 300 true
#guard sparselyPopulated 4000 1000
#guard !sparselyPopulated 5000 1000

/-! ## Art. 5: frequency -/

-- Art. 5(1)(a): first test four years after 31 January 2020, then two years after each test.
#guard nextTestDue privateCar none = some ⟨2024, 1, 31⟩
#guard nextTestDue privateCar (some ⟨2024, 1, 15⟩) = some ⟨2026, 1, 15⟩
-- Art. 5(1)(b): the taxi version is tested every year.
#guard nextTestDue taxi none = some ⟨2021, 1, 31⟩
#guard nextTestDue taxi (some ⟨2021, 1, 20⟩) = some ⟨2022, 1, 20⟩
#guard nextTestDue cityBus none = some ⟨2023, 7, 1⟩
-- Leap day: a bus tested on 29 February 2024 is due by 28 February 2025.
#guard nextTestDue cityBus (some ⟨2024, 2, 29⟩) = some ⟨2025, 2, 28⟩
-- Art. 5(1)(c): the haulage tractor, four years then two.
#guard nextTestDue haulageTractor none = some ⟨2025, 9, 10⟩
-- Art. 5(2): the motorcycle interval is national.
#guard regime motorcycle = .national
#guard nextTestDue motorcycle none = none
-- Art. 5(3): a 20-month national period is fine for a car after its first test, 30 months is not.
#guard nationalPeriodValid privateCar true 20
#guard !nationalPeriodValid privateCar true 30
#guard nationalPeriodValid privateCar false 30
-- Art. 5(4): 160 000 km reached, or a change of holder.
#guard earlyTestMayBeRequired { mileageKm := 160000 }
#guard !earlyTestMayBeRequired { mileageKm := 159999 }
#guard earlyTestMayBeRequired { holderChanged := true }

/-! ## Art. 6: areas -/

#guard (requiredAreas cityBus).length == 10
#guard (requiredAreas privateCar).length == 9
#guard (requiredAreas motorcycle).isEmpty

/-! ## Art. 7: assessment -/

/-- Art. 7(1): a worn brake pedal anti-slip (minor). -/
def pedalWorn : Deficiency := ⟨.braking, .minor⟩
/-- Art. 7(1): a brake control not releasing correctly (major). -/
def brakeNotReleasing : Deficiency := ⟨.braking, .major⟩
/-- Art. 7(1): an illegible number plate (major). -/
def plateIllegible : Deficiency := ⟨.identification, .major⟩
/-- Art. 7(1): a missing vehicle identification number (dangerous, illustrative). -/
def vinMissing : Deficiency := ⟨.identification, .dangerous⟩
/-- Art. 7(1): a loose headlamp (minor). -/
def lampLoose : Deficiency := ⟨.lighting, .minor⟩

#guard classify [] false = none
#guard classify [pedalWorn] false = some .minor
#guard classify [pedalWorn, plateIllegible] false = some .major
#guard classify [lampLoose, brakeNotReleasing, vinMissing] false = some .dangerous
-- Art. 7(3), second sentence: two braking deficiencies, combined higher risk shown.
#guard classify [pedalWorn, brakeNotReleasing] true = some .dangerous
#guard classify [pedalWorn, brakeNotReleasing] false = some .major
-- Different areas: no escalation even if a higher risk is alleged.
#guard classify [pedalWorn, lampLoose] true = some .minor

/-! ## Art. 9: follow-up -/

#guard outcome (classify [pedalWorn] false) = .passedWithMinor
#guard !(outcome (classify [pedalWorn] false)).retestRequired
#guard outcome (classify [plateIllegible] false) = .failedMajor
#guard !(outcome (classify [plateIllegible] false)).mayProhibitUse
#guard (outcome (classify [vinMissing] false)).mayProhibitUse
-- Art. 9(2): a test on 31 December 2025 must be repeated by 28 February 2026.
#guard retestLatest ⟨2025, 12, 31⟩ = ⟨2026, 2, 28⟩
#guard retestPeriodValid ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩
#guard !retestPeriodValid ⟨2025, 12, 31⟩ ⟨2026, 3, 1⟩

/-! ## Art. 8: certificate -/

/-- Annex II: a full certificate. -/
def fullCertificate : List Element :=
  [.vin, .plate, .placeAndDate, .odometer, .category, .deficiencies, .result, .nextTest,
    .testingBody]

#guard certificateComplete fullCertificate true true false
#guard !certificateComplete (fullCertificate.erase .odometer) true true false
#guard certificateComplete (fullCertificate.erase .odometer) false true false
#guard certificateComplete (fullCertificate.erase .nextTest) true true true

/-- Art. 8(3): a German certificate of a test on 10 March 2025. -/
def germanCertificate : ForeignCertificate := ⟨⟨2025, 3, 10⟩⟩

/-- Art. 8(3): the recognition test for the private car with the German certificate. -/
def carRecognition (months : Nat) (d : Date) (doubt : Bool) : Recognition :=
  recognitionOnReregistration privateCar germanCertificate months d doubt

-- Re-registration in a State with a two-year interval on 1 February 2027: still valid.
#guard carRecognition 24 ⟨2027, 2, 1⟩ false = .recognised
-- With a one-year interval: no longer valid.
#guard carRecognition 12 ⟨2027, 2, 1⟩ false = .notValid
-- Verification in a case of doubt shows the certificate invalid.
#guard carRecognition 24 ⟨2027, 2, 1⟩ true = .notValid
-- Art. 8(3), last sentence: motorcycles.
#guard recognitionOnReregistration motorcycle germanCertificate 24 ⟨2025, 6, 1⟩ false = .notApplicable
-- Art. 8(4) and Art. 5(4).
#guard recognisedOnOwnershipChange true false
#guard !recognisedOnOwnershipChange true true
-- Art. 8(5).
#guard !electronicCommunicationRequired ⟨2021, 5, 19⟩
#guard electronicCommunicationRequired ⟨2021, 5, 20⟩
#guard retentionPeriodValid 36
#guard !retentionPeriodValid 24
-- Art. 8(6): 142 000 km at the last test, 98 000 km now.
#guard OdometerCheck.flag ⟨some 142000, 98000⟩
#guard !OdometerCheck.flag ⟨some 142000, 161000⟩
#guard manipulationPunishable true true

/-! ## Art. 10: proof -/

#guard (issueProof privateCar ⟨2024, 1, 15⟩ .passedWithMinor).map (·.nextTest) = some ⟨2026, 1, 15⟩
#guard (issueProof privateCar ⟨2024, 1, 15⟩ .failedMajor).isNone
#guard proofRecognisedForCirculation (issueProof cityBus ⟨2024, 6, 3⟩ .passed)

/-! ## Arts. 11, 13, 18, 22 to 25 -/

#guard nextCalibration ⟨2025, 4, 1⟩ .gaseousEmissions = ⟨2026, 4, 1⟩
#guard nextCalibration ⟨2025, 4, 1⟩ .forces = ⟨2027, 4, 1⟩
#guard nonCompliantEquipmentAllowed ⟨2023, 5, 20⟩
#guard !nonCompliantEquipmentAllowed ⟨2023, 5, 21⟩
#guard delegationPeriodEnd 1 = ⟨2024, 5, 19⟩
#guard objectionPeriodEnd ⟨2021, 7, 9⟩ false = ⟨2021, 9, 9⟩
#guard objectionPeriodEnd ⟨2021, 7, 9⟩ true = ⟨2021, 11, 9⟩
#guard !mayAdoptImplementingAct .noOpinion
#guard transpositionDeadline < applicationDate

end EuLaw.Transport.RoadworthinessTests
