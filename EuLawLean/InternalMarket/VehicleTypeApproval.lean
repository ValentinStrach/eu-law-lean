import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2018/858: approval and market surveillance of motor vehicles

Regulation (EU) 2018/858 of the European Parliament and of the Council of 30 May 2018 on the
approval and market surveillance of motor vehicles and their trailers, and of systems,
components and separate technical units intended for such vehicles, amending Regulations (EC)
No 715/2007 and (EC) No 595/2009 and repealing Directive 2007/46/EC, OJ L 151, 14.6.2018, p. 1,
ELI <http://data.europa.eu/eli/reg/2018/858/oj>, CELEX 32018R0858.

Version used: the consolidated text 02018R0858-20260802, retrieved from CELLAR on 11 December
2026. It includes Regulation (EU) 2019/2144 (M1), Delegated Regulations 2021/1244 (M2),
2021/1445 (M3), 2022/2236 (M4, fully automated vehicles in Annex V), Regulation (EU) 2024/1257
(M5, Euro 7: Art. 84(3a) and (3b)), 2024/1610 (M6), 2024/1689 (M7), Delegated Regulations
2026/1188 (M8, Annex II) and 2026/699 (M9, Annex X). Amending acts not yet consolidated were
checked: Regulation (EU) 2024/1252 (Art. 41) adds entry G15 to Annex II; Regulation (EU)
2026/1738 (Annex XI) replaces entry G13 and related rows of Annex II; Delegated Regulation
2026/1753 amends Annex II (title read on CELLAR). None of them changes the provisions modelled
here.

No proposal amending the Regulation is modelled.

## Modelled

* Scope (Art. 2) and the definitions it relies on (Art. 3(15) to (17), (25) to (27)).
* Vehicle categories M1 to O4 (Art. 4(1)), with the categorisation criteria of Annex I:
  counting of seating positions (Introductory part, points 1.4, 2.1.3(b), 2.1.6), the criteria
  for category N (Part A, points 3.5 and 3.6.1) and the fall-back to M1 (point 3.8.1).
* Importers and distributors treated as manufacturers (Art. 20), identification of economic
  operators (Art. 21).
* Type-approval procedures (Art. 22), applications (Art. 23), conditions for granting and
  refusing (Art. 26(1), (2), (5), (6)) and retention of the information package (Art. 26(4)).
* Certificate of conformity in paper and electronic format (Arts. 36(1) to (3), 37(1), (2),
  (4), (10)) and registration (Art. 48).
* Small series (Arts. 41 to 43, Annex V Part A), individual vehicle approvals (Arts. 44 to 47),
  end-of-series vehicles (Art. 49, Annex V Part B).
* Market surveillance tests (Art. 8(2) to (7)).
* Penalties (Art. 84) and the Commission's administrative fines (Art. 85(1)).
* Entry into force and application (Art. 91).

Not modelled: the obligations of Member States, authorities and economic operators of
Arts. 5 to 7 and 9 to 19, the information folder (Arts. 24 and 25), notifications (Art. 27),
type-approval certificates and conformity of production (Arts. 28 to 35), plates and marks
(Art. 38), new technologies (Arts. 39 and 40), safeguard procedures (Arts. 50 to 54), parts and
equipment (Arts. 55 and 56), repair and maintenance information (Arts. 61 to 66), technical
services (Arts. 67 to 81), delegation and committee (Arts. 82 and 83), transitional provisions
(Arts. 86 to 90) and the technical content of the Annexes other than Annex I Part A and
Annex V. The judgments of the Court that CELLAR links to the Regulation (C-390/21, C-296/22,
C-319/22) interpret Art. 61, which is not modelled; none is relied on.

## Checked figures and rules

* Art. 2(1) to (4): M, N and O vehicles for public roads; four excluded classes; three classes
  that may opt in; racing vehicles and prototypes only by individual approval.
* Art. 4(1): M1 at most 8 seating positions besides the driver and no standing space; M2 and M3
  more than 8, split at 5 tonnes; N1 at most 3.5 t, N2 up to 12 t, N3 above; O1 at most
  0.75 t, O2 up to 3.5 t, O3 up to 10 t, O4 above.
* Annex I, Part A, point 3.5: at most 6 seating positions besides the driver for N1, 8 for N2
  and N3; point 3.6.1: P - M >= 100 kg (N = 0), P - (M + 68 N) >= 150 kg (0 < N <= 2),
  P - (M + 68 N) >= 68 N (N > 2).
* Art. 8(2): one test for every 40 000 new motor vehicles registered in the preceding year, at
  least five; Art. 8(3): at least 20 % emission tests above five tests a year; Art. 8(6): plan by
  1 March; Art. 8(7): report by 30 September of the year after the two-year period.
* Art. 21: information kept 10 years (vehicles) and five years (systems, components, separate
  technical units, parts, equipment) after placing on the market.
* Art. 22(1), (2): whole vehicles step-by-step, single-step or mixed, and multi-stage for
  incomplete or completed vehicles; single-step only for systems, components, separate
  technical units; Art. 22(6): single-manufacturer multi-stage does not count for Arts. 41, 42,
  49.
* Art. 26(4): information package kept 10 years after the end of validity.
* Art. 36(2), Art. 37(1): electronic certificate of conformity from 5 July 2026; Art. 36(3):
  duplicates for 10 years after the date of manufacture, at no more than cost.
* Annex V, Part A, point 1 (Art. 41): M1 and N1 1 500; M2, M3, N2, N3 0, or 1 500 for fully
  automated vehicles from 6 December 2022; O 0. Point 2 (Art. 42): 250 for every category
  except O1 and O2 (500).
* Art. 43(4): deemed acceptance after two months.
* Art. 49(2): 12 months (complete) or 18 months (completed) from expiry; Art. 49(3): decision
  within three months. Annex V, Part B, point 1: 10 % (M1) or 30 % (other categories) of the
  previous year's entries into service, or 100 vehicles when that share is below 100; point 2:
  certificate valid at least three months after issue.
* Art. 85(1): at most EUR 30 000 per non-compliant vehicle, system, component or separate
  technical unit; not in addition to national penalties for the same infringement; no
  proceedings after a final national decision.
* Art. 91: entry into force on the twentieth day after publication (4 July 2018); application
  from 1 September 2020; from 5 July 2020 no refusal of a complying new type.

## Assumptions

* Masses are technically permissible maximum laden masses in kilograms (Annex I, point 1.4);
  "not exceeding" is read as `≤`. Classification masses of Annex I, point 2.2, are inputs.
* Art. 4(1)(a): a passenger vehicle with at most eight seating positions besides the driver and
  space for standing passengers fits no category (M1 excludes standing space, M2 and M3 need
  more than eight seating positions); `categorise` returns `none` and Annex I, Part A, point 1,
  allows no approval. This gap is proved (`art4_gap`).
* Annex I, Part A, point 3: a goods vehicle that fails the category N criteria is categorised
  as a passenger vehicle under Art. 4(1)(a); point 3.8.1 states this (M1) only for N1, and the
  rule is extended to N2 and N3. The qualitative criteria of points 3.2 to 3.4 and 3.8.2 to
  3.8.3 are one Boolean input.
* Art. 8(2): "one for every 40 000" is rounded down; Art. 8(3): "at least 20 %" is rounded up,
  and "carrying out more than five tests" refers to the tests actually carried out, including
  those carried out for it under Art. 8(4) and (5).
* Annex V, Part B, point 1: the percentage is rounded down, and the 100-vehicle floor makes
  the cap the larger of the share and 100.
* Art. 49(2): the 12- and 18-month windows run from the day of expiry and end on the
  corresponding day (Reg. 1182/71, Art. 3(2)(c)); they are windows of permission, so the
  working-day extension of Art. 3(4) is not applied. The decision periods of Arts. 43(4) and
  49(3) are time limits and use the full Reg. 1182/71 rules.
* Art. 36(2) and 37(1): the date tested is the date on which the vehicle is delivered with its
  certificate.
* Annex V, Part A, point 1: no delegated act under Art. 41(5) has yet set limits for manually
  driven M2, M3, N2 and N3 vehicles; the consolidated text still shows 0.
* Art. 84(2): points (a) to (c) apply to economic operators and technical services, point (d)
  to technical services only; manufacturers are economic operators and so also bear (2) and (3).
* Art. 85(1): amounts are in euro cents; the fine is assessed per non-compliant unit and each
  unit amount is capped at EUR 30 000 (`assessedFine`).
-/

namespace EuLaw.InternalMarket.VehicleTypeApproval

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(2)(a) to (d): vehicles to which the Regulation does not apply. -/
inductive Exclusion where
  /-- Art. 2(2)(a): agricultural or forestry vehicles (Reg. 167/2013). -/
  | agriculturalOrForestry
  /-- Art. 2(2)(b): two- or three-wheel vehicles and quadricycles (Reg. 168/2013). -/
  | twoThreeWheelOrQuadricycle
  /-- Art. 2(2)(c): track-laying vehicles. -/
  | trackLaying
  /-- Art. 2(2)(d): vehicles for use by the armed services only. -/
  | armedServicesOnly
  deriving DecidableEq, Repr

/-- Art. 2(3) and (4): uses that make approval optional. -/
inductive SpecialUse where
  /-- Art. 2(1): an ordinary road vehicle. -/
  | ordinary
  /-- Art. 2(3)(a): construction sites, quarries, port or airport facilities. -/
  | constructionSite
  /-- Art. 2(3)(b): civil protection, fire services, forces maintaining public order. -/
  | civilProtection
  /-- Art. 2(3)(c): self-propelled work vehicles unsuitable for passengers or goods. -/
  | selfPropelledWork
  /-- Art. 2(4)(a): vehicles intended exclusively for racing on roads. -/
  | racing
  /-- Art. 2(4)(b): prototypes used on the road for a specific test programme. -/
  | prototype
  deriving DecidableEq, Repr

/-- Art. 3(25) to (27): state of completion of a vehicle. -/
inductive Completion where
  /-- Art. 3(27): complete vehicle. -/
  | complete
  /-- Art. 3(25): incomplete vehicle, needing a further stage of completion. -/
  | incomplete
  /-- Art. 3(26): completed vehicle, resulting from the multi-stage type-approval. -/
  | completed
  deriving DecidableEq, Repr

/-- Arts. 2 to 4 and Annex I: the features of a vehicle used for scope and categorisation. -/
structure Vehicle where
  /-- Art. 3(16): power-driven (`false`: a trailer, Art. 3(17)). -/
  motor : Bool := true
  /-- Art. 3(16): number of wheels. -/
  wheels : Nat := 4
  /-- Art. 3(16): maximum design speed in km/h. -/
  designSpeedKmh : Nat := 180
  /-- Art. 4(1)(b): designed and constructed primarily for the carriage of goods
      (`false`: of passengers and their luggage, Art. 4(1)(a)). -/
  forGoods : Bool := false
  /-- Art. 4(1)(a), Annex I points 2.1: seating positions besides the driver's. -/
  seatsExDriver : Nat := 4
  /-- Art. 4(1)(a)(i): space for standing passengers. -/
  standingSpace : Bool := false
  /-- Art. 4(1), Annex I point 1.4: maximum mass (technically permissible maximum laden mass)
      in kg. -/
  maxMassKg : Nat := 1800
  /-- Art. 2(1): intended to be used on public roads. -/
  publicRoads : Bool := true
  /-- Art. 2(2): an excluded class, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 2(3) and (4): special use. -/
  use : SpecialUse := .ordinary
  /-- Art. 3(25) to (27): state of completion. -/
  completion : Completion := .complete
  deriving DecidableEq, Repr

/-- Art. 3(16): a motor vehicle is power-driven, has at least four wheels and a maximum design
    speed exceeding 25 km/h. -/
def Vehicle.isMotorVehicle (v : Vehicle) : Bool :=
  v.motor && decide (4 ≤ v.wheels) && decide (25 < v.designSpeedKmh)

/-- Art. 3(17): a trailer is a non-self-propelled vehicle designed to be towed. -/
def Vehicle.isTrailer (v : Vehicle) : Bool := !v.motor

/-- Art. 2: how the Regulation applies to a vehicle. -/
inductive ScopeResult where
  /-- Art. 2(1): within scope; approval is required. -/
  | mandatory
  /-- Art. 2(3): the manufacturer may apply for type-approval or individual approval. -/
  | optional
  /-- Art. 2(4): the manufacturer may apply for individual vehicle approval only. -/
  | individualOnly
  /-- Art. 2(1), (2): outside the Regulation. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1) to (4): the scope of the Regulation for a vehicle. -/
def scope (v : Vehicle) : ScopeResult :=
  if v.exclusion.isSome then .outside
  else if !(v.isMotorVehicle || v.isTrailer) then .outside
  else match v.use with
    | .constructionSite | .civilProtection | .selfPropelledWork => .optional
    | .racing | .prototype => .individualOnly
    | .ordinary => if v.publicRoads then .mandatory else .outside

/-- Art. 2(2): an excluded vehicle is outside the Regulation whatever its use. -/
theorem excluded_outside (v : Vehicle) (e : Exclusion) (h : v.exclusion = some e) :
    scope v = .outside := by
  simp [scope, h]

/-! ## Vehicle categories (Art. 4, Annex I) -/

/-- Art. 4(1): the ten vehicle categories. -/
inductive Category where
  /-- Art. 4(1)(a)(i). -/
  | M1
  /-- Art. 4(1)(a)(ii). -/
  | M2
  /-- Art. 4(1)(a)(iii). -/
  | M3
  /-- Art. 4(1)(b)(i). -/
  | N1
  /-- Art. 4(1)(b)(ii). -/
  | N2
  /-- Art. 4(1)(b)(iii). -/
  | N3
  /-- Art. 4(1)(c)(i). -/
  | O1
  /-- Art. 4(1)(c)(ii). -/
  | O2
  /-- Art. 4(1)(c)(iii). -/
  | O3
  /-- Art. 4(1)(c)(iv). -/
  | O4
  deriving DecidableEq, Repr

/-- Art. 4(1): the conditions of each category, transcribed point by point. -/
def fits (v : Vehicle) : Category → Bool
  | .M1 => v.isMotorVehicle && !v.forGoods && decide (v.seatsExDriver ≤ 8) && !v.standingSpace
  | .M2 => v.isMotorVehicle && !v.forGoods && decide (8 < v.seatsExDriver)
      && decide (v.maxMassKg ≤ 5000)
  | .M3 => v.isMotorVehicle && !v.forGoods && decide (8 < v.seatsExDriver)
      && decide (5000 < v.maxMassKg)
  | .N1 => v.isMotorVehicle && v.forGoods && decide (v.maxMassKg ≤ 3500)
  | .N2 => v.isMotorVehicle && v.forGoods && decide (3500 < v.maxMassKg)
      && decide (v.maxMassKg ≤ 12000)
  | .N3 => v.isMotorVehicle && v.forGoods && decide (12000 < v.maxMassKg)
  | .O1 => v.isTrailer && decide (v.maxMassKg ≤ 750)
  | .O2 => v.isTrailer && decide (750 < v.maxMassKg) && decide (v.maxMassKg ≤ 3500)
  | .O3 => v.isTrailer && decide (3500 < v.maxMassKg) && decide (v.maxMassKg ≤ 10000)
  | .O4 => v.isTrailer && decide (10000 < v.maxMassKg)

/-- Art. 4(1): the category of a vehicle, if any. -/
def categorise (v : Vehicle) : Option Category :=
  if v.isMotorVehicle then
    if v.forGoods then
      if v.maxMassKg ≤ 3500 then some .N1
      else if v.maxMassKg ≤ 12000 then some .N2 else some .N3
    else if v.seatsExDriver ≤ 8 then
      if v.standingSpace then none else some .M1
    else if v.maxMassKg ≤ 5000 then some .M2 else some .M3
  else if v.isTrailer then
    if v.maxMassKg ≤ 750 then some .O1
    else if v.maxMassKg ≤ 3500 then some .O2
    else if v.maxMassKg ≤ 10000 then some .O3 else some .O4
  else none

/-- Helper for Art. 4(1): a motor vehicle is not a trailer. -/
theorem not_motor_and_trailer (v : Vehicle) (h : v.isMotorVehicle = true) :
    v.isTrailer = false := by
  simp only [Vehicle.isMotorVehicle, Bool.and_eq_true] at h
  simp [Vehicle.isTrailer, h.1.1]

/-- Art. 4(1): the categories are mutually exclusive: a vehicle fits at most one category. -/
theorem category_unique (v : Vehicle) (c₁ c₂ : Category) (h₁ : fits v c₁ = true)
    (h₂ : fits v c₂ = true) : c₁ = c₂ := by
  have hx : v.isMotorVehicle = true → v.isTrailer = false := not_motor_and_trailer v
  cases c₁ <;> cases c₂ <;> simp_all [fits] <;> omega

/-- Art. 4(1): `categorise` returns a category whose conditions the vehicle meets. -/
theorem categorise_fits (v : Vehicle) (c : Category) (h : categorise v = some c) :
    fits v c = true := by
  have hx : v.isMotorVehicle = true → v.isTrailer = false := not_motor_and_trailer v
  unfold categorise at h
  repeat' split at h
  all_goals first
    | (simp only [reduceCtorEq] at h; done)
    | (simp only [Option.some.injEq] at h; subst h; simp_all [fits]; try omega)

/-- Art. 4(1): a vehicle that meets the conditions of a category is categorised in it, so
    the category is unique (`category_unique`) and computed by `categorise`. -/
theorem fits_categorise (v : Vehicle) (c : Category) (h : fits v c = true) :
    categorise v = some c := by
  cases hc : categorise v with
  | none =>
    exfalso
    have hx : v.isMotorVehicle = true → v.isTrailer = false := not_motor_and_trailer v
    unfold categorise at hc
    repeat' split at hc
    all_goals first
      | (simp only [reduceCtorEq] at hc; done)
      | (cases c <;> simp_all [fits] <;> omega)
  | some c' => rw [category_unique v c' c (categorise_fits v c' hc) h]

/-- Art. 4(1)(a): gap in the categories: a passenger vehicle with at most eight seating
    positions besides the driver and with space for standing passengers fits none of them. -/
theorem art4_gap (v : Vehicle) (hm : v.isMotorVehicle = true) (hp : v.forGoods = false)
    (hs : v.seatsExDriver ≤ 8) (hst : v.standingSpace = true) (c : Category) :
    fits v c = false := by
  have hx : v.isTrailer = false := not_motor_and_trailer v hm
  cases c <;> simp [fits, hm, hp, hst, hx] <;> omega

/-- Art. 4(1): the rank of a category within its group (1 for M1, N1, O1, and so on), used to
    compare mass bands. -/
def Category.rank : Category → Nat
  | .M1 | .N1 | .O1 => 1
  | .M2 | .N2 | .O2 => 2
  | .M3 | .N3 | .O3 => 3
  | .O4 => 4

/-- Art. 4(1)(b): for goods vehicles the rank of the category grows with the maximum mass. -/
theorem n_rank_mono (v w : Vehicle) (c d : Category) (hv : categorise v = some c)
    (hw : categorise w = some d) (hgv : v.forGoods = true) (hgw : w.forGoods = true)
    (hmv : v.isMotorVehicle = true) (hmw : w.isMotorVehicle = true)
    (hle : v.maxMassKg ≤ w.maxMassKg) : c.rank ≤ d.rank := by
  unfold categorise at hv hw
  simp only [hgv, hgw, hmv, hmw, ite_true] at hv hw
  by_cases a : v.maxMassKg ≤ 3500 <;> by_cases b : v.maxMassKg ≤ 12000 <;>
    by_cases a' : w.maxMassKg ≤ 3500 <;> by_cases b' : w.maxMassKg ≤ 12000 <;>
    simp [a, b, a', b'] at hv hw <;> subst hv <;> subst hw <;> simp [Category.rank] <;> omega

/-- Annex I, Introductory part, point 2.1.3(b): a bench seat counts one seating position per
    400 mm of width at cushion level (the exceptions of point 2.1.3(c) are not applied). -/
def benchPositions (widthMm : Nat) : Nat := widthMm / 400

/-- Annex I, Introductory part, points 2.1.3, 2.1.5 and 2.1.6: seating positions besides the
    driver's: individual seats (removable seats with anchors included), bench seats and areas
    for occupied wheelchairs. -/
def seatingPositions (individualSeats : Nat) (benchWidthsMm : List Nat)
    (wheelchairAreas : Nat) : Nat :=
  individualSeats + benchWidthsMm.foldr (fun w acc => benchPositions w + acc) 0
    + wheelchairAreas

/-- Annex I, Part A, point 3.6.1: goods-carrying capacity at least equal to the
    person-carrying capacity; `p` is the technically permissible maximum laden mass, `m` the
    mass in running order and `n` the seating positions besides the driver's (68 kg each). -/
def goodsCapacityOk (p m n : Nat) : Bool :=
  if n = 0 then decide (m + 100 ≤ p)
  else if n ≤ 2 then decide (m + 68 * n + 150 ≤ p)
  else decide (m + 68 * n + 68 * n ≤ p)

/-- Annex I, Part A, point 3.5: maximum seating positions besides the driver's in category N. -/
def nSeatLimit : Category → Nat
  | .N1 => 6
  | _ => 8

/-- Annex I, Part A, points 3.2 to 3.4 and 3.8.2 to 3.8.3: the qualitative criteria for
    category N, and the mass in running order needed for point 3.6. -/
structure NCriteria where
  /-- Points 3.2 to 3.4: separation from the loading area, or securing devices. -/
  separationOrSecuring : Bool := true
  /-- Points 3.8.2 and 3.8.3: loading aperture and cargo area criteria for N1. -/
  n1LoadingCriteria : Bool := true
  /-- Point 3.6.1: mass in running order `M` in kg, including goods equipment (point 3.6.2). -/
  massInRunningOrderKg : Nat
  deriving DecidableEq, Repr

/-- Annex I, Part A, points 3.2 to 3.8: whether a vehicle meets the criteria of category `c`
    of N. -/
def meetsNCriteria (v : Vehicle) (c : Category) (k : NCriteria) : Bool :=
  k.separationOrSecuring && decide (v.seatsExDriver ≤ nSeatLimit c)
    && goodsCapacityOk v.maxMassKg k.massInRunningOrderKg v.seatsExDriver
    && (c != .N1 || k.n1LoadingCriteria)

/-- Annex I, Part A, points 1 and 3: categorisation applying the criteria for category N. A
    goods vehicle that fails them is categorised as a passenger vehicle (point 3.8.1 for N1;
    extended to N2 and N3, see Assumptions). -/
def annexICategory (v : Vehicle) (k : NCriteria) : Option Category :=
  match categorise v with
  | some .N1 => if meetsNCriteria v .N1 k then some .N1 else categorise { v with forGoods := false }
  | some .N2 => if meetsNCriteria v .N2 k then some .N2 else categorise { v with forGoods := false }
  | some .N3 => if meetsNCriteria v .N3 k then some .N3 else categorise { v with forGoods := false }
  | other => other

/-- Annex I, Part A, point 3.8.1: a would-be N1 vehicle that fails one of the criteria and has
    no standing space is M1 (its seating positions, at most six, are within the M1 limit). -/
theorem n1_fail_is_M1 (v : Vehicle) (k : NCriteria) (h : categorise v = some .N1)
    (hf : meetsNCriteria v .N1 k = false) (hs : v.seatsExDriver ≤ 8)
    (hst : v.standingSpace = false) : annexICategory v k = some .M1 := by
  have hm : v.isMotorVehicle = true := by
    have := categorise_fits v .N1 h
    simp only [fits, Bool.and_eq_true] at this
    exact this.1.1
  simp only [annexICategory, h, hf]
  simp [categorise, Vehicle.isMotorVehicle] at hm ⊢
  simp [hm, hs, hst]

/-! ## Economic operators (Arts. 20 and 21) -/

/-- Art. 20(a), (b): the facts that make an importer or distributor a manufacturer. -/
structure ImporterConduct where
  /-- Art. 20(a): markets under its own name or trademark. -/
  ownNameOrTrademark : Bool := false
  /-- Art. 20(a): modifies the product so that it may no longer comply. -/
  modifiesCompliance : Bool := false
  /-- Art. 20(b): relies on a UN type-approval granted to a manufacturer outside the Union. -/
  unApprovalOutsideUnion : Bool := false
  /-- Art. 20(b): no manufacturer's representative can be identified in the Union. -/
  noRepresentative : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20: an importer or distributor bears the manufacturer's obligations. -/
def ImporterConduct.treatedAsManufacturer (c : ImporterConduct) : Bool :=
  c.ownNameOrTrademark || c.modifiesCompliance || (c.unApprovalOutsideUnion && c.noRepresentative)

/-- Art. 21: end of the period during which supply-chain information must be provided:
    10 years after placing on the market for vehicles, five years otherwise. -/
def identificationPeriodEnd (isVehicle : Bool) (placed : Date) : Date :=
  placed.addMonths (if isVehicle then 120 else 60)

/-! ## Type-approval procedures (Arts. 22, 23 and 26) -/

/-- Art. 3(7), (12) to (14): what is approved. -/
inductive Subject where
  /-- Art. 3(7): whole-vehicle type-approval. -/
  | wholeVehicle
  /-- Art. 3(12): system type-approval. -/
  | system
  /-- Art. 3(14): component type-approval. -/
  | component
  /-- Art. 3(13): separate technical unit type-approval. -/
  | separateTechnicalUnit
  deriving DecidableEq, Repr

/-- Art. 22(1) and Art. 3(8) to (11): the type-approval procedures. -/
inductive Procedure where
  /-- Art. 3(9): step-by-step. -/
  | stepByStep
  /-- Art. 3(10): single-step. -/
  | singleStep
  /-- Art. 3(11): mixed. -/
  | mixed
  /-- Art. 3(8): multi-stage. -/
  | multiStage
  deriving DecidableEq, Repr

/-- Art. 22(1) to (3): whether a procedure may be chosen. Multi-stage applies to incomplete or
    completed vehicles and to complete vehicles converted or modified by another manufacturer
    after completion (Art. 22(3) second subparagraph). -/
def procedureAvailable (s : Subject) (p : Procedure) (c : Completion)
    (convertedByAnother : Bool := false) : Bool :=
  match s, p with
  | .wholeVehicle, .multiStage => c != .complete || convertedByAnother
  | .wholeVehicle, _ => true
  | _, .singleStep => true
  | _, _ => false

/-- Art. 22(2): systems, components and separate technical units only by single-step. -/
theorem non_vehicle_single_step (s : Subject) (p : Procedure) (c : Completion) (b : Bool)
    (hs : s ≠ .wholeVehicle) (h : procedureAvailable s p c b = true) : p = .singleStep := by
  cases s <;> cases p <;> simp_all [procedureAvailable]

/-- Art. 22(6): a vehicle counts as built in multiple stages for Arts. 41, 42 and 49 only if
    more than one manufacturer built it. -/
def builtInMultipleStages (multiStageProcedure singleManufacturer : Bool) : Bool :=
  multiStageProcedure && !singleManufacturer

/-- Art. 23(2), (3): what happened to earlier applications for the same type. -/
structure ApplicationHistory where
  /-- Art. 23(2) first subparagraph, 23(3)(a): applied to or approved by another authority. -/
  appliedElsewhere : Bool := false
  /-- Art. 23(2)(a), 23(3)(b): an approval authority refused the type. -/
  refused : Bool := false
  /-- Art. 23(2)(b), 23(3)(c): an approval authority withdrew the approval. -/
  withdrawn : Bool := false
  /-- Art. 23(2)(c), 23(3)(d): the manufacturer revoked an application. -/
  revoked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(2), (3): a new application for a type is admissible only if no other application
    was made, and no refusal, withdrawal or revocation occurred. -/
def ApplicationHistory.admissible (h : ApplicationHistory) : Bool :=
  !(h.appliedElsewhere || h.refused || h.withdrawn || h.revoked)

/-- Art. 26(2), (5), (6): findings of the approval authority. -/
structure GrantFindings where
  /-- Art. 26(2)(a): conformity of production arrangements (Art. 31) verified. -/
  conformityOfProduction : Bool := true
  /-- Art. 26(2)(b): the declaration of Art. 23(3) submitted. -/
  declarationSubmitted : Bool := true
  /-- Art. 26(2)(c): the type complies with the applicable requirements. -/
  compliant : Bool := true
  /-- Art. 26(2)(d): systems, components and units covered by separate valid approvals. -/
  separateApprovalsValid : Bool := true
  /-- Art. 26(5): serious risk to safety, environment or public health despite compliance. -/
  seriousRisk : Bool := false
  /-- Art. 26(6): systems, components or units do not comply. -/
  partsNonCompliant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26(1), (2), (5), (6): whether the approval authority may grant the EU type-approval. -/
def mayGrant (s : Subject) (p : Procedure) (c : Completion) (alreadyApproved : Bool)
    (f : GrantFindings) : Bool :=
  procedureAvailable s p c && !alreadyApproved
    && f.conformityOfProduction && f.declarationSubmitted && f.compliant
    && (p == .singleStep || (f.separateApprovalsValid && !f.partsNonCompliant))
    && !f.seriousRisk

/-- Art. 26(5): a serious risk bars the approval even of a complying type. -/
theorem serious_risk_refused (s : Subject) (p : Procedure) (c : Completion) (a : Bool)
    (f : GrantFindings) (h : f.seriousRisk = true) : mayGrant s p c a f = false := by
  simp [mayGrant, h]

/-- Art. 26(1): only one EU type-approval per type. -/
theorem one_approval_per_type (s : Subject) (p : Procedure) (c : Completion)
    (f : GrantFindings) : mayGrant s p c true f = false := by
  simp [mayGrant]

/-- Art. 26(4) third subparagraph: end of retention of the information package, 10 years after
    the end of validity of the approval. -/
def packageRetentionEnd (validityEnd : Date) : Date := validityEnd.addMonths 120

/-! ## Certificate of conformity and registration (Arts. 36, 37 and 48) -/

/-- Arts. 36(2) and 37(1): date from which the electronic certificate of conformity applies. -/
def electronicCocDate : Date := ⟨2026, 7, 5⟩

/-- Art. 37(1), (4): the manufacturer must make the certificate available electronically,
    unless a Member State exempted national small series types. -/
def electronicCocRequired (d : Date) (nationalSmallSeriesExempted : Bool) : Bool :=
  electronicCocDate ≤ d && !nationalSmallSeriesExempted

/-- Art. 36(1), (2): a paper certificate must accompany the vehicle unless, from 5 July 2026,
    the certificate is available electronically under Art. 37(1). -/
def paperCocRequired (d : Date) (electronicAvailable : Bool) : Bool :=
  !(electronicCocDate ≤ d && electronicAvailable)

/-- Art. 36(1), (2): before 5 July 2026 a paper certificate is always required. -/
theorem paper_before_2026 (d : Date) (e : Bool) (h : d < electronicCocDate) :
    paperCocRequired d e = true := by
  have h' : d.toDays < electronicCocDate.toDays := h
  have : ¬ electronicCocDate ≤ d := fun hle => by
    have : electronicCocDate.toDays ≤ d.toDays := hle
    omega
  simp [paperCocRequired, this]

/-- Art. 36(3): last day on which the owner may obtain a duplicate, 10 years after the date of
    manufacture (Art. 3(58)). -/
def duplicateWindowEnd (manufactured : Date) : Date := manufactured.addMonths 120

/-- Art. 36(3): the manufacturer must issue a duplicate on request within 10 years, for a fee
    not exceeding the cost (amounts in cents). -/
def duplicateDue (manufactured request : Date) (feeCents costCents : Nat) : Bool :=
  request ≤ duplicateWindowEnd manufactured && decide (feeCents ≤ costCents)

/-- Art. 48(1): facts relevant to registration of a vehicle other than an end-of-series
    vehicle. -/
structure RegistrationCase where
  /-- Art. 48(1): whole-vehicle type-approval is mandatory or was obtained. -/
  approvalRequiredOrObtained : Bool := true
  /-- Art. 48(1): accompanied by a valid certificate of conformity (Arts. 36 and 37). -/
  validCoc : Bool := true
  /-- Art. 48(1) second subparagraph: the vehicle is incomplete. -/
  incomplete : Bool := false
  deriving DecidableEq, Repr

/-- Art. 48(1): the vehicle must be registered, the incomplete vehicle may be refused
    (`none`), or it must not be registered (`some false`). -/
def mustRegister (r : RegistrationCase) : Option Bool :=
  if r.approvalRequiredOrObtained && !r.validCoc then some false
  else if r.incomplete then none
  else some true

/-! ## Small series (Arts. 41 to 43, 48(2), Annex V Part A) -/

/-- Annex V, Part A, point 1: date from which fully automated M2, M3, N2 and N3 vehicles have a
    small series limit. -/
def fullyAutomatedDate : Date := ⟨2022, 12, 6⟩

/-- Annex V, Part A, point 1 (Art. 41): EU small series annual limit per type in the Union. -/
def euSmallSeriesLimit (c : Category) (fullyAutomated : Bool) (d : Date) : Nat :=
  match c with
  | .M1 | .N1 => 1500
  | .M2 | .M3 | .N2 | .N3 => if fullyAutomated && fullyAutomatedDate ≤ d then 1500 else 0
  | .O1 | .O2 | .O3 | .O4 => 0

/-- Annex V, Part A, point 2 (Art. 42): national small series annual limit per type and
    Member State. -/
def nationalSmallSeriesLimit : Category → Nat
  | .O1 | .O2 => 500
  | _ => 250

/-- Art. 41(1), (2): a Member State must grant an EU small series type-approval at the
    manufacturer's request when the type meets Appendix 1 to Part I of Annex II, is not a
    special purpose vehicle, and the annual units are within a non-zero limit. -/
def euSmallSeriesGrant (c : Category) (fullyAutomated : Bool) (d : Date) (units : Nat)
    (specialPurpose meetsAppendix1 : Bool) : Bool :=
  !specialPurpose && meetsAppendix1 && decide (0 < units)
    && decide (units ≤ euSmallSeriesLimit c fullyAutomated d)

/-- Art. 42(1): the limit set by a Member State may not exceed the Annex V figure. -/
def nationalLimitValid (c : Category) (memberStateLimit : Nat) : Bool :=
  decide (memberStateLimit ≤ nationalSmallSeriesLimit c)

/-- Art. 48(2): small series units made available, registered or entered into service in a
    year stay within the limit. -/
def withinAnnualLimit (units limit : Nat) : Bool := decide (units ≤ limit)

/-- Annex V, Part A, point 1: the EU limit never exceeds 1 500 units. -/
theorem eu_limit_le (c : Category) (fa : Bool) (d : Date) :
    euSmallSeriesLimit c fa d ≤ 1500 := by
  cases c <;> simp [euSmallSeriesLimit] <;> split <;> omega

/-- Annex V, Part A, point 2: the national limit never exceeds 500 units. -/
theorem national_limit_le (c : Category) : nationalSmallSeriesLimit c ≤ 500 := by
  cases c <;> simp [nationalSmallSeriesLimit]

/-- Annex V, Part A, point 1, Art. 41: trailers cannot obtain an EU small series approval. -/
theorem no_eu_small_series_trailers (c : Category) (fa : Bool) (d : Date) (u : Nat)
    (sp m : Bool) (hc : c = .O1 ∨ c = .O2 ∨ c = .O3 ∨ c = .O4) :
    euSmallSeriesGrant c fa d u sp m = false := by
  rcases hc with h | h | h | h <;> subst h <;> simp [euSmallSeriesGrant, euSmallSeriesLimit] <;>
    intros <;> omega

/-- Art. 43(4): last day for the Member States chosen by the manufacturer to decide on a national
    small series approval: two months after receipt (Reg. 1182/71). -/
def recognitionDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Art. 43(3), (4): the national small series approval is accepted when the Member State
    accepts it, or when no decision was communicated within the two months (deemed
    acceptance); `decision` is the day and content of a communicated decision. -/
def smallSeriesAccepted (hol : List Date) (receipt today : Date)
    (decision : Option (Date × Bool)) : Bool :=
  match decision with
  | some (d, accept) =>
      if d.toDays ≤ recognitionDeadline hol receipt then accept
      else decide (recognitionDeadline hol receipt < today.toDays)
  | none => decide (recognitionDeadline hol receipt < today.toDays)

/-! ## Individual vehicle approvals (Arts. 44 to 47) -/

/-- Arts. 44(2) and 45(2): who applies for an individual vehicle approval. -/
inductive Applicant where
  /-- The owner of the vehicle. -/
  | owner
  /-- The manufacturer. -/
  | manufacturer
  /-- The manufacturer's representative. -/
  | representative
  /-- The importer. -/
  | importer
  /-- Anyone else (for example a distributor not acting as importer). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 44(2) and 45(2): eligible applicants. -/
def Applicant.eligible : Applicant → Bool
  | .other => false
  | _ => true

/-- Arts. 44(1), 47: whether an individual approval procedure is available: not for incomplete
    vehicles (Art. 44(1) second subparagraph), not to obtain the first-stage approval or replace
    an intermediate stage of a multi-stage approval (Art. 47(2)). -/
def individualApprovalAvailable (c : Completion) (firstStageOrIntermediate : Bool)
    (a : Applicant) : Bool :=
  c != .incomplete && !firstStageOrIntermediate && a.eligible

/-- Art. 44(1), (3): a Member State must grant the EU individual approval when the vehicle
    meets Appendix 2 to Part I of Annex II (Part III for special purpose vehicles); compliance
    is checked without destructive tests. -/
def euIndividualApproval (c : Completion) (firstStageOrIntermediate : Bool) (a : Applicant)
    (meetsRequirements : Bool) : Bool :=
  individualApprovalAvailable c firstStageOrIntermediate a && meetsRequirements

/-- Arts. 44(3) and 45(3): destructive tests are not allowed. -/
def testAllowed (destructive : Bool) : Bool := !destructive

/-- Art. 45(5): a national individual approval must be issued when the vehicle conforms to the
    description and meets the alternative requirements set under Art. 45(1). -/
def nationalIndividualApproval (c : Completion) (firstStageOrIntermediate : Bool)
    (a : Applicant) (conformsToDescription meetsAlternative : Bool) : Bool :=
  individualApprovalAvailable c firstStageOrIntermediate a && conformsToDescription
    && meetsAlternative

/-- Arts. 43(1), 46(1): national approvals are valid only in the granting Member State. -/
def nationalValidIn (grantingState otherState : String) : Bool := grantingState == otherState

/-- Arts. 44(6), 46(3): another Member State must admit the vehicle: always with a valid EU
    individual approval; with a national individual approval unless it has reasonable grounds
    to believe the requirements are not equivalent or not met. -/
def admittedElsewhere (euApproval : Bool) (reasonableGrounds : Bool) : Bool :=
  euApproval || !reasonableGrounds

/-- Art. 44(6): reasonable grounds do not bar a vehicle with an EU individual approval. -/
theorem eu_individual_admitted (g : Bool) : admittedElsewhere true g = true := by
  simp [admittedElsewhere]

/-! ## End-of-series vehicles (Art. 49, Annex V Part B) -/

/-- Art. 49(2) with Art. 22(6): the end-of-series window in months: 12 for complete vehicles,
    18 for completed vehicles built by more than one manufacturer; none for incomplete
    vehicles (Annex V Part B covers complete and completed vehicles). -/
def eosMonths (c : Completion) (singleManufacturer : Bool) : Option Nat :=
  match c with
  | .complete => some 12
  | .completed => if singleManufacturer then some 12 else some 18
  | .incomplete => none

/-- Art. 49(1), (2): facts of an end-of-series vehicle. -/
structure EosVehicle where
  /-- Art. 3(25) to (27). -/
  completion : Completion := .complete
  /-- Art. 22(6): the multi-stage vehicle was built by a single manufacturer. -/
  singleManufacturer : Bool := false
  /-- Art. 49(1) second subparagraph: within the territory of the Union. -/
  inUnion : Bool := true
  /-- Art. 49(1) second subparagraph: covered by a valid EU type-approval when produced. -/
  validApprovalAtProduction : Bool := true
  /-- Art. 49(1) second subparagraph: registered or entered into service before expiry. -/
  registeredBeforeExpiry : Bool := false
  deriving DecidableEq, Repr

/-- Art. 49(1), (2): whether a Member State may register the vehicle on `reg`, the EU
    type-approval having expired on `expiry`. -/
def eosEligible (v : EosVehicle) (expiry reg : Date) : Bool :=
  match eosMonths v.completion v.singleManufacturer with
  | none => false
  | some n => v.inUnion && v.validApprovalAtProduction && !v.registeredBeforeExpiry
      && expiry ≤ reg && decide (reg.toDays ≤ (expiry.addMonths n).toDays)

/-- Art. 49(2): the window of a completed vehicle is never shorter than that of a complete one. -/
theorem eos_completed_longer (s : Bool) :
    eosMonths .complete s ≠ none ∧ ∀ a b, eosMonths .complete s = some a →
      eosMonths .completed false = some b → a ≤ b := by
  refine ⟨by simp [eosMonths], ?_⟩
  intro a b ha hb
  simp [eosMonths] at ha hb
  omega

/-- Art. 49(3): last day for the Member State to decide on a request, three months after
    receipt (Reg. 1182/71). -/
def eosDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Annex V, Part B, point 1: maximum number of end-of-series vehicles in a Member State:
    10 % (M1) or 30 % (other categories) of the vehicles of the types concerned entered into
    service in the previous year, or 100 if that share is lower. -/
def eosQuota (c : Category) (previousYear : Nat) : Nat :=
  max (previousYear * (if c == .M1 then 10 else 30) / 100) 100

/-- Annex V, Part B, point 2: the certificate of conformity was issued on or after the date of
    manufacture and remained valid at least three months before losing validity. -/
def eosCocCondition (manufactured cocIssued lostValidity : Date) : Bool :=
  manufactured ≤ cocIssued && cocIssued.addMonths 3 ≤ lostValidity

/-- Annex V, Part B, point 1: the quota is at least 100 vehicles. -/
theorem eosQuota_ge (c : Category) (n : Nat) : 100 ≤ eosQuota c n := Nat.le_max_right _ _

/-- Annex V, Part B, point 1: the quota grows with the previous year's registrations. -/
theorem eosQuota_mono (c : Category) {a b : Nat} (h : a ≤ b) : eosQuota c a ≤ eosQuota c b := by
  unfold eosQuota
  have : a * (if c == .M1 then 10 else 30) / 100 ≤ b * (if c == .M1 then 10 else 30) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Annex V, Part B, point 1: the M1 quota never exceeds the quota of another category. -/
theorem eosQuota_M1_le (c : Category) (n : Nat) : eosQuota .M1 n ≤ eosQuota c n := by
  unfold eosQuota
  by_cases h : c = .M1
  · subst h; exact Nat.le_refl _
  · have hc : (c == .M1) = false := by simp [h]
    have : n * 10 / 100 ≤ n * 30 / 100 := Nat.div_le_div_right (by omega)
    simp only [hc]
    simp
    omega

/-! ## Market surveillance (Art. 8) -/

/-- Art. 8(2): minimum number of tests per year: one for every 40 000 new motor vehicles
    registered in the preceding year, at least five. -/
def minTests (registeredPreviousYear : Nat) : Nat := max (registeredPreviousYear / 40000) 5

/-- Art. 8(3): minimum number of emission-related tests: at least 20 % of the minimum number,
    for authorities carrying out more than five tests a year (rounded up). -/
def minEmissionTests (testsCarriedOut registeredPreviousYear : Nat) : Nat :=
  if 5 < testsCarriedOut then (minTests registeredPreviousYear * 20 + 99) / 100 else 0

/-- Art. 8(2) to (5): tests counted for a Member State: its own, those carried out by another
    Member State by agreement (Art. 8(4)) and those carried out by the Commission (Art. 8(5)). -/
def testsCounted (own byOtherState byCommission : Nat) : Nat := own + byOtherState + byCommission

/-- Art. 8(2), (3): whether a Member State met its yearly test obligations. -/
def surveillanceCompliant (registeredPreviousYear tests emissionTests : Nat) : Bool :=
  decide (minTests registeredPreviousYear ≤ tests)
    && decide (minEmissionTests tests registeredPreviousYear ≤ emissionTests)

/-- Art. 8(6): deadline for the yearly overview of planned checks. -/
def overviewDeadline (year : Nat) : Date := ⟨year, 3, 1⟩

/-- Art. 8(7): deadline for the report on the two-year period ending in `lastYear`. -/
def reportDeadline (lastYear : Nat) : Date := ⟨lastYear + 1, 9, 30⟩

/-- Art. 8(2): at least five tests. -/
theorem minTests_ge_five (n : Nat) : 5 ≤ minTests n := Nat.le_max_right _ _

/-- Art. 8(2): the minimum grows with registrations. -/
theorem minTests_mono {a b : Nat} (h : a ≤ b) : minTests a ≤ minTests b := by
  unfold minTests
  have : a / 40000 ≤ b / 40000 := Nat.div_le_div_right h
  omega

/-- Art. 8(3): the emission tests never exceed the minimum number of tests. -/
theorem minEmissionTests_le (t n : Nat) : minEmissionTests t n ≤ minTests n := by
  unfold minEmissionTests
  split <;> omega

/-! ## Penalties and administrative fines (Arts. 84 and 85) -/

/-- Art. 84(2) to (3b): who infringes. -/
inductive Actor where
  /-- An economic operator other than the manufacturer. -/
  | economicOperator
  /-- A manufacturer (also an economic operator). -/
  | manufacturer
  /-- A technical service. -/
  | technicalService
  /-- An independent operator. -/
  | independentOperator
  deriving DecidableEq, Repr

/-- Art. 84(2) to (3b): the minimum list of infringements. -/
inductive Infringement where
  /-- Art. 84(2)(a): false declarations. -/
  | falseDeclaration
  /-- Art. 84(2)(b): falsifying test results for type-approval or market surveillance. -/
  | falsifyingTestResults
  /-- Art. 84(2)(c): withholding data that could lead to recall, refusal or withdrawal. -/
  | withholdingData
  /-- Art. 84(2)(d): technical service not meeting designation requirements. -/
  | designationNonCompliance
  /-- Art. 84(3)(a): refusal to provide access to information. -/
  | refusalOfAccess
  /-- Art. 84(3)(b): marketing without approval, or falsifying documents with that intent. -/
  | marketingWithoutApproval
  /-- Art. 84(3)(c), (3b): tampering with the vehicle and its systems. -/
  | tampering
  /-- Art. 84(3a)(a): falsifying in-service conformity test results. -/
  | falsifyingInServiceResults
  /-- Art. 84(3a)(b): manipulation devices or strategies. -/
  | manipulationDevices
  /-- Art. 84(3a)(c): M or N vehicles without the required driver warning systems. -/
  | missingDriverWarning
  deriving DecidableEq, Repr

/-- Art. 84(2) to (3b): whether Member States must provide penalties for the infringement by
    the actor. -/
def penaltyRequired : Actor → Infringement → Bool
  | .technicalService, .falseDeclaration | .technicalService, .falsifyingTestResults
  | .technicalService, .withholdingData | .technicalService, .designationNonCompliance => true
  | .technicalService, _ => false
  | .independentOperator, .tampering => true
  | .independentOperator, _ => false
  | .economicOperator, .designationNonCompliance => false
  | .economicOperator, .falsifyingInServiceResults | .economicOperator, .manipulationDevices
  | .economicOperator, .missingDriverWarning => false
  | .economicOperator, _ => true
  | .manufacturer, .designationNonCompliance => false
  | .manufacturer, _ => true

/-- Art. 84(3b): tampering must be penalised for every actor except technical services. -/
theorem tampering_penalised (a : Actor) (h : a ≠ .technicalService) :
    penaltyRequired a .tampering = true := by
  cases a <;> simp_all [penaltyRequired]

/-- Art. 84(4): a Member State reports on penalties only for a year in which it imposed some. -/
def penaltyReportDue (penaltiesImposed : Nat) : Bool := decide (0 < penaltiesImposed)

/-- Art. 85(1) second subparagraph: maximum fine per non-compliant unit, EUR 30 000 in cents. -/
def fineCapPerUnit : Nat := 3000000

/-- Art. 85(1): maximum total fine for `units` non-compliant vehicles, systems, components or
    separate technical units. -/
def fineCap (units : Nat) : Nat := 3000000 * units

/-- Art. 85(1): the fine assessed per non-compliant unit, each unit amount capped. -/
def assessedFine : List Nat → Nat
  | [] => 0
  | a :: l => min a fineCapPerUnit + assessedFine l

/-- Art. 85(1): the assessed fine respects the cap of EUR 30 000 per non-compliant unit. -/
theorem assessedFine_le_cap : ∀ l : List Nat, assessedFine l ≤ fineCap l.length
  | [] => by simp [assessedFine, fineCap]
  | a :: l => by
    have ih := assessedFine_le_cap l
    have hm : min a fineCapPerUnit ≤ 3000000 := Nat.min_le_right _ _
    simp only [assessedFine, fineCap, List.length_cons] at ih ⊢
    rw [Nat.mul_succ]
    omega

/-- Art. 85(1): the cap grows with the number of non-compliant units. -/
theorem fineCap_mono {a b : Nat} (h : a ≤ b) : fineCap a ≤ fineCap b := by
  unfold fineCap; omega

/-- Art. 85(1): facts conditioning a Commission fine. -/
structure FineCase where
  /-- Art. 85(1): the Commission takes a decision under Art. 53. -/
  art53Decision : Bool := true
  /-- Art. 85(1) second subparagraph: a national penalty under Art. 84 for the same
      infringement. -/
  nationalPenaltySameInfringement : Bool := false
  /-- Art. 85(1) third subparagraph: a final national decision penalising or clearing the
      operator for the infringement. -/
  finalNationalDecision : Bool := false
  /-- Number of non-compliant units registered or made available on the Union market. -/
  units : Nat
  deriving DecidableEq, Repr

/-- Art. 85(1): whether the Commission may impose a fine of `fineCents`. -/
def fineLawful (c : FineCase) (fineCents : Nat) : Bool :=
  c.art53Decision && !c.nationalPenaltySameInfringement && !c.finalNationalDecision
    && decide (fineCents ≤ fineCap c.units)

/-- Art. 85(1): a lawful fine never exceeds EUR 30 000 per non-compliant unit. -/
theorem fineLawful_le (c : FineCase) (f : Nat) (h : fineLawful c f = true) :
    f ≤ 3000000 * c.units := by
  simp only [fineLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 85(1) third subparagraph: no fine after a final national decision. -/
theorem no_fine_after_final (c : FineCase) (f : Nat) (h : c.finalNationalDecision = true) :
    fineLawful c f = false := by
  simp [fineLawful, h]

/-! ## Entry into force and application (Art. 91) -/

/-- Art. 91 first paragraph: the date of publication in OJ L 151 (14 June 2018) from which
    entry into force is counted. -/
def published : Date := ⟨2018, 6, 14⟩

/-- Art. 91 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 91 second paragraph: date of application. -/
def applicationDate : Date := ⟨2020, 9, 1⟩

/-- Art. 91 third paragraph: from 5 July 2020 complying new types may not be refused at the
    manufacturer's request. -/
def earlyApplicationDate : Date := ⟨2020, 7, 5⟩

/-- Art. 91: the Regulation entered into force on 4 July 2018. -/
theorem inForce_eq : inForce = ⟨2018, 7, 4⟩ := by decide

/-- Art. 91: entry into force, early application and application are in order. -/
theorem art91_order : inForce ≤ earlyApplicationDate ∧ earlyApplicationDate ≤ applicationDate ∧
    applicationDate ≤ electronicCocDate := by decide

end EuLaw.InternalMarket.VehicleTypeApproval
