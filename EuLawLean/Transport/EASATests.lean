import EuLawLean.Transport.EASA

/-!
# Regulation (EU) 2018/1139: concrete cases

Aircraft figures are realistic approximations; operators, decisions, dates of national acts and
incomes are invented illustrations.
-/

namespace EuLaw.Transport.EASATests

open EuLaw.Time EuLaw.Transport.EASA

/-! ## Arts. 139 to 141: dates -/

-- Art. 141: 22 August 2018 plus twenty days.
#guard decide (EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce)
-- Art. 140(3): two years after 11 September 2018.
#guard decide (agencyOpinionDeadline = (⟨2020, 9, 11⟩ : Date))
-- Art. 139(2): 552/2004 survives up to 12 September 2023, not later.
#guard reg552Survives none ⟨2023, 9, 12⟩
#guard !reg552Survives none ⟨2023, 9, 13⟩
#guard !reg552Survives none ⟨2018, 9, 10⟩
-- Art. 139(2): delegated acts applying earlier end it earlier (hypothetical date).
#guard !reg552Survives (some ⟨2023, 1, 1⟩) ⟨2023, 2, 1⟩
-- Art. 139(3): 3922/91 stays until the flight time rules apply.
#guard !reg3922Repealed none ⟨2026, 12, 11⟩
#guard reg3922Repealed (some ⟨2026, 1, 1⟩) ⟨2026, 12, 11⟩
-- Art. 140(5): before the Art. 57 and 58 acts enter into force (illustrative date).
#guard uasLaw ⟨2019, 7, 1⟩ ⟨2019, 6, 1⟩ == .reg216_2008
#guard uasLaw ⟨2019, 7, 1⟩ ⟨2019, 7, 1⟩ == .reg2018_1139

/-! ## Annex I: aircraft -/

/-- A four-seat touring aeroplane of about 1 111 kg MTOM. -/
def tourer : Aircraft :=
  { category := .aeroplane, seats := 4, mtomGrams := some 1111000, stallSpeedKnots := some 48 }

/-- A two-seat microlight, 472.5 kg with a recovery parachute, stall speed 35 knots. -/
def microlight : Aircraft :=
  { category := .aeroplane, seats := 2, mtomGrams := some 472500, stallSpeedKnots := some 35,
    recoveryParachute := true }

/-- The same microlight with a stall speed of 40 knots. -/
def fastMicrolight : Aircraft := { microlight with stallSpeedKnots := some 40 }

/-- A two-seat amphibian microlight of 520 kg with a recovery parachute (450 + 45 + 25). -/
def amphibian : Aircraft :=
  { category := .aeroplane, seats := 2, mtomGrams := some 520000, stallSpeedKnots := some 34,
    onWater := true, recoveryParachute := true }

/-- The amphibian, with a land configuration of 480 kg (above 450 + 25). -/
def amphibianHeavyOnLand : Aircraft := { amphibian with landConfigMtomGrams := some 480000 }

/-- A single-seat sailplane of 250 kg. -/
def sailplane250 : Aircraft := { category := .sailplane, mtomGrams := some 250000 }

/-- A single-seat sailplane of 251 kg. -/
def sailplane251 : Aircraft := { category := .sailplane, mtomGrams := some 251000 }

/-- A Second World War fighter: design 1936, production stopped 1948. -/
def warbird : Aircraft :=
  { category := .aeroplane, mtomGrams := some 3400000, stallSpeedKnots := some 80, designYear := 1936,
    productionStoppedYear := some 1948 }

/-- A type designed in 1954 but produced until 1980. -/
def longLived : Aircraft := { warbird with designYear := 1954, productionStoppedYear := some 1980 }

/-- A scale replica of the fighter with similar structural design. -/
def replica : Aircraft :=
  { category := .aeroplane, seats := 2, mtomGrams := some 1200000, stallSpeedKnots := some 55,
    replicaOfAorD := true, structuralDesignSimilar := true }

/-- An amateur-built kit aeroplane, 60 % built by its owner. -/
def kitPlane : Aircraft :=
  { category := .aeroplane, seats := 2, mtomGrams := some 750000, stallSpeedKnots := some 50,
    amateurSharePercent := 60, amateurOwnNonCommercial := true }

/-- A two-seat gyroplane of 560 kg. -/
def gyro : Aircraft := { category := .gyroplane, seats := 2, mtomGrams := some 560000 }

/-- A two-person hot air balloon of 1 100 m3. -/
def smallBalloon : Aircraft :=
  { category := .balloon, seats := 2, gas := .hotAir, designVolumeM3 := some 1100 }

/-- A passenger hot air balloon of 6 000 m3. -/
def bigBalloon : Aircraft :=
  { category := .balloon, seats := 12, gas := .hotAir, designVolumeM3 := some 6000 }

/-- A tethered helium balloon, 35 m3, 30 m tether, no propulsion. -/
def tetheredBalloon : Aircraft :=
  { category := .balloon, seats := 0, tethered := true, propulsion := false, tetherLengthM := 30,
    lighterThanAir := true, designVolumeM3 := some 35, mtomGrams := some 30000 }

/-- A tethered camera drone of 900 g. -/
def tetheredDrone : Aircraft :=
  { category := .other, unmanned := true, tethered := true, mtomGrams := some 900 }

/-- A free-flying camera drone of 900 g (not tethered). -/
def freeDrone : Aircraft := { tetheredDrone with tethered := false }

/-- A foot-launched powered paraglider of 25 kg empty. -/
def paramotor : Aircraft := { category := .other, emptyMassGrams := some 25000, mtomGrams := some 140000 }

#guard !annexI tourer
#guard annexIPoints microlight == [.p1e]
#guard !annexI fastMicrolight
#guard !annexI lsa600
#guard annexIPoints amphibian == [.p1e]
#guard !annexI amphibianHeavyOnLand
#guard annexI sailplane250
#guard !annexI sailplane251
#guard annexIPoints warbird == [.p1a]
#guard !annexI longLived
#guard annexIPoints replica == [.p1g]
#guard annexIPoints kitPlane == [.p1c]
#guard annexIPoints gyro == [.p1f]
#guard annexIPoints smallBalloon == [.p1h]
#guard !annexI bigBalloon
#guard annexIPoints tetheredBalloon == [.p1h, .p2a]
#guard annexIPoints tetheredDrone == [.p2b]
#guard !annexI freeDrone
#guard annexIPoints paramotor == [.p1i]
-- A missing figure never satisfies a limit.
#guard !point1e { microlight with mtomGrams := none }
#guard !annexI { microlight with mtomGrams := none }
#guard !point1e { microlight with stallSpeedKnots := none }
#guard !annexI { smallBalloon with designVolumeM3 := none }
#guard !annexI { tetheredDrone with mtomGrams := none }
#guard !art2_8Eligible { lsa600 with mtomGrams := none }
#guard !art2_8Eligible { lsa600 with stallSpeedKnots := none }

/-! ## Art. 2(8): opt-out eligibility -/

#guard art2_8Eligible microlight
#guard art2_8Eligible fastMicrolight
-- Counterexample: eligible for the opt-out but not in Annex I.
#guard art2_8Eligible lsa600 && !annexI lsa600
#guard !art2_8Eligible { lsa600 with mtomGrams := some 601000 }
#guard art2_8Eligible { lsa600 with mtomGrams := some 640000, onWater := true }
#guard !art2_8Eligible { lsa600 with stallSpeedKnots := some 46 }
#guard !art2_8Eligible tourer
#guard !art2_8Eligible gyro
#guard !art2_8Eligible freeDrone

/-! ## Art. 2: scope -/

/-- Art. 2(1)(b)(i): a flight by a tourer registered in a Member State. -/
def tourerFlight : Case := { aircraft := tourer, activity := .operation }

/-- Art. 2(3)(d): a microlight flight. -/
def microlightFlight : Case := { aircraft := microlight, activity := .operation }

/-- Art. 2(4): the same type already approved under national law. -/
def microlightDesignNational : Case :=
  { microlightDesign with typeStatus := { appliedOrDeclared := true, serialProduction := true, nationallyApproved := true } }

/-- Art. 2(3)(d): the warbird has a certificate deemed issued under 216/2008. -/
def warbirdCertified : Case := { aircraft := warbird, activity := .operation, certificate216 := true }

/-- Art. 2(8): the 600 kg light aeroplane in a Member State that exempted aeroplanes. -/
def lsaOptedOut : Case := { aircraft := lsa600, activity := .operation, optOut := [.aeroplanes] }

/-- Art. 2(8): the same in a Member State that exempted only helicopters. -/
def lsaOtherOptOut : Case := { lsaOptedOut with optOut := [.helicopters] }

/-- Art. 2(8), second subparagraph: the aircraft holds a certificate under this Regulation. -/
def lsaCertified : Case := { lsaOptedOut with certifiedOrDeclared := true }

/-- Art. 2(9): a manufacturer opts to design under the Regulation. -/
def lsaDesignOptIn : Case := { lsaOptedOut with activity := .design, organisationOptedIn := true }

/-- Art. 2(9): maintenance of an aircraft designed and produced under that choice. -/
def lsaFromOptIn : Case := { lsaOptedOut with activity := .maintenance, aircraftFromOptIn := true }

/-- Art. 2(1)(b)(ii): a third-country registered aircraft of a Union operator. -/
def leasedIn : Case := { aircraft := tourer, activity := .operation, registration := .thirdCountry }

/-- Art. 2(1)(c): a third-country operator flying into the Union. -/
def foreignCarrier : Case :=
  { aircraft := tourer, activity := .operation, registration := .thirdCountry,
    thirdCountryOperator := true, operatorInUnion := false }

/-- Art. 2(1)(b)(i): responsibilities transferred and third-country operator, outside the Union. -/
def transferredAbroad : Case :=
  { aircraft := tourer, activity := .operation, responsibilitiesTransferred := true,
    thirdCountryOperator := true, operatedInUnion := false, operatorInUnion := false }

/-- Art. 2(1)(b)(iii): an unregistered drone flown in the Union by a Union operator. -/
def droneFlight : Case := { aircraft := freeDrone, activity := .operation, registration := .unregistered }

/-- Art. 2(3)(a) and 2(6): a police helicopter; the Member State applied Section II. -/
def policeHelicopter : Case :=
  { aircraft := { category := .helicopter, seats := 6, mtomGrams := some 2900000 }, activity := .operation,
    stateActivity := true, stateSections := [.aircrew] }

#guard regulationApplies tourerFlight
#guard !regulationApplies microlightFlight
#guard !sectionApplies .aircrew microlightFlight
#guard regulationApplies microlightDesign
#guard !regulationApplies microlightDesignNational
#guard !regulationApplies { microlightDesign with activity := .operation }
#guard regulationApplies warbirdCertified
#guard !regulationApplies lsaOptedOut
#guard regulationApplies lsaOtherOptOut
#guard regulationApplies lsaCertified
#guard regulationApplies lsaDesignOptIn
#guard !regulationApplies { lsaDesignOptIn with activity := .operation }
#guard regulationApplies lsaFromOptIn
#guard regulationApplies leasedIn
#guard regulationApplies foreignCarrier
#guard !regulationApplies transferredAbroad
#guard regulationApplies droneFlight
#guard !regulationApplies { droneFlight with operatorInUnion := false }
#guard !regulationApplies policeHelicopter
#guard sectionApplies .aircrew policeHelicopter
#guard !sectionApplies .airworthiness policeHelicopter
#guard !sectionApplies .aerodromes { policeHelicopter with stateSections := [.aerodromes] }

/-! ## Art. 2(1)(e) and 2(7): aerodromes -/

#guard ({ pavedInstrumentRunwayM := 800 } : Aerodrome).inScope
#guard !({ pavedInstrumentRunwayM := 799 } : Aerodrome).inScope
#guard ({ helicoptersInstrumentOnly := true } : Aerodrome).inScope
#guard !({ pavedInstrumentRunwayM := 2500, military := true } : Aerodrome).inScope
#guard !({ pavedInstrumentRunwayM := 2500, publicUse := false } : Aerodrome).inScope

/-- Art. 2(7): a small island aerodrome. -/
def island : TrafficYear := { passengers := 9500, cargoMovements := 300 }
/-- Art. 2(7): a year above the passenger limit. -/
def busy : TrafficYear := { passengers := 10001, cargoMovements := 300 }
/-- Art. 2(7): a year above the cargo limit only. -/
def cargoYear : TrafficYear := { passengers := 2000, cargoMovements := 851 }

#guard aerodromeExemptible island true
#guard !aerodromeExemptible island false
#guard !aerodromeExemptible busy true
#guard mustRevokeAerodromeExemption [island, busy, cargoYear, busy]
#guard !mustRevokeAerodromeExemption [busy, busy, island, busy]
#guard !mustRevokeAerodromeExemption [busy, busy]

/-! ## Arts. 55 to 58 and Annex IX: unmanned aircraft -/

/-- A 249 g camera drone: about 60 J on impact. -/
def mini : UASOperation := { kineticEnergyJ := 60 }
/-- The same drone with a camera over people. -/
def miniCamera : UASOperation := { kineticEnergyJ := 60, privacySecurityEnvironmentRisk := true }
/-- A 900 g drone: about 150 J. -/
def mid : UASOperation := { kineticEnergyJ := 150 }
/-- A large cargo drone whose design is certified. -/
def cargoDrone : UASOperation := { kineticEnergyJ := 50000, designCertified := true }

#guard !operatorRegistrationRequired mini
#guard !operatorRegistrationRequired { mini with kineticEnergyJ := 80 }
#guard operatorRegistrationRequired { mini with kineticEnergyJ := 81 }
#guard operatorRegistrationRequired miniCamera
#guard operatorRegistrationRequired mid
#guard !aircraftRegistrationRequired mid
#guard aircraftRegistrationRequired cargoDrone && markingRequired cargoDrone
#guard markingRequired mid

/-- Illustrative content of the Art. 57 and 58 acts: certificate for certified designs,
    declaration above 25 000 J, nothing below; Annex IV for certified designs. -/
def rules : UASRules :=
  { route := fun o => if o.designCertified then .certificate
      else if 25000 < o.kineticEnergyJ then .declaration else .none,
    extraAnnexes := fun o => if o.designCertified then [.IV, .IX] else [] }

#guard rules.route mid == .none
#guard rules.route cargoDrone == .certificate
#guard rules.route { mid with kineticEnergyJ := 30000 } == .declaration
#guard applicableAnnexes rules cargoDrone == [.IX, .III, .IV]
#guard applicableAnnexes rules mid == [.IX, .III]
#guard surveillance rules == .chaptersIVandV
#guard surveillance { rules with chaptersIVVDisapplied := true } == .harmonisationLegislation
#guard UASSubject.art57d.instrument == .implementingAct
#guard UASSubject.art58_1a.instrument == .delegatedAct
#guard mayLimitSuspendRevoke false
#guard nationalRuleAllowed .privacyAndData && !nationalRuleAllowed .aviationSafety

/-! ## Art. 70: safeguard -/

/-- A national grounding after a serious engine defect. -/
def grounding : SafeguardMeasure := { seriousRisk := true, notAddressable := true, proportionate := true }

#guard agencyResponse grounding true == .agencyDecision
#guard agencyResponse grounding false == .recommendAmendment
#guard agencyResponse { grounding with proportionate := false } true == .recommendNotMet
#guard commissionActRequired true false
#guard !commissionActRequired true true
#guard commissionActRequired false true

/-! ## Art. 71: flexibility -/

/-- An exemption from a flight time rule after an unforeseen ATC strike. -/
def strike : Exemption :=
  { requirement := .chapterIIIActs, urgentUnforeseeable := true, notAddressable := true,
    safetyEnsured := true, distortionMitigated := true, limitedNonDiscriminatory := true }

#guard strike.permitted
#guard !({ strike with requirement := .essential } : Exemption).permitted
#guard !({ strike with urgentUnforeseeable := false } : Exemption).permitted
#guard ({ strike with urgentUnforeseeable := false, urgentOperationalNeeds := true } : Exemption).permitted

/-- Art. 71(2): exactly eight months, 1 March to 31 October 2026. -/
def eightMonths : Grant := { start := ⟨2026, 3, 1⟩, lastDay := ⟨2026, 10, 31⟩ }
/-- Art. 71(2): one day more. -/
def eightMonthsAndADay : Grant := { start := ⟨2026, 3, 1⟩, lastDay := ⟨2026, 11, 1⟩ }
/-- Art. 71(2): a renewal of five months. -/
def renewal : Grant := { start := ⟨2026, 11, 1⟩, lastDay := ⟨2027, 3, 31⟩ }
/-- Art. 71(2): a first grant of three months. -/
def short : Grant := { start := ⟨2026, 3, 1⟩, lastDay := ⟨2026, 5, 31⟩ }

#guard !eightMonths.exceedsEightMonths
#guard eightMonthsAndADay.exceedsEightMonths
#guard !agencyAssessmentRequired [eightMonths]
#guard agencyAssessmentRequired [eightMonthsAndADay]
#guard agencyAssessmentRequired [eightMonths, renewal]
#guard !agencyAssessmentRequired [short, renewal]
#guard decide (agencyRecommendationDeadline ⟨2026, 11, 30⟩ = (⟨2027, 2, 28⟩ : Date))
#guard decide (commissionDecisionDeadline ⟨2027, 2, 20⟩ = (⟨2027, 5, 20⟩ : Date))
#guard mustRevoke true

/-! ## Art. 84: fines -/

/-- A design organisation approved by the Agency, annual turnover EUR 10 million. -/
def doa : PenaltyCase :=
  { agencyCertificateOrDeclaration := true, agencyRequest := true, intentionalOrNegligent := true,
    continuing := true, otherMeasuresInadequate := true, annualIncomeCents := 1000000000,
    avgDailyIncomeCents := 2739726 }

#guard fineCapCents doa.annualIncomeCents == 40000000
#guard periodicCapCents doa.avgDailyIncomeCents == 68493
#guard fineLawful doa 40000000
#guard !fineLawful doa 40000001
#guard periodicLawful doa 68493
#guard !periodicLawful doa 68494
#guard !fineLawful { doa with agencyCertificateOrDeclaration := false } 100
#guard !fineLawful { doa with otherMeasuresInadequate := false } 100
#guard !periodicLawful { doa with continuing := false } 100
#guard !criminalLawNature
#guard courtMay .increase

end EuLaw.Transport.EASATests
