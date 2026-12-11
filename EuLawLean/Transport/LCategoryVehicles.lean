import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EU) No 168/2013: approval of two- or three-wheel vehicles and quadricycles

Source: Regulation (EU) No 168/2013 of the European Parliament and of the Council of
15 January 2013 on the approval and market surveillance of two- or three-wheel vehicles and
quadricycles, OJ L 60, 2.3.2013, p. 52, ELI <http://data.europa.eu/eli/reg/2013/168/oj>,
CELEX 32013R0168.

Version used: the consolidated text 02013R0168-20260802, retrieved from CELLAR. Its header lists
Delegated Regulation (EU) No 134/2014 (M1), Regulation (EU) 2019/129 (M2: Annex IV Euro 5
deferral for L2e-U, L3e-AxE, L3e-AxT and L6e-B; Art. 23(3)(c) second subparagraph), Regulation
(EU) 2020/1694 (M3: Art. 44a, COVID-19 end-of-series), Regulation (EU) 2024/1689 (M4: Art. 22(5)
second subparagraph, AI safety components) and Regulation (EU) 2024/2838 (M5: deletion of
Arts. 78 and 80), and corrigendum C1. CELLAR also records Regulations (EU) 2024/1252, 2024/2847
and 2026/1738 as related or amending acts; none of them is marked in this consolidated text and
their text was not read in this run, so any amendment they make is not modelled (the module
`InternalMarket.VehicleTypeApproval` reports that 2024/1252 and 2026/1738 amend Annex II of
Regulation 2018/858; their effect on this Regulation was not checked). Pending proposals were not
checked against their text; none is modelled. No judgment of the Court of Justice is linked to
the act by CELLAR; none is cited.

## Units

Lengths in mm, masses in kg, power in W, speeds in km/h, engine capacity in cm3, distances in
km, pollutant masses in micrograms per km (the Euro 5 PM limit is 4,5 mg/km), gear ratios and
deterioration factors in thousandths or tenths as stated on each definition.

## Checked figures and rules

* Art. 1(1): type-approval of new vehicles, systems, components and separate technical units;
  individual approvals are outside the Regulation, but Member States granting them accept EU
  type-approvals.
* Art. 2(1): L-category vehicles intended to travel on public roads; the second subparagraph
  brings enduro (L3e-AxE), trial (L3e-AxT) motorcycles and heavy all terrain quads (L7e-B)
  within scope. Art. 2(2): eleven exclusions, (a) design speed not exceeding 6 km/h to (k) an
  R-point height of at most 540 mm (L1e, L3e, L4e) or 400 mm (L2e, L5e, L6e, L7e); point (h):
  pedal cycles with pedal assistance, motor of at most 250 W, cut off when the cyclist stops
  pedalling and before 25 km/h.
* Art. 4(2): the seven categories and their sub-categories; Art. 4(3): propulsion classes;
  Art. 4(4): a vehicle exceeding a criterion falls into the next category whose criteria it
  meets, in the groups L1e/L3e, L2e/L5e and L6e/L7e.
* Annex I: common limits (length 4 000 mm, 3 000 mm for L6e-B, 3 700 mm for L7e-C; width
  2 000 mm, 1 000 mm for L1e, 1 500 mm for L6e-B and L7e-C; height 2 500 mm); L1e (50 cm3 PI,
  45 km/h, 4 000 W), L1e-A (pedal cycle, cut-off at 25 km/h, 1 000 W; criterion (12) for three-
  and four-wheel powered cycles); L2e (50 cm3 PI, 500 cm3 CI, 45 km/h, 4 000 W, 270 kg, two
  seats); L3e-A1 (125 cm3, 11 kW, 0,1 kW/kg), L3e-A2 (35 kW, 0,2 kW/kg, not derived from a
  vehicle of more than double power), L3e-A3; enduro (seat height at least 900 mm, ground
  clearance at least 310 mm, gear ratio at least 6,0, at most 140 kg including the propulsion
  battery, no passenger seat) and trial (seat height at most 700 mm, ground clearance at least
  280 mm, tank at most 4 litres, gear ratio at least 7,5, at most 100 kg, no passenger seat);
  L4e (L3e base with one side-car, four seats, two in the side-car); L5e (1 000 kg; L5e-A five
  seats; L5e-B utility, enclosed by at most three sides, two seats); L6e (45 km/h, 425 kg,
  50 cm3 PI or 500 cm3 CI, two seats; L6e-A 4 000 W; L6e-B enclosed, 6 000 W, with BU and BP);
  L7e (450 kg passengers, 600 kg goods; L7e-A 15 kW passengers only, A1 straddle with
  handlebar, A2 two non-straddle seats; L7e-B ground clearance 180 mm, B1 straddle, handlebar,
  90 km/h, wheelbase at most 6 times ground clearance, B2 three non-straddle seats, 15 kW,
  ratio 8; L7e-C 15 kW, 90 km/h, enclosed, CU two seats, CP four seats). Note (1): power is
  continuous rated power (electric) or net power (combustion); weight is the mass in running
  order.
* Art. 5: mass in running order includes liquids, standard equipment, fuel filled to at least
  90 % (gaseous fuel and compressed air may count as 0 kg), bodywork, glazing, coupling, spare
  wheels and tools; it excludes driver (75 kg), passenger (65 kg), machines on the load
  platform, propulsion batteries, gaseous fuel systems and compressed-air tanks.
* Art. 22(3) and Annex VIII: L3e-A1 with ABS or CBS or both at the manufacturer's choice; L3e-A2
  and L3e-A3 with ABS; enduro and trial exempt; L4e excluded (note 22). Annex IV point 2.3.3:
  new types from 1 January 2016, existing types from 1 January 2017. Annex VIII (Annex II (B) 4):
  endurance distance 1,5 times the Annex VII distance, capped at 60 000 km.
* Art. 23(3): durability by full mileage, by at least 50 % of the mileage, or by the
  mathematical procedure until 31 December 2024 (more than 100 km; from 1 January 2020 for new
  types and 1 January 2021 for existing types, more than 2 500 km below 130 km/h and 3 500 km
  from 130 km/h). Art. 23(8): for enduro and trial motorcycles the type I limit is L2 + L3
  (THC + NOx).
* Annex IV, points 1.1.2.1 to 1.1.2.3: Euro 4 for new types from 1 January 2016 (L3e, L4e,
  L5e, L7e) or 2017 (L1e, L2e, L6e), for existing types one year later; registration of Euro 4
  vehicles until 31 December 2020 (31 December 2024 for L2e-U, L6e-B, L3e-AxE, L3e-AxT); Euro 5
  for new types from 1 January 2020 and existing types from 1 January 2021 (2024 and 2025 for
  the same four sub-categories).
* Annex VI (A1), (A2): Euro 4 and Euro 5 tailpipe limits after cold start; notes 8 and 9 on PM.
* Annex VII (A): durability mileage 5 500, 11 000, 20 000 or 35 000 km.
* Art. 25: step-by-step, single-step, mixed and, for L2e-U, L4e, L5e-B, L6e-BU and L7e-CU only,
  multi-stage type-approval; single-step only for systems, components and separate technical
  units.
* Art. 37(1), (2): unlimited duration; four grounds of invalidity. Art. 37(4): the approval
  authority informs the others within one month of the notice of discontinuation.
* Art. 40: new technologies; conditions (a) to (c), provisional national approval, validity of
  at least 36 months, revocation six months after a refusal.
* Art. 42 and Annex III: national small series within the annual limits, waivers only with
  reasonable grounds and alternative requirements, territorial validity, decision of other
  Member States within three months, acceptance unless reasonable grounds of non-equivalence.
* Art. 43: a valid certificate of conformity is required; incomplete vehicles may be made
  available but their registration may be refused.
* Art. 44: end-of-series vehicles, 24 months (complete) or 30 months (completed) from
  invalidity, only for ground (a) of Art. 37(2); decision within three months; at most 10 % of
  the registrations of the two preceding years or 100 per Member State, whichever is higher.
* Art. 44a: approvals invalid on 1 January 2021 under Art. 37(2)(a): end-of-series until
  31 December 2021, at most the stock on 15 March 2020, decision within one month, report to the
  Commission by 1 July 2021.
* Art. 77: approvals granted before 1 January 2016 not invalidated; old approvals valid until
  the Annex IV existing-types dates; new L1e, L2e and L6e types under Directive 2002/24/EC until
  31 December 2016; early approvals under this Regulation by 31 December 2015.
* Art. 79: Commission report on advanced brake systems by 31 December 2019; Member State
  statistics by 31 December 2017 for the preceding four years.
* Art. 81: repeal of Directive 2002/24/EC and fourteen other Directives from 1 January 2016.
* Art. 82: entry into force on the twentieth day after publication (22 March 2013); application
  from 1 January 2016; from 22 March 2013 approvals under this Regulation may not be refused on
  the manufacturer's request.

## Assumptions

1. Art. 2(1) second subparagraph prevails over Art. 2(2)(g) for enduro, trial and L7e-B
   vehicles.
2. Art. 2(2)(h): `assistCutOffKmh` is the lowest speed at which the motor output is nil; "cut
   off before the vehicle speed reaches 25 km/h" is read as a cut-off speed of at most 25 km/h.
3. Annex I criterion (12): a three- or four-wheel powered cycle meeting criteria (9) to (11) is
   L1e-A if it also meets the other L1e criteria (5) to (8) and the L1e width.
4. Annex I, L7e-B and L7e-C each refer to the other's criteria; the L7e-C criteria are tested
   first, then L7e-B, then L7e-A. An enclosed side-by-side buggy meeting both is classified
   L7e-C.
5. Annex I: the loading-bed criteria (whose dimensional point (a) is a formula not served in
   the text) are one input, `utilityLoadingBed`; a vehicle with it carries goods for the L7e
   mass limit.
6. Annex I: `hasPI` is set for an external combustion engine, turbine or rotary piston engine,
   as Art. 4(3)(b) assimilates them to PI engines.
7. Annexes III and VII (A): the merged cells are read downwards: Annex III gives 50 units for
   L1e-A, L1e-B and L2e; Annex VII (A) gives each figure to the rows that follow it until the
   next figure.
8. Annex VI (A2): the L1e-A PM limit (note 9, petrol direct injection) also applies to CI
   engines, as in the CI row of other categories.
9. Art. 44(2): the window ends on the day bearing the same date 24 or 30 months later
   (Reg. 1182/71, Art. 3(2)(c)), without the working-day extension; no window for incomplete
   vehicles. Art. 44(4): the 10 % is of the sum of the two preceding years' registrations.
10. Art. 44a is an alternative open to the manufacturer; Art. 44 remains available.
11. Annex IV: a new type is tested against the new-types date at the date of approval; a
    vehicle of an existing type against the existing-types date at registration.

Not modelled: obligations of Member States, authorities and economic operators (Arts. 6 to 17),
defeat devices and powertrain modifications (Arts. 19 to 21), CO2 reporting (Art. 24),
application, certificates, tests and conformity of production (Arts. 26 to 36), certificate of
conformity and markings (Arts. 38, 39), safeguard and recall (Arts. 45 to 53), UNECE
regulations and user information (Arts. 54 to 56), repair and maintenance information
(Arts. 57 to 60), technical services (Arts. 61 to 71), delegation and committee (Arts. 72 to
76), Annex II, Annex V, OBD and evaporative limits (Annex VI (B), (C)), sound limits (Annex VI
(D)), deterioration factors (Annex VII (B), taken as a parameter), lighting and cornering
(Annex VIII).
-/

namespace EuLaw.Transport.LCategoryVehicles

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.VehicleTypeApproval (Completion Procedure Subject)

/-! ## Dates (Arts. 77, 79, 81, 82) -/

/-- Art. 82(1): publication in OJ L 60 of 2 March 2013. -/
def publication : Date := ⟨2013, 3, 2⟩

/-- Art. 82(1): entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 82(1): the Regulation entered into force on 22 March 2013. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2013, 3, 22⟩ := by decide

/-- Art. 82(2) second subparagraph: from 22 March 2013 approval of compliant vehicles may not be
    refused on the manufacturer's request. -/
def earlyOptionDate : Date := ⟨2013, 3, 22⟩

/-- Art. 82(2): the early option starts on the day of entry into force. -/
theorem earlyOption_eq_entryIntoForce : earlyOptionDate = entryIntoForceDate := by decide

/-- Art. 82(2): the Regulation applies from 1 January 2016. -/
def applicationDate : Date := ⟨2016, 1, 1⟩

/-- Art. 81(1): Directive 2002/24/EC and fourteen other Directives are repealed from
    1 January 2016. -/
def repealDate : Date := ⟨2016, 1, 1⟩

/-- Art. 81(1): the number of Directives repealed besides Directive 2002/24/EC. -/
def otherRepealedDirectives : Nat := 14

/-- Art. 81(1) and Art. 82(2): repeal and application coincide. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 82(2) second subparagraph: whether national authorities may refuse approval or
    registration of a vehicle complying with this Regulation, at the manufacturer's request,
    on date `d`. -/
def mayRefuseCompliant (d : Date) (manufacturerRequests : Bool) : Bool :=
  !(manufacturerRequests && earlyOptionDate ≤ d)

/-- Art. 79(1): Commission report on advanced brake systems by 31 December 2019. -/
def absReportDeadline : Date := ⟨2019, 12, 31⟩

/-- Art. 79(3): Member States' accident statistics due by 31 December 2017. -/
def absStatisticsDeadline : Date := ⟨2017, 12, 31⟩

/-- Art. 79(3): the statistics cover the preceding four years. -/
def absStatisticsYears : Nat := 4

/-- Art. 79: statistics are due before the report. -/
theorem absStatistics_before_report : absStatisticsDeadline < absReportDeadline := by decide

/-! ## Categories (Art. 4 and Annex I) -/

/-- Art. 4(2): the seven L categories. -/
inductive Category where
  | L1e | L2e | L3e | L4e | L5e | L6e | L7e
  deriving DecidableEq, Repr

/-- Art. 4(2) and Annex I: sub-categories and sub-sub-categories (L3e special use is separate,
    see `SpecialUse`). -/
inductive SubCategory where
  /-- Art. 4(2)(a)(i): powered cycle. -/
  | L1eA
  /-- Art. 4(2)(a)(ii): two-wheel moped. -/
  | L1eB
  /-- Art. 4(2)(b)(i): three-wheel moped for passengers. -/
  | L2eP
  /-- Art. 4(2)(b)(ii): three-wheel moped for utility purposes. -/
  | L2eU
  /-- Art. 4(2)(c)(i): low-performance motorcycle. -/
  | L3eA1
  /-- Art. 4(2)(c)(i): medium-performance motorcycle. -/
  | L3eA2
  /-- Art. 4(2)(c)(i): high-performance motorcycle. -/
  | L3eA3
  /-- Art. 4(2)(d): motorcycle with side-car. -/
  | L4e
  /-- Art. 4(2)(e)(i): tricycle. -/
  | L5eA
  /-- Art. 4(2)(e)(ii): commercial tricycle. -/
  | L5eB
  /-- Art. 4(2)(f)(i): light on-road quad. -/
  | L6eA
  /-- Art. 4(2)(f)(ii): light quadri-mobile for passenger transport. -/
  | L6eBP
  /-- Art. 4(2)(f)(ii): light quadri-mobile for utility purposes. -/
  | L6eBU
  /-- Art. 4(2)(g)(i): A1 heavy on-road quad. -/
  | L7eA1
  /-- Art. 4(2)(g)(i): A2 heavy on-road quad. -/
  | L7eA2
  /-- Art. 4(2)(g)(ii): all terrain quad. -/
  | L7eB1
  /-- Art. 4(2)(g)(ii): side-by-side buggy. -/
  | L7eB2
  /-- Art. 4(2)(g)(iii): heavy quadri-mobile for passenger transport. -/
  | L7eCP
  /-- Art. 4(2)(g)(iii): heavy quadri-mobile for utility purposes. -/
  | L7eCU
  deriving DecidableEq, Repr

/-- Art. 4(2): the category of a sub-category. -/
def SubCategory.category : SubCategory → Category
  | .L1eA | .L1eB => .L1e
  | .L2eP | .L2eU => .L2e
  | .L3eA1 | .L3eA2 | .L3eA3 => .L3e
  | .L4e => .L4e
  | .L5eA | .L5eB => .L5e
  | .L6eA | .L6eBP | .L6eBU => .L6e
  | .L7eA1 | .L7eA2 | .L7eB1 | .L7eB2 | .L7eCP | .L7eCU => .L7e

/-- Art. 4(2)(c)(ii) and Annex I: special-use L3e motorcycles. -/
inductive SpecialUse where
  /-- L3e-AxE: enduro motorcycle. -/
  | enduro
  /-- L3e-AxT: trial motorcycle. -/
  | trial
  deriving DecidableEq, Repr

/-- Art. 4(3) to (4), Art. 5 and Annex I: the technical features used for classification and
    scope. -/
structure Vehicle where
  /-- Annex I criterion (4): number of wheels (of the base vehicle for L4e). -/
  wheels : Nat := 2
  /-- Annex I, L4e (5): equipped with one side-car. -/
  sideCar : Bool := false
  /-- Annex I, L4e (7): seating positions for passengers in the side-car. -/
  sideCarSeats : Nat := 0
  /-- Annex I common criterion (1), in mm. -/
  lengthMm : Nat := 2000
  /-- Annex I common criterion (2), in mm. -/
  widthMm : Nat := 800
  /-- Annex I common criterion (3), in mm. -/
  heightMm : Nat := 1200
  /-- Art. 4(3)(a), (b): a positive-ignition engine forms part of the propulsion. -/
  hasPI : Bool := false
  /-- Art. 4(3)(a): a compression-ignition engine forms part of the propulsion. -/
  hasCI : Bool := false
  /-- Annex I: engine capacity in cm3. -/
  capacityCm3 : Nat := 0
  /-- Annex I note (1): maximum continuous rated or net power in W. -/
  powerW : Nat := 0
  /-- Annex I: maximum design vehicle speed in km/h. -/
  designSpeedKmh : Nat := 45
  /-- Art. 5: mass in running order in kg (excluding propulsion batteries). -/
  massKg : Nat := 100
  /-- Art. 5(2)(c): mass of the propulsion battery in kg. -/
  batteryKg : Nat := 0
  /-- Annex I: seating positions, including the driver. -/
  seats : Nat := 1
  /-- Annex I, L7e: the seats are straddle seats. -/
  straddle : Bool := true
  /-- Annex I, L7e-A1 and L7e-B1: handlebar to steer. -/
  handlebar : Bool := true
  /-- Annex I, L1e-A (9): cycle designed to pedal, auxiliary propulsion aiding pedalling. -/
  pedalCycle : Bool := false
  /-- Art. 2(2)(h): the motor output is cut off when the cyclist stops pedalling. -/
  cutsOffWhenNotPedalling : Bool := false
  /-- Annex I, L1e-A (10) and Art. 2(2)(h): speed at which the assistance is cut off. -/
  assistCutOffKmh : Nat := 0
  /-- Annex I, L3e-A2 (9): derived from a vehicle with more than double its power. -/
  derivedFromDoublePower : Bool := false
  /-- Annex I, L2e-U, L5e-B, L6e-BU, L7e-CU: exclusively for goods, with a loading bed meeting
      the criteria (Assumption 5). -/
  utilityLoadingBed : Bool := false
  /-- Annex I, L5e-B, L6e-B, L7e-C: enclosed compartment accessible by at most three sides. -/
  enclosedMaxThreeSides : Bool := false
  /-- Annex I, L7e-A (8): designed for the transport of passengers only. -/
  passengersOnly : Bool := true
  /-- Annex I, L7e-B2 (10): two seats side by side. -/
  sideBySide : Bool := false
  /-- Annex I: ground clearance in mm. -/
  groundClearanceMm : Nat := 150
  /-- Annex I, L7e-B: wheelbase in mm. -/
  wheelbaseMm : Nat := 1400
  /-- Annex I, L3e-AxE and L3e-AxT: seat height in mm. -/
  seatHeightMm : Nat := 800
  /-- Annex I, L3e-AxE and L3e-AxT: overall gear ratio in highest gear, in tenths. -/
  gearRatioTenths : Nat := 50
  /-- Annex I, L3e-AxT: fuel tank capacity in millilitres. -/
  fuelTankMl : Nat := 10000
  /-- Art. 2(2)(i): self-balancing vehicle. -/
  selfBalancing : Bool := false
  /-- Art. 2(2)(k): R-point height of the driver's seating position, in mm. -/
  rPointHeightMm : Nat := 700
  deriving DecidableEq, Repr

/-- Annex I, common criteria (1) to (3), with the length and width limits of the
    (sub-)category. -/
def Vehicle.dimensionsOk (v : Vehicle) (maxLength maxWidth : Nat) : Bool :=
  v.lengthMm ≤ maxLength && v.widthMm ≤ maxWidth && v.heightMm ≤ 2500

/-- Annex I, L1e criteria (5) to (7) and the L1e width: 50 cm3 if PI, 45 km/h, 4 000 W. -/
def Vehicle.l1eCore (v : Vehicle) : Bool :=
  (!v.hasPI || v.capacityCm3 ≤ 50) && v.designSpeedKmh ≤ 45 && v.powerW ≤ 4000 &&
    v.dimensionsOk 4000 1000

/-- Annex I, L1e-A criteria (9) to (11): pedal cycle, cut-off at 25 km/h, 1 000 W. -/
def Vehicle.poweredCycle (v : Vehicle) : Bool :=
  v.pedalCycle && v.assistCutOffKmh ≤ 25 && v.powerW ≤ 1000

/-- Annex I, L1e-A, with criterion (12) for three- and four-wheel powered cycles
    (Assumption 3). -/
def Vehicle.isL1eA (v : Vehicle) : Bool :=
  !v.sideCar && (v.wheels == 2 || v.wheels == 3 || v.wheels == 4) && v.l1eCore && v.poweredCycle

/-- Annex I, L3e-A1 criteria (7) to (9): 125 cm3, 11 kW, 0,1 kW/kg (100 W per kg of mass in
    running order, note (1)). -/
def Vehicle.l3eA1 (v : Vehicle) : Bool :=
  v.capacityCm3 ≤ 125 && v.powerW ≤ 11000 && v.powerW ≤ 100 * v.massKg

/-- Annex I, L3e-A2 criteria (7) to (9): 35 kW, 0,2 kW/kg, not derived from a vehicle of more
    than double power. -/
def Vehicle.l3eA2 (v : Vehicle) : Bool :=
  v.powerW ≤ 35000 && v.powerW ≤ 200 * v.massKg && !v.derivedFromDoublePower

/-- Annex I: the L3e performance sub-category. -/
def Vehicle.l3eSub (v : Vehicle) : SubCategory :=
  if v.l3eA1 then .L3eA1 else if v.l3eA2 then .L3eA2 else .L3eA3

/-- Annex I, L4e criteria (4) to (7): an L3e base with one side-car, at most four seats, two in
    the side-car. -/
def Vehicle.isL4e (v : Vehicle) : Bool :=
  v.sideCar && v.wheels == 2 && !v.l1eCore && v.seats ≤ 4 && v.sideCarSeats ≤ 2 &&
    v.dimensionsOk 4000 2000

/-- Annex I, L2e criteria (5) to (9): 50 cm3 PI or 500 cm3 CI, 45 km/h, 4 000 W, 270 kg, two
    seats. -/
def Vehicle.l2eCore (v : Vehicle) : Bool :=
  (!v.hasPI || v.capacityCm3 ≤ 50) && (!v.hasCI || v.capacityCm3 ≤ 500) &&
    v.designSpeedKmh ≤ 45 && v.powerW ≤ 4000 && v.massKg ≤ 270 && v.seats ≤ 2 &&
    v.dimensionsOk 4000 2000

/-- Annex I, L5e (5): mass in running order at most 1 000 kg. -/
def Vehicle.l5eCore (v : Vehicle) : Bool := v.massKg ≤ 1000 && v.dimensionsOk 4000 2000

/-- Annex I, L5e-B criteria (7) to (9): enclosed by at most three sides, two seats, loading
    bed. -/
def Vehicle.l5eB (v : Vehicle) : Bool :=
  v.enclosedMaxThreeSides && v.seats ≤ 2 && v.utilityLoadingBed

/-- Annex I, L6e criteria (5) to (8): 45 km/h, 425 kg, 50 cm3 PI or 500 cm3 CI, two seats. -/
def Vehicle.l6eCore (v : Vehicle) : Bool :=
  v.designSpeedKmh ≤ 45 && v.massKg ≤ 425 && (!v.hasPI || v.capacityCm3 ≤ 50) &&
    (!v.hasCI || v.capacityCm3 ≤ 500) && v.seats ≤ 2

/-- Annex I, L6e-B criteria (9), (10) with its dimensions: enclosed, 6 000 W, 3 000 mm by
    1 500 mm. -/
def Vehicle.l6eB (v : Vehicle) : Bool :=
  v.enclosedMaxThreeSides && v.powerW ≤ 6000 && v.dimensionsOk 3000 1500

/-- Annex I, L6e-A criteria (9), (10): not L6e-B, 4 000 W. -/
def Vehicle.l6eA (v : Vehicle) : Bool :=
  !v.l6eB && v.powerW ≤ 4000 && v.dimensionsOk 4000 2000

/-- Annex I: the vehicle is an L6e vehicle (otherwise Art. 4(4)(c) moves it to L7e). -/
def Vehicle.isL6e (v : Vehicle) : Bool := v.l6eCore && (v.l6eB || v.l6eA)

/-- Annex I, L7e (5): 450 kg for passengers, 600 kg for goods (Assumption 5). -/
def Vehicle.l7eMassOk (v : Vehicle) : Bool :=
  if v.utilityLoadingBed then v.massKg ≤ 600 else v.massKg ≤ 450

/-- Annex I, L7e-CU (11), (12): loading bed and at most two non-straddle seats. -/
def Vehicle.l7eCU (v : Vehicle) : Bool := v.utilityLoadingBed && !v.straddle && v.seats ≤ 2

/-- Annex I, L7e-CP (11), (12): not L7e-CU, at most four non-straddle seats. -/
def Vehicle.l7eCP (v : Vehicle) : Bool := !v.utilityLoadingBed && !v.straddle && v.seats ≤ 4

/-- Annex I, L7e-C criteria (8) to (10) with a sub-sub-category: 15 kW, 90 km/h, enclosed,
    3 700 mm by 1 500 mm (Assumption 4). -/
def Vehicle.l7eC (v : Vehicle) : Bool :=
  v.powerW ≤ 15000 && v.designSpeedKmh ≤ 90 && v.enclosedMaxThreeSides &&
    v.dimensionsOk 3700 1500 && (v.l7eCU || v.l7eCP)

/-- Annex I, L7e-B1 (9) to (12): two straddle seats, handlebar, 90 km/h, wheelbase at most six
    times the ground clearance. -/
def Vehicle.l7eB1 (v : Vehicle) : Bool :=
  v.straddle && v.seats ≤ 2 && v.handlebar && v.designSpeedKmh ≤ 90 &&
    v.wheelbaseMm ≤ 6 * v.groundClearanceMm

/-- Annex I, L7e-B2 (9) to (12): not B1, at most three non-straddle seats of which two side by
    side, 15 kW, wheelbase at most eight times the ground clearance. -/
def Vehicle.l7eB2 (v : Vehicle) : Bool :=
  !v.l7eB1 && !v.straddle && v.seats ≤ 3 && v.sideBySide && v.powerW ≤ 15000 &&
    v.wheelbaseMm ≤ 8 * v.groundClearanceMm

/-- Annex I, L7e-B (7), (8): not L7e-C, ground clearance at least 180 mm, B1 or B2. -/
def Vehicle.l7eB (v : Vehicle) : Bool :=
  !v.l7eC && v.groundClearanceMm ≥ 180 && (v.l7eB1 || v.l7eB2)

/-- Annex I, L7e-A1 (10), (11): two straddle seats, handlebar. -/
def Vehicle.l7eA1 (v : Vehicle) : Bool := v.straddle && v.seats ≤ 2 && v.handlebar

/-- Annex I, L7e-A2 (10), (11): not A1, two non-straddle seats. -/
def Vehicle.l7eA2 (v : Vehicle) : Bool := !v.l7eA1 && !v.straddle && v.seats ≤ 2

/-- Annex I: the four-wheel classification (L6e, then L7e by Art. 4(4)(c)). -/
def Vehicle.fourWheelSub (v : Vehicle) : Option SubCategory :=
  if v.l6eCore && v.l6eB then
    some (if v.utilityLoadingBed then .L6eBU else .L6eBP)
  else if v.l6eCore && v.l6eA then some .L6eA
  else if v.l7eMassOk && v.dimensionsOk 4000 2000 then
    if v.l7eC then some (if v.l7eCU then .L7eCU else .L7eCP)
    else if v.l7eB then some (if v.l7eB1 then .L7eB1 else .L7eB2)
    else if v.passengersOnly && v.powerW ≤ 15000 && (v.l7eA1 || v.l7eA2) then
      some (if v.l7eA1 then .L7eA1 else .L7eA2)
    else none
  else none

/-- Annex I: the three-wheel classification (L2e, then L5e by Art. 4(4)(b)). -/
def Vehicle.threeWheelSub (v : Vehicle) : Option SubCategory :=
  if v.l2eCore then some (if v.utilityLoadingBed then .L2eU else .L2eP)
  else if v.l5eCore then
    if v.l5eB then some .L5eB
    else if v.seats ≤ 5 then some .L5eA
    else none
  else none

/-- Art. 4(2), (4) and Annex I: the (sub-)category of a vehicle, or `none` if it fits no
    L category. -/
def classify (v : Vehicle) : Option SubCategory :=
  if v.isL1eA then some .L1eA
  else if v.sideCar then (if v.isL4e then some .L4e else none)
  else if v.wheels == 2 then
    if v.l1eCore then some .L1eB
    else if v.dimensionsOk 4000 2000 then some v.l3eSub
    else none
  else if v.wheels == 3 then v.threeWheelSub
  else if v.wheels == 4 then v.fourWheelSub
  else none

/-- Annex I, L3e-AxE criteria (a) to (e). -/
def Vehicle.enduroCriteria (v : Vehicle) : Bool :=
  v.seatHeightMm ≥ 900 && v.groundClearanceMm ≥ 310 && v.gearRatioTenths ≥ 60 &&
    v.massKg + v.batteryKg ≤ 140 && v.seats ≤ 1

/-- Annex I, L3e-AxT criteria (a) to (f). -/
def Vehicle.trialCriteria (v : Vehicle) : Bool :=
  v.seatHeightMm ≤ 700 && v.groundClearanceMm ≥ 280 && v.fuelTankMl ≤ 4000 &&
    v.gearRatioTenths ≥ 75 && v.massKg ≤ 100 && v.seats ≤ 1

/-- Art. 4(2)(c)(ii) and Annex I: the special use of an L3e vehicle. -/
def specialUse (v : Vehicle) : Option SpecialUse :=
  match classify v with
  | some s =>
    if s.category == .L3e then
      if v.enduroCriteria then some .enduro
      else if v.trialCriteria then some .trial
      else none
    else none
  | none => none

/-- Annex I: no vehicle meets both the enduro and the trial criteria (seat height). -/
theorem enduro_trial_exclusive (v : Vehicle) :
    ¬ (v.enduroCriteria = true ∧ v.trialCriteria = true) := by
  intro ⟨h1, h2⟩
  simp only [Vehicle.enduroCriteria, Vehicle.trialCriteria, Bool.and_eq_true,
    decide_eq_true_eq] at h1 h2
  omega

/-- Annex I: a powered cycle has its assistance cut off at 25 km/h at most and at most
    1 000 W. -/
theorem l1eA_limits (v : Vehicle) (h : v.isL1eA = true) :
    v.assistCutOffKmh ≤ 25 ∧ v.powerW ≤ 1000 := by
  simp only [Vehicle.isL1eA, Vehicle.poweredCycle, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Annex I: the sub-categories with a 45 km/h design speed limit (L1e, L2e, L6e). -/
def SubCategory.speedCapped45 (s : SubCategory) : Bool :=
  s.category == .L1e || s.category == .L2e || s.category == .L6e

/-- Helper for Annex I: `l1eCore` implies 45 km/h. -/
theorem l1eCore_speed (v : Vehicle) (h : v.l1eCore = true) : v.designSpeedKmh ≤ 45 := by
  simp only [Vehicle.l1eCore, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Helper for Annex I: `l2eCore` implies 45 km/h. -/
theorem l2eCore_speed (v : Vehicle) (h : v.l2eCore = true) : v.designSpeedKmh ≤ 45 := by
  simp only [Vehicle.l2eCore, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Helper for Annex I: `l6eCore` implies 45 km/h. -/
theorem l6eCore_speed (v : Vehicle) (h : v.l6eCore = true) : v.designSpeedKmh ≤ 45 := by
  simp only [Vehicle.l6eCore, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 4(4) and Annex I: a vehicle with a design speed above 45 km/h is never classified as
    L1e, L2e or L6e; it moves to L3e, L5e or L7e. -/
theorem fast_not_moped (v : Vehicle) (hs : 45 < v.designSpeedKmh) (s : SubCategory)
    (h : classify v = some s) : s.speedCapped45 = false := by
  have h1 : v.l1eCore = false := by
    cases hc : v.l1eCore
    · rfl
    · have := l1eCore_speed v hc; omega
  have h2 : v.l2eCore = false := by
    cases hc : v.l2eCore
    · rfl
    · have := l2eCore_speed v hc; omega
  have h6 : v.l6eCore = false := by
    cases hc : v.l6eCore
    · rfl
    · have := l6eCore_speed v hc; omega
  have hA : v.isL1eA = false := by
    simp [Vehicle.isL1eA, h1]
  unfold classify at h
  simp only [hA, h1, Bool.false_eq_true, ↓reduceIte] at h
  split at h
  · split at h
    · cases h; rfl
    · cases h
  · split at h
    · split at h
      · cases h; unfold Vehicle.l3eSub
        split
        · rfl
        · split <;> rfl
      · cases h
    · split at h
      · simp only [Vehicle.threeWheelSub, h2, Bool.false_eq_true, ↓reduceIte] at h
        split at h
        · split at h
          · cases h; rfl
          · split at h
            · cases h; rfl
            · cases h
        · cases h
      · split at h
        · simp only [Vehicle.fourWheelSub, h6, Bool.false_and, Bool.false_eq_true,
            ↓reduceIte] at h
          split at h
          · split at h
            · split at h <;> (cases h; rfl)
            · split at h
              · split at h <;> (cases h; rfl)
              · split at h
                · split at h <;> (cases h; rfl)
                · cases h
          · cases h
        · cases h

/-! ## Mass in running order (Art. 5) -/

/-- Art. 5(2)(a): conventional mass of the driver, in kg. -/
def driverKg : Nat := 75

/-- Art. 5(2)(a): conventional mass of a passenger, in kg. -/
def passengerKg : Nat := 65

/-- Art. 5(1), (2): the masses entering, or excluded from, the mass in running order. -/
structure MassItems where
  /-- Art. 5(1)(d), (e): unladen vehicle with bodywork, cabin, doors, glazing, coupling, spare
      wheels and tools. -/
  structureKg : Nat
  /-- Art. 5(1)(a): liquids. -/
  liquidsKg : Nat := 0
  /-- Art. 5(1)(b): standard equipment. -/
  equipmentKg : Nat := 0
  /-- Art. 5(1)(c): fuel in the tanks. -/
  fuelKg : Nat := 0
  /-- Art. 5(1)(c): mass of fuel at full tank capacity. -/
  fuelCapacityKg : Nat := 0
  /-- Art. 5(1)(c)(iii): gaseous, liquefied gaseous fuel or compressed air. -/
  gaseousOrAir : Bool := false
  /-- Art. 5(2)(b): machines or equipment on the load platform (excluded). -/
  loadPlatformKg : Nat := 0
  /-- Art. 5(2)(c): propulsion batteries (excluded). -/
  batteryKg : Nat := 0
  /-- Art. 5(2)(d), (e): gaseous fuel system and compressed-air tanks (excluded). -/
  gasSystemKg : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 5(1)(c): the tanks are filled to at least 90 %; gaseous fuel or compressed air may be
    counted as 0 kg. -/
def MassItems.fuelOk (m : MassItems) : Bool :=
  m.gaseousOrAir || 9 * m.fuelCapacityKg ≤ 10 * m.fuelKg

/-- Art. 5(1): the mass in running order (the excluded items of Art. 5(2) are not added). -/
def MassItems.runningOrder (m : MassItems) : Nat :=
  m.structureKg + m.liquidsKg + m.equipmentKg + (if m.gaseousOrAir then 0 else m.fuelKg)

/-- Art. 5(2)(b) to (e): load-platform machines, propulsion batteries and gaseous fuel systems
    do not change the mass in running order. -/
theorem runningOrder_excludes (m : MassItems) (a b c : Nat) :
    { m with loadPlatformKg := a, batteryKg := b, gasSystemKg := c }.runningOrder =
      m.runningOrder := rfl

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(2): the eleven exclusions. -/
inductive Exclusion where
  /-- Art. 2(2)(a): design speed not exceeding 6 km/h. -/
  | slow
  /-- Art. 2(2)(b): exclusively for the physically handicapped. -/
  | handicapped
  /-- Art. 2(2)(c): exclusively for pedestrian control. -/
  | pedestrianControlled
  /-- Art. 2(2)(d): exclusively for competition. -/
  | competition
  /-- Art. 2(2)(e): armed services, civil defence, fire services, public order, emergency
      medical services. -/
  | services
  /-- Art. 2(2)(f): agricultural or forestry vehicles, non-road machinery, machinery, motor
      vehicles under Directive 2007/46/EC. -/
  | otherRegime
  /-- Art. 2(2)(g): primarily intended for off-road use on unpaved surfaces. -/
  | offRoad
  /-- Art. 2(2)(h): pedal cycles with pedal assistance up to 250 W and 25 km/h. -/
  | pedelec
  /-- Art. 2(2)(i): self-balancing vehicles. -/
  | selfBalancing
  /-- Art. 2(2)(j): no seating position. -/
  | noSeat
  /-- Art. 2(2)(k): low R-point. -/
  | lowRPoint
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: the intended use of a vehicle, for scope. -/
structure Use where
  /-- Art. 2(1): intended to travel on public roads. -/
  publicRoads : Bool := true
  /-- Art. 1(1): the approval sought is an individual approval. -/
  individualApproval : Bool := false
  /-- Art. 2(2)(b). -/
  handicappedOnly : Bool := false
  /-- Art. 2(2)(c). -/
  pedestrianControlled : Bool := false
  /-- Art. 2(2)(d). -/
  competitionOnly : Bool := false
  /-- Art. 2(2)(e). -/
  services : Bool := false
  /-- Art. 2(2)(f). -/
  otherRegime : Bool := false
  /-- Art. 2(2)(g). -/
  offRoadPrimarily : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(h): pedal cycle with pedal assistance, at most 250 W, cut off when pedalling
    stops and at 25 km/h (Assumption 2). -/
def Vehicle.pedelec (v : Vehicle) : Bool :=
  v.pedalCycle && v.powerW ≤ 250 && v.cutsOffWhenNotPedalling && v.assistCutOffKmh ≤ 25

/-- Art. 2(2)(k): the R-point threshold, 540 mm for L1e, L3e, L4e and 400 mm otherwise. -/
def rPointThreshold : Category → Nat
  | .L1e | .L3e | .L4e => 540
  | .L2e | .L5e | .L6e | .L7e => 400

/-- Art. 2(1) second subparagraph: enduro, trial and L7e-B vehicles remain in scope although
    designed for off-road use (Assumption 1). -/
def offRoadIncluded (v : Vehicle) : Bool :=
  (specialUse v).isSome || classify v == some .L7eB1 || classify v == some .L7eB2

/-- Art. 2(2): the first exclusion that applies, if any. -/
def exclusion (v : Vehicle) (u : Use) : Option Exclusion :=
  if v.designSpeedKmh ≤ 6 then some .slow
  else if u.handicappedOnly then some .handicapped
  else if u.pedestrianControlled then some .pedestrianControlled
  else if u.competitionOnly then some .competition
  else if u.services then some .services
  else if u.otherRegime then some .otherRegime
  else if u.offRoadPrimarily && !offRoadIncluded v then some .offRoad
  else if v.pedelec then some .pedelec
  else if v.selfBalancing then some .selfBalancing
  else if v.seats == 0 then some .noSeat
  else match classify v with
    | some s => if v.rPointHeightMm ≤ rPointThreshold s.category then some .lowRPoint else none
    | none => none

/-- Arts. 1(1) and 2: the Regulation governs the type-approval of the vehicle. -/
def inScope (v : Vehicle) (u : Use) : Bool :=
  u.publicRoads && !u.individualApproval && (classify v).isSome && (exclusion v u).isNone

/-- Art. 2(2)(h): a pedelec is outside the Regulation, whatever its Annex I classification. -/
theorem pedelec_out (v : Vehicle) (u : Use) (h : v.pedelec = true) : inScope v u = false := by
  unfold inScope exclusion
  simp only [h, ↓reduceIte]
  repeat' split
  all_goals simp

/-- Art. 2(2)(a): a vehicle with a design speed of 6 km/h at most is outside the Regulation. -/
theorem slow_out (v : Vehicle) (u : Use) (h : v.designSpeedKmh ≤ 6) : inScope v u = false := by
  simp [inScope, exclusion, h]

/-! ## Advanced brake systems (Art. 22(3), Annex VIII, Annex IV point 2.3.3) -/

/-- Annex VIII: the brake requirement of a sub-category. -/
inductive BrakeRequirement where
  /-- No advanced brake system required. -/
  | none
  /-- Annex VIII (a): ABS or CBS or both, at the manufacturer's choice. -/
  | absOrCbs
  /-- Annex VIII (b): ABS. -/
  | abs
  deriving DecidableEq, Repr

/-- Annex VIII: L3e-A1 ABS or CBS, L3e-A2 and L3e-A3 ABS; enduro and trial exempt; L4e
    excluded (note 22). -/
def brakeRequirement (s : SubCategory) (sp : Option SpecialUse) : BrakeRequirement :=
  match sp with
  | some _ => .none
  | none =>
    match s with
    | .L3eA1 => .absOrCbs
    | .L3eA2 | .L3eA3 => .abs
    | _ => .none

/-- Annex IV point 2.3.3: advanced brake systems for new L3e types from 1 January 2016. -/
def absNewTypesDate : Date := ⟨2016, 1, 1⟩

/-- Annex IV point 2.3.3: advanced brake systems for existing L3e types from 1 January 2017. -/
def absExistingTypesDate : Date := ⟨2017, 1, 1⟩

/-- Annex VIII and Annex IV point 2.3.3: the requirement in force on date `d`. -/
def brakeRequirementAt (s : SubCategory) (sp : Option SpecialUse) (newType : Bool) (d : Date) :
    BrakeRequirement :=
  if (if newType then absNewTypesDate else absExistingTypesDate) ≤ d then brakeRequirement s sp
  else .none

/-- Annex VIII: whether the fitted brake systems satisfy the requirement. -/
def BrakeRequirement.satisfiedBy (r : BrakeRequirement) (hasAbs hasCbs : Bool) : Bool :=
  match r with
  | .none => true
  | .absOrCbs => hasAbs || hasCbs
  | .abs => hasAbs

/-- Annex VIII (b): an L3e-A2 or L3e-A3 road motorcycle needs ABS; CBS alone does not do. -/
theorem abs_needed_A2A3 (s : SubCategory) (hs : s = .L3eA2 ∨ s = .L3eA3) :
    (brakeRequirement s none).satisfiedBy false true = false := by
  rcases hs with rfl | rfl <;> rfl

/-- Annex VIII (a): CBS alone is enough for an L3e-A1. -/
theorem cbs_enough_A1 : (brakeRequirement .L3eA1 none).satisfiedBy false true = true := rfl

/-- Annex VIII exemption: enduro and trial motorcycles need no advanced brake system. -/
theorem special_use_exempt (s : SubCategory) (u : SpecialUse) :
    brakeRequirement s (some u) = .none := rfl

/-- Annex VIII: ABS always satisfies the requirement. -/
theorem abs_always_ok (r : BrakeRequirement) (c : Bool) : r.satisfiedBy true c = true := by
  cases r <;> rfl

/-- Annex I and Annex VIII: the ABS duty follows the sub-category, not the engine capacity: a
    125 cm3 motorcycle of 12 kW is L3e-A2 and needs ABS. -/
def bike125Strong : Vehicle :=
  { wheels := 2, hasPI := true, capacityCm3 := 125, powerW := 12000, designSpeedKmh := 120,
    massKg := 150, seats := 2 }

/-- Annex I and Annex VIII: `bike125Strong` is L3e-A2 and needs ABS (counterexample to an
    "above 125 cm3" reading). -/
theorem bike125Strong_needs_abs :
    classify bike125Strong = some .L3eA2 ∧
      brakeRequirement .L3eA2 (specialUse bike125Strong) = .abs := by decide

/-! ## Environmental steps (Annex IV, points 1.1.2.1 to 1.1.2.3) -/

/-- Annex IV: the environmental steps. -/
inductive EuroStep where
  | euro4
  | euro5
  deriving DecidableEq, Repr

/-- Annex IV points 1.1.2.1 and 1.1.2.2: L1e, L2e and L6e follow the later timetable. -/
def SubCategory.lateGroup (s : SubCategory) : Bool :=
  s.category == .L1e || s.category == .L2e || s.category == .L6e

/-- Annex IV points 1.1.2.1 to 1.1.2.3 (as amended by Regulation 2019/129): L2e-U, L6e-B,
    L3e-AxE and L3e-AxT have the deferred Euro 5 dates. -/
def deferred (s : SubCategory) (sp : Option SpecialUse) : Bool :=
  sp.isSome || s == .L2eU || s == .L6eBP || s == .L6eBU

/-- Annex IV: Euro 4 for new types. -/
def euro4NewTypes (late : Bool) : Date := if late then ⟨2017, 1, 1⟩ else ⟨2016, 1, 1⟩

/-- Annex IV: Euro 4 for existing types. -/
def euro4ExistingTypes (late : Bool) : Date := if late then ⟨2018, 1, 1⟩ else ⟨2017, 1, 1⟩

/-- Annex IV: last date of registration of Euro 4 vehicles. -/
def euro4LastRegistration (dfr : Bool) : Date := if dfr then ⟨2024, 12, 31⟩ else ⟨2020, 12, 31⟩

/-- Annex IV point 1.1.2.3: Euro 5 for new types. -/
def euro5NewTypes (dfr : Bool) : Date := if dfr then ⟨2024, 1, 1⟩ else ⟨2020, 1, 1⟩

/-- Annex IV point 1.1.2.3: Euro 5 for existing types. -/
def euro5ExistingTypes (dfr : Bool) : Date := if dfr then ⟨2025, 1, 1⟩ else ⟨2021, 1, 1⟩

/-- Annex IV: the step required on date `d`, given the Euro 4 date `d4` and the Euro 5 date
    `d5` applicable to the vehicle. -/
def stepAt (d4 d5 d : Date) : Option EuroStep :=
  if d5 ≤ d then some .euro5 else if d4 ≤ d then some .euro4 else none

/-- Annex IV: the step required on date `d` for a new type (at approval) or an existing type
    (at registration), `none` before Euro 4 (Assumption 11). -/
def requiredStep (s : SubCategory) (sp : Option SpecialUse) (newType : Bool) (d : Date) :
    Option EuroStep :=
  stepAt (if newType then euro4NewTypes s.lateGroup else euro4ExistingTypes s.lateGroup)
    (if newType then euro5NewTypes (deferred s sp) else euro5ExistingTypes (deferred s sp)) d

/-- Helper for Annex IV: once Euro 5 applies it applies on every later date. -/
theorem stepAt_euro5_stable {d4 d5 d d' : Date} (h : stepAt d4 d5 d = some .euro5)
    (hd : d ≤ d') : stepAt d4 d5 d' = some .euro5 := by
  unfold stepAt at *
  by_cases h5 : d5 ≤ d
  · have : d5 ≤ d' := by
      show d5.toDays ≤ d'.toDays
      exact Nat.le_trans h5 hd
    simp [this]
  · simp only [h5, ↓reduceIte] at h
    split at h <;> simp at h

/-- Annex IV: a Euro 4 vehicle may be registered until the last registration date. -/
def euro4Registrable (s : SubCategory) (sp : Option SpecialUse) (d : Date) : Bool :=
  d ≤ euro4LastRegistration (deferred s sp)

/-- Annex IV: the day after the last Euro 4 registration date is the Euro 5 date for existing
    types, with or without deferral: there is no gap and no overlap. -/
theorem euro4_end_meets_euro5 (b : Bool) :
    (euro4LastRegistration b).toDays + 1 = (euro5ExistingTypes b).toDays := by
  cases b <;> decide

/-- Annex IV: new types are always caught a year before existing types. -/
theorem new_before_existing (late dfr : Bool) :
    euro4NewTypes late < euro4ExistingTypes late ∧ euro5NewTypes dfr < euro5ExistingTypes dfr := by
  cases late <;> cases dfr <;> decide

/-- Annex IV: Euro 5 follows Euro 4 in every group. -/
theorem euro4_before_euro5 (late dfr : Bool) :
    euro4NewTypes late < euro5NewTypes dfr ∧ euro4ExistingTypes late < euro5ExistingTypes dfr := by
  cases late <;> cases dfr <;> decide

/-- Annex IV: once Euro 5 is required it stays required. -/
theorem euro5_stable (s : SubCategory) (sp : Option SpecialUse) (nt : Bool) {d d' : Date}
    (h : requiredStep s sp nt d = some .euro5) (hd : d ≤ d') :
    requiredStep s sp nt d' = some .euro5 :=
  stepAt_euro5_stable h hd

/-! ## Tailpipe emission limits (Annex VI (A), Art. 23(8)) -/

/-- Annex VI: propulsion class, PI (and PI hybrid) or CI (and CI hybrid, note 8). -/
inductive Ignition where
  | pi
  | ci
  deriving DecidableEq, Repr

/-- Helper for Annex VI (A): milligrams expressed in micrograms. -/
def mg (n : Nat) : Nat := n * 1000

/-- Annex VI (A): tailpipe limits after cold start, in micrograms per km; `none` means no limit
    for the pollutant. -/
structure Limits where
  /-- L1: carbon monoxide. -/
  co : Nat
  /-- L2 (L2A for Euro 5): total hydrocarbons. -/
  thc : Nat
  /-- L2B (Euro 5 only): non-methane hydrocarbons. -/
  nmhc : Option Nat
  /-- L3: oxides of nitrogen. -/
  nox : Nat
  /-- L4: particulate matter. -/
  pm : Option Nat
  deriving DecidableEq, Repr

/-- Annex VI (A1): the Euro 4 limits; `highSpeed` is a design speed of at least 130 km/h; PM for
    CI only (note 8). -/
def euro4Limits (s : SubCategory) (ig : Ignition) (highSpeed : Bool) : Limits :=
  let ciRow : Limits := ⟨mg 1000, mg 100, none, mg 550, some (mg 80)⟩
  match s with
  | .L1eA => ⟨mg 560, mg 100, none, mg 70, none⟩
  | .L1eB => ⟨mg 1000, mg 630, none, mg 170, none⟩
  | .L2eP | .L2eU => ⟨mg 1900, mg 730, none, mg 170, none⟩
  | .L3eA1 | .L3eA2 | .L3eA3 | .L4e | .L5eA | .L7eA1 | .L7eA2 =>
    match ig with
    | .pi => if highSpeed then ⟨mg 1140, mg 170, none, mg 90, none⟩
             else ⟨mg 1140, mg 380, none, mg 70, none⟩
    | .ci => ⟨mg 1000, mg 100, none, mg 300, some (mg 80)⟩
  | .L5eB | .L7eB1 | .L7eB2 | .L7eCP | .L7eCU =>
    match ig with
    | .pi => ⟨mg 2000, mg 550, none, mg 250, none⟩
    | .ci => ciRow
  | .L6eA | .L6eBP | .L6eBU =>
    match ig with
    | .pi => ⟨mg 1900, mg 730, none, mg 170, none⟩
    | .ci => ciRow

/-- Annex VI (A2): the Euro 5 limits; PM 4,5 mg/km for petrol direct injection (note 9) and CI
    (Assumption 8). -/
def euro5Limits (s : SubCategory) (ig : Ignition) (directInjection : Bool) : Limits :=
  let pm := if directInjection || ig == .ci then some 4500 else none
  match s, ig with
  | .L1eA, _ => ⟨mg 500, mg 100, some (mg 68), mg 60, pm⟩
  | _, .pi => ⟨mg 1000, mg 100, some (mg 68), mg 60, pm⟩
  | _, .ci => ⟨mg 500, mg 100, some (mg 68), mg 90, pm⟩

/-- Annex VI (A): the limits of a step. -/
def limitsFor (step : EuroStep) (s : SubCategory) (ig : Ignition) (highSpeed di : Bool) :
    Limits :=
  match step with
  | .euro4 => euro4Limits s ig highSpeed
  | .euro5 => euro5Limits s ig di

/-- Annex VI (A): measured type I results, in micrograms per km. -/
structure Results where
  /-- Carbon monoxide. -/
  co : Nat
  /-- Total hydrocarbons. -/
  thc : Nat
  /-- Non-methane hydrocarbons. -/
  nmhc : Nat := 0
  /-- Oxides of nitrogen. -/
  nox : Nat
  /-- Particulate matter. -/
  pm : Nat := 0
  deriving DecidableEq, Repr

/-- Annex VI (A): a result within an optional limit. -/
def withinOpt (lim : Option Nat) (x : Nat) : Bool :=
  match lim with
  | none => true
  | some l => x ≤ l

/-- Annex VI (A) and Art. 23(8): compliance with the limits; for enduro and trial motorcycles
    THC + NOx is compared with L2 + L3. -/
def complies (l : Limits) (r : Results) (sumThcNox : Bool) : Bool :=
  r.co ≤ l.co && withinOpt l.nmhc r.nmhc && withinOpt l.pm r.pm &&
    (if sumThcNox then r.thc + r.nox ≤ l.thc + l.nox else r.thc ≤ l.thc && r.nox ≤ l.nox)

/-- Art. 23(8): the summed limit never rejects a vehicle that meets the separate limits. -/
theorem summed_laxer (l : Limits) (r : Results) (h : complies l r false = true) :
    complies l r true = true := by
  simp only [complies, Bool.and_eq_true, decide_eq_true_eq, Bool.false_eq_true,
    ↓reduceIte] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Annex VI: Euro 5 is never laxer than Euro 4 for CO, THC and NOx, in any (sub-)category. -/
theorem euro5_stricter (s : SubCategory) (ig : Ignition) (hs di : Bool) :
    (euro5Limits s ig di).co ≤ (euro4Limits s ig hs).co ∧
      (euro5Limits s ig di).thc ≤ (euro4Limits s ig hs).thc ∧
      (euro5Limits s ig di).nox ≤ (euro4Limits s ig hs).nox := by
  cases s <;> cases ig <;> cases hs <;> cases di <;> decide

/-! ## Durability (Art. 23(3), Annex VII (A)) and endurance (Annex VIII) -/

/-- Annex VII (A): Euro 4 and Euro 5 durability mileage in km (Assumption 7). -/
def durabilityKm (s : SubCategory) (sp : Option SpecialUse) (highSpeed : Bool) : Nat :=
  match sp with
  | some .trial => 5500
  | some .enduro => 11000
  | none =>
    match s with
    | .L1eA => 5500
    | .L1eB | .L2eP | .L2eU | .L6eA | .L7eB1 | .L7eB2 => 11000
    | .L3eA1 | .L3eA2 | .L3eA3 | .L4e => if highSpeed then 35000 else 20000
    | .L5eA | .L5eB | .L6eBP | .L6eBU | .L7eCP | .L7eCU => 20000
    | .L7eA1 | .L7eA2 => 35000

/-- Art. 23(3): the three durability procedures. -/
inductive DurabilityProcedure where
  /-- Art. 23(3)(a): full mileage accumulation. -/
  | full
  /-- Art. 23(3)(b): partial mileage accumulation, at least 50 %. -/
  | partialMileage
  /-- Art. 23(3)(c): mathematical procedure with deterioration factors. -/
  | mathematical
  deriving DecidableEq, Repr

/-- Art. 23(3)(c): the mathematical procedure is available until 31 December 2024. -/
def mathematicalEnd : Date := ⟨2024, 12, 31⟩

/-- Art. 23(3)(c): the minimum mileage of the test vehicle, more than 100 km, or from
    1 January 2020 (new types) or 2021 (existing types) more than 2 500 km below 130 km/h and
    3 500 km from 130 km/h. -/
def mathematicalMinKm (newType highSpeed : Bool) (d : Date) : Nat :=
  if (if newType then (⟨2020, 1, 1⟩ : Date) else ⟨2021, 1, 1⟩) ≤ d then
    (if highSpeed then 3500 else 2500)
  else 100

/-- Art. 23(3): whether the mileage condition of the chosen procedure is met on date `d`. -/
def durabilityMileageOk (p : DurabilityProcedure) (fullKm accumulatedKm : Nat) (newType highSpeed : Bool)
    (d : Date) : Bool :=
  match p with
  | .full => fullKm ≤ accumulatedKm
  | .partialMileage => fullKm ≤ 2 * accumulatedKm
  | .mathematical => d ≤ mathematicalEnd && mathematicalMinKm newType highSpeed d < accumulatedKm

/-- Art. 23(3)(c): the deterioration factor (in thousandths, Annex VII (B), a parameter here)
    times the result is lower than the limit. -/
def mathematicalPasses (dfMilli result limit : Nat) : Bool := dfMilli * result < 1000 * limit

/-- Art. 23(3)(c): the mathematical procedure is closed from 1 January 2025. -/
theorem mathematical_closed (f a : Nat) (nt hs : Bool) (d : Date)
    (h : mathematicalEnd < d) : durabilityMileageOk .mathematical f a nt hs d = false := by
  simp only [durabilityMileageOk, Bool.and_eq_false_iff]
  left
  simp only [decide_eq_false_iff_not]
  exact Nat.not_le.mpr h

/-- Art. 23(3)(a), (b): full accumulation always satisfies the partial-mileage condition. -/
theorem full_implies_partial (f a : Nat) (nt hs : Bool) (d : Date)
    (h : durabilityMileageOk .full f a nt hs d = true) :
    durabilityMileageOk .partialMileage f a nt hs d = true := by
  simp only [durabilityMileageOk, decide_eq_true_eq] at h ⊢
  omega

/-- Annex VIII (Annex II (B) 4): endurance distance, 1,5 times the Annex VII distance, at most
    60 000 km. -/
def enduranceKm (s : SubCategory) (sp : Option SpecialUse) (highSpeed : Bool) : Nat :=
  min (durabilityKm s sp highSpeed * 3 / 2) 60000

/-- Annex VIII: the 60 000 km cap never binds, since the longest durability mileage is
    35 000 km (1,5 times is 52 500 km). -/
theorem endurance_cap_slack (s : SubCategory) (sp : Option SpecialUse) (hs : Bool) :
    enduranceKm s sp hs = durabilityKm s sp hs * 3 / 2 ∧ enduranceKm s sp hs ≤ 52500 := by
  rcases sp with _ | (_ | _) <;> cases s <;> cases hs <;> decide

/-! ## Type-approval procedures (Art. 25) -/

/-- Art. 25(6) second subparagraph: multi-stage approval only for L2e-U, L4e, L5e-B, L6e-BU and
    L7e-CU. -/
def multiStageEligible : SubCategory → Bool
  | .L2eU | .L4e | .L5eB | .L6eBU | .L7eCU => true
  | _ => false

/-- Art. 25(1): the procedures open to the manufacturer; only single-step for systems,
    components and separate technical units. -/
def procedureAvailable (subj : Subject) (p : Procedure) (s : SubCategory) : Bool :=
  match subj, p with
  | .wholeVehicle, .multiStage => multiStageEligible s
  | .wholeVehicle, _ => true
  | _, .singleStep => true
  | _, _ => false

/-- Art. 25(1) third subparagraph: systems, components and separate technical units are
    approved by single-step only. -/
theorem parts_single_step (subj : Subject) (p : Procedure) (s : SubCategory)
    (hs : subj ≠ .wholeVehicle) (h : procedureAvailable subj p s = true) : p = .singleStep := by
  cases subj <;> cases p <;> simp_all [procedureAvailable]

/-- Art. 25(6): a passenger light quadri-mobile cannot use multi-stage approval. -/
theorem no_multistage_L6eBP : procedureAvailable .wholeVehicle .multiStage .L6eBP = false := rfl

/-! ## Validity, end-of-series (Arts. 37, 44, 44a) -/

/-- Art. 37(2): grounds of invalidity of an EU type-approval (Art. 37(1): otherwise unlimited). -/
inductive InvalidityGround where
  /-- Art. 37(2)(a): new mandatory requirements, approval cannot be updated. -/
  | newRequirements
  /-- Art. 37(2)(b): production voluntarily and definitively discontinued. -/
  | discontinued
  /-- Art. 37(2)(c): expiry by a restriction under Art. 40(6). -/
  | restriction
  /-- Art. 37(2)(d): withdrawal under Art. 33(5), Art. 49(1) or Art. 52(4). -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 37(4): the granting authority informs the other authorities within one month of the
    notice of discontinuation (Reg. 1182/71). -/
def discontinuationInfoDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.months 1)

/-- Art. 44(2): the end-of-series window in months: 24 for complete, 30 for completed vehicles
    (Assumption 9). -/
def eosMonths : Completion → Option Nat
  | .complete => some 24
  | .completed => some 30
  | .incomplete => none

/-- Art. 44(1): the facts of an end-of-series vehicle. -/
structure EosVehicle where
  /-- Art. 44(2): state of completion. -/
  completion : Completion := .complete
  /-- Art. 44(7): the ground of invalidity. -/
  ground : InvalidityGround := .newRequirements
  /-- Art. 44(1) second subparagraph: within the territory of the Union. -/
  inUnion : Bool := true
  /-- Art. 44(1) second subparagraph: covered by a valid EU type-approval when produced. -/
  validAtProduction : Bool := true
  /-- Art. 44(1) second subparagraph: registered or entered into service before invalidity. -/
  registeredBefore : Bool := false
  deriving DecidableEq, Repr

/-- Art. 44(1), (2), (7): whether the vehicle may be registered on `reg`, the approval having
    become invalid on `invalidFrom`. -/
def eosEligible (v : EosVehicle) (invalidFrom reg : Date) : Bool :=
  match eosMonths v.completion with
  | none => false
  | some n => v.ground == .newRequirements && v.inUnion && v.validAtProduction &&
      !v.registeredBefore && invalidFrom ≤ reg && reg ≤ invalidFrom.addMonths n

/-- Art. 44(7): no end-of-series regime when production was voluntarily discontinued or the
    approval withdrawn. -/
theorem eos_only_new_requirements (v : EosVehicle) (a b : Date)
    (h : v.ground ≠ .newRequirements) : eosEligible v a b = false := by
  unfold eosEligible
  split
  · rfl
  · have : (v.ground == .newRequirements) = false := by simp [h]
    simp [this]

/-- Art. 44(2): the completed-vehicle window is six months longer. -/
theorem eos_completed_longer : eosMonths .completed = (eosMonths .complete).map (· + 6) := rfl

/-- Art. 44(3): last day for the national authority to decide, three months after receipt. -/
def eosDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 44(4): at most 10 % of the vehicles registered in the two preceding years, or 100 per
    Member State, whichever is higher (Assumption 9). -/
def eosQuota (registeredYearMinus1 registeredYearMinus2 : Nat) : Nat :=
  max ((registeredYearMinus1 + registeredYearMinus2) * 10 / 100) 100

/-- Art. 44(4): the quota is at least 100. -/
theorem eosQuota_ge (a b : Nat) : 100 ≤ eosQuota a b := Nat.le_max_right _ _

/-- Art. 44(4): the quota grows with registrations. -/
theorem eosQuota_mono {a b a' b' : Nat} (ha : a ≤ a') (hb : b ≤ b') :
    eosQuota a b ≤ eosQuota a' b' := by
  unfold eosQuota
  have : (a + b) * 10 / 100 ≤ (a' + b') * 10 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))
  omega

/-- Art. 44a(1): the invalidity date covered by the COVID-19 derogation. -/
def covidInvalidityDate : Date := ⟨2021, 1, 1⟩

/-- Art. 44a(1): last day of the COVID-19 end-of-series period. -/
def covidEosEnd : Date := ⟨2021, 12, 31⟩

/-- Art. 44a(2): stock reference date. -/
def covidStockDate : Date := ⟨2020, 3, 15⟩

/-- Art. 44a(5): Member States inform the Commission by 1 July 2021. -/
def covidReportDate : Date := ⟨2021, 7, 1⟩

/-- Art. 44a(1), (2): registration as "2021 - end-of-series" of the `n`th vehicle of a type
    invalid on `invalidFrom` under ground `g`, with `stock` vehicles in stock on
    15 March 2020 (Assumption 10). -/
def covidEosEligible (g : InvalidityGround) (invalidFrom reg : Date) (n stock : Nat) : Bool :=
  g == .newRequirements && invalidFrom == covidInvalidityDate && reg ≤ covidEosEnd &&
    decide (1 ≤ n) && n ≤ stock

/-- Art. 44a(3): the national authority decides within a month of the request. -/
def covidDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 1)

/-- Art. 44a(3): the decision deadline never falls before the request. -/
theorem covid_decision_after_request (hol : List Date) (r : Date) (hr : r.Valid) :
    r.toDays ≤ covidDecisionDeadline hol r := by
  unfold covidDecisionDeadline
  exact Nat.le_trans (by
    show r.toDays ≤ (Period.months 1).lastDay r
    unfold Period.lastDay
    exact Date.toDays_le_addMonths hr 1) (lastDay_le_periodEnd hol r (.months 1))

/-! ## New technologies and small series (Arts. 40, 42, 43, Annex III) -/

/-- Art. 40(2): conditions for an exemption for new technologies or concepts. -/
def newTechGrantable (reasonsStated implicationsDescribed testsProveEquivalence : Bool) : Bool :=
  reasonsStated && implicationsDescribed && testsProveEquivalence

/-- Art. 40(6): an authorised exemption is valid for at least 36 months. -/
def newTechMinValidityEnd (authorised : Date) : Date := authorised.addMonths 36

/-- Art. 40(7): the provisional approval is revoked six months after the Commission's refusal. -/
def provisionalRevocation (refusal : Date) : Date := refusal.addMonths 6

/-- Art. 40(4), (5): the provisional approval is valid in the granting Member State and in those
    that accept it in writing. -/
def provisionalValidIn (granting other : String) (acceptedInWriting : Bool) : Bool :=
  granting == other || acceptedInWriting

/-- Annex III: annual small-series limits per type (Assumption 7). -/
def smallSeriesLimit : SubCategory → Nat
  | .L1eA | .L1eB | .L2eP | .L2eU => 50
  | .L3eA1 | .L3eA2 | .L3eA3 => 75
  | .L4e => 150
  | .L5eA => 75
  | .L5eB => 150
  | .L6eA => 30
  | .L6eBP | .L6eBU => 150
  | .L7eA1 | .L7eA2 => 30
  | .L7eB1 | .L7eB2 => 50
  | .L7eCP | .L7eCU => 150

/-- Annex III: no small series exceeds 150 units a year. -/
theorem smallSeries_le (s : SubCategory) : smallSeriesLimit s ≤ 150 := by
  cases s <;> decide

/-- Art. 42(1): the number of units made available in a Member State in a year is within the
    limit. -/
def withinSmallSeries (s : SubCategory) (units : Nat) : Bool := units ≤ smallSeriesLimit s

/-- Art. 42(2): a waiver is lawful only with reasonable grounds and, for substantive
    requirements, relevant alternative requirements. -/
def waiverLawful (substantive reasonableGrounds alternativeRequirements : Bool) : Bool :=
  reasonableGrounds && (!substantive || alternativeRequirements)

/-- Art. 42(6): a national small-series approval is valid only in the granting Member State. -/
def smallSeriesValidIn (granting other : String) : Bool := granting == other

/-- Art. 42(8): last day for a designated Member State to decide, three months after receipt. -/
def smallSeriesDecisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 42(9): the other Member State accepts unless it has reasonable grounds to believe the
    requirements are not equivalent. -/
def smallSeriesAccepted (groundsOfNonEquivalence : Bool) : Bool := !groundsOfNonEquivalence

/-- Art. 43: whether a vehicle subject to EU whole-vehicle type-approval may be registered; an
    incomplete vehicle may be made available but its registration may be refused. -/
def registrable (validCoc : Bool) (c : Completion) (refusedAsIncomplete : Bool) : Bool :=
  validCoc && !(c == .incomplete && refusedAsIncomplete)

/-- Art. 43: no registration without a valid certificate of conformity. -/
theorem no_coc_no_registration (c : Completion) (r : Bool) : registrable false c r = false := rfl

/-! ## Transitional provisions (Art. 77) -/

/-- Art. 77(1): approvals granted before 1 January 2016 are not invalidated. -/
def transitionCutoff : Date := ⟨2016, 1, 1⟩

/-- Art. 77(3): new L1e, L2e and L6e types may be approved under Directive 2002/24/EC until
    31 December 2016. -/
def legacyApprovalEnd : Date := ⟨2016, 12, 31⟩

/-- Art. 77(3) and Art. 81: whether a new type may be approved under Directive 2002/24/EC on
    date `d`. -/
def legacyApprovalAvailable (c : Category) (d : Date) : Bool :=
  if c == .L1e || c == .L2e || c == .L6e then d ≤ legacyApprovalEnd else d < repealDate

/-- Art. 77(2) and Annex IV: an approval under the repealed Directives remains valid until the
    existing-types date (Euro 4 timetable) of its group. -/
def legacyValidOn (s : SubCategory) (d : Date) : Bool := d < euro4ExistingTypes s.lateGroup

/-- Art. 77(5): early approvals under this Regulation by 31 December 2015. -/
def earlyApprovalEnd : Date := ⟨2015, 12, 31⟩

/-- Art. 77(3): the legacy window for L1e, L2e and L6e ends exactly one day before Euro 4
    becomes mandatory for their new types. -/
theorem legacy_meets_euro4 : legacyApprovalEnd.toDays + 1 = (euro4NewTypes true).toDays := by
  decide

end EuLaw.Transport.LCategoryVehicles
