import EuLawLean.Transport.InlandNavigationQualifications

/-!
# Directive (EU) 2017/2397: concrete cases

Crew members, craft and dates are invented illustrations; dimensions are typical of Rhine craft.
-/

namespace EuLaw.Transport.InlandNavigationQualificationsTests

open EuLaw.Time EuLaw.Transport.InlandNavigationQualifications

/-! ## Art. 2: scope -/

/-- Art. 2(1)(a): a 110 m motor cargo vessel. -/
def cargoVessel : Craft := { lengthCm := 11000, breadthCm := 1140, draughtCm := 350 }
/-- Art. 2(1): a 15 m workboat, 4 m wide, 1.2 m draught (72 m3). -/
def workboat : Craft := { lengthCm := 1500, breadthCm := 400, draughtCm := 120 }
/-- Art. 2(1)(b): a 19 m barge, 6 m wide, 1 m draught (114 m3). -/
def shortBarge : Craft := { lengthCm := 1900, breadthCm := 600, draughtCm := 100 }
/-- Art. 2(1)(d) and Art. 3(6): a small excursion boat for 40 passengers. -/
def excursionBoat : Craft := { lengthCm := 1800, breadthCm := 400, draughtCm := 100, maxPassengers := 40 }
/-- Art. 2(1)(f): a floating crane. -/
def floatingCrane : Craft := { kind := .floatingEquipment }

#guard cargoVessel.inScope
#guard !workboat.inScope
#guard shortBarge.inScope
#guard excursionBoat.inScope
#guard floatingCrane.inScope

/-- Art. 2(2)(a): a private yacht skipper. -/
def yachting : Activity := { sportOrPleasure := true }
/-- Art. 2(3)(a): a ferry-like local service within 8 km in an isolated Member State. -/
def localIsolated : Activity := { isolatedMemberState := true, onlyLocalJourneys := true, maxDistanceM := 8000 }
/-- Art. 2(3)(a): the same at 12 km. -/
def longerIsolated : Activity := { localIsolated with maxDistanceM := 12000 }
/-- Art. 2(3)(b): summer-only navigation (five months) in an isolated Member State. -/
def summerIsolated : Activity := { isolatedMemberState := true, monthsPerYear := 5 }
/-- Art. 2(3): local navigation within 8 km on the Danube (linked network). -/
def localLinked : Activity := { onlyLocalJourneys := true, maxDistanceM := 8000 }

#guard covered {} cargoVessel
#guard !covered yachting excursionBoat
#guard !covered localIsolated excursionBoat
#guard covered longerIsolated excursionBoat
#guard !covered summerIsolated excursionBoat
#guard covered localLinked excursionBoat

/-! ## Annex I: routes -/

-- Annex I 1.2 and 1.1: apprentice at 15, deckhand at 16.
/-- Annex I 1.2: a 15-year-old with an apprenticeship agreement. -/
def apprentice15 : Applicant := { age := 15, apprenticeshipAgreement := true }
/-- Annex I 1.1: a 15-year-old with basic safety training. -/
def deckhand15 : Applicant := { age := 15, basicSafetyTraining := true }
#guard eligible .apprentice apprentice15
#guard !eligible .deckhand deckhand15
#guard eligible .deckhand { deckhand15 with age := 16 }

-- Annex I 2.1(a): a 17-year-old after a two-year school programme with 90 days on board.
/-- Annex I 2.1(a): a 17-year-old after a two-year programme with 90 days on board. -/
def schoolLeaver : Applicant :=
  { age := 17, programme := some { months := 24, level := .operational, navDaysDuring := 90 } }
#guard eligible .boatman schoolLeaver
#guard !eligible .boatman { schoolLeaver with age := 16 }

-- Annex I 2.1(b): 18 years, administrative exam, 180 days plus 250 days at sea.
/-- Annex I 2.1(b): 18 years, administrative exam, 180 days plus 250 days at sea. -/
def exSeafarer : Applicant := { age := 18, operationalExam := true, navDays := 180, seaDeckDays := 250 }
#guard Route.boatmanB.met exSeafarer
#guard !Route.boatmanB.met { exSeafarer with seaDeckDays := 249 }
#guard !Route.boatmanB.met { exSeafarer with age := 17 }

-- Annex I 2.1(c): a career changer aged 40, five years of work, a nine-month programme.
/-- Annex I 2.1(c): a career changer aged 40 with five years of work and a nine-month programme. -/
def careerChanger : Applicant :=
  { age := 40, priorWorkMonths := 60,
    programme := some { months := 9, level := .operational, navDaysDuring := 90 } }
#guard Route.boatmanC.met careerChanger
#guard !Route.boatmanC.met { careerChanger with priorWorkMonths := 59 }

-- Annex I 2.1(c): route (c) states no age, so a 17-year-old with three years of vocational
-- training qualifies by it.
#guard Route.boatmanC.met { careerChanger with age := 17, priorWorkMonths := 0, priorVocationalMonths := 36 }

-- Annex I 2.2(a): 180 days as boatman.
#guard eligible .ableBoatman { age := 19, daysAsBoatman := 180 }
#guard !eligible .ableBoatman { age := 19, daysAsBoatman := 179 }

-- Annex I 2.3(a): 180 days as able boatman and a radio certificate.
#guard eligible .helmsman { age := 20, daysAsAbleBoatman := 180, radioCertificate := true }
#guard !eligible .helmsman { age := 20, daysAsAbleBoatman := 180 }

-- Annex I 2.3(c): a maritime master with 500 days.
#guard eligible .helmsman { age := 45, maritimeMasterDays := 500, operationalExam := true, radioCertificate := true }

-- Annex I 3.1(a): three-year management programme, 200 days during and 160 after.
/-- Annex I 3.1(a): three-year management programme, 200 days during and 160 after. -/
def graduate : Applicant :=
  { age := 20, radioCertificate := true,
    programme := some { months := 36, level := .management, navDaysDuring := 200, navDaysAfter := 160 } }
#guard Route.boatmasterA.met graduate
#guard !Route.boatmasterA.met { graduate with age := 17 }

-- Annex I 3.1(c): 540 days, or 180 days plus 500 days at sea.
#guard eligible .boatmaster candidate540
#guard !eligible .boatmaster { candidate540 with navDays := 539 }
#guard eligible .boatmaster { candidate540 with navDays := 180, seaDeckDays := 500 }
#guard !eligible .boatmaster { candidate540 with age := 17 }

-- Annex I 3.1(d): prior experience, an 18-month programme, 180 days during and 180 after.
/-- Annex I 3.1(d): prior sea-going experience, an 18-month programme, 180 + 180 days. -/
def lateEntrant : Applicant :=
  { age := 35, priorSeaDeckDays := 500, radioCertificate := true,
    programme := some { months := 18, level := .management, navDaysDuring := 180, navDaysAfter := 180 } }
#guard Route.boatmasterD.met lateEntrant
#guard !Route.boatmasterD.met { lateEntrant with programme := some { months := 18, level := .management, navDaysDuring := 360 } }

-- Annex I 3.1(b): helmsman plus 180 days.
#guard Route.boatmasterB.met helmsman180

-- Annex I: age floors per qualification.
#guard ageFloor .apprentice == 15
#guard ageFloor .deckhand == 16
#guard ageFloor .boatman == 0
#guard ageFloor .boatmaster == 0

/-! ## Arts. 3(18) and 6: specific authorisations -/

-- Art. 3(18): a six-barge convoy, three long and two wide (229.5 m x 22.8 m, 5 233 m2).
/-- Art. 3(18): six barges, three long and two wide (229.5 m x 22.8 m). -/
def sixBarges : PushedConvoy := { totalLengthCm := 22950, totalWidthCm := 2280 }
-- Art. 3(18): a nine-barge convoy, three by three (229.5 m x 34.2 m, 7 849 m2).
/-- Art. 3(18): nine barges, three by three (229.5 m x 34.2 m). -/
def nineBarges : PushedConvoy := { totalLengthCm := 22950, totalWidthCm := 3420 }
#guard !sixBarges.large
#guard nineBarges.large

-- Art. 6: night trip on the Danube with radar and a nine-barge convoy.
/-- Art. 6(c) and (e): night trip with radar and a nine-barge convoy. -/
def nightConvoy : Voyage := { withRadar := true, convoy := some nineBarges }
#guard requiredAuthorisations nightConvoy == [.radar, .largeConvoys]
#guard authorised [.radar, .largeConvoys, .lng] nightConvoy
#guard !authorised [.radar] nightConvoy

-- Art. 6(a) and (d): an LNG-fuelled tanker in the Western Scheldt (maritime character).
/-- Art. 6(a) and (d): an LNG-fuelled tanker on a waterway with a maritime character. -/
def scheldt : Voyage := { maritimeCharacter := true, lngFuel := true }
#guard requiredAuthorisations scheldt == [.maritimeCharacter, .lng]

-- Annex I 3.2.4: large convoys need 720 days, 540 as boatmaster, 180 steering one.
/-- Annex I 3.2.4: a boatmaster with 720 days, 540 as boatmaster, 180 steering a large convoy. -/
def convoyMaster : AuthorisationEvidence :=
  { boatmasterBasis := true, navDays := 720, daysAsBoatmaster := 540, daysSteeringLargeConvoy := 180 }
#guard authorisationGranted convoyMaster .largeConvoys
#guard !authorisationGranted { convoyMaster with daysAsBoatmaster := 539 } .largeConvoys
#guard !authorisationGranted { convoyMaster with boatmasterBasis := false } .largeConvoys
#guard !authorisationGranted convoyMaster .radar

-- Art. 17(3): practical examinations.
#guard practicalExamRequired (.deck .boatmaster)
#guard practicalExamRequired (.authorisation .radar)
#guard !practicalExamRequired (.authorisation .largeConvoys)
#guard !practicalExamRequired (.deck .helmsman)

/-! ## Annex I 4: specific operations -/

#guard firstOperationCertificate .passengerNavigationExpert { age := 18, competence := true }
#guard !firstOperationCertificate .lngExpert { age := 17, competence := true }
#guard operationRenewal .lngExpert { age := 40, lngDaysFiveYears := 180 }
#guard !operationRenewal .lngExpert { age := 40, lngDaysFiveYears := 179, lngDaysOneYear := 89 }
#guard !operationRenewal .passengerNavigationExpert { age := 40, competence := true }

/-! ## Arts. 4, 5 and 10: certificates carried -/

#guard carriesValidCertificate .boatmaster false .union
#guard carriesValidCertificate .boatmaster false (.rhine false)
#guard !carriesValidCertificate .boatmaster false (.rhine true)
#guard carriesValidCertificate .otherDeckCrew true .stcw
#guard !carriesValidCertificate .otherDeckCrew false .stcw
#guard !carriesValidCertificate .boatmaster true .stcw
#guard carriesValidCertificate .lngExpert true .stcw
#guard !carriesValidCertificate .boatmaster false (.rhineThirdCountry false false)
#guard carriesValidCertificate .boatmaster false (.thirdCountry true true false)
#guard !carriesValidCertificate .boatmaster false (.thirdCountry true true true)
#guard singleDocument .otherDeckCrew
#guard !singleDocument .boatmaster
-- Art. 10(7): recognition on 1 March 2025, reassessment by 1 March 2033.
#guard nextThirdCountryAssessment ⟨2025, 3, 1⟩ == ⟨2033, 3, 1⟩

/-! ## Arts. 8 and 9: waterways -/

#guard ({ colregs := true } : Stretch).mustClassifyMaritime
#guard !({} : Stretch).mustClassifyMaritime
-- Art. 9(2): notified 1 March 2026, adoption 1 September 2026 is in time, 31 August is not.
#guard specificRiskNotifiedInTime ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩
#guard !specificRiskNotifiedInTime ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩
-- Art. 9(4): Commission decision on 1 September 2026 is in time, 2 September is not.
#guard oppositionInTime ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩
#guard !oppositionInTime ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩

/-! ## Arts. 11, 22 and 23: validity and medical fitness -/

-- A helmsman born 10 May 1980, examined 1 June 2026 at 46: next examination at 60.
/-- Art. 23(3): a holder born on 10 May 1980. -/
def birth1980 : Date := ⟨1980, 5, 10⟩
#guard nextMedicalDue birth1980 ⟨2026, 6, 1⟩ == ⟨2040, 5, 10⟩
-- Lenient reading: five years after the 60th birthday.
#guard nextMedicalDueLenient birth1980 ⟨2026, 6, 1⟩ == ⟨2045, 5, 10⟩
-- Examined at 62 (1 July 2042): five years later, 1 July 2047.
#guard nextMedicalDue birth1980 ⟨2042, 7, 1⟩ == ⟨2047, 7, 1⟩
-- Examined at 67 (1 July 2047): capped at the 70th birthday.
#guard nextMedicalDue birth1980 ⟨2047, 7, 1⟩ == ⟨2050, 5, 10⟩
#guard nextMedicalDueLenient birth1980 ⟨2047, 7, 1⟩ == ⟨2052, 7, 1⟩
-- Examined at 71: two years.
#guard nextMedicalDue birth1980 ⟨2051, 6, 1⟩ == ⟨2053, 6, 1⟩
-- Art. 11(5): a boatmaster aged 25, certificate issued 1 February 2027: 13 years, not age 60.
/-- Art. 11(5): a holder born on 15 January 2002. -/
def birth2002 : Date := ⟨2002, 1, 15⟩
#guard deckCertificateExpiry .boatmaster birth2002 ⟨2027, 2, 1⟩ ⟨2027, 1, 20⟩ == ⟨2040, 2, 1⟩
#guard deckCertificateExpiry .helmsman birth2002 ⟨2027, 2, 1⟩ ⟨2027, 1, 20⟩ == ⟨2062, 1, 15⟩
-- Art. 11(5) with Art. 11(4): a boatmaster aged 58, the medical limit comes first.
#guard deckCertificateExpiry .boatmaster birth1980 ⟨2038, 6, 1⟩ ⟨2038, 5, 20⟩ == ⟨2040, 5, 10⟩
-- Art. 11(6): five years.
#guard operationCertificateExpiry ⟨2026, 3, 31⟩ == ⟨2031, 3, 31⟩
-- Art. 12(4) and (5).
#guard authorisationExpiry .radar ⟨2040, 2, 1⟩ ⟨2031, 3, 31⟩ == ⟨2040, 2, 1⟩
#guard authorisationExpiry .lng ⟨2040, 2, 1⟩ ⟨2031, 3, 31⟩ == ⟨2031, 3, 31⟩
-- A 29 February 1980 birthday: the 70th birthday falls on 28 February 2050, the 60th on
-- 29 February 2040.
#guard birthday ⟨1980, 2, 29⟩ 70 == ⟨2050, 2, 28⟩
#guard birthday ⟨1980, 2, 29⟩ 60 == ⟨2040, 2, 29⟩
-- Art. 23(2): certificate of 10 January for an application on 10 April is in time; 11 April is not.
#guard medicalCertificateTimely ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩
#guard !medicalCertificateTimely ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩
#guard medicalCertificateRequired .renewal 61
#guard !medicalCertificateRequired .renewal 45
-- Art. 22(2): a journey on 1 March 2026 can be validated until 1 June 2027.
#guard validatable ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩
#guard !validatable ⟨2026, 3, 1⟩ ⟨2027, 6, 2⟩
-- Art. 13.
#guard renewalEvidence false true true false
#guard !renewalEvidence true true true false
-- Art. 14.
#guard !certificateInForce true true

/-! ## Art. 38: transitional provisions -/

-- Art. 38(1): a 96/50/EC certificate of 2019 is valid until 17 January 2032.
#guard oldBoatmasterCertificateValid ⟨2019, 4, 1⟩ ⟨2032, 1, 17⟩ true
#guard !oldBoatmasterCertificateValid ⟨2019, 4, 1⟩ ⟨2032, 1, 18⟩ true
#guard !oldBoatmasterCertificateValid ⟨2022, 1, 18⟩ ⟨2025, 1, 1⟩ true
#guard conversionInTime ⟨2032, 1, 17⟩
#guard !conversionInTime ⟨2032, 1, 18⟩
-- Art. 38(4) and (5).
#guard oldRecordBookActive ⟨2015, 1, 1⟩ ⟨2031, 12, 31⟩
#guard ferryCertificateValid ⟨2010, 1, 1⟩ ⟨2040, 1, 1⟩ true
#guard !ferryCertificateValid ⟨2010, 1, 1⟩ ⟨2042, 1, 18⟩ true
-- Art. 38(6): a master on the Seine estuary, recognised since 2010.
/-- Art. 38(6): a sea-going master on an estuary, recognised for eight years in 2018. -/
def seineMaster : StcwMasterCase :=
  { memberStateAllows := true, beginningOrEndOfMaritimeJourney := true, yearsRecognisedOn2018 := 8 }
#guard stcwMasterAccepted seineMaster ⟨2037, 12, 31⟩
#guard !stcwMasterAccepted seineMaster ⟨2038, 1, 18⟩
#guard !stcwMasterAccepted { seineMaster with yearsRecognisedOn2018 := 4 } ⟨2030, 1, 1⟩
-- Art. 38(7): a Serbian certificate of 2023 recognised nationally until 17 January 2032.
#guard thirdCountryNationalRecognition ⟨2023, 6, 1⟩ ⟨2031, 6, 1⟩ true true
#guard !thirdCountryNationalRecognition ⟨2024, 1, 18⟩ ⟨2031, 6, 1⟩ true true
-- Art. 38(3): an old boatman certificate converted to helmsman needs 1 080 days (720 inland).
/-- Art. 38(3): an old boatman certificate with 1 000 days, 800 inland. -/
def oldBoatman : TransitionalCrew := { held := .boatman, navDays := 1000, inlandDays := 800 }
#guard transitionalCertificate oldBoatman .boatman
#guard transitionalCertificate oldBoatman .deckhand
#guard !transitionalCertificate oldBoatman .helmsman
#guard transitionalCertificate { oldBoatman with diploma := true, trainingDays := 100 } .helmsman
#guard !transitionalCertificate { oldBoatman with diploma := true, trainingDays := 60 } .helmsman
#guard !transitionalCertificate { oldBoatman with navDays := 5000, inlandDays := 5000 } .boatmaster
#guard diplomaReduction true 500 == 360

end EuLaw.Transport.InlandNavigationQualificationsTests
