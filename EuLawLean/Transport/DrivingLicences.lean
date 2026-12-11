import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2006/126/EC: driving licences (recast)

Source: Directive 2006/126/EC of the European Parliament and of the Council of 20 December 2006
on driving licences (Recast), OJ L 403, 30.12.2006, p. 18,
ELI <http://data.europa.eu/eli/dir/2006/126/oj>, CELEX 32006L0126.

Version used: consolidated version 02006L0126-20201101, retrieved from CELLAR. It includes
Commission Directives 2009/113/EC, 2011/94/EU, 2012/36/EU, 2013/47/EU, 2014/85/EU, (EU) 2015/653,
(EU) 2016/1106 and (EU) 2020/612, Council Directive 2013/22/EU and Directive (EU) 2018/645
(which inserted Art. 4(7)). CELLAR records no amending act dated after that version.

## Legal status on 11 December 2026

Directive (EU) 2025/2205 of 22 October 2025 on driving licences (OJ L, 2025/2205, 5.11.2025,
ELI <http://data.europa.eu/eli/dir/2025/2205/oj>), read on CELLAR, repeals this Directive with
effect from 26 November 2029, except Art. 6(4)(c), which is repealed with effect from
26 November 2027 (Art. 30(1) of Directive 2025/2205); Member States apply the new rules from
26 November 2029 (its Art. 29(1)). On 11 December 2026 the whole of Directive 2006/126/EC
therefore still applies, and it is the version modelled here. The new Directive is not modelled.

## Checked figures and rules

* Art. 2(1): mutual recognition; Art. 2(2): the host State may apply the Art. 7(2) periods by
  renewal from 2 years after normal residence is taken up.
* Art. 3(3): every licence complies by 19 January 2033.
* Art. 4(2) to (4): the 15 categories, defined by design speed, cylinder capacity, power,
  power/weight ratio, maximum authorised mass, passenger seats, length and trailer mass, with
  the minimum ages AM 16, A1 16, A2 18, A 20 (with two years on A2, waived from 24; motor
  tricycles over 15 kW 21), B1 16, B and BE 18, C1 and C1E 18, C and CE 21, D1 and D1E 21, D and DE 24.
* Art. 4(4)(b): B with a trailer over 750 kg up to a combination of 4 250 kg, training or test
  (code 96) above 3 500 kg.
* Art. 4(6): national age options (AM 14 to 18, B1 up to 18, A1 17 or 18 with a two-year gap to
  A2, B and BE down to 17; C 18 and D 21 for fire service, public order and road tests) and the
  territorial limit of licences issued below the default age.
* Art. 4(7): the CPC ages of Directive 2003/59/EC replace the C, CE, D1, D1E, D, DE ages; the
  CPC age is a parameter.
* Art. 6(1): staging; Art. 6(2): equivalences; Art. 6(3) and (4): national equivalences.
* Art. 7(1)(c): progressive access; Art. 7(1)(e) and 7(3)(b): residence or six months of study;
  Art. 7(2): 10 years (up to 15) for AM, A1, A2, A, B, B1, BE, 5 years for the C and D groups;
  Art. 7(3): shorter periods (novices, 3 years for first C or D, individual cases, age 50 on
  renewal); Art. 7(5): one licence only.
* Art. 11(4): refusal to issue or recognise after restriction, suspension or withdrawal.
* Art. 12: normal residence, 185 days in each calendar year, personal ties prevail.
* Arts. 13(2), 16, 17 and 18: dates (entry into force 19 January 2007, early application
  19 January 2009, transposition 19 January 2011, application and repeal of Directive
  91/439/EEC 19 January 2013).

Not modelled: the model licence and microchip (Art. 1), Art. 4(5) exclusions, conditions and
codes (Art. 5), committee and adaptation (Arts. 8, 9), examiners (Art. 10, Annex IV), exchange
procedures (Art. 11(1) to (3), (5), (6)), mutual assistance and the network (Art. 15), the tests
and medical standards (Annexes II, III, V, VI). No judgment of the Court of Justice is cited:
none was read on CELLAR in this run.

## Assumptions

1. Art. 4(4)(h): a D1 vehicle carries more than eight passengers besides the driver (otherwise
   it is a B or C vehicle, which the words "other than those in categories D1 or D" in Art.
   4(4)(d) and (f) presuppose).
2. Art. 4(4)(c): a BE combination has a trailer (mass above 0 kg); the trailer may weigh 750 kg
   or less.
3. Art. 6(2)(f): "A, B, C or D ... A1, A2, B1, C1, or D1 respectively" is read as A to A1 and
   A2, B to B1, C to C1, D to D1.
4. Art. 4(6)(c): A1 may be raised to 17 or 18 only together with A2 (A2 = A1 + 2); A2 has no
   other option.
5. Art. 4(6)(d): lowering B to 17 carries no accompaniment condition in the text (accompanied
   driving is only Annex I code 65); it is a plain option, territorially limited.
6. Art. 4(7): the CPC age is a parameter (Directive 2003/59/EC is not modelled); without it the
   ages of Art. 4(4) apply.
7. Art. 12: a person whose ties are split and who neither returns regularly nor works on a task
   of definite duration is resident where he lives at least 185 days; attendance at a school or
   university never moves the residence away from the place of personal ties.
8. Art. 7(5): the refusal applies to an applicant who holds a licence issued by another Member
   State; adding a category to one's own licence is not refused.
9. Art. 7(3), fourth subparagraph: "categories C and D" means those two categories, not the C
   and D groups.
10. Art. 4(7): the CPC age passed to `mayIssue` and `recognised` is the Union age of Directive
   2003/59/EC (first subparagraph); a licence issued at that age is recognised everywhere, since
   the territorial limit of Art. 4(6) covers only licences issued under that paragraph.
11. Art. 6(2)(b): entitlement to D is read from the categories held, not supplied separately.
12. Power/weight ratios: power in watts, mass in kilograms, so 0,1 kW/kg is "power ≤ 100 × mass".
-/

namespace EuLaw.Transport.DrivingLicences

open EuLaw.Time

/-! ## Dates (Arts. 3(3), 13(2), 14, 16, 17, 18) -/

/-- Art. 18: publication in OJ L 403 of 30 December 2006. -/
def published : Date := ⟨2006, 12, 30⟩

/-- Art. 18, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 18: entry into force on 19 January 2007. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2007, 1, 19⟩ := by decide

/-- Art. 18, second paragraph: Arts. 2(1), 5, 6(2)(b), 7(1)(a), 9, 11(1), (3) to (6), 12 apply from
19 January 2009. -/
def earlyApplication : Date := ⟨2009, 1, 19⟩

/-- Art. 16(1): transposition by 19 January 2011. -/
def transpositionDeadline : Date := ⟨2011, 1, 19⟩

/-- Art. 16(2) and Art. 17: application from 19 January 2013, repeal of Directive 91/439/EEC;
Art. 13(2): entitlements granted before that date are not removed. -/
def application : Date := ⟨2013, 1, 19⟩

/-- Art. 3(3): every licence issued or in circulation complies by 19 January 2033. -/
def fullComplianceDeadline : Date := ⟨2033, 1, 19⟩

/-- Art. 30(1) of Directive (EU) 2025/2205: repeal of this Directive from 26 November 2029. -/
def repealDate : Date := ⟨2029, 11, 26⟩

/-- Art. 30(1) of Directive (EU) 2025/2205: Art. 6(4)(c) is repealed from 26 November 2027. -/
def art6_4cRepealDate : Date := ⟨2027, 11, 26⟩

/-- Arts. 16(2) and 18: the Directive applies on `d` (main rules from 19 January 2013, until the
repeal by Directive 2025/2205). -/
def applicable (d : Date) : Bool := decide (application ≤ d) && decide (d < repealDate)

/-- Art. 16(2): the Directive applies on 11 December 2026. -/
theorem applicable_2026 : applicable ⟨2026, 12, 11⟩ = true := by decide

/-- Art. 30(1) of Directive 2025/2205: Art. 6(4)(c) disappears before the rest. -/
theorem art6_4c_repealed_first : art6_4cRepealDate < repealDate := by decide

/-! ## Categories (Art. 4) -/

/-- Art. 4(2) to (4): the driving licence categories. -/
inductive Category where
  | AM | A1 | A2 | A | B1 | B | BE | C1 | C1E | C | CE | D1 | D1E | D | DE
  deriving DecidableEq, Repr

/-- Art. 4: every category, in the order of the Directive. -/
def allCategories : List Category :=
  [.AM, .A1, .A2, .A, .B1, .B, .BE, .C1, .C1E, .C, .CE, .D1, .D1E, .D, .DE]

/-- Helper for Art. 4: the list is complete. -/
theorem mem_allCategories (c : Category) : c ∈ allCategories := by
  cases c <;> simp [allCategories]

/-- Art. 4(2) to (4): kinds of power-driven vehicle used in the definitions. -/
inductive VehicleKind where
  /-- Art. 4(2): two- or three-wheel vehicle of Art. 1(2)(a) of Directive 2002/24/EC. -/
  | moped
  /-- Art. 4(2): light quadricycle, Art. 1(3)(a) of Directive 2002/24/EC. -/
  | lightQuadricycle
  /-- Art. 4(3): two-wheel motorcycle, with or without sidecar. -/
  | motorcycle
  /-- Art. 4(3): motor tricycle, three symmetrically arranged wheels. -/
  | motorTricycle
  /-- Art. 4(4)(a): quadricycle of Art. 1(3)(b) of Directive 2002/24/EC. -/
  | quadricycle
  /-- Art. 4(4): motor vehicle (trolleybuses included, tractors excluded). -/
  | motorVehicle
  /-- Art. 4(4): agricultural or forestry tractor, outside every category. -/
  | tractor
  deriving DecidableEq, Repr

/-- Art. 4: the technical data the category definitions use. Power in watts, masses in kg,
length in cm; `trailerKg = 0` means no trailer, `derivedFromW = 0` means not derived. -/
structure Vehicle where
  kind : VehicleKind
  designSpeedKmh : Nat := 0
  cylinderCc : Nat := 0
  powerW : Nat := 0
  massKg : Nat := 0
  derivedFromW : Nat := 0
  maxMassKg : Nat := 0
  passengers : Nat := 0
  lengthCm : Nat := 0
  trailerKg : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 4(4)(b): a solo vehicle of category B (3 500 kg, eight passengers). -/
def isBTractor (v : Vehicle) : Bool :=
  v.kind == .motorVehicle && decide (v.maxMassKg ≤ 3500) && decide (v.passengers ≤ 8)

/-- Art. 4(4)(d): a solo vehicle of category C1 (over 3 500, up to 7 500 kg). -/
def isC1Tractor (v : Vehicle) : Bool :=
  v.kind == .motorVehicle && decide (v.passengers ≤ 8) && decide (3500 < v.maxMassKg) &&
    decide (v.maxMassKg ≤ 7500)

/-- Art. 4(4)(f): a solo vehicle of category C (over 3 500 kg). -/
def isCTractor (v : Vehicle) : Bool :=
  v.kind == .motorVehicle && decide (v.passengers ≤ 8) && decide (3500 < v.maxMassKg)

/-- Art. 4(4)(h): a solo vehicle of category D1 (more than 8, at most 16 passengers, 8 m;
Assumption 1). -/
def isD1Tractor (v : Vehicle) : Bool :=
  v.kind == .motorVehicle && decide (8 < v.passengers) && decide (v.passengers ≤ 16) &&
    decide (v.lengthCm ≤ 800)

/-- Art. 4(4)(j): a solo vehicle of category D (more than eight passengers). -/
def isDTractor (v : Vehicle) : Bool :=
  v.kind == .motorVehicle && decide (8 < v.passengers)

/-- Art. 4(2) to (4): the vehicle (with its trailer) falls within the category. -/
def fits : Category → Vehicle → Bool
  | .AM, v => (v.kind == .moped && decide (25 < v.designSpeedKmh) &&
      decide (v.designSpeedKmh ≤ 45)) || v.kind == .lightQuadricycle
  | .A1, v => (v.kind == .motorcycle && decide (v.cylinderCc ≤ 125) &&
      decide (v.powerW ≤ 11000) && decide (v.powerW ≤ 100 * v.massKg)) ||
      (v.kind == .motorTricycle && decide (v.powerW ≤ 15000))
  | .A2, v => v.kind == .motorcycle && decide (v.powerW ≤ 35000) &&
      decide (v.powerW ≤ 200 * v.massKg) && decide (v.derivedFromW ≤ 2 * v.powerW)
  | .A, v => v.kind == .motorcycle || (v.kind == .motorTricycle && decide (15000 < v.powerW))
  | .B1, v => v.kind == .quadricycle
  | .B, v => isBTractor v &&
      (decide (v.trailerKg ≤ 750) || decide (v.maxMassKg + v.trailerKg ≤ 4250))
  | .BE, v => isBTractor v && decide (0 < v.trailerKg) && decide (v.trailerKg ≤ 3500)
  | .C1, v => isC1Tractor v && decide (v.trailerKg ≤ 750)
  | .C1E, v => (isC1Tractor v && decide (750 < v.trailerKg) &&
      decide (v.maxMassKg + v.trailerKg ≤ 12000)) ||
      (isBTractor v && decide (3500 < v.trailerKg) && decide (v.maxMassKg + v.trailerKg ≤ 12000))
  | .C, v => isCTractor v && decide (v.trailerKg ≤ 750)
  | .CE, v => isCTractor v && decide (750 < v.trailerKg)
  | .D1, v => isD1Tractor v && decide (v.trailerKg ≤ 750)
  | .D1E, v => isD1Tractor v && decide (750 < v.trailerKg)
  | .D, v => isDTractor v && decide (v.trailerKg ≤ 750)
  | .DE, v => isDTractor v && decide (750 < v.trailerKg)

/-- Art. 4(4)(b), second subparagraph: a B combination above 3 500 kg needs the training or
test of Annex V (code 96). -/
def needsCode96 (v : Vehicle) : Bool :=
  isBTractor v && decide (750 < v.trailerKg) && decide (3500 < v.maxMassKg + v.trailerKg) &&
    decide (v.maxMassKg + v.trailerKg ≤ 4250)

/-- Art. 4(4)(d) and (f): every C1 vehicle is a C vehicle. -/
theorem fits_C1_C (v : Vehicle) (h : fits .C1 v = true) : fits .C v = true := by
  simp only [fits, isC1Tractor, isCTractor, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨hk, hp⟩, hlo⟩, _⟩, ht⟩ := h
  exact ⟨⟨⟨hk, hp⟩, hlo⟩, ht⟩

/-- Art. 4(4)(h) and (j): every D1 vehicle is a D vehicle. -/
theorem fits_D1_D (v : Vehicle) (h : fits .D1 v = true) : fits .D v = true := by
  simp only [fits, isD1Tractor, isDTractor, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨hk, hp⟩, _⟩, _⟩, ht⟩ := h
  exact ⟨⟨hk, hp⟩, ht⟩

/-- Art. 4(3)(b) and (c): every A2 motorcycle is an A vehicle. -/
theorem fits_A2_A (v : Vehicle) (h : fits .A2 v = true) : fits .A v = true := by
  simp only [fits, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  exact Or.inl h.1.1.1

/-- Art. 4(3)(a) and (b): an 11 kW, 125 cc motorcycle derived from a 50 kW model. -/
def derivedBike : Vehicle :=
  { kind := .motorcycle, cylinderCc := 125, powerW := 11000, massKg := 140, derivedFromW := 50000 }

/-- Art. 4(3)(a) and (b), counterexample: an A1 motorcycle derived from a vehicle of more than
double its power is not an A2 vehicle (Art. 6(2)(e) still lets A2 holders ride it). -/
theorem derived_A1_not_A2 : fits .A1 derivedBike = true ∧ fits .A2 derivedBike = false := by
  decide

/-- Art. 4(4)(d), (f), (h), (j): a goods vehicle and a bus never share a solo category. -/
theorem C_D_exclusive (v : Vehicle) (h : fits .C v = true) : fits .D v = false := by
  cases hD : fits .D v
  · rfl
  · simp only [fits, isCTractor, isDTractor, Bool.and_eq_true, decide_eq_true_eq] at h hD
    omega

/-! ## Equivalences and staging (Art. 6) -/

/-- Art. 6(2)(b) and (d): facts on which the equivalences depend. -/
structure EquivContext where
  /-- Art. 6(2)(b): the holder is entitled to drive category D. -/
  entitledD : Bool := false
  /-- Art. 6(2)(d), second sentence: the issuing State limits AM to holders of A1, A2, A. -/
  amLimited : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(2): one-step equivalences, a licence for `held` is valid for `target`. -/
def grants (ctx : EquivContext) : Category → Category → Bool
  | .C1E, .BE | .CE, .BE | .D1E, .BE | .DE, .BE => true
  | .CE, .DE => ctx.entitledD
  | .CE, .C1E | .DE, .D1E => true
  | .A2, .A1 => true
  | .A, .A1 | .A, .A2 | .B, .B1 | .C, .C1 | .D, .D1 => true
  | h, .AM => h != .AM && (!ctx.amLimited || h == .A1 || h == .A2 || h == .A)
  | _, _ => false

/-- Art. 6(2): the entitlements following from one licence category, closed under the
equivalences (the only two-step chain is CE to DE to D1E, Art. 6(2)(b) and (c)). -/
def covers (ctx : EquivContext) (held target : Category) : Bool :=
  held == target || grants ctx held target ||
    (held == .CE && target == .D1E && ctx.entitledD)

/-- Art. 6(2), counterexample: the one-step equivalences are not transitive (CE gives DE, DE
gives D1E, CE does not directly give D1E). -/
theorem grants_not_transitive :
    grants { entitledD := true } .CE .DE = true ∧ grants { entitledD := true } .DE .D1E = true ∧
      grants { entitledD := true } .CE .D1E = false := by decide

/-- Art. 6(2): the extra pair of `covers` is the composition of two equivalences. -/
theorem covers_extra_is_chain :
    grants { entitledD := true } .CE .DE = true ∧ grants { entitledD := true } .DE .D1E = true ∧
      covers { entitledD := true } .CE .D1E = true := by decide

/-- Helper for Art. 6(2): Boolean check of transitivity. -/
def transCheck (ctx : EquivContext) : Bool :=
  allCategories.all fun a => allCategories.all fun b => allCategories.all fun c =>
    !(covers ctx a b && covers ctx b c) || covers ctx a c

/-- Helper for Art. 6(2): the check passes in every context. -/
theorem transCheck_true (ctx : EquivContext) : transCheck ctx = true := by
  obtain ⟨d, l⟩ := ctx
  cases d <;> cases l <;> decide

/-- Art. 6(2): entitlement is reflexive. -/
theorem covers_refl (ctx : EquivContext) (c : Category) : covers ctx c c = true := by
  simp [covers]

/-- Art. 6(2): every equivalence is an entitlement. -/
theorem grants_covers (ctx : EquivContext) {a b : Category} (h : grants ctx a b = true) :
    covers ctx a b = true := by
  simp [covers, h]

/-- Art. 6(2): entitlement is transitive on all categories, in every context. -/
theorem covers_trans (ctx : EquivContext) {a b c : Category} (h1 : covers ctx a b = true)
    (h2 : covers ctx b c = true) : covers ctx a c = true := by
  have h := transCheck_true ctx
  simp only [transCheck, List.all_eq_true] at h
  have := h a (mem_allCategories a) b (mem_allCategories b) c (mem_allCategories c)
  rw [h1, h2] at this
  simpa using this

/-- Art. 6(2): the holder of the categories `held` may drive category `c`; the Art. 6(2)(b)
condition is read from `held` (Assumption 11), so `ctx.entitledD` is ignored here. -/
def entitled (ctx : EquivContext) (held : List Category) (c : Category) : Bool :=
  held.any fun h => covers { ctx with entitledD := held.contains .D } h c

/-- Art. 4 and 6(2): the holder of `held` may drive the vehicle `v`. -/
def mayDrive (ctx : EquivContext) (held : List Category) (v : Vehicle) : Bool :=
  allCategories.any fun c => fits c v && entitled ctx held c

/-- Art. 6(1): the category that must already be held before `c` is issued. -/
def prerequisite : Category → Option Category
  | .C1 | .C | .D1 | .D | .BE => some .B
  | .C1E => some .C1
  | .CE => some .C
  | .D1E => some .D1
  | .DE => some .D
  | _ => none

/-- Art. 6(1): staging is respected. -/
def stagingOk (ctx : EquivContext) (held : List Category) (c : Category) : Bool :=
  match prerequisite c with
  | none => true
  | some p => entitled ctx held p

/-! ## Minimum ages (Art. 4(2) to (7)) -/

/-- Art. 4(6): the national age options (defaults: the ages of Art. 4(2) to (4)). -/
structure AgeOptions where
  am : Nat := 16
  a1 : Nat := 16
  a2 : Nat := 18
  b1 : Nat := 16
  b : Nat := 18
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): the ages of the Directive, no national option used. -/
def defaultAges : AgeOptions := {}

/-- Art. 4(6), first subparagraph: the options stay within the permitted range
(Assumption 4 for A1 and A2). -/
def AgeOptions.valid (o : AgeOptions) : Bool :=
  decide (14 ≤ o.am) && decide (o.am ≤ 18) && decide (16 ≤ o.b1) && decide (o.b1 ≤ 18) &&
    decide (17 ≤ o.b) && decide (o.b ≤ 18) &&
    ((o.a1 == 16 && o.a2 == 18) || ((o.a1 == 17 || o.a1 == 18) && o.a2 == o.a1 + 2))

/-- Art. 4(2) to (4) and (6): minimum age for issue; for A the age of 20 (the experience
condition is in `mayIssueA`). -/
def minAge (o : AgeOptions) : Category → Nat
  | .AM => o.am | .A1 => o.a1 | .A2 => o.a2 | .A => 20
  | .B1 => o.b1 | .B => o.b | .BE => o.b
  | .C1 => 18 | .C1E => 18 | .C => 21 | .CE => 21
  | .D1 => 21 | .D1E => 21 | .D => 24 | .DE => 24

/-- Art. 4(3)(c)(ii): motor tricycles over 15 kW under category A from 21. -/
def minAgeHeavyTricycle : Nat := 21

/-- Art. 4(3)(c)(i): the age from which the A2 experience is waived. -/
def directAccessAgeA : Nat := 24

/-- Art. 4(3)(c)(i) and Art. 7(1)(c): category A for motorcycles, either at 20 after two years
on A2 (progressive access) or at 24 directly. -/
def mayIssueA (age yearsOnA2 : Nat) : Bool :=
  (decide (20 ≤ age) && decide (2 ≤ yearsOnA2)) || decide (directAccessAgeA ≤ age)

/-- Art. 4(3)(c)(i): access to A is monotone in age and experience. -/
theorem mayIssueA_mono {age age' y y' : Nat} (ha : age ≤ age') (hy : y ≤ y')
    (h : mayIssueA age y = true) : mayIssueA age' y' = true := by
  simp only [mayIssueA, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 4(3)(c)(i): progressive access saves four years; without it, 23 is too young. -/
theorem progressive_access :
    mayIssueA 20 2 = true ∧ mayIssueA 23 1 = false ∧ mayIssueA 24 0 = true := by decide

/-- Art. 4(4)(d) to (k), Art. 4(7): the categories whose age the CPC may replace. -/
def cpcCategory : Category → Bool
  | .C | .CE | .D1 | .D1E | .D | .DE => true
  | _ => false

/-- Art. 4(6), second subparagraph: fire service, public order, road tests. -/
inductive SpecialUse where
  | none | fireOrPublicOrder | roadTest
  deriving DecidableEq, Repr

/-- Art. 4(6) and (7): minimum age taking the CPC age (Assumption 6) and the special uses into
account. -/
def effectiveMinAge (o : AgeOptions) (cpcAge : Option Nat) (u : SpecialUse) (c : Category) :
    Nat :=
  let base := match cpcAge with
    | some a => if cpcCategory c then a else minAge o c
    | none => minAge o c
  match u, c with
  | .none, _ => base
  | _, .C => min base 18
  | _, .D => min base 21
  | _, _ => base

/-- Art. 4(6): special uses never raise the age. -/
theorem effectiveMinAge_special_le (o : AgeOptions) (cpc : Option Nat) (u : SpecialUse)
    (c : Category) : effectiveMinAge o cpc u c ≤ effectiveMinAge o cpc .none c := by
  unfold effectiveMinAge
  cases u <;> cases c <;> simp <;> omega

/-- Art. 4(2) to (4): the ages rise along the motorcycle and heavy-vehicle ladders. -/
theorem default_age_ladders :
    minAge defaultAges .A1 ≤ minAge defaultAges .A2 ∧ minAge defaultAges .A2 ≤ 20 ∧
      20 ≤ minAge defaultAges .A ∧ minAge defaultAges .A < directAccessAgeA ∧ minAge defaultAges .B ≤ minAge defaultAges .C1 ∧
      minAge defaultAges .C1 ≤ minAge defaultAges .C ∧
      minAge defaultAges .D1 ≤ minAge defaultAges .D ∧
      minAge defaultAges .C ≤ minAge defaultAges .D := by decide

/-- Art. 4 and 6(1): the prerequisite category never has a higher minimum age. -/
theorem staging_age_mono (c p : Category) (h : prerequisite c = some p) :
    minAge defaultAges p ≤ minAge defaultAges c := by
  cases c <;> simp [prerequisite] at h <;> subst h <;> decide

/-- Helper for Art. 6(2): Boolean check of age monotonicity along entitlements. -/
def ageCheck (ctx : EquivContext) (o : AgeOptions) : Bool :=
  allCategories.all fun a => allCategories.all fun b =>
    !covers ctx a b || decide (minAge o b ≤ minAge o a)

/-- Art. 4 and 6(2): with the default ages and outside the Art. 6(2)(b) case, a category never
entitles to a category with a higher minimum age. -/
theorem covers_age_mono (l : Bool) {a b : Category}
    (h : covers { entitledD := false, amLimited := l } a b = true) :
    minAge defaultAges b ≤ minAge defaultAges a := by
  have hc : ageCheck { entitledD := false, amLimited := l } defaultAges = true := by
    cases l <;> decide
  simp only [ageCheck, List.all_eq_true] at hc
  have := hc a (mem_allCategories a) b (mem_allCategories b)
  rw [h] at this
  simpa using this

/-- Art. 6(2)(b), counterexample: CE (21) entitles to DE (24) when the holder also holds D. -/
theorem CE_DE_age_counterexample :
    covers { entitledD := true } .CE .DE = true ∧
      minAge defaultAges .CE < minAge defaultAges .DE := by decide

/-- Art. 4(6) and 6(2)(d), counterexample: with AM raised to 18 and B lowered to 17, a B
licence at 17 entitles to AM, below the national AM age. -/
theorem national_options_counterexample :
    let o : AgeOptions := { am := 18, b := 17 }
    o.valid = true ∧ covers {} .B .AM = true ∧ minAge o .B < minAge o .AM := by decide

/-! ## Administrative validity (Art. 7(2) and (3)) -/

/-- Art. 7(2)(b): the categories with a five-year period. -/
def groupTwo : Category → Bool
  | .C | .CE | .C1 | .C1E | .D | .DE | .D1 | .D1E => true
  | _ => false

/-- Art. 7(2)(a): the national choice for AM, A1, A2, A, B, B1, BE (10 to 15 years). -/
structure ValidityPolicy where
  groupOneYears : Nat := 10
  deriving DecidableEq, Repr

/-- Art. 7(2)(a): the choice is between 10 and 15 years. -/
def ValidityPolicy.valid (p : ValidityPolicy) : Bool :=
  decide (10 ≤ p.groupOneYears) && decide (p.groupOneYears ≤ 15)

/-- Art. 7(2)(a) and (b): the administrative validity in years. -/
def validityYears (p : ValidityPolicy) (c : Category) : Nat :=
  if groupTwo c then 5 else p.groupOneYears

/-- Art. 7(2): at most 15 years. -/
theorem validityYears_le (p : ValidityPolicy) (hp : p.valid = true) (c : Category) :
    validityYears p c ≤ 15 := by
  simp only [ValidityPolicy.valid, Bool.and_eq_true, decide_eq_true_eq] at hp
  unfold validityYears; split <;> omega

/-- Art. 7(2): at least 5 years, and exactly 5 for the C and D groups. -/
theorem validityYears_ge (p : ValidityPolicy) (hp : p.valid = true) (c : Category) :
    5 ≤ validityYears p c ∧ (groupTwo c = true → validityYears p c = 5) := by
  simp only [ValidityPolicy.valid, Bool.and_eq_true, decide_eq_true_eq] at hp
  unfold validityYears; split <;> simp_all <;> omega

/-- Art. 7(2): professional categories never last longer than the others. -/
theorem groupTwo_shorter (p : ValidityPolicy) (hp : p.valid = true) (c d : Category)
    (hc : groupTwo c = true) : validityYears p c ≤ validityYears p d := by
  have h1 := (validityYears_ge p hp c).2 hc
  have h2 := (validityYears_ge p hp d).1
  omega

/-- Art. 7(3): grounds for a shorter period. -/
inductive Shortening where
  /-- Art. 7(3), third subparagraph: novice drivers, any category. -/
  | novice
  /-- Art. 7(3), fourth subparagraph: first C or D licence of a novice, 3 years. -/
  | noviceFirstCD
  /-- Art. 7(3), fifth subparagraph: individual licences (medical checks, offenders). -/
  | individual
  /-- Art. 7(3), sixth subparagraph: holders aged 50, only on renewal. -/
  | age50
  deriving DecidableEq, Repr

/-- Art. 7(3): a period of `years` is allowed for the category with the ground `s`. -/
def shorteningAllowed (p : ValidityPolicy) (c : Category) (s : Shortening) (holderAge : Nat)
    (renewal : Bool) (years : Nat) : Bool :=
  decide (years ≤ validityYears p c) &&
    match s with
    | .novice | .individual => true
    | .noviceFirstCD => (c == .C || c == .D) && years == 3
    | .age50 => decide (50 ≤ holderAge) && renewal

/-- Art. 7(3): a shortened period never exceeds the Art. 7(2) period. -/
theorem shortening_le (p : ValidityPolicy) (c : Category) (s : Shortening) (age : Nat)
    (r : Bool) (y : Nat) (h : shorteningAllowed p c s age r y = true) :
    y ≤ validityYears p c := by
  simp only [shorteningAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 7(2): expiry date of a period of `years` from `issue`. -/
def expiry (issue : Date) (years : Nat) : Date := issue.addMonths (12 * years)

/-- Art. 7(2): the expiry is never before the issue. -/
theorem issue_le_expiry {issue : Date} (hd : issue.Valid) (years : Nat) :
    issue ≤ expiry issue years :=
  Date.toDays_le_addMonths hd _

/-- Art. 7(2)(a) and (b): the periods apply to licences issued from 19 January 2013. -/
def hasValidityPeriod (issued : Date) : Bool := decide (application ≤ issued)

/-- Art. 2(2): the host State may renew a licence without period from 2 years after the holder
took up normal residence. -/
def hostRenewalFrom (residenceStart : Date) : Date := residenceStart.addMonths 24

/-! ## Normal residence (Art. 12) -/

/-- Art. 12: the facts about where a person lives (Member States as numbers). -/
structure Residence where
  /-- Art. 12: place of personal ties. -/
  personalPlace : Nat
  /-- Art. 12: place of occupational ties, if any. -/
  occupationalPlace : Option Nat := none
  /-- Art. 12: days per calendar year spent at the place of personal ties. -/
  daysAtPersonal : Nat := 365
  /-- Art. 12: days per calendar year spent at the place of occupational ties. -/
  daysAtOccupational : Nat := 0
  /-- Art. 12, second paragraph: returns regularly to the place of personal ties. -/
  returnsRegularly : Bool := false
  /-- Art. 12, second paragraph: task of a definite duration at the other place. -/
  definiteTask : Bool := false
  /-- Art. 12, second paragraph: the other place is attended for university or school. -/
  studying : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12: the minimum days per calendar year. -/
def residenceDays : Nat := 185

/-- Art. 12: the normal residence, if any (Assumption 7). -/
def normalResidence (r : Residence) : Option Nat :=
  match r.occupationalPlace with
  | none => if residenceDays ≤ r.daysAtPersonal then some r.personalPlace else none
  | some o =>
    if o == r.personalPlace || r.studying || r.returnsRegularly || r.definiteTask then
      (if residenceDays ≤ r.daysAtPersonal || o != r.personalPlace then some r.personalPlace
       else none)
    else if residenceDays ≤ r.daysAtOccupational then some o
    else if residenceDays ≤ r.daysAtPersonal then some r.personalPlace
    else none

/-- Art. 12, second paragraph: studies never move the normal residence. -/
theorem studying_keeps_residence (r : Residence) (o : Nat) (ho : r.occupationalPlace = some o)
    (hs : r.studying = true) (hne : o ≠ r.personalPlace) :
    normalResidence r = some r.personalPlace := by
  simp [normalResidence, ho, hs, hne]

/-- Art. 7(1)(e) and 7(3)(b): the State may issue or renew if the applicant is normally
resident there or has studied there for at least six months. -/
def competentState (ms : Nat) (r : Residence) (monthsStudyingInMs : Nat) : Bool :=
  normalResidence r == some ms || decide (6 ≤ monthsStudyingInMs)

/-! ## Issue (Arts. 4, 6(1), 7, 11(4)) -/

/-- Art. 7(1): the facts about an applicant for a category. -/
structure Applicant where
  age : Nat
  /-- Art. 4(3)(c)(i), Art. 7(1)(c): years of experience on A2. -/
  yearsOnA2 : Nat := 0
  held : List Category := []
  residence : Residence
  monthsStudying : Nat := 0
  /-- Art. 7(1)(a) and (b): the required tests and medical standards are met. -/
  testsPassed : Bool := true
  /-- Art. 4(7): the CPC age that applies to the applicant, if any (Assumption 10). -/
  cpcAge : Option Nat := none
  /-- Art. 7(5)(b): holds a licence issued by another Member State (Assumption 8). -/
  holdsOtherLicence : Bool := false
  /-- Art. 11(4): licence restricted, suspended or withdrawn in another Member State. -/
  restrictedElsewhere : Bool := false
  deriving Repr

/-- Art. 4, 6(1), 7(1), 7(5) and 11(4): the State `ms` may issue category `c`. -/
def mayIssue (o : AgeOptions) (ctx : EquivContext) (ms : Nat) (a : Applicant) (c : Category) :
    Bool :=
  (if c == .A then mayIssueA a.age a.yearsOnA2
   else decide (effectiveMinAge o a.cpcAge .none c ≤ a.age)) &&
    stagingOk ctx a.held c && competentState ms a.residence a.monthsStudying &&
    a.testsPassed && !a.holdsOtherLicence && !a.restrictedElsewhere

/-- Art. 4: an issued category (other than A) respects the minimum age. -/
theorem mayIssue_age (o : AgeOptions) (ctx : EquivContext) (ms : Nat) (a : Applicant)
    (c : Category) (hc : c ≠ .A) (h : mayIssue o ctx ms a c = true) :
    effectiveMinAge o a.cpcAge .none c ≤ a.age := by
  have hc' : (c == .A) = false := by simpa using hc
  simp only [mayIssue, hc', Bool.and_eq_true] at h
  simp at h
  exact h.1.1.1.1.1

/-- Art. 7(5) and 11(4): no issue to a holder of another licence or after a withdrawal. -/
theorem mayIssue_refused (o : AgeOptions) (ctx : EquivContext) (ms : Nat) (a : Applicant)
    (c : Category) (h : a.holdsOtherLicence = true ∨ a.restrictedElsewhere = true) :
    mayIssue o ctx ms a c = false := by
  rcases h with h | h <;> simp [mayIssue, h]

/-! ## Mutual recognition (Arts. 2, 4(6), 11(4)) -/

/-- Art. 2: a licence as recognised in another Member State. -/
structure Licence where
  issuer : Nat
  categories : List Category
  /-- Art. 7(2): expiry, `none` for licences issued without a period before 2013. -/
  expires : Option Date := none
  deriving Repr

/-- Art. 2(1), 4(6) third subparagraph, 4(7), 11(4) second subparagraph: `host` must recognise
the licence for category `c` on `d` for a holder aged `age` with the CPC age `cpcAge`, unless the
holder's licence is restricted, suspended or withdrawn on the host's own territory. -/
def recognised (l : Licence) (host : Nat) (d : Date) (age : Nat) (cpcAge : Option Nat)
    (restrictedInHost : Bool) (c : Category) : Bool :=
  entitled {} l.categories c && !restrictedInHost &&
    (match l.expires with | none => true | some e => decide (d ≤ e)) &&
    (host == l.issuer || decide (effectiveMinAge defaultAges cpcAge .none c ≤ age))

/-- Art. 4(6): once the default age is reached the licence is recognised everywhere it is
recognised in the issuing State. -/
theorem recognised_everywhere (l : Licence) (host : Nat) (d : Date) (age : Nat)
    (cpc : Option Nat) (r : Bool) (c : Category) (h : recognised l l.issuer d age cpc r c = true)
    (ha : effectiveMinAge defaultAges cpc .none c ≤ age) :
    recognised l host d age cpc r c = true := by
  simp only [recognised, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Or.inr ha⟩

/-! ## National equivalences (Art. 6(3) and (4)) -/

/-- Art. 6(3)(a): on its territory a State may let B holders drive motor tricycles over
15 kW from 21. -/
def bHeavyTricycleOption (age : Nat) : Bool := decide (minAgeHeavyTricycle ≤ age)

/-- Art. 6(4)(c): alternatively fuelled goods vehicles of 3 500 to 4 250 kg under a B licence
held two years, until the repeal of the point on 26 November 2027. -/
def altFuelOption (d : Date) (v : Vehicle) (yearsHoldingB : Nat) (excessDueToPropulsion : Bool) :
    Bool :=
  decide (d < art6_4cRepealDate) && v.kind == .motorVehicle && decide (3500 < v.maxMassKg) &&
    decide (v.maxMassKg ≤ 4250) && v.trailerKg == 0 && decide (2 ≤ yearsHoldingB) &&
    excessDueToPropulsion

/-- Art. 6(4)(a): D1 minibuses of at most 3 500 kg for non-commercial social purposes by B
holders over 21 who have held B for two years, as volunteers. -/
def socialMinibusOption (v : Vehicle) (age yearsHoldingB : Nat)
    (nonCommercialVoluntary : Bool) : Bool :=
  isD1Tractor v && decide (v.maxMassKg ≤ 3500) && decide (21 < age) &&
    decide (2 ≤ yearsHoldingB) && nonCommercialVoluntary

/-! ## Non-vacuity -/

/-- Arts. 7(1) and 12: an 18-year-old living all year in State 1. -/
def witnessApplicant : Applicant := { age := 18, residence := { personalPlace := 1 } }

/-- Art. 4(4)(b): a 1 500 kg car with a 700 kg trailer. -/
def witnessCar : Vehicle :=
  { kind := .motorVehicle, maxMassKg := 1500, passengers := 4, trailerKg := 700 }

/-- Art. 4(4)(b) and (c): the same car with a 3 000 kg trailer (4 500 kg in all). -/
def witnessCarHeavyTrailer : Vehicle := { witnessCar with trailerKg := 3000 }

/-- Non-vacuity witness (Arts. 4(4)(b), 7(1), 12): an 18-year-old resident of State 1 may be
issued B there and may then drive a 1 500 kg car with a 700 kg trailer. -/
theorem witness :
    mayIssue defaultAges {} 1 witnessApplicant .B = true ∧ mayDrive {} [.B] witnessCar = true ∧
      mayDrive {} [.B] witnessCarHeavyTrailer = false := by decide

end EuLaw.Transport.DrivingLicences
