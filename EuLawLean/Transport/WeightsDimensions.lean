import EuLawLean.Time.Calendar
import EuLawLean.Climate.HeavyDutyCO2
import EuLawLean.Transport.CombinedTransport

/-!
# Directive 96/53/EC: maximum authorised dimensions and weights of road vehicles

Source: Council Directive 96/53/EC of 25 July 1996 laying down for certain road vehicles
circulating within the Community the maximum authorised dimensions in national and international
traffic and the maximum authorised weights in international traffic, OJ L 235, 17.9.1996, p. 59,
ELI <http://data.europa.eu/eli/dir/1996/53/oj>, CELEX 31996L0053.

Version used: the consolidated text 01996L0053-20190814, retrieved from CELLAR, which includes
Directive 2002/7/EC (OJ L 67, 9.3.2002, p. 47), Directive (EU) 2015/719 (OJ L 115, 6.5.2015,
p. 1, with its corrigendum OJ L 277, 27.10.2022, p. 314), Decision (EU) 2019/984 (OJ L 164,
20.6.2019, p. 30) and Regulation (EU) 2019/1242 (OJ L 198, 25.7.2019, p. 202). CELLAR records no
act amending this Directive after Regulation 2019/1242: no 2024 revision is recorded as amending
it. Pending proposals were not checked against their text; none is modelled.

## Units

Lengths in millimetres, weights in kilograms (one tonne is 1 000 kg; Art. 2 defines the tonne as
the weight of the mass of a tonne, 9,8 kN), shares in basis points.

## Checked figures and rules

* Art. 1(1): dimensions of M2, M3 and their O trailers, N2, N3 and their O3, O4 trailers;
  Art. 1(2): the weights are circulation standards; Art. 1(3): articulated buses with more than
  one articulated section are excluded.
* Art. 2: conditioned vehicle (side walls each at least 45 mm), bus (more than nine seats
  including the driver's), the five alternative fuels, alternatively fuelled vehicle,
  zero-emission vehicle (point (11) of Art. 3 of Regulation 2019/1242, reused from
  `Climate.HeavyDutyCO2`), intermodal transport operation (combined transport under Art. 1 of
  Directive 92/106, reused from `Transport.CombinedTransport`, or waterborne with a road leg of at
  most 150 km, extendable to the nearest suitable terminal), containers or swap bodies up to
  45 feet in total; dimensions measured with no positive tolerances.
* Art. 3(1): free circulation in international traffic (weights and dimensions) and in national
  traffic (dimensions only) of vehicles registered elsewhere that comply with Annex I;
  Art. 3(3): ATP certificate for conditioned vehicles.
* Art. 4(1), (2): points binding and points open to derogation in national traffic, for goods and
  for passengers; Art. 4(3): special permits for indivisible loads; Art. 4(4): specialised
  operations and the modular concept; Art. 4(5): trials; Art. 4(7): old buses until
  31 December 2020.
* Art. 5: articulated vehicles put into circulation before 1 January 1991 are deemed to comply
  with points 1.6 and 4.4 up to 15,50 m.
* Art. 6: the three forms of proof of compliance; random checks on weights, checks on dimensions
  only on suspicion; the bracketed "44 tonnes" for point 2.2.2(c) vehicles.
* Art. 7: local restrictions on certain roads or civil engineering structures.
* Art. 8b: rear aerodynamic devices may exceed point 1.1; no increase in loading length; point
  1.5 still applies; type-approval above 500 mm; folded, at most 20 cm over the maximum length;
  application conditional on Art. 8b(5); Commission assessment by 27 May 2017.
* Art. 9a: improved cabs may exceed point 1.1 from 1 September 2020; no increase in load
  capacity; type-approval by 1 November 2019.
* Art. 10: repeal of Directive 85/3/EEC, its amendments and Directive 86/364/EEC (Annex IV,
  Part A) from the date of Art. 11.
* Art. 10b: the increased weights of alternatively fuelled and zero-emission vehicles apply only
  in points 2.2.1 to 2.2.4, 2.3.1, 2.3.2 and 2.4; the axle limits of point 3 still apply; the
  additional weight follows the manufacturer's documentation.
* Art. 10c: plus 15 cm on point 1.1 and point 1.6 for 45-foot containers or swap bodies in an
  intermodal transport operation.
* Art. 10d: measures by 27 May 2021; no on-board weighing equipment required of vehicles
  registered in another Member State; automatic systems used to impose penalties are certified;
  implementing acts by 27 May 2016.
* Art. 10g: report every two years, by 30 September of the following year.
* Art. 10h: delegation for five years from 26 May 2015, report nine months and opposition three
  months before the end; objection period of two months, extendable by two.
* Art. 10i: examination procedure; no opinion, no adoption.
* Art. 10j: report by 8 May 2020, available at least six months before any proposal.
* Art. 11: transposition by 17 September 1997. Art. 12: entry into force on the day of
  publication, 17 September 1996. Art. 13: addressed to the Member States.
* Annex I, point 1: lengths 12,00 m (motor vehicle other than a bus, trailer), 16,50 m
  (articulated vehicle), 18,75 m (road train, articulated bus, bus with trailer), 13,50 m (bus with
  two axles), 15,00 m (bus with more than two axles); width 2,55 m, 2,60 m for conditioned
  superstructures; height 4,00 m; swept circle 12,50 m and 5,30 m; buses 0,60 m outside the
  plane; 12,00 m king pin to rear; 15,65 m and 16,40 m for road trains.
* Annex I, point 2: trailers 18 t and 24 t; five or six axle road trains and articulated
  vehicles 40 t; intermodal 45-foot transport 44 t (three-axle motor vehicle) and 42 t (two-axle
  motor vehicle); four-axle road trains 36 t; four-axle articulated vehicles 36 t, plus a 2 t
  margin above 1,8 m under conditions; two-axle motor vehicles 18 t, buses 19,5 t; three-axle
  motor vehicles 25 t or 26 t; four-axle motor vehicles with two steering axles 32 t; three-axle
  articulated buses 28 t; additional weight of at most 1 t (alternative fuel) or 2 t
  (zero-emission technology).
* Annex I, point 3: single non-driving axle 10 t; tandem axles of trailers 11, 16, 18, 20 t; tri-
  axles 21 and 24 t; driving axle 11,5 t; tandem axles of motor vehicles 11,5, 16, 18 or 19 t.
* Annex I, point 4: driving axle at least 25 % of the laden weight in international traffic;
  3,00 m between the road train axles; four-axle motor vehicle at most five times its wheelbase;
  2,04 m from king pin to front of the semi-trailer.
* Annex II: air suspension (at least 75 % of the spring effect) and the equivalence criteria
  (hydraulic dampers, damping above 20 %, at most 50 % of it without dampers, at most 2,0 Hz).

## Case law (operative part read on CELLAR in this run)

* C-127/17 Commission v Poland (judgment of 21 March 2019): Poland failed to fulfil its
  obligations under Arts. 3 and 7, read with points 3.1 and 3.4 of Annex I, by requiring special
  permits to circulate on certain public roads. Grounds: international traffic is any circulation
  over the territory of at least two countries, whatever the road (para. 52); Art. 7 is an
  exception to be interpreted restrictively (para. 80); restrictions with far-reaching effects
  are not limited to "certain" roads (para. 85).

The last part of the module covers the weights columns of the proof of compliance (Art. 6), local
road limits (Art. 7), yearly checks and weighing equipment (Art. 10d), penalties (Art. 10e), the
shipper's statement (Art. 10f) and the committee (Art. 10i).

Outside the model: the delegated acts on the list of alternative fuels (Art. 10b, fourth
paragraph), the plate of Annex III, the test procedures of Annex II, the correlation table
(Annex V).

## Assumptions

1. A configuration with no row in Annex I, point 2 or 3 (for instance a tri-axle spaced over
   1,4 m, a motor vehicle tandem spaced 1,8 m or more, a four-axle motor vehicle with two steering
   axles without the drive conditions) has no harmonised limit (`none`) and does not benefit from
   Art. 3(1).
2. The additional weight is the manufacturer's documented figure capped at 1 t or 2 t; the caps do
   not stack. A combination "including" a zero-emission vehicle takes the 2 t cap even if it is
   also alternatively fuelled.
3. The line "Zero-emission vehicles" of point 2.3.1, which refers to the 18 t limit, covers
   two-axle motor vehicles other than buses only; two-axle buses (19,5 t) get no increase.
4. Point 2.2.4.2: the 2 t margin needs the 18 t of the motor vehicle and the 20 t of the tandem
   axle as written, even for an alternatively fuelled motor vehicle; the alternative fuel increase
   is added on top of the 38 t.
5. Point 1.2: the 2,60 m limit is applied to the vehicle when its widest part is a conditioned
   superstructure, container or swap body.
6. Art. 8b(3)(c): the folded devices are measured against the maximum length that otherwise
   applies, including the Art. 9a and Art. 10c extensions. Art. 8b(5) gives no calendar date; its
   application is an input.
7. Art. 2, intermodal transport operation, point (b): the 150 km are counted in the territory of
   the Union; the exceedance to the nearest suitable terminal is an input for its conditions (i)
   and (ii).
8. Art. 4(3): the special permit concerns the figures of point 1 that set maxima (points 1.1,
   1.2, 1.3, 1.6, 1.7 and 1.8).
9. Art. 4(4): "points 1.4 to 1.8" is read as 1.4, 1.5, 1.6, 1.7 and 1.8, without the
   passenger points 1.4a and 1.5a inserted later by Directive 2002/7.
10. Art. 2, intermodal transport operation, point (a): the combined transport operation must
    carry a container or swap body (`LoadUnit` of `Transport.CombinedTransport`).
11. Art. 3(1): compliance with Annex I is computed from the length, width, height, maximum
    weight, axle weights and, in international traffic, the driving axle share; the same test
    applies to refusals on grounds of weights and of dimensions.
12. Art. 7: whether a national rule is limited to certain roads or structures, and applies
   irrespective of registration, is an input (C-127/17, paras. 80 and 85).
13. Art. 10h(5): the extension adds two months to the end of the first two-month period.
14. Annex IV, Part A, of the consolidated text reads "Directive 83/3/EEC"; Part B and the title of
    Directive 86/364/EEC show that Directive 85/3/EEC is meant.
-/

namespace EuLaw.Transport.WeightsDimensions

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1(1)(a): vehicle categories of Annex II to Directive 2007/46/EC. -/
inductive Category where
  /-- Passenger cars. -/
  | M1
  /-- Buses up to 5 t. -/
  | M2
  /-- Buses over 5 t. -/
  | M3
  /-- Light goods vehicles. -/
  | N1
  /-- Goods vehicles from 3,5 t to 12 t. -/
  | N2
  /-- Goods vehicles over 12 t. -/
  | N3
  /-- Trailers up to 0,75 t. -/
  | O1
  /-- Trailers from 0,75 t to 3,5 t. -/
  | O2
  /-- Trailers from 3,5 t to 10 t. -/
  | O3
  /-- Trailers over 10 t. -/
  | O4
  deriving DecidableEq, Repr

/-- Art. 1(1)(a) and (3): the Directive applies to M2, M3 and their trailers of category O, to
    N2, N3 and their trailers of categories O3 and O4, but not to articulated buses with more
    than one articulated section. `drawnByBus` says whether an O1 or O2 trailer is drawn by an M2
    or M3 bus. -/
def inScope (c : Category) (drawnByBus : Bool) (articulatedSections : Nat) : Bool :=
  decide (articulatedSections ≤ 1) &&
    match c with
    | .M2 | .M3 | .N2 | .N3 | .O3 | .O4 => true
    | .O1 | .O2 => drawnByBus
    | .M1 | .N1 => false

/-! ## Art. 2: definitions -/

/-- Art. 2: minimum thickness, in mm, of each side wall of a conditioned vehicle. -/
def conditionedWallMm : Nat := 45

/-- Art. 2: conditioned vehicle: superstructures equipped for carriage at controlled
    temperatures, each side wall, insulation included, at least 45 mm thick. -/
def isConditioned (controlledTemperature : Bool) (leftWallMm rightWallMm : Nat) : Bool :=
  controlledTemperature && decide (conditionedWallMm ≤ leftWallMm) &&
    decide (conditionedWallMm ≤ rightWallMm)

/-- Art. 2: bus: more than nine seats including the driver's seat, constructed and equipped to
    carry passengers and their luggage. -/
def isBus (passengerVehicle : Bool) (seatsInclDriver : Nat) : Bool :=
  passengerVehicle && decide (9 < seatsInclDriver)

/-- Art. 2: energy sources; all but fossil oil are alternative fuels under points (a) to (e). -/
inductive Energy where
  /-- Fossil oil (diesel, petrol). -/
  | fossilOil
  /-- Art. 2, alternative fuels (a): electricity. -/
  | electricity
  /-- Art. 2, alternative fuels (b): hydrogen. -/
  | hydrogen
  /-- Art. 2, alternative fuels (c): natural gas including biomethane, CNG or LNG. -/
  | naturalGas
  /-- Art. 2, alternative fuels (d): liquefied petroleum gas. -/
  | lpg
  /-- Art. 2, alternative fuels (e): mechanical energy from on-board storage or sources. -/
  | onBoardMechanical
  deriving DecidableEq, Repr

/-- Art. 2: whether an energy source is an alternative fuel. -/
def Energy.isAlternative : Energy → Bool
  | .fossilOil => false
  | _ => true

/-- Art. 2: alternatively fuelled vehicle: a motor vehicle powered wholly or in part by an
    alternative fuel and approved under Directive 2007/46/EC. -/
def isAlternativelyFuelled (energies : List Energy) (approved : Bool) : Bool :=
  approved && energies.any Energy.isAlternative

/-- Art. 2: zero-emission vehicle as defined in point (11) of Art. 3 of Regulation 2019/1242,
    reused from `Climate.HeavyDutyCO2`, which models limb (a) of that point (motor vehicles). -/
def isZeroEmissionVehicle (hasICE passenger : Bool) (mgPerUnit : Nat) : Bool :=
  EuLaw.Climate.HeavyDutyCO2.isZeroEmission hasICE passenger mgPerUnit

/-- Art. 2, intermodal transport operation: maximum total length of the containers or swap
    bodies, in feet. -/
def maxIntermodalFeet : Nat := 45

/-- Art. 2, intermodal transport operation (b): maximum length in km of the initial or final
    road leg. -/
def maxWaterborneRoadLegKm : Nat := 150

/-- Art. 2, intermodal transport operation: the load carried. -/
structure IntermodalLoad where
  /-- Only containers or swap bodies. -/
  containersOrSwapBodies : Bool
  /-- Their total length in feet. -/
  totalLengthFeet : Nat
  deriving DecidableEq, Repr

/-- Art. 2, intermodal transport operation: the two limbs. -/
inductive IntermodalLeg where
  /-- Point (a): combined transport under Art. 1 of Directive 92/106/EEC. -/
  | combined (op : CombinedTransport.Operation)
  /-- Point (b): waterborne transport; the road leg in km in the Union, whether it runs to the
      nearest suitable terminal, and whether the 150 km may be exceeded for this vehicle
      (`mayExceed150`). -/
  | waterborne (roadLegKm : Nat) (toNearestTerminal : Bool) (mayExceed : Bool)
  deriving DecidableEq, Repr

/-- Art. 2, intermodal transport operation (b)(i) and (ii): the 150 km may be exceeded for
    vehicles under point 2.2.2(a) or (b) of Annex I, and for vehicles under point 2.2.2(c) or (d)
    where the Member State permits it. -/
def mayExceed150 (point222ab point222cd memberStatePermits : Bool) : Bool :=
  point222ab || (point222cd && memberStatePermits)

/-- Art. 2: intermodal transport operation (Assumption 7). -/
def isIntermodal (load : IntermodalLoad) : IntermodalLeg → Bool
  | .combined op =>
      (match op.unit with
       | .container _ | .swapBody => true
       | _ => false) &&
      load.containersOrSwapBodies && decide (0 < load.totalLengthFeet) &&
        decide (load.totalLengthFeet ≤ maxIntermodalFeet) && op.qualifies
  | .waterborne km nearest exceed =>
      load.containersOrSwapBodies && decide (0 < load.totalLengthFeet) &&
        decide (load.totalLengthFeet ≤ maxIntermodalFeet) &&
        (decide (km ≤ maxWaterborneRoadLegKm) || (nearest && exceed))

/-! ## Annex I, point 1: dimensions -/

/-- Annex I, point 1.1: the length classes. -/
inductive LengthClass where
  /-- Motor vehicle other than a bus. -/
  | motorVehicle
  /-- Trailer. -/
  | trailer
  /-- Articulated vehicle. -/
  | articulatedVehicle
  /-- Road train. -/
  | roadTrain
  /-- Articulated bus. -/
  | articulatedBus
  /-- Bus with two axles. -/
  | busTwoAxles
  /-- Bus with more than two axles. -/
  | busMoreAxles
  /-- Bus and trailer. -/
  | busWithTrailer
  deriving DecidableEq, Repr

/-- Annex I, point 1.1: maximum length in mm. -/
def maxLengthMm : LengthClass → Nat
  | .motorVehicle => 12000
  | .trailer => 12000
  | .articulatedVehicle => 16500
  | .roadTrain => 18750
  | .articulatedBus => 18750
  | .busTwoAxles => 13500
  | .busMoreAxles => 15000
  | .busWithTrailer => 18750

/-- Annex I, point 1.2: maximum width in mm, 2,55 m, or 2,60 m for superstructures of
    conditioned vehicles and conditioned containers or swap bodies (Assumption 5). -/
def maxWidthMm (conditioned : Bool) : Nat := if conditioned then 2600 else 2550

/-- Annex I, point 1.3: maximum height of any vehicle, 4,00 m. -/
def maxHeightMm : Nat := 4000

/-- Annex I, point 1.5: outer radius of the swept circle, 12,50 m. -/
def turningOuterMm : Nat := 12500

/-- Annex I, point 1.5: inner radius of the swept circle, 5,30 m. -/
def turningInnerMm : Nat := 5300

/-- Annex I, point 1.5a: a bus may move outside the vertical plane by at most 0,60 m. -/
def busSweepOutMm : Nat := 600

/-- Annex I, point 1.6: king pin to rear of a semi-trailer, 12,00 m. -/
def kingPinToRearMm : Nat := 12000

/-- Annex I, point 1.7: road train loading area less the gap, 15,65 m. -/
def roadTrainLoadingNetMm : Nat := 15650

/-- Annex I, point 1.8: road train loading area, 16,40 m. -/
def roadTrainLoadingMm : Nat := 16400

/-- Annex I, point 4.2: minimum distance between the rear axle of the motor vehicle and the front
    axle of the trailer, 3,00 m. -/
def roadTrainAxleGapMm : Nat := 3000

/-- Annex I, point 4.4: maximum horizontal distance from the king pin to any point at the front of
    the semi-trailer, 2,04 m. -/
def kingPinToFrontMm : Nat := 2040

/-- Annex I, point 1.5: the vehicle turns within the swept circle (radii in mm). -/
def turnsWithin (outerMm innerMm : Nat) : Bool :=
  decide (outerMm ≤ turningOuterMm) && decide (turningInnerMm ≤ innerMm)

/-- Art. 10c: extension in mm of points 1.1 and 1.6 for 45-foot containers or swap bodies in an
    intermodal transport operation. -/
def art10cExtraMm : Nat := 150

/-- Art. 8b(2): aerodynamic devices longer than 500 mm must be type-approved. -/
def aeroTypeApprovalAboveMm : Nat := 500

/-- Art. 8b(3)(c): folded devices exceed the maximum length by at most 20 cm. -/
def aeroRetractedToleranceMm : Nat := 200

/-- Art. 9a(3): the cab derogation applies from 1 September 2020. -/
def art9aFrom : Date := ⟨2020, 9, 1⟩

/-- Art. 9a(3): whether the cab derogation applies on a date. -/
def art9aApplies (d : Date) : Bool := decide (art9aFrom ≤ d)

/-- Annex I, point 1.1, with Arts. 8b, 9a and 10c: the length data of a vehicle. -/
structure LengthCase where
  /-- Annex I, point 1.1: the length class. -/
  cls : LengthClass
  /-- The overall length in mm, rear aerodynamic devices deployed. -/
  lengthMm : Nat
  /-- Art. 8b(1): length of the rear aerodynamic devices when deployed (0 if none). -/
  aeroDeployedMm : Nat := 0
  /-- Art. 8b(3)(c): length of those devices when folded or retracted. -/
  aeroRetractedMm : Nat := 0
  /-- Art. 8b(2): the devices are type-approved under Directive 2007/46/EC. -/
  aeroTypeApproved : Bool := false
  /-- Art. 9a(1): length added by an approved cab with improved performance (0 if none). -/
  cabExtraMm : Nat := 0
  /-- Arts. 8b(1) and 9a(1): no increase in loading length or load capacity. -/
  noLoadIncrease : Bool := true
  /-- Arts. 8b(1) and 9a(1): the vehicle complies with point 1.5 of Annex I. -/
  meetsTurningCircle : Bool := true
  /-- Art. 10c: carries a 45-foot container or swap body in an intermodal transport operation. -/
  carries45ftIntermodal : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8b(1), (2) and (5): the rear aerodynamic devices are disregarded for point 1.1. -/
def LengthCase.aeroCounted (c : LengthCase) (art8bApplies : Bool) : Bool :=
  art8bApplies && decide (0 < c.aeroDeployedMm) &&
    (decide (c.aeroDeployedMm ≤ aeroTypeApprovalAboveMm) || c.aeroTypeApproved) &&
    c.noLoadIncrease && c.meetsTurningCircle

/-- Art. 9a(1) and (3): the cab excess is allowed. -/
def LengthCase.cabCounted (c : LengthCase) (d : Date) : Bool :=
  art9aApplies d && decide (0 < c.cabExtraMm) && c.noLoadIncrease && c.meetsTurningCircle

/-- Annex I, point 1.1, with Art. 10c: the maximum length before the Art. 9a excess. -/
def LengthCase.baseMaxMm (c : LengthCase) : Nat :=
  maxLengthMm c.cls + (if c.carries45ftIntermodal then art10cExtraMm else 0)

/-- Annex I, point 1.1, with Arts. 9a and 10c: the maximum length on a date. -/
def LengthCase.allowedMm (c : LengthCase) (d : Date) : Nat :=
  c.baseMaxMm + (if c.cabCounted d then c.cabExtraMm else 0)

/-- Annex I, point 1.1, with Arts. 8b, 9a and 10c: the length complies (Assumption 6). -/
def LengthCase.ok (c : LengthCase) (d : Date) (art8bApplies : Bool) : Bool :=
  if c.aeroCounted art8bApplies then
    decide (c.lengthMm - c.aeroDeployedMm ≤ c.allowedMm d) &&
      decide (c.lengthMm - c.aeroDeployedMm + c.aeroRetractedMm ≤
        c.allowedMm d + aeroRetractedToleranceMm)
  else decide (c.lengthMm ≤ c.allowedMm d)

/-- Annex I, point 1.6, with Art. 10c: maximum king pin to rear distance in mm. -/
def kingPinToRearMaxMm (carries45ftIntermodal : Bool) : Nat :=
  kingPinToRearMm + (if carries45ftIntermodal then art10cExtraMm else 0)

/-- Art. 5: articulated vehicles put into circulation before 1 January 1991. -/
def art5Cutoff : Date := ⟨1991, 1, 1⟩

/-- Art. 5: maximum total length, 15,50 m, of such articulated vehicles. -/
def art5MaxLengthMm : Nat := 15500

/-- Art. 5: an articulated vehicle put into circulation before 1 January 1991 is deemed to comply
    with points 1.6 and 4.4 of Annex I for Art. 3 if its total length is at most 15,50 m. -/
def art5Deemed (putIntoCirculation : Date) (totalLengthMm : Nat) : Bool :=
  decide (putIntoCirculation < art5Cutoff) && decide (totalLengthMm ≤ art5MaxLengthMm)

/-- Annex I, point 1.6 and 4.4, with Arts. 5 and 10c: the semi-trailer geometry complies. -/
def semiTrailerGeometryOk (putIntoCirculation : Date) (totalLengthMm kingPinRearMm
    kingPinFrontMm : Nat) (carries45ftIntermodal : Bool) : Bool :=
  art5Deemed putIntoCirculation totalLengthMm ||
    (decide (kingPinRearMm ≤ kingPinToRearMaxMm carries45ftIntermodal) &&
      decide (kingPinFrontMm ≤ kingPinToFrontMm))

/-! ## Annex II: air suspension and equivalent suspensions -/

/-- Annex II, point 1: air suspension: at least 75 % of the spring effect from the air spring. -/
def isAirSuspension (airSpringShareBp : Nat) : Bool := decide (7500 ≤ airSpringShareBp)

/-- Annex II, point 2: measurements of a non-air suspension. -/
structure SuspensionTest where
  /-- Point 2.2: hydraulic dampers on each axle. -/
  dampersOnEachAxle : Bool
  /-- Point 2.3: mean damping ratio D, in basis points of critical damping. -/
  dampingBp : Nat
  /-- Point 2.4: damping ratio with all dampers removed or incapacitated, in basis points. -/
  dampingWithoutDampersBp : Nat
  /-- Point 2.5: frequency of the sprung mass, in hundredths of a hertz. -/
  frequencyCentiHz : Nat
  deriving DecidableEq, Repr

/-- Annex II, points 2.2 to 2.5: the suspension is equivalent to air suspension. -/
def SuspensionTest.equivalent (t : SuspensionTest) : Bool :=
  t.dampersOnEachAxle && decide (2000 < t.dampingBp) &&
    decide (2 * t.dampingWithoutDampersBp ≤ t.dampingBp) && decide (t.frequencyCentiHz ≤ 200)

/-- Annex I, points 2.3.2, 2.3.3 and 3.5.3: the driving axle or axles. -/
structure DriveAxles where
  /-- Twin tyres on the driving axle (each driving axle). -/
  twinTyres : Bool
  /-- Air suspension or a suspension recognised as equivalent under Annex II. -/
  airOrEquivalent : Bool
  /-- The maximum weight of each driving axle, in kg. -/
  maxEachAxleKg : Nat
  deriving DecidableEq, Repr

/-- Annex I, points 2.3.2, 2.3.3 and 3.5.3: twin tyres and air or equivalent suspension, or twin
    tyres on each driving axle with at most 9,5 t on each axle. -/
def DriveAxles.enhanced (a : DriveAxles) : Bool :=
  a.twinTyres && (a.airOrEquivalent || decide (a.maxEachAxleKg ≤ 9500))

/-! ## Annex I, point 2 and Art. 10b: maximum authorised weights -/

/-- Annex I, point 2: the vehicle or combination. -/
inductive Config where
  /-- Point 2.1: a trailer forming part of a combination. -/
  | trailer (axles : Nat)
  /-- Points 2.2.1 and 2.2.3: a road train. -/
  | roadTrain (motorAxles trailerAxles : Nat)
  /-- Points 2.2.2 and 2.2.4: an articulated vehicle; whether it carries 45-foot units in an
      intermodal operation, the spacing of the semi-trailer axles in mm, and whether the margin
      conditions of point 2.2.4.2 are met. -/
  | articulated (motorAxles semiAxles : Nat) (intermodal : Bool) (semiAxleSpacingMm : Nat)
      (marginConditions : Bool)
  /-- Points 2.3.1 to 2.3.3: a motor vehicle; whether it is a bus, has two steering axles, and
      meets the drive conditions (`DriveAxles.enhanced`). -/
  | motorVehicle (axles : Nat) (bus twoSteeringAxles enhancedDrive : Bool)
  /-- Point 2.4: an articulated bus. -/
  | articulatedBus (axles : Nat)
  deriving DecidableEq, Repr

/-- Annex I, point 2.2.4.2: the margin conditions: the motor vehicle within 18 t, the tandem axle
    of the semi-trailer within 20 t, the driving axle with twin tyres and air or equivalent
    suspension (Assumption 4). -/
def marginConditionsMet (motorVehicleKg tandemKg : Nat) (twinTyresAir : Bool) : Bool :=
  decide (motorVehicleKg ≤ 18000) && decide (tandemKg ≤ 20000) && twinTyresAir

/-- Annex I, point 2: maximum authorised weight in kg before any additional weight for
    alternative fuel or zero-emission technology; `none` where the text has no row
    (Assumption 1). -/
def baseMaxKg : Config → Option Nat
  | .trailer a => if a = 2 then some 18000 else if a = 3 then some 24000 else none
  | .roadTrain m t =>
      if (m = 2 ∧ t = 3) ∨ (m = 3 ∧ (t = 2 ∨ t = 3)) then some 40000
      else if m = 2 ∧ t = 2 then some 36000 else none
  | .articulated m s im d mg =>
      if m = 3 ∧ (s = 2 ∨ s = 3) then some (if im then 44000 else 40000)
      else if m = 2 ∧ s = 3 then some (if im then 42000 else 40000)
      else if m = 2 ∧ s = 2 then
        (if d < 1300 then none else if d ≤ 1800 then some 36000
         else some (if mg then 38000 else 36000))
      else none
  | .motorVehicle a bus two e =>
      if a = 2 then some (if bus then 19500 else 18000)
      else if a = 3 then some (if e then 26000 else 25000)
      else if a = 4 ∧ two = true ∧ e = true then some 32000 else none
  | .articulatedBus a => if a = 3 then some 28000 else none

/-- Art. 10b, first paragraph: the increase applies only in points 2.2.1 to 2.2.4, 2.3.1 (other
    than buses), 2.3.2 and 2.4; not to trailers (point 2.1), two-axle buses or point 2.3.3. -/
def Config.increaseEligible : Config → Bool
  | .trailer _ => false
  | .roadTrain _ _ => true
  | .articulated _ _ _ _ _ => true
  | .motorVehicle a bus _ _ => (a == 2 && !bus) || a == 3
  | .articulatedBus _ => true

/-- Art. 10b and Annex I, point 2: the propulsion of the vehicle (or of a vehicle in the
    combination). -/
inductive Propulsion where
  /-- Neither alternatively fuelled nor zero-emission. -/
  | conventional
  /-- Alternatively fuelled (Art. 2). -/
  | alternativelyFuelled
  /-- Zero-emission (Art. 2, Regulation 2019/1242). -/
  | zeroEmission
  deriving DecidableEq, Repr

/-- Art. 2 and Assumption 2: zero-emission prevails over alternatively fuelled. -/
def Propulsion.classify (alternativelyFuelled zeroEmission : Bool) : Propulsion :=
  if zeroEmission then .zeroEmission
  else if alternativelyFuelled then .alternativelyFuelled else .conventional

/-- Annex I, points 2.2, 2.3.1, 2.3.2 and 2.4: maximum additional weight in kg: 1 t for alternative
    fuel technology, 2 t for zero-emission technology. -/
def Propulsion.capKg : Propulsion → Nat
  | .conventional => 0
  | .alternativelyFuelled => 1000
  | .zeroEmission => 2000

/-- Art. 10b, third paragraph: the additional weight is the one documented by the manufacturer at
    approval, within the cap. -/
def additionalKg (p : Propulsion) (documentedKg : Nat) : Nat := min documentedKg p.capKg

/-- Annex I, point 2 and Art. 10b: maximum authorised weight in kg. -/
def maxWeightKg (c : Config) (p : Propulsion) (documentedKg : Nat) : Option Nat :=
  (baseMaxKg c).map (· + if c.increaseEligible then additionalKg p documentedKg else 0)

/-- Annex I, point 4.3: a four-axle motor vehicle weighs at most five tonnes per metre of
    wheelbase, i.e. 5 kg per mm. -/
def wheelbaseLimitKg (wheelbaseMm : Nat) : Nat := 5 * wheelbaseMm

/-- Art. 6(5): vehicles of point 2.2.2(c) carry "44 tonnes" in brackets on their proof. -/
def Config.isPoint222c : Config → Bool
  | .articulated m s im _ _ => m == 3 && (s == 2 || s == 3) && im
  | _ => false

/-! ## Annex I, point 3: maximum authorised axle weights -/

/-- Annex I, point 3.2: tandem axles of trailers and semi-trailers, by axle spacing in mm. -/
def trailerTandemKg (d : Nat) : Nat :=
  if d < 1000 then 11000 else if d < 1300 then 16000 else if d < 1800 then 18000 else 20000

/-- Annex I, point 3.3: tri-axles of trailers and semi-trailers; no row above 1,4 m. -/
def trailerTriAxleKg (d : Nat) : Option Nat :=
  if d ≤ 1300 then some 21000 else if d ≤ 1400 then some 24000 else none

/-- Annex I, point 3.5: tandem axles of motor vehicles; 19 t with the drive conditions between
    1,3 m and 1,8 m; no row at 1,8 m or more. -/
def motorTandemKg (d : Nat) (enhanced : Bool) : Option Nat :=
  if d < 1000 then some 11500 else if d < 1300 then some 16000
  else if d < 1800 then some (if enhanced then 19000 else 18000) else none

/-- Annex I, point 3: the axle or axle group. -/
inductive Axle where
  /-- Point 3.1: single non-driving axle. -/
  | singleNonDriving
  /-- Point 3.2: tandem axle of a trailer or semi-trailer, spacing in mm. -/
  | trailerTandem (d : Nat)
  /-- Point 3.3: tri-axle of a trailer or semi-trailer, spacing in mm. -/
  | trailerTriAxle (d : Nat)
  /-- Point 3.4: driving axle. -/
  | driving
  /-- Point 3.5: tandem axle of a motor vehicle, spacing in mm, drive conditions. -/
  | motorTandem (d : Nat) (enhanced : Bool)
  deriving DecidableEq, Repr

/-- Annex I, point 3: maximum authorised axle weight in kg; Art. 10b, second paragraph: the same
    for alternatively fuelled and zero-emission vehicles. -/
def maxAxleKg : Axle → Option Nat
  | .singleNonDriving => some 10000
  | .trailerTandem d => some (trailerTandemKg d)
  | .trailerTriAxle d => trailerTriAxleKg d
  | .driving => some 11500
  | .motorTandem d e => motorTandemKg d e

/-- Annex I, point 4.1: in international traffic, the driving axles bear at least 25 % of the
    laden weight. -/
def drivingShareOk (drivingAxlesKg ladenKg : Nat) : Bool := decide (ladenKg ≤ 4 * drivingAxlesKg)

/-! ## Art. 3: free circulation of complying vehicles -/

/-- Art. 3(1): international or national traffic. -/
inductive Traffic where
  /-- Circulation over the territory of at least two countries (C-127/17, para. 52). -/
  | international
  /-- Starting point and final destination in the same Member State (C-127/17, para. 61). -/
  | national
  deriving DecidableEq, Repr

/-- Art. 3(1) as read in C-127/17, paras. 52 and 61: the kind of traffic depends on the countries
    crossed, not on the roads used. -/
def trafficOf (countriesCrossed : Nat) : Traffic :=
  if 2 ≤ countriesCrossed then .international else .national

/-- Art. 3(1): the ground of a refusal. -/
inductive Ground where
  /-- Weights. -/
  | weight
  /-- Dimensions. -/
  | dimension
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I: the data of a vehicle or vehicle combination. -/
structure Vehicle where
  /-- Annex I, point 1.1: length data. -/
  length : LengthCase
  /-- Annex I, point 1.2: width in mm. -/
  widthMm : Nat
  /-- Annex I, point 1.2: the widest part is a conditioned superstructure, container or swap
      body. -/
  conditioned : Bool
  /-- Annex I, point 1.3: height in mm. -/
  heightMm : Nat
  /-- Annex I, point 2: the configuration. -/
  config : Config
  /-- Art. 10b: the propulsion. -/
  propulsion : Propulsion
  /-- Art. 10b: the additional weight documented by the manufacturer, in kg. -/
  documentedKg : Nat
  /-- Annex I, point 2: the laden weight in kg. -/
  ladenKg : Nat
  /-- Annex I, point 3: each axle or axle group with its load in kg. -/
  axles : List (Axle × Nat)
  /-- Annex I, point 4.1: the weight borne by the driving axles, in kg. -/
  drivingAxlesKg : Nat
  deriving DecidableEq, Repr

/-- Annex I, point 3: an axle load is within a row of the table (Assumption 1). -/
def axleOk (a : Axle × Nat) : Bool :=
  match maxAxleKg a.1 with
  | some m => decide (a.2 ≤ m)
  | none => false

/-- Art. 3(1): the vehicle complies with the limit values of Annex I, points 1.1 to 1.3, 2, 3 and,
    in international traffic, 4.1; a configuration with no row does not comply (Assumption 1). -/
def Vehicle.compliesAnnexI (v : Vehicle) (t : Traffic) (d : Date) (art8bApplies : Bool) : Bool :=
  v.length.ok d art8bApplies && decide (v.widthMm ≤ maxWidthMm v.conditioned) &&
    decide (v.heightMm ≤ maxHeightMm) &&
    (match maxWeightKg v.config v.propulsion v.documentedKg with
     | some w => decide (v.ladenKg ≤ w)
     | none => false) &&
    v.axles.all axleOk && (t != .international || drivingShareOk v.drivingAxlesKg v.ladenKg)

/-- Art. 7: a national restriction relied on (Assumption 12). -/
structure LocalRestriction where
  /-- Art. 7, first paragraph: limited to certain roads or civil engineering structures
      (C-127/17, paras. 80 and 85: read restrictively). -/
  certainRoadsOnly : Bool
  /-- Art. 7, first paragraph: applies irrespective of the State of registration. -/
  irrespectiveOfRegistration : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the restriction falls within the Article. -/
def LocalRestriction.covered (r : LocalRestriction) : Bool :=
  r.certainRoadsOnly && r.irrespectiveOfRegistration

/-- Art. 3(1): the vehicle is protected: registered or put into circulation in another Member
    State, complying with Annex I, and refused in international traffic, or in national traffic
    on grounds of dimensions. -/
def protectedByArt3 (t : Traffic) (g : Ground) (registeredElsewhere complies : Bool) : Bool :=
  registeredElsewhere && complies && (t == .international || g == .dimension)

/-- Arts. 3(1) and 7: whether a Member State may reject or prohibit the use of the vehicle. -/
def mayReject (t : Traffic) (g : Ground) (registeredElsewhere complies : Bool)
    (r : Option LocalRestriction) : Bool :=
  !protectedByArt3 t g registeredElsewhere complies || (r.map LocalRestriction.covered).getD false

/-- Arts. 3(1) and 7: whether a Member State may reject or prohibit the use of a vehicle
    registered or put into circulation in another Member State, its compliance with Annex I
    computed. -/
def mayRejectVehicle (t : Traffic) (g : Ground) (v : Vehicle) (d : Date) (art8bApplies : Bool)
    (r : Option LocalRestriction) : Bool :=
  mayReject t g true (v.compliesAnnexI t d art8bApplies) r

/-- Art. 3(3): an ATP certificate or plate may be required of conditioned vehicles. -/
def atpMayBeRequired (conditioned : Bool) : Bool := conditioned

/-! ## Art. 4: national traffic -/

/-- Art. 4: the points of Annex I. -/
inductive Point where
  | p1_1 | p1_2 | p1_3 | p1_4 | p1_4a | p1_5 | p1_5a | p1_6 | p1_7 | p1_8
  | p2 | p3 | p4_1 | p4_2 | p4_3 | p4_4
  deriving DecidableEq, Repr

/-- Art. 4: national transport of goods or of passengers. -/
inductive NationalUse where
  /-- Goods. -/
  | goods
  /-- Passengers. -/
  | passengers
  deriving DecidableEq, Repr

/-- Art. 4(1): points that bind in national traffic: for goods 1.1, 1.2, 1.4 to 1.8, 4.2 and
    4.4; for passengers 1.1, 1.2, 1.4a, 1.5 and 1.5a. -/
def bindingNational : NationalUse → Point → Bool
  | .goods, .p1_1 | .goods, .p1_2 | .goods, .p1_4 | .goods, .p1_5 | .goods, .p1_6
  | .goods, .p1_7 | .goods, .p1_8 | .goods, .p4_2 | .goods, .p4_4 => true
  | .passengers, .p1_1 | .passengers, .p1_2 | .passengers, .p1_4a | .passengers, .p1_5
  | .passengers, .p1_5a => true
  | _, _ => false

/-- Art. 4(2): points from which Member States may derogate in national traffic: 1.3, 2, 3, 4.1
    and 4.3, for goods and passengers alike. -/
def derogableNational (_ : NationalUse) : Point → Bool
  | .p1_3 | .p2 | .p3 | .p4_1 | .p4_3 => true
  | _ => false

/-- Art. 4(4): points from which certain national operations may deviate: 1.1, 1.2, 1.4 to 1.8,
    4.2 and 4.4 (Assumption 9). -/
def art4_4Points : Point → Bool
  | .p1_1 | .p1_2 | .p1_4 | .p1_5 | .p1_6 | .p1_7 | .p1_8 | .p4_2 | .p4_4 => true
  | _ => false

/-- Art. 4(7): points from which old buses may deviate: 1.1, 1.2, 1.5 and 1.5a. -/
def art4_7Points : Point → Bool
  | .p1_1 | .p1_2 | .p1_5 | .p1_5a => true
  | _ => false

/-- Art. 4(3): points that set maximum dimensions (Assumption 8). -/
def isMaxDimensionPoint : Point → Bool
  | .p1_1 | .p1_2 | .p1_3 | .p1_6 | .p1_7 | .p1_8 => true
  | _ => false

/-- Art. 4(7): last day for old buses, 31 December 2020. -/
def art4_7End : Date := ⟨2020, 12, 31⟩

/-- Art. 4(3) to (7): the basis relied on for a national deviation. -/
inductive Basis where
  /-- Art. 4(2): a national derogation. -/
  | nationalDerogation
  /-- Art. 4(3): a special permit for an indivisible load. -/
  | indivisibleLoadPermit
  /-- Art. 4(4)(a): specialised vehicles in operations not normally carried out by vehicles from
      other Member States, e.g. logging and forestry. -/
  | specialised
  /-- Art. 4(4)(b): the modular concept, Annex I vehicles combined to reach the national loading
      length. -/
  | modular
  /-- Art. 4(5): new technologies or concepts in local operations for a trial period, the
      Commission informed. -/
  | trial
  /-- Art. 4(7): a bus registered or put into circulation before the implementation of the
      Directive. -/
  | oldBus
  deriving DecidableEq, Repr

/-- Art. 4: whether a vehicle in national traffic may deviate from a point on a basis at a date.
    Art. 4(5) covers any requirement of the Directive. -/
def nationalDeviationAllowed (u : NationalUse) (pt : Point) (b : Basis) (d : Date) : Bool :=
  match b with
  | .nationalDerogation => derogableNational u pt
  | .indivisibleLoadPermit => isMaxDimensionPoint pt
  | .specialised | .modular => art4_4Points pt
  | .trial => true
  | .oldBus => u == .passengers && art4_7Points pt && decide (d ≤ art4_7End)

/-! ## Art. 6: proof of compliance and checks -/

/-- Art. 6(1): the proofs of compliance. -/
inductive ProofOfCompliance where
  /-- Point (a): manufacturer's plate and plate relating to dimensions (Annex III). -/
  | twoPlates
  /-- Point (b): a single plate with both. -/
  | singlePlate
  /-- Point (c): a single document issued by the registration State. -/
  | document
  deriving DecidableEq, Repr

/-- Art. 6(4): weights or dimensions. -/
inductive Aspect where
  /-- Common standards on weights. -/
  | weights
  /-- Common standards on dimensions. -/
  | dimensions
  deriving DecidableEq, Repr

/-- Art. 6(4): a vehicle carrying proof of compliance may be checked at random for weights, and
    for dimensions only on suspicion of non-compliance. -/
def checkPermitted (proof : Option ProofOfCompliance) (a : Aspect) (suspicion : Bool) : Bool :=
  proof.isNone ||
    match a with
    | .weights => true
    | .dimensions => suspicion

/-! ## Art. 10d: weight checks -/

/-- Art. 10d(1): date by which Member States take measures to identify overloaded vehicles. -/
def art10dMeasuresBy : Date := ⟨2021, 5, 27⟩

/-- Art. 10d(5): date for the implementing acts on on-board weighing equipment. -/
def art10dImplementingBy : Date := ⟨2016, 5, 27⟩

/-- Art. 10d(1), second subparagraph: on-board weighing equipment may not be required of vehicles
    registered in another Member State. -/
def mayRequireOnBoardWeighing (registeredInThisState : Bool) : Bool := registeredInThisState

/-- Art. 10d(1), third subparagraph: automatic systems used to establish infringements and
    impose penalties are certified; used only for identification, they need not be. -/
def automaticSystemOk (usedForPenalties certified : Bool) : Bool := !usedForPenalties || certified

/-! ## Dates: Arts. 8b, 9a, 10, 10g to 10j, 11, 12 and 13 -/

/-- Art. 12: publication in OJ L 235 of 17 September 1996. -/
def published : Date := ⟨1996, 9, 17⟩

/-- Art. 12: entry into force on the day of publication. -/
def entryIntoForce : Date := published

/-- Art. 11(1): transposition by 17 September 1997. -/
def transpositionDeadline : Date := ⟨1997, 9, 17⟩

/-- Art. 10 and Annex IV, Part A: Directive 85/3/EEC (Assumption 14) with its amendments, and
    Directive 86/364/EEC, repealed with effect from the date in Art. 11. -/
def repealed : List String :=
  ["85/3/EEC", "86/360/EEC", "88/218/EEC", "89/338/EEC", "89/460/EEC", "89/461/EEC",
   "91/60/EEC", "92/7/EEC", "86/364/EEC"]

/-- Art. 10: the repeal takes effect on the transposition date of Art. 11. -/
def repealDate : Date := transpositionDeadline

/-- Art. 13: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

/-- Arts. 8b(2) and 9a(2): the Commission assesses type-approval needs by 27 May 2017. -/
def commissionAssessmentBy : Date := ⟨2017, 5, 27⟩

/-- Art. 9a(2): type-approval of vehicles with improved cabs to be provided for by
    1 November 2019. -/
def cabTypeApprovalBy : Date := ⟨2019, 11, 1⟩

/-- Art. 10g: the report on the two calendar years ending with `lastYear` is due by 30 September
    of the following year. -/
def art10gDue (lastYear : Nat) : Date := ⟨lastYear + 1, 9, 30⟩

/-- Art. 10h(2): start of the delegation, 26 May 2015. -/
def delegationStart : Date := ⟨2015, 5, 26⟩

/-- Art. 10h(2): end of the first five-year period. -/
def delegationFirstEnd : Date := delegationStart.addMonths 60

/-- Art. 10h(2): the Commission's report, at the latest nine months before the end of the first
    period. -/
def delegationReportBy : Date := ⟨2019, 8, 26⟩

/-- Art. 10h(2): opposition to the tacit extension, at the latest three months before the end of
    the first period. -/
def delegationOppositionBy : Date := ⟨2020, 2, 26⟩

/-- Art. 10h(5): end of the objection period to a delegated act: two months from notification,
    extended by a further two months (Assumption 13). -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 10i(3): no opinion of the committee: the Commission does not adopt the draft. -/
def mayAdoptImplementing (committeeOpinion : Option Bool) : Bool :=
  committeeOpinion.getD false

/-- Art. 10j: the report on Directive 2015/719 is due by 8 May 2020. -/
def art10jReportBy : Date := ⟨2020, 5, 8⟩

/-- Art. 10j: the report is available at least six months before a legislative proposal. -/
def art10jTimely (report proposal : Date) : Bool := decide (report.addMonths 6 ≤ proposal)

/-! ## Theorems -/

/-- Annex I, point 1.1: the longest vehicle classes are the 18,75 m ones. -/
theorem maxLengthMm_le (c : LengthClass) : maxLengthMm c ≤ 18750 := by
  cases c <;> decide

/-- Annex I, point 1.2: the conditioned width exceeds the general width by 5 cm. -/
theorem width_conditioned : maxWidthMm true = maxWidthMm false + 50 := by decide

/-- Art. 10c: the extension adds exactly 15 cm to point 1.1. -/
theorem art10c_adds (c : LengthCase) (h : c.carries45ftIntermodal = true) :
    c.baseMaxMm = maxLengthMm c.cls + 150 := by
  simp [LengthCase.baseMaxMm, h, art10cExtraMm]

/-- Annex I, point 1.1: without devices, cab or intermodal extension, the length complies
    exactly when it is within point 1.1. -/
theorem length_plain (c : LengthCase) (d : Date) (b : Bool) (ha : c.aeroDeployedMm = 0)
    (hc : c.cabExtraMm = 0) (hi : c.carries45ftIntermodal = false) :
    c.ok d b = decide (c.lengthMm ≤ maxLengthMm c.cls) := by
  simp [LengthCase.ok, LengthCase.aeroCounted, LengthCase.allowedMm, LengthCase.cabCounted,
    LengthCase.baseMaxMm, ha, hc, hi]

/-- Art. 9a(3): before 1 September 2020 the cab excess does not count. -/
theorem cab_not_before (c : LengthCase) (d : Date) (h : d.toDays < art9aFrom.toDays) :
    c.cabCounted d = false := by
  have : art9aApplies d = false := by
    simp only [art9aApplies, decide_eq_false_iff_not]
    intro h'
    exact absurd h' (Nat.not_le.mpr h)
  simp [LengthCase.cabCounted, this]

/-- Helper for Annex I, point 2: every base maximum is at most 44 t. -/
theorem baseMaxKg_le (c : Config) {b : Nat} (h : baseMaxKg c = some b) : b ≤ 44000 := by
  cases c <;> simp only [baseMaxKg] at h <;> (repeat' split at h) <;>
    (try simp at h) <;> omega

/-- Annex I, point 2 and Art. 10b: the additional weight is at most 2 t. -/
theorem additionalKg_le (p : Propulsion) (e : Nat) : additionalKg p e ≤ 2000 := by
  cases p <;> simp [additionalKg, Propulsion.capKg] <;> omega

/-- Art. 10b: the additional weight never exceeds the manufacturer's documented figure. -/
theorem additionalKg_le_documented (p : Propulsion) (e : Nat) : additionalKg p e ≤ e :=
  Nat.min_le_left _ _

/-- Annex I, point 2: the zero-emission increase is at least the alternative fuel increase. -/
theorem additional_zev_ge (e : Nat) :
    additionalKg .alternativelyFuelled e ≤ additionalKg .zeroEmission e := by
  simp [additionalKg, Propulsion.capKg]; omega

/-- Annex I, point 2 and Art. 10b: no maximum authorised weight exceeds 46 t (44 t plus 2 t). -/
theorem maxWeightKg_le (c : Config) (p : Propulsion) (e : Nat) {w : Nat}
    (h : maxWeightKg c p e = some w) : w ≤ 46000 := by
  unfold maxWeightKg at h
  cases hb : baseMaxKg c with
  | none => simp [hb] at h
  | some b =>
    simp [hb] at h
    have h1 := baseMaxKg_le c hb
    have h2 := additionalKg_le p e
    split at h <;> omega

/-- Annex I, point 2 and Art. 10b: the maximum weight is the base plus at most 2 t. -/
theorem maxWeightKg_bounds (c : Config) (p : Propulsion) (e : Nat) {w : Nat}
    (h : maxWeightKg c p e = some w) : ∃ b, baseMaxKg c = some b ∧ b ≤ w ∧ w ≤ b + 2000 := by
  unfold maxWeightKg at h
  cases hb : baseMaxKg c with
  | none => simp [hb] at h
  | some b =>
    simp [hb] at h
    have h2 := additionalKg_le p e
    refine ⟨b, rfl, ?_, ?_⟩ <;> split at h <;> omega

/-- Art. 10b: trailers (point 2.1) get no increase. -/
theorem trailer_no_increase (a : Nat) (p : Propulsion) (e : Nat) :
    maxWeightKg (.trailer a) p e = baseMaxKg (.trailer a) := by
  simp [maxWeightKg, Config.increaseEligible]

/-- Art. 10b and Annex I, point 2.3.1: two-axle buses stay at 19,5 t whatever the propulsion. -/
theorem bus_no_increase (two e2 : Bool) (p : Propulsion) (e : Nat) :
    maxWeightKg (.motorVehicle 2 true two e2) p e = some 19500 := by
  simp [maxWeightKg, baseMaxKg, Config.increaseEligible]

/-- Art. 10b and Annex I, point 2.3.3: four-axle motor vehicles with two steering axles get no
    increase. -/
theorem fourAxle_no_increase (p : Propulsion) (e : Nat) :
    maxWeightKg (.motorVehicle 4 false true true) p e = some 32000 := by
  simp [maxWeightKg, baseMaxKg, Config.increaseEligible]

/-- Annex I, points 2.2.1 and 2.2.2: five and six axle combinations, 40 t outside intermodal
    transport. -/
theorem fiveSix_40t :
    baseMaxKg (.roadTrain 2 3) = some 40000 ∧ baseMaxKg (.roadTrain 3 3) = some 40000 ∧
    baseMaxKg (.articulated 2 3 false 0 false) = some 40000 ∧
    baseMaxKg (.articulated 3 3 false 0 false) = some 40000 := by decide

/-- Annex I, point 2.2.2(c): 44 t only for a three-axle motor vehicle in an intermodal transport
    operation. -/
theorem fortyFour_needs (m s d : Nat) (im mg : Bool)
    (h : baseMaxKg (.articulated m s im d mg) = some 44000) : im = true ∧ m = 3 := by
  simp only [baseMaxKg] at h
  repeat' split at h
  all_goals ((try simp_all) <;> omega)

/-- Annex I, point 2.2.2(c) with Art. 10b: a zero-emission tractor in intermodal transport may
    reach 46 t. -/
theorem intermodal_zev_46t :
    maxWeightKg (.articulated 3 3 true 0 false) .zeroEmission 2500 = some 46000 := by decide

/-- Annex I, point 2.2.4.2: the 2 t margin needs a spacing above 1,8 m and the conditions. -/
theorem margin_needs (d : Nat) (mg : Bool)
    (h : baseMaxKg (.articulated 2 2 false d mg) = some 38000) : 1800 < d ∧ mg = true := by
  simp only [baseMaxKg] at h
  repeat' split at h
  all_goals ((try simp_all) <;> omega)

/-- Annex I, point 3.2: the trailer tandem limit rises with the axle spacing. -/
theorem trailerTandemKg_mono {a b : Nat} (h : a ≤ b) : trailerTandemKg a ≤ trailerTandemKg b := by
  unfold trailerTandemKg
  repeat' split
  all_goals omega

/-- Annex I, point 3: every axle limit is at most 24 t. -/
theorem maxAxleKg_le (a : Axle) {w : Nat} (h : maxAxleKg a = some w) : w ≤ 24000 := by
  cases a <;> simp only [maxAxleKg, trailerTandemKg, trailerTriAxleKg, motorTandemKg] at h <;>
    (repeat' split at h) <;> (try simp at h) <;> omega

/-- Annex I, point 3.3: counterexample to "a wider spacing never loses the limit": a tri-axle
    spaced 1,4 m has 24 t, at 1,41 m the table has no row. -/
theorem triAxle_gap : trailerTriAxleKg 1400 = some 24000 ∧ trailerTriAxleKg 1410 = none := by
  decide

/-- Annex I, point 4.1: the driving share condition is monotone in the driving axle weight. -/
theorem drivingShare_mono {a b l : Nat} (h : a ≤ b) (ha : drivingShareOk a l = true) :
    drivingShareOk b l = true := by
  simp [drivingShareOk] at *; omega

/-- Art. 4(1) and (2): no point is both binding and open to derogation in national traffic. -/
theorem binding_derogable_exclusive (u : NationalUse) (p : Point) :
    !(bindingNational u p && derogableNational u p) = true := by
  cases u <;> cases p <;> decide

/-- Art. 4(7): from 1 January 2021 old buses no longer deviate. -/
theorem oldBus_expired (u : NationalUse) (p : Point) (d : Date)
    (h : art4_7End.toDays < d.toDays) : nationalDeviationAllowed u p .oldBus d = false := by
  have : decide (d ≤ art4_7End) = false := by
    simp only [decide_eq_false_iff_not]
    intro h'
    exact absurd h' (Nat.not_le.mpr h)
  simp [nationalDeviationAllowed, this]

/-- Art. 3(1): a protected vehicle may not be rejected without an Art. 7 restriction. -/
theorem protected_not_rejected (t : Traffic) (g : Ground)
    (h : protectedByArt3 t g true true = true) : mayReject t g true true none = false := by
  simp [mayReject, h]

/-- Art. 3(1) and Annex I, point 2: a configuration with no row in Annex I is never protected
    (Assumption 1). -/
theorem noRow_not_protected (t : Traffic) (g : Ground) (v : Vehicle) (d : Date) (b : Bool)
    (r : Option LocalRestriction) (h : maxWeightKg v.config v.propulsion v.documentedKg = none) :
    mayRejectVehicle t g v d b r = true := by
  simp [mayRejectVehicle, mayReject, protectedByArt3, Vehicle.compliesAnnexI, h]

/-- Art. 3(1) and Annex I, point 2: a vehicle over its maximum authorised weight is not
    protected. -/
theorem overweight_not_protected (t : Traffic) (g : Ground) (v : Vehicle) (d : Date) (b : Bool)
    (r : Option LocalRestriction) {w : Nat}
    (h : maxWeightKg v.config v.propulsion v.documentedKg = some w) (hw : w < v.ladenKg) :
    mayRejectVehicle t g v d b r = true := by
  have : decide (v.ladenKg ≤ w) = false := by simp; omega
  simp [mayRejectVehicle, mayReject, protectedByArt3, Vehicle.compliesAnnexI, h, this]

/-- Art. 3(1), second indent: in national traffic a Member State may reject on weight grounds. -/
theorem national_weight_rejectable (c : Bool) (r : Option LocalRestriction) :
    mayReject .national .weight true c r = true := by
  simp [mayReject, protectedByArt3]

/-- Arts. 3 and 7, C-127/17 (operative part and para. 85): a restriction not limited to certain
    roads does not allow rejecting a complying vehicle from another Member State in international
    traffic on weight grounds, whatever the roads used. -/
theorem c127_17 (ir : Bool) :
    mayReject (trafficOf 2) .weight true true (some ⟨false, ir⟩) = false := by
  cases ir <;> decide

/-- Art. 6(4): with a proof of compliance and no suspicion, dimensions may not be checked but
    weights may. -/
theorem checks_with_proof (p : ProofOfCompliance) :
    checkPermitted (some p) .dimensions false = false ∧
    checkPermitted (some p) .weights false = true := by
  cases p <;> decide

/-- Arts. 11 and 12: entry into force precedes the transposition deadline and the repeal. -/
theorem dates_in_order : entryIntoForce < transpositionDeadline ∧ repealDate = transpositionDeadline :=
  by decide

/-- Art. 10h(2): the first period ends on 26 May 2020, after the report and opposition dates. -/
theorem delegation_dates :
    delegationFirstEnd = ⟨2020, 5, 26⟩ ∧ delegationReportBy < delegationOppositionBy ∧
    delegationOppositionBy < delegationFirstEnd := by decide

/-- Art. 10h(5): the extended objection period ends no earlier than the normal one. -/
theorem objection_extended (n : Date) (hn : n.Valid) :
    objectionEnd n false ≤ objectionEnd n true := by
  simp only [objectionEnd]
  exact Date.toDays_le_addMonths (Date.addMonths_valid hn 2) 2

/-! ## Proof of compliance, roads, checks, penalties and containers
    (Arts. 6, 7, 10d, 10e, 10f and 10i) -/

/-- Art. 6(2): what happens to the proof when the vehicle no longer matches it: the State of
    registration has the proof altered. -/
def proofMustBeAltered (indicated actual : Nat) : Bool := indicated != actual

/-- Art. 6(3): each of the three proofs of Art. 6(1) is recognised by every Member State. -/
def proofRecognised (_p : ProofOfCompliance) (_registrationState _visitedState : String) : Bool :=
  true

/-- Art. 6(5) and (6): the weights columns of the proof of compliance, in kg. -/
structure WeightColumns where
  /-- Left column: maximum weights authorised by national legislation. -/
  national : Option Nat
  /-- Middle column: the Community weight standards, where appropriate. -/
  community : Option Nat
  /-- Right column: the technically permissible weights. -/
  technical : Option Nat
  /-- Entry "44 tonnes" in brackets. -/
  entry44 : Bool
  deriving DecidableEq, Repr

/-- Art. 6(5) and (6): the columns are regular: "44 tonnes" in brackets exactly for the vehicles of
    point 2.2.2(c), and the left and right columns filled when the State of registration so
    decided. -/
def WeightColumns.ok (w : WeightColumns) (point222c nationalOption : Bool) : Bool :=
  w.entry44 == point222c && (!nationalOption || (w.national.isSome && w.technical.isSome))

/-- Art. 6(5): a vehicle of point 2.2.2(c) without the entry is irregular. -/
theorem entry44_needed (w : WeightColumns) (o : Bool) (h : w.entry44 = false) :
    w.ok true o = false := by
  simp [WeightColumns.ok, h]

/-- Art. 7: a road traffic limit applies to vehicles of every State alike, whether or not they
    comply with the Directive: the weight allowed is the smaller of the two. -/
def weightAllowedOnRoad (directiveLimit : Nat) (roadLimit : Option Nat) : Nat :=
  match roadLimit with
  | some r => min directiveLimit r
  | none => directiveLimit

/-- Art. 7: a local limit can only lower the weight allowed. -/
theorem local_limit_lowers (d : Nat) (r : Option Nat) : weightAllowedOnRoad d r ≤ d := by
  cases r with
  | none => exact Nat.le_refl d
  | some r => exact Nat.min_le_left d r

/-- Art. 7, second sentence: local restrictions may protect infrastructure not suitable for long
    and heavy vehicles, such as city centres, small villages or places of natural interest. -/
def localRestrictionExamples : List String :=
  ["city centres", "small villages", "places of special natural interest"]

/-- Art. 10d(2): the checks of a calendar year are proportionate to the vehicles inspected: the
    share, in parts per ten thousand, against a rate the Member State considers appropriate (the
    text gives no figure). -/
def checksAppropriate (checks inspected rateBp : Nat) : Bool :=
  decide (rateBp * inspected ≤ 10000 * checks) && decide (0 < checks)

/-- Art. 10d(2): a year without any check never satisfies the duty. -/
theorem no_checks_fails (n r : Nat) : checksAppropriate 0 n r = false := by
  simp [checksAppropriate]

/-- Art. 10d(3): what the competent authorities exchange, under Art. 18 of Regulation 1071/2009. -/
def exchangedInformation : List String := ["infringements", "penalties"]

/-- Art. 10d(4) and (5): on-board weighing equipment. -/
structure WeighingEquipment where
  accurateReliable : Bool
  interoperable : Bool
  /-- Art. 10d(4) and (5): compatible with all vehicle types, trailers of any type included. -/
  compatible : Bool
  /-- Art. 10d(5): data sent from a moving vehicle to the authorities. -/
  dataToAuthorities : Bool
  /-- Art. 10d(5): and to the driver. -/
  dataToDriver : Bool
  /-- Art. 10d(5): through the interface of the CEN DSRC standards. -/
  dsrcInterface : Bool
  deriving DecidableEq, Repr

/-- Art. 10d(4) and (5): every requirement is met. -/
def WeighingEquipment.ok (e : WeighingEquipment) : Bool :=
  e.accurateReliable && e.interoperable && e.compatible && e.dataToAuthorities &&
    e.dataToDriver && e.dsrcInterface

/-- Art. 10d(5): the five standards of the interface. -/
def dsrcStandards : List String :=
  ["EN 12253", "EN 12795", "EN 12834", "EN 13372", "ISO 14906"]

/-- Art. 10e: national penalties. -/
structure PenaltyRules where
  effective : Bool
  nonDiscriminatory : Bool
  proportionate : Bool
  dissuasive : Bool
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 10e: the four qualities and the notification to the Commission. -/
def PenaltyRules.ok (p : PenaltyRules) : Bool :=
  p.effective && p.nonDiscriminatory && p.proportionate && p.dissuasive && p.notified

/-- Art. 10f(1): the weight information on a container or swap body, in kg. -/
structure ContainerTransport where
  /-- Point (a): weight stated by the shipper to the haulier. -/
  statedKg : Option Nat
  actualKg : Nat
  /-- Point (b): the haulier gives access to the documents of the shipper. -/
  haulierGivesAccess : Bool
  /-- The vehicle or combination is overloaded. -/
  overloaded : Bool
  deriving DecidableEq, Repr

/-- Art. 10f(1): both duties are met. -/
def ContainerTransport.informationOk (c : ContainerTransport) : Bool :=
  c.statedKg == some c.actualKg && c.haulierGivesAccess

/-- Art. 10f(2): the liability of the shipper and the haulier comes into play when the
    information is missing or incorrect and the vehicle is overloaded. -/
def ContainerTransport.liabilityRules (c : ContainerTransport) : Bool :=
  !c.informationOk && c.overloaded

/-- Art. 10f(2): both conditions are needed: a wrong statement alone, or an overload with correct
    information, is outside the paragraph. -/
theorem liability_needs_both (c : ContainerTransport) :
    (c.overloaded = false → c.liabilityRules = false) ∧
      (c.informationOk = true → c.liabilityRules = false) := by
  constructor <;> intro h <;> simp [ContainerTransport.liabilityRules, h]

/-- Art. 10i(1): the committee: the Road Transport Committee of Art. 42 of Regulation (EU) No
    165/2014. -/
def committee : String := "Road Transport Committee (Art. 42 of Regulation (EU) No 165/2014)"

/-- Art. 10i(2) and (3): under the examination procedure the draft is adopted only on a positive
    opinion: neither a negative opinion nor the absence of one is enough. -/
theorem adoption_needs_opinion (o : Option Bool) :
    mayAdoptImplementing o = true ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

end EuLaw.Transport.WeightsDimensions
