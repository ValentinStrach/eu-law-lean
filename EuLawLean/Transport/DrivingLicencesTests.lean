import EuLawLean.Transport.DrivingLicences

/-!
# Directive 2006/126/EC: concrete cases

Vehicles and persons are invented but realistic; Member States are numbered (1, 2, 3).
-/

namespace EuLaw.Transport.DrivingLicencesTests

open EuLaw.Time
open EuLaw.Transport.DrivingLicences

/-! ## Dates -/

#guard entryIntoForceDate == ⟨2007, 1, 19⟩
#guard applicable ⟨2026, 12, 11⟩
#guard !applicable ⟨2012, 12, 31⟩
-- Directive 2025/2205 repeals 2006/126 from 26 November 2029.
#guard applicable ⟨2029, 11, 25⟩
#guard !applicable ⟨2029, 11, 26⟩

/-! ## Categories (Art. 4) -/

/-- A 45 km/h scooter. -/
def scooter : Vehicle := { kind := .moped, designSpeedKmh := 45 }
/-- A 25 km/h moped, outside AM. -/
def slowMoped : Vehicle := { kind := .moped, designSpeedKmh := 25 }
/-- A 125 cc, 11 kW learner motorcycle of 140 kg. -/
def bike125 : Vehicle := { kind := .motorcycle, cylinderCc := 125, powerW := 11000, massKg := 140 }
/-- A 35 kW, 190 kg mid-size motorcycle. -/
def bike35 : Vehicle := { kind := .motorcycle, cylinderCc := 650, powerW := 35000, massKg := 190 }
/-- A 100 kW sports motorcycle. -/
def bike100 : Vehicle := { kind := .motorcycle, cylinderCc := 1000, powerW := 100000, massKg := 200 }
/-- A 2 000 kg car. -/
def car : Vehicle := { kind := .motorVehicle, maxMassKg := 2000, passengers := 4 }
/-- The car with a 1 800 kg caravan (3 800 kg combination). -/
def carCaravan : Vehicle := { car with trailerKg := 1800 }
/-- The car with a 2 200 kg trailer (4 200 kg combination). -/
def carHeavyCaravan : Vehicle := { car with trailerKg := 2200 }
/-- A 7 500 kg delivery truck. -/
def truck75 : Vehicle := { kind := .motorVehicle, maxMassKg := 7500, passengers := 2 }
/-- A 40 000 kg articulated lorry. -/
def lorry : Vehicle := { kind := .motorVehicle, maxMassKg := 18000, passengers := 1, trailerKg := 22000 }
/-- A 7.5 m, 16-seat minibus. -/
def minibus : Vehicle := { kind := .motorVehicle, maxMassKg := 5000, passengers := 16, lengthCm := 750 }
/-- A 12 m coach for 50 passengers. -/
def coach : Vehicle := { kind := .motorVehicle, maxMassKg := 18000, passengers := 50, lengthCm := 1200 }

#guard fits .AM scooter
#guard !fits .AM slowMoped
#guard fits .A1 bike125 && fits .A2 bike125 && fits .A bike125
#guard !fits .A1 bike35 && fits .A2 bike35
#guard !fits .A2 bike100 && fits .A bike100
#guard fits .B car && !fits .C1 car
-- Art. 4(4)(b): 3 800 kg combination still B, with code 96.
#guard fits .B carCaravan && needsCode96 carCaravan
#guard fits .B carHeavyCaravan && needsCode96 carHeavyCaravan
#guard fits .BE carHeavyCaravan
#guard fits .C1 truck75 && fits .C truck75
#guard fits .CE lorry && !fits .C lorry
#guard fits .D1 minibus && fits .D minibus && !fits .C minibus
#guard fits .D coach && !fits .D1 coach

/-! ## Equivalences (Art. 6(2)) -/

#guard covers {} .A .A2 && covers {} .A .A1 && covers {} .A2 .A1
#guard !covers {} .A1 .A2
#guard covers {} .CE .BE && covers {} .CE .C1E
#guard !covers {} .CE .DE
#guard covers { entitledD := true } .CE .DE && covers { entitledD := true } .CE .D1E
-- Art. 6(2)(b) through `entitled`: D must be among the categories held.
#guard entitled {} [.CE, .D] .DE && !entitled { entitledD := true } [.CE] .DE
#guard mayDrive {} [.CE, .D] { coach with trailerKg := 1500 }
#guard !mayDrive {} [.CE] { coach with trailerKg := 1500 }
#guard covers {} .B .AM && !covers { amLimited := true } .B .AM
#guard covers { amLimited := true } .A1 .AM
-- Art. 6(1) is staging, not an equivalence: CE does not give C.
#guard !covers {} .CE .C
#guard mayDrive {} [.B] carCaravan
#guard !mayDrive {} [.B] lorry
#guard mayDrive {} [.B, .C, .CE] lorry
#guard mayDrive {} [.D] minibus

/-! ## Staging (Art. 6(1)) -/

#guard stagingOk {} [.B] .C
#guard !stagingOk {} [] .C
#guard stagingOk {} [.C] .CE
#guard !stagingOk {} [.B] .CE

/-! ## Ages and issue (Arts. 4, 7) -/

/-- A 20-year-old in State 1 with two years on A2. -/
def rider : Applicant :=
  { age := 20, yearsOnA2 := 2, held := [.A2, .B], residence := { personalPlace := 1 } }
/-- The same rider with only one year on A2. -/
def riderNovice : Applicant := { rider with yearsOnA2 := 1 }
/-- A 17-year-old in State 2, which lowered B to 17. -/
def youngDriver : Applicant := { age := 17, residence := { personalPlace := 2 } }
/-- A 21-year-old holding B, applying for C in State 1. -/
def truckDriver : Applicant := { age := 21, held := [.B], residence := { personalPlace := 1 } }
/-- The truck driver, whose licence was suspended in State 3. -/
def suspended : Applicant := { truckDriver with restrictedElsewhere := true }

#guard mayIssue defaultAges {} 1 rider .A
#guard !mayIssue defaultAges {} 1 riderNovice .A
#guard !mayIssue defaultAges {} 1 youngDriver .B
#guard mayIssue { b := 17 } {} 2 youngDriver .B
#guard ({ b := 17 } : AgeOptions).valid
#guard !({ b := 16 } : AgeOptions).valid
#guard ({ a1 := 17, a2 := 19 } : AgeOptions).valid
#guard !({ a1 := 17 } : AgeOptions).valid
#guard mayIssue defaultAges {} 1 truckDriver .C
-- Art. 4(7): an 18-year-old with the CPC age of 18 may be issued C.
#guard mayIssue defaultAges {} 1 { truckDriver with age := 18, cpcAge := some 18 } .C
#guard !mayIssue defaultAges {} 1 { truckDriver with age := 18 } .C
#guard !mayIssue defaultAges {} 2 truckDriver .C
#guard !mayIssue defaultAges {} 1 suspended .C
-- Art. 4(6): fire brigade drivers for C from 18; Art. 4(7): CPC age 18 for C.
#guard effectiveMinAge defaultAges none .fireOrPublicOrder .C == 18
#guard effectiveMinAge defaultAges none .none .C == 21
#guard effectiveMinAge defaultAges (some 18) .none .C == 18
#guard effectiveMinAge defaultAges (some 21) .none .D == 21
#guard effectiveMinAge defaultAges (some 21) .none .B == 18

/-! ## Validity (Art. 7(2) and (3)) -/

#guard validityYears {} .B == 10
#guard validityYears { groupOneYears := 15 } .A == 15
#guard validityYears { groupOneYears := 15 } .CE == 5
#guard !({ groupOneYears := 20 } : ValidityPolicy).valid
#guard expiry ⟨2026, 12, 11⟩ 10 == ⟨2036, 12, 11⟩
#guard expiry ⟨2024, 2, 29⟩ 5 == ⟨2029, 2, 28⟩
#guard shorteningAllowed {} .C .noviceFirstCD 21 false 3
#guard !shorteningAllowed {} .B .noviceFirstCD 21 false 3
#guard !shorteningAllowed {} .B .age50 49 true 5
#guard shorteningAllowed {} .B .age50 55 true 5
#guard !shorteningAllowed {} .B .age50 55 false 5
#guard hasValidityPeriod ⟨2013, 1, 19⟩ && !hasValidityPeriod ⟨2012, 6, 1⟩
-- Art. 2(2): moved to State 2 on 1 March 2026, renewal possible from 1 March 2028.
#guard hostRenewalFrom ⟨2026, 3, 1⟩ == ⟨2028, 3, 1⟩

/-! ## Normal residence (Art. 12) -/

/-- Lives in State 1, works in State 2 for 220 days, goes home every weekend. -/
def commuter : Residence :=
  { personalPlace := 1, occupationalPlace := some 2, daysAtPersonal := 145,
    daysAtOccupational := 220, returnsRegularly := true }
/-- The same person, no longer returning home. -/
def expatriate : Residence := { commuter with returnsRegularly := false }
/-- A student from State 1 at a university in State 3 for 250 days. -/
def student : Residence :=
  { personalPlace := 1, occupationalPlace := some 3, daysAtPersonal := 115,
    daysAtOccupational := 250, studying := true }

#guard normalResidence commuter == some 1
#guard normalResidence expatriate == some 2
#guard normalResidence student == some 1
#guard normalResidence { personalPlace := 1, daysAtPersonal := 100 } == none
-- Art. 7(1)(e): six months of study suffice for issue.
#guard competentState 3 student 6
#guard !competentState 3 student 5

/-! ## Mutual recognition (Arts. 2, 4(6), 11(4)) -/

/-- A B licence issued by State 2 at 17, valid until 2036. -/
def licence17 : Licence := { issuer := 2, categories := [.B], expires := some ⟨2036, 1, 1⟩ }

#guard recognised licence17 2 ⟨2026, 12, 11⟩ 17 none false .B
#guard !recognised licence17 1 ⟨2026, 12, 11⟩ 17 none false .B
#guard recognised licence17 1 ⟨2027, 12, 11⟩ 18 none false .B
#guard recognised licence17 1 ⟨2027, 12, 11⟩ 18 none false .AM
#guard !recognised licence17 1 ⟨2027, 12, 11⟩ 18 none true .B
#guard !recognised licence17 1 ⟨2036, 1, 2⟩ 27 none false .B

-- Art. 4(3)(c)(i): an A licence obtained at 20 by progressive access is recognised abroad at 21.
#guard recognised { issuer := 1, categories := [.A] } 2 ⟨2026, 12, 11⟩ 21 none false .A
-- Art. 4(7): a C licence issued at 18 under the CPC age is recognised abroad.
#guard recognised { issuer := 1, categories := [.B, .C] } 2 ⟨2026, 12, 11⟩ 18 (some 18) false .C
#guard !recognised { issuer := 1, categories := [.B, .C] } 2 ⟨2026, 12, 11⟩ 18 none false .C
-- Art. 6(2)(b): CE and D together give DE.
#guard recognised { issuer := 1, categories := [.B, .CE, .D] } 2 ⟨2026, 12, 11⟩ 30 none false .DE
#guard !recognised { issuer := 1, categories := [.B, .CE] } 2 ⟨2026, 12, 11⟩ 30 none false .DE

/-! ## National equivalences (Art. 6(3), (4)) -/

/-- A 4 200 kg electric van. -/
def eVan : Vehicle := { kind := .motorVehicle, maxMassKg := 4200, passengers := 2 }

#guard altFuelOption ⟨2026, 12, 11⟩ eVan 2 true
#guard !altFuelOption ⟨2027, 11, 26⟩ eVan 2 true
#guard !altFuelOption ⟨2026, 12, 11⟩ eVan 1 true
#guard bHeavyTricycleOption 21 && !bHeavyTricycleOption 20
#guard !socialMinibusOption minibus 30 5 true
#guard socialMinibusOption { minibus with maxMassKg := 3500 } 30 5 true

end EuLaw.Transport.DrivingLicencesTests
