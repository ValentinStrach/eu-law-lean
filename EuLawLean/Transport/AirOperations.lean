import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.EASA
import EuLawLean.Transport.AviationHarmonisation

/-!
# Regulation (EU) No 965/2012: air operations (Air OPS)

Source: Commission Regulation (EU) No 965/2012 of 5 October 2012 laying down technical
requirements and administrative procedures related to air operations pursuant to Regulation (EC)
No 216/2008 of the European Parliament and of the Council, OJ L 296, 25.10.2012, p. 1,
ELI <http://data.europa.eu/eli/reg/2012/965/oj>, CELEX 32012R0965.

Version used: the consolidated text 02012R0965-20260525, retrieved from CELLAR, which includes
amendments M1 (Regulation 800/2013) to M33 (Implementing Regulation 2025/2293, which amends
Implementing Regulation 2023/203 and, through it, this Regulation) and corrigendum C1. CELLAR
records three amending acts that the consolidated text does not include; their text was read on
CELLAR in this run:

* Implementing Regulation (EU) 2025/24 (ground handling, OJ L, 7.3.2025): amends Annexes I, III
  and IV only (ORO.GEN.150(d), ORO.GEN.315, CAT.GEN.MPA.220, CAT.POL.MAB.105 and 110) and
  applies from 27 March 2028. None of the points modelled here changes.
* Implementing Regulation (EU) 2026/781 (flight simulation training devices, OJ L, 10.4.2026):
  amends Annexes I and III of this Regulation from 30 April 2028. None of the points modelled
  here changes.
* Delegated Regulation (EU) 2026/1979 of 8 September 2026 (flight and duty time limitations for
  air taxi, emergency medical service and single-pilot operations, OJ L, 13.11.2026): in force on
  the twentieth day following publication (3 December 2026), applies from 15 October 2028, except
  Annex I (ARO.OPS.235) and point (4) of its Annex II (ORO.FTL.125), which apply from 3 December
  2026. It adds Art. 2(16) to (18), replaces Art. 8 and Art. 9b(1), renames Subpart FTL as
  Subpart FTL (A) for scheduled and charter operations, adds Table 5 and point (fa) for
  single-pilot operations and adds Subpart FTL (B) for emergency medical service and air taxi
  operations. Both versions of Art. 8 are modelled, by date.

Pending proposals were not checked against their text; none is modelled.

## Units

Times in minutes (a time of day is the number of minutes after 00:00 at reference time), masses
in kilograms, fuel in kilograms, money in cents.

## Checked figures and rules

* Art. 1: aeroplanes and rotorcraft (1); innovative air mobility (IAM) by day under VFR with the
  surface in sight, single pilot, manned VTOL-capable aircraft (1a); AOC (2), declaration (3) and
  authorisation of high risk commercial specialised operations (4); not applicable to operations
  under Art. 1(2)(a) of Regulation 216/2008 (5), to airships (6), to balloons and sailplanes
  except the oversight of Art. 3 for balloons other than tethered gas balloons and for sailplanes
  (7), and to gyroplanes in commercial operations other than those of Art. 6(4a) or under IFR (8).
* Art. 2: commercial operation (1d), tethered gas balloon (1e), performance class B aeroplanes
  (propeller, MOPSC 9 or less, MTOM 5 700 kg or less, point 2), air taxi operation (MOPSC 19 or
  less, point 6), specialised operation (7), high risk commercial specialised operation (8),
  helicopter and gyroplane (points 1aa and 15); from 15 October 2028, charter operation (MOPSC 20
  or more, point 18 added by Regulation 2026/1979).
* Art. 3: designation of competent authorities, clear areas and coordination when there are
  several (3(2)), conflict of interest (3(4)), the six minimum powers of 3(5)(a) to (f).
* Art. 4: ramp inspections under Subpart RAMP; alcohol testing by ramp inspectors or, by
  derogation, by other officials with the same objectives and principles and results in the
  centralised database; other psychoactive substances with notification to the Agency and the
  Commission.
* Art. 5: the Annexes applying to each operation: CAT with Annexes III and IV (5(1), (1a)), VCA in
  IAM with Annexes III and IX (5(1b)), Annex V for PBN, MNPS, RVSM, LVO, dangerous goods, ETOPS
  of two-engined aeroplanes in CAT, helicopter NVIS, HHO and HEMS in CAT, HOFO, and VCA dangerous
  goods and VEMS (5(2)), non-commercial complex aircraft with a declaration and Annexes III and VI,
  or III and VIII for specialised operations (5(3)), other-than-complex aircraft and gyroplanes
  with Annex VII (5(4), (4a)), training organisations with Annexes VI, VII or IX and Part-ORA
  instead of Annex III (5(5)), commercial specialised operations with Annexes III and VIII (5(6)),
  persons on board specialised operations (5(7)).
* Art. 6: derogations for Annex II aircraft under Decision C(2009) 7633 (6(2)), national law
  for design and production flights
  and ferry flights (6(3)), national offshore approvals until 30 June 2018 (6(4)), the three
  cases of 6(4a) with the six-person limit on cost sharing, exemptions granted before 22 March
  2017 valid until 2 September 2017 (6(5)), public interest sites until 25 May 2028 (6(6)),
  complex turboprop aeroplanes of MCTOM 5 700 kg or less under Annex VII (6(8), (9)).
* Art. 7: aeroplane AOCs deemed issued, adaptation and replacement no later than 28 October 2014
  (7(1)); helicopter AOCs converted with a conversion report of three elements (7(2)).
* Art. 8 (until 14 October 2028): Subpart FTL for aeroplane CAT, Subpart Q of Regulation 3922/91
  with national law for air taxi, emergency medical service and single-pilot operations,
  national law for helicopters and sailplanes in CAT, for non-commercial complex and commercial
  specialised operations and for IAM operators. Art. 8 as replaced by Regulation 2026/1979 (from
  15 October 2028): Subpart FTL (A) for scheduled and charter operations, Subpart FTL (B) for
  emergency medical service and air taxi, national law otherwise; sailplanes no longer listed.
* Art. 9: MELs approved before application deemed approved; changes under ORO.MLR.105 by
  18 December 2017 or two years after approval of the operational suitability data, whichever is
  later, or under the State's MMEL where the data has none. Art. 9a: same
  deadline for training on mandatory elements. Art. 9aa: credit for pilots who acted as
  pilot-in-command on a Level A maintenance check flight before 25 September 2019, with a
  briefing on the differences.
* Art. 9b: first FTL review report by 18 February 2019 and the six review items (duties over 13,
  10 and 11 hours, more than 6 sectors, on-call duties, disruptive schedules); first report on
  support programmes and testing by 14 August 2023; from 15 October 2028, Art. 9b(1) is replaced
  by continuous monitoring by the Agency and the competent authorities.
* Art. 10: entry into force on the third day following publication (28 October 2012) and
  application from 28 October 2012.
* Annex III, ORO.AOC.100(a): an AOC before CAT with aeroplanes or helicopters or IAM operations
  with VCA; ORO.AOC.130: flight data monitoring above 27 000 kg MCTOM; ORO.DEC.100: five duties of
  the declared operator.
* Annex III, Subpart FTL: Table 1 (acclimatisation), the definitions of WOCL, night duty, early
  and late type disruptive schedules, local night (ORO.FTL.105), Tables 2, 3 and 4 (maximum daily
  FDP), cabin crew extension of at most 1 hour (205(c)), extensions of 1 hour at most twice in 7
  consecutive days with 5, 4 or 2 sectors (205(d)), commander's discretion of 2 or 3 hours and
  rest of at least 10 hours, report within 28 days above 1 hour (205(f)), cumulative limits of 60,
  110 and 190 duty hours and 100, 900 and 1 000 flight hours (210), rest of 12 or 10 hours or the
  preceding duty (235(a), (b)), recurrent extended recovery rest of 36 hours with 2 local nights
  at most 168 hours apart (235(d)), meals beyond 6 hours (240).
* Regulation 2026/1979, Annex II (from 15 October 2028): Table 5 and the 10-hour alternative for
  single-pilot operations (sector limits of 4 hours with and 2 hours without autopilot), 8 hours
  in an unknown state of acclimatisation, 1-hour commander's discretion (205(b)(4), (5), (fa)),
  meals beyond 5 hours for single pilots (240(a)); Subpart FTL (B): maximum basic daily FDP of 13
  hours (206(a)), extensions (206(c)), AEMS extension of 2 hours (206(e)), cumulative limits with
  2 000 duty hours a calendar year and the 10-hour and 30-hour derogations (211).
* Annex IV, CAT.OP.MPA.181(c): fuel components for aeroplanes, 15 minutes of holding with no
  destination alternate, final reserve of 45 minutes (reciprocating) or 30 minutes (turbine);
  CAT.OP.MPA.185 and 195: MINIMUM FUEL and MAYDAY FUEL; CAT.OP.MPA.191(c)(5) and (e): helicopter
  final reserve of 20 or 30 minutes and the alternative for MCTOM 3 175 kg or less or local
  helicopter operations.
* Annex VI, NCC.OP.131: final reserve for non-commercial complex aircraft (45 or 30 minutes for
  reciprocating aeroplanes by IFR or night and VFR by day, 30 for turbine, 20 or 30 for
  helicopters under VFR or IFR).

## Assumptions

1. "Complex motor-powered aircraft" is defined in Regulation 2018/1139 (formerly Art. 3(j) of
   Regulation 216/2008), not here: it is a Boolean input.
2. Art. 1(1a): an operation with a VCA other than by day under VFR with the surface in sight with
   a single pilot is outside the Regulation.
3. Art. 1(8)(a): Art. 6(4a) speaks of aeroplanes and helicopters; for gyroplanes, a commercial
   operation of one of the three kinds listed there stays within the Regulation.
4. Art. 6(8) derogates only from the first sentence of Art. 5(3): non-commercial specialised
   operations of complex turboprop aeroplanes of 5 700 kg or less stay under Annexes III and VIII
   with a declaration.
5. Art. 6(4a) applies only to other-than-complex aeroplanes and helicopters; it is applied to
   CAT and commercial specialised operations (the paragraphs it derogates from).
6. Art. 6(4), 6(5) and 6(6): "until" a date includes that date.
7. Art. 9 and 9a: "two years after" a date is `Date.addMonths 24`.
8. Art. 8 as replaced by Regulation 2026/1979: an AEMS flight goes to Subpart FTL (B) even when
   the aeroplane also fits the definition of charter (MOPSC 20 or more); an aeroplane CAT
   operation that is neither scheduled nor charter nor air taxi nor AEMS is not covered by
   Art. 8(1) (`notCovered`). Before 15 October 2028 the text of the consolidated version applies;
   earlier versions of Art. 8 (before 18 February 2016) are modelled in
   `EuLaw.Transport.AviationHarmonisation`.
9. ORO.FTL.105(1): a time difference of 2 hours or less keeps the crew member acclimatised to the
   departure time zone; Table 1 does not cover differences above 12 hours (`none`).
10. ORO.FTL.205(b): an FDP with more sectors than the table has columns (10 in Table 2, 8 in
    Tables 3 and 4) has no maximum in the table (`none`).
11. ORO.FTL.205(d)(1): "not more than twice in any 7 consecutive days" is checked on the number
    of extensions already used in the 7-day window that ends with the planned FDP.
12. ORO.FTL.205(b)(4) as inserted by Regulation 2026/1979: when both the table and the 10-hour
    alternative are available, the higher maximum may be used; when neither is, there is no
    maximum (`none`).
13. ORO.FTL.211(b) and (c) (Subpart FTL (B)) are alternative derogations: the larger one applies,
    they do not add up.
14. Fuel requirements expressed as "fuel to fly for N minutes" are checked against an input
    consumption rate in kg per hour.

## Not modelled

Annex I definitions other than those used here, Annex II (Part-ARO) beyond ARO.OPS.100, most of
Annex III (management system, MLR, cabin and flight crew), Annex IV other than the fuel points,
Annexes V to IX other than the points above, the certification specifications for FTL. Qualitative
duties are Boolean inputs.
-/

namespace EuLaw.Transport.AirOperations

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates -/

/-- Art. 10: the Regulation was published on 25 October 2012 (OJ L 296). -/
def published : Date := ⟨2012, 10, 25⟩

/-- Art. 10: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 10: the Regulation applies from 28 October 2012. -/
def application : Date := ⟨2012, 10, 28⟩

/-- Art. 10: entry into force and application coincide, on 28 October 2012. -/
theorem inForce_eq_application : inForce = application := by decide

/-- Art. 2 of Regulation 2026/1979: the Regulation was published on 13 November 2026. -/
def ftlBPublished : Date := ⟨2026, 11, 13⟩

/-- Art. 2 of Regulation 2026/1979: entry into force on the twentieth day following
    publication. -/
def ftlBInForce : Date := entryIntoForce ftlBPublished (some .twentiethDay)

/-- Art. 2 of Regulation 2026/1979: Annex I and point (4) of Annex II (ARO.OPS.235 and
    ORO.FTL.125) apply from 3 December 2026. -/
def ftlBEarlyApplication : Date := ⟨2026, 12, 3⟩

/-- Art. 2 of Regulation 2026/1979: the rest of the Regulation, including the new Art. 8 and
    Subpart FTL (B), applies from 15 October 2028. -/
def ftlBApplication : Date := ⟨2028, 10, 15⟩

/-- Art. 2 of Regulation 2026/1979: entry into force on 3 December 2026, the early application
    date. -/
theorem ftlBInForce_eq : ftlBInForce = ftlBEarlyApplication := by decide

/-- Art. 7(1): adaptation and replacement of aeroplane AOCs no later than 28 October 2014. -/
def aocDeadline : Date := ⟨2014, 10, 28⟩

/-- Art. 6(4): national offshore approvals may be kept until 30 June 2018. -/
def offshoreLimit : Date := ⟨2018, 6, 30⟩

/-- Art. 6(5): exemptions must have been granted before 22 March 2017. -/
def exemptionGrantLimit : Date := ⟨2017, 3, 22⟩

/-- Art. 6(5): exemptions are approvals until 2 September 2017. -/
def exemptionValidityEnd : Date := ⟨2017, 9, 2⟩

/-- Art. 6(6): public interest site derogation until 25 May 2028. -/
def pisLimit : Date := ⟨2028, 5, 25⟩

/-- Art. 9 and Art. 9a: the fixed date of 18 December 2017. -/
def osdFixedDate : Date := ⟨2017, 12, 18⟩

/-- Art. 9aa: maintenance check flights before 25 September 2019 give credit. -/
def mcfCreditDate : Date := ⟨2019, 9, 25⟩

/-- Art. 9b(1): first FTL review report no later than 18 February 2019. -/
def ftlReviewReport : Date := ⟨2019, 2, 18⟩

/-- Art. 9b(2): first report on support programmes and testing no later than 14 August 2023. -/
def supportReviewReport : Date := ⟨2023, 8, 14⟩

/-- Helper for Arts. 6, 7, 9 and 10: the dates are in chronological order. -/
theorem dates_ordered :
    application < aocDeadline ∧ aocDeadline < exemptionGrantLimit ∧
    exemptionGrantLimit < exemptionValidityEnd ∧ exemptionValidityEnd < osdFixedDate ∧
    osdFixedDate < offshoreLimit ∧ offshoreLimit < ftlReviewReport ∧
    ftlReviewReport < mcfCreditDate ∧ mcfCreditDate < supportReviewReport ∧
    supportReviewReport < ftlBEarlyApplication ∧ ftlBEarlyApplication < pisLimit ∧
    pisLimit < ftlBApplication := by decide

/-! ## Art. 1: scope -/

/-- Art. 1 and Art. 2: kinds of aircraft. -/
inductive AircraftKind where
  /-- Art. 2(1): aeroplane. -/
  | aeroplane
  /-- Art. 2(1aa): helicopter. -/
  | helicopter
  /-- Art. 2(15): gyroplane. -/
  | gyroplane
  /-- Art. 2(1b): balloon. -/
  | balloon
  /-- Art. 2(1c): sailplane. -/
  | sailplane
  /-- Art. 1(6): airship. -/
  | airship
  /-- Art. 2(13): VTOL-capable aircraft (VCA). -/
  | vca
  deriving DecidableEq, Repr

/-- Art. 2(1a), (1aa) and (15): a rotorcraft is a helicopter or a gyroplane. -/
def AircraftKind.isRotorcraft : AircraftKind → Bool
  | .helicopter | .gyroplane => true
  | _ => false

/-- Art. 2(1aa) and (15): a rotorcraft with power-driven rotors is a helicopter, one with freely
    rotating rotors a gyroplane (both with up to two rotors). -/
def rotorcraftKind (rotors : Nat) (powerDriven : Bool) : Option AircraftKind :=
  if rotors = 0 ∨ 2 < rotors then none
  else if powerDriven then some .helicopter else some .gyroplane

/-- Art. 5: the purpose of an operation. -/
inductive Purpose where
  /-- Art. 5(1): commercial air transport. -/
  | cat
  /-- Art. 5(6): commercial specialised operation. -/
  | commercialSpecialised
  /-- Art. 5(3), (4): non-commercial operation. -/
  | nonCommercial
  /-- Art. 5(3), (4): non-commercial specialised operation. -/
  | nonCommercialSpecialised
  /-- Art. 5(5): flight training by a training organisation. -/
  | flightTraining
  deriving DecidableEq, Repr

/-- Art. 5(2): the operations and approvals that bring in Annex V (Part-SPA). -/
inductive SpecialOp where
  /-- Art. 5(2)(a)(i): performance-based navigation. -/
  | pbn
  /-- Art. 5(2)(a)(ii): minimum navigation performance specifications. -/
  | mnps
  /-- Art. 5(2)(a)(iii): reduced vertical separation minima. -/
  | rvsm
  /-- Art. 5(2)(a)(iv): low-visibility operations or operational credits. -/
  | lvo
  /-- Art. 5(2)(b), (h)(i): dangerous goods. -/
  | dangerousGoods
  /-- Art. 5(2)(c): extended range operations of two-engined aeroplanes. -/
  | etops
  /-- Art. 5(2)(d): night vision imaging systems. -/
  | nvis
  /-- Art. 5(2)(e): helicopter hoist operations. -/
  | hho
  /-- Art. 5(2)(f): helicopter emergency medical service. -/
  | hems
  /-- Art. 5(2)(g): helicopter offshore operations. -/
  | hofo
  /-- Art. 5(2)(h)(ii): VCA emergency medical service. -/
  | vems
  deriving DecidableEq, Repr

/-- Art. 1, Art. 5 and Art. 6: an operation as relevant for the scope and the applicable
    Annexes. -/
structure Operation where
  /-- Art. 1: the aircraft. -/
  aircraft : AircraftKind
  /-- Art. 5: the purpose. -/
  purpose : Purpose
  /-- Art. 5(3), (4): complex motor-powered aircraft (Assumption 1). -/
  complex : Bool := false
  /-- Art. 6(8), (9): turboprop engines. -/
  turboprop : Bool := false
  /-- Art. 6(8), (9): maximum certificated take-off mass in kg. -/
  mctomKg : Nat := 0
  /-- Art. 5(2)(c): number of engines. -/
  engines : Nat := 1
  /-- Art. 1(8)(b), Art. 5(4a): conducted under instrument flight rules. -/
  ifr : Bool := false
  /-- Art. 1(5): within Art. 1(2)(a) of Regulation 216/2008 (military, customs, police, search
      and rescue, firefighting, coastguard or similar). -/
  stateOperation : Bool := false
  /-- Art. 1(1e), (7): tethered gas balloon. -/
  tetheredGasBalloon : Bool := false
  /-- Art. 1(1a): VCA by day under VFR with the surface in sight. -/
  vfrDaySurfaceInSight : Bool := true
  /-- Art. 1(1a): single pilot. -/
  singlePilot : Bool := true
  /-- Art. 6(4a), Art. 1(8)(a): the operation meets one of the cases of Art. 6(4a). -/
  art6_4a : Bool := false
  /-- Art. 1(4), Art. 2(8): high risk commercial specialised operation. -/
  highRisk : Bool := false
  /-- Art. 5(2): special operations conducted. -/
  specialOps : List SpecialOp := []
  deriving Repr

/-- Art. 1: the extent to which the Regulation applies. -/
inductive Scope where
  /-- The Regulation applies. -/
  | full
  /-- Art. 1(7): only the oversight requirements of Art. 3. -/
  | oversightOnly
  /-- Art. 1(5) to (8), Art. 1(1a): outside the Regulation. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 1(1), (1a) and (5) to (8): scope of the Regulation (Assumptions 2 and 3). -/
def scope (o : Operation) : Scope :=
  if o.stateOperation then .outside
  else match o.aircraft with
    | .airship => .outside
    | .balloon => if o.tetheredGasBalloon then .outside else .oversightOnly
    | .sailplane => .oversightOnly
    | .gyroplane =>
      if o.ifr || (o.purpose == .cat || o.purpose == .commercialSpecialised) && !o.art6_4a then
        .outside
      else .full
    | .vca => if o.vfrDaySurfaceInSight && o.singlePilot then .full else .outside
    | .aeroplane | .helicopter => .full

/-- Art. 1(6): airships are always outside. -/
theorem airship_outside (o : Operation) (h : o.aircraft = .airship) : scope o = .outside := by
  unfold scope; cases o.stateOperation <;> simp [h]

/-- Art. 1(8)(b): a gyroplane under IFR is outside. -/
theorem gyroplane_ifr_outside (o : Operation) (h : o.aircraft = .gyroplane) (hi : o.ifr = true) :
    scope o = .outside := by
  unfold scope; cases o.stateOperation <;> simp [h, hi]

/-! ## Art. 2: definitions -/

/-- Art. 2(1d): the facts that decide whether an operation is commercial. -/
structure CommercialFacts where
  /-- Remuneration or other valuable consideration. -/
  remuneration : Bool
  /-- Available to the public. -/
  availableToPublic : Bool
  /-- Performed under a contract between operator and customer. -/
  contract : Bool
  /-- The customer has control over the operator. -/
  customerControls : Bool
  deriving Repr

/-- Art. 2(1d): commercial operation. -/
def CommercialFacts.isCommercial (c : CommercialFacts) : Bool :=
  c.remuneration && (c.availableToPublic || (c.contract && !c.customerControls))

/-- Art. 2(1d): without remuneration there is no commercial operation. -/
theorem not_commercial_without_remuneration (c : CommercialFacts) (h : c.remuneration = false) :
    c.isCommercial = false := by simp [CommercialFacts.isCommercial, h]

/-- Art. 2(2): performance class B aeroplane (propeller, MOPSC 9 or less, MTOM 5 700 kg or
    less). -/
def performanceClassB (propeller : Bool) (mopsc mtomKg : Nat) : Bool :=
  propeller && decide (mopsc ≤ 9) && decide (mtomKg ≤ 5700)

/-- Art. 2(6), (17) and (18): an aeroplane CAT operation for the flight time rules. -/
structure CatFlight where
  /-- Art. 2(17): scheduled operation. -/
  scheduled : Bool := false
  /-- Art. 2(6), (18): non-scheduled on demand. -/
  onDemand : Bool := true
  /-- Art. 2(6), (18): maximum operational passenger seating configuration. -/
  mopsc : Nat
  /-- Art. 8(2) and Art. 2(16): emergency medical service. -/
  emergencyMedical : Bool := false
  /-- Art. 8(2): single-pilot operation. -/
  singlePilot : Bool := false
  deriving Repr

/-- Art. 2(6): air taxi operation, non-scheduled on demand with MOPSC 19 or less. -/
def CatFlight.airTaxi (f : CatFlight) : Bool :=
  !f.scheduled && f.onDemand && decide (f.mopsc ≤ 19)

/-- Art. 2(18) (from 15 October 2028): charter operation, non-scheduled on demand with MOPSC 20
    or more. -/
def CatFlight.charter (f : CatFlight) : Bool :=
  !f.scheduled && f.onDemand && decide (20 ≤ f.mopsc)

/-- Art. 2(6) and (18): air taxi and charter exclude each other. -/
theorem airTaxi_charter_exclusive (f : CatFlight) : !(f.airTaxi && f.charter) = true := by
  unfold CatFlight.airTaxi CatFlight.charter
  by_cases h : f.mopsc ≤ 19 <;> simp [h] <;> omega

/-- Art. 2(6) and (18): every non-scheduled on demand flight is air taxi or charter. -/
theorem airTaxi_or_charter (f : CatFlight) (hs : f.scheduled = false) (ho : f.onDemand = true) :
    (f.airTaxi || f.charter) = true := by
  unfold CatFlight.airTaxi CatFlight.charter
  by_cases h : f.mopsc ≤ 19 <;> simp [hs, ho, h] <;> omega

/-- Art. 2(7) and (8): specialised operation and its high risk commercial form. -/
def highRiskCommercialSpecialised (commercial specialised thirdPartiesEndangered
    determinedHighRisk : Bool) : Bool :=
  commercial && specialised && (thirdPartiesEndangered || determinedHighRisk)

/-! ## Art. 3: oversight capabilities -/

/-- Art. 3(5): the powers of authorised personnel. -/
inductive Power where
  /-- Art. 3(5)(a): examine records, data, procedures. -/
  | examine
  /-- Art. 3(5)(b): take copies or extracts. -/
  | copies
  /-- Art. 3(5)(c): ask for an oral explanation on site. -/
  | oralExplanation
  /-- Art. 3(5)(d): enter premises, operating sites or means of transport. -/
  | enter
  /-- Art. 3(5)(e): audits, investigations, assessments, inspections. -/
  | inspect
  /-- Art. 3(5)(f): take or initiate enforcement measures. -/
  | enforce
  deriving DecidableEq, Repr

/-- Art. 3(5): the six minimum powers. -/
def Power.all : List Power := [.examine, .copies, .oralExplanation, .enter, .inspect, .enforce]

/-- Art. 3(5): personnel hold at least every listed power. -/
def empowered (ps : List Power) : Bool := Power.all.all (fun p => ps.contains p)

/-- Art. 3(1) and (2): a valid designation of competent authorities. -/
def designationOk (authorities : Nat) (areasDefined coordination : Bool) : Bool :=
  decide (1 ≤ authorities) && (decide (authorities = 1) || (areasDefined && coordination))

/-- Art. 3(4): no oversight where there is evidence of a conflict of interest. -/
def mayOversee (conflictEvidence : Bool) : Bool := !conflictEvidence

/-- Art. 3(2): with a single authority, no coordination is needed. -/
theorem single_authority_ok (a c : Bool) : designationOk 1 a c = true := by
  simp [designationOk]

/-! ## Art. 4: ramp inspections and alcohol testing -/

/-- Art. 4(2) and (3): who carries out alcohol testing. -/
inductive AlcoholTester where
  /-- Art. 4(2): ramp inspectors within Subpart RAMP. -/
  | rampInspector
  /-- Art. 4(3): other authorised officials outside the programme. -/
  | otherOfficial
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): alcohol testing is valid within the ramp programme, or outside it if it
    meets the same objectives and principles. -/
def alcoholTestValid (t : AlcoholTester) (sameObjectivesAndPrinciples : Bool) : Bool :=
  match t with
  | .rampInspector => true
  | .otherOfficial => sameObjectivesAndPrinciples

/-- Art. 4(3): results of tests by other officials go into the centralised database
    (ARO.RAMP.145(b)). -/
def mustRecordInDatabase (t : AlcoholTester) : Bool := t == .otherOfficial

/-- Art. 4(4): additional testing for other psychoactive substances is notified to the Agency and
    to the Commission. -/
def otherSubstanceTestingOk (notifiedAgency notifiedCommission : Bool) : Bool :=
  notifiedAgency && notifiedCommission

/-! ## Art. 5 and Art. 6: applicable Annexes -/

/-- Art. 5: the Annexes of the Regulation (Part-ARO is Annex II, Part-ORO Annex III, Part-CAT
    Annex IV, Part-SPA Annex V, Part-NCC Annex VI, Part-NCO Annex VII, Part-SPO Annex VIII,
    Part-IAM Annex IX). -/
inductive Annex where
  /-- Annex III (Part-ORO). -/
  | iii
  /-- Annex IV (Part-CAT). -/
  | iv
  /-- Annex V (Part-SPA). -/
  | v
  /-- Annex VI (Part-NCC). -/
  | vi
  /-- Annex VII (Part-NCO). -/
  | vii
  /-- Annex VIII (Part-SPO). -/
  | viii
  /-- Annex IX (Part-IAM). -/
  | ix
  deriving DecidableEq, Repr

/-- Art. 6(8) and (9): a complex turboprop aeroplane of MCTOM 5 700 kg or less. -/
def smallTurboprop (o : Operation) : Bool :=
  o.aircraft == .aeroplane && o.complex && o.turboprop && decide (o.mctomKg ≤ 5700)

/-- Art. 6(4a): the derogation is available to other-than-complex aeroplanes and helicopters
    (Assumption 5). -/
def art6_4aApplies (o : Operation) : Bool := o.art6_4a && !o.complex

/-- Art. 5(2): whether a special operation brings in Annex V for this aircraft and purpose. -/
def SpecialOp.appliesTo (o : Operation) : SpecialOp → Bool
  | .pbn | .mnps | .rvsm | .lvo => o.aircraft == .aeroplane || o.aircraft == .helicopter
  | .dangerousGoods =>
    o.aircraft == .aeroplane || o.aircraft == .helicopter || o.aircraft == .vca
  | .etops => o.aircraft == .aeroplane && o.engines == 2 && o.purpose == .cat
  | .nvis | .hho | .hems => o.aircraft == .helicopter && o.purpose == .cat
  | .hofo => o.aircraft == .helicopter
  | .vems => o.aircraft == .vca

/-- Art. 5(1) to (6) with Art. 6(4a), (8) and (9): the operational Annexes, before Annex V. -/
def baseAnnexes (o : Operation) : List Annex :=
  match o.aircraft with
  | .vca => if o.purpose == .flightTraining then [.ix] else [.iii, .ix]
  | .gyroplane => [.vii]
  | .aeroplane | .helicopter =>
    match o.purpose with
    | .cat => if art6_4aApplies o then [.vii] else [.iii, .iv]
    | .commercialSpecialised => if art6_4aApplies o then [.vii] else [.iii, .viii]
    | .nonCommercial => if o.complex && !smallTurboprop o then [.iii, .vi] else [.vii]
    | .nonCommercialSpecialised => if o.complex then [.iii, .viii] else [.vii]
    | .flightTraining => if o.complex && !smallTurboprop o then [.vi] else [.vii]
  | _ => []

/-- Art. 5: the Annexes that apply to an operation within the scope of the Regulation. -/
def annexes (o : Operation) : List Annex :=
  if scope o != .full then []
  else
    let b := baseAnnexes o
    if o.specialOps.any (·.appliesTo o) then b ++ [.v] else b

/-- Art. 1(2) to (4), Art. 5 and Annex III: how the operator is overseen. -/
inductive Regime where
  /-- Art. 1(2), ORO.AOC.100: air operator certificate. -/
  | aoc
  /-- Art. 1(3), ORO.DEC.100: declaration. -/
  | declaration
  /-- Art. 1(3), (4): declaration and authorisation of a high risk operation. -/
  | declarationAndAuthorisation
  /-- Art. 5(5): approved training organisation under Part-ORA of Regulation 1178/2011. -/
  | trainingOrganisation
  /-- No certificate, declaration or authorisation. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 1(2) to (4), Art. 5(3), (5), (6), Art. 6(4a), (8), ORO.AOC.100(a) and ORO.DEC.100: the
    oversight regime of an operation within the scope (Assumption 4). -/
def regime (o : Operation) : Regime :=
  if scope o != .full then .none
  else if o.purpose == .flightTraining then .trainingOrganisation
  else match o.aircraft with
    | .vca => .aoc
    | .aeroplane | .helicopter =>
      match o.purpose with
      | .cat => if art6_4aApplies o then .none else .aoc
      | .commercialSpecialised =>
        if art6_4aApplies o then .none
        else if o.highRisk then .declarationAndAuthorisation else .declaration
      | .nonCommercial => if o.complex && !smallTurboprop o then .declaration else .none
      | .nonCommercialSpecialised => if o.complex then .declaration else .none
      | .flightTraining => .trainingOrganisation
    | _ => .none

/-- Art. 5(1): an aeroplane CAT operation outside Art. 6(4a) needs an AOC and Annexes III and
    IV. -/
theorem cat_aoc (o : Operation) (ha : o.aircraft = .aeroplane) (hp : o.purpose = .cat)
    (hs : o.stateOperation = false) (hd : o.art6_4a = false) (hx : o.specialOps = []) :
    regime o = .aoc ∧ annexes o = [.iii, .iv] := by
  simp [regime, annexes, scope, baseAnnexes, art6_4aApplies, ha, hp, hs, hd, hx]

/-- Art. 6(8): a complex turboprop aeroplane of 5 700 kg or less in non-commercial operation is
    under Annex VII and needs no declaration. -/
theorem art6_8_annexVII (o : Operation) (ha : o.aircraft = .aeroplane)
    (hp : o.purpose = .nonCommercial) (hs : o.stateOperation = false)
    (ht : smallTurboprop o = true) (hx : o.specialOps = []) :
    regime o = .none ∧ annexes o = [.vii] := by
  simp [regime, annexes, scope, baseAnnexes, ha, hp, hs, ht, hx]

/-- Art. 5(3) and Assumption 4: non-commercial specialised operations of a small complex
    turboprop still require a declaration (Art. 6(8) touches only the first sentence of
    Art. 5(3)). -/
theorem small_turboprop_specialised_declares (o : Operation) (ha : o.aircraft = .aeroplane)
    (hp : o.purpose = .nonCommercialSpecialised) (hs : o.stateOperation = false)
    (hc : o.complex = true) : regime o = .declaration := by
  simp [regime, scope, ha, hp, hs, hc]

/-- Art. 5(5): a training organisation never operates under Annex III (Part-ORO). -/
theorem training_no_partORO (o : Operation) (hp : o.purpose = .flightTraining) :
    Annex.iii ∉ baseAnnexes o := by
  unfold baseAnnexes
  cases h : o.aircraft <;> simp [hp] <;> split <;> simp

/-- Art. 1(3), (4) and Art. 5: an AOC and a declaration exclude each other, and only commercial
    specialised operations need an authorisation. -/
theorem authorisation_only_spo (o : Operation) (h : regime o = .declarationAndAuthorisation) :
    o.purpose = .commercialSpecialised := by
  unfold regime at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h <;> (try split at h) <;> (try split at h) <;> simp_all
      · split at h <;> (try split at h) <;> (try split at h) <;> simp_all
      · cases h

/-- Art. 5(7): on flights directly connected to specialised operations, only crew members and
    persons indispensable to the mission may be carried. -/
def mayBeCarriedOnSpecialised (crewMember indispensableToMission : Bool) : Bool :=
  crewMember || indispensableToMission

/-- Art. 6(2): a Member State may use the derogation of Decision C(2009) 7633 for Annex II
    aircraft in CAT if it is an addressee, or if it notified its intention before use and the
    assessment by the Commission and the Agency finds that the use corresponds to the initial
    safety assessment; otherwise a new request under Art. 14(6) of Regulation 216/2008 is
    needed. -/
def art6_2DerogationUsable (addressee notifiedBeforeUse correspondsToInitialAssessment : Bool) :
    Bool :=
  addressee || (notifiedBeforeUse && correspondsToInitialAssessment)

/-- Art. 6(3): flights that stay under national law. -/
def art6_3National (designOrProductionTypeFlight ferryNoPaxOrCargo onAocOrDeclaration : Bool) :
    Bool :=
  designOrProductionTypeFlight || (ferryNoPaxOrCargo && !onAocOrDeclaration)

/-- Art. 6(4a): the three cases in which other-than-complex aircraft may be operated under
    Annex VII. -/
inductive Art6_4aCase where
  /-- Art. 6(4a)(a): cost-shared flights by private individuals. -/
  | costShared (allOccupantsShare : Bool) (personsSharing : Nat)
  /-- Art. 6(4a)(b): competition flights or flying displays; amounts in cents. -/
  | competitionOrDisplay (onlyCostRecovery : Bool) (prizeCents capCents : Nat)
  /-- Art. 6(4a)(c): introductory, parachute, towing or aerobatic flights by a training
      organisation or a club. -/
  | clubFlight (eligibleOrganisation ownedOrDryLeased noProfitOutside marginalNonMembers : Bool)
  deriving Repr

/-- Art. 6(4a): the conditions of each case (direct cost shared by all occupants, pilot included,
    at most six persons; costs and prizes up to the value set by the authority; ownership or dry
    lease, no profit distributed outside, non-members marginal). -/
def Art6_4aCase.ok : Art6_4aCase → Bool
  | .costShared all n => all && decide (n ≤ 6)
  | .competitionOrDisplay c p cap => c && decide (p ≤ cap)
  | .clubFlight e o n m => e && o && n && m

/-- Art. 6(4a)(a): a seventh person sharing the costs takes the flight out of the derogation. -/
theorem costShared_seven : (Art6_4aCase.costShared true 7).ok = false := by decide

/-- Art. 6(4): national offshore approvals are possible until 30 June 2018 (Assumption 6). -/
def offshoreNationalAllowed (d : Date) : Bool := decide (d ≤ offshoreLimit)

/-- Art. 6(5): an exemption granted before 22 March 2017 counts as a CAT.POL.A.300(a) approval
    until 2 September 2017. -/
def exemptionIsApproval (granted d : Date) : Bool :=
  decide (granted < exemptionGrantLimit) && decide (d ≤ exemptionValidityEnd)

/-- Art. 6(6): existing helicopter operations to or from a public interest site under national
    conditions, where performance class 1 cannot be met, until 25 May 2028. -/
def pisDerogation (existing pc1Impossible : Bool) (d : Date) : Bool :=
  existing && pc1Impossible && decide (d ≤ pisLimit)

/-- Art. 6(6): the derogation ends after 25 May 2028. -/
theorem pis_ends (e p : Bool) (d : Date) (h : pisLimit < d) : pisDerogation e p d = false := by
  unfold pisDerogation
  have : ¬ d ≤ pisLimit := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [this]

/-! ## Art. 7: air operator certificates -/

/-- Art. 7(1): an aeroplane AOC issued before the Regulation applied is valid at `d` if `d` is no
    later than 28 October 2014 or it has been replaced by an Annex II certificate. -/
def legacyAocValid (d : Date) (replaced : Bool) : Bool := decide (d ≤ aocDeadline) || replaced

/-- Art. 7(2): the content of the helicopter AOC conversion report. -/
structure ConversionReport where
  /-- Art. 7(2)(a): the national requirements. -/
  nationalRequirements : Bool
  /-- Art. 7(2)(b): the scope of privileges. -/
  privileges : Bool
  /-- Art. 7(2)(c): differences with Annexes III, IV and V and how and when compliance comes. -/
  differencesAndPlan : Bool
  /-- Art. 7(2), last subparagraph: copies of the documents. -/
  copies : Bool
  /-- Art. 7(2): established in consultation with the Agency. -/
  agencyConsulted : Bool
  deriving Repr

/-- Art. 7(2): a complete conversion report. -/
def ConversionReport.complete (r : ConversionReport) : Bool :=
  r.nationalRequirements && r.privileges && r.differencesAndPlan && r.copies && r.agencyConsulted

/-! ## Art. 8: flight time limitations -/

/-- Art. 8: the flight time rules that apply. -/
inductive FtlRegime where
  /-- Art. 8(1): Subpart FTL of Annex III (Subpart FTL (A) from 15 October 2028). -/
  | ftlA
  /-- Art. 8(1) as replaced by Regulation 2026/1979: Subpart FTL (B) of Annex III. -/
  | ftlB
  /-- Art. 8(2) (until 14 October 2028): national law under Art. 8(4) of Regulation 3922/91 and
      Subpart Q of its Annex III. -/
  | subpartQ
  /-- National law of the Member State of the principal place of business. -/
  | nationalPPB
  /-- National law of the principal place of business or, failing that, of establishment or
      residence. -/
  | nationalPPBOrEstablishment
  /-- Not covered by Art. 8 (Assumption 8). -/
  | notCovered
  deriving DecidableEq, Repr

/-- Art. 8: the flight time rules of an operation on date `d`. `cf` describes an aeroplane CAT
    flight (Art. 2(6), (16) to (18)); it is ignored for other operations. -/
def ftlRegime (d : Date) (o : Operation) (cf : CatFlight) : FtlRegime :=
  let complexAH := (o.aircraft == .aeroplane || o.aircraft == .helicopter) && o.complex
  let nc := o.purpose == .nonCommercial || o.purpose == .nonCommercialSpecialised
  if d < ftlBApplication then
    match o.aircraft, o.purpose with
    | .aeroplane, .cat =>
      if cf.airTaxi || cf.emergencyMedical || cf.singlePilot then .subpartQ else .ftlA
    | .helicopter, .cat | .sailplane, .cat => .nationalPPB
    | .vca, _ => .nationalPPBOrEstablishment
    | .aeroplane, .commercialSpecialised | .helicopter, .commercialSpecialised
    | .sailplane, .commercialSpecialised => .nationalPPBOrEstablishment
    | _, _ => if nc && complexAH then .nationalPPBOrEstablishment else .notCovered
  else
    match o.aircraft, o.purpose with
    | .aeroplane, .cat =>
      if cf.emergencyMedical || cf.airTaxi then .ftlB
      else if cf.scheduled || cf.charter then .ftlA else .notCovered
    | .helicopter, .cat => .nationalPPB
    | .vca, _ => .nationalPPBOrEstablishment
    | .aeroplane, .commercialSpecialised | .helicopter, .commercialSpecialised =>
      .nationalPPBOrEstablishment
    | _, _ => if nc && complexAH then .nationalPPBOrEstablishment else .notCovered

/-- Art. 8(3) in both versions: helicopter CAT stays under the national law of the principal
    place of business. -/
theorem helicopter_cat_national (d : Date) (o : Operation) (cf : CatFlight)
    (ha : o.aircraft = .helicopter) (hp : o.purpose = .cat) : ftlRegime d o cf = .nationalPPB := by
  unfold ftlRegime; split <;> simp [ha, hp]

/-- Art. 8(2), old and new: an air taxi flight moves from Subpart Q to Subpart FTL (B) on
    15 October 2028. -/
theorem airTaxi_switch (o : Operation) (cf : CatFlight) (ha : o.aircraft = .aeroplane)
    (hp : o.purpose = .cat) (ht : cf.airTaxi = true) (d : Date) :
    ftlRegime d o cf = (if d < ftlBApplication then .subpartQ else .ftlB) := by
  unfold ftlRegime; split <;> simp [ha, hp, ht]

/-- Art. 8(3) and (4), old and new (counterexample to persistence): sailplane CAT is under
    national law until 14 October 2028 and no longer listed from 15 October 2028. -/
theorem sailplane_dropped (o : Operation) (cf : CatFlight) (ha : o.aircraft = .sailplane)
    (hp : o.purpose = .cat) :
    ftlRegime ⟨2028, 10, 14⟩ o cf = .nationalPPB ∧
    ftlRegime ftlBApplication o cf = .notCovered := by
  constructor
  · have : (⟨2028, 10, 14⟩ : Date) < ftlBApplication := by decide
    simp [ftlRegime, this, ha, hp]
  · have : ¬ ftlBApplication < ftlBApplication := Nat.lt_irrefl _
    simp [ftlRegime, this, ha, hp]

/-- Art. 139(3) of Regulation 2018/1139 with Art. 8 of this Regulation: taking 15 October 2028
    as the date of application of the rules under Art. 32(1)(a) of 2018/1139, the air taxi rules
    of `AviationHarmonisation.ftlRules` agree with `ftlRegime` before and after that date. -/
theorem agrees_with_reg3922 :
    let f : EuLaw.Transport.AviationHarmonisation.FlightOperation :=
      { scheduled := false, onDemand := true, mopsc := 9 }
    let o : Operation := { aircraft := .aeroplane, purpose := .cat }
    let cf : CatFlight := { mopsc := 9 }
    EuLaw.Transport.AviationHarmonisation.ftlRules (some ftlBApplication) f ⟨2026, 12, 11⟩ =
        some .subpartQ ∧ ftlRegime ⟨2026, 12, 11⟩ o cf = .subpartQ ∧
    EuLaw.Transport.AviationHarmonisation.ftlRules (some ftlBApplication) f ftlBApplication =
        some .rules2018_1139 ∧ ftlRegime ftlBApplication o cf = .ftlB := by
  decide

/-! ## Art. 9 to Art. 9b: transitional provisions and review -/

/-- Helper for Art. 9 and Art. 9a: the later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- Art. 9 and Art. 9a: 18 December 2017 or two years after approval of the operational
    suitability data, whichever is later (Assumption 7). -/
def osdDeadline (osdApproved : Date) : Date := later osdFixedDate (osdApproved.addMonths 24)

/-- Art. 9: the deadline is never before 18 December 2017. -/
theorem osdDeadline_ge_fixed (a : Date) : osdFixedDate ≤ osdDeadline a := by
  unfold osdDeadline later
  split
  · assumption
  · exact Nat.le_refl _

/-- Art. 9: the deadline is never before two years after approval. -/
theorem osdDeadline_ge_approval (a : Date) : a.addMonths 24 ≤ osdDeadline a := by
  unfold osdDeadline later
  split
  · exact Nat.le_refl _
  · rename_i h
    show (a.addMonths 24).toDays ≤ osdFixedDate.toDays
    have : ¬ osdFixedDate.toDays ≤ (a.addMonths 24).toDays := h
    omega

/-- Art. 9: the basis for changing an MEL approved before the Regulation applied (which is
    deemed approved and may still be used). -/
inductive MelChangeBasis where
  /-- Art. 9, second subparagraph: an MMEL exists in the operational suitability data, so
      changes follow ORO.MLR.105 of Annex III. -/
  | oroMlr105
  /-- Art. 9, third subparagraph: no such MMEL, so changes follow the MMEL accepted by the State
      of the Operator or Registry. -/
  | stateMmel
  deriving DecidableEq, Repr

/-- Art. 9: the basis for an MEL change. -/
def melChangeBasis (mmelInOsd : Bool) : MelChangeBasis :=
  if mmelInOsd then .oroMlr105 else .stateMmel

/-- Art. 9aa: credit for SPO.SPEC.MCF.115(a)(1) for a pilot who acted as pilot-in-command on a
    Level A maintenance check flight before 25 September 2019. -/
def mcfCredit (lastLevelAFlightAsPic : Option Date) : Bool :=
  match lastLevelAFlightAsPic with
  | some d => decide (d < mcfCreditDate)
  | none => false

/-- Art. 9aa: the credit applies, and the operator must ensure a briefing on the differences
    with Section 5 of Subpart E of Annex VIII; the credit is usable once the briefing is given. -/
def mcfCreditUsable (lastLevelAFlightAsPic : Option Date) (briefed : Bool) : Bool :=
  mcfCredit lastLevelAFlightAsPic && briefed

/-- Art. 9b(1)(a) to (d): the duty features whose impact on alertness the review assesses
    (duty and sector thresholds). -/
def reviewItem (dutyMin : Nat) (favourableTime unknownAcclimatisation : Bool) (sectors : Nat) :
    Bool :=
  (favourableTime && decide (13 * 60 < dutyMin)) || (!favourableTime && decide (10 * 60 < dutyMin))
    || (unknownAcclimatisation && decide (11 * 60 < dutyMin)) || decide (6 < sectors)

/-- Art. 9b(1): until 14 October 2028 the Agency conducts the review with a first report by
    18 February 2019; from 15 October 2028 the Agency and the competent authorities monitor. -/
def ftlReviewByAgencyAlone (d : Date) : Bool := decide (d < ftlBApplication)

/-! ## Annex III: AOC and declaration -/

/-- Annex III, ORO.AOC.130(a): a flight data monitoring programme for aeroplanes above 27 000 kg
    MCTOM. -/
def fdmRequired (mctomKg : Nat) : Bool := decide (27000 < mctomKg)

/-- Annex III, ORO.DEC.100: the duties of a declared operator. -/
inductive DeclarationDuty where
  /-- (a): information before commencing operations, with the Appendix I form. -/
  | informBeforeStart
  /-- (b): list of alternative means of compliance. -/
  | notifyAltMoC
  /-- (c): maintain compliance. -/
  | maintainCompliance
  /-- (d): notify changes without delay by amended declaration. -/
  | notifyChanges
  /-- (e): notify cessation. -/
  | notifyCessation
  deriving DecidableEq, Repr

/-- Annex III, ORO.DEC.100: the five duties. -/
def DeclarationDuty.all : List DeclarationDuty :=
  [.informBeforeStart, .notifyAltMoC, .maintainCompliance, .notifyChanges, .notifyCessation]

/-! ## Annex III, Subpart FTL: definitions (ORO.FTL.105) -/

/-- Helper for Annex III, ORO.FTL.105: overlap in minutes of the intervals `[a, b)` and `[c, e)`. -/
def overlap (a b c e : Nat) : Nat := min b e - max a c

/-- Annex III, ORO.FTL.105(28): minutes of a duty `[s, e)` (minutes from 00:00 of the first day, `e`
    at most 48 hours) inside the WOCL, 02:00 to 05:59, on either day. -/
def woclEncroachment (s e : Nat) : Nat := overlap s e 120 360 + overlap s e 1560 1800

/-- Annex III, ORO.FTL.105(9): night duty encroaches any portion of 02:00 to 04:59. -/
def nightDuty (s e : Nat) : Bool := decide (0 < overlap s e 120 300 + overlap s e 1560 1740)

/-- Annex III, ORO.FTL.105(8): the two types of disruptive schedule chosen by the competent
    authority. -/
inductive DisruptiveType where
  /-- Annex III, ORO.FTL.105(8)(a): early type. -/
  | early
  /-- Annex III, ORO.FTL.105(8)(b): late type. -/
  | late
  deriving DecidableEq, Repr

/-- Annex III, ORO.FTL.105(8)(a)(i), (b)(i): early start, from 05:00 to 05:59 (early type) or to
    06:59 (late type); `t` is a time of day in minutes. -/
def earlyStart (ty : DisruptiveType) (t : Nat) : Bool :=
  match ty with
  | .early => decide (300 ≤ t ∧ t < 360)
  | .late => decide (300 ≤ t ∧ t < 420)

/-- Annex III, ORO.FTL.105(8)(a)(ii), (b)(ii): late finish, from 23:00 (early type) or 00:00 (late
    type) to 01:59. -/
def lateFinish (ty : DisruptiveType) (t : Nat) : Bool :=
  match ty with
  | .early => decide (1380 ≤ t ∧ t < 1440) || decide (t < 120)
  | .late => decide (t < 120)

/-- Annex III, ORO.FTL.105(8): every early-type early start is a late-type early start, and every
    late-type late finish is an early-type late finish. -/
theorem disruptive_nesting (t : Nat) :
    (earlyStart .early t → earlyStart .late t) ∧
      (lateFinish .late t → lateFinish .early t) := by
  simp [earlyStart, lateFinish]; omega

/-- Annex III, ORO.FTL.105(1), Table 1: states of acclimatisation. -/
inductive Acclimatisation where
  /-- "B": acclimatised to the departure time zone. -/
  | departure
  /-- "D": acclimatised to the time zone where the next duty starts. -/
  | next
  /-- "X": unknown state of acclimatisation. -/
  | unknown
  deriving DecidableEq, Repr

/-- Annex III, ORO.FTL.105(1), Table 1: rows by time difference (minutes) and columns by time
    elapsed since reporting at reference time (minutes) (Assumption 9). -/
def acclimatisation (diffMin elapsedMin : Nat) : Option Acclimatisation :=
  let col := if elapsedMin < 2880 then 0 else if elapsedMin < 4320 then 1
    else if elapsedMin < 5760 then 2 else if elapsedMin < 7200 then 3 else 4
  if diffMin ≤ 120 then some .departure
  else if col = 0 then
    if diffMin ≤ 720 then some .departure else none
  else if diffMin < 240 then some .next
  else if diffMin ≤ 360 then some (if col = 1 then .unknown else .next)
  else if diffMin ≤ 540 then some (if col ≤ 2 then .unknown else .next)
  else if diffMin ≤ 720 then some (if col ≤ 3 then .unknown else .next)
  else none

/-- Annex III, ORO.FTL.105(1), Table 1: after 120 hours a crew member within 12 hours of time
    difference is acclimatised to the new time zone. -/
theorem acclimatised_after_120h (diff e : Nat) (h1 : 120 < diff) (h2 : diff ≤ 720)
    (he : 7200 ≤ e) : acclimatisation diff e = some .next := by
  unfold acclimatisation
  have : ¬ diff ≤ 120 := by omega
  have e1 : ¬ e < 2880 := by omega
  have e2 : ¬ e < 4320 := by omega
  have e3 : ¬ e < 5760 := by omega
  have e4 : ¬ e < 7200 := by omega
  simp only [this, e1, e2, e3, e4, ite_false]
  by_cases a : diff < 240
  · simp [a]
  · by_cases b : diff ≤ 360
    · simp [a, b]
    · by_cases c : diff ≤ 540
      · simp [a, b, c]
      · simp [a, b, c, h2]

/-! ## Annex III, ORO.FTL.205(b): maximum daily FDP -/

/-- Annex III, ORO.FTL.205(b)(1), Table 2: the thirteen bands of the start of the FDP at reference
    time. -/
inductive Band where
  /-- 0600 to 1329. -/
  | b0600
  /-- 1330 to 1359. -/
  | b1330
  /-- 1400 to 1429. -/
  | b1400
  /-- 1430 to 1459. -/
  | b1430
  /-- 1500 to 1529. -/
  | b1500
  /-- 1530 to 1559. -/
  | b1530
  /-- 1600 to 1629. -/
  | b1600
  /-- 1630 to 1659. -/
  | b1630
  /-- 1700 to 0459. -/
  | b1700
  /-- 0500 to 0514. -/
  | b0500
  /-- 0515 to 0529. -/
  | b0515
  /-- 0530 to 0544. -/
  | b0530
  /-- 0545 to 0559. -/
  | b0545
  deriving DecidableEq, Repr

/-- Annex III, ORO.FTL.205(b)(1), Table 2: the band of a start time (minutes after 00:00, modulo a
    day). -/
def band (t : Nat) : Band :=
  let m := t % 1440
  if m < 300 then .b1700 else if m < 315 then .b0500 else if m < 330 then .b0515
  else if m < 345 then .b0530 else if m < 360 then .b0545 else if m < 810 then .b0600
  else if m < 840 then .b1330 else if m < 870 then .b1400 else if m < 900 then .b1430
  else if m < 930 then .b1500 else if m < 960 then .b1530 else if m < 990 then .b1600
  else if m < 1020 then .b1630 else .b1700

/-- Annex III, ORO.FTL.205(b)(1), Table 2: the row of a band, columns 1-2, 3, ..., 10 sectors, in
    minutes, transcribed cell by cell. -/
def Band.row : Band → List Nat
  | .b0600 => [780, 750, 720, 690, 660, 630, 600, 570, 540]
  | .b1330 => [765, 735, 705, 675, 645, 615, 585, 555, 540]
  | .b1400 => [750, 720, 690, 660, 630, 600, 570, 540, 540]
  | .b1430 => [735, 705, 675, 645, 615, 585, 555, 540, 540]
  | .b1500 => [720, 690, 660, 630, 600, 570, 540, 540, 540]
  | .b1530 => [705, 675, 645, 615, 585, 555, 540, 540, 540]
  | .b1600 => [690, 660, 630, 600, 570, 540, 540, 540, 540]
  | .b1630 => [675, 645, 615, 585, 555, 540, 540, 540, 540]
  | .b1700 => [660, 630, 600, 570, 540, 540, 540, 540, 540]
  | .b0500 => [720, 690, 660, 630, 600, 570, 540, 540, 540]
  | .b0515 => [735, 705, 675, 645, 615, 585, 555, 540, 540]
  | .b0530 => [750, 720, 690, 660, 630, 600, 570, 540, 540]
  | .b0545 => [765, 735, 705, 675, 645, 615, 585, 555, 540]

/-- Helper for Annex III, ORO.FTL.205(b): the column of a number of sectors (1 and 2 share the
    first). -/
def column (sectors : Nat) : Nat := sectors - 2

/-- Annex III, ORO.FTL.205(b)(1), Table 2: maximum basic daily FDP of acclimatised crew members, in
    minutes (Assumption 10). -/
def table2 (start sectors : Nat) : Option Nat :=
  if sectors = 0 ∨ 10 < sectors then none else some ((band start).row.getD (column sectors) 0)

/-- Annex III, ORO.FTL.205(b)(2), Table 3: unknown state of acclimatisation, 1-2 to 8 sectors. -/
def table3Row : List Nat := [660, 630, 600, 570, 540, 540, 540]

/-- Annex III, ORO.FTL.205(b)(3), Table 4: unknown state of acclimatisation under FRM, 1-2 to 8
    sectors. -/
def table4Row : List Nat := [720, 690, 660, 630, 600, 570, 540]

/-- Annex III, ORO.FTL.205(b)(2), (3): maximum basic daily FDP in an unknown state of
    acclimatisation, with or without FRM (Assumption 10). -/
def table3or4 (frm : Bool) (sectors : Nat) : Option Nat :=
  if sectors = 0 ∨ 8 < sectors then none
  else some ((if frm then table4Row else table3Row).getD (column sectors) 0)

/-- Annex III, ORO.FTL.205(b): the maximum basic daily FDP for a state of acclimatisation. -/
def maxDailyFdp (acc : Acclimatisation) (frm : Bool) (start sectors : Nat) : Option Nat :=
  match acc with
  | .unknown => table3or4 frm sectors
  | _ => table2 start sectors

/-- Annex III, ORO.FTL.205(b)(1): the base value (1-2 sectors) of each band. -/
def Band.base : Band → Nat
  | .b0600 => 780 | .b1330 => 765 | .b1400 => 750 | .b1430 => 735 | .b1500 => 720
  | .b1530 => 705 | .b1600 => 690 | .b1630 => 675 | .b1700 => 660 | .b0500 => 720
  | .b0515 => 735 | .b0530 => 750 | .b0545 => 765

/-- Annex III, ORO.FTL.205(b)(1), Table 2: each row drops 30 minutes a sector from its base, never
    below 9 hours (a check of the transcription). -/
theorem table2_pattern (b : Band) :
    ∀ i, i < 9 → b.row.getD i 0 = max 540 (b.base - 30 * i) := by
  cases b <;> decide

/-- Annex III, ORO.FTL.205(b)(1), Table 2: between 9 and 13 hours. -/
theorem table2_bounds (b : Band) :
    ∀ i, i < 9 → 540 ≤ b.row.getD i 0 ∧ b.row.getD i 0 ≤ 780 := by
  cases b <;> decide

/-- Annex III, ORO.FTL.205(b)(1), Table 2: one more sector never allows a longer FDP. -/
theorem table2_antitone (b : Band) : ∀ i, i < 8 → b.row.getD (i + 1) 0 ≤ b.row.getD i 0 := by
  cases b <;> decide

/-- Annex III, ORO.FTL.205(b): an unknown state of acclimatisation (Table 3) never allows more than
    any acclimatised start time (Table 2). -/
theorem table3_le_table2 (b : Band) : ∀ i, i < 7 → table3Row.getD i 0 ≤ b.row.getD i 0 := by
  cases b <;> decide

/-- Annex III, ORO.FTL.205(b)(3): FRM (Table 4) allows at least Table 3, and one more hour for 1-2
    to 4 sectors. -/
theorem table4_ge_table3 :
    (∀ i, i < 7 → table3Row.getD i 0 ≤ table4Row.getD i 0) ∧
    (∀ i, i < 3 → table4Row.getD i 0 = table3Row.getD i 0 + 60) := by decide

/-- Annex III, ORO.FTL.205(b)(1): the 13-hour FDP is reached only with 1 or 2 sectors starting
    between 06:00 and 13:29. -/
theorem thirteen_hours (t s : Nat) (h : table2 t s = some 780) :
    band t = .b0600 ∧ (s = 1 ∨ s = 2) := by
  unfold table2 at h
  split at h
  · cases h
  · rename_i hs
    simp only [Option.some.injEq] at h
    generalize hb : band t = b at h
    have hc : column s < 9 := by unfold column; omega
    have key : ∀ b : Band, ∀ i, i < 9 → b.row.getD i 0 = 780 → b = .b0600 ∧ i = 0 := by
      intro b; cases b <;> decide
    obtain ⟨h1, h2⟩ := key b (column s) hc h
    refine ⟨h1, ?_⟩
    unfold column at h2; omega

/-! ## Annex III, ORO.FTL.205(c) to (f): extensions and discretion -/

/-- Annex III, ORO.FTL.205(c): the cabin crew FDP extension is the difference in reporting time, at
    most 1 hour. -/
def cabinCrewExtension (reportingDifference : Nat) : Nat := min reportingDifference 60

/-- Annex III, ORO.FTL.205(d)(3): maximum sectors for an extension, by WOCL encroachment in minutes.
    -/
def extensionMaxSectors (woclMin : Nat) : Nat :=
  if woclMin = 0 then 5 else if woclMin ≤ 120 then 4 else 2

/-- Annex III, ORO.FTL.205(d)(1), (3), (4): an extension of up to 1 hour is allowed if fewer than
    two were used in the 7 consecutive days and the sector limit is met, and it is not combined with
    in-flight rest or split duty (Assumption 11). -/
def extensionAllowed (sectors woclMin usedIn7Days : Nat) (inflightRestOrSplit : Bool) : Bool :=
  decide (usedIn7Days < 2) && decide (sectors ≤ extensionMaxSectors woclMin) &&
    !inflightRestOrSplit

/-- Annex III, ORO.FTL.205(d)(1)(i), (ii): rest compensation, pre- and post-flight rest plus 2 hours
    each or post-flight rest plus 4 hours. -/
def extensionRestOk (preIncrease postIncrease : Nat) : Bool :=
  decide (120 ≤ preIncrease ∧ 120 ≤ postIncrease) || decide (240 ≤ postIncrease)

/-- Annex III, ORO.FTL.205(d)(3): more WOCL encroachment never allows more sectors. -/
theorem extensionMaxSectors_antitone (a b : Nat) (h : a ≤ b) :
    extensionMaxSectors b ≤ extensionMaxSectors a := by
  unfold extensionMaxSectors
  by_cases h1 : a = 0 <;> by_cases h2 : b = 0 <;> by_cases h3 : a ≤ 120 <;>
    by_cases h4 : b ≤ 120 <;> simp [h1, h2, h3, h4] <;> omega

/-- Annex III, ORO.FTL.205(f)(1)(i): the commander may increase the FDP by at most 2 hours, or 3
    hours with an augmented flight crew. -/
def discretionMax (maxFdp : Nat) (augmented : Bool) : Nat :=
  maxFdp + if augmented then 180 else 120

/-- Annex III, ORO.FTL.205(f)(1)(iii): the rest following the FDP may be reduced to no less than 10
    hours. -/
def discretionRestOk (rest : Nat) : Bool := decide (600 ≤ rest)

/-- Annex III, ORO.FTL.205(f)(5): a copy of the report goes to the competent authority when the FDP
    increase or rest reduction exceeds 1 hour. -/
def reportToAuthority (increaseOrReduction : Nat) : Bool := decide (60 < increaseOrReduction)

/-- Annex III, ORO.FTL.205(f)(5): the copy is sent not later than 28 days after the event. -/
def reportDeadline (event : Date) : Date := event.addDays 28

/-- Annex III, ORO.FTL.205(f)(1)(i): discretion never exceeds 3 hours. -/
theorem discretion_le (m : Nat) (a : Bool) : discretionMax m a ≤ m + 180 := by
  unfold discretionMax; cases a <;> simp

/-! ## Annex III, ORO.FTL.210: cumulative limits -/

/-- Annex III, ORO.FTL.210: cumulative duty and flight times in minutes over the reference periods.
    -/
structure Cumulative where
  /-- Annex III, ORO.FTL.210(a)(1): duty in any 7 consecutive days. -/
  duty7 : Nat
  /-- Annex III, ORO.FTL.210(a)(2): duty in any 14 consecutive days. -/
  duty14 : Nat
  /-- Annex III, ORO.FTL.210(a)(3): duty in any 28 consecutive days. -/
  duty28 : Nat
  /-- Annex III, ORO.FTL.210(b)(1): flight time in any 28 consecutive days. -/
  flight28 : Nat
  /-- Annex III, ORO.FTL.210(b)(2): flight time in the calendar year. -/
  flightYear : Nat
  /-- Annex III, ORO.FTL.210(b)(3): flight time in any 12 consecutive calendar months. -/
  flight12m : Nat
  deriving Repr

/-- Annex III, ORO.FTL.210: 60, 110 and 190 duty hours; 100, 900 and 1 000 hours of flight time. -/
def Cumulative.ok (c : Cumulative) : Bool :=
  decide (c.duty7 ≤ 60 * 60) && decide (c.duty14 ≤ 110 * 60) &&
  decide (c.duty28 ≤ 190 * 60) &&
  decide (c.flight28 ≤ 100 * 60) && decide (c.flightYear ≤ 900 * 60) &&
  decide (c.flight12m ≤ 1000 * 60)

/-- Annex III, ORO.FTL.210: less time worked never breaches a limit that more time respected. -/
theorem Cumulative.ok_mono (a b : Cumulative) (h1 : a.duty7 ≤ b.duty7)
    (h2 : a.duty14 ≤ b.duty14) (h3 : a.duty28 ≤ b.duty28) (h4 : a.flight28 ≤ b.flight28)
    (h5 : a.flightYear ≤ b.flightYear)
    (h6 : a.flight12m ≤ b.flight12m) (hb : b.ok = true) : a.ok = true := by
  simp only [Cumulative.ok, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-! ## Annex III, ORO.FTL.235 and 240: rest and nutrition -/

/-- Annex III, ORO.FTL.235(a), (b): the minimum rest before an FDP, at least the preceding duty and
    12 hours at home base, or 10 hours away from it or with suitable accommodation at home base. -/
def minRest (atHomeBase suitableAccommodation : Bool) (precedingDuty : Nat) : Nat :=
  max precedingDuty (if atHomeBase && !suitableAccommodation then 720 else 600)

/-- Annex III, ORO.FTL.235: the minimum rest is never shorter than the preceding duty nor than 10
    hours. -/
theorem minRest_bounds (h s : Bool) (p : Nat) : p ≤ minRest h s p ∧ 600 ≤ minRest h s p := by
  unfold minRest; constructor <;> split <;> omega

/-- Annex III, ORO.FTL.235(a), (b): rest at home base is at least the rest away from home base. -/
theorem minRest_home_ge_away (s : Bool) (p : Nat) : minRest false s p ≤ minRest true s p := by
  unfold minRest; cases s <;> simp <;> omega

/-- Annex III, ORO.FTL.235(d): a recurrent extended recovery rest of at least 36 hours with 2 local
    nights, starting at most 168 hours after the end of the previous one. -/
def recoveryRestOk (length localNights gapSincePrevious : Nat) : Bool :=
  decide (36 * 60 ≤ length) && decide (2 ≤ localNights) &&
    decide (gapSincePrevious ≤ 168 * 60)

/-- Annex III, ORO.FTL.240(a): the meal opportunity matters especially when the FDP exceeds 6 hours,
    or, from 15 October 2028, 5 hours for single-pilot operations. -/
def mealEmphasis (d : Date) (singlePilot : Bool) (fdp : Nat) : Bool :=
  if singlePilot && !decide (d < ftlBApplication) then decide (300 < fdp) else decide (360 < fdp)

/-! ## Regulation 2026/1979: single-pilot operations under Subpart FTL (A) -/

/-- Annex III, ORO.FTL.205(b)(4)(1), Table 5: the eight bands of the start of the FDP. -/
inductive Band5 where
  /-- 0600 to 0659. -/
  | b0600
  /-- 0700 to 0759. -/
  | b0700
  /-- 0800 to 1259. -/
  | b0800
  /-- 1300 to 1429. -/
  | b1300
  /-- 1430 to 1659. -/
  | b1430
  /-- 1700 to 2159. -/
  | b1700
  /-- 2200 to 0359. -/
  | b2200
  /-- 0400 to 0559. -/
  | b0400
  deriving DecidableEq, Repr

/-- Annex III, ORO.FTL.205(b)(4)(1), Table 5: the band of a start time. -/
def band5 (t : Nat) : Band5 :=
  let m := t % 1440
  if m < 240 then .b2200 else if m < 360 then .b0400 else if m < 420 then .b0600
  else if m < 480 then .b0700 else if m < 780 then .b0800 else if m < 870 then .b1300
  else if m < 1020 then .b1430 else if m < 1320 then .b1700 else .b2200

/-- Annex III, ORO.FTL.205(b)(4)(1), Table 5: the row of a band, columns up to 4, 5, ..., 9, 10 or
    more sectors, in minutes, transcribed cell by cell. -/
def Band5.row : Band5 → List Nat
  | .b0600 => [600, 555, 525, 495, 480, 480, 480]
  | .b0700 => [630, 585, 555, 525, 495, 480, 480]
  | .b0800 => [660, 615, 585, 555, 525, 495, 480]
  | .b1300 => [630, 585, 555, 525, 495, 480, 480]
  | .b1430 => [600, 555, 525, 495, 480, 480, 480]
  | .b1700 => [540, 495, 480, 480, 480, 480, 480]
  | .b2200 => [480, 480, 480, 480, 480, 480, 480]
  | .b0400 => [540, 495, 480, 480, 480, 480, 480]

/-- Helper for Annex III, ORO.FTL.205(b)(4)(1): the Table 5 column of a number of sectors. -/
def column5 (sectors : Nat) : Nat := min (sectors - 4) 6

/-- Annex III, ORO.FTL.205(b)(4)(1): each sector at most 4 hours with autopilot, 2 hours without. -/
def singlePilotSectorOk (autopilot : Bool) (flightTime : Nat) : Bool :=
  decide (flightTime ≤ if autopilot then 240 else 120)

/-- Annex III, ORO.FTL.205(b)(4)(2)(A) to (D): the conditions of the 10-hour alternative. -/
structure TenHourConditions where
  /-- (A): entirely between 0700 and 2159. -/
  daytime : Bool
  /-- (B): VFR conditions. -/
  vfr : Bool
  /-- (C): between preselected aerodromes. -/
  preselected : Bool
  /-- (D): each sector one hour or less. -/
  shortSectors : Bool
  deriving Repr

/-- Annex III, ORO.FTL.205(b)(4)(2): all four conditions. -/
def TenHourConditions.ok (c : TenHourConditions) : Bool :=
  c.daytime && c.vfr && c.preselected && c.shortSectors

/-- Annex III, ORO.FTL.205(b)(4), (5) (from 15 October 2028): the maximum basic daily FDP of a
    single-pilot crew; 8 hours in an unknown state of acclimatisation (Assumption 12). -/
def singlePilotMaxFdp (acc : Acclimatisation) (start sectors : Nat) (sectorsOk : Bool)
    (ten : TenHourConditions) : Option Nat :=
  match acc with
  | .unknown => some 480
  | _ =>
    let t5 := if sectorsOk && 0 < sectors then some ((band5 start).row.getD (column5 sectors) 0)
      else none
    let alt := if ten.ok then some 600 else none
    match t5, alt with
    | some a, some b => some (max a b)
    | some a, none => some a
    | none, some b => some b
    | none, none => none

/-- Annex III, ORO.FTL.205(b)(4)(1), Table 5: between 8 and 11 hours, never longer with more
    sectors. -/
theorem table5_shape (b : Band5) :
    (∀ i, i < 7 → 480 ≤ b.row.getD i 0 ∧ b.row.getD i 0 ≤ 660) ∧
    (∀ i, i < 6 → b.row.getD (i + 1) 0 ≤ b.row.getD i 0) := by
  cases b <;> decide

/-- Annex III, ORO.FTL.205(b)(4): a single pilot never gets more than 11 hours, below the 13 hours
    of Table 2. -/
theorem singlePilot_le_11h (acc : Acclimatisation) (t s : Nat) (ok : Bool) (c : TenHourConditions)
    (v : Nat) (h : singlePilotMaxFdp acc t s ok c = some v) : v ≤ 660 := by
  have hr : (band5 t).row.getD (column5 s) 0 ≤ 660 := by
    have hc : column5 s < 7 := by unfold column5; omega
    exact ((table5_shape (band5 t)).1 _ hc).2
  unfold singlePilotMaxFdp at h
  cases acc
  case unknown => simp at h; omega
  all_goals
    revert h
    generalize (band5 t).row.getD (column5 s) 0 = x at hr
    cases ok <;> cases hc : c.ok <;> by_cases hs : 0 < s <;>
      simp [hs, Nat.max_def] <;> (try intro h) <;> (try split at h) <;> omega

/-- Annex III, ORO.FTL.205(fa)(1), (3): single-pilot discretion, at most 1 hour, rest away from home
    base not less than 10 hours. -/
def singlePilotDiscretionMax (maxFdp : Nat) : Nat := maxFdp + 60

/-! ## Regulation 2026/1979: Subpart FTL (B) -/

/-- Annex III, ORO.FTL.206(a): the maximum basic daily FDP in the operator's scheme never exceeds
    13 hours. -/
def ftlBBasicOk (schemeMax : Nat) : Bool := decide (schemeMax ≤ 780)

/-- Annex III, ORO.FTL.206(c)(2), (3): an extension of at most one hour, at most two in any seven
    consecutive days (Assumption 11). -/
def ftlBExtensionOk (extension usedIn7Days : Nat) : Bool :=
  decide (extension ≤ 60) && decide (usedIn7Days < 2)

/-- Annex III, ORO.FTL.206(e): during an AEMS mission the two-pilot maximum may be extended by up to
    2 hours for mission completion. -/
def aemsMissionMax (basic : Nat) : Nat := basic + 120

/-- Annex III, ORO.FTL.211(a)(1) with (b) and (c): the 7-day duty cap, 60 hours, plus 10 hours for
    positioning back to home base or 30 hours in two-pilot AEMS operations (Assumption 13). -/
def ftlBSevenDayCap (positioningException aemsTwoPilot : Bool) : Nat :=
  60 * 60 + if aemsTwoPilot then 30 * 60 else if positioningException then 10 * 60 else 0

/-- Annex III, ORO.FTL.211(a)(4): at most 2 000 duty hours in any calendar year. -/
def ftlBYearOk (dutyYear : Nat) : Bool := decide (dutyYear ≤ 2000 * 60)

/-- Annex III, ORO.FTL.211(a)(1) to (c): the 7-day cap lies between 60 and 90 hours. -/
theorem ftlBSevenDayCap_bounds (p a : Bool) :
    60 * 60 ≤ ftlBSevenDayCap p a ∧ ftlBSevenDayCap p a ≤ 90 * 60 := by
  cases p <;> cases a <;> decide

/-! ## Annex IV and Annex VI: fuel -/

/-- Annex IV, CAT.OP.MPA.181(c)(5), NCC.OP.131: engine types of aeroplanes. -/
inductive Engine where
  /-- Reciprocating engines. -/
  | reciprocating
  /-- Turbine engines. -/
  | turbine
  deriving DecidableEq, Repr

/-- Annex IV, CAT.OP.MPA.181(c)(5): CAT aeroplane final reserve, 45 minutes (reciprocating) or 30
    minutes (turbine) at holding speed at 1 500 ft. -/
def catFinalReserveMin : Engine → Nat
  | .reciprocating => 45
  | .turbine => 30

/-- Annex IV, CAT.OP.MPA.181(c)(4)(ii): with no destination alternate, at least 15 minutes of
    holding at 1 500 ft above the destination. -/
def catNoAlternateHoldMin : Nat := 15

/-- Annex IV, CAT.OP.MPA.191(c)(5): helicopter navigation conditions. -/
inductive HeliNav where
  /-- (i): VFR by day with reference to visual landmarks. -/
  | vfrDayVisual
  /-- (ii): VFR by other means or at night. -/
  | vfrOther
  /-- (iii): IFR. -/
  | ifr
  deriving DecidableEq, Repr

/-- Annex IV, CAT.OP.MPA.191(c)(5): CAT helicopter final reserve, 20 or 30 minutes. -/
def catHeliFinalReserveMin : HeliNav → Nat
  | .vfrDayVisual => 20
  | .vfrOther => 30
  | .ifr => 30

/-- Annex IV, CAT.OP.MPA.191(e): the alternative policy is open to helicopters of MCTOM 3 175 kg or
    less by day over routes navigated by visual landmarks, or to local helicopter operations. -/
def heliAlternativeEligible (mctomKg : Nat) (dayVisual lho : Bool) : Bool :=
  (decide (mctomKg ≤ 3175) && dayVisual) || lho

/-- Annex IV, CAT.OP.MPA.191(e): final reserve under the alternative policy, 30 minutes, or 20
    within an area providing continuous and suitable operating sites. -/
def heliAlternativeReserveMin (continuousSites : Bool) : Nat := if continuousSites then 20 else 30

/-- Annex VI, NCC.OP.131: non-commercial complex aeroplane final reserve, 45 minutes for
    reciprocating engines by IFR or VFR at night, 30 minutes by VFR by day or for turbine engines.
    -/
def nccAeroplaneFinalReserveMin (e : Engine) (vfrDay : Bool) : Nat :=
  match e with
  | .reciprocating => if vfrDay then 30 else 45
  | .turbine => 30

/-- Annex VI, NCC.OP.131(d)(3): non-commercial complex helicopter final reserve, 20 minutes VFR, 30
    IFR. -/
def nccHeliFinalReserveMin (ifr : Bool) : Nat := if ifr then 30 else 20

/-- Annex IV, CAT.OP.MPA.181(c)(5): reciprocating aeroplanes keep more reserve than turbine
    aeroplanes. -/
theorem reserve_recip_ge_turbine :
    catFinalReserveMin .turbine ≤ catFinalReserveMin .reciprocating := by decide

/-- Annex VI, NCC.OP.131 and CAT.OP.MPA.181 (counterexample to "CAT and NCC reserves match"): by VFR
    by day, a non-commercial reciprocating aeroplane needs 30 minutes, a CAT one 45. -/
theorem ncc_vfr_day_lower :
    nccAeroplaneFinalReserveMin .reciprocating true < catFinalReserveMin .reciprocating := by decide

/-- Annex IV, CAT.OP.MPA.181(c): the components of the usable fuel for a flight, in kg. -/
structure FuelPlan where
  /-- (c)(1): taxi fuel. -/
  taxi : Nat
  /-- (c)(2): trip fuel. -/
  trip : Nat
  /-- (c)(3): contingency fuel. -/
  contingency : Nat
  /-- (c)(4): destination alternate fuel. -/
  alternate : Nat
  /-- (c)(5): final reserve fuel. -/
  finalReserve : Nat
  /-- (c)(6): additional fuel. -/
  additional : Nat := 0
  /-- (c)(7): extra fuel. -/
  extra : Nat := 0
  /-- (c)(8): discretionary fuel. -/
  discretionary : Nat := 0
  deriving Repr

/-- Annex IV, CAT.OP.MPA.181(c): the usable fuel required, the sum of the components. -/
def FuelPlan.required (p : FuelPlan) : Nat :=
  p.taxi + p.trip + p.contingency + p.alternate + p.finalReserve + p.additional + p.extra +
    p.discretionary

/-- Annex IV, CAT.OP.MPA.181(c)(5) and Assumption 14: a fuel quantity covers `minutes` of flight at
    a consumption of `kgPerHour`. -/
def coversMinutes (kgPerHour minutes fuel : Nat) : Bool :=
  decide (kgPerHour * minutes ≤ fuel * 60)

/-- Annex IV, CAT.OP.MPA.181(c)(4), (5): a plan is valid if the final reserve covers the minimum
    and, with no destination alternate, the alternate component covers 15 minutes of holding. -/
def FuelPlan.ok (p : FuelPlan) (e : Engine) (holdKgPerHour : Nat) (withAlternate : Bool) : Bool :=
  coversMinutes holdKgPerHour (catFinalReserveMin e) p.finalReserve &&
    (withAlternate || coversMinutes holdKgPerHour catNoAlternateHoldMin p.alternate)

/-- Annex IV, CAT.OP.MPA.185(c), 195(c): MINIMUM FUEL when committed to land and any change may
    result in landing with less than the planned final reserve. -/
def minimumFuel (committed changeMayBreachReserve : Bool) : Bool :=
  committed && changeMayBreachReserve

/-- Annex IV, CAT.OP.MPA.185(d), 195(d): MAYDAY FUEL when the usable fuel expected on landing at the
    nearest aerodrome where a safe landing can be made is less than the planned final reserve. -/
def fuelEmergency (expectedOnLanding plannedFinalReserve : Nat) : Bool :=
  decide (expectedOnLanding < plannedFinalReserve)

/-- Annex IV, CAT.OP.MPA.185(d): less fuel on landing never ends an emergency. -/
theorem fuelEmergency_antitone (a b r : Nat) (h : a ≤ b) (hb : fuelEmergency b r = true) :
    fuelEmergency a r = true := by
  simp only [fuelEmergency, decide_eq_true_eq] at *; omega

/-- Annex IV, CAT.OP.MPA.181(c): more fuel in a component never makes the required total smaller. -/
theorem required_ge_reserve (p : FuelPlan) : p.finalReserve ≤ p.required := by
  unfold FuelPlan.required; omega

end EuLaw.Transport.AirOperations
