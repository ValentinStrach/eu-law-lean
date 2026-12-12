import EuLawLean.Transport.DriverQualification

/-! # Directive 2022/2561: professional road drivers -/

namespace EuLaw.Transport.DriverQualificationTests

open EuLaw.Time EuLaw.Transport.DriverQualification

private def today : Date := ⟨2026, 12, 12⟩
private def allReductions : PassengerOptions := ⟨true, true, true⟩
private def lorry : Journey :=
  { category := .C, unionPublicRoad := true, maxAuthorisedMetresPerHour := 90000 }
private def nonEU : Driver := .thirdCountry (some 17) [5]

-- Art. 1, Art. 2: correct road, vehicle, driver and operational exemption.
#guard qualificationRequired .euNational lorry none == some true
#guard qualificationRequired nonEU { lorry with unionPublicRoad := false } none == some false
#guard qualificationRequired (.thirdCountry none [5]) lorry none == some false
#guard qualificationRequired .euNational { lorry with category := .B } none == some false
#guard qualificationRequired .euNational { lorry with maxAuthorisedMetresPerHour := 45000 } none == some false
#guard qualificationRequired .euNational { lorry with maxAuthorisedMetresPerHour := 45001 } none == some true
#guard belowUsualDrivingShare 1799 6000 && !belowUsualDrivingShare 1800 6000
private def transfer : Journey :=
  { lorry with category := .D1, emptyMaintenanceTransferByPersonnelNearBase := true, principalDriving := false }
#guard qualificationRequired .euNational transfer none == some false
#guard qualificationRequired .euNational { transfer with category := .D1E } none == some true
private def rural : Journey := { lorry with ruralOwnBusinessSupply := true, stateFindsOccasionalAndSafe := true }
#guard qualificationRequired .euNational rural none == some false
#guard qualificationRequired .euNational { rural with offersTransportServices := true } none == some true
private def farm : Journey :=
  { lorry with
    principalDriving := false
    ownGoodsQualifyingPrimaryUndertakingAndVehicle := true
    distanceFromBaseMetres := 40000 }
#guard qualificationRequired .euNational farm (some 40000) == some false
#guard qualificationRequired .euNational farm (some 39999) == some true
#guard qualificationRequired .euNational farm none == none
#guard qualificationRequired .euNational { farm with principalDriving := true } none == some true

-- Art. 4, Art. 8: the older category relieves initial qualification only.
#guard acquiredInitialRight .D1 ⟨2008, 9, 9⟩ .DE
#guard !acquiredInitialRight .D1 ⟨2008, 9, 10⟩ .DE
#guard acquiredInitialRight .CE ⟨2009, 9, 9⟩ .C1
#guard !acquiredInitialRight .C1 ⟨2009, 9, 10⟩ .C1
#guard !acquiredInitialRight .CE ⟨2007, 1, 1⟩ .D
#guard needsCourseBeforeReturn true false true false
#guard !needsCourseBeforeReturn true false true true

-- Art. 5(2)-(5): CPC age for the assignment, same-group transfer and domestic options.
#guard entryIntoForce == ⟨2023, 1, 12⟩
#guard qualifiesForAssignment today 18 .C1 .CE .full none false false {} == some true
#guard qualifiesForAssignment today 18 .C1 .CE .accelerated none false false {} == some false
#guard qualifiesForAssignment today 18 .C .C1 .accelerated none false false {} == some true
#guard qualifiesForAssignment today 21 .D1 .DE .accelerated (some 50000) false false {} == some true
#guard qualifiesForAssignment today 21 .D1 .DE .accelerated (some 50001) false false {} == some false
#guard qualifiesForAssignment today 23 .D1 .DE .accelerated none false false {} == some true
#guard qualifiesForAssignment today 18 .DE .D1 .full none false true allReductions == some true
#guard qualifiesForAssignment today 18 .D1 .D .full (some 50000) false true allReductions == some true
#guard qualifiesForAssignment today 18 .D1 .D .full none true true allReductions == some true
#guard qualifiesForAssignment today 18 .D1 .D .full none true false allReductions == some false
#guard qualifiesForAssignment today 20 .D1 .D .full none false true allReductions == some true
#guard qualifiesForAssignment today 18 .D1 .D .full none false true allReductions == some false
#guard qualifiesForAssignment today 30 .CE .D .full none false false {} == some false
#guard periodicTransfers .CE .D
#guard qualifiesForAssignment ⟨2028, 11, 25⟩ 17 .C .C .full none false true {} == some false
#guard qualifiesForAssignment ⟨2028, 11, 26⟩ 17 .C .C .full none false true {} == none
#guard qualifiesForAssignment ⟨2029, 11, 25⟩ 17 .CE .CE .full none false true {} == some false
#guard qualifiesForAssignment ⟨2029, 11, 25⟩ 18 .C .C .full none false true {} == some true
#guard qualifiesForAssignment ⟨2029, 11, 26⟩ 17 .C .C .full none false true {} == none
#guard vocationalDriving true true true 6 ⟨2023, 3, 1⟩ ⟨2026, 2, 28⟩
#guard !vocationalDriving true true true 6 ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩
#guard !vocationalDriving true true true 5 ⟨2023, 3, 1⟩ ⟨2023, 3, 1⟩

-- Art. 3, Art. 6, Annex I: an approved accelerated course includes ten individual hours.
-- Four of them can be on a top-class simulator. An extra simulated minute cannot compensate
-- a missing minute on the road. The change-of-sector accelerated course needs 2.5 hours.
private def accelerated : InitialAssessment :=
  { route := .acceleratedCourse, changingSector := false, approvedCentre := true,
    requiredSubjectsAssessed := true, passedSupervisedTests := true, totalCourseMinutes := 8400,
    individualRoadOrAcceptedMinutes := 360, optionalSpecialMinutes := 240 }
#guard accelerated.award true true == some .accelerated
#guard accelerated.award true false == none
#guard ({ accelerated with individualRoadOrAcceptedMinutes := 359, optionalSpecialMinutes := 241 }).award true true == none
#guard courseHoursSufficient .accelerated true 2100 150 0
#guard !courseHoursSufficient .accelerated true 2100 149 0
#guard courseHoursSufficient .full false 16800 720 480
#guard !courseHoursSufficient .full false 16800 719 481
#guard testsOnlyDurations 240 60 30 35
#guard !testsOnlyDurations 239 90 30 0
#guard !testsOnlyDurations 240 59 30 35
#guard !testsOnlyDurations 240 90 29 60

-- Arts. 7-8, Annex I section 4: 21 hours of ordinary training and one completed course
-- under Directive 2008/68/EC. The State credits that single course with 14 hours.
private def day (i : Nat) : TrainingPeriod :=
  { id := i, first := ⟨2026, 3, i⟩, last := ⟨2026, 3, i⟩, minutes := 420, roadSafetySubject := i == 1 }
private def block1 := { day 1 with electronicMinutes := 420 }
private def block2 := { day 2 with electronicMinutes := 300 }
private def dg (i : Nat) := { day i with kind := .dangerousGoods }
private def adrCourse := { dg 4 with last := ⟨2026, 3, 6⟩, minutes := 840 }
private def credited (course : TrainingPeriod) := [block1, block2, day 3, course]
#guard periodicCourse (credited adrCourse) true true
#guard !periodicCourse (credited adrCourse) true false
#guard !periodicCourse (credited { adrCourse with completed := false }) true true
#guard !periodicCourse (credited { adrCourse with approvedDeliveryOrCredit := false }) true true
#guard !periodicCourse (credited { adrCourse with minutes := 841 }) true true
#guard !periodicCourse (credited { adrCourse with minutes := 420 }) true true
#guard !periodicCourse (credited { adrCourse with kind := .otherUnion }) true true
#guard !periodicCourse (credited { adrCourse with electronicMinutes := 1 }) true true
#guard !periodicCourse (credited adrCourse ++ [{ day 7 with kind := .otherUnion }]) true true
#guard !periodicCourse (credited adrCourse ++ [dg 7]) true true
#guard !periodicCourse [block1, block2, day 3, dg 4, dg 5] true true
#guard !periodicCourse [block1, block2, day 3, dg 4, dg 4] true true
#guard !periodicCourse [block1, block2, day 3, { day 3 with kind := .dangerousGoods, minutes := 840 }] true true
#guard periodicCourse [block1, block2, day 3, day 4, dg 5] true false
#guard periodicCourse [block1, block2, day 3, day 4, { day 5 with kind := .otherUnion }] true false
#guard !periodicCourse [day 1, day 2, day 3, day 4, day 4] true false
#guard !periodicCourse [day 2, day 3, day 4, day 5, day 6] true false
#guard ({ day 3 with last := ⟨2026, 3, 4⟩ }).admissible
#guard !({ day 3 with last := ⟨2026, 3, 5⟩ }).admissible

-- Art. 8: only the first interval can be extended to seven years.
private def issued : Date := ⟨2024, 2, 29⟩
#guard firstPeriodicBy issued (some ⟨2028, 11, 31⟩) == none
#guard firstPeriodicBy issued (some ⟨2029, 2, 29⟩) == none
#guard firstPeriodicBy issued (some ⟨2028, 2, 29⟩) == some ⟨2028, 2, 29⟩
#guard firstPeriodicBy ⟨2025, 2, 29⟩ none == none
#guard firstPeriodicBy issued none == some ⟨2029, 2, 28⟩
#guard firstPeriodicBy issued (some ⟨2027, 2, 27⟩) == none
#guard firstPeriodicBy issued (some ⟨2027, 2, 28⟩) == some ⟨2027, 2, 28⟩
#guard firstPeriodicBy issued (some ⟨2031, 2, 28⟩) == some ⟨2031, 2, 28⟩
#guard firstPeriodicBy issued (some ⟨2031, 3, 1⟩) == none
#guard subsequentCourseTimely issued ⟨2029, 2, 28⟩ ⟨2029, 2, 28⟩
#guard !subsequentCourseTimely issued ⟨2029, 2, 28⟩ ⟨2029, 2, 27⟩
#guard !subsequentCourseTimely issued ⟨2029, 3, 1⟩ ⟨2031, 2, 28⟩

-- Arts. 9-10: third-country driver works in State 8, employer in 17, work permit from 5.
#guard initialTrainingPlace nonEU (some 8) 5 && initialTrainingPlace nonEU (some 8) 17
#guard !initialTrainingPlace nonEU (some 8) 8 && periodicTrainingPlace nonEU (some 8) [8] 8
#guard !initialTrainingPlace .euNational (some 8) 17
#guard code95Route true false false true == .issueCard
#guard code95Route true false false false == .checkLicenceFirst
#guard code95Route true true false true == .markLicence
#guard code95Route false false false true == .requirementsOutstanding
#guard attestationProves nonEU .C ⟨2020, 5, 22⟩ ⟨2024, 5, 22⟩ ⟨2024, 5, 22⟩ false true
#guard !attestationProves nonEU .C ⟨2020, 5, 23⟩ ⟨2024, 5, 23⟩ ⟨2024, 5, 22⟩ false true
#guard !attestationProves nonEU .D ⟨2020, 5, 23⟩ ⟨2024, 5, 23⟩ ⟨2024, 5, 22⟩ true true

end EuLaw.Transport.DriverQualificationTests
