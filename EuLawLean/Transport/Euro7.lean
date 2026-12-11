import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Regulation (EU) 2024/1257: Euro 7 emission type-approval and battery durability

Source: Regulation (EU) 2024/1257 of the European Parliament and of the Council of 24 April 2024
on type-approval of motor vehicles and engines and of systems, components and separate technical
units intended for such vehicles, with respect to their emissions and battery durability
(Euro 7), amending Regulation (EU) 2018/858 and repealing Regulations (EC) No 715/2007 and (EC)
No 595/2009, Commission Regulation (EU) No 582/2011, Commission Regulation (EU) 2017/1151,
Commission Regulation (EU) 2017/2400 and Commission Implementing Regulation (EU) 2022/1362,
OJ L, 2024/1257, 8.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1257/oj>, CELEX 32024R1257.

Version used: the consolidated text 02024R1257-20260923, retrieved from CELLAR, which includes
Commission Delegated Regulation (EU) 2026/1216 of 9 June 2026 (M1, OJ L, 2026/1216, 13.8.2026)
and Commission Delegated Regulation (EU) 2026/1214 of 9 June 2026 (M2, OJ L, 2026/1214,
3.9.2026). The amendment markers of the consolidated text show changes only in Annex IV,
Table 2 (durability multipliers, M1) and Annex III, Table 4 (brake particle test conditions,
UN Regulation No 179, M2). CELLAR records no later amending act. The consolidated text does not
reproduce the recitals. Pending proposals were not checked against their text; none is modelled.

No module for Regulation (EC) No 715/2007 exists on `main`; the vehicle categories are those of
Art. 4 of Regulation (EU) 2018/858, reused from `InternalMarket.VehicleTypeApproval`, which also
already models Art. 84 of Regulation 2018/858 as amended by Art. 19 of this Regulation.

## Units

Pollutant masses in micrograms (µg) per km (light duty) or per kWh (heavy duty), so that the
4,5 mg of PM and the 1,2 durability multiplier stay exact; particle numbers in particles per km
or per kWh; battery state of health in basis points (80 % = 8 000); distances in km (Art. 5(1):
metres); vehicle age in completed months; masses in kg.

## Checked figures and rules

* Art. 2: scope M1, M2, M3, N1, N2, N3 and trailers O3, O4 (categories of Art. 4 of Regulation
  2018/858), their systems, components and separate technical units, and C1, C2 and C3 tyres of
  UN Regulation No 117 except ice grip tyres.
* Art. 3(48): small-volume manufacturer, fewer than 10 000 M1, 22 000 N1, 450 M2 and M3
  combined or 6 000 N2 and N3 combined registered in the Union each calendar year, and (a) not in
  a group, (b) in a group below the same figures, or (c) in a group but with its own production
  facilities and own design centre. Art. 3(49): ultra-small-volume manufacturer, fewer than
  1 000 M1 or 1 000 N1 registered in the previous calendar year. Art. 3(8): gaseous pollutants.
* Art. 4(2): compliant vehicles are designated "Euro 7". Art. 4(6): the seven items of
  equipment (OBD, OBM, OBFCM, SOH monitor, excess-emissions and low-reagent driver warning,
  off-board communication) for M and N vehicles.
* Art. 5: "Euro 7G" (geofencing; warning and stop if not charged within 5 km), "Euro 7ext"
  (N2 between 3,5 and 5 t from an N1 type, approved on N1 requirements), "Euro 7Gext".
* Art. 6(1), (5): emission limits for the lifetime of Annex IV, Table 1; gaseous pollutant
  limits multiplied by the durability multiplier of Annex IV, Table 2 in the additional
  lifetime. Art. 6(6)(a): OBM monitors NOx, NH3 and PM (M2, M3, N2, N3) or NOx and PM (M1, N1)
  and detects exceedances of at least 2,5 times the limit.
* Art. 7(2): subjects of the declaration of compliance, plus geofencing where selected.
* Art. 8(1): small-volume manufacturers may replace the tests with declarations, no conformity
  of production tests; Art. 4(6)(b), (c) and (e) do not apply to them for M1 or N1.
  Art. 8(2): ultra-small-volume manufacturers demonstrate compliance on road or in laboratory
  tests based on real-driving cycles.
* Art. 9(1), (2): with a type-approved engine the vehicle manufacturer is responsible for the
  emission type-approval; the engine manufacturer can be made responsible for in-service
  conformity (installation per its specifications and prior agreement); CO2 stays with the
  vehicle manufacturer.
* Art. 10(3) to (10) and Art. 21: new types of M1 and N1 from 29 November 2026, all new M1 and
  N1 from 29 November 2027; new types of M2, M3, N2, N3, O3 and O4 from 29 May 2028, all new
  ones from 29 May 2029; buses with a 100 % zero-emission target from the 2030 reporting period
  and a valid approval under Regulation 595/2009 may be registered until 31 December 2029;
  small-volume manufacturers from 1 July 2030 (M1, N1) and 1 July 2031 (M2, M3, N2, N3).
* Art. 11(1), (2): systems, components and separate technical units for Euro 7 vehicles from
  29 November 2026 (M1, N1) and 29 May 2028 (M2, M3, N2, N3, O3, O4). Art. 11(3): replacement
  pollution control systems, from 28 May 2024 (Art. 21). Art. 11(4) to (6): tyres, new types
  only compliant from 1 July 2028 (C1), 1 April 2030 (C2), 1 April 2032 (C3); placing on the
  market of non-compliant tyres prohibited from 1 July 2030, 1 April 2032, 1 April 2034; making
  available allowed until 30 June 2032, 31 March 2034, 31 March 2036.
* Art. 12(1): economic and independent operators shall not tamper.
* Art. 13(1) and Art. 14(2): Tables 1, 3, 5, 7, 9 and 11 of Annex V are performed by
  manufacturers, Tables 2, 4, 6, 8, 10 and 12 by national authorities, the Commission and
  recognised third parties.
* Art. 14(8), (9): implementing acts by 29 May 2025 (M1, N1) and 29 November 2026 (M2, M3, N2,
  N3, O3, O4).
* Art. 15(2) second subparagraph and Art. 15(3): tyre abrasion, WP.29 deadlines 1 July 2026,
  1 April 2028, 1 April 2030; delegated acts by 1 July 2027, 1 April 2029, 1 April 2031.
* Art. 16(2): delegation for five years from 28 May 2024, report nine months and opposition
  three months before the end; Art. 16(6): objection period of two months, extendable by two.
* Art. 17: Technical Committee - Motor Vehicles, examination procedure (Art. 5 of Regulation
  182/2011).
* Art. 18: Member States inform by 1 September 2030, evaluation report by 1 September 2031,
  heavy-duty durability report by 31 December 2025, battery durability, brake particle and
  formaldehyde reviews by 31 December 2027; Art. 18(4): 10 years or 200 000 km.
* Art. 19: amendment of Art. 84 of Regulation 2018/858 (reused, see above).
* Art. 20: Regulations 715/2007 and 2017/1151 repealed from 1 July 2030; 595/2009, 582/2011,
  2017/2400 and Implementing Regulation 2022/1362 from 1 July 2031.
* Art. 21: entry into force on the twentieth day after publication (8 May 2024), 28 May 2024.
* Annex I, Table 1: M1 and N1 exhaust limits by class and ignition: CO 1 000/500 mg/km (M1,
  N1 class I), 1 810/630 (II), 2 270/740 (III); THC 100, 130, 160 (PI); NMHC 68, 90, 108 (PI);
  NOx 60/80, 75/105, 82/125; THC + NOx 170, 195, 215 (CI); PM 4,5; PN10 6 x 10^11 per km. N1
  classes: I up to 1 280 kg, II up to 1 735 kg, III above (mass in running order).
* Annex I, Table 2: heavy-duty limits per kWh (WHSC/WHTC and RDE): NOx 200/260 mg, PM 8 mg (no RDE figure),
  PN10 6 x 10^11 / 9 x 10^11, CO 1 500/1 950 mg, NMOG 80/105 mg, NH3 60/85 mg, CH4 500/650
  mg, N2O 200/260 mg.
* Annex I, Table 3: evaporative emissions 1,5 g/test for petrol M1 and N1.
* Annex I, Table 4: brake PM10 until 31 December 2029, M1 and N1: PEV 3 mg/km, OVC-HEV,
  NOVC-HEV, FCV/FCHV and ICEV 7 mg/km; N1 class III: PEV 5, others 11. Tables 5 to 7 (2030 to
  2034) and Table 9 (tyre abrasion) carry no figures. Table 8: 3 mg/km from 1 January 2035.
* Annex II, Tables 1 and 2: energy-based minimum performance requirements, M1 80 % up to 5
  years or 100 000 km and 72 % up to 8 years or 160 000 km; N1 75 % and 67 %. The additional
  lifetime column, the range-based rows and Table 3 (heavy duty) carry no figures.
* Annex IV, Table 1: main lifetime 160 000 km or 8 years (M1, N1, M2), 300 000 km or 8 years
  (N2, N3 up to 16 t, M3 up to 7,5 t), 700 000 km or 12 years (N3 over 16 t, M3 over 7,5 t);
  additional lifetime up to 200 000 km or 10 years, 375 000 km or 10 years, 875 000 km or 15
  years. Annex IV, Table 2 (as amended by Delegated Regulation 2026/1216): 1,2 for gaseous
  pollutants in all three groups.

## Assumptions

* Art. 3(48): the thresholds are read per category group (M1; N1; M2 and M3; N2 and N3): a
  manufacturer is small-volume for a group when its registrations of that group are below the
  figure. The literal "or" chain would make every manufacturer small-volume as soon as it
  registers no vehicle of some other group. The same per-group reading is used for Art. 3(49),
  whose count is the previous calendar year, given as a separate input.
* Art. 21 fifth paragraph: for small-volume manufacturers the Regulation applies to both new
  types and all new vehicles from 1 July 2030 (M1, N1) or 1 July 2031 (M2, M3, N2, N3), so the
  refusal of new types under Art. 10(4) and (6) is also deferred to those dates.
* Annex I, Table 8: the flat text gives one figure, 3 mg/km, under three column headings; it
  is read as the M1 and N1 column, all powertrains, the M2/M3 and N2/N3 columns being empty.
* Empty cells (Tables 5 to 7 and 9 of Annex I, the PN rows, the range-based rows and the
  additional lifetime column of Annex II, Annex II Table 3) are modelled as no figure
  (`none`): no limit can be checked until a delegated act under Art. 15(2) fills them.
* Annex II and Annex IV: "whichever comes first" is read as both bounds having to be respected
  (conjunction); band ends are inclusive; age counts completed months from the start of the
  vehicle's life, which the text does not define further.
* Annex II, Tables 1 and 2: the two figures of each row are read in column order (start of life,
  then up to 8 years or 160 000 km).
* Art. 5(1): the vehicle must be stopped once 5 km have been driven since the first warning
  without charging. Art. 5(2): "between 3,5 and 5 tonnes" is read as above 3 500 kg and at most
  5 000 kg maximum mass.
* Art. 10(8): the zero-emission target under Regulation 2019/1242 and the validity of the
  approval under Regulation 595/2009 are inputs.
* Art. 5(2): the approval authority "may grant" the Euro 7ext approval; that discretion is not
  modelled, and `designation` returns ext once the conditions and the request are met.
* Art. 4(6): all seven items are required of every M and N vehicle whatever its powertrain
  (literal reading).
* Art. 6(6)(a): the OBM must detect a value of at least 2,5 times the limit.
* Annex I, Tables 4 to 8: the text does not say which date selects the table (type-approval,
  registration or test); the date given is the date of assessment.

Not modelled: the test procedures and declarations of Annex V, the test conditions of Annex III,
the correlation table of Annex VI, the qualitative duties of Arts. 4(5), (7) to (11), 6(2), (3),
(7), (8), 7(1), (3) to (5), 12(2) and 13(2), and the content of the implementing acts.
-/

namespace EuLaw.Transport.Euro7

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category Actor Infringement penaltyRequired)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Date helpers -/

/-- Helper for Arts. 10, 11 and 21: `d` is on or after `start`. -/
def onOrAfter (d start : Date) : Bool := decide (start.toDays ≤ d.toDays)

/-- Helper for Arts. 10, 11 and Annex I: `d` is on or before `last`. -/
def onOrBefore (d last : Date) : Bool := decide (d.toDays ≤ last.toDays)

/-! ## Art. 2: scope -/

/-- Art. 2: the vehicle categories of Art. 4 of Regulation 2018/858 covered: M1, M2, M3, N1,
    N2, N3, O3 and O4 (not the light trailers O1 and O2). -/
def inScope : Category → Bool
  | .O1 | .O2 => false
  | _ => true

/-- Art. 4(6), Art. 10: motor vehicles of categories M and N. -/
def isMotorVehicle : Category → Bool
  | .M1 | .M2 | .M3 | .N1 | .N2 | .N3 => true
  | _ => false

/-- Art. 10(4), (5) and Art. 21: light-duty vehicles, categories M1 and N1. -/
def isLightDuty : Category → Bool
  | .M1 | .N1 => true
  | _ => false

/-- Art. 10(6), (7) and Art. 21: heavy-duty motor vehicles, categories M2, M3, N2 and N3. -/
def isHeavyDuty : Category → Bool
  | .M2 | .M3 | .N2 | .N3 => true
  | _ => false

/-- Art. 2: tyre classes of UN Regulation No 117. -/
inductive TyreClass where
  /-- Class C1 (passenger car tyres). -/
  | C1
  /-- Class C2 (light commercial vehicle tyres). -/
  | C2
  /-- Class C3 (heavy commercial vehicle tyres). -/
  | C3
  deriving DecidableEq, Repr

/-- Art. 2 and Art. 3(75): a tyre, possibly an ice grip tyre. -/
structure Tyre where
  /-- The class under UN Regulation No 117. -/
  tyreClass : TyreClass
  /-- Art. 3(75): a C1 snow tyre for severe snow conditions also designed for ice. -/
  iceGrip : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(75): only a C1 tyre can be an ice grip tyre. -/
def Tyre.wellFormed (t : Tyre) : Bool := !t.iceGrip || t.tyreClass == .C1

/-- Art. 2: tyres are covered except ice grip tyres. -/
def Tyre.inScope (t : Tyre) : Bool := !t.iceGrip

/-- Art. 2: the scope covers exactly six motor vehicle categories and two trailer categories. -/
theorem inScope_iff (c : Category) : inScope c = true ↔ c ≠ .O1 ∧ c ≠ .O2 := by
  cases c <;> simp [inScope]

/-- Art. 2: every M and N vehicle is in scope. -/
theorem inScope_of_motor (c : Category) (h : isMotorVehicle c = true) : inScope c = true := by
  cases c <;> simp_all [isMotorVehicle, inScope]

/-! ## Art. 3(48), (49): small-volume manufacturers -/

/-- Art. 3(48): the four groups of categories with their own threshold. -/
inductive VolumeClass where
  /-- Category M1. -/
  | m1
  /-- Category N1. -/
  | n1
  /-- Categories M2 and M3 combined. -/
  | m2m3
  /-- Categories N2 and N3 combined. -/
  | n2n3
  deriving DecidableEq, Repr

/-- Art. 3(48): the annual registration threshold of each group (fewer than this number). -/
def VolumeClass.threshold : VolumeClass → Nat
  | .m1 => 10000
  | .n1 => 22000
  | .m2m3 => 450
  | .n2n3 => 6000

/-- Art. 3(48): the group of a motor vehicle category; trailers have none. -/
def volumeClass : Category → Option VolumeClass
  | .M1 => some .m1
  | .N1 => some .n1
  | .M2 | .M3 => some .m2m3
  | .N2 | .N3 => some .n2n3
  | _ => none

/-- Art. 3(48), (49): registration figures of a manufacturer for one group of categories. -/
structure Producer where
  /-- Art. 3(48): new vehicles of the group registered in the Union each calendar year. -/
  annual : Nat
  /-- Art. 3(48)(b): the total of its group of connected manufacturers, if it is part of one. -/
  group : Option Nat := none
  /-- Art. 3(48)(c): it operates its own production facilities and own design centre. -/
  ownFacilities : Bool := false
  /-- Art. 3(49): new vehicles of the group registered in the previous calendar year. -/
  previousYear : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 3(48): small-volume manufacturer for the group `k` (per-group reading, see
    Assumptions): below the threshold and (a) not in a group, (b) in a group below the threshold,
    or (c) in a group with own production facilities and own design centre. -/
def smallVolume (k : VolumeClass) (p : Producer) : Bool :=
  decide (p.annual < k.threshold) &&
    (match p.group with
     | none => true
     | some g => decide (g < k.threshold) || p.ownFacilities)

/-- Art. 3(49): ultra-small-volume manufacturer: small-volume and fewer than 1 000 M1 or 1 000 N1
    registered in the previous calendar year. -/
def ultraSmallVolume (k : VolumeClass) (p : Producer) : Bool :=
  smallVolume k p && (k == .m1 || k == .n1) && decide (p.previousYear < 1000)

/-- Art. 3(48): fewer registrations keep a small-volume manufacturer small-volume. -/
theorem smallVolume_of_le (k : VolumeClass) (p : Producer) (n : Nat) (h : n ≤ p.annual)
    (hs : smallVolume k p = true) : smallVolume k { p with annual := n } = true := by
  unfold smallVolume at hs ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hs ⊢
  exact ⟨by omega, hs.2⟩

/-- Art. 3(49): an ultra-small-volume manufacturer is a small-volume manufacturer. -/
theorem ultraSmallVolume_small (k : VolumeClass) (p : Producer)
    (h : ultraSmallVolume k p = true) : smallVolume k p = true := by
  unfold ultraSmallVolume at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 3(49): there are no ultra-small-volume manufacturers of heavy-duty vehicles. -/
theorem ultraSmallVolume_light_only (p : Producer) :
    ultraSmallVolume .m2m3 p = false ∧ ultraSmallVolume .n2n3 p = false := by
  simp [ultraSmallVolume]

/-! ## Art. 4(6) and Art. 8: equipment and small-volume manufacturers -/

/-- Art. 4(6): the equipment M and N vehicles must be designed with. -/
inductive Equipment where
  /-- Art. 4(6)(a): OBD system. -/
  | obd
  /-- Art. 4(6)(b): OBM system. -/
  | obm
  /-- Art. 4(6)(c): OBFCM device. -/
  | obfcm
  /-- Art. 4(6)(d): state-of-health monitor of the traction battery. -/
  | sohMonitor
  /-- Art. 4(6)(e): excess exhaust emissions driver warning system. -/
  | excessEmissionsWarning
  /-- Art. 4(6)(f): low-reagent driver warning system. -/
  | lowReagentWarning
  /-- Art. 4(6)(g): off-board communication devices. -/
  | offBoardCommunication
  deriving DecidableEq, Repr

/-- Art. 8(1) second subparagraph: Art. 4(6)(b), (c) and (e) do not apply to small-volume
    manufacturers of M1 or N1. -/
def Equipment.svmExempt : Equipment → Bool
  | .obm | .obfcm | .excessEmissionsWarning => true
  | _ => false

/-- Art. 4(6) with Art. 8(1): whether a vehicle of category `c` built by a manufacturer that is
    (`svm = true`) or is not small-volume must carry the equipment `e`. -/
def equipmentRequired (c : Category) (svm : Bool) (e : Equipment) : Bool :=
  isMotorVehicle c && !(svm && isLightDuty c && e.svmExempt)

/-- Art. 4(6)(a), (d), (f), (g): never exempted for an M or N vehicle. -/
theorem equipmentRequired_core (c : Category) (svm : Bool) (h : isMotorVehicle c = true)
    (e : Equipment) (he : e.svmExempt = false) : equipmentRequired c svm e = true := by
  simp [equipmentRequired, h, he]

/-- Art. 8(1): the exemption does not reach heavy-duty small-volume manufacturers. -/
theorem equipmentRequired_heavy (c : Category) (h : isHeavyDuty c = true) (e : Equipment) :
    equipmentRequired c true e = true := by
  cases c <;> simp_all [isHeavyDuty, equipmentRequired, isMotorVehicle, isLightDuty]

/-- Art. 8(1) first subparagraph: conformity of production tests are not required of
    small-volume manufacturers. -/
def copTestsRequired (svm : Bool) : Bool := !svm

/-- Art. 8(1) first subparagraph: small-volume manufacturers may substitute the Annex V tests
    with declarations of compliance as regards pollutant emissions. -/
def mayDeclareInsteadOfTests (svm : Bool) : Bool := svm

/-- Art. 8(2): ways of demonstrating compliance with Annex I. -/
inductive Demonstration where
  /-- On-road test. -/
  | onRoad
  /-- Laboratory test based on real-driving cycles. -/
  | labRealDriving
  /-- Laboratory test on another cycle. -/
  | labOther
  deriving DecidableEq, Repr

/-- Art. 8(2): an ultra-small-volume manufacturer's demonstration for in-service conformity and
    market surveillance is acceptable on road or in laboratory on real-driving cycles. -/
def usvmDemonstrationAccepted : Demonstration → Bool
  | .onRoad | .labRealDriving => true
  | .labOther => false

/-! ## Art. 5: designations -/

/-- Art. 4(2) and Art. 5: the designations of compliant vehicles. -/
inductive Designation where
  /-- Art. 4(2). -/
  | euro7
  /-- Art. 5(1): geofencing. -/
  | euro7G
  /-- Art. 5(2): N2 approved on N1 requirements. -/
  | euro7ext
  /-- Art. 5(3): both. -/
  | euro7Gext
  deriving DecidableEq, Repr

/-- Art. 5: facts relevant to the optional designations. -/
structure DesignationFacts where
  /-- Category under Art. 4 of Regulation 2018/858. -/
  category : Category
  /-- Maximum mass in kg. -/
  maxMassKg : Nat
  /-- Art. 5(1): internal combustion engine with geofencing technologies. -/
  geofencing : Bool := false
  /-- Art. 5(2): originating from a type of vehicle of category N1. -/
  fromN1Type : Bool := false
  /-- Art. 5(2): meets the requirements for a type of vehicle of category N1. -/
  meetsN1Requirements : Bool := false
  /-- Art. 5(2): the manufacturer requests it. -/
  requestedExt : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2): conditions for the "Euro 7ext" designation (N2 between 3,5 and 5 t). -/
def extEligible (f : DesignationFacts) : Bool :=
  f.category == .N2 && decide (3500 < f.maxMassKg) && decide (f.maxMassKg ≤ 5000) &&
    f.fromN1Type && f.meetsN1Requirements && f.requestedExt

/-- Art. 4(2) and Art. 5(1) to (3): the designation of a compliant vehicle. -/
def designation (f : DesignationFacts) : Designation :=
  match f.geofencing, extEligible f with
  | true, true => .euro7Gext
  | true, false => .euro7G
  | false, true => .euro7ext
  | false, false => .euro7

/-- Art. 5(2): a vehicle over 5 t is never "ext". -/
theorem not_ext_over_5t (f : DesignationFacts) (h : 5000 < f.maxMassKg) :
    extEligible f = false := by
  unfold extEligible
  have : decide (f.maxMassKg ≤ 5000) = false := by simp; omega
  simp [this]

/-- Art. 5(1): the geofencing warning system must stop the vehicle once 5 km (5 000 m) have
    been driven in zero-emission mode in the geofencing area since the first warning without
    charging. -/
def geofenceMustStop (metresSinceWarning : Nat) (charged : Bool) : Bool :=
  !charged && decide (5000 ≤ metresSinceWarning)

/-- Art. 5(1): once stopping is due, it stays due as the vehicle goes on. -/
theorem geofenceMustStop_mono {a b : Nat} (h : a ≤ b) (c : Bool)
    (hs : geofenceMustStop a c = true) : geofenceMustStop b c = true := by
  unfold geofenceMustStop at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨hs.1, by omega⟩

/-! ## Art. 6(6)(a): OBM -/

/-- Art. 6(6)(a): pollutants monitored by the OBM system. -/
inductive ObmPollutant where
  /-- NOx. -/
  | nox
  /-- NH3. -/
  | nh3
  /-- PM. -/
  | pm
  deriving DecidableEq, Repr

/-- Art. 6(6)(a): NOx, NH3 and PM for M2, M3, N2 and N3; NOx and PM for M1 and N1. -/
def obmMonitors (c : Category) (p : ObmPollutant) : Bool :=
  isHeavyDuty c || (isLightDuty c && p != .nh3)

/-- Art. 6(6)(a): the OBM must detect an exceedance of at least 2,5 times the limit. -/
def obmMustDetect (limit measured : Nat) : Bool := decide (5 * limit ≤ 2 * measured)

/-- Art. 6(6)(a): a higher measured value is a fortiori to be detected. -/
theorem obmMustDetect_mono (l : Nat) {a b : Nat} (h : a ≤ b) (hd : obmMustDetect l a = true) :
    obmMustDetect l b = true := by
  unfold obmMustDetect at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 6(6)(a): an emission at twice the limit need not be detected. -/
theorem obm_twice_not_required : obmMustDetect 60000 120000 = false := by decide

/-! ## Annex I, Table 1: M1 and N1 exhaust limits -/

/-- Annex I, Table 1: positive ignition (PI) or compression ignition (CI). -/
inductive Ignition where
  /-- PI. -/
  | positive
  /-- CI. -/
  | compression
  deriving DecidableEq, Repr

/-- Annex I, Table 1: the rows of the table. -/
inductive LightClass where
  /-- M1. -/
  | m1
  /-- N1, class I: mass in running order up to 1 280 kg. -/
  | n1I
  /-- N1, class II: above 1 280 kg up to 1 735 kg. -/
  | n1II
  /-- N1, class III: above 1 735 kg. -/
  | n1III
  deriving DecidableEq, Repr

/-- Annex I, Table 1: N1 class from the mass in running order. -/
def n1Class (mroKg : Nat) : LightClass :=
  if mroKg ≤ 1280 then .n1I else if mroKg ≤ 1735 then .n1II else .n1III

/-- Annex I, Table 1: the row of an M1 or N1 vehicle; none for other categories. -/
def lightClass (c : Category) (mroKg : Nat) : Option LightClass :=
  match c with
  | .M1 => some .m1
  | .N1 => some (n1Class mroKg)
  | _ => none

/-- Annex I, Table 1: the mass-based pollutants (L1 to L5). -/
inductive LightPollutant where
  /-- L1: CO. -/
  | co
  /-- L2: THC. -/
  | thc
  /-- L3: NMHC. -/
  | nmhc
  /-- L4: NOx. -/
  | nox
  /-- L2 + L4: THC + NOx. -/
  | thcNox
  /-- L5: PM. -/
  | pm
  deriving DecidableEq, Repr

/-- Art. 3(8), Art. 6(5): gaseous pollutants (all but particulate matter). -/
def LightPollutant.gaseous : LightPollutant → Bool
  | .pm => false
  | _ => true

/-- Annex I, Table 1: the (PI, CI) limits of M1 and N1 class I, in µg/km. -/
def classIRow : LightPollutant → Option Nat × Option Nat
  | .co => (some 1000000, some 500000)
  | .thc => (some 100000, none)
  | .nmhc => (some 68000, none)
  | .nox => (some 60000, some 80000)
  | .thcNox => (none, some 170000)
  | .pm => (some 4500, some 4500)

/-- Annex I, Table 1: the (PI, CI) limits of every row, in µg/km. -/
def lightRow : LightClass → LightPollutant → Option Nat × Option Nat
  | .m1, p | .n1I, p => classIRow p
  | .n1II, .co => (some 1810000, some 630000)
  | .n1II, .thc => (some 130000, none)
  | .n1II, .nmhc => (some 90000, none)
  | .n1II, .nox => (some 75000, some 105000)
  | .n1II, .thcNox => (none, some 195000)
  | .n1II, .pm => (some 4500, some 4500)
  | .n1III, .co => (some 2270000, some 740000)
  | .n1III, .thc => (some 160000, none)
  | .n1III, .nmhc => (some 108000, none)
  | .n1III, .nox => (some 82000, some 125000)
  | .n1III, .thcNox => (none, some 215000)
  | .n1III, .pm => (some 4500, some 4500)

/-- Annex I, Table 1: the limit in µg/km, none where the table shows a dash. -/
def lightLimit (k : LightClass) (i : Ignition) (p : LightPollutant) : Option Nat :=
  match i with
  | .positive => (lightRow k p).1
  | .compression => (lightRow k p).2

/-- Annex I, Table 1: PN10 limit, 6 x 10^11 particles per km, for every row and ignition. -/
def lightPN10Limit : Nat := 600000000000

/-- Annex I, Table 1: M1 and N1 class I share the same limits. -/
theorem lightLimit_m1_eq_n1I (i : Ignition) (p : LightPollutant) :
    lightLimit .m1 i p = lightLimit .n1I i p := rfl

/-- Annex I, Table 1: heavier N1 classes never have stricter limits (class I to class III). -/
theorem lightLimit_n1I_le_n1III (i : Ignition) (p : LightPollutant) (a b : Nat)
    (ha : lightLimit .n1I i p = some a) (hb : lightLimit .n1III i p = some b) : a ≤ b := by
  cases i <;> cases p <;> simp [lightLimit, lightRow, classIRow] at ha hb <;> omega

/-- Annex I, Table 1: the NOx limit is stricter for PI than for CI in every row. -/
theorem nox_pi_lt_ci (k : LightClass) (a b : Nat) (ha : lightLimit k .positive .nox = some a)
    (hb : lightLimit k .compression .nox = some b) : a < b := by
  cases k <;> simp [lightLimit, lightRow, classIRow] at ha hb <;> omega

/-- Annex I, Table 3: evaporative emission limit for petrol M1 and N1, 1,5 g per test, in mg. -/
def evaporativeLimitMg : Nat := 1500

/-! ## Annex I, Table 2: M2, M3, N2 and N3 exhaust limits -/

/-- Annex I, Table 2: the two kinds of test. -/
inductive HeavyTest where
  /-- WHSC (CI) and WHTC (CI and PI). -/
  | lab
  /-- Real driving emissions. -/
  | rde
  deriving DecidableEq, Repr

/-- Annex I, Table 2: the mass-based pollutants. -/
inductive HeavyPollutant where
  /-- NOx. -/
  | nox
  /-- PM. -/
  | pm
  /-- CO. -/
  | co
  /-- NMOG. -/
  | nmog
  /-- NH3. -/
  | nh3
  /-- CH4. -/
  | ch4
  /-- N2O. -/
  | n2o
  deriving DecidableEq, Repr

/-- Art. 3(8), Art. 6(5): gaseous pollutants (all but particulate matter). -/
def HeavyPollutant.gaseous : HeavyPollutant → Bool
  | .pm => false
  | _ => true

/-- Annex I, Table 2: the limit in µg/kWh; none for PM in RDE. -/
def heavyLimit : HeavyPollutant → HeavyTest → Option Nat
  | .nox, .lab => some 200000
  | .nox, .rde => some 260000
  | .pm, .lab => some 8000
  | .pm, .rde => none
  | .co, .lab => some 1500000
  | .co, .rde => some 1950000
  | .nmog, .lab => some 80000
  | .nmog, .rde => some 105000
  | .nh3, .lab => some 60000
  | .nh3, .rde => some 85000
  | .ch4, .lab => some 500000
  | .ch4, .rde => some 650000
  | .n2o, .lab => some 200000
  | .n2o, .rde => some 260000

/-- Annex I, Table 2: PN10 limit per kWh. -/
def heavyPN10Limit : HeavyTest → Nat
  | .lab => 600000000000
  | .rde => 900000000000

/-- Annex I, Table 2: the RDE limit is never stricter than the laboratory limit. -/
theorem heavy_rde_ge_lab (p : HeavyPollutant) (a b : Nat) (ha : heavyLimit p .lab = some a)
    (hb : heavyLimit p .rde = some b) : a ≤ b := by
  cases p <;> simp [heavyLimit] at ha hb <;> omega

/-! ## Annex I, Tables 4 to 8: brake particle emissions -/

/-- Annex I, Tables 4 to 8: powertrain technologies. -/
inductive Powertrain where
  /-- Art. 3(51): pure electric vehicle. -/
  | pev
  /-- Art. 3(57): off-vehicle charging hybrid electric vehicle. -/
  | ovcHev
  /-- Art. 3(58): not off-vehicle charging hybrid electric vehicle. -/
  | novcHev
  /-- Art. 3(53), (54): fuel cell or fuel cell hybrid vehicle. -/
  | fcv
  /-- Art. 3(50): pure internal combustion engine vehicle. -/
  | icev
  deriving DecidableEq, Repr

/-- Annex I, Table 4: last day of application, 31 December 2029. -/
def brakeTable4End : Date := ⟨2029, 12, 31⟩

/-- Annex I, Table 8: first day of application, 1 January 2035. -/
def brakeTable8Start : Date := ⟨2035, 1, 1⟩

/-- Annex I, Tables 4 to 8: brake PM10 limit in µg/km per vehicle for an M1 or N1 row on date
    `d`; none from 2030 to 2034, where Tables 5 to 7 carry no figures. -/
def brakePM10Limit (k : LightClass) (p : Powertrain) (d : Date) : Option Nat :=
  if onOrBefore d brakeTable4End then
    match k, p with
    | .n1III, .pev => some 5000
    | .n1III, _ => some 11000
    | _, .pev => some 3000
    | _, _ => some 7000
  else if onOrAfter d brakeTable8Start then some 3000
  else none

/-- Annex I, Tables 4 to 8: the brake limit for any vehicle; none for M2, M3, N2 and N3, whose
    columns carry no figures. -/
def brakeLimitFor (c : Category) (mroKg : Nat) (p : Powertrain) (d : Date) : Option Nat :=
  match lightClass c mroKg with
  | some k => brakePM10Limit k p d
  | none => none

/-- Annex I, Tables 5 to 7: no brake figure can be checked in the years 2030 to 2034. -/
theorem brake_gap (k : LightClass) (p : Powertrain) : brakePM10Limit k p ⟨2032, 6, 1⟩ = none := by
  cases k <;> cases p <;> decide

/-- Annex I, Tables 4 and 8: the 2035 limit is never above the limit applying until 2029. -/
theorem brake_2035_le_2029 (k : LightClass) (p : Powertrain) :
    (brakePM10Limit k p brakeTable8Start).getD 0 ≤ (brakePM10Limit k p brakeTable4End).getD 0 := by
  cases k <;> cases p <;> decide

/-- Annex I, Table 4: pure electric vehicles already meet 3 mg/km for M1 until 2029. -/
theorem brake_pev_m1 : brakePM10Limit .m1 .pev brakeTable4End = some 3000 := by decide

/-! ## Annex IV: lifetime and durability multipliers -/

/-- Annex IV, Table 1: the three columns. -/
inductive LifetimeGroup where
  /-- M1, N1 and M2. -/
  | light
  /-- N2, N3 up to 16 t and M3 up to 7,5 t maximum mass. -/
  | medium
  /-- N3 over 16 t and M3 over 7,5 t maximum mass. -/
  | heavy
  deriving DecidableEq, Repr

/-- Annex IV, Table 1: the column of a vehicle; none for trailers. -/
def lifetimeGroup (c : Category) (maxMassKg : Nat) : Option LifetimeGroup :=
  match c with
  | .M1 | .N1 | .M2 => some .light
  | .N2 => some .medium
  | .N3 => if maxMassKg ≤ 16000 then some .medium else some .heavy
  | .M3 => if maxMassKg ≤ 7500 then some .medium else some .heavy
  | _ => none

/-- Annex IV, Table 1: main lifetime distance in km. -/
def LifetimeGroup.mainKm : LifetimeGroup → Nat
  | .light => 160000
  | .medium => 300000
  | .heavy => 700000

/-- Annex IV, Table 1: main lifetime in years. -/
def LifetimeGroup.mainYears : LifetimeGroup → Nat
  | .light => 8
  | .medium => 8
  | .heavy => 12

/-- Annex IV, Table 1: end of the additional lifetime in km. -/
def LifetimeGroup.additionalKm : LifetimeGroup → Nat
  | .light => 200000
  | .medium => 375000
  | .heavy => 875000

/-- Annex IV, Table 1: end of the additional lifetime in years. -/
def LifetimeGroup.additionalYears : LifetimeGroup → Nat
  | .light => 10
  | .medium => 10
  | .heavy => 15

/-- Annex IV, Table 1: main lifetime, additional lifetime, or beyond the lifetime. -/
inductive LifeStage where
  /-- Main lifetime. -/
  | main
  /-- Additional lifetime. -/
  | additional
  /-- After the additional lifetime. -/
  | beyond
  deriving DecidableEq, Repr

/-- Annex IV, Table 1: the stage of a vehicle with `km` driven and `ageMonths` of age;
    "whichever comes first" means both bounds must be respected. -/
def lifeStage (g : LifetimeGroup) (km ageMonths : Nat) : LifeStage :=
  if km ≤ g.mainKm ∧ ageMonths ≤ 12 * g.mainYears then .main
  else if km ≤ g.additionalKm ∧ ageMonths ≤ 12 * g.additionalYears then .additional
  else .beyond

/-- Annex IV, Table 1: the additional lifetime extends the main lifetime in both respects. -/
theorem main_le_additional (g : LifetimeGroup) :
    g.mainKm < g.additionalKm ∧ g.mainYears < g.additionalYears := by
  cases g <;> decide

/-- Annex IV, Table 1: a vehicle younger and less driven than one in its main lifetime is also
    in its main lifetime. -/
theorem lifeStage_main_antitone (g : LifetimeGroup) {k₁ k₂ a₁ a₂ : Nat} (hk : k₁ ≤ k₂)
    (ha : a₁ ≤ a₂) (h : lifeStage g k₂ a₂ = .main) : lifeStage g k₁ a₁ = .main := by
  unfold lifeStage at h ⊢
  split at h
  · rename_i h2
    obtain ⟨hk2, ha2⟩ := h2
    split
    · rfl
    · rename_i h3
      exact absurd ⟨by omega, by omega⟩ h3
  · split at h <;> contradiction

/-- Annex IV, Table 2 (as amended by Delegated Regulation 2026/1216): durability multiplier 1,2
    for gaseous pollutants, in tenths, for all three groups. -/
def durabilityMultiplierTenths (_g : LifetimeGroup) : Nat := 12

/-- Art. 6(5): the limit applying at a stage: gaseous pollutant limits are multiplied by the
    durability multiplier in the additional lifetime. -/
def adjustedLimit (g : LifetimeGroup) (s : LifeStage) (gaseous : Bool) (limit : Nat) : Nat :=
  if s = .additional ∧ gaseous = true then limit * durabilityMultiplierTenths g / 10 else limit

/-- Art. 6(5): the multiplier never makes a limit stricter. -/
theorem le_adjustedLimit (g : LifetimeGroup) (s : LifeStage) (gas : Bool) (l : Nat) :
    l ≤ adjustedLimit g s gas l := by
  unfold adjustedLimit durabilityMultiplierTenths
  split <;> omega

/-- Art. 6(5): limits for particulate matter and particle number are not adjusted. -/
theorem adjustedLimit_nonGaseous (g : LifetimeGroup) (s : LifeStage) (l : Nat) :
    adjustedLimit g s false l = l := by
  simp [adjustedLimit]

/-- Art. 6(5): in the main lifetime the limits apply unadjusted. -/
theorem adjustedLimit_main (g : LifetimeGroup) (gas : Bool) (l : Nat) :
    adjustedLimit g .main gas l = l := by
  simp [adjustedLimit]

/-- Art. 4(2), Art. 6(1), (5) and Annex I, Table 1: whether a measured value (µg/km) of an M1
    or N1 vehicle complies at a given stage of its life; no limit applies beyond the lifetime or
    where the table shows a dash. -/
def lightCompliant (k : LightClass) (i : Ignition) (p : LightPollutant) (s : LifeStage)
    (measured : Nat) : Bool :=
  match s, lightLimit k i p with
  | .beyond, _ => true
  | _, none => true
  | s, some l => decide (measured ≤ adjustedLimit .light s p.gaseous l)

/-- Art. 6(1), (5) and Annex I, Table 2: the same for heavy-duty vehicles (µg/kWh). -/
def heavyCompliant (g : LifetimeGroup) (p : HeavyPollutant) (t : HeavyTest) (s : LifeStage)
    (measured : Nat) : Bool :=
  match s, heavyLimit p t with
  | .beyond, _ => true
  | _, none => true
  | s, some l => decide (measured ≤ adjustedLimit g s p.gaseous l)

/-! ## Annex II: battery durability -/

/-- Annex II, Tables 1 and 2: the age and mileage bands of the minimum performance
    requirements. -/
inductive BatteryBand where
  /-- Start of life to 5 years or 100 000 km. -/
  | startOfLife
  /-- Up to 8 years or 160 000 km (the main lifetime of Annex IV). -/
  | middle
  /-- Up to the additional lifetime of Annex IV. -/
  | additional
  /-- After the additional lifetime. -/
  | beyond
  deriving DecidableEq, Repr

/-- Annex II, Tables 1 and 2: the band of an M1 or N1 vehicle ("whichever comes first"). -/
def batteryBand (ageMonths km : Nat) : BatteryBand :=
  if ageMonths ≤ 60 ∧ km ≤ 100000 then .startOfLife
  else match lifeStage .light km ageMonths with
    | .main => .middle
    | .additional => .additional
    | .beyond => .beyond

/-- Annex II, Tables 1 and 2: energy-based minimum performance requirement in basis points of
    the certified value; none where the table carries no figure. -/
def batteryMPR (c : Category) (p : Powertrain) (b : BatteryBand) : Option Nat :=
  match c, p, b with
  | .M1, .ovcHev, .startOfLife | .M1, .pev, .startOfLife => some 8000
  | .M1, .ovcHev, .middle | .M1, .pev, .middle => some 7200
  | .N1, .ovcHev, .startOfLife | .N1, .pev, .startOfLife => some 7500
  | .N1, .ovcHev, .middle | .N1, .pev, .middle => some 6700
  | _, _, _ => none

/-- Art. 6(1) and Annex II: whether a measured state of health (basis points) complies. -/
def batteryCompliant (c : Category) (p : Powertrain) (ageMonths km sohBp : Nat) : Bool :=
  match batteryMPR c p (batteryBand ageMonths km) with
  | some m => decide (m ≤ sohBp)
  | none => true

/-- Annex II: the requirement falls between the two bands, for each category and powertrain. -/
theorem batteryMPR_decreasing (c : Category) (p : Powertrain) (a b : Nat)
    (ha : batteryMPR c p .startOfLife = some a) (hb : batteryMPR c p .middle = some b) :
    b < a := by
  cases c <;> cases p <;> simp [batteryMPR] at ha hb <;> omega

/-- Annex II: N1 requirements are lower than M1 requirements. -/
theorem batteryMPR_n1_lt_m1 (p : Powertrain) (b : BatteryBand) (x y : Nat)
    (hn : batteryMPR .N1 p b = some x) (hm : batteryMPR .M1 p b = some y) : x < y := by
  cases p <;> cases b <;> simp [batteryMPR] at hn hm <;> omega

/-- Annex II: no requirement applies to pure ICE vehicles. -/
theorem batteryMPR_icev (c : Category) (b : BatteryBand) : batteryMPR c .icev b = none := by
  cases c <;> cases b <;> rfl

/-! ## Arts. 10, 11 and 21: application dates -/

/-- Art. 21 first paragraph: publication in the Official Journal, 8 May 2024. -/
def published : Date := ⟨2024, 5, 8⟩

/-- Art. 21 first paragraph: entry into force, 28 May 2024; Art. 11(3) applies from then. -/
def inForce : Date := ⟨2024, 5, 28⟩

/-- Art. 21 first paragraph: the twentieth day following publication. -/
theorem art21_inForce : entryIntoForce published none = inForce := by decide

/-- Art. 10(4), Art. 11(1), Art. 21 second paragraph: new types of M1 and N1. -/
def newTypesLight : Date := ⟨2026, 11, 29⟩
/-- Art. 10(5), Art. 21 second paragraph: all new M1 and N1. -/
def allNewLight : Date := ⟨2027, 11, 29⟩
/-- Art. 10(6), Art. 11(2), Art. 21 third paragraph: new types of M2, M3, N2, N3, O3, O4. -/
def newTypesHeavy : Date := ⟨2028, 5, 29⟩
/-- Art. 10(7), Art. 21 third paragraph: all new M2, M3, N2, N3, O3, O4. -/
def allNewHeavy : Date := ⟨2029, 5, 29⟩
/-- Art. 10(9), Art. 21 fifth paragraph: M1 and N1 of small-volume manufacturers. -/
def svmLight : Date := ⟨2030, 7, 1⟩
/-- Art. 10(10), Art. 21 fifth paragraph: M2, M3, N2, N3 of small-volume manufacturers. -/
def svmHeavy : Date := ⟨2031, 7, 1⟩
/-- Art. 10(8): last day of the bus derogation, 31 December 2029. -/
def busDerogationEnd : Date := ⟨2029, 12, 31⟩

/-- Art. 21: the two stages of application. -/
inductive Stage where
  /-- New types (refusal of type-approval). -/
  | newTypes
  /-- All new vehicles (registration, sale, entry into service). -/
  | allNew
  deriving DecidableEq, Repr

/-- Art. 10(4) to (7), (9), (10) and Art. 21: the date from which a stage applies to a category,
    for a manufacturer that is (`svm = true`) or is not small-volume; none outside the scope. -/
def applicationDate (c : Category) (svm : Bool) (st : Stage) : Option Date :=
  match c, st with
  | .M1, st | .N1, st =>
    if svm then some svmLight else
      match st with
      | .newTypes => some newTypesLight
      | .allNew => some allNewLight
  | .M2, st | .M3, st | .N2, st | .N3, st =>
    if svm then some svmHeavy else
      match st with
      | .newTypes => some newTypesHeavy
      | .allNew => some allNewHeavy
  | .O3, .newTypes | .O4, .newTypes => some newTypesHeavy
  | .O3, .allNew | .O4, .allNew => some allNewHeavy
  | _, _ => none

/-- Art. 21: each stage starts later for heavy-duty than for light-duty vehicles, and new types
    come before all new vehicles, which come before small-volume manufacturers. -/
theorem staging_order :
    newTypesLight.toDays < allNewLight.toDays ∧ allNewLight.toDays < newTypesHeavy.toDays ∧
    newTypesHeavy.toDays < allNewHeavy.toDays ∧ allNewHeavy.toDays < svmLight.toDays ∧
    svmLight.toDays < svmHeavy.toDays := by decide

/-- Art. 21: new types are never later than all new vehicles, for every category. -/
theorem newTypes_le_allNew (c : Category) (svm : Bool) (a b : Date)
    (ha : applicationDate c svm .newTypes = some a) (hb : applicationDate c svm .allNew = some b) :
    a.toDays ≤ b.toDays := by
  cases c <;> cases svm <;> simp [applicationDate] at ha hb <;> subst ha <;> subst hb <;> decide

/-- Art. 10(8): the bus derogation, for a new M2 or M3 bus. -/
structure NewVehicle where
  /-- Category under Art. 4 of Regulation 2018/858. -/
  category : Category
  /-- Built by a small-volume manufacturer (Art. 3(48)). -/
  smallVolume : Bool := false
  /-- Complies with this Regulation. -/
  compliesEuro7 : Bool := false
  /-- Art. 10(8): a 100 % zero-emission target from the 2030 reporting period under
      Regulation 2019/1242. -/
  zeroEmissionTarget2030 : Bool := false
  /-- Art. 10(8): a valid emission type-approval under Regulation 595/2009. -/
  valid595Approval : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(8): categories M2 and M3. -/
def isBus : Category → Bool
  | .M2 | .M3 => true
  | _ => false

/-- Art. 10(8): registration of a non-compliant bus remains allowed until 31 December 2029. -/
def busDerogation (v : NewVehicle) (d : Date) : Bool :=
  isBus v.category && v.zeroEmissionTarget2030 && v.valid595Approval &&
    onOrBefore d busDerogationEnd

/-- Art. 10(4), (6): the approval authority must refuse type-approval to a non-compliant new
    type. -/
def mustRefuseNewType (v : NewVehicle) (d : Date) : Bool :=
  match applicationDate v.category v.smallVolume .newTypes with
  | some s => !v.compliesEuro7 && onOrAfter d s
  | none => false

/-- Art. 10(5), (7), (8), (9), (10): certificates of conformity are no longer valid and the
    registration, sale or entry into service of a non-compliant new vehicle is prohibited. -/
def registrationProhibited (v : NewVehicle) (d : Date) : Bool :=
  match applicationDate v.category v.smallVolume .allNew with
  | some s => !v.compliesEuro7 && onOrAfter d s && !busDerogation v d
  | none => false

/-- Art. 10: a compliant vehicle is never refused or prohibited. -/
theorem compliant_never_prohibited (v : NewVehicle) (h : v.compliesEuro7 = true) (d : Date) :
    mustRefuseNewType v d = false ∧ registrationProhibited v d = false := by
  unfold mustRefuseNewType registrationProhibited
  constructor <;> split <;> simp [h]

/-- Art. 10(5), (7) to (10): once prohibited, registration stays prohibited. -/
theorem registrationProhibited_mono (v : NewVehicle) {d₁ d₂ : Date}
    (h : d₁.toDays ≤ d₂.toDays) (hp : registrationProhibited v d₁ = true) :
    registrationProhibited v d₂ = true := by
  unfold registrationProhibited busDerogation onOrAfter onOrBefore at *
  split at hp
  · rename_i s _
    simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq,
      Bool.and_eq_false_iff, decide_eq_false_iff_not] at hp ⊢
    refine ⟨⟨hp.1.1, by omega⟩, ?_⟩
    rcases hp.2 with h1 | h1
    · exact Or.inl h1
    · exact Or.inr (by omega)
  · contradiction

/-- Art. 10(3): on request, approval authorities may not refuse a compliant new type once the
    implementing acts of Art. 14(8) (M1, N1) or Art. 14(9) (M2, M3, N2, N3) are adopted. -/
def earlyApprovalBinding (requested implementingActsAdopted complies : Bool) : Bool :=
  requested && implementingActsAdopted && complies

/-- Art. 11(1), (2): sale or installation of a non-approved system, component or separate
    technical unit intended for a Euro 7 vehicle of category `c` is prohibited. -/
def componentSaleProhibited (c : Category) (typeApproved : Bool) (d : Date) : Bool :=
  !typeApproved &&
    (if isLightDuty c then onOrAfter d newTypesLight
     else if inScope c then onOrAfter d newTypesHeavy else false)

/-- Art. 11(3) with Art. 21 sixth paragraph: replacement pollution control systems must be
    type-approved to be sold or installed, from 28 May 2024. -/
def replacementSystemProhibited (typeApproved : Bool) (d : Date) : Bool :=
  !typeApproved && onOrAfter d inForce

/-! ## Art. 11(4) to (6): tyres -/

/-- Art. 11(4) to (6) and Art. 21 fourth paragraph: from this date only compliant new types of
    tyres are approved. -/
def TyreClass.newTypesFrom : TyreClass → Date
  | .C1 => ⟨2028, 7, 1⟩
  | .C2 => ⟨2030, 4, 1⟩
  | .C3 => ⟨2032, 4, 1⟩

/-- Art. 11(4) to (6) second subparagraphs: placing non-compliant tyres on the market, and
    registering new vehicles fitted with them, is prohibited from this date. -/
def TyreClass.placingBanFrom : TyreClass → Date
  | .C1 => ⟨2030, 7, 1⟩
  | .C2 => ⟨2032, 4, 1⟩
  | .C3 => ⟨2034, 4, 1⟩

/-- Art. 11(4) to (6) third subparagraphs: non-compliant tyres may be made available until this
    date. -/
def TyreClass.sellOffUntil : TyreClass → Date
  | .C1 => ⟨2032, 6, 30⟩
  | .C2 => ⟨2034, 3, 31⟩
  | .C3 => ⟨2036, 3, 31⟩

/-- Art. 11(4) to (6): placing a non-compliant tyre on the market is prohibited. -/
def tyrePlacingProhibited (t : Tyre) (compliant : Bool) (d : Date) : Bool :=
  t.inScope && !compliant && onOrAfter d t.tyreClass.placingBanFrom

/-- Art. 11(4) to (6): a tyre already on the market may be made available. -/
def tyreMayBeMadeAvailable (t : Tyre) (compliant : Bool) (d : Date) : Bool :=
  !t.inScope || compliant || onOrBefore d t.tyreClass.sellOffUntil

/-- Art. 11(4) to (6): for each class, new types, then placing ban, then end of sell-off; the
    sell-off ends two years after the placing ban, less a day. -/
theorem tyre_dates_order (k : TyreClass) :
    k.newTypesFrom.toDays < k.placingBanFrom.toDays ∧
    k.placingBanFrom.toDays < k.sellOffUntil.toDays ∧
    k.sellOffUntil.addDays 1 = k.placingBanFrom.addMonths 24 := by
  cases k <;> decide

/-- Art. 2: an ice grip tyre is never caught by the placing ban. -/
theorem iceGrip_not_banned (compliant : Bool) (d : Date) :
    tyrePlacingProhibited ⟨.C1, true⟩ compliant d = false := by
  simp [tyrePlacingProhibited, Tyre.inScope]

/-! ## Arts. 7, 9, 12 to 14: responsibilities -/

/-- Art. 7(2): subjects of the signed declaration of compliance. -/
inductive DeclarationSubject where
  /-- RDE. -/
  | rde
  /-- CO2 ambient temperature correction. -/
  | co2AmbientCorrection
  /-- OBD and OBM systems. -/
  | obdObm
  /-- Emissions and battery durability. -/
  | durability
  /-- Continuous or periodic regeneration. -/
  | regeneration
  /-- Anti-tampering. -/
  | antiTampering
  /-- Crankcase emissions. -/
  | crankcase
  /-- Use of the geofencing option. -/
  | geofencing
  deriving DecidableEq, Repr

/-- Art. 7(2): a declaration is due on each subject, on geofencing only where that option has
    been selected. -/
def declarationRequired (geofencingSelected : Bool) : DeclarationSubject → Bool
  | .geofencing => geofencingSelected
  | _ => true

/-- Art. 9: the two manufacturers involved with a type-approved engine. -/
inductive Responsible where
  /-- The vehicle manufacturer. -/
  | vehicleManufacturer
  /-- The engine manufacturer. -/
  | engineManufacturer
  deriving DecidableEq, Repr

/-- Art. 9(1): the vehicle manufacturer is responsible for the emission type-approval, engine
    installation included. -/
def typeApprovalResponsible : Responsible := .vehicleManufacturer

/-- Art. 9(1), (2): the engine manufacturer can be made responsible for in-service conformity
    where the installation follows its specifications and there is a prior agreement. -/
def iscResponsible (perEngineSpecs priorAgreement : Bool) : Responsible :=
  if perEngineSpecs && priorAgreement then .engineManufacturer else .vehicleManufacturer

/-- Art. 9(2): the vehicle manufacturer remains responsible for the CO2 determination. -/
def co2Responsible (_perEngineSpecs _priorAgreement : Bool) : Responsible := .vehicleManufacturer

/-- Art. 9(2): vehicle-related type-approval and CoP tests of Annex V, Table 3, are performed by
    the engine manufacturer. -/
def table3TestsBy : Responsible := .engineManufacturer

/-- Art. 12(1): economic operators (manufacturers included) and independent operators shall
    not tamper with vehicles and their systems. -/
def tamperingForbidden : Actor → Bool
  | .technicalService => false
  | _ => true

/-- Art. 13(1) and Art. 14(2): who performs the tests of Annex V. -/
inductive Tester where
  /-- The manufacturer (Tables 1, 3, 5, 7, 9 and 11). -/
  | manufacturer
  /-- National authorities, the Commission and recognised third parties (Tables 2, 4, 6, 8, 10
      and 12). -/
  | authorities
  deriving DecidableEq, Repr

/-- Art. 14(2) second subparagraph: the tester of Table `n` of Annex V (1 to 12). -/
def annexVTester (n : Nat) : Option Tester :=
  if n = 0 ∨ 12 < n then none
  else if n % 2 = 1 then some .manufacturer else some .authorities

/-- Art. 14(8): deadline for the M1 and N1 implementing acts, 29 May 2025. -/
def implementingActsLightBy : Date := ⟨2025, 5, 29⟩

/-- Art. 14(9): deadline for the M2, M3, N2, N3, O3 and O4 implementing acts, 29 November
    2026. -/
def implementingActsHeavyBy : Date := ⟨2026, 11, 29⟩

/-- Art. 14(8), (9) and Art. 21: each deadline falls 18 months before the new types date. -/
theorem implementingActs_18_months :
    implementingActsLightBy.addMonths 18 = newTypesLight ∧
    implementingActsHeavyBy.addMonths 18 = newTypesHeavy := by decide

/-! ## Arts. 15 and 16: delegated acts -/

/-- Art. 15(3): if WP.29 has adopted no uniform provisions on tyre abrasion by this date, the
    Commission develops a measurement method and abrasion limits. -/
def TyreClass.wp29Deadline : TyreClass → Date
  | .C1 => ⟨2026, 7, 1⟩
  | .C2 => ⟨2028, 4, 1⟩
  | .C3 => ⟨2030, 4, 1⟩

/-- Art. 15(2) second subparagraph: deadline for the delegated acts on tyre abrasion limits. -/
def TyreClass.abrasionActBy : TyreClass → Date
  | .C1 => ⟨2027, 7, 1⟩
  | .C2 => ⟨2029, 4, 1⟩
  | .C3 => ⟨2031, 4, 1⟩

/-- Art. 15(3): the Commission's fallback duty is triggered. -/
def abrasionFallback (k : TyreClass) (wp29Adopted : Bool) (d : Date) : Bool :=
  !wp29Adopted && onOrAfter d k.wp29Deadline

/-- Art. 15(2), (3): the delegated act is due 12 months after the WP.29 deadline, and the
    abrasion limits are due before the new types date of Art. 11. -/
theorem abrasion_timeline (k : TyreClass) :
    k.abrasionActBy = k.wp29Deadline.addMonths 12 ∧
    k.abrasionActBy.toDays < k.newTypesFrom.toDays := by
  cases k <;> decide

/-- Art. 16(2): the delegation runs for five years from 28 May 2024. -/
def delegationEnd : Date := inForce.addMonths 60

/-- Art. 16(2): the Commission reports at the latest nine months before the end. -/
def delegationReportBy : Date := inForce.addMonths 51

/-- Art. 16(2): the Parliament or the Council may oppose the extension at the latest three months
    before the end. -/
def oppositionBy : Date := inForce.addMonths 57

/-- Art. 16(2): the dates of the first period. -/
theorem delegation_dates :
    delegationEnd = ⟨2029, 5, 28⟩ ∧ delegationReportBy = ⟨2028, 8, 28⟩ ∧
    oppositionBy = ⟨2029, 2, 28⟩ := by decide

/-- Art. 16(6): objection period in months, extended by two months on request. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 17(2): implementing acts follow the examination procedure of Art. 5 of Regulation
    182/2011 before the Technical Committee - Motor Vehicles. -/
def committeeProcedure : String := "examination procedure, Art. 5 of Regulation (EU) No 182/2011"

/-! ## Arts. 18 to 20: review, amendment of Regulation 2018/858, repeal -/

/-- Art. 18: the review steps. -/
inductive ReviewStep where
  /-- Art. 18(1): Member States inform the Commission. -/
  | memberStatesInform
  /-- Art. 18(2): evaluation report. -/
  | evaluationReport
  /-- Art. 18(3): heavy-duty durability report. -/
  | heavyDutyDurability
  /-- Art. 18(4): battery durability report. -/
  | batteryReport
  /-- Art. 18(5): brake particle emissions report. -/
  | brakeReport
  /-- Art. 18(6): formaldehyde review. -/
  | formaldehydeReview
  deriving DecidableEq, Repr

/-- Art. 18: deadline of each review step. -/
def ReviewStep.deadline : ReviewStep → Date
  | .memberStatesInform => ⟨2030, 9, 1⟩
  | .evaluationReport => ⟨2031, 9, 1⟩
  | .heavyDutyDurability => ⟨2025, 12, 31⟩
  | .batteryReport | .brakeReport | .formaldehydeReview => ⟨2027, 12, 31⟩

/-- Art. 18(1), (2): the evaluation follows the Member States' information by one year. -/
theorem evaluation_after_information :
    ReviewStep.evaluationReport.deadline = ReviewStep.memberStatesInform.deadline.addMonths 12 :=
  by decide

/-- Art. 18(4) second subparagraph and Annex IV, Table 1: the horizon of 10 years or 200 000 km
    to be assessed for batteries is the additional lifetime of M1, N1 and M2. -/
theorem battery_review_horizon :
    LifetimeGroup.light.additionalKm = 200000 ∧ LifetimeGroup.light.additionalYears = 10 :=
  ⟨rfl, rfl⟩

/-- Art. 19 (Art. 84(3a)(c) of Regulation 2018/858): manufacturers omitting the driver warning
    systems are penalised; other economic operators are not caught by that point. -/
theorem art19_missing_warning :
    penaltyRequired .manufacturer .missingDriverWarning = true ∧
    penaltyRequired .economicOperator .missingDriverWarning = false := by decide

/-- Art. 19 (Art. 84(3b) of Regulation 2018/858): independent operators are penalised for
    tampering, in line with Art. 12(1). -/
theorem art19_independent_tampering :
    penaltyRequired .independentOperator .tampering = true ∧
    tamperingForbidden .independentOperator = true := by decide

/-- Art. 20: the acts repealed. -/
inductive RepealedAct where
  /-- Regulation (EC) No 715/2007. -/
  | reg715_2007
  /-- Regulation (EC) No 595/2009. -/
  | reg595_2009
  /-- Regulation (EU) 2017/1151. -/
  | reg2017_1151
  /-- Regulation (EU) No 582/2011. -/
  | reg582_2011
  /-- Regulation (EU) 2017/2400. -/
  | reg2017_2400
  /-- Implementing Regulation (EU) 2022/1362. -/
  | impl2022_1362
  deriving DecidableEq, Repr

/-- Art. 20(1), (2): date from which each act is repealed. -/
def RepealedAct.repealedFrom : RepealedAct → Date
  | .reg715_2007 | .reg2017_1151 => ⟨2030, 7, 1⟩
  | _ => ⟨2031, 7, 1⟩

/-- Art. 20 and Art. 21 fifth paragraph: the light-duty acts are repealed when Euro 7 reaches
    small-volume manufacturers of M1 and N1, the heavy-duty acts when it reaches those of M2, M3,
    N2 and N3. -/
theorem repeal_matches_svm :
    RepealedAct.reg715_2007.repealedFrom = svmLight ∧
    RepealedAct.reg2017_1151.repealedFrom = svmLight ∧
    RepealedAct.reg595_2009.repealedFrom = svmHeavy := ⟨rfl, rfl, rfl⟩

end EuLaw.Transport.Euro7
