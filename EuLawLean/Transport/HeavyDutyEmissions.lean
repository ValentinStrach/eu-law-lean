import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.VehicleTypeApproval
import EuLawLean.Transport.VehicleEmissions
import EuLawLean.Transport.Euro7

/-!
# Regulation (EC) No 595/2009: Euro VI emissions of heavy-duty vehicles and engines

Source: Regulation (EC) No 595/2009 of the European Parliament and of the Council of 18 June 2009
on type-approval of motor vehicles and engines and of systems, components and separate technical
units intended for such vehicles with respect to emissions from heavy duty vehicles (Euro VI)
and amending Regulation (EC) No 715/2007 and Directive 2007/46/EC and repealing Directives
80/1269/EEC, 2005/55/EC and 2005/78/EC, OJ L 188, 18.7.2009, p. 1 (corrigendum OJ L 200,
31.7.2009, p. 52), ELI <http://data.europa.eu/eli/reg/2009/595/oj>, CELEX 32009R0595.

Version used: the consolidated text 02009R0595-20200901, retrieved from CELLAR, which includes
Commission Regulation (EU) No 582/2011 (M1, OJ L 167, 25.6.2011, p. 1), Commission Regulation
(EU) No 133/2014 (M2, OJ L 47, 18.2.2014, p. 1: Annex I as it stands), Regulation (EU) 2018/858
(M3, OJ L 151, 14.6.2018, p. 1: title, Art. 13a, deletion of Art. 6 and of points 11 and 13 of
Art. 3) and Regulation (EU) 2019/1242 (M4, OJ L 198, 25.7.2019, p. 202: Arts. 5a to 5c,
Art. 3(16), Art. 7). CELLAR records no later amending act. The Annex I table was checked cell by
cell against the XHTML of the consolidated text on EUR-Lex (the plain text loses the empty
cells).

Repeal: Regulation (EU) 2024/1257 (Euro 7) repeals this Regulation with effect from
1 July 2031 (its Art. 20(2)); its staging dates for heavy-duty vehicles (new types from
29 May 2028, all new vehicles from 29 May 2029) and the bus derogation of its Art. 10(8)
(registration of buses holding a valid approval under this Regulation until 31 December 2029)
are taken from the module `Transport.Euro7`, which models that Regulation; they were not
re-read in this run. Pending proposals were not checked against their text; none is modelled.

Article 6 (access to vehicle OBD and repair and maintenance information) was deleted by
Regulation 2018/858, which now governs that subject: it is not modelled. Articles 8(3) and 14
still refer to Art. 6(2).

Vehicle categories are those of Art. 4 of Regulation 2018/858, reused from
`InternalMarket.VehicleTypeApproval` (they replaced Annex II to Directive 2007/46/EC, to which
Art. 2 refers). The reference mass and the scope of Regulation 715/2007 are reused from
`Transport.VehicleEmissions`.

## Units

Pollutant masses in mg/kWh, NH3 in ppm, particle numbers in particles per kWh, vehicle masses in
kg, distances in km, money in cents.

## Checked figures and rules

* Art. 2: M1, M2, N1 and N2 with a reference mass above 2 610 kg and all M3 and N3; O3 and O4
  only for Arts. 5a to 5c; without prejudice to Art. 2(2) of Regulation 715/2007; extension of a
  completed vehicle's approval to its incomplete vehicle up to 2 610 kg if every expected
  bodywork brings it above 2 610 kg; extension to variants and versions above 2 380 kg that meet
  the greenhouse gas and fuel consumption requirements of Regulation 715/2007.
* Art. 3: gaseous pollutants (CO, NOx, hydrocarbons), particulate pollutants (filters at most
  325 K, 52 degrees C), defeat strategy (point 8), reference mass (point 15: running order less
  75 kg plus 100 kg), tampering (point 16).
* Art. 4(1): type-approval of new vehicles, engines and replacement pollution control devices;
  Art. 4(2): durability and in-service conformity periods, whichever is the sooner:
  (a) 160 000 km or five years (M1, N1, M2); (b) 300 000 km or six years (N2, N3 up to 16 t,
  M3 Classes I, II and A, Class B up to 7,5 t); (c) 700 000 km or seven years (N3 above 16 t,
  M3 Class III, Class B above 7,5 t).
* Art. 5(1): Annex I limits; Art. 5(3): defeat strategies prohibited, with no exception.
* Arts. 5a and 5b: payload, fuel or energy consumption and mileage monitoring devices, O3 and O4
  influence on CO2, zero-emission range; refusal of new types and prohibition of sale,
  registration and entry into service. Art. 5c: implementing acts by 31 December 2021.
* Art. 7: no tampering with consumable reagent systems (manufacturers, repairers, operators);
  operators do not drive without reagent.
* Art. 8(1): refusal of non-compliant new types from 31 December 2012; pre-Euro VI technical
  certificates for export only, stating that the vehicles cannot be placed on the Union market.
  Art. 8(2): from 31 December 2013, certificates of conformity invalid and registration, sale
  and entry into service prohibited; sale or use of non-compliant new engines prohibited except
  replacement engines for in-service vehicles. Art. 8(3): early approval on request, subject to
  the implementing measures being in force.
* Art. 9: replacement pollution control devices must be of an approved type.
* Art. 10(1): incentives for new series-production vehicles, ceasing on 31 December 2013 at the
  latest; Art. 10(2): retrofitting and scrapping (no end date); Art. 10(3): not above the
  additional cost of the devices, installation included; Art. 10(4): the Commission is
  informed.
* Art. 11(1): penalties notified by 7 February 2011; Art. 11(2): the four infringements by
  manufacturers, tampering with NOx control systems (manufacturers, repairers, operators),
  driving without reagent (operators).
* Art. 12(2): WHTC and WHSC replace the ETC and ESC cycles of Directive 2005/55/EC.
* Art. 13a(3): no opinion, no implementing act. Art. 14: implementing measures by
  1 April 2010.
* Art. 17: Directives 80/1269/EEC, 2005/55/EC and 2005/78/EC repealed from 31 December 2013.
* Art. 18: entry into force on the twentieth day after publication (18 July 2009), so
  7 August 2009; application from 31 December 2012; Arts. 8(3) and 10 from 7 August 2009; the
  listed points of Annex II from 31 December 2013.
* Annex I (as replaced by Regulation 133/2014): WHSC (CI) CO 1 500, THC 130, NOx 400, NH3 10 ppm,
  PM 10, PN 8,0 x 10^11; WHTC (CI) CO 4 000, THC 160, NOx 460, NH3 10 ppm, PM 10,
  PN 6,0 x 10^11; WHTC (PI) CO 4 000, NMHC 160, CH4 500, NOx 460, NH3 10 ppm, PM 10,
  PN 6,0 x 10^11 from the dates of row B of Table 1 of Appendix 9 of Annex I to Regulation
  582/2011 (footnote 2).

## Assumptions

* The five, six or seven years of Art. 4(2) run from first registration, and the useful life
  ends at the earlier of the mileage and the anniversary.
* The date from which the PI particle number limit applies (footnote 2 to Annex I) is set by
  Regulation 582/2011, which is not modelled: it is an input.
* Whether the implementing measures referred to in Arts. 5b, 8(3) and 10 are in force is an
  input; the dates of Arts. 5a and 5b come from those measures.
* Art. 8 is applied only while this Regulation is in force, that is until 30 June 2031; from
  1 July 2031 Regulation 2024/1257 alone governs.
* Art. 10(4) (informing the Commission) is a separate duty; it is not read as a condition of
  the lawfulness of an incentive.
* An incentive for retrofitting requires that the retrofitted vehicle meet the Annex I limits;
  an incentive for scrapping requires that the vehicle scrapped not comply with this Regulation.
* A defeat strategy (Art. 3(8)) is a strategy reducing the effectiveness of emission controls
  under conditions met in normal operation or outside the test procedures; Art. 5(3) gives no
  exception.
-/

namespace EuLaw.Transport.HeavyDutyEmissions

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates (Arts. 5c, 8, 10, 11, 14, 17, 18) -/

/-- Helper for Arts. 8, 10 and 18: `d` is on or after `start`. -/
def onOrAfter (d start : Date) : Bool := decide (start.toDays ≤ d.toDays)

/-- Helper for Arts. 8 and 10: `d` is on or before `last`. -/
def onOrBefore (d last : Date) : Bool := decide (d.toDays ≤ last.toDays)

/-- Art. 18: publication in the Official Journal, OJ L 188, 18 July 2009. -/
def published : Date := ⟨2009, 7, 18⟩

/-- Art. 18, first paragraph: entry into force, 7 August 2009. -/
def inForce : Date := ⟨2009, 8, 7⟩

/-- Art. 18: the twentieth day following publication is 7 August 2009. -/
theorem inForce_eq : entryIntoForce published none = inForce := by decide

/-- Art. 18, second paragraph: general date of application, 31 December 2012. -/
def appliesFrom : Date := ⟨2012, 12, 31⟩

/-- Art. 8(1): refusal of non-compliant new types from 31 December 2012. -/
def newTypesDate : Date := ⟨2012, 12, 31⟩

/-- Art. 8(2): prohibition for all new vehicles and engines from 31 December 2013. -/
def allNewDate : Date := ⟨2013, 12, 31⟩

/-- Art. 10(1): incentives for new vehicles cease on 31 December 2013 at the latest. -/
def incentivesEnd : Date := ⟨2013, 12, 31⟩

/-- Art. 11(1): penalties notified to the Commission by 7 February 2011. -/
def penaltiesNotifiedBy : Date := ⟨2011, 2, 7⟩

/-- Art. 14: implementing measures adopted by 1 April 2010. -/
def implementingMeasuresBy : Date := ⟨2010, 4, 1⟩

/-- Art. 5c: implementing acts on environmental performance adopted by 31 December 2021. -/
def art5cMeasuresBy : Date := ⟨2021, 12, 31⟩

/-- Art. 17(1): repeal of Directives 80/1269/EEC, 2005/55/EC and 2005/78/EC from
    31 December 2013; Art. 18: the listed points of Annex II apply from the same date. -/
def directivesRepealedFrom : Date := ⟨2013, 12, 31⟩

/-- Art. 20(2) of Regulation 2024/1257 (from `Transport.Euro7`): this Regulation is repealed
    from 1 July 2031. -/
def repealedFrom : Date := Euro7.RepealedAct.reg595_2009.repealedFrom

/-- Art. 18 and Art. 20(2) of Regulation 2024/1257: this Regulation is in force on `d`. -/
def inForceOn (d : Date) : Bool := onOrAfter d inForce && !onOrAfter d repealedFrom

/-- Art. 18: the provisions with their own date of application. -/
inductive Provision where
  /-- Art. 8(3): early approval at the manufacturer's request. -/
  | art8_3
  /-- Art. 10: financial incentives. -/
  | art10
  /-- Art. 18: points 1(a)(i), 1(b)(i), 2(a), 3(a)(i) to 3(e)(i) of Annex II. -/
  | annexIIListedPoints
  /-- Art. 18: every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18, second paragraph: date from which each provision applies. -/
def Provision.appliesFrom : Provision → Date
  | .art8_3 | .art10 => inForce
  | .annexIIListedPoints => directivesRepealedFrom
  | .other => HeavyDutyEmissions.appliesFrom

/-- Art. 18: no provision applies before entry into force. -/
theorem inForce_le_appliesFrom (p : Provision) : inForce.toDays ≤ p.appliesFrom.toDays := by
  cases p <;> decide

/-- Arts. 8, 10, 14, 17, 18: the dates in order: entry into force, implementing measures,
    penalties, application, new types, all new vehicles, repeal of the old Directives. -/
theorem dates_in_order :
    inForce.toDays < implementingMeasuresBy.toDays ∧
    implementingMeasuresBy.toDays < penaltiesNotifiedBy.toDays ∧
    penaltiesNotifiedBy.toDays < appliesFrom.toDays ∧
    newTypesDate.toDays < allNewDate.toDays ∧
    allNewDate.toDays = directivesRepealedFrom.toDays ∧
    incentivesEnd.toDays = allNewDate.toDays := by decide

/-- Art. 8 and Arts. 10, 20 and 21 of Regulation 2024/1257: Euro VI becomes mandatory for all new
    vehicles before Euro 7 reaches new heavy-duty types, then all new heavy-duty vehicles, then
    the end of the bus derogation, and this Regulation is repealed last. -/
theorem euro7_transition_order :
    allNewDate.toDays < Euro7.newTypesHeavy.toDays ∧
    Euro7.newTypesHeavy.toDays < Euro7.allNewHeavy.toDays ∧
    Euro7.allNewHeavy.toDays < Euro7.busDerogationEnd.toDays ∧
    Euro7.busDerogationEnd.toDays < repealedFrom.toDays := by decide

/-! ## Art. 2: scope -/

/-- Art. 2, first paragraph: the categories covered only above the reference mass threshold
    (M1, M2, N1, N2). -/
def massDependent : Category → Bool
  | .M1 | .M2 | .N1 | .N2 => true
  | _ => false

/-- Art. 2, first paragraph: the categories always covered (M3, N3). -/
def alwaysCovered : Category → Bool
  | .M3 | .N3 => true
  | _ => false

/-- Art. 2, first paragraph: reference mass threshold, 2 610 kg. -/
def thresholdKg : Nat := 2610

/-- Art. 2, fourth paragraph: lower bound for extension to variants and versions, 2 380 kg. -/
def variantFloorKg : Nat := 2380

/-- Art. 2, first paragraph, first sentence: a motor vehicle is within scope. -/
def inScope (c : Category) (referenceMassKg : Nat) : Bool :=
  alwaysCovered c || (massDependent c && decide (thresholdKg < referenceMassKg))

/-- Art. 2, first paragraph, second sentence: O3 and O4 trailers are within scope for the
    purpose of Arts. 5a, 5b and 5c only. -/
def trailerInScopeFor5a5c : Category → Bool
  | .O3 | .O4 => true
  | _ => false

/-- Art. 2, third paragraph: the extension to the incomplete vehicle (reference mass at most
    2 610 kg) is due on request if every bodywork combination expected brings the vehicle above
    2 610 kg. -/
def incompleteExtensionDue (requested : Bool) (incompleteRefMassKg : Nat)
    (allBodyworkAboveThreshold : Bool) : Bool :=
  requested && decide (incompleteRefMassKg ≤ thresholdKg) && allBodyworkAboveThreshold

/-- Art. 2, fourth paragraph: the extension to variants and versions above 2 380 kg is due on
    request if they also meet the greenhouse gas and fuel consumption requirements of
    Regulation 715/2007. -/
def variantExtensionDue (requested : Bool) (variantRefMassKg : Nat) (meets715Ghg : Bool) :
    Bool :=
  requested && decide (variantFloorKg < variantRefMassKg) && meets715Ghg

/-- Art. 2: trailers are never within the motor vehicle scope. -/
theorem trailer_not_inScope (m : Nat) : inScope .O3 m = false ∧ inScope .O4 m = false := by
  simp [inScope, alwaysCovered, massDependent]

/-- Art. 2: N3 and M3 are covered whatever their reference mass. -/
theorem heavy_always_inScope (m : Nat) : inScope .N3 m = true ∧ inScope .M3 m = true := by
  simp [inScope, alwaysCovered]

/-- Art. 2: scope is monotone in the reference mass. -/
theorem inScope_mono (c : Category) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) (h1 : inScope c m₁ = true) :
    inScope c m₂ = true := by
  simp only [inScope, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h1 ⊢
  rcases h1 with h1 | ⟨h1, h2⟩
  · exact Or.inl h1
  · exact Or.inr ⟨h1, by unfold thresholdKg at h2 ⊢; omega⟩

/-- Art. 2 of this Regulation and Art. 2(1) of Regulation 715/2007: without the 715/2007
    extension, the two scopes split M1, M2, N1 and N2 exactly at 2 610 kg. -/
theorem scopes_partition (c : Category) (hc : massDependent c = true) (m : Nat) :
    (inScope c m = true) ↔ (VehicleEmissions.inScope c m false = false) := by
  have key : (decide (2610 < m) = true) ↔ ((decide (m ≤ 2610) || false) = false) := by
    rcases Nat.lt_or_ge 2610 m with h | h
    · rw [decide_eq_true h, decide_eq_false (show ¬ m ≤ 2610 by omega)]; decide
    · rw [decide_eq_false (show ¬ 2610 < m by omega), decide_eq_true h]; decide
  cases c <;> first | exact absurd hc (by decide) | exact key

/-- Art. 2, second paragraph ("without prejudice to Article 2(2) of Regulation 715/2007"): with
    the 715/2007 extension, an N1 of 2 700 kg falls within both scopes. -/
theorem scopes_overlap_with_extension :
    inScope .N1 2700 = true ∧ VehicleEmissions.inScope .N1 2700 true = true := by decide

/-- Art. 3(15): reference mass, as in Art. 3(3) of Regulation 715/2007 (reused). -/
def referenceMass (runningOrderKg : Nat) : Nat := VehicleEmissions.referenceMass runningOrderKg

/-- Art. 3(15): running order less 75 kg plus 100 kg. -/
theorem referenceMass_eq (m : Nat) (h : 75 ≤ m) : referenceMass m = m + 25 := by
  simp only [referenceMass, VehicleEmissions.referenceMass]; omega

/-! ## Art. 3: definitions -/

/-- Art. 3(3): particulate pollutants are collected at most at 325 K. -/
def particulateFilterMaxK : Nat := 325

/-- Art. 3(3): 325 K is 52 degrees C (rounded down from 51,85). -/
theorem particulateFilter_celsius : particulateFilterMaxK - 273 = 52 := by decide

/-- Art. 3(8): a strategy as the definition of a defeat strategy uses it. -/
structure Strategy where
  /-- Reduces the effectiveness of the emission controls. -/
  reducesEffectiveness : Bool
  /-- Under conditions encountered during normal vehicle operation. -/
  inNormalOperation : Bool
  /-- Under conditions outside the type-approval test procedures. -/
  outsideTestProcedures : Bool
  deriving DecidableEq, Repr

/-- Art. 3(8): defeat strategy. -/
def Strategy.isDefeat (s : Strategy) : Bool :=
  s.reducesEffectiveness && (s.inNormalOperation || s.outsideTestProcedures)

/-- Art. 5(3): defeat strategies are prohibited, with no exception (unlike Art. 5(2) of
    Regulation 715/2007). -/
def Strategy.prohibited (s : Strategy) : Bool := s.isDefeat

/-- Art. 5(3): a strategy that does not reduce effectiveness is never prohibited. -/
theorem not_prohibited_of_effective (s : Strategy) (h : s.reducesEffectiveness = false) :
    s.prohibited = false := by
  simp [Strategy.prohibited, Strategy.isDefeat, h]

/-! ## Art. 4(2): durability and in-service conformity periods -/

/-- Art. 4(2)(b), (c): classes of M3 vehicles (UNECE Regulation No 107). -/
inductive M3Class where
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

/-- Art. 4(2): the three bands of points (a), (b) and (c). -/
inductive Band where
  /-- Point (a): 160 000 km or five years. -/
  | a
  /-- Point (b): 300 000 km or six years. -/
  | b
  /-- Point (c): 700 000 km or seven years. -/
  | c
  deriving DecidableEq, Repr

/-- Art. 4(2)(b): N3 limit for point (b), 16 tonnes. -/
def n3SplitKg : Nat := 16000

/-- Art. 4(2)(b): M3 Class B limit for point (b), 7,5 tonnes. -/
def m3ClassBSplitKg : Nat := 7500

/-- Art. 4(2): the band of a vehicle, from its category, its maximum technically permissible
    mass and, for M3, its class; none when no point applies (trailers, or M3 without a class). -/
def band (c : Category) (maxMassKg : Nat) (cls : Option M3Class) : Option Band :=
  match c with
  | .M1 | .N1 | .M2 => some .a
  | .N2 => some .b
  | .N3 => if maxMassKg ≤ n3SplitKg then some .b else some .c
  | .M3 =>
    match cls with
    | some .I | some .II | some .A => some .b
    | some .III => some .c
    | some .B => if maxMassKg ≤ m3ClassBSplitKg then some .b else some .c
    | none => none
  | _ => none

/-- Art. 4(2): mileage of each band. -/
def Band.km : Band → Nat
  | .a => 160000
  | .b => 300000
  | .c => 700000

/-- Art. 4(2): years of each band. -/
def Band.years : Band → Nat
  | .a => 5
  | .b => 6
  | .c => 7

/-- Art. 4(2): end of the period in time, counted from first registration. -/
def Band.periodEnd (bd : Band) (firstRegistration : Date) : Date :=
  firstRegistration.addMonths (12 * bd.years)

/-- Art. 4(2): a test on `d` at `kmDriven` falls within the period, whichever limit is reached
    sooner. -/
def Band.within (bd : Band) (firstRegistration d : Date) (kmDriven : Nat) : Bool :=
  decide (kmDriven ≤ bd.km) && decide (d.toDays < (bd.periodEnd firstRegistration).toDays)

/-- Helper for Art. 4(2): the order of the bands. -/
def Band.rank : Band → Nat
  | .a => 0
  | .b => 1
  | .c => 2

/-- Art. 4(2): a higher band has both a longer mileage and a longer period. -/
theorem band_mono (x y : Band) (h : x.rank ≤ y.rank) : x.km ≤ y.km ∧ x.years ≤ y.years := by
  cases x <;> cases y <;> simp [Band.rank] at h <;> decide

/-- Art. 4(2)(c): a heavy N3 (above 16 t) has 700 000 km or seven years. -/
theorem heavy_n3_band (m : Nat) (h : 16000 < m) : band .N3 m none = some .c := by
  simp only [band]
  by_cases hc : m ≤ n3SplitKg
  · unfold n3SplitKg at hc; omega
  · simp [hc]

/-- Art. 4(2): for N3 and M3 Class B, a heavier vehicle never has a shorter period. -/
theorem band_mass_mono (c : Category) (cls : Option M3Class) {m₁ m₂ : Nat} (h : m₁ ≤ m₂)
    (b₁ b₂ : Band) (h1 : band c m₁ cls = some b₁) (h2 : band c m₂ cls = some b₂) :
    b₁.rank ≤ b₂.rank := by
  cases c <;> simp only [band] at h1 h2 <;>
    first
    | (cases h1; cases h2; decide)
    | (cases cls with
        | none => simp at h1
        | some k => cases k <;> simp only at h1 h2 <;>
            first
            | (cases h1; cases h2; decide)
            | (split at h1 <;> split at h2 <;> cases h1 <;> cases h2 <;> first | decide | omega))
    | (split at h1 <;> split at h2 <;> cases h1 <;> cases h2 <;> first | decide | omega)
    | simp at h1

/-- Art. 4(2)(b) and (c): the class, not only the mass, matters for M3: a light Class III bus
    takes point (c), a heavy Class I bus point (b). -/
theorem m3_class_matters :
    band .M3 7000 (some .III) = some .c ∧ band .M3 18000 (some .I) = some .b := by decide

/-! ## Annex I: Euro VI emission limits -/

/-- Annex I and Art. 12(2): the three test rows (WHSC and WHTC, which replaced the ESC and ETC
    of Directive 2005/55/EC). -/
inductive Row where
  /-- WHSC, compression ignition. -/
  | whscCI
  /-- WHTC, compression ignition. -/
  | whtcCI
  /-- WHTC, positive ignition. -/
  | whtcPI
  deriving DecidableEq, Repr

/-- Annex I: the eight columns. -/
inductive Pollutant where
  /-- CO, mg/kWh. -/
  | co
  /-- THC, mg/kWh. -/
  | thc
  /-- NMHC, mg/kWh. -/
  | nmhc
  /-- CH4, mg/kWh. -/
  | ch4
  /-- NOx, mg/kWh (footnote 1: the NO2 share may be set later). -/
  | nox
  /-- NH3, ppm. -/
  | nh3
  /-- PM mass, mg/kWh. -/
  | pmMass
  /-- PM number, particles per kWh. -/
  | pmNumber
  deriving DecidableEq, Repr

/-- Annex I: all columns. -/
def Pollutant.all : List Pollutant := [.co, .thc, .nmhc, .ch4, .nox, .nh3, .pmMass, .pmNumber]

/-- Annex I: the unit of each column. -/
inductive Unit where
  /-- mg/kWh. -/
  | mgPerKWh
  /-- ppm. -/
  | ppm
  /-- particles per kWh. -/
  | perKWh
  deriving DecidableEq, Repr

/-- Annex I: unit of each column. -/
def Pollutant.unit : Pollutant → Unit
  | .nh3 => .ppm
  | .pmNumber => .perKWh
  | _ => .mgPerKWh

/-- Annex I: the limit in each cell; none for an empty cell. -/
def limit : Row → Pollutant → Option Nat
  | .whscCI, .co => some 1500
  | .whscCI, .thc => some 130
  | .whscCI, .nox => some 400
  | .whscCI, .nh3 => some 10
  | .whscCI, .pmMass => some 10
  | .whscCI, .pmNumber => some 800000000000
  | .whtcCI, .co => some 4000
  | .whtcCI, .thc => some 160
  | .whtcCI, .nox => some 460
  | .whtcCI, .nh3 => some 10
  | .whtcCI, .pmMass => some 10
  | .whtcCI, .pmNumber => some 600000000000
  | .whtcPI, .co => some 4000
  | .whtcPI, .nmhc => some 160
  | .whtcPI, .ch4 => some 500
  | .whtcPI, .nox => some 460
  | .whtcPI, .nh3 => some 10
  | .whtcPI, .pmMass => some 10
  | .whtcPI, .pmNumber => some 600000000000
  | _, _ => none

/-- Annex I, footnote (2): the limit that applies, given whether the PI particle number limit
    already applies under row B of Table 1 of Appendix 9 of Annex I to Regulation 582/2011. -/
def applicableLimit (r : Row) (p : Pollutant) (piNumberApplies : Bool) : Option Nat :=
  if r = .whtcPI ∧ p = .pmNumber ∧ piNumberApplies = false then none else limit r p

/-- Art. 5(1) and Annex I: measured values (in the unit of each column) respect every applicable
    limit of the row. -/
def complies (r : Row) (measured : Pollutant → Nat) (piNumberApplies : Bool) : Bool :=
  Pollutant.all.all fun p =>
    match applicableLimit r p piNumberApplies with
    | some l => decide (measured p ≤ l)
    | none => true

/-- Annex I: compression ignition engines have no NMHC or CH4 limit; positive ignition engines
    have no THC limit. -/
theorem empty_cells :
    limit .whscCI .nmhc = none ∧ limit .whscCI .ch4 = none ∧ limit .whtcCI .nmhc = none ∧
    limit .whtcCI .ch4 = none ∧ limit .whtcPI .thc = none := by decide

/-- Annex I: for CO, THC and NOx, the transient cycle is never stricter than the steady-state
    cycle for CI engines. -/
theorem whtc_looser_mass :
    (1500 : Nat) ≤ 4000 ∧ limit .whscCI .co = some 1500 ∧ limit .whtcCI .co = some 4000 ∧
    limit .whscCI .thc = some 130 ∧ limit .whtcCI .thc = some 160 ∧
    limit .whscCI .nox = some 400 ∧ limit .whtcCI .nox = some 460 := by decide

/-- Annex I: counterexample, for particle number the transient cycle is stricter (6,0 against
    8,0 x 10^11 per kWh). -/
theorem whtc_stricter_number :
    ∃ a b, limit .whtcCI .pmNumber = some a ∧ limit .whscCI .pmNumber = some b ∧ a < b :=
  ⟨600000000000, 800000000000, rfl, rfl, by decide⟩

/-- Annex I: NH3, PM mass and NOx on the WHTC are the same for CI and PI. -/
theorem ci_pi_same (p : Pollutant) (hp : p = .nh3 ∨ p = .pmMass ∨ p = .nox) :
    limit .whtcCI p = limit .whtcPI p := by
  rcases hp with h | h | h <;> subst h <;> rfl

/-- Art. 5(1): compliance is preserved by lower measured values. -/
theorem complies_mono (r : Row) (m₁ m₂ : Pollutant → Nat) (k : Bool)
    (hle : ∀ p, m₁ p ≤ m₂ p) (h : complies r m₂ k = true) : complies r m₁ k = true := by
  unfold complies at h ⊢
  rw [List.all_eq_true] at h ⊢
  intro p hp
  have := h p hp
  cases hl : applicableLimit r p k with
  | none => simp
  | some l =>
    simp only [hl, decide_eq_true_eq] at this ⊢
    exact Nat.le_trans (hle p) this

/-- Footnote (2) to Annex I: once the PI particle number limit applies, compliance is harder. -/
theorem complies_piNumber (r : Row) (m : Pollutant → Nat) (h : complies r m true = true) :
    complies r m false = true := by
  unfold complies at h ⊢
  rw [List.all_eq_true] at h ⊢
  intro p hp
  have := h p hp
  by_cases hc : r = .whtcPI ∧ p = .pmNumber
  · obtain ⟨rfl, rfl⟩ := hc
    simp [applicableLimit]
  · have e : applicableLimit r p false = applicableLimit r p true := by
      unfold applicableLimit
      have h1 : ¬ (r = .whtcPI ∧ p = .pmNumber ∧ false = false) := fun h' => hc ⟨h'.1, h'.2.1⟩
      have h2 : ¬ (r = .whtcPI ∧ p = .pmNumber ∧ true = false) := fun h' => hc ⟨h'.1, h'.2.1⟩
      rw [ite_eq_right_of_eq_false _ _ (eq_false h1), ite_eq_right_of_eq_false _ _ (eq_false h2)]
    rw [e]; exact this

/-- Annex I compared with Annex I, Table 2 of Regulation 2024/1257 (from `Transport.Euro7`, in
    µg/kWh): the Euro 7 laboratory NOx limit (200 mg) is below the Euro VI WHSC (400 mg) and
    WHTC (460 mg) limits, and its PM limit (8 mg) is below 10 mg. -/
theorem euro7_stricter :
    Euro7.heavyLimit .nox .lab = some 200000 ∧ 200000 < 400 * 1000 ∧
    Euro7.heavyLimit .pm .lab = some 8000 ∧ 8000 < 10 * 1000 := by decide

/-! ## Art. 4(1), Arts. 5a and 5b: environmental performance -/

/-- Arts. 5a and 5b: facts about a new vehicle under the Art. 5c implementing measures. -/
structure EnvPerformance where
  /-- Art. 5a(1)(a): the O3 or O4 influence on CO2, consumption and range is determined. -/
  trailerInfluenceDetermined : Bool := false
  /-- Art. 5a(1)(b): the trailer has an on-board payload monitoring and recording device. -/
  payloadDevice : Bool := false
  /-- Art. 5a(2): the motor vehicle has on-board devices for fuel or energy consumption,
      payload and mileage. -/
  monitoringDevices : Bool := false
  /-- Art. 5a(2), second subparagraph: zero-emission range and electricity consumption
      determined. -/
  rangeDetermined : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5a: the manufacturer's requirements are met for a vehicle of category `c`; vehicles
    outside M2, M3, N2, N3, O3 and O4 have none. -/
def art5aMet (c : Category) (e : EnvPerformance) : Bool :=
  match c with
  | .O3 | .O4 => e.trailerInfluenceDetermined && e.payloadDevice
  | .M2 | .M3 | .N2 | .N3 => e.monitoringDevices && e.rangeDetermined
  | _ => true

/-- Art. 5b(1), (2): national authorities refuse the new type, or prohibit sale, registration
    and entry into service of the new vehicle, if Art. 5a is not met and the implementing
    measures apply. -/
def art5bRefusal (c : Category) (e : EnvPerformance) (measuresApply : Bool) : Bool :=
  measuresApply && !art5aMet c e

/-- Art. 5b: the M1 and N1 categories are never refused under Art. 5b. -/
theorem art5b_light (e : EnvPerformance) (k : Bool) :
    art5bRefusal .M1 e k = false ∧ art5bRefusal .N1 e k = false := by
  simp [art5bRefusal, art5aMet]

/-! ## Art. 7 and Art. 11: reagent systems and penalties -/

/-- Arts. 7 and 11(2): the persons concerned. -/
inductive Actor where
  /-- Manufacturer (Art. 3(12)). -/
  | manufacturer
  /-- Repairer. -/
  | repairer
  /-- Operator of the vehicle. -/
  | operator
  deriving DecidableEq, Repr

/-- Art. 11(2): the infringements that are subject to a penalty. -/
inductive Infringement where
  /-- Point (a): false declarations in approval or recall procedures. -/
  | falseDeclaration
  /-- Point (b): falsifying type-approval or in-service conformity test results. -/
  | falsifiedResults
  /-- Point (c): withholding data that could lead to recall or withdrawal. -/
  | withheldData
  /-- Point (d): use of defeat strategies. -/
  | defeatStrategy
  /-- Second subparagraph: tampering with NOx control systems, including reagent systems. -/
  | noxTampering
  /-- Third subparagraph: driving without a consumable reagent. -/
  | drivingWithoutReagent
  deriving DecidableEq, Repr

/-- Art. 11(2): whether the infringement by the actor must be subject to a penalty. -/
def penaltyRequired : Actor → Infringement → Bool
  | .manufacturer, .falseDeclaration | .manufacturer, .falsifiedResults => true
  | .manufacturer, .withheldData | .manufacturer, .defeatStrategy => true
  | _, .noxTampering => true
  | .operator, .drivingWithoutReagent => true
  | _, _ => false

/-- Art. 7(1): manufacturers, repairers and operators shall not tamper with reagent systems. -/
def tamperingForbidden (_ : Actor) : Bool := true

/-- Art. 7(2): only operators bear the duty not to drive without reagent. -/
def reagentDuty : Actor → Bool
  | .operator => true
  | _ => false

/-- Arts. 7 and 11(2): every duty of Art. 7 is backed by a penalty. -/
theorem art7_backed (a : Actor) :
    (tamperingForbidden a = true → penaltyRequired a .noxTampering = true) ∧
    (reagentDuty a = true → penaltyRequired a .drivingWithoutReagent = true) := by
  cases a <;> decide

/-- Art. 11(2): the points (a) to (d) concern manufacturers only. -/
theorem manufacturer_only (a : Actor) (i : Infringement)
    (hi : i = .falseDeclaration ∨ i = .falsifiedResults ∨ i = .withheldData ∨
      i = .defeatStrategy)
    (h : penaltyRequired a i = true) : a = .manufacturer := by
  cases a <;> rcases hi with hi | hi | hi | hi <;> subst hi <;> simp_all [penaltyRequired]

/-! ## Art. 8: timetable -/

/-- Art. 8: what the Regulation uses about a new vehicle or engine. -/
structure NewItem where
  /-- An engine (Art. 3(1)) rather than a vehicle. -/
  engine : Bool := false
  /-- Complies with this Regulation and its implementing measures. -/
  compliesEuroVI : Bool := false
  /-- Art. 8(2), second subparagraph: a replacement engine for an in-service vehicle. -/
  replacementForInService : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), first subparagraph: refusal of EC or national type-approval of a new type. -/
def mustRefuseNewType (i : NewItem) (d : Date) : Bool :=
  !i.compliesEuroVI && onOrAfter d newTypesDate && inForceOn d

/-- Art. 8(1), second subparagraph: a pre-Euro VI technical certificate may be granted only for
    export to third countries and stating that the item cannot be placed on the Union market. -/
def preEuroVICertificateAllowed (forExport statesNoUnionMarket : Bool) : Bool :=
  forExport && statesNoUnionMarket

/-- Art. 8(2), first subparagraph: certificates of conformity are invalid and registration, sale
    and entry into service of a new vehicle are prohibited. -/
def vehicleProhibited (i : NewItem) (d : Date) : Bool :=
  !i.engine && !i.compliesEuroVI && onOrAfter d allNewDate && inForceOn d

/-- Art. 8(2), second subparagraph: the sale or use of a new engine is prohibited, except a
    replacement engine for an in-service vehicle. -/
def engineProhibited (i : NewItem) (d : Date) : Bool :=
  i.engine && !i.compliesEuroVI && !i.replacementForInService && onOrAfter d allNewDate &&
    inForceOn d

/-- Art. 8(3): on request, a compliant new type, vehicle or engine may not be refused or
    prohibited, once the implementing measures are in force (Art. 18: from 7 August 2009). -/
def earlyProtection (i : NewItem) (requested measuresInForce : Bool) (d : Date) : Bool :=
  requested && i.compliesEuroVI && measuresInForce && onOrAfter d Provision.art8_3.appliesFrom

/-- Art. 8: a compliant item is never refused or prohibited. -/
theorem compliant_never_refused (i : NewItem) (h : i.compliesEuroVI = true) (d : Date) :
    mustRefuseNewType i d = false ∧ vehicleProhibited i d = false ∧
      engineProhibited i d = false := by
  simp [mustRefuseNewType, vehicleProhibited, engineProhibited, h]

/-- Art. 8(1), (3): early protection and refusal never apply together. -/
theorem early_excludes_refusal (i : NewItem) (r k : Bool) (d : Date) :
    ¬ (earlyProtection i r k d = true ∧ mustRefuseNewType i d = true) := by
  simp only [earlyProtection, mustRefuseNewType]
  cases i.compliesEuroVI <;> simp

/-- Art. 8(2): a non-compliant replacement engine for an in-service vehicle is never
    prohibited. -/
theorem replacement_engine_allowed (i : NewItem) (h : i.replacementForInService = true)
    (d : Date) : engineProhibited i d = false := by
  simp [engineProhibited, h]

/-- Art. 8(1), (2): every vehicle prohibited is of a type that is refused on the same day. -/
theorem prohibited_implies_refused (i : NewItem) (d : Date) (h : vehicleProhibited i d = true) :
    mustRefuseNewType i d = true := by
  simp only [vehicleProhibited, mustRefuseNewType, onOrAfter, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_true_eq] at h ⊢
  refine ⟨⟨h.1.1.2, ?_⟩, h.2⟩
  have : newTypesDate.toDays ≤ allNewDate.toDays := by decide
  omega

/-- Art. 8(2): counterexample: in 2013 a non-compliant new type is refused while a
    non-compliant new vehicle may still be registered. -/
theorem gap_2013 :
    mustRefuseNewType {} ⟨2013, 6, 1⟩ = true ∧ vehicleProhibited {} ⟨2013, 6, 1⟩ = false := by
  decide

/-- Art. 8(2) and Art. 20(2) of Regulation 2024/1257: from 1 July 2031 this Regulation no longer
    prohibits anything. -/
theorem no_prohibition_after_repeal (i : NewItem) (d : Date)
    (h : repealedFrom.toDays ≤ d.toDays) :
    vehicleProhibited i d = false ∧ engineProhibited i d = false := by
  simp [vehicleProhibited, engineProhibited, inForceOn, onOrAfter, h]

/-! ## Art. 9: replacement pollution control devices -/

/-- Art. 9: sale or installation of a new replacement pollution control device intended for a
    vehicle approved under this Regulation is prohibited unless its type is approved. -/
def replacementDeviceProhibited (forVehicleApprovedHere typeApproved : Bool) : Bool :=
  forVehicleApprovedHere && !typeApproved

/-- Art. 9: an approved replacement device is never prohibited. -/
theorem approved_device_allowed (v : Bool) : replacementDeviceProhibited v true = false := by
  simp [replacementDeviceProhibited]

/-! ## Art. 10: financial incentives -/

/-- Art. 10(1), (2): the three kinds of incentive. -/
inductive IncentiveKind where
  /-- Art. 10(1): new vehicles in series production. -/
  | newVehicle
  /-- Art. 10(2): retrofitting in-use vehicles to meet Annex I. -/
  | retrofit
  /-- Art. 10(2): scrapping non-compliant vehicles. -/
  | scrapping
  deriving DecidableEq, Repr

/-- Art. 10: a planned incentive. -/
structure Incentive where
  /-- Art. 10(1), (2): kind. -/
  kind : IncentiveKind
  /-- Art. 10(1), (2): the implementing measures are in force. -/
  measuresInForce : Bool
  /-- Art. 10(1): the vehicle is in series production. -/
  seriesProduction : Bool := true
  /-- Art. 10(1): the new vehicle complies; Art. 10(2): the retrofitted vehicle meets Annex I,
      or the scrapped vehicle does not comply (see the Assumptions). -/
  conditionMet : Bool
  /-- Art. 10(3): amount per vehicle, in cents. -/
  amountCents : Nat
  /-- Art. 10(3): additional cost of the devices, installation included, in cents. -/
  additionalCostCents : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3) and Art. 18: an incentive granted on `d` is permitted. -/
def Incentive.permitted (x : Incentive) (d : Date) : Bool :=
  x.measuresInForce && x.conditionMet && onOrAfter d Provision.art10.appliesFrom &&
    decide (x.amountCents ≤ x.additionalCostCents) &&
    match x.kind with
    | .newVehicle => x.seriesProduction && onOrBefore d incentivesEnd
    | .retrofit | .scrapping => true

/-- Art. 10(4): the Commission is informed of every plan to institute or change an incentive. -/
def mustInformCommission (_ : IncentiveKind) : Bool := true

/-- Art. 10(3): a permitted incentive never exceeds the additional cost. -/
theorem permitted_bounded (x : Incentive) (d : Date) (h : x.permitted d = true) :
    x.amountCents ≤ x.additionalCostCents := by
  simp only [Incentive.permitted, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 10(1): no incentive for new vehicles after 31 December 2013. -/
theorem newVehicle_ends (x : Incentive) (hk : x.kind = .newVehicle) (d : Date)
    (hd : incentivesEnd.toDays < d.toDays) : x.permitted d = false := by
  simp only [Incentive.permitted, hk, onOrBefore]
  have : ¬ d.toDays ≤ incentivesEnd.toDays := by omega
  simp [this]

/-- Art. 10(2): counterexample, retrofitting incentives have no end date. -/
theorem retrofit_no_end :
    ({ kind := .retrofit, measuresInForce := true, conditionMet := true, amountCents := 100,
       additionalCostCents := 100 } : Incentive).permitted ⟨2020, 1, 1⟩ = true := by decide

/-! ## Art. 13a: committee procedure -/

/-- Art. 13a(2), (3): the committee's opinion under Art. 5 of Regulation 182/2011. -/
inductive Opinion where
  /-- Positive opinion. -/
  | positive
  /-- Negative opinion. -/
  | negative
  /-- No opinion. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 13a(3): the Commission may adopt the draft implementing act only after a positive
    opinion; with no opinion it does not adopt it. -/
def mayAdopt : Opinion → Bool
  | .positive => true
  | _ => false

/-- Art. 13a(3): no opinion, no adoption. -/
theorem no_opinion_no_act : mayAdopt .none = false := rfl

/-! ## Art. 17: repeal -/

/-- Art. 17(1): the Directives repealed. -/
inductive RepealedDirective where
  /-- Directive 80/1269/EEC (engine power). -/
  | dir80_1269
  /-- Directive 2005/55/EC (Euro IV and V). -/
  | dir2005_55
  /-- Directive 2005/78/EC (implementing Directive 2005/55/EC). -/
  | dir2005_78
  deriving DecidableEq, Repr

/-- Art. 17(1): date of repeal, 31 December 2013 for all three. -/
def RepealedDirective.repealedFrom (_ : RepealedDirective) : Date := directivesRepealedFrom

/-- Art. 17: the old Directives go when Euro VI becomes mandatory for all new vehicles. -/
theorem repeal_matches_allNew (r : RepealedDirective) : r.repealedFrom = allNewDate := rfl

end EuLaw.Transport.HeavyDutyEmissions
