import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Climate.CarCO2

/-!
# Regulation (EU) 2019/1242: CO2 emission performance standards for new heavy-duty vehicles

ELI: http://data.europa.eu/eli/reg/2019/1242/oj (OJ L 198, 25.7.2019, p. 202)

Source: consolidated version 02019R1242-20260910 (10 September 2026), retrieved from CELLAR on
11 December 2026. It incorporates Regulation (EU) 2024/1610 (M1: 45 %, 65 % and 90 % targets,
urban bus mandate, trailers), Delegated Regulation (EU) 2025/1045 (M2: the table of Annex I
point 4.3.1), Regulation (EU) 2026/1046 of 29 April 2026 (M3: credits in 2025 to 2029 measured
against the 2025 trajectory, Art. 7(1)(a) and Annex I point 5.2) and Delegated Regulation
(EU) 2026/1282 of 12 June 2026 (M4: Annexes IV and V, reporting only, not modelled). CELLAR
records no amending act after 2026/1282. Pending proposals were not checked against their text;
none is modelled. CELLAR links one judgment to the act, C-541/20 (Mobility Package), which only
quotes recital 2; no judgment is cited for a rule here.

## Checked figures and rules

* Art. 2(1), (2): heavy-duty vehicles are new vehicles of categories M2, M3, N1, N2, N3 (N only
  if outside Regulation (EU) 2019/631), O3 and O4; a vehicle is new in the reporting period of
  its first registration in the Union; a registration outside the Union less than three months
  earlier is ignored; a first registration of at most one month for the sole purpose of export
  is outside the Regulation.
* Art. 3(3): the reporting period of year Y runs from 1 July Y to 30 June Y+1.
* Art. 3(11), (12), (25): zero-emission vehicle (at most 3 g CO2/tkm or 1 g CO2/pkm under
  Regulation 2017/2400), low-emission vehicle (less than half the reference emissions of its
  sub-group), EHC lorry (N3, at least three axles, at least 400 kW, combination TPMLM above 60 t).
* Art. 3a(1): the Union fleet average is reduced, compared with the reporting period of 2019, by
  15 % (nine sub-groups 4-UD to 10-LH, 2025 to 2029), 45 % (all but vocational, 2030 to 2034),
  65 % (2035 to 2039) and 90 % (from 2040). Art. 3a(4), (5): opt-in for Art. 2(3)(b) vehicles of
  Regulation 2018/858, exclusion of civil protection, fire, public order and emergency medical
  vehicles flagged by a Member State, and of armed services vehicles not reported.
* Annex I point 4.3.1 (as replaced by Delegated Regulation 2025/1045): the per-sub-group factors
  rf are 15 % (nine sub-groups, 2025 to 2029), 43 % (2030 to 2034; 0 for vocational vehicles),
  64 % (2035 to 2039) and 90 % (from 2040); trailers 7,5 % and semi-trailers 10 % from 2030.
* Art. 3d(1), Annex I point 4.3.2: urban buses (31-LF, 31-L1, 31-DD, 33-LF, 33-L1, 33-DD, 35-FE,
  39-FE) must be 90 % zero-emission from 2030 and 100 % from 2035.
* Art. 3e(2), (3): at least two procurement criteria, one of them on security of supply (points
  (a) to (d)); a security-of-supply award criterion weighs 15 to 40 %.
* Art. 5(4), Annex I point 2.3.2: for 2025 to 2029, ZLEV = 1 - (y - 0,02), kept between 0,97 and
  1; Vout is capped at 0,035 of Vtotal; ZLEV = 1 where Vin/Vtotal is below 0,0075. Point 2.3.3:
  ZLEV = 1 from 2030.
* Annex I point 3.2: reference periods 2019 (4-UD to 10-LH), 2021 (1, 2, 3, 11, 12, 16), 2025
  (all others).
* Art. 6, Annex I point 4.1: the specific target is the sum over sub-groups of
  share x MPW x (1 - rf) x rCO2 (and (1 - zevM) for urban buses).
* Art. 6a(1): transfers need a joint request; non-zero-emission vehicles only within a group of
  connected manufacturers; zero-emission vehicles to an unconnected manufacturer up to 5 % of its
  new heavy-duty vehicles.
* Art. 6b: fewer than 100 new vehicles sets average and target to 0, unless the manufacturer
  asks, asks for a transfer, or belongs to a group registering more than 100 (or including such
  a manufacturer).
* Art. 7(1), (2), Annex I points 5.1, 5.3: credits are (trajectory - average) x V, debts
  (average - target) x V, each if positive; from 2025 to 2029 credits are measured against the
  2025 trajectory (Regulation 2026/1046); credits acquired 2019 to 2039, those of 2019 to 2024
  usable for 2025 only; debts acquired 2025 to 2039, limited to 5 % x target x V; debts cleared
  in 2029, 2034 and 2039; credits usable during the 7 following reporting periods. Linear
  trajectory factors RET between the knots {rY, 2025, 2030, 2035, 2040}.
* Art. 8(1), (2): excess emissions where net debts exceed the debt limit (2025 to 2028, 2030 to
  2033, 2035 to 2038), where they are positive (2029, 2034, 2039, 2040), or where the average
  exceeds the target (from 2041); premium EUR 4 250 per g CO2/tkm of excess emissions.
* Art. 9(2): deviations changing a value by less than 0,1 % need not be taken into account.
* Art. 13f(1): administrative fines of at most EUR 30 000 per vehicle concerned.
* Arts. 3b, 3c, 15: reports by 30 June 2025, 30 June 2027, 31 December 2025 (fuels) and
  31 December 2027 (review). Art. 21: entry into force on 14 August 2019.

Corrections to the brief: Art. 3a(1) gives 15 / 45 / 65 / 90 %, but the sub-group factors of
Annex I point 4.3.1 are 15 / 43 / 64 / 90 % (`subgroup_below_fleet_2030`); the urban bus mandate
is in Art. 3d, not Art. 3a(2); Art. 8(1) has one premium of EUR 4 250 per g CO2/tkm from 2025 with
no higher rate from 2030.

## Assumptions

* Emissions are in mg CO2/tkm, reduction factors in basis points, weights (share x MPW) in parts
  per million, money in cents; each formula rounds down once, at the end.
* Coaches stand also for their primary vehicles (rfp = rf in point 4.3.1); Art. 7b and the pv
  shares are not modelled.
* RET for 2040 (no upper knot exists) is read as 1 - rf of 2040.
* The formulas of Annex I points 5.4, 6 and 6.1 and the definition of ET2025 are images missing
  from the extracted text: the excess emissions of 2025 to 2040 are an input to the premium; the
  net debt helper sums the debts since the last clearing year and the credits still usable,
  without tracking credits already used.
* "Less than three months before" is read with calendar months (`Date.addMonths`); "between
  15 to 40 %" includes both ends.
* The list under Art. 11(1) on 30 April of year Y+2 covers the reporting period of year Y.

Not modelled: the VECTO-based specific emissions, mission profile weights, payloads and mileages
(Annex I points 2.1, 2.2, 2.4 to 2.6), the 2019-2024 ZLEV formula (point 2.3.1), the < 50
vehicles rule of point 3.2.1, Annexes II to VI, Arts. 10, 12 to 14, 16 to 20.
Art. 18 inserts Arts. 5b and 5c into Regulation (EC) No 595/2009.
-/

namespace EuLaw.Climate.HeavyDutyCO2

open EuLaw.Time

/-! ## Scope and definitions (Arts. 2 and 3) -/

/-- Art. 2(1): vehicle categories of Regulation (EU) 2018/858 relevant to the scope. -/
inductive VehicleCategory where
  | M1 | M2 | M3 | N1 | N2 | N3 | O1 | O2 | O3 | O4
  deriving DecidableEq, Repr

/-- Art. 2(1), first subparagraph: a heavy-duty vehicle is of category M2, M3, O3, O4, or N1, N2,
    N3 provided it does not fall under Regulation (EU) 2019/631 (`underCarCO2`). -/
def isHeavyDuty (c : VehicleCategory) (underCarCO2 : Bool) : Bool :=
  match c with
  | .M2 | .M3 | .O3 | .O4 => true
  | .N1 | .N2 | .N3 => !underCarCO2
  | .M1 | .O1 | .O2 => false

/-- Art. 2(1), second subparagraph: heavy-duty motor vehicles are those of points (a) and (b). -/
def isHeavyDutyMotor (c : VehicleCategory) (underCarCO2 : Bool) : Bool :=
  match c with
  | .M2 | .M3 => true
  | .N1 | .N2 | .N3 => !underCarCO2
  | .M1 | .O1 | .O2 | .O3 | .O4 => false

/-- Art. 2(1)(b): an N vehicle covered by Regulation (EU) 2019/631 (cars and vans) is never a
    heavy-duty vehicle: the two Regulations do not overlap. -/
theorem carCO2_excluded (c : VehicleCategory) (hc : c = .N1 ∨ c = .N2 ∨ c = .N3) :
    isHeavyDuty c true = false := by
  rcases hc with h | h | h <;> subst h <;> rfl

/-- Art. 2(1): every heavy-duty motor vehicle is a heavy-duty vehicle. -/
theorem motor_isHeavyDuty (c : VehicleCategory) (u : Bool) (h : isHeavyDutyMotor c u = true) :
    isHeavyDuty c u = true := by
  cases c <;> simp_all [isHeavyDutyMotor, isHeavyDuty]

/-- Art. 3(3): the year Y of the reporting period (1 July Y to 30 June Y+1) containing `d`. -/
def reportingYear (d : Date) : Nat := if 7 ≤ d.month then d.year else d.year - 1

/-- Art. 3(3): 1 July Y opens the reporting period of year Y. -/
theorem reportingYear_start (y : Nat) : reportingYear ⟨y, 7, 1⟩ = y := by
  simp [reportingYear]

/-- Art. 3(3): 30 June Y+1 closes the reporting period of year Y. -/
theorem reportingYear_end (y : Nat) : reportingYear ⟨y + 1, 6, 30⟩ = y := by
  simp [reportingYear]

/-- Art. 2(2): data on the first registration of a vehicle in the Union. -/
structure Registration where
  /-- Date of the first registration in the Union. -/
  firstEU : Date
  /-- Date of a previous registration outside the Union, if any. -/
  prevOutside : Option Date
  /-- The registration is made for the sole purpose of transfer to a third country. -/
  soleExportPurpose : Bool
  /-- End of the first registration, if it was limited in time. -/
  registrationEnd : Option Date
  deriving Repr

/-- Art. 2(2), third subparagraph: a first registration for at most one month for the sole
    purpose of transfer outside the Union. -/
def exportRegistration (r : Registration) : Bool :=
  r.soleExportPurpose &&
    match r.registrationEnd with
    | some e => decide (e ≤ r.firstEU.addMonths 1)
    | none => false

/-- Art. 2(2), first and second subparagraphs: the vehicle is new in the reporting period of year
    `y`: first registered in the Union in that period and not previously registered outside the
    Union, ignoring a registration outside the Union less than three months earlier. -/
def isNew (r : Registration) (y : Nat) : Bool :=
  reportingYear r.firstEU == y && !exportRegistration r &&
    match r.prevOutside with
    | none => true
    | some p => decide (r.firstEU < p.addMonths 3)

/-- Art. 3(11)(a): zero-emission heavy-duty motor vehicle under Regulation 2017/2400: no internal
    combustion engine, or at most 3 g CO2/tkm (goods) or 1 g CO2/pkm (passengers); `mgPerUnit` is
    in mg per tkm or pkm. -/
def isZeroEmission (hasICE passenger : Bool) (mgPerUnit : Nat) : Bool :=
  !hasICE || (if passenger then mgPerUnit ≤ 1000 else mgPerUnit ≤ 3000)

/-- Art. 3(12): low-emission heavy-duty vehicle: not zero-emission, with specific emissions below
    half of the reference CO2 emissions of its sub-group. -/
def isLowEmission (zeroEmission : Bool) (specific reference : Nat) : Bool :=
  !zeroEmission && decide (2 * specific < reference)

/-- Art. 3(25): extra heavy combination (EHC) lorry: N3, at least three axles, at least 400 kW,
    combination TPMLM above 60 tonnes. -/
def isEHC (c : VehicleCategory) (axles kW tpmlmKg : Nat) : Bool :=
  c == .N3 && decide (3 ≤ axles) && decide (400 ≤ kW) && decide (60000 < tpmlmKg)

/-- Art. 3a(4), (5): inputs on exemptions from the reduction targets. -/
structure Exemptions where
  /-- Special purpose, off-road or off-road special purpose vehicle (Art. 3a(1)). -/
  specialOrOffRoad : Bool
  /-- Vehicle under Art. 2(3), first subparagraph, point (b), of Regulation (EU) 2018/858. -/
  art2_3b : Bool
  /-- The manufacturer chose to include it (Art. 3a(4)). -/
  optIn : Bool
  /-- Registered for civil protection, fire, public order or urgent medical care services. -/
  emergency : Bool
  /-- The Member State indicated it in the registration and reporting process. -/
  memberStateIndicates : Bool
  /-- Registered for armed services. -/
  armed : Bool
  /-- The Member State decided not to report it. -/
  notReported : Bool
  deriving Repr

/-- Art. 3a(1), (4), (5): the vehicle counts for the CO2 emissions reduction targets. -/
def subjectToTargets (e : Exemptions) : Bool :=
  !e.specialOrOffRoad && (!e.art2_3b || e.optIn) &&
    !(!e.art2_3b && e.emergency && e.memberStateIndicates) && !(e.armed && e.notReported)

/-! ## Targets (Arts. 3a and 3d, Annex I points 3.2 and 4.3) -/

/-- Art. 3a(1): the reduction of the Union fleet average, in percent of the reporting period of
    2019, applying in the reporting period of year `y`. -/
def fleetReductionPct (y : Nat) : Nat :=
  if y < 2025 then 0
  else if y < 2030 then 15
  else if y < 2035 then 45
  else if y < 2040 then 65
  else 90

/-- Art. 3a(1): the fleet-wide targets never decrease over time. -/
theorem fleetReductionPct_mono {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    fleetReductionPct y₁ ≤ fleetReductionPct y₂ := by
  simp only [fleetReductionPct]
  repeat' split
  all_goals omega

/-- Art. 3a(1)(d): the reduction never exceeds 90 %. -/
theorem fleetReductionPct_le_90 (y : Nat) : fleetReductionPct y ≤ 90 := by
  simp only [fleetReductionPct]
  repeat' split
  all_goals omega

/-- Art. 3a(1) of this Regulation and Art. 1(4) to (5a) of Regulation (EU) 2019/631: at no time
    is the heavy-duty fleet reduction larger than the van reduction (15 % both from 2025; 45 %
    against 50 % from 2030; 65 and 90 % against 100 % from 2035). -/
theorem fleet_le_vans (y : Nat) :
    fleetReductionPct y ≤ EuLaw.Climate.CarCO2.reductionPct .lightCommercial y := by
  simp only [fleetReductionPct, EuLaw.Climate.CarCO2.reductionPct, EuLaw.Climate.CarCO2.pct2030]
  repeat' split
  all_goals omega

/-- Annex I point 4.3.1 (and 4.3.2 for urban buses): the rows of the table of reduction
    factors. -/
inductive SubGroupClass where
  /-- Medium lorries 53, 54. -/
  | mediumLorry
  /-- Heavy lorries above 7,4 t: 1s, 1, 2, 3. -/
  | heavyLorry
  /-- Heavy lorries above 16 t with 4 x 2 and 6 x 4 axles: 4-UD to 10-LH. -/
  | regularHeavyLorry
  /-- Heavy lorries above 16 t with special axle configurations, including EHC. -/
  | specialAxleLorry
  /-- Vocational vehicles. -/
  | vocational
  /-- Coaches and interurban buses (and their primary vehicles). -/
  | coach
  /-- Trailers. -/
  | trailer
  /-- Semi-trailers. -/
  | semiTrailer
  /-- Urban buses (Art. 3d). -/
  | urbanBus
  deriving DecidableEq, Repr

/-- Annex I point 4.3.1: all rows of the table. -/
def SubGroupClass.all : List SubGroupClass :=
  [.mediumLorry, .heavyLorry, .regularHeavyLorry, .specialAxleLorry, .vocational, .coach,
   .trailer, .semiTrailer, .urbanBus]

/-- Annex I point 4.3.1: the factor for 2025 to 2029, in basis points. -/
def r2025 : SubGroupClass → Nat
  | .mediumLorry => 0 | .heavyLorry => 0 | .regularHeavyLorry => 1500
  | .specialAxleLorry => 0 | .vocational => 0 | .coach => 0
  | .trailer => 0 | .semiTrailer => 0 | .urbanBus => 0

/-- Annex I points 4.3.1, 4.3.2: the factor for 2030 to 2034, in basis points (urban buses:
    the zero-emission mandate). -/
def r2030 : SubGroupClass → Nat
  | .mediumLorry => 4300 | .heavyLorry => 4300 | .regularHeavyLorry => 4300
  | .specialAxleLorry => 4300 | .vocational => 0 | .coach => 4300
  | .trailer => 750 | .semiTrailer => 1000 | .urbanBus => 9000

/-- Annex I points 4.3.1, 4.3.2: the factor for 2035 to 2039, in basis points. -/
def r2035 : SubGroupClass → Nat
  | .mediumLorry => 6400 | .heavyLorry => 6400 | .regularHeavyLorry => 6400
  | .specialAxleLorry => 6400 | .vocational => 6400 | .coach => 6400
  | .trailer => 750 | .semiTrailer => 1000 | .urbanBus => 10000

/-- Annex I points 4.3.1, 4.3.2: the factor from 2040, in basis points. -/
def r2040 : SubGroupClass → Nat
  | .mediumLorry => 9000 | .heavyLorry => 9000 | .regularHeavyLorry => 9000
  | .specialAxleLorry => 9000 | .vocational => 9000 | .coach => 9000
  | .trailer => 750 | .semiTrailer => 1000 | .urbanBus => 10000

/-- Annex I point 4.3: the reduction factor rf (point 4.3.1) or, for urban buses, the
    zero-emission mandate zevM (point 4.3.2), in basis points, for the reporting period of year
    `y`; 0 before 2025 (last sentence of point 4.3.1). -/
def reductionBp (c : SubGroupClass) (y : Nat) : Nat :=
  if y < 2025 then 0
  else if y < 2030 then r2025 c
  else if y < 2035 then r2030 c
  else if y < 2040 then r2035 c
  else r2040 c

/-- Art. 3d(1), Annex I point 4.3.2: the minimum share of zero-emission urban buses, in basis
    points. -/
def zevMBp (y : Nat) : Nat := reductionBp .urbanBus y

/-- Art. 3a(1), Annex I point 4.3: every sub-group factor is non-decreasing over time. -/
theorem reductionBp_mono (c : SubGroupClass) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    reductionBp c y₁ ≤ reductionBp c y₂ := by
  cases c <;> simp only [reductionBp, r2025, r2030, r2035, r2040] <;> repeat' split
  all_goals omega

/-- Annex I point 4.3: every factor is at most 100 %. -/
theorem reductionBp_le (c : SubGroupClass) (y : Nat) : reductionBp c y ≤ 10000 := by
  cases c <;> simp only [reductionBp, r2025, r2030, r2035, r2040] <;> repeat' split
  all_goals omega

/-- Art. 3d(1), Annex I point 4.3.2: 90 % zero-emission urban buses from 2030 to 2034. -/
theorem urbanBus_2030 (y : Nat) (h1 : 2030 ≤ y) (h2 : y < 2035) : zevMBp y = 9000 := by
  simp only [zevMBp, reductionBp, r2030]
  repeat' split
  all_goals omega

/-- Art. 3d(1), Annex I point 4.3.2: all new urban buses are zero-emission from 2035. -/
theorem urbanBus_from_2035 (y : Nat) (h : 2035 ≤ y) : zevMBp y = 10000 := by
  simp only [zevMBp, reductionBp, r2035, r2040]
  repeat' split
  all_goals omega

/-- Art. 3a(1), Annex I point 4.3.1: no sub-group factor other than the urban bus mandate exceeds
    the fleet-wide reduction of the same period. -/
theorem subgroup_le_fleet (c : SubGroupClass) (hc : c ≠ .urbanBus) (y : Nat) :
    reductionBp c y ≤ fleetReductionPct y * 100 := by
  cases c
  case urbanBus => exact absurd rfl hc
  all_goals (simp only [reductionBp, fleetReductionPct, r2025, r2030, r2035, r2040]; repeat' split)
  all_goals omega

/-- Art. 3a(1)(b), Annex I point 4.3.1: in 2030 the lorry factor (43 %) is below the fleet-wide
    45 %; the difference must come from other sub-groups, trailers and urban buses (Art. 3a(2)). -/
theorem subgroup_below_fleet_2030 :
    reductionBp .heavyLorry 2030 < fleetReductionPct 2030 * 100 ∧
    reductionBp .heavyLorry 2035 < fleetReductionPct 2035 * 100 ∧
    reductionBp .heavyLorry 2040 = fleetReductionPct 2040 * 100 := by
  decide

/-- Art. 3a(1)(b), Annex I point 4.3.1: vocational vehicles have no target before 2035. -/
theorem vocational_free_before_2035 (y : Nat) (h : y < 2035) : reductionBp .vocational y = 0 := by
  simp only [reductionBp, r2025, r2030]
  repeat' split
  all_goals omega

/-- Annex I point 4.2, column X = 2025: the nine sub-groups subject to Art. 3a(1)(a). -/
def regularSubGroups : List String :=
  ["4-UD", "4-RD", "4-LH", "5-RD", "5-LH", "9-RD", "9-LH", "10-RD", "10-LH"]

/-- Annex I point 4.3.1: vocational sub-groups. -/
def vocationalSubGroups : List String :=
  ["53v", "1sv", "1v", "2v", "3v", "4v", "5v", "9v", "10v", "11v", "12v", "16v"]

/-- Annex I point 4.3.1: coaches and interurban buses. -/
def coachSubGroups : List String :=
  ["32-C2", "32-C3", "32-DD", "34-C2", "34-C3", "34-DD", "31-L2", "33-L2"]

/-- Art. 3d(1), Annex I point 4.3.2: urban buses. -/
def urbanBusSubGroups : List String :=
  ["31-LF", "31-L1", "31-DD", "33-LF", "33-L1", "33-DD", "35-FE", "39-FE"]

/-- Annex I point 4.3.1: trailers. -/
def trailerSubGroups : List String :=
  ["421", "421v", "422", "422v", "423", "431", "431v", "432", "432v", "433", "611", "612", "611V",
   "612V", "621", "623", "621V", "622", "622V", "623V", "624", "624V", "625", "631", "631v",
   "632", "632v", "633"]

/-- Annex I point 4.3.1: semi-trailers. -/
def semiTrailerSubGroups : List String :=
  ["111", "111V", "112", "112V", "113", "121", "121V", "122", "122V", "123", "123V", "124",
   "124V", "125", "126", "131", "131V", "132", "132V", "133"]

/-- Annex I point 4.3.1: the row of the table to which sub-group `sg` belongs. -/
def classify (sg : String) : Option SubGroupClass :=
  if sg ∈ ["53", "54"] then some .mediumLorry
  else if sg ∈ ["1s", "1", "2", "3"] then some .heavyLorry
  else if sg ∈ regularSubGroups then some .regularHeavyLorry
  else if sg ∈ ["11", "12", "16", "11-EHC", "12-EHC", "16-EHC"] then some .specialAxleLorry
  else if sg ∈ vocationalSubGroups then some .vocational
  else if sg ∈ coachSubGroups then some .coach
  else if sg ∈ urbanBusSubGroups then some .urbanBus
  else if sg ∈ trailerSubGroups then some .trailer
  else if sg ∈ semiTrailerSubGroups then some .semiTrailer
  else none

/-- Annex I point 3.2: the year of the reference period of sub-group `sg`. -/
def referenceYear (sg : String) : Nat :=
  if sg ∈ regularSubGroups then 2019
  else if sg ∈ ["1", "2", "3", "11", "12", "16"] then 2021
  else 2025

/-! ## Specific emissions targets (Art. 6, Annex I point 4.1) -/

/-- Annex I point 4.1: data of a manufacturer for one sub-group. -/
structure SubGroupData where
  /-- Row of the table of point 4.3. -/
  cls : SubGroupClass
  /-- share_sg x MPW_sg, in parts per million. -/
  weightPpm : Nat
  /-- Reference CO2 emissions rCO2_sg (point 3.1.2), in mg CO2/tkm. -/
  rCO2 : Nat
  deriving Repr

/-- Annex I point 4.1: the contribution share x MPW x (1 - rf) x rCO2 (or (1 - zevM) for urban
    buses), unscaled. -/
def contribution (y : Nat) (s : SubGroupData) : Nat :=
  s.weightPpm * s.rCO2 * (10000 - reductionBp s.cls y)

/-- Art. 6, Annex I point 4.1: the specific CO2 emissions target in mg CO2/tkm, rounded down. -/
def specificTarget (y : Nat) (l : List SubGroupData) : Nat :=
  (l.map (contribution y)).sum / 10000000000

/-- Helper for Art. 6: a pointwise bound passes to sums. -/
theorem sum_map_le {α : Type} (l : List α) (f g : α → Nat) (h : ∀ a, f a ≤ g a) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (h a) ih

/-- Art. 6, Annex I point 4.1: for a fixed fleet, the specific target never increases over
    time. -/
theorem specificTarget_antitone (l : List SubGroupData) {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    specificTarget y₂ l ≤ specificTarget y₁ l := by
  unfold specificTarget
  apply Nat.div_le_div_right
  apply sum_map_le
  intro s
  unfold contribution
  apply Nat.mul_le_mul_left
  have := reductionBp_mono s.cls h
  omega

/-- Art. 3d(1), Annex I point 4.1.2 (T(MZE)): from 2035 urban buses contribute nothing to the
    target, so any urban bus with emissions creates a debt. -/
theorem urbanBus_contribution_zero (y w r : Nat) (h : 2035 ≤ y) :
    contribution y ⟨.urbanBus, w, r⟩ = 0 := by
  have := urbanBus_from_2035 y h
  simp only [zevMBp] at this
  simp [contribution, this]

/-! ## Zero- and low-emission factor (Art. 5, Annex I point 2.3) -/

/-- Annex I point 2.3.2: ZLEV = 1 - (y - 0,02), set to 1 above 1 and to 0,97 below 0,97, in
    parts per million, from y in parts per million. -/
def clampZlev (yPpm : Nat) : Nat :=
  if yPpm ≤ 20000 then 1000000
  else if 1000000 - (yPpm - 20000) < 970000 then 970000
  else 1000000 - (yPpm - 20000)

/-- Annex I point 2.3.2: the factor for 2025 to 2029, in parts per million. `vinPpm` is Vin (the
    sum of ZLEVspecific over zero- and low-emission vehicles of the nine sub-groups) times 10^6,
    `vout` the other zero-emission N vehicles, `vtotal` all new N vehicles. -/
def zlev2025Ppm (vinPpm vout vtotal : Nat) : Nat :=
  if vtotal = 0 then 1000000
  else if vinPpm < 7500 * vtotal then 1000000
  else
    clampZlev ((vinPpm + (if vout * 1000000 ≤ 35000 * vtotal then vout * 1000000
      else 35000 * vtotal)) / vtotal)

/-- Annex I points 2.3.2, 2.3.3: the factor of the reporting period of year `y` (from 2025;
    point 2.3.1 for 2019 to 2024 is not modelled). -/
def zlevPpm (y vinPpm vout vtotal : Nat) : Nat :=
  if y < 2030 then zlev2025Ppm vinPpm vout vtotal else 1000000

/-- Art. 5(4): the factor lowers the average by at most 3 %. -/
theorem clampZlev_bounds (yPpm : Nat) : 970000 ≤ clampZlev yPpm ∧ clampZlev yPpm ≤ 1000000 := by
  unfold clampZlev
  repeat' split
  all_goals omega

/-- Art. 5(4), Annex I point 2.3.2: the factor stays between 0,97 and 1. -/
theorem zlev2025_bounds (vinPpm vout vtotal : Nat) :
    970000 ≤ zlev2025Ppm vinPpm vout vtotal ∧ zlev2025Ppm vinPpm vout vtotal ≤ 1000000 := by
  unfold zlev2025Ppm
  split
  · omega
  split
  · omega
  exact clampZlev_bounds _

/-- Annex I point 2.3.2: the clamp is antitone. -/
theorem clampZlev_antitone {a b : Nat} (h : a ≤ b) : clampZlev b ≤ clampZlev a := by
  unfold clampZlev
  repeat' split
  all_goals omega

/-- Art. 5, Annex I point 2.3.2: more zero- and low-emission vehicles never raise the factor. -/
theorem zlev2025_antitone_vin {v₁ v₂ : Nat} (vout vtotal : Nat) (h : v₁ ≤ v₂) :
    zlev2025Ppm v₂ vout vtotal ≤ zlev2025Ppm v₁ vout vtotal := by
  have hb := (zlev2025_bounds v₂ vout vtotal).2
  by_cases h0 : vtotal = 0
  · unfold zlev2025Ppm
    simp [h0]
  by_cases h1 : v₁ < 7500 * vtotal
  · have e : zlev2025Ppm v₁ vout vtotal = 1000000 := by
      unfold zlev2025Ppm
      simp only [h0, h1, ↓reduceIte]
    omega
  · have h2 : ¬ v₂ < 7500 * vtotal := by omega
    unfold zlev2025Ppm
    simp only [h0, h1, h2, ↓reduceIte]
    apply clampZlev_antitone
    apply Nat.div_le_div_right
    omega

/-- Annex I point 2.3.2, last sentence: zero-emission vehicles outside the nine sub-groups bring
    nothing on their own: with Vin = 0 the factor is 1 whatever Vout. -/
theorem vout_alone_no_effect (vout vtotal : Nat) : zlev2025Ppm 0 vout vtotal = 1000000 := by
  unfold zlev2025Ppm
  by_cases h0 : vtotal = 0
  · simp [h0]
  · have h1 : 0 < 7500 * vtotal := by omega
    simp only [h0, h1, ↓reduceIte]

/-- Art. 4, Annex I point 2.7.1: the average specific emissions after the factor, in mg/tkm. -/
def applyZlev (avg zlev : Nat) : Nat := avg * zlev / 1000000

/-- Art. 5(4): the factor reduces the average by at most 3 %. -/
theorem applyZlev_ge (avg vinPpm vout vtotal : Nat) :
    avg * 970000 / 1000000 ≤ applyZlev avg (zlev2025Ppm vinPpm vout vtotal) := by
  unfold applyZlev
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ (zlev2025_bounds vinPpm vout vtotal).1

/-! ## Transfers and small manufacturers (Arts. 6a, 6b) -/

/-- Art. 6a(1): a transfer of vehicles to a receiving manufacturer that registered `total` new
    heavy-duty vehicles; `zevTransferred` is the number of zero-emission vehicles transferred to
    it. -/
def transferAllowed (joint connected zeroEmission : Bool) (zevTransferred total : Nat) : Bool :=
  joint && (connected || (zeroEmission && decide (zevTransferred * 100 ≤ 5 * total)))

/-- Art. 6a(1)(b): vehicles other than zero-emission ones move only within a group. -/
theorem nonZev_needs_group (joint : Bool) (n t : Nat) :
    transferAllowed joint false false n t = false := by
  simp [transferAllowed]

/-- Art. 6a(1)(c): 5 % of 1 000 vehicles allows 50 zero-emission vehicles from outside the group,
    not 51. -/
theorem zev_transfer_cap : transferAllowed true false true 50 1000 = true ∧
    transferAllowed true false true 51 1000 = false := by
  decide

/-- Art. 6b: inputs on the small-volume exemption. -/
structure SmallVolume where
  /-- New heavy-duty vehicles registered by the manufacturer in the reporting period. -/
  registered : Nat
  /-- The manufacturer asked not to be exempted (Art. 6b(3)(a)). -/
  requestsOut : Bool
  /-- The manufacturer asked for a transfer under Art. 6a (Art. 6b(3)(b)). -/
  transferRequest : Bool
  /-- Vehicles registered by its group of connected manufacturers, if any (Art. 6b(3)(c)). -/
  groupRegistered : Option Nat
  /-- Its group includes a manufacturer under Art. 6b(3)(a) or (b). -/
  groupMemberOptedOut : Bool
  deriving Repr

/-- Art. 6b(1), (3): the average specific emissions and the target are set to 0. -/
def smallVolumeExempt (s : SmallVolume) : Bool :=
  decide (s.registered < 100) && !s.requestsOut && !s.transferRequest &&
    !s.groupMemberOptedOut &&
    match s.groupRegistered with
    | some g => decide (g ≤ 100)
    | none => true

/-- Art. 6b(1): exactly 100 vehicles is not "fewer than 100". -/
theorem hundred_not_exempt (s : SmallVolume) (h : s.registered = 100) :
    smallVolumeExempt s = false := by
  simp [smallVolumeExempt, h]

/-- Art. 6b(1), (3)(c): the thresholds do not meet: a manufacturer with 99 vehicles in a group that
    registered exactly 100 is still exempt (the group must register "more than 100"). -/
theorem group_of_hundred_exempt :
    smallVolumeExempt ⟨99, false, false, some 100, false⟩ = true := by
  decide

/-- Art. 6b(3)(a): asking out always removes the exemption. -/
theorem requestsOut_not_exempt (s : SmallVolume) (h : s.requestsOut = true) :
    smallVolumeExempt s = false := by
  simp [smallVolumeExempt, h]

/-! ## Emission credits and debts (Art. 7, Annex I point 5) -/

/-- Art. 7(1)(a): emission credits, (trajectory - average) x V if positive, in mg CO2/tkm times
    vehicles. -/
def credit (trajectory avg v : Nat) : Nat := (trajectory - avg) * v

/-- Art. 7(1)(b): emission debts, (average - target) x V if positive. -/
def debt (avg target v : Nat) : Nat := (avg - target) * v

/-- Art. 7(1)(a), as amended by Regulation (EU) 2026/1046: from 2025 to 2029 the credits are
    measured against the trajectory of 2025; otherwise against the trajectory of the period. -/
def creditTrajectory (y et2025 etY : Nat) : Nat :=
  if 2025 ≤ y ∧ y ≤ 2029 then et2025 else etY

/-- Art. 7(1), second subparagraph: credits are acquired in 2019 to 2039. -/
def creditsAcquired (y : Nat) : Bool := decide (2019 ≤ y ∧ y ≤ 2039)

/-- Art. 7(1), third subparagraph: debts are acquired in 2025 to 2039. -/
def debtsAcquired (y : Nat) : Bool := decide (2025 ≤ y ∧ y ≤ 2039)

/-- Art. 7(1), third subparagraph, Annex I point 5.3: the emission debt limit, 5 % of the target
    times the number of vehicles, rounded down. -/
def debtLimit (target v : Nat) : Nat := target * v * 5 / 100

/-- Art. 7(1), fourth subparagraph: debts are cleared in the reporting periods of 2029, 2034 and
    2039. -/
def clearingYear (y : Nat) : Bool := y == 2029 || y == 2034 || y == 2039

/-- Art. 7(1), second and fourth subparagraphs, Annex I point 6.1: credits acquired in year `acq`
    count in year `y`: those of 2019 to 2024 only in 2025; others in the year acquired and the 7
    following reporting periods. -/
def creditUsable (acq y : Nat) : Bool :=
  if acq ≤ 2024 then y == 2025 else decide (acq ≤ y ∧ y ≤ acq + 7)

/-- Art. 7(1): a manufacturer cannot have both credits and debts when the trajectory is not above
    the target. -/
theorem credit_debt_exclusive (traj target avg v : Nat) (h : traj ≤ target) :
    credit traj avg v = 0 ∨ debt avg target v = 0 := by
  unfold credit debt
  by_cases ha : traj ≤ avg
  · left; rw [Nat.sub_eq_zero_of_le ha]; simp
  · right; rw [Nat.sub_eq_zero_of_le (by omega : avg ≤ target)]; simp

/-- Art. 7(1): credits of 2024 count only for 2025. -/
theorem early_credits_2025_only : creditUsable 2024 2025 = true ∧ creditUsable 2024 2026 = false :=
  by decide

/-- Art. 7(1), fourth subparagraph: credits of 2030 expire after 2037. -/
theorem credit_lifetime : creditUsable 2030 2037 = true ∧ creditUsable 2030 2038 = false := by
  decide

/-- Art. 7(1), fourth subparagraph: the debt limit grows with the target and the fleet. -/
theorem debtLimit_mono {t₁ t₂ v₁ v₂ : Nat} (ht : t₁ ≤ t₂) (hv : v₁ ≤ v₂) :
    debtLimit t₁ v₁ ≤ debtLimit t₂ v₂ := by
  unfold debtLimit
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul ht hv)

/-- Annex I point 5.1.1: the upper knot uY for year `y` (`regular`: the nine sub-groups, whose
    set also contains 2025). -/
def upperKnot (regular : Bool) (y : Nat) : Nat :=
  if regular && decide (y < 2025) then 2025
  else if y < 2030 then 2030
  else if y < 2035 then 2035
  else 2040

/-- Annex I point 5.1.1: the lower knot lY for year `y`, reference year `rY`. -/
def lowerKnot (regular : Bool) (rY y : Nat) : Nat :=
  if 2035 ≤ y then 2035
  else if 2030 ≤ y then 2030
  else if regular && decide (2025 ≤ y) then 2025
  else rY

/-- Annex I point 3.2: whether the row is the nine sub-groups of Art. 3a(1)(a). -/
def SubGroupClass.isRegular : SubGroupClass → Bool
  | .regularHeavyLorry => true
  | .mediumLorry => false | .heavyLorry => false | .specialAxleLorry => false
  | .vocational => false | .coach => false | .trailer => false | .semiTrailer => false
  | .urbanBus => false

/-- Annex I point 5.1.1: the target factor RET (ZET for urban buses) in basis points:
    (1 - rf_uY) + (rf_uY - rf_lY) x (uY - Y) / (uY - lY); 1 before the reference year; for 2040
    and later, 1 - rf of the year (assumption). -/
def retBp (c : SubGroupClass) (rY y : Nat) : Nat :=
  if y < rY then 10000
  else if 2040 ≤ y then 10000 - reductionBp c y
  else
    (10000 - reductionBp c (upperKnot c.isRegular y)) +
      (reductionBp c (upperKnot c.isRegular y) - reductionBp c (lowerKnot c.isRegular rY y)) *
        (upperKnot c.isRegular y - y) / (upperKnot c.isRegular y - lowerKnot c.isRegular rY y)

/-- Annex I point 5.1.2.1: the trajectory of a sub-group, ET = RET x rCO2, in mg CO2/tkm. -/
def trajectory (c : SubGroupClass) (rY y rCO2 : Nat) : Nat := retBp c rY y * rCO2 / 10000

/-- Art. 7(2), Annex I point 5.1.1: from its reference year to 2040, the trajectory factor of
    every row is never above the target factor 1 - rf of the same year (credits need
    over-compliance). -/
theorem ret_le_targetFactor :
    SubGroupClass.all.all (fun c => [2019, 2021, 2025].all (fun r =>
      (List.range 22).all (fun i => r ≤ 2019 + i →
        retBp c r (2019 + i) ≤ 10000 - reductionBp c (2019 + i)))) = true := by
  decide

/-- Art. 7(2): the linear trajectories never increase from 2019 to 2041. -/
theorem ret_antitone :
    SubGroupClass.all.all (fun c => [2019, 2021, 2025].all (fun r =>
      (List.range 22).all (fun i => retBp c r (2020 + i) ≤ retBp c r (2019 + i)))) = true := by
  decide

/-- Art. 7(2)(a): the trajectory of the nine sub-groups starts at the reference value in 2019
    and meets the 2025 target (85 %) and the 2030 target (57 %). -/
theorem ret_regular_knots :
    retBp .regularHeavyLorry 2019 2019 = 10000 ∧ retBp .regularHeavyLorry 2019 2025 = 8500 ∧
    retBp .regularHeavyLorry 2019 2030 = 5700 ∧ retBp .regularHeavyLorry 2019 2035 = 3600 := by
  decide

/-! ## Compliance and premium (Art. 8, Annex I point 6) -/

/-- Annex I point 6 (as read): the segment of years whose debts accumulate before clearing. -/
def segmentStart (y : Nat) : Nat := if y < 2030 then 2025 else if y < 2035 then 2030 else 2035

/-- Art. 7(1): the credits and debts of one reporting period. -/
structure YearRecord where
  /-- Year of the reporting period. -/
  year : Nat
  /-- Emission credits acquired, in mg CO2/tkm times vehicles. -/
  credit : Nat
  /-- Emission debts acquired. -/
  debt : Nat
  deriving Repr

/-- Art. 8(2)(a), (b) (simplified reading, see the Assumptions): debts since the last clearing
    minus credits still usable, if positive. -/
def netDebt (h : List YearRecord) (y : Nat) : Nat :=
  ((h.filter fun r => decide (segmentStart y ≤ r.year ∧ r.year ≤ y)).map (·.debt)).sum -
    ((h.filter fun r => creditUsable r.year y).map (·.credit)).sum

/-- Art. 8(2): the manufacturer has excess CO2 emissions in the reporting period of year `y`,
    given its net debts, its debt limit, and (from 2041) its average and target. -/
def hasExcess (y net limit avg target : Nat) : Bool :=
  if y < 2025 then false
  else if y = 2029 ∨ y = 2034 ∨ y = 2039 ∨ y = 2040 then decide (0 < net)
  else if y ≤ 2038 then decide (limit < net)
  else decide (target < avg)

/-- Art. 8(2)(a): within a segment, net debts up to the debt limit are allowed. -/
theorem within_limit_no_excess (y net limit avg target : Nat) (h1 : 2025 ≤ y) (h2 : y ≤ 2038)
    (hc : y ≠ 2029 ∧ y ≠ 2034) (hn : net ≤ limit) : hasExcess y net limit avg target = false := by
  unfold hasExcess
  repeat' split
  all_goals first | rfl | omega | (simp only [decide_eq_false_iff_not]; omega)

/-- Art. 8(2)(b): in a clearing year any net debt is excess, whatever the debt limit. -/
theorem clearing_any_debt (y net limit avg target : Nat) (hy : clearingYear y = true)
    (hn : 0 < net) : hasExcess y net limit avg target = true := by
  simp only [clearingYear, Bool.or_eq_true, beq_iff_eq] at hy
  unfold hasExcess
  repeat' split
  all_goals first | rfl | omega | (simp only [decide_eq_true_eq]; omega)

/-- Art. 8(2)(c): from 2041 the test is annual: average above target. -/
theorem annual_from_2041 (y net limit avg target : Nat) (hy : 2041 ≤ y) :
    hasExcess y net limit avg target = decide (target < avg) := by
  unfold hasExcess
  repeat' split
  all_goals first | rfl | omega

/-- Art. 8(2)(c), Annex I point 6 (Y > 2040): excess emissions (average - target) x V. -/
def annualExcess (avg target v : Nat) : Nat := (avg - target) * v

/-- Art. 8(1): the premium rate, EUR 4 250 per g CO2/tkm. -/
def premiumRateEuro : Nat := 4250

/-- Art. 8(1): the premium in cents for excess emissions in mg CO2/tkm times vehicles (exact:
    1 mg costs 4,25 euro). -/
def premiumCents (excessMg : Nat) : Nat := excessMg * premiumRateEuro / 10

/-- Art. 8(1): 1 g CO2/tkm of excess emissions costs EUR 4 250. -/
theorem premium_one_gram : premiumCents 1000 = 425000 := by decide

/-- Art. 8(1): the premium grows with the excess emissions. -/
theorem premium_mono {a b : Nat} (h : a ≤ b) : premiumCents a ≤ premiumCents b := by
  unfold premiumCents
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 8(1): the premium is exact and linear: 425 cents per mg times vehicle. -/
theorem premium_exact (e : Nat) : premiumCents e = e * 425 := by
  unfold premiumCents premiumRateEuro
  omega

/-- Art. 8(1), (2)(c): from 2041, no excess, no premium. -/
theorem no_premium_if_compliant (avg target v : Nat) (h : avg ≤ target) :
    premiumCents (annualExcess avg target v) = 0 := by
  simp [premiumCents, annualExcess, Nat.sub_eq_zero_of_le h]

/-! ## Procurement, verification and fines (Arts. 3e, 9, 13f) -/

/-- Art. 3e(2): procurement criteria for zero-emission urban buses. -/
inductive Criterion where
  /-- Point (a): proportion of products originating in third countries. -/
  | thirdCountryOrigin
  /-- Point (b): availability of essential spare parts. -/
  | spareParts
  /-- Point (c): commitment on supply chain changes. -/
  | supplyChainCommitment
  /-- Point (d): certification of the supply chain organisation. -/
  | supplyChainCertification
  /-- Point (e): environmental sustainability beyond the minimum. -/
  | environmental
  deriving DecidableEq, Repr

/-- Art. 3e(2): the criteria of points (a) to (e). -/
def Criterion.all : List Criterion :=
  [.thirdCountryOrigin, .spareParts, .supplyChainCommitment, .supplyChainCertification,
   .environmental]

/-- Art. 3e(2): points (a) to (d) relate to security of supply. -/
def Criterion.securityOfSupply : Criterion → Bool
  | .environmental => false
  | .thirdCountryOrigin => true | .spareParts => true | .supplyChainCommitment => true
  | .supplyChainCertification => true

/-- Art. 3e(2): at least two different criteria, at least one on security of supply. -/
def criteriaValid (cs : List Criterion) : Bool :=
  decide (2 ≤ (Criterion.all.filter (· ∈ cs)).length) && cs.any Criterion.securityOfSupply

/-- Art. 3e(3): a security-of-supply award criterion weighs between 15 and 40 %. -/
def weightingValid (pct : Nat) : Bool := decide (15 ≤ pct ∧ pct ≤ 40)

/-- Art. 3e(2): the environmental criterion (point (e)) alone, even repeated, is not enough: two
    different criteria are needed, one of them from points (a) to (d). -/
theorem environmental_alone_invalid : criteriaValid [.environmental, .environmental] = false := by
  decide

/-- Art. 9(2): the deviation (from `old` to `new`) must be taken into account unless below
    0,1 %. -/
def deviationMustCount (old new : Nat) : Bool :=
  decide (old ≤ 1000 * (if old ≤ new then new - old else old - new))

/-- Art. 13f(1): the maximum administrative fine, EUR 30 000 per vehicle concerned, in cents. -/
def maxFineCents (vehicles : Nat) : Nat := vehicles * 3000000

/-- Art. 13f(1): a fine is within the cap. -/
def fineWithinCap (fineCents vehicles : Nat) : Bool := decide (fineCents ≤ maxFineCents vehicles)

/-! ## Dates (Arts. 3b, 3c, 11, 15, 21) -/

/-- Art. 21 and OJ L 198, 25.7.2019: publication date. -/
def published : Date := ⟨2019, 7, 25⟩

/-- Art. 21: entry into force on the twentieth day after publication: 14 August 2019. -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2019, 8, 14⟩ := by
  decide

/-- Art. 3b: report on retrofitted zero-emission vehicles, by 30 June 2025. -/
def retrofitReport : Date := ⟨2025, 6, 30⟩

/-- Art. 15(2): report on renewable fuels, by 31 December 2025. -/
def fuelsReport : Date := ⟨2025, 12, 31⟩

/-- Art. 3c: report on large fleet operators, by 30 June 2027. -/
def fleetReport : Date := ⟨2027, 6, 30⟩

/-- Art. 15(1): review of the Regulation, by 31 December 2027. -/
def reviewReport : Date := ⟨2027, 12, 31⟩

/-- Arts. 3b, 3c, 15: the reports fall due in this order. -/
theorem reports_in_order :
    retrofitReport < fuelsReport ∧ fuelsReport < fleetReport ∧ fleetReport < reviewReport := by
  decide

/-- Art. 11(1): the list covering the reporting period of year `y` is published by 30 April of
    year `y + 2` (assumption, see the module docstring). -/
def publicationDeadline (y : Nat) : Date := ⟨y + 2, 4, 30⟩

/-- Art. 11(1): the 2025 list falls after the end of the 2025 reporting period (30 June 2026). -/
theorem publication_after_period : (⟨2026, 6, 30⟩ : Date) < publicationDeadline 2025 := by
  decide

end EuLaw.Climate.HeavyDutyCO2
