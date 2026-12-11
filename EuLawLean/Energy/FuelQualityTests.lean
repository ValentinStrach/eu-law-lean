import EuLawLean.Energy.FuelQuality

/-!
# Directive 98/70/EC (fuel quality): tests

Worked cases for `FuelQuality.lean`. Units as in the module: tenths for octane numbers and
percentages, 0,01 kPa for vapour pressure, 0,1 mg/kg for sulphur, mg/l for lead and manganese.
Time limits follow Regulation 1182/71 with no public holidays unless stated.
-/

namespace EuLaw.Energy.FuelQualityTests

open EuLaw.Time EuLaw.Institutions EuLaw.Energy.FuelQuality

/-! ## Key dates and definitions -/

#guard entryIntoForce == ⟨1998, 12, 28⟩
#guard transpositionDeadline == ⟨1999, 7, 1⟩ && applicationDate == ⟨2000, 1, 1⟩
#guard lowSummerTemperature .finland && lowSummerTemperature .ireland
#guard !lowSummerTemperature .germany && !lowSummerTemperature .italy
#guard OutermostRegion.canaryIslands.memberState == .spain
#guard OutermostRegion.madeira.memberState == .portugal
#guard petrolCN.length == 5 && gasOilCN.contains "2710 19 45"

/-! ## Annex III waiver -/

#guard vapourWaiver 0 == 0
#guard vapourWaiver 10 == 370
#guard vapourWaiver 50 == 800
#guard vapourWaiver 100 == 780
-- 6,5 % bioethanol: between 8,0 (6 %) and 7,9 (7 %), so 7,95 kPa.
#guard vapourWaiver 65 == 795
-- 2,3 % bioethanol: 6,0 + 0,3 x 1,2 = 6,36 kPa.
#guard vapourWaiver 23 == 636

/-! ## Petrol -/

-- A premium E10 petrol in July in Germany (no derogation): 59 kPa, 9,8 % ethanol, 3,6 % oxygen.
/-- Annex I: premium E10 petrol fixture. -/
def e10 : Petrol :=
  { ron := 953, mon := 853, vapourPressure := 5900, evap100 := 520, evap150 := 850,
    olefins := 110, aromatics := 320, benzene := 7, oxygen := 36, methanol := 0, ethanol := 98,
    isoPropyl := 0, tertButyl := 0, isoButyl := 0, ethers := 50, otherOxygenates := 0,
    sulphur := 60, lead := 1 }

/-- Art. 3(2): Germany in summer, no derogation. -/
def germanySummer : PetrolContext :=
  { state := .germany, regularGrade := false, summer := true, derogation := .none,
    ethanolIsBiofuel := true }

/-- Annex I, note 4: Germany outside the summer period. -/
def germanyWinter : PetrolContext := { germanySummer with summer := false }

/-- Art. 3(4): Finland in summer with the 70 kPa derogation. -/
def finlandSummer : PetrolContext :=
  { state := .finland, regularGrade := false, summer := true, derogation := .lowTemperature,
    ethanolIsBiofuel := true }

/-- Art. 3(4): a non-listed Member State claiming the 70 kPa derogation. -/
def germanyClaimsLowTemp : PetrolContext := { germanySummer with derogation := .lowTemperature }

#guard petrolCompliant germanySummer e10
#guard meetsLimits annexI e10
-- The same petrol at 65 kPa fails in German summer, passes in German winter and in Finland
-- with the 70 kPa derogation; Germany cannot use the low-temperature derogation.
/-- Art. 3(4): the E10 fixture at 65 kPa. -/
def e10Volatile : Petrol := { e10 with vapourPressure := 6500 }
#guard !petrolCompliant germanySummer e10Volatile
#guard petrolCompliant germanyWinter e10Volatile
#guard petrolCompliant finlandSummer e10Volatile
#guard !petrolCompliant germanyClaimsLowTemp e10Volatile
-- 11 % ethanol or 12 mg/kg sulphur fails Annex I.
#guard !petrolCompliant germanySummer { e10 with ethanol := 110 }
#guard !petrolCompliant germanySummer { e10 with sulphur := 120 }
-- Regular grade (RON 91, MON 81) only where permitted.
/-- Annex I, note 3: regular grade petrol fixture. -/
def regular : Petrol := { e10 with ron := 915, mon := 820 }
#guard !petrolCompliant germanySummer regular
#guard petrolCompliant { germanySummer with regularGrade := true } regular

-- Ethanol derogation in Spain: E5 with biofuel ethanol at 67 kPa passes (60 + 8,0); with
-- fossil ethanol it fails; at 69 kPa it fails.
/-- Art. 3(4), second subparagraph: Spain with the ethanol derogation. -/
def spainWaiver : PetrolContext :=
  { state := .spain, regularGrade := false, summer := true, derogation := .ethanolWaiver,
    ethanolIsBiofuel := true }
#guard petrolCompliant spainWaiver e5Sample
#guard !petrolCompliant { spainWaiver with ethanolIsBiofuel := false } e5Sample
#guard !petrolCompliant spainWaiver { e5Sample with vapourPressure := 6900 }
#guard maxSummerVapour spainWaiver 100 == 6780

-- Protection grade (E5) and its obligation.
#guard protectionGrade e5Sample && !protectionGrade e10
#guard protectionGradeRequired 2013 false && !protectionGradeRequired 2026 false
#guard protectionGradeRequired 2026 true

-- Leaded petrol for vintage cars: 0,1 g/l, 2 000 litres out of 10 million (0,02 %).
#guard leadedPermitted 100 2000 10000000 true true
#guard !leadedPermitted 100 4000 10000000 true true
#guard !leadedPermitted 200 2000 10000000 true true

-- Summer periods: Germany 1 May to 30 September; Finland 1 June to 31 August.
/-- Annex I, note 4: a German summer period. -/
def deSummer : SummerPeriod := ⟨⟨2026, 5, 1⟩, ⟨2026, 9, 30⟩⟩
/-- Annex I, note 4: a Finnish summer period. -/
def fiSummer : SummerPeriod := ⟨⟨2026, 6, 1⟩, ⟨2026, 8, 31⟩⟩
#guard deSummer.valid false 2026 && fiSummer.valid true 2026
#guard !fiSummer.valid false 2026
#guard deSummer.contains ⟨2026, 7, 15⟩ && !deSummer.contains ⟨2026, 10, 1⟩

-- Derogation notified with all information on 15 January 2026: no objection by 15 July 2026,
-- so it may be applied from 16 July 2026.
#guard derogationApplicableFrom [] ⟨2026, 1, 15⟩ == ⟨2026, 7, 16⟩

/-! ## Diesel and gas oils -/

/-- Art. 4(1): B7 diesel fixture. -/
def b7 : Diesel := { cetane := 525, density := 8320, t95 := 3550, pah := 35, sulphur := 80, fame := 65 }

#guard dieselMeets annexII b7 && isB7 b7
#guard dieselMeets annexII b10Sample && !isB7 b10Sample
#guard !dieselMeets annexII { b7 with fame := 120 }
#guard !dieselMeets annexII { b7 with sulphur := 110 }
#guard !dieselMeets annexII { b7 with cetane := 500 }
#guard gasOilCompliant 100 && !gasOilCompliant 101
#guard otherLiquidFuelAllowed .recreationalCraft 90 && !otherLiquidFuelAllowed .inlandWaterwayVessel 150

/-! ## Art. 7: exceptional supply disruption -/

-- Three months of 15 mg/kg sulphur from 1 March 2026.
/-- Art. 7: a three-month authorisation of 15 mg/kg sulphur. -/
def auth : Art7Authorisation :=
  { start := ⟨2026, 3, 1⟩, months := 3, limits := { annexII with maxSulphur := 150 } }
/-- Art. 7: diesel with 14 mg/kg sulphur. -/
def highSulphur : Diesel := { b7 with sulphur := 140 }

#guard auth.lawful
#guard dieselMeets (effectiveDieselLimits (some auth) ⟨2026, 4, 15⟩) highSulphur
#guard !dieselMeets (effectiveDieselLimits (some auth) ⟨2026, 6, 1⟩) highSulphur
#guard !(({ auth with months := 7 } : Art7Authorisation).lawful)
#guard !(({ auth with limits := { annexII with maxSulphur := 80 } } : Art7Authorisation).lawful)
-- Notified on Friday 6 March 2026: referral by Monday 6 April 2026; a referral on that day
-- leaves the Council until Wednesday 6 May 2026.
#guard councilReferralDeadline [] ⟨2026, 3, 6⟩ == ⟨2026, 4, 6⟩
#guard councilDecisionDeadline [] ⟨2026, 4, 6⟩ == ⟨2026, 5, 6⟩

/-! ## Arts. 5 and 6 -/

#guard !measurePermitted .banCompliantFuel
#guard measurePermitted .nonEnvironmentalRequirement
#guard measurePermitted (.biofuelQuota true) && !measurePermitted (.biofuelQuota false)
#guard !measurePermitted (.stricterSpecInArea false)
#guard art6Grounds true true && !art6Grounds true false
-- Commission information on 2 February 2026: comments until 2 April 2026, decision by 2 July.
#guard art6CommentsEnd [] ⟨2026, 2, 2⟩ == ⟨2026, 4, 2⟩
#guard art6DecisionDeadline [] ⟨2026, 4, 2⟩ == ⟨2026, 7, 2⟩

/-! ## Arts. 8 to 10a -/

#guard qualityReportDeadline 2025 == ⟨2026, 8, 31⟩
#guard !mmtOk ⟨2026, 1, 1⟩ 3 && mmtOk ⟨2013, 6, 1⟩ 3 && mmtOk ⟨2010, 6, 1⟩ 20
#guard metallicLabel true == some "Contains metallic additives" && metallicLabel false == none
#guard commissionReport 0 == ⟨2012, 12, 31⟩ && commissionReport 5 == ⟨2027, 12, 31⟩
#guard objectionPeriodEnd [] ⟨2026, 1, 20⟩ false == ⟨2026, 3, 20⟩
#guard objectionPeriodEnd [] ⟨2026, 1, 20⟩ true == ⟨2026, 5, 20⟩
#guard adaptationLawful annexI annexI && !adaptationLawful annexI { annexI with maxSulphur := 50 }

end EuLaw.Energy.FuelQualityTests
