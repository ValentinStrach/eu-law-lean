import EuLawLean.Security.FirearmsDirective

/-!
# Tests for Directive (EU) 2021/555 (acquisition and possession of weapons)

Realistic cases for the Annex I categories, Arts. 4, 6, 9 to 13, 15 to 17, 24 and 27.
-/

namespace EuLaw.Security.FirearmsDirectiveTests

open EuLaw.Time EuLaw.Security.FirearmsDirective

-- Art. 27: entry into force on 26 April 2021; Art. 24: second report due 14 September 2025.
#guard inForce = ⟨2021, 4, 26⟩
#guard reportDue 1 = ⟨2025, 9, 14⟩
#guard reportDue 2 = ⟨2030, 9, 14⟩

-- Fixtures: common firearms (lengths in millimetres).
def glock17 : Firearm :=
  { action := .semiAutomatic, ignition := .centreFire, barrelMm := 114, overallMm := 186,
    loadingDevice := 17, detachableDevice := true, placedOnMarket := ⟨2019, 3, 1⟩ }
def glockExtended : Firearm := { glock17 with loadingDevice := 33 }
def glockEmpty : Firearm := { glock17 with loadingDevice := 0 }
def ar15 : Firearm :=
  { action := .semiAutomatic, ignition := .centreFire, barrelMm := 406, overallMm := 900,
    loadingDevice := 10, detachableDevice := true, shoulderFired := true,
    resemblesAutomatic := true, placedOnMarket := ⟨2016, 5, 1⟩ }
def ar15Thirty : Firearm := { ar15 with loadingDevice := 30 }
def ar15Folding : Firearm := { ar15 with reducedMm := some 580 }
def huntingRifleSemi : Firearm :=
  { action := .semiAutomatic, ignition := .centreFire, barrelMm := 560, overallMm := 1100,
    loadingDevice := 2, placedOnMarket := ⟨2015, 1, 1⟩ }
def huntingRifleSemiDetachable : Firearm := { huntingRifleSemi with detachableDevice := true }
def boltRifle : Firearm :=
  { action := .repeating, ignition := .centreFire, barrelMm := 600, overallMm := 1150,
    loadingDevice := 5, placedOnMarket := ⟨2012, 6, 1⟩ }
def pumpShotgunShort : Firearm :=
  { action := .repeating, ignition := .centreFire, barrelMm := 470, overallMm := 1000,
    smoothBore := true, loadingDevice := 4, placedOnMarket := ⟨2010, 1, 1⟩ }
def revolver : Firearm :=
  { action := .repeating, ignition := .centreFire, barrelMm := 102, overallMm := 240,
    loadingDevice := 6, chamber := 0, placedOnMarket := ⟨2001, 1, 1⟩ }
def rimfireSemiLong : Firearm :=
  { action := .semiAutomatic, ignition := .rimfire, barrelMm := 470, overallMm := 940,
    loadingDevice := 25, placedOnMarket := ⟨2020, 1, 1⟩ }
def singleBarrelOld : Firearm :=
  { action := .singleShot, ignition := .centreFire, barrelMm := 710, overallMm := 1180,
    smoothBore := true, chamber := 1, placedOnMarket := ⟨2005, 1, 1⟩ }
def singleBarrelNew : Firearm := { singleBarrelOld with placedOnMarket := ⟨2018, 9, 14⟩ }
def rimfirePistolShort : Firearm :=
  { action := .singleShot, ignition := .rimfire, barrelMm := 150, overallMm := 250,
    placedOnMarket := ⟨2010, 1, 1⟩ }
def rimfirePistolLong : Firearm := { rimfirePistolShort with overallMm := 300 }
def ak47 : Firearm :=
  { action := .automatic, ignition := .centreFire, barrelMm := 415, overallMm := 880,
    loadingDevice := 30, placedOnMarket := ⟨1990, 1, 1⟩ }
def ak47Deactivated : Firearm := { ak47 with deactivated := true }
def ak47Converted : Firearm := { ak47 with action := .semiAutomatic, convertedFromAutomatic := true }
def glockBlank : Firearm := { glock17 with convertedToBlanks := true }

-- Annex I, Part IV(a): short and long.
#guard glock17.isShort
#guard ar15.isLong
#guard pumpShotgunShort.isLong

-- Point A7(a): 17 rounds in a short pistol is B5; a 33-round magazine inserted makes it A7(a).
#guard category glock17 = some .B
#guard points glock17 = [.B5]
#guard category glockExtended = some .A
#guard points glockExtended = [.A7a]
-- The category depends on the configuration: no magazine inserted, B5.
#guard category glockEmpty = some .B

-- Point A7(b): an AR-15 with 10 rounds is B4 (and B9); with 30 rounds A7(b).
#guard category ar15 = some .B
#guard points ar15 = [.B4, .B9]
#guard category ar15Thirty = some .A
#guard points ar15Thirty = [.A7b]

-- Point A8: a folding stock reducing the length below 60 cm.
#guard category ar15Folding = some .A
#guard points ar15Folding = [.A8]

-- Points B6 and C3: semi-automatic long firearm holding three rounds.
#guard category huntingRifleSemi = some .C
#guard points huntingRifleSemi = [.C3]
#guard points huntingRifleSemiDetachable = [.B6]

-- Points C1, B7, B1.
#guard points boltRifle = [.C1]
#guard points pumpShotgunShort = [.B7]
#guard points revolver = [.B1]

-- Rimfire semi-automatic long firearm with 25 rounds: never A7, B4.
#guard points rimfireSemiLong = [.B4]

-- Point C7; before 14 September 2018 no point applies (Art. 10(6) still refers to a category D).
#guard category singleBarrelOld = none
#guard points singleBarrelNew = [.C7]

-- Points B3 and C4: 28 cm threshold.
#guard points rimfirePistolShort = [.B3]
#guard points rimfirePistolLong = [.C4]

-- Points A2, A6, A9, C6.
#guard points ak47 = [.A2]
#guard points ak47Converted = [.A6, .A7b]
#guard points ak47Deactivated = [.C6]
#guard category ak47Deactivated = some .C
#guard points glockBlank = [.B5, .B8]
#guard category glockBlank = category glock17

-- Point A1 and ammunition (points A4, A5, Art. 13(1)).
#guard Item.category .missileOrLauncher = some .A
def armourPiercing : Ammunition := { military := true, penetrating := true }
def hollowPointPistol : Ammunition := { pistolExpanding := true }
def hollowPointHunter : Ammunition := { pistolExpanding := true, huntingOrTargetEntitled := true }
#guard Item.category (.ammunition armourPiercing none) = some .A
#guard Item.category (.ammunition hollowPointPistol (some .B)) = some .A
#guard Item.category (.ammunition hollowPointHunter (some .B)) = some .B

-- Art. 1(1)(1): a replica that looks like a firearm and can be converted is a firearm.
def replica : ObjectFacts := { portableBarrelled := true, expels := false, appearance := true, convertible := true }
def captiveBolt : ObjectFacts := { portableBarrelled := true, expels := true, appearance := false, convertible := false, specialPurposeOnly := true }
#guard replica.isFirearm
#guard !captiveBolt.isFirearm
#guard alarmDeviceIsFirearm true true true
#guard inScope .stateForces false = false

-- Art. 6(1): age and danger.
def adult : Person := { age := 35, goodCause := true }
def teen : Person := { age := 16, goodCause := true, minorSafeguard := true, storageResponsibility := true }
def convicted : Person := { adult with violentConviction := true }
#guard adult.eligible .purchase .other
#guard !teen.eligible .purchase .hunting
#guard teen.eligible .otherAcquisition .hunting
#guard teen.eligible .possession .targetShooting
#guard !teen.eligible .possession .other
#guard !convicted.eligible .possession .hunting
#guard ({ convicted with convictionIndicationRebutted := true }).eligible .possession .hunting

-- Art. 9(6): target shooter with 14 months of club practice and an AR-15 with 30 rounds.
def shooter : ShooterFile :=
  { monitoringOk := true, activeCompetitor := true, clubMember := true, monthsPractising := 14, disciplineSpec := true }
def shooterNew : ShooterFile := { shooter with monthsPractising := 11 }
def req : ARequest := { derogation := .targetShooter, firearm := ar15Thirty, shooter := some shooter }
#guard req.grantable
#guard !({ req with shooter := some shooterNew }).grantable
#guard !({ req with firearm := ar15Folding }).grantable
#guard !({ req with firearm := ak47 }).grantable
-- Art. 9(6), second subparagraph: conscription derogation needs 50 years of transfers.
def conscriptReq : ARequest :=
  { derogation := .conscript, firearm := ak47Converted, shooter := some shooter,
    generalConscription := true, transferSystemYears := 60, usedInService := true }
#guard conscriptReq.grantable
#guard !({ conscriptReq with transferSystemYears := 40 }).grantable

-- Art. 10(5): AR-15 with 30 rounds held in category B since 2015.
#guard art10_5Eligible ar15Thirty true ⟨2015, 3, 1⟩
#guard !art10_5Eligible ar15Thirty true ⟨2017, 6, 13⟩

-- Arts. 5, 9 to 11: possession.
def docsB : Documents := { authorisationB := true }
def docsC : Documents := { licence := true, declared := true }
#guard possessionLawful adult .targetShooting (category glock17) docsB false
#guard !possessionLawful adult .targetShooting (category glockExtended) docsB false
#guard possessionLawful adult .targetShooting (category glockExtended) { docsB with art9 := some .targetShooter } false
#guard possessionLawful adult .hunting (category boltRifle) docsC false
#guard !possessionLawful adult .hunting (category boltRifle) { docsC with declared := false } false

-- Art. 11(1): suspension of the declaration of a deactivated firearm acquired in 2017.
#guard declarationSuspended true (points ak47Deactivated) ⟨2017, 1, 1⟩ ⟨2020, 6, 1⟩
#guard !declarationSuspended true (points ak47Deactivated) ⟨2017, 1, 1⟩ ⟨2021, 3, 14⟩
#guard !declarationSuspended true (points boltRifle) ⟨2017, 1, 1⟩ ⟨2020, 6, 1⟩

-- Arts. 6(3) and 13(1): loading devices.
#guard restrictedDevice 30 false
#guard !restrictedDevice 20 false
#guard restrictedDevice 11 true
#guard bWithdrawnForDevice 30 false docsB
#guard !bWithdrawnForDevice 30 false { docsB with art10_5 := true }

-- Arts. 9(7), 10(4): review within five years.
#guard reviewTimely ⟨2021, 5, 10⟩ ⟨2026, 5, 10⟩
#guard !reviewTimely ⟨2021, 5, 10⟩ ⟨2026, 5, 11⟩

-- Art. 4(1)-(2): marking.
#guard markingRequired ⟨2018, 9, 14⟩
#guard !markingRequired ⟨2018, 9, 13⟩
def fullMark : Marking := { manufacturerOrBrand := true, countryOrPlace := true, serialNumber := true, year := false, yearInSerial := true, model := true }
#guard fullMark.ok false
#guard !({ fullMark with model := false }).ok false
#guard ({ fullMark with model := false, modelFeasible := false }).ok false
#guard ({ manufacturerOrBrand := false, countryOrPlace := false, serialNumber := false, year := false, code := true } : Marking).ok true

-- Art. 4(5): firearm destroyed on 1 March 2020.
#guard accessible .authorisationOrCustoms ⟨2020, 3, 1⟩ ⟨2030, 3, 1⟩
#guard !accessible .authorisationOrCustoms ⟨2020, 3, 1⟩ ⟨2030, 3, 2⟩
#guard accessible .criminalJustice ⟨2020, 3, 1⟩ ⟨2050, 3, 1⟩
#guard !deletionDue ⟨2020, 3, 1⟩ ⟨2050, 3, 1⟩
#guard deletionDue ⟨2020, 3, 1⟩ ⟨2050, 3, 2⟩

-- Art. 15: deactivation standards.
#guard implementingStandardsApply ⟨2015, 1, 1⟩ ⟨2016, 4, 8⟩ true
#guard !implementingStandardsApply ⟨2015, 1, 1⟩ ⟨2016, 4, 8⟩ false
#guard mustMeet2015_2403 ⟨2010, 1, 1⟩ false true
#guard !mustMeet2015_2403 ⟨2010, 1, 1⟩ true true

-- Art. 1(3): pass of five years; Arts. 16(3) and 17(1).
#guard passValidityOk ⟨2022, 2, 1⟩ ⟨2027, 2, 1⟩
#guard !passValidityOk ⟨2022, 2, 1⟩ ⟨2027, 2, 2⟩
#guard dealerAuthorisationOk ⟨2023, 1, 1⟩ ⟨2026, 1, 1⟩
#guard !journeyAuthorisationOk ⟨2023, 1, 1⟩ ⟨2024, 1, 2⟩

-- Art. 16(2): particulars between dealers.
def partial4 : Particulars := { names := true, address := true, number := true, identification := true, means := false, dates := false }
#guard partial4.complete true
#guard !partial4.complete false

-- Art. 17(2): journeys.
def huntTrip : Journey := { traveller := .hunter, category := .C, passListsFirearm := true, reasonProved := true }
#guard huntTrip.lawful
#guard !({ huntTrip with category := .B }).lawful
#guard ({ huntTrip with category := .B, authorisedByEach := true }).lawful
#guard !({ huntTrip with destinationRestricts := true }).lawful
def shootTrip : Journey := { traveller := .targetShooter, category := .A, aSpecial := true, passListsFirearm := true, reasonProved := true }
#guard shootTrip.lawful
#guard !({ shootTrip with refusesA := true }).lawful
#guard !({ shootTrip with reasonProved := false }).lawful

-- Arts. 8 and 12.
#guard distanceSaleOk .dealerOrBroker true
#guard !distanceSaleOk .nobody true
#guard handOverToNonResident true false true true
#guard !handOverToNonResident false true true true

end EuLaw.Security.FirearmsDirectiveTests
