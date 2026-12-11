import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EU) 2019/2144: general safety of motor vehicles

Source: Regulation (EU) 2019/2144 of the European Parliament and of the Council of 27 November
2019 on type-approval requirements for motor vehicles and their trailers, and systems,
components and separate technical units intended for such vehicles, as regards their general
safety and the protection of vehicle occupants and vulnerable road users, amending Regulation
(EU) 2018/858 and repealing Regulations (EC) No 78/2009, (EC) No 79/2009 and (EC) No 661/2009
and Commission Regulations (EC) No 631/2009 and following, OJ L 325, 16.12.2019, p. 1,
ELI <http://data.europa.eu/eli/reg/2019/2144/oj>, CELEX 32019R2144.

Version used: the consolidated text 02019R2144-20260802, retrieved from CELLAR, which includes
Delegated Regulations (EU) 2021/1243 (M1, alcohol interlock installation facilitation),
2021/1341 (M2, driver drowsiness and attention warning), 2021/1958 (M3, intelligent speed
assistance), 2022/545 (M4, event data recorder), 2022/1398 (M5, Annexes I and II), 2023/2590
(M6, advanced driver distraction warning), Regulation (EU) 2024/1689 (M7, Art. 11(3)),
Delegated Regulations 2024/2220 (M8, heavy-duty event data recorder) and 2025/1122 (M9,
Annex II), and corrigendum C1. CELLAR records no amending act after Delegated Regulation
2025/1122, so the consolidated text is complete. Pending proposals were not checked against
their text; none is modelled.

The Annex II table was transcribed cell by cell from the XHTML of the consolidated text (the
plain text loses the column positions). Each row lists twelve cells in the order M1, M2, M3, N1,
N2, N3, O1, O2, O3, O4, separate technical unit (STU), component. The sequence of non-empty
cells of each row was checked against the plain text.

Vehicle categories are those of Art. 4 of Regulation (EU) 2018/858 (Art. 2), reused from
`InternalMarket.VehicleTypeApproval`.

## Checked figures and rules

* Art. 1: the three subject matters (general safety and occupant and vulnerable road user
  protection, tyre pressure monitoring, newly-manufactured tyres).
* Art. 2: categories M, N and O of Art. 4 of Regulation 2018/858.
* Art. 3: vulnerable road users (point 1), the systems of points 3 to 13, frontal protection
  system with the 0,5 kg exception for light protectors (point 14), hydrogen-powered vehicle
  (point 16), automated and fully automated vehicle (points 21 and 22), maximum mass (point 25).
* Art. 4(5): requirements of Annex II from the dates in that Annex, grouped in points (a) to (f),
  which are the sections A to F of Annex II. Art. 4(7): implementing acts published at least
  15 months before the Annex II dates.
* Art. 5(1), (2): tyre pressure monitoring (rows C13 and C14); Art. 5(3): tyres (row C10).
* Art. 6(1): seven advanced vehicle systems for all motor vehicles, points (a) to (g);
  Art. 6(2): five minimum requirements of intelligent speed assistance; Art. 6(3): data limits
  of drowsiness and distraction warnings; Art. 6(4): event data recorder data, no deactivation,
  closed loop, anonymised, identification of type, access only for accident research;
  Art. 6(5): no last four digits of the VIN; Art. 6(6)(b): separate technical units for points
  (a), (f) and (g) only.
* Art. 7: M1 and N1, advanced emergency braking in two phases (rows C9 then B4), emergency
  lane-keeping (row C3), Art. 7(4) four conditions, enlarged head impact zone (row B2).
* Art. 8: frontal protection systems (row B3), list of vehicle types and assembly instructions.
* Art. 9: M2, M3, N2, N3, lane departure warning and advanced emergency braking (rows C2, C8),
  pedestrian and cyclist detection to the front and nearside (rows B5, B6), Art. 9(4), direct
  vision (row B9), accessibility of M2 and M3 with more than 22 passengers and standing areas;
  Art. 9(7): implementing acts on direct vision at least 36 months before the dates.
* Art. 10: hydrogen-powered vehicles (rows A17 and A18).
* Art. 11(1): points (a) to (f); driver availability monitoring does not apply to fully
  automated vehicles.
* Art. 12: delegation for five years from 5 January 2020, report nine months and opposition
  three months before the end, objection within two months, extendable by two.
* Art. 13: examination procedure; no opinion, no adoption.
* Art. 14: evaluation report by 7 July 2027 and every five years; WP.29 report by 31 January of
  each year for the previous year.
* Art. 15: approvals under Regulations 78/2009, 79/2009 and 661/2009 granted by 5 July 2022 stay
  valid unless the requirements were modified or added; extensions continue; Annex IV: UN
  Regulation No 117 non-compliant tyres (both lines) until 30 April 2023.
* Art. 16(a) to (c): refusal of type-approval of new types, invalid certificates of conformity
  and registration ban, ban on placing components and separate technical units on the market.
* Art. 18: nineteen repealed Regulations, with effect from 6 July 2022.
* Art. 19: entry into force on 5 January 2020 (twentieth day after publication on 16 December
  2019), application from 6 July 2022, listed provisions from 5 January 2020.
* Annex II notes: A, 6 July 2022 (one date only); B, 6 July 2022 and 7 July 2024; C, 7 July 2024
  and 7 July 2026; D, 7 January 2026 and 7 January 2029. Footnotes 1, 4, 5, 6, 12, 18, 19 and 21
  are modelled; footnotes 11 and 13 to 16 (equivalent approvals) are recorded; footnotes 2 and 3
  (defrost and wash devices) are kept in the cells and do not change the dates.

## Assumptions

* Note A gives only the registration and placing-on-the-market date. New types are refused from
  the same date, 6 July 2022, the date of application under Art. 19.
* X and IF cells carry no date. In an X row the date sits in the STU or component column. IF
  cells (footnote 21) require compliance if the system is fitted, with no date stated.
* Row A20: the first sentence of the additional provision sets the scope (M1 up to 3 500 kg, N1
  up to 2 500 kg); the second moves those above 2 500 kg (M1 from 2 500 to 3 500 kg) to note B.
  N1 vehicles above 2 500 kg are outside the row.
* Footnote 5 requires E4 for automated and fully automated vehicles, but Art. 11(1), second
  subparagraph, excludes driver availability monitoring for fully automated vehicles. The
  article prevails.
* Footnote 6 (row C3): with hydraulic power-assisted steering the dates of note C apply. The
  lane departure warning system required "instead" is modelled as a flag without its own dates.
* Footnote 4 (rows C2, C8): the articulated M3 buses of Class A, I and II are already covered by
  the M3 Class A, I and II indent; both indents are kept.
* The article-to-row mapping is the model's reading: Art. 6(1)(a) to (g) to rows D8, E1, E2,
  E3, D16, B7 and E5; Art. 7 to C9, B4, C3, B2; Art. 9 to C2, C8, B5, B6, B9; Art. 10 to A17,
  A18; Art. 11(1)(a), (b), (c), (e), (f) to E6, E7, E4, E8, E9 (point (d) has no own row).
* "Until" a date in footnotes 12, 18 and 19 and in Annex IV includes that date.
* The publication rule of Arts. 4(7), 5(4), 6(6), 7(6), 8(3), 9(7) and 10(3) is checked against a
  given Annex II date with calendar months; the consequences of a late act are not modelled.
* Technical requirements of the UN Regulations and of the delegated and implementing acts are
  Boolean inputs.

## Case law

CELLAR links one judgment to the act, C-296/22 (5 October 2023); its operative part rules only
on Art. 61 of Regulation 2018/858 and nothing is derived from it here.

## Not modelled

Annex I (the list of UN Regulations), Annex III (amendments to Regulation 2018/858, Art. 17),
the technical content of the UN Regulations and of the delegated and implementing acts.
-/

namespace EuLaw.Transport.VehicleGeneralSafety

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category)

/-! ## Arts. 1 and 2: subject matter and scope -/

/-- Art. 1: the three subject matters of the Regulation. -/
inductive SubjectMatter where
  /-- Art. 1(a): general characteristics and safety, protection of occupants and vulnerable
      road users. -/
  | generalSafety
  /-- Art. 1(b): tyre pressure monitoring systems (safety, fuel efficiency, CO2). -/
  | tyrePressureMonitoring
  /-- Art. 1(c): newly-manufactured tyres (safety and environmental performance). -/
  | newTyres
  deriving DecidableEq, Repr

/-- Art. 2: the Regulation applies to vehicles of categories M, N and O as defined in Art. 4 of
    Regulation 2018/858, that is to every vehicle that has a category there. -/
def inScope (v : EuLaw.InternalMarket.VehicleTypeApproval.Vehicle) : Bool :=
  (EuLaw.InternalMarket.VehicleTypeApproval.categorise v).isSome

/-- Art. 2, Art. 6(1): motor vehicles are categories M and N; O are trailers. -/
def motor : Category → Bool
  | .M1 | .M2 | .M3 | .N1 | .N2 | .N3 => true
  | _ => false

/-- Art. 9(1): the heavy categories M2, M3, N2 and N3. -/
def heavy : Category → Bool
  | .M2 | .M3 | .N2 | .N3 => true
  | _ => false

/-- Art. 7(1): the light categories M1 and N1. -/
def light : Category → Bool
  | .M1 | .N1 => true
  | _ => false

/-- Arts. 7(1) and 9(1): every motor category is either light or heavy, never both. -/
theorem motor_light_xor_heavy (c : Category) :
    motor c = (light c || heavy c) ∧ (light c && heavy c) = false := by
  cases c <;> decide

/-! ## Art. 3: definitions -/

/-- Art. 3(1): road users. -/
inductive RoadUser where
  /-- Art. 3(1): a cyclist. -/
  | cyclist
  /-- Art. 3(1): a pedestrian. -/
  | pedestrian
  /-- Art. 3(1): other non-motorised road users. -/
  | otherNonMotorised
  /-- Art. 3(1): a user of a powered two-wheeler. -/
  | poweredTwoWheeler
  /-- An occupant of a car, bus or truck. -/
  | motorVehicleOccupant
  deriving DecidableEq, Repr

/-- Art. 3(1): vulnerable road users are non-motorised road users and users of powered
    two-wheelers. -/
def RoadUser.vulnerable : RoadUser → Bool
  | .motorVehicleOccupant => false
  | _ => true

/-- Art. 3(14): a frontal protection system is a structure in addition to the original bumper,
    except structures of less than 0,5 kg (500 g) intended to protect only the lights. -/
def isFrontalProtectionSystem (additionalToBumper : Bool) (massGrams : Nat)
    (protectsOnlyLights : Bool) : Bool :=
  additionalToBumper && !(decide (massGrams < 500) && protectsOnlyLights)

/-- Art. 3(21), (22): level of automation. -/
inductive Automation where
  /-- A vehicle that is neither automated nor fully automated. -/
  | conventional
  /-- Art. 3(21): moves autonomously for certain periods, driver intervention still expected. -/
  | automated
  /-- Art. 3(22): moves autonomously without any driver supervision. -/
  | fullyAutomated
  deriving DecidableEq, Repr

/-! ## Annex II: the notes A to D -/

/-- Annex II, notes to the table: the date codes A to D. -/
inductive Code where
  /-- Annex II, note A. -/
  | A
  /-- Annex II, note B. -/
  | B
  /-- Annex II, note C. -/
  | C
  /-- Annex II, note D. -/
  | D
  deriving DecidableEq, Repr

/-- Art. 19, second paragraph: the Regulation applies from 6 July 2022. -/
def applicationDate : Date := ⟨2022, 7, 6⟩

/-- Annex II, notes: the date for refusal to grant EU type-approval, as stated. Note A states
    none. -/
def Code.typeApprovalDateStated : Code → Option Date
  | .A => none
  | .B => some ⟨2022, 7, 6⟩
  | .C => some ⟨2024, 7, 7⟩
  | .D => some ⟨2026, 1, 7⟩

/-- Annex II, notes, with Art. 16(a) and Art. 19: the date from which new types are refused.
    For note A, the date of application (assumption). -/
def Code.newTypesDate (k : Code) : Date := k.typeApprovalDateStated.getD applicationDate

/-- Annex II, notes: the date for the prohibition of the registration of vehicles and of the
    placing on the market and entry into service of components and separate technical units. -/
def Code.registrationDate : Code → Date
  | .A => ⟨2022, 7, 6⟩
  | .B => ⟨2024, 7, 7⟩
  | .C => ⟨2026, 7, 7⟩
  | .D => ⟨2029, 1, 7⟩

/-- Annex II, notes: the order of the codes A < B < C < D. -/
def Code.rank : Code → Nat
  | .A => 0
  | .B => 1
  | .C => 2
  | .D => 3

/-- Annex II, notes: for every code, new types are refused no later than registrations. -/
theorem Code.newTypes_le_registration (k : Code) :
    k.newTypesDate.toDays ≤ k.registrationDate.toDays := by
  cases k <;> decide

/-- Annex II, notes: only note A has the same date for new types and for all new vehicles. -/
theorem Code.same_dates_iff (k : Code) :
    (k.newTypesDate = k.registrationDate) ↔ k = .A := by
  cases k <;> decide

/-- Annex II, notes: a later code never has earlier dates. -/
theorem Code.dates_mono (k₁ k₂ : Code) (h : k₁.rank ≤ k₂.rank) :
    k₁.newTypesDate.toDays ≤ k₂.newTypesDate.toDays ∧
      k₁.registrationDate.toDays ≤ k₂.registrationDate.toDays := by
  revert h; cases k₁ <;> cases k₂ <;> decide

/-- Annex II, notes (counterexample): the phases overlap. New types under note D are refused
    from 7 January 2026, before all new vehicles must comply under note C (7 July 2026). -/
theorem Code.phases_overlap :
    Code.D.newTypesDate.toDays < Code.C.registrationDate.toDays := by decide

/-! ## Annex II: the table -/

/-- Annex II: a cell of the table. -/
inductive Cell where
  /-- An empty cell: the requirement does not concern that column. -/
  | blank
  /-- Annex II, note X: the component or separate technical unit applies to the vehicle
      category, with no date of its own. -/
  | x
  /-- Annex II, footnote 21: "IF", compliance is required if fitted. -/
  | ifFitted
  /-- Annex II: a date code, with the number of an explanatory footnote if any. -/
  | dated (k : Code) (note : Option Nat)
  deriving DecidableEq, Repr

/-- Annex II: the code of a dated cell. -/
def Cell.code? : Cell → Option Code
  | .dated k _ => some k
  | _ => none

/-- Annex II: the footnote of a dated cell. -/
def Cell.note? : Cell → Option Nat
  | .dated _ n => n
  | _ => none

/-- Annex II: whether the cell carries a date code. -/
def Cell.isDated (c : Cell) : Bool := c.code?.isSome

/-- Annex II: the sections of the table, which are the groups of Art. 4(5)(a) to (f). -/
inductive Section where
  /-- Art. 4(5)(a): restraint systems, crash testing, fuel system integrity, high voltage. -/
  | A
  /-- Art. 4(5)(b): vulnerable road users, vision and visibility. -/
  | B
  /-- Art. 4(5)(c): vehicle chassis, braking, tyres and steering. -/
  | C
  /-- Art. 4(5)(d): on-board instruments, electrical system, lighting, unauthorised use and
      cyberattacks. -/
  | D
  /-- Art. 4(5)(e): driver and system behaviour. -/
  | E
  /-- Art. 4(5)(f): general vehicle construction and features. -/
  | F
  deriving DecidableEq, Repr

/-- Annex II: the rows of the table. Row E5 has two sub-rows. -/
inductive Item where
  /-- Annex II, row A1: Interior fittings. -/
  | A1
  /-- Annex II, row A2: Seats and head restraints. -/
  | A2
  /-- Annex II, row A3: Bus seats. -/
  | A3
  /-- Annex II, row A4: Safety-belt anchorages. -/
  | A4
  /-- Annex II, row A5: Safety-belts and restraint systems. -/
  | A5
  /-- Annex II, row A6: Safety-belt reminders. -/
  | A6
  /-- Annex II, row A7: Partitioning systems. -/
  | A7
  /-- Annex II, row A8: Child restraint anchorages. -/
  | A8
  /-- Annex II, row A9: Child restraint systems. -/
  | A9
  /-- Annex II, row A10: Enhanced child restraint systems. -/
  | A10
  /-- Annex II, row A11: Front underrun protection. -/
  | A11
  /-- Annex II, row A12: Rear underrun protection. -/
  | A12
  /-- Annex II, row A13: Lateral protection. -/
  | A13
  /-- Annex II, row A14: Fuel tank safety. -/
  | A14
  /-- Annex II, row A15: Liquified petroleum gas safety. -/
  | A15
  /-- Annex II, row A16: Compressed and liquified natural gas safety. -/
  | A16
  /-- Annex II, row A17: Hydrogen safety. -/
  | A17
  /-- Annex II, row A18: Hydrogen system material qualification. -/
  | A18
  /-- Annex II, row A19: In-use electric safety. -/
  | A19
  /-- Annex II, row A20: Frontal off-set impact. Additional provision: "Applies to vehicle
      categories M1 with a maximum mass ≤ 3 500 kg and N1 with a maximum mass ≤ 2 500 kg. For
      vehicles with a maximum mass > 2 500 kg, dates in note B apply." -/
  | A20
  /-- Annex II, row A21: Frontal full-width impact. Additional provision: "Use of the
      anthropomorphic test device ‘Hybrid III’ crash dummy is permitted until the test device for
      human occupant restraint ‘THOR’ is available in the UN Regulation." -/
  | A21
  /-- Annex II, row A22: Protective steering. -/
  | A22
  /-- Annex II, row A23: Replacement airbag. -/
  | A23
  /-- Annex II, row A24: Cab impact. -/
  | A24
  /-- Annex II, row A25: Side impact. Additional provision: "Applies to all vehicles of categories
      M1 and N1 including those with R point of the lowest seat > 700 mm from ground level. For
      vehicles having R point of the lowest seat > 700 mm from ground level, dates in Note B apply."
      -/
  | A25
  /-- Annex II, row A26: Pole side impact. -/
  | A26
  /-- Annex II, row A27: Rear impact. -/
  | A27
  /-- Annex II, row B1: Pedestrian leg and head protection. -/
  | B1
  /-- Annex II, row B2: Enlarged head impact zone. Additional provision: "Headform contact with
      A-pillars, windscreen header and cowl is excluded, but shall be monitored." -/
  | B2
  /-- Annex II, row B3: Frontal protection system. -/
  | B3
  /-- Annex II, row B4: Advanced emergency braking for pedestrian and cyclist. -/
  | B4
  /-- Annex II, row B5: Pedestrian and cyclist collision warning. -/
  | B5
  /-- Annex II, row B6: Blind spot information system. -/
  | B6
  /-- Annex II, row B7: Reversing detection. -/
  | B7
  /-- Annex II, row B8: Forward vision. Additional provision: "Applies to vehicle categories M1 and
      N1" -/
  | B8
  /-- Annex II, row B9: Heavy-duty vehicles direct vision. -/
  | B9
  /-- Annex II, row B10: Safety glazing. -/
  | B10
  /-- Annex II, row B11: Defrost/demist. -/
  | B11
  /-- Annex II, row B12: Wash/wipe. -/
  | B12
  /-- Annex II, row B13: Indirect vision devices. -/
  | B13
  /-- Annex II, row C1: Steering equipment. -/
  | C1
  /-- Annex II, row C2: Lane departure warning system. -/
  | C2
  /-- Annex II, row C3: Emergency lane keeping system. -/
  | C3
  /-- Annex II, row C4: Braking. -/
  | C4
  /-- Annex II, row C5: Replacement braking parts. -/
  | C5
  /-- Annex II, row C6: Brake assist. -/
  | C6
  /-- Annex II, row C7: Stability control. -/
  | C7
  /-- Annex II, row C8: Advanced emergency braking on heavy-duty vehicles. -/
  | C8
  /-- Annex II, row C9: Advanced emergency braking on light-duty vehicles. -/
  | C9
  /-- Annex II, row C10: Tyre safety and environmental performance. Additional provision: "A test
      procedure for worn tyres shall also be ensured; the dates in note C apply (19)." -/
  | C10
  /-- Annex II, row C11: Spare wheels and run‐flat systems. -/
  | C11
  /-- Annex II, row C12: Retreaded tyres. -/
  | C12
  /-- Annex II, row C13: Tyre pressure monitoring for light-duty vehicles. Additional provision:
      "Applies to vehicle categories M1 with a maximum mass ≤ 3 500 kg and N1." -/
  | C13
  /-- Annex II, row C14: Tyre pressure monitoring for heavy-duty vehicles. -/
  | C14
  /-- Annex II, row C15: Tyre installation. Additional provision: "Applies to all vehicle
      categories." -/
  | C15
  /-- Annex II, row C16: Replacement wheels. -/
  | C16
  /-- Annex II, row D1: Audible warning. -/
  | D1
  /-- Annex II, row D2: Radio interference (electromagnetic compatibility). -/
  | D2
  /-- Annex II, row D3: Protection against unauthorised use, immobiliser and alarm systems. -/
  | D3
  /-- Annex II, row D4: Protection of vehicle against cyberattacks. -/
  | D4
  /-- Annex II, row D5: Speedometer. -/
  | D5
  /-- Annex II, row D6: Odometer. -/
  | D6
  /-- Annex II, row D7: Speed limitation devices. -/
  | D7
  /-- Annex II, row D8: Intelligent speed assistance. -/
  | D8
  /-- Annex II, row D9: Identification of controls, tell-tales and indicators. -/
  | D9
  /-- Annex II, row D10: Heating systems. -/
  | D10
  /-- Annex II, row D11: Light signalling devices. -/
  | D11
  /-- Annex II, row D12: Road illumination devices. -/
  | D12
  /-- Annex II, row D13: Retro-reflective devices. -/
  | D13
  /-- Annex II, row D14: Light sources. -/
  | D14
  /-- Annex II, row D15: Installation of light signalling, road illumination and retro‐reflective
      devices. -/
  | D15
  /-- Annex II, row D16: Emergency Stop Signal. -/
  | D16
  /-- Annex II, row D17: Headlamp cleaners. -/
  | D17
  /-- Annex II, row D18: Gear shift indicator. -/
  | D18
  /-- Annex II, row E1: Alcohol interlock installation facilitation. -/
  | E1
  /-- Annex II, row E2: Driver drowsiness and attention warning. -/
  | E2
  /-- Annex II, row E3: Advanced driver distraction warning. Additional provision: "Distraction
      avoidance by technical means may also be taken into consideration" -/
  | E3
  /-- Annex II, row E4: Driver availability monitoring system. -/
  | E4
  /-- Annex II, row E5: Event Data Recorder. First sub-row (Delegated Regulation 2022/545, UN
      Regulation No 160). -/
  | E5a
  /-- Annex II, row E5: Event Data Recorder. Second sub-row (Delegated Regulation 2024/2220, UN
      Regulation No 169). -/
  | E5b
  /-- Annex II, row E6: Systems to replace driver’s control. -/
  | E6
  /-- Annex II, row E7: Systems to provide the vehicle with information on state of vehicle and
      surrounding area. -/
  | E7
  /-- Annex II, row E8: Platooning. -/
  | E8
  /-- Annex II, row E9: Systems to provide safety information to other road users. -/
  | E9
  /-- Annex II, row E10: Systems to assist the driver in performing vehicle dynamic control. -/
  | E10
  /-- Annex II, row E11: Automated valet parking. -/
  | E11
  /-- Annex II, row F1: Registration plate space. -/
  | F1
  /-- Annex II, row F2: Reversing motion. -/
  | F2
  /-- Annex II, row F3: Door latches and hinges. -/
  | F3
  /-- Annex II, row F4: Door entry steps, handholds and running boards. -/
  | F4
  /-- Annex II, row F5: External projections. -/
  | F5
  /-- Annex II, row F6: External projections of commercial vehicle cabs. -/
  | F6
  /-- Annex II, row F7: Statutory plate and vehicle identification number. -/
  | F7
  /-- Annex II, row F8: Towing devices. -/
  | F8
  /-- Annex II, row F9: Wheel guards. -/
  | F9
  /-- Annex II, row F10: Spray suppression systems. -/
  | F10
  /-- Annex II, row F11: Masses and dimensions. -/
  | F11
  /-- Annex II, row F12: Mechanical couplings. -/
  | F12
  /-- Annex II, row F13: Vehicles intended for the transportation of dangerous goods. -/
  | F13
  /-- Annex II, row F14: General bus construction. -/
  | F14
  /-- Annex II, row F15: Bus strength of superstructure. -/
  | F15
  /-- Annex II, row F16: Flammability in buses. -/
  | F16
  deriving DecidableEq, Repr

/-- Annex II: the rows of each section, in the order of the table. -/
def Section.items : Section → List Item
  | .A => [.A1, .A2, .A3, .A4, .A5, .A6, .A7, .A8, .A9, .A10, .A11, .A12, .A13, .A14,
    .A15, .A16, .A17, .A18, .A19, .A20, .A21, .A22, .A23, .A24, .A25, .A26, .A27]
  | .B => [.B1, .B2, .B3, .B4, .B5, .B6, .B7, .B8, .B9, .B10, .B11, .B12, .B13]
  | .C => [.C1, .C2, .C3, .C4, .C5, .C6, .C7, .C8, .C9, .C10, .C11, .C12, .C13, .C14, .C15, .C16]
  | .D => [.D1, .D2, .D3, .D4, .D5, .D6, .D7, .D8, .D9, .D10, .D11, .D12, .D13, .D14, .D15, .D16, .D17, .D18]
  | .E => [.E1, .E2, .E3, .E4, .E5a, .E5b, .E6, .E7, .E8, .E9, .E10, .E11]
  | .F => [.F1, .F2, .F3, .F4, .F5, .F6, .F7, .F8, .F9, .F10, .F11, .F12, .F13, .F14, .F15, .F16]

/-- Annex II: all 102 rows, section by section. -/
def Item.all : List Item :=
  Section.items .A ++ Section.items .B ++ Section.items .C ++ Section.items .D ++
    Section.items .E ++ Section.items .F

/-- Annex II, column "Regulatory acts", with the footnote numbers as in the table. Rows E8 and
    E9 have none. -/
def Item.regulatoryActs : Item → String
  | .A1 => "UN Regulation No 21"
  | .A2 => "UN Regulation No 17"
  | .A3 => "UN Regulation No 80"
  | .A4 => "UN Regulation No 14"
  | .A5 => "UN Regulation No 16"
  | .A6 => "UN Regulation No 16"
  | .A7 => "UN Regulation No 126"
  | .A8 => "UN Regulation No 145 (11)"
  | .A9 => "UN Regulation No 44"
  | .A10 => "UN Regulation No 129"
  | .A11 => "UN Regulation No 93"
  | .A12 => "UN Regulation No 58"
  | .A13 => "UN Regulation No 73"
  | .A14 => "UN Regulation No 34"
  | .A15 => "UN Regulation No 67"
  | .A16 => "UN Regulation No 110"
  | .A17 => "UN Regulation No 134"
  | .A18 => "Regulation (EU) 2021/535, Annex XIV"
  | .A19 => "UN Regulation No 100"
  | .A20 => "UN Regulation No 94"
  | .A21 => "UN Regulation No 137"
  | .A22 => "UN Regulation No 12"
  | .A23 => "UN Regulation No 114"
  | .A24 => "UN Regulation No 29"
  | .A25 => "UN Regulation No 95"
  | .A26 => "UN Regulation No 135"
  | .A27 => "UN Regulation No 153 (13)"
  | .B1 => "UN Regulation No 127"
  | .B2 => "UN Regulation No 127"
  | .B3 => "Regulation (EU) 2021/535, Annex XII"
  | .B4 => "UN Regulation No 152"
  | .B5 => "UN Regulation No 159"
  | .B6 => "UN Regulation No 151"
  | .B7 => "UN Regulation No 158"
  | .B8 => "UN Regulation No 125"
  | .B9 => "UN Regulation No 167"
  | .B10 => "UN Regulation No 43"
  | .B11 => "Regulation (EU) 2021/535, Annex VI"
  | .B12 => "Regulation (EU) 2021/535, Annex IV"
  | .B13 => "UN Regulation No 46"
  | .C1 => "UN Regulation No 79"
  | .C2 => "UN Regulation No 130"
  | .C3 => "Regulation (EU) 2021/646"
  | .C4 => "UN Regulation No 13 UN Regulation No 13-H"
  | .C5 => "UN Regulation No 90"
  | .C6 => "UN Regulation No 139 (14)"
  | .C7 => "UN Regulation No 13 UN Regulation No 140 (15)"
  | .C8 => "UN Regulation No 131"
  | .C9 => "UN Regulation No 152"
  | .C10 => "UN Regulation No 30 UN Regulation No 54 UN Regulation No 117"
  | .C11 => "UN Regulation No 64"
  | .C12 => "UN Regulation No 108 UN Regulation No 109"
  | .C13 => "UN Regulation No 141 (16)"
  | .C14 => "UN Regulation No 141"
  | .C15 => "UN Regulation No 142"
  | .C16 => "UN Regulation No 124"
  | .D1 => "UN Regulation No 28"
  | .D2 => "UN Regulation No 10"
  | .D3 => "UN Regulation No 18 UN Regulation No 97 UN Regulation No 116 UN Regulation No 161 UN Regulation No 162 UN Regulation No 163"
  | .D4 => "UN Regulation No 155"
  | .D5 => "UN Regulation No 39"
  | .D6 => "UN Regulation No 39"
  | .D7 => "UN Regulation No 89"
  | .D8 => "Commission Delegated Regulation (EU) 2021/1958 (9)"
  | .D9 => "UN Regulation No 121"
  | .D10 => "UN Regulation No 122"
  | .D11 => "UN Regulation No 4 UN Regulation No 6 UN Regulation No 7 UN Regulation No 19 UN Regulation No 23 UN Regulation No 38 UN Regulation No 77 UN Regulation No 87 UN Regulation No 91 UN Regulation No 148"
  | .D12 => "UN Regulation No 31 UN Regulation No 98 UN Regulation No 112 UN Regulation No 119 UN Regulation No 123 UN Regulation No 149"
  | .D13 => "UN Regulation No 3 UN Regulation No 104 UN Regulation No 150"
  | .D14 => "UN Regulation No 37 UN Regulation No 99 UN Regulation No 128"
  | .D15 => "UN Regulation No 48"
  | .D16 => "UN Regulation No 48"
  | .D17 => "UN Regulation No 45"
  | .D18 => "Regulation (EU) 2021/535, Annex IX"
  | .E1 => "Commission Delegated Regulation (EU) 2021/1243 (7)"
  | .E2 => "Commission Delegated Regulation (EU) 2021/1341 (8)"
  | .E3 => "Commission Delegated Regulation (EU) 2023/2590 (17)"
  | .E4 => "UN Regulation No 157"
  | .E5a => "Commission Delegated Regulation (EU) 2022/545 (10) UN Regulation No 160"
  | .E5b => "Commission Delegated Regulation (EU) 2024/2220 (22) UN Regulation No 169"
  | .E6 => "UN Regulation No 157 Commission Implementing Regulation (EU) 2022/1426 (20) (for fully automated vehicles)"
  | .E7 => "UN Regulation No 157 Implementing Regulation (EU) 2022/1426 (for fully automated vehicles)"
  | .E8 => ""
  | .E9 => ""
  | .E10 => "UN Regulation No 171"
  | .E11 => "Implementing Regulation (EU) 2022/1426, Annex V"
  | .F1 => "Regulation (EU) 2021/535, Annex III"
  | .F2 => "Regulation (EU) 2021/535, Annex XI"
  | .F3 => "UN Regulation No 11"
  | .F4 => "Regulation (EU) 2021/535, Annex X"
  | .F5 => "UN Regulation No 26"
  | .F6 => "UN Regulation No 61"
  | .F7 => "Regulation (EU) 2021/535, Annex II"
  | .F8 => "Regulation (EU) 2021/535, Annex VII"
  | .F9 => "Regulation (EU) 2021/535, Annex V"
  | .F10 => "Regulation (EU) 2021/535, Annex VIII"
  | .F11 => "Regulation (EU) 2021/535, Annex XIII"
  | .F12 => "UN Regulation No 55 UN Regulation No 102"
  | .F13 => "UN Regulation No 105"
  | .F14 => "UN Regulation No 107"
  | .F15 => "UN Regulation No 66"
  | .F16 => "UN Regulation No 118"

/-- Annex II: the columns of the table. -/
inductive Column where
  /-- Annex II: a vehicle category M1 to O4. -/
  | vehicle (c : Category)
  /-- Annex II: the separate technical unit column. -/
  | stu
  /-- Annex II: the component column. -/
  | component
  deriving DecidableEq, Repr

/-- Annex II: the position of a column in a row. -/
def Column.index : Column → Nat
  | .vehicle .M1 => 0
  | .vehicle .M2 => 1
  | .vehicle .M3 => 2
  | .vehicle .N1 => 3
  | .vehicle .N2 => 4
  | .vehicle .N3 => 5
  | .vehicle .O1 => 6
  | .vehicle .O2 => 7
  | .vehicle .O3 => 8
  | .vehicle .O4 => 9
  | .stu => 10
  | .component => 11

-- Annex II: shorthands used only to transcribe the table.
namespace Shorthand
/-- Annex II: an empty cell. -/
abbrev o : Cell := .blank
/-- Annex II: a cell "A". -/
abbrev cA : Cell := .dated .A none
/-- Annex II: a cell "B". -/
abbrev cB : Cell := .dated .B none
/-- Annex II: a cell "C". -/
abbrev cC : Cell := .dated .C none
/-- Annex II: a cell "D". -/
abbrev cD : Cell := .dated .D none
/-- Annex II: a cell "X". -/
abbrev cX : Cell := .x
/-- Annex II: a cell "IF". -/
abbrev cIF : Cell := .ifFitted
/-- Annex II: a cell "A (n)". -/
abbrev nA (n : Nat) : Cell := .dated .A (some n)
/-- Annex II: a cell "B (n)". -/
abbrev nB (n : Nat) : Cell := .dated .B (some n)
/-- Annex II: a cell "C (n)". -/
abbrev nC (n : Nat) : Cell := .dated .C (some n)
end Shorthand

open Shorthand in
/-- Annex II: the table, row by row, in the column order M1, M2, M3, N1, N2, N3, O1, O2, O3,
    O4, STU, component. -/
def Item.row : Item → List Cell
  | .A1 => [cA, o, o, o, o, o, o, o, o, o, o, o]
  | .A2 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .A3 => [o, cA, cA, o, o, o, o, o, o, o, o, cA]
  | .A4 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .A5 => [cA, cA, cA, cA, cA, cA, o, o, o, o, cA, cA]
  | .A6 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .A7 => [cX, o, o, o, o, o, o, o, o, o, cB, o]
  | .A8 => [cA, (nA 1), (nA 1), (nA 1), (nA 1), (nA 1), o, o, o, o, o, o]
  | .A9 => [(nA 1), (nA 1), (nA 1), (nA 1), (nA 1), (nA 1), o, o, o, o, (nB 12), (nB 12)]
  | .A10 => [cX, cX, cX, cX, cX, cX, o, o, o, o, cB, cB]
  | .A11 => [o, o, o, o, cA, cA, o, o, o, o, cA, cA]
  | .A12 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, cA]
  | .A13 => [o, o, o, o, cA, cA, o, o, cA, cA, o, o]
  | .A14 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o]
  | .A15 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .A16 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .A17 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .A18 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .A19 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .A20 => [cA, o, o, cA, o, o, o, o, o, o, o, o]
  | .A21 => [cB, o, o, cB, o, o, o, o, o, o, o, o]
  | .A22 => [cA, o, o, cA, o, o, o, o, o, o, cA, o]
  | .A23 => [cX, o, o, cX, o, o, o, o, o, o, cB, o]
  | .A24 => [o, o, o, cA, cA, cA, o, o, o, o, o, o]
  | .A25 => [cA, o, o, cA, o, o, o, o, o, o, o, o]
  | .A26 => [cB, o, o, cB, o, o, o, o, o, o, o, o]
  | .A27 => [cB, o, o, cB, o, o, o, o, o, o, o, o]
  | .B1 => [cA, o, o, cA, o, o, o, o, o, o, o, o]
  | .B2 => [(nC 18), o, o, (nC 18), o, o, o, o, o, o, o, o]
  | .B3 => [cX, o, o, cX, o, o, o, o, o, o, cA, o]
  | .B4 => [cC, o, o, cC, o, o, o, o, o, o, o, o]
  | .B5 => [o, cB, cB, o, cB, cB, o, o, o, o, cB, o]
  | .B6 => [o, cB, cB, o, cB, cB, o, o, o, o, cB, o]
  | .B7 => [cB, cB, cB, cB, cB, cB, o, o, o, o, cB, o]
  | .B8 => [cA, o, o, cC, o, o, o, o, o, o, o, o]
  | .B9 => [o, cD, cD, o, cD, cD, o, o, o, o, o, o]
  | .B10 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, cA]
  | .B11 => [cA, (nA 2), (nA 2), (nA 2), (nA 2), (nA 2), o, o, o, o, o, o]
  | .B12 => [cA, (nA 3), (nA 3), (nA 3), (nA 3), (nA 3), o, o, o, o, cA, o]
  | .B13 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .C1 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .C2 => [o, (nA 4), (nA 4), o, (nA 4), (nA 4), o, o, o, o, o, o]
  | .C3 => [(nB 6), o, o, (nB 6), o, o, o, o, o, o, o, o]
  | .C4 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .C5 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, cA, o]
  | .C6 => [cA, o, o, cA, o, o, o, o, o, o, o, o]
  | .C7 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .C8 => [o, (nA 4), (nA 4), o, (nA 4), (nA 4), o, o, o, o, o, o]
  | .C9 => [cB, o, o, cB, o, o, o, o, o, o, o, o]
  | .C10 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, o, cA]
  | .C11 => [(nA 1), o, o, (nA 1), o, o, o, o, o, o, o, o]
  | .C12 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, o, cA]
  | .C13 => [cA, o, o, cB, o, o, o, o, o, o, o, o]
  | .C14 => [o, cB, cB, o, cB, cB, o, o, cB, cB, o, o]
  | .C15 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .C16 => [cX, o, o, cX, o, o, cX, cX, o, o, o, cB]
  | .D1 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, cA]
  | .D2 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, cA]
  | .D3 => [cA, (nA 1), (nA 1), cA, (nA 1), (nA 1), o, o, o, o, cA, cA]
  | .D4 => [cB, cB, cB, cB, cB, cB, o, o, o, o, cB, cB]
  | .D5 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .D6 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .D7 => [o, cA, cA, o, cA, cA, o, o, o, o, o, cA]
  | .D8 => [cB, cB, cB, cB, cB, cB, o, o, o, o, cB, o]
  | .D9 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .D10 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, cA]
  | .D11 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, o, cA]
  | .D12 => [cX, cX, cX, cX, cX, cX, o, o, o, o, o, cA]
  | .D13 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, o, cA]
  | .D14 => [cX, cX, cX, cX, cX, cX, cX, cX, cX, cX, o, cA]
  | .D15 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .D16 => [cB, cB, cB, cB, cB, cB, o, o, o, o, o, o]
  | .D17 => [(nA 1), (nA 1), (nA 1), (nA 1), (nA 1), (nA 1), o, o, o, o, o, cA]
  | .D18 => [cA, o, o, o, o, o, o, o, o, o, o, o]
  | .E1 => [cB, cB, cB, cB, cB, cB, o, o, o, o, o, o]
  | .E2 => [cB, cB, cB, cB, cB, cB, o, o, o, o, o, o]
  | .E3 => [cC, cC, cC, cC, cC, cC, o, o, o, o, o, o]
  | .E4 => [(nB 5), (nB 5), (nB 5), (nB 5), (nB 5), (nB 5), o, o, o, o, o, o]
  | .E5a => [cB, o, o, cB, o, o, o, o, o, o, cB, o]
  | .E5b => [o, cD, cD, o, cD, cD, o, o, o, o, cD, o]
  | .E6 => [(nB 5), (nB 5), (nB 5), (nB 5), (nB 5), (nB 5), o, o, o, o, o, o]
  | .E7 => [(nB 5), (nB 5), (nB 5), (nB 5), (nB 5), (nB 5), o, o, o, o, o, o]
  | .E8 => [o, (nB 1), (nB 1), o, (nB 1), (nB 1), o, o, o, o, o, o]
  | .E9 => [(nB 5), (nB 5), (nB 5), (nB 5), (nB 5), (nB 5), o, o, o, o, o, o]
  | .E10 => [cIF, cIF, cIF, cIF, cIF, cIF, o, o, o, o, o, o]
  | .E11 => [cIF, cIF, cIF, cIF, cIF, cIF, o, o, o, o, o, o]
  | .F1 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .F2 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .F3 => [cA, o, o, cA, o, o, o, o, o, o, o, o]
  | .F4 => [cA, o, o, cA, cA, cA, o, o, o, o, o, o]
  | .F5 => [cA, o, o, o, o, o, o, o, o, o, o, o]
  | .F6 => [o, o, o, cA, cA, cA, o, o, o, o, o, o]
  | .F7 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .F8 => [cA, cA, cA, cA, cA, cA, o, o, o, o, o, o]
  | .F9 => [cA, o, o, o, o, o, o, o, o, o, o, o]
  | .F10 => [o, o, o, cA, cA, cA, cA, cA, cA, cA, cA, o]
  | .F11 => [cA, cA, cA, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .F12 => [(nA 1), (nA 1), (nA 1), (nA 1), (nA 1), (nA 1), cA, cA, cA, cA, cA, cA]
  | .F13 => [o, o, o, cA, cA, cA, cA, cA, cA, cA, o, o]
  | .F14 => [o, cA, cA, o, o, o, o, o, o, o, o, o]
  | .F15 => [o, cA, cA, o, o, o, o, o, o, o, o, o]
  | .F16 => [o, o, cA, o, o, o, o, o, o, o, o, cA]

/-- Annex II: the cell of a row in a column. -/
def cell (i : Item) (col : Column) : Cell := i.row.getD col.index .blank

/-- Annex II: the section of a row. -/
def Item.section (i : Item) : Section :=
  if i ∈ Section.items .A then .A
  else if i ∈ Section.items .B then .B
  else if i ∈ Section.items .C then .C
  else if i ∈ Section.items .D then .D
  else if i ∈ Section.items .E then .E
  else .F

/-! ## Annex II: footnotes and additional provisions -/

/-- Annex II, footnote 4: classes of buses of paragraph 2.1 of UN Regulation No 107. -/
inductive BusClass where
  /-- Class I. -/
  | I
  /-- Class II. -/
  | II
  /-- Class III. -/
  | III
  /-- Class A. -/
  | A
  /-- Class B. -/
  | B
  deriving DecidableEq, Repr

/-- Annex II: the facts about a vehicle that the table, its footnotes and its additional
    provisions depend on. Masses in kg (Art. 3(25)), heights in mm. -/
structure Vehicle where
  /-- Art. 2: the category under Art. 4 of Regulation 2018/858. -/
  category : Category
  /-- Art. 3(25): the technically permissible maximum laden mass, in kg. -/
  maxMassKg : Nat := 0
  /-- Annex II, row A25: height of the R point of the lowest seat above the ground, in mm. -/
  rPointLowestSeatMm : Nat := 0
  /-- Annex II, footnote 6: hydraulic power-assisted steering. -/
  hydraulicPowerSteering : Bool := false
  /-- Art. 3(21), (22), Annex II footnote 5: level of automation. -/
  automation : Automation := .conventional
  /-- Annex II, footnote 4: semi-trailer towing vehicle. -/
  semiTrailerTowing : Bool := false
  /-- Annex II, footnote 4: bus class under UN Regulation No 107. -/
  busClass : Option BusClass := none
  /-- Annex II, footnote 4: articulated bus. -/
  articulated : Bool := false
  /-- Annex II, footnote 4: off-road vehicle. -/
  offRoad : Bool := false
  /-- Annex II, footnote 4: special purpose vehicle. -/
  specialPurpose : Bool := false
  /-- Annex II, footnote 4: number of axles. -/
  axles : Nat := 2
  /-- Annex II, footnotes 1 and 21: the rows whose system is fitted although not mandatory. -/
  fitted : List Item := []
  deriving Repr

/-- Annex II, footnote 4: the vehicles exempted from rows C2 and C8. -/
def note4Exempt (v : Vehicle) : Bool :=
  let busAIII := v.busClass == some .A || v.busClass == some .I || v.busClass == some .II
  let bus := v.category == .M2 || v.category == .M3
  (v.category == .N2 && v.semiTrailerTowing && decide (3500 < v.maxMassKg) &&
      decide (v.maxMassKg ≤ 8000)) ||
    (bus && busAIII) ||
    (v.category == .M3 && v.articulated && busAIII) ||
    (heavy v.category && v.offRoad) ||
    (heavy v.category && v.specialPurpose) ||
    (heavy v.category && decide (3 < v.axles))

/-- Annex II, additional provisions of rows A20, A25 and C13: the code after the mass and
    seat-height conditions, or `none` if the row does not apply. -/
def additionalProvision (v : Vehicle) (i : Item) (k : Code) : Option Code :=
  match i with
  | .A20 =>
    if v.category == .M1 && decide (3500 < v.maxMassKg) then none
    else if v.category == .N1 && decide (2500 < v.maxMassKg) then none
    else if 2500 < v.maxMassKg then some .B
    else some k
  | .A25 => if 700 < v.rPointLowestSeatMm then some .B else some k
  | .C13 => if v.category == .M1 && decide (3500 < v.maxMassKg) then none else some k
  | _ => some k

/-- Annex II with its footnotes 1, 4, 5 and 6, the additional provisions, and Art. 11(1),
    second subparagraph: the code that governs row `i` for vehicle `v`, or `none` if the row
    does not require anything of the vehicle with a date. -/
def applicableCode (v : Vehicle) (i : Item) : Option Code :=
  match cell i (.vehicle v.category) with
  | .dated k note =>
    if note == some 1 && !(v.fitted.contains i) then none
    else if note == some 4 && note4Exempt v then none
    else if note == some 5 && v.automation == .conventional then none
    else if i == .E4 && v.automation == .fullyAutomated then none
    else if note == some 6 && v.hydraulicPowerSteering then some .C
    else additionalProvision v i k
  | _ => none

/-- Annex II, footnote 6: vehicles with hydraulic power-assisted steering shall be equipped with
    a lane departure warning system instead (the flag only; no date is modelled). -/
def ldwsInsteadOfElks (v : Vehicle) : Bool :=
  light v.category && v.hydraulicPowerSteering

/-- Annex II, footnote 21: an IF cell requires compliance only if the system is fitted. -/
def ifFittedRequired (v : Vehicle) (i : Item) : Bool :=
  cell i (.vehicle v.category) == .ifFitted && v.fitted.contains i

/-- Annex II, row C10, additional provision: the worn-tyre test procedure follows note C. -/
def wornTyreTestCode : Code := .C

/-- Annex II, footnote 12: child restraint systems approved under UN Regulation No 44 and
    placed on the market before 1 September 2023 may be made available until 1 September 2024. -/
def r44MayBeMadeAvailable (placed d : Date) : Bool :=
  decide (placed.toDays < (⟨2023, 9, 1⟩ : Date).toDays) &&
    decide (d.toDays ≤ (⟨2024, 9, 1⟩ : Date).toDays)

/-- Annex II, footnote 18: the two transitional bases for type-approvals of row B2. -/
inductive B2Basis where
  /-- Footnote 18: the specific provisions on the WAD 2 100 boundary on the bonnet top. -/
  | wad2100
  /-- Footnote 18: the rear physical edge of the bonnet instead of the BRRL. -/
  | rearPhysicalEdge
  deriving DecidableEq, Repr

/-- Annex II, footnote 18: the last day on which such type-approvals are accepted. -/
def B2Basis.acceptedUntil : B2Basis → Date
  | .wad2100 => ⟨2029, 9, 1⟩
  | .rearPhysicalEdge => ⟨2031, 9, 1⟩

/-- Annex II, footnote 19: new tyres approved under the 02 or 03 series of UN Regulation
    No 117 and manufactured before 7 July 2026 may be fitted on vehicles in use until
    6 January 2029. -/
def oldSeriesTyreMayBeFitted (manufactured fittedOn : Date) : Bool :=
  decide (manufactured.toDays < (⟨2026, 7, 7⟩ : Date).toDays) &&
    decide (fittedOn.toDays ≤ (⟨2029, 1, 6⟩ : Date).toDays)

/-- Annex II, footnotes 11 and 13 to 16: an earlier approval treated as equivalent to the
    approval required by the row. -/
def equivalentApproval : Item → Option String
  | .A8 => some "07 series of amendments to UN Regulation No 14 (footnote 11)"
  | .A27 => some "03 series of amendments to UN Regulation No 34 (footnote 13)"
  | .C6 => some "UN Regulation No 13-H, original version (footnote 14)"
  | .C7 => some "UN Regulation No 13-H, original version (footnote 15)"
  | .C13 => some "02 series of amendments to UN Regulation No 64 (footnote 16)"
  | _ => none

/-! ## Art. 16: implementation dates -/

/-- Art. 16(a): national authorities refuse type-approval of a new type that does not comply
    with a requirement, from the Annex II date for new types. -/
def refuseNewType (v : Vehicle) (i : Item) (d : Date) (complies : Bool) : Bool :=
  match applicableCode v i with
  | some k => !complies && decide (k.newTypesDate.toDays ≤ d.toDays)
  | none => false

/-- Art. 16(b): certificates of conformity are no longer valid and registration is prohibited
    for a non-compliant new vehicle, from the Annex II registration date. -/
def prohibitRegistration (v : Vehicle) (i : Item) (d : Date) (complies : Bool) : Bool :=
  match applicableCode v i with
  | some k => !complies && decide (k.registrationDate.toDays ≤ d.toDays)
  | none => false

/-- Art. 16(c): for the STU and component columns, prohibition of placing on the market or
    entry into service of non-compliant components and separate technical units, from the
    Annex II date. Footnote 12 (row A9) is not applied here; see `r44MayBeMadeAvailable`. -/
def prohibitPlacing (i : Item) (col : Column) (d : Date) (complies : Bool) : Bool :=
  match (cell i col).code? with
  | some k => !complies && decide (k.registrationDate.toDays ≤ d.toDays)
  | none => false

/-- Art. 16(a) and (b): a vehicle whose registration is prohibited would also have been refused
    as a new type. -/
theorem refuse_of_prohibit (v : Vehicle) (i : Item) (d : Date) (c : Bool)
    (h : prohibitRegistration v i d c = true) : refuseNewType v i d c = true := by
  unfold prohibitRegistration at h
  unfold refuseNewType
  cases hk : applicableCode v i with
  | none => simp [hk] at h
  | some k =>
    simp only [hk] at h ⊢
    have hle := Code.newTypes_le_registration k
    revert h; cases c <;> simp <;> omega

/-- Art. 16(b): once prohibited, registration stays prohibited at every later date. -/
theorem prohibit_mono (v : Vehicle) (i : Item) (d d' : Date) (c : Bool)
    (hd : d.toDays ≤ d'.toDays) (h : prohibitRegistration v i d c = true) :
    prohibitRegistration v i d' c = true := by
  unfold prohibitRegistration at h ⊢
  cases hk : applicableCode v i with
  | none => simp [hk] at h
  | some k =>
    simp only [hk] at h ⊢
    revert h; cases c <;> simp <;> omega

/-- Art. 16: a compliant vehicle is never refused nor refused registration. -/
theorem compliant_never_refused (v : Vehicle) (i : Item) (d : Date) :
    refuseNewType v i d true = false ∧ prohibitRegistration v i d true = false := by
  unfold refuseNewType prohibitRegistration
  cases applicableCode v i <;> simp

/-! ## Art. 6: advanced vehicle systems for all motor vehicles -/

/-- Art. 6(1): the advanced vehicle systems. -/
inductive AdvancedSystem where
  /-- Art. 6(1)(a): intelligent speed assistance. -/
  | intelligentSpeedAssistance
  /-- Art. 6(1)(b): alcohol interlock installation facilitation. -/
  | alcoholInterlockFacilitation
  /-- Art. 6(1)(c): driver drowsiness and attention warning. -/
  | drowsinessWarning
  /-- Art. 6(1)(d): advanced driver distraction warning. -/
  | distractionWarning
  /-- Art. 6(1)(e): emergency stop signal. -/
  | emergencyStopSignal
  /-- Art. 6(1)(f): reversing detection. -/
  | reversingDetection
  /-- Art. 6(1)(g): event data recorder. -/
  | eventDataRecorder
  deriving DecidableEq, Repr

/-- Art. 6(1): the seven systems. -/
def AdvancedSystem.all : List AdvancedSystem :=
  [.intelligentSpeedAssistance, .alcoholInterlockFacilitation, .drowsinessWarning,
    .distractionWarning, .emergencyStopSignal, .reversingDetection, .eventDataRecorder]

/-- Art. 6(1) with Annex II: the row of each system for a category (assumption); the event data
    recorder of M1 and N1 is the first sub-row of E5, that of the heavy categories the second. -/
def AdvancedSystem.item : AdvancedSystem → Category → Item
  | .intelligentSpeedAssistance, _ => .D8
  | .alcoholInterlockFacilitation, _ => .E1
  | .drowsinessWarning, _ => .E2
  | .distractionWarning, _ => .E3
  | .emergencyStopSignal, _ => .D16
  | .reversingDetection, _ => .B7
  | .eventDataRecorder, .M1 => .E5a
  | .eventDataRecorder, .N1 => .E5a
  | .eventDataRecorder, _ => .E5b

/-- Art. 6(6)(b): only the systems of points (a), (f) and (g) are type-approved as separate
    technical units. -/
def AdvancedSystem.separateTechnicalUnit : AdvancedSystem → Bool
  | .intelligentSpeedAssistance | .reversingDetection | .eventDataRecorder => true
  | _ => false

/-- Art. 6(1) and Annex II: every motor vehicle category has a dated cell for every Art. 6(1)
    system. -/
theorem art6_every_motor (s : AdvancedSystem) (c : Category) (hc : motor c = true) :
    (cell (s.item c) (.vehicle c)).isDated = true := by
  cases s <;> cases c <;> first | decide | simp [motor] at hc

/-- Art. 6(1) and Annex II: trailers have no Art. 6(1) system. -/
theorem art6_no_trailer (s : AdvancedSystem) (c : Category) (hc : motor c = false) :
    cell (s.item c) (.vehicle c) = .blank := by
  cases s <;> cases c <;> first | decide | simp [motor] at hc

/-- Art. 6(6)(b) and Annex II: the STU column is dated exactly for points (a), (f) and (g). -/
theorem art6_stu (s : AdvancedSystem) (c : Category) :
    (cell (s.item c) .stu).isDated = s.separateTechnicalUnit := by
  cases s <;> cases c <;> decide

/-- Art. 6(1)(d) and Annex II: the distraction warning follows note C for every motor
    category (all new vehicles from 7 July 2026). -/
theorem art6_distraction_code (c : Category) (hc : motor c = true) :
    (cell (AdvancedSystem.item .distractionWarning c) (.vehicle c)).code? = some .C := by
  cases c <;> first | decide | simp [motor] at hc

/-- Art. 6(1)(g) and Annex II: the event data recorder follows note B for M1 and N1 and note D
    for M2, M3, N2 and N3. -/
theorem art6_edr_code (c : Category) (hc : motor c = true) :
    (cell (AdvancedSystem.item .eventDataRecorder c) (.vehicle c)).code? =
      some (if light c then .B else .D) := by
  cases c <;> first | decide | simp [motor] at hc

/-- Art. 6(2): design features of an intelligent speed assistance system. -/
structure IsaDesign where
  /-- Art. 6(2)(a): the driver is made aware that the speed limit is exceeded, through the
      accelerator control or dedicated, appropriate and effective feedback. -/
  driverMadeAware : Bool
  /-- Art. 6(2)(b): the system can be switched off. -/
  canBeSwitchedOff : Bool
  /-- Art. 6(2)(b): normal operation mode upon each activation of the master control switch. -/
  normalModeOnActivation : Bool
  /-- Art. 6(2)(c): feedback based on road signs and signals, infrastructure signals or
      electronic map data, made available in-vehicle. -/
  basedOnSignsOrMaps : Bool
  /-- Art. 6(2)(d): the driver can still exceed the prompted speed. -/
  driverCanExceed : Bool
  /-- Art. 6(2)(e): performance targets set to avoid or minimise the error rate. -/
  errorRateTargets : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the minimum requirements of intelligent speed assistance. -/
def IsaDesign.compliant (s : IsaDesign) : Bool :=
  s.driverMadeAware && s.canBeSwitchedOff && s.normalModeOnActivation && s.basedOnSignsOrMaps &&
    s.driverCanExceed && s.errorRateTargets

/-- Art. 6(2)(d): a speed limiter that prevents exceeding the limit is not an intelligent speed
    assistance system within the Regulation. -/
theorem isa_no_hard_cap (s : IsaDesign) (h : s.driverCanExceed = false) :
    s.compliant = false := by
  simp [IsaDesign.compliant, h]

/-- Art. 6(2)(b): a system that stays off after a restart does not comply. -/
theorem isa_restarts_on (s : IsaDesign) (h : s.normalModeOnActivation = false) :
    s.compliant = false := by
  simp [IsaDesign.compliant, h]

/-- Art. 6(3): data handling of drowsiness and distraction warnings. -/
structure DriverMonitoringData where
  /-- Art. 6(3): continuous recording or retention of data beyond what is necessary. -/
  recordsBeyondNecessary : Bool
  /-- Art. 6(3): data accessible or made available to third parties. -/
  thirdPartyAccess : Bool
  /-- Art. 6(3): data immediately deleted after processing. -/
  deletedAfterProcessing : Bool
  /-- Art. 6(3): operation within a closed-loop system. -/
  closedLoop : Bool
  /-- Art. 6(3): one action triggers both systems with separate, concurrent or confusing
      prompts. -/
  confusingOverlap : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the drowsiness and distraction warnings respect the data limits. -/
def DriverMonitoringData.compliant (m : DriverMonitoringData) : Bool :=
  !m.recordsBeyondNecessary && !m.thirdPartyAccess && m.deletedAfterProcessing && m.closedLoop &&
    !m.confusingOverlap

/-- Art. 6(4)(a): the data an event data recorder must be capable of recording. -/
inductive EdrDatum where
  /-- Art. 6(4)(a): the vehicle's speed. -/
  | speed
  /-- Art. 6(4)(a): braking. -/
  | braking
  /-- Art. 6(4)(a): position and tilt of the vehicle on the road. -/
  | positionAndTilt
  /-- Art. 6(4)(a): state and rate of activation of all safety systems. -/
  | safetySystems
  /-- Art. 6(4)(a): the 112-based eCall in-vehicle system. -/
  | eCall
  /-- Art. 6(4)(a): brake activation. -/
  | brakeActivation
  /-- Art. 6(4)(a): relevant input parameters of the active safety and accident avoidance
      systems. -/
  | activeSafetyInputs
  deriving DecidableEq, Repr

/-- Art. 6(4)(a): the full list. -/
def EdrDatum.required : List EdrDatum :=
  [.speed, .braking, .positionAndTilt, .safetySystems, .eCall, .brakeActivation,
    .activeSafetyInputs]

/-- Art. 6(4), (5): design features of an event data recorder. -/
structure EdrDesign where
  /-- Art. 6(4)(a): the data it can record. -/
  records : List EdrDatum
  /-- Art. 6(4)(a): high accuracy and survivability of the data. -/
  accurateAndSurvivable : Bool
  /-- Art. 6(4)(b): it can be deactivated. -/
  canBeDeactivated : Bool
  /-- Art. 6(4)(c)(i): closed-loop system. -/
  closedLoop : Bool
  /-- Art. 6(4)(c)(ii): anonymised data, protected against manipulation and misuse. -/
  anonymisedAndProtected : Bool
  /-- Art. 6(4)(c)(iii): the data identify type, variant, version and the active safety
      systems fitted. -/
  identifiesTypeVariantVersion : Bool
  /-- Art. 6(4)(d): a standardised interface. -/
  standardisedInterface : Bool
  /-- Art. 6(5): it can record the last four digits of the vehicle indicator section of the
      VIN. -/
  recordsLastFourVinDigits : Bool
  /-- Art. 6(5): it can record any other information identifying the vehicle, owner or holder. -/
  recordsIdentifyingInfo : Bool
  deriving DecidableEq, Repr

/-- Art. 6(4), (5): the requirements on an event data recorder. -/
def EdrDesign.compliant (e : EdrDesign) : Bool :=
  EdrDatum.required.all (fun x => e.records.contains x) && e.accurateAndSurvivable &&
    !e.canBeDeactivated && e.closedLoop && e.anonymisedAndProtected &&
    e.identifiesTypeVariantVersion && e.standardisedInterface && !e.recordsLastFourVinDigits &&
    !e.recordsIdentifyingInfo

/-- Art. 6(5): recording the last four digits of the VIN breaks compliance whatever else holds. -/
theorem edr_no_vin (e : EdrDesign) (h : e.recordsLastFourVinDigits = true) :
    e.compliant = false := by
  simp [EdrDesign.compliant, h]

/-- Art. 6(4)(b): a recorder that can be switched off does not comply. -/
theorem edr_not_deactivatable (e : EdrDesign) (h : e.canBeDeactivated = true) :
    e.compliant = false := by
  simp [EdrDesign.compliant, h]

/-- Art. 6(4)(d): who asks for event data recorder data. -/
inductive EdrRequester where
  /-- Art. 6(4)(d): a national authority. -/
  | nationalAuthority
  /-- Anyone else (an insurer, a manufacturer, a private party). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(4)(d): the purpose of a request. -/
inductive EdrPurpose where
  /-- Art. 6(4)(d): accident research and analysis. -/
  | accidentResearch
  /-- Art. 6(4)(d): type approval of systems and components, as part of accident research. -/
  | typeApprovalOfSystems
  /-- Any other purpose. -/
  | otherPurpose
  deriving DecidableEq, Repr

/-- Art. 6(4)(d): data made available only to national authorities, on a basis in Union or
    national law, for accident research and analysis, in compliance with Regulation 2016/679. -/
def edrAccessAllowed (r : EdrRequester) (legalBasis gdprCompliant : Bool) (p : EdrPurpose) :
    Bool :=
  r == .nationalAuthority && legalBasis && gdprCompliant && p != .otherPurpose

/-! ## Art. 7: passenger cars and light commercial vehicles -/

/-- Art. 7(2): the two phases of advanced emergency braking for M1 and N1. -/
inductive AebPhase where
  /-- Art. 7(2)(a): obstacles and moving vehicles ahead (row C9). -/
  | first
  /-- Art. 7(2)(b): also pedestrians and cyclists ahead (row B4). -/
  | second
  deriving DecidableEq, Repr

/-- Art. 7(2) with Annex II: the row of each phase (assumption). -/
def AebPhase.item : AebPhase → Item
  | .first => .C9
  | .second => .B4

/-- Arts. 7(2), (3), (5) with Annex II: the rows of Art. 7 (assumption). -/
def art7Items : List Item := [.C9, .B4, .C3, .B2]

/-- Art. 7(2) and Annex II: for M1 and N1 the first phase is under note B and the second under
    note C, so the second phase comes two years later for every vehicle. -/
theorem aeb_phases (c : Category) (hc : light c = true) :
    (cell AebPhase.first.item (.vehicle c)).code? = some .B ∧
      (cell AebPhase.second.item (.vehicle c)).code? = some .C := by
  cases c <;> first | decide | simp [light] at hc

/-- Art. 7(1) and Annex II: the rows of Art. 7 concern only M1 and N1. -/
theorem art7_only_light (i : Item) (hi : i ∈ art7Items) (c : Category) (hc : light c = false) :
    cell i (.vehicle c) = .blank := by
  simp only [art7Items, List.mem_cons, List.not_mem_nil, or_false] at hi
  rcases hi with rfl | rfl | rfl | rfl <;> cases c <;> first | decide | simp [light] at hc

/-- Arts. 7(4) and 9(4): the four conditions on switching off and overriding the systems. -/
structure SwitchOffDesign where
  /-- Arts. 7(4)(a), 9(4)(a): switched off only one at a time by a sequence of driver actions. -/
  oneAtATimeBySequence : Bool
  /-- Arts. 7(4)(b), 9(4)(b): normal operation mode upon each activation of the master control
      switch. -/
  normalModeOnActivation : Bool
  /-- Arts. 7(4)(c), 9(4)(c): audible warnings can be easily suppressed. -/
  audibleWarningSuppressible : Bool
  /-- Arts. 7(4)(c), 9(4)(c): suppressing the audible warning suppresses other functions. -/
  suppressionAffectsOtherFunctions : Bool
  /-- Arts. 7(4)(d), 9(4)(d): the driver can override the systems. -/
  driverCanOverride : Bool
  deriving DecidableEq, Repr

/-- Arts. 7(4) and 9(4): the conditions are met. -/
def SwitchOffDesign.compliant (s : SwitchOffDesign) : Bool :=
  s.oneAtATimeBySequence && s.normalModeOnActivation && s.audibleWarningSuppressible &&
    !s.suppressionAffectsOtherFunctions && s.driverCanOverride

/-! ## Art. 8: frontal protection systems -/

/-- Art. 8(2): a frontal protection system sold as a separate technical unit comes with the list
    of vehicle types, variants and versions and with clear assembly instructions. -/
def fpsDocumentationComplete (soldSeparately vehicleList assemblyInstructions : Bool) : Bool :=
  !soldSeparately || (vehicleList && assemblyInstructions)

/-! ## Art. 9: buses and trucks -/

/-- Arts. 9(2), (3), (5) with Annex II: the rows of Art. 9 (assumption). -/
def art9Items : List Item := [.C2, .C8, .B5, .B6, .B9]

/-- Art. 9(6): M2 and M3 with more than 22 passengers besides the driver and areas for standing
    passengers are accessible to persons with reduced mobility. -/
def accessibilityRequired (c : Category) (passengers : Nat) (standingAreas : Bool) : Bool :=
  (c == .M2 || c == .M3) && decide (22 < passengers) && standingAreas

/-- Art. 9 and Annex II: the rows of Art. 9 concern only M2, M3, N2 and N3. -/
theorem art9_only_heavy (i : Item) (hi : i ∈ art9Items) (c : Category) (hc : heavy c = false) :
    cell i (.vehicle c) = .blank := by
  simp only [art9Items, List.mem_cons, List.not_mem_nil, or_false] at hi
  rcases hi with rfl | rfl | rfl | rfl | rfl <;> cases c <;> first | decide | simp [heavy] at hc

/-- Art. 9(5) and Annex II: direct vision follows note D for every heavy category (new types
    from 7 January 2026, all new vehicles from 7 January 2029). -/
theorem direct_vision_code (c : Category) (hc : heavy c = true) :
    (cell .B9 (.vehicle c)).code? = some .D := by
  cases c <;> first | decide | simp [heavy] at hc

/-- Art. 9(3) and Annex II: the front (row B5) and nearside (row B6) detection systems both
    follow note B for every heavy category. -/
theorem vru_detection_code (c : Category) (hc : heavy c = true) :
    (cell .B5 (.vehicle c)).code? = some .B ∧ (cell .B6 (.vehicle c)).code? = some .B := by
  cases c <;> first | decide | simp [heavy] at hc

/-! ## Art. 10: hydrogen-powered vehicles -/

/-- Art. 10(1) with Annex II: the rows of hydrogen safety (assumption). -/
def hydrogenItems : List Item := [.A17, .A18]

/-- Art. 10(2): the manufacturer installs hydrogen systems and components according to the
    specifications and makes inspection information available if necessary. -/
def hydrogenManufacturerDuties (installedPerSpecs informationNeeded informationGiven : Bool) :
    Bool :=
  installedPerSpecs && (!informationNeeded || informationGiven)

/-! ## Art. 11: automated and fully automated vehicles -/

/-- Art. 11(1): the points (a) to (f). -/
inductive Art11Point where
  /-- Art. 11(1)(a): systems to replace the driver's control. -/
  | a
  /-- Art. 11(1)(b): real-time information on the state of the vehicle and its surroundings. -/
  | b
  /-- Art. 11(1)(c): driver availability monitoring systems. -/
  | c
  /-- Art. 11(1)(d): event data recorders for automated vehicles. -/
  | d
  /-- Art. 11(1)(e): harmonised data exchange format, for instance for platooning. -/
  | e
  /-- Art. 11(1)(f): safety information to other road users. -/
  | f
  deriving DecidableEq, Repr

/-- Art. 11(1) with Annex II: the row of each point (assumption); point (d) has no own row. -/
def Art11Point.item : Art11Point → Option Item
  | .a => some .E6
  | .b => some .E7
  | .c => some .E4
  | .d => none
  | .e => some .E8
  | .f => some .E9

/-- Art. 11(1): the specifications apply to automated and fully automated vehicles, except
    driver availability monitoring (point (c)) for fully automated vehicles. -/
def art11Applies (a : Automation) (p : Art11Point) : Bool :=
  match a with
  | .conventional => false
  | .automated => true
  | .fullyAutomated => p != .c

/-- Art. 11(1), second subparagraph: a fully automated vehicle needs no driver availability
    monitoring, an automated one does. -/
theorem dams_only_automated :
    art11Applies .fullyAutomated .c = false ∧ art11Applies .automated .c = true := by decide

/-- Art. 11(1) and Annex II footnote 5: row E4 binds an automated M1 from note B, but not a fully
    automated one nor a conventional one. -/
theorem e4_by_automation :
    applicableCode { category := .M1, automation := .automated } .E4 = some .B ∧
      applicableCode { category := .M1, automation := .fullyAutomated } .E4 = none ∧
      applicableCode { category := .M1 } .E4 = none := by decide

/-! ## Publication of delegated and implementing acts -/

/-- Arts. 4(7), 5(4), 6(6), 7(6), 8(3), 9(7) and 10(3): an act is published in time if it is
    published at least `months` months before the Annex II date. -/
def publishedInTime (pub applicable : Date) (months : Nat) : Bool :=
  decide ((pub.addMonths months).toDays ≤ applicable.toDays)

/-- Art. 9(7): which paragraph of Art. 9 an implementing act concerns. -/
inductive Art9Paragraph where
  /-- Art. 9(2). -/
  | p2
  /-- Art. 9(3). -/
  | p3
  /-- Art. 9(4). -/
  | p4
  /-- Art. 9(5): direct vision. -/
  | p5
  deriving DecidableEq, Repr

/-- Art. 9(7): 15 months for paragraphs 2 to 4, 36 months for paragraph 5. -/
def Art9Paragraph.leadMonths : Art9Paragraph → Nat
  | .p5 => 36
  | _ => 15

/-- Arts. 4(7) and 9(7): an earlier publication is also in time. -/
theorem publishedInTime_earlier {p q a : Date} (hp : p.Valid) (hq : q.Valid) (h : p ≤ q)
    (m : Nat) (hin : publishedInTime q a m = true) : publishedInTime p a m = true := by
  unfold publishedInTime at *
  simp only [decide_eq_true_eq] at *
  have := Date.addMonths_mono hp hq h m
  exact Nat.le_trans this hin

/-! ## Art. 12: delegation -/

/-- Art. 12(2): the delegation runs from 5 January 2020. -/
def delegationStart : Date := ⟨2020, 1, 5⟩

/-- Art. 12(2): end of the `k`-th five-year period (0 for the first), with tacit extension. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 12(2): the report is due nine months before the end of the first period. -/
def delegationReportDue : Date := delegationStart.addMonths 51

/-- Art. 12(2): Parliament or Council oppose an extension at least three months before the end
    of the `k`-th period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 12(6): end of the objection period, two months from notification, extended by two. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 12(6): a delegated act enters into force only if no objection was expressed, after the
    period or earlier if both institutions said they would not object. -/
def delegatedActMayEnterIntoForce (notified d : Date) (extended objected bothNoObjection : Bool) :
    Bool :=
  !objected &&
    (bothNoObjection || decide ((objectionPeriodEnd notified extended).toDays < d.toDays))

/-! ## Art. 13: committee -/

/-- Art. 13(2): the opinion of the Technical Committee Motor Vehicles. -/
inductive Opinion where
  /-- A positive opinion. -/
  | positive
  /-- A negative opinion. -/
  | negative
  /-- No opinion delivered. -/
  | noOpinion
  deriving DecidableEq, Repr

/-- Art. 13(2): examination procedure; with no opinion the Commission does not adopt. -/
def mayAdoptImplementingAct : Opinion → Bool
  | .positive => true
  | _ => false

/-! ## Art. 14: review and reporting -/

/-- Art. 14(1): the `k`-th evaluation report (0 for the first) is due by 7 July 2027 plus five
    years for each later one. -/
def evaluationReportDue (k : Nat) : Date := ⟨2027 + 5 * k, 7, 7⟩

/-- Art. 14(2): the WP.29 report on year `y` is due by 31 January of year `y + 1`. -/
def wp29ReportDue (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-! ## Art. 15 and Annex IV: transitional provisions -/

/-- Art. 15(1): the repealed type-approval regulations whose approvals stay valid. -/
inductive OldRegulation where
  /-- Regulation (EC) No 78/2009 (pedestrian protection). -/
  | reg78_2009
  /-- Regulation (EC) No 79/2009 (hydrogen-powered vehicles). -/
  | reg79_2009
  /-- Regulation (EC) No 661/2009 (general safety). -/
  | reg661_2009
  deriving DecidableEq, Repr

/-- Art. 15(1): last day on which approvals stay valid when granted. -/
def oldApprovalCutoff : Date := ⟨2022, 7, 5⟩

/-- Art. 15(1): an approval under the old regulations stays valid if granted by 5 July 2022 and
    the relevant requirements were neither modified nor added to. -/
def oldApprovalValid (_r : OldRegulation) (granted : Date) (requirementsChanged : Bool) : Bool :=
  decide (granted.toDays ≤ oldApprovalCutoff.toDays) && !requirementsChanged

/-- Art. 15(2): extensions of those approvals continue to be granted. -/
def extensionGranted (r : OldRegulation) (granted : Date) (requirementsChanged : Bool) : Bool :=
  oldApprovalValid r granted requirementsChanged

/-- Annex IV: the two lines of UN Regulation No 117 covered by the derogation. -/
inductive AnnexIVLine where
  /-- Annex IV: rolling sound emissions, adhesion on wet surfaces and rolling resistance. -/
  | soundWetRolling
  /-- Annex IV: class C3 tyres, Stage 2 rolling resistance. -/
  | c3Stage2
  deriving DecidableEq, Repr

/-- Annex IV: the final date, 30 April 2023, common to both lines. -/
def AnnexIVLine.finalDate : AnnexIVLine → Date
  | _ => ⟨2023, 4, 30⟩

/-- Art. 15(3) and Annex IV: non-compliant vehicles and components may still be registered or
    sold up to the final date. -/
def r117DerogationApplies (l : AnnexIVLine) (d : Date) : Bool :=
  decide (d.toDays ≤ l.finalDate.toDays)

/-! ## Art. 18 and Art. 19: repeal, entry into force, application -/

/-- Art. 18(1): the nineteen repealed Regulations. -/
def repealed : List String :=
  ["(EC) No 78/2009", "(EC) No 79/2009", "(EC) No 661/2009", "(EC) No 631/2009",
    "(EU) No 406/2010", "(EU) No 672/2010", "(EU) No 1003/2010", "(EU) No 1005/2010",
    "(EU) No 1008/2010", "(EU) No 1009/2010", "(EU) No 19/2011", "(EU) No 109/2011",
    "(EU) No 458/2011", "(EU) No 65/2012", "(EU) No 130/2012", "(EU) No 347/2012",
    "(EU) No 351/2012", "(EU) No 1230/2012", "(EU) 2015/166"]

/-- Art. 18(1): the repeal takes effect on the date of application. -/
def repealDate : Date := applicationDate

/-- Art. 18(2): references to Regulations 78/2009, 79/2009 and 661/2009 are construed as
    references to this Regulation. -/
def referenceRedirected (_r : OldRegulation) : Bool := true

/-- Art. 19: publication in OJ L 325 of 16 December 2019. -/
def published : Date := ⟨2019, 12, 16⟩

/-- Art. 19, first paragraph: entry into force on 5 January 2020. -/
def entryIntoForce : Date := ⟨2020, 1, 5⟩

/-- Art. 19, first paragraph: the twentieth day following publication. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 19, third paragraph: provisions that apply from 5 January 2020. -/
def earlyProvisions : List String :=
  ["4(3)", "4(6)", "4(7)", "5(4)", "6(6)", "7(6)", "8(3)", "9(7)", "10(3)", "11(2)", "12", "13"]

/-- Art. 19, second and third paragraphs: date from which a provision applies. -/
def appliesFrom (provision : String) : Date :=
  if provision ∈ earlyProvisions then entryIntoForce else applicationDate

/-- Art. 19 and Art. 15(1): the old approvals stay valid until the day before application. -/
theorem cutoff_before_application :
    oldApprovalCutoff.addDays 1 = applicationDate := by decide

/-- Art. 19: entry into force precedes application; Art. 12(2): the delegation starts on entry
    into force. -/
theorem dates_in_order :
    entryIntoForce.toDays < applicationDate.toDays ∧ delegationStart = entryIntoForce := by
  decide

end EuLaw.Transport.VehicleGeneralSafety
