import EuLawLean.Time.Calendar
import EuLawLean.InternalMarket.VehicleTypeApproval

/-!
# Directive 92/6/EEC: speed limitation devices for certain categories of motor vehicles

Source: Council Directive 92/6/EEC of 10 February 1992 on the installation and use of speed
limitation devices for certain categories of motor vehicles in the Community, OJ L 57, 2.3.1992,
p. 27, ELI <http://data.europa.eu/eli/dir/1992/6/oj>, CELEX 31992L0006.

Version used: the consolidated text 01992L0006-20021204, retrieved from CELLAR, which includes
Directive 2002/85/EC of the European Parliament and of the Council of 5 November 2002 (OJ L 327,
4.12.2002, p. 8) and the corrigendum OJ L 244, 30.9.1993, p. 34. CELLAR records no amending act
after Directive 2002/85. The text of the original Directive (before 2002/85) and of Directive
2002/85 itself were not read in this run: the changes made by 2002/85 are identified only from
the consolidated text (the extension to M2, to M3 of 5 to 10 tonnes and to N2 in Art. 4(2), the
grandfathering of Art. 2, second paragraph, and of Art. 5(1), second sentence, the temporary
exemption of Art. 4(3) and the review of Art. 6a). Pending proposals were not checked against
their text; none is modelled.

No judgment of the Court of Justice is linked to the Directive by CELLAR; none is cited.

## Units

Speeds in km/h, masses in kg (the "maximum mass" of the Directive is `maxMassKg` of
`InternalMarket.VehicleTypeApproval.Vehicle`), dates as `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 1: a motor vehicle is a power-driven vehicle of category M2, M3, N2 or N3, intended for
  use on the road, with at least four wheels and a maximum design speed exceeding 25 km/h. The
  categories are those of Annex II to Directive 70/156/EEC; they are taken from
  `InternalMarket.VehicleTypeApproval` (Art. 4 of Regulation 2018/858, which succeeds it).
* Art. 2, first paragraph: M2 and M3 may be used on the road only if fitted with a speed
  limitation device set so that their speed cannot exceed 100 km/h. Second paragraph: M3 vehicles
  registered before 1 January 2005 with a maximum mass exceeding 10 tonnes may keep devices on
  which the maximum speed is set at 100 km/h.
* Art. 3(1): N2 and N3: 90 km/h. Art. 3(2): for vehicles registered in its territory and used
  exclusively for the transport of dangerous goods, a Member State may require a setting below
  90 km/h.
* Art. 4(1): M3 above 10 tonnes and N3: registered from 1 January 1994, from 1 January 1994;
  registered between 1 January 1988 and 1 January 1994, from 1 January 1995 (national and
  international transport) or 1 January 1996 (exclusively national transport).
* Art. 4(2): M2, M3 above 5 and up to 10 tonnes, and N2, at the latest: registered from
  1 January 2005; registered between 1 October 2001 and 1 January 2005 and complying with the
  limit values of Directive 88/77/EEC, from 1 January 2006 (national and international) or
  1 January 2007 (solely national).
* Art. 4(3): for no more than three years from 1 January 2005, a Member State may exempt M2 and
  N2 of more than 3,5 and up to 7,5 tonnes, in the national register and not travelling in
  another Member State.
* Art. 5(1): devices must meet the Annex to Directive 92/24/EEC; vehicles registered before
  1 January 2005 may keep devices meeting national technical requirements. Art. 5(2): installed
  by workshops or bodies approved by the Member States.
* Art. 6: Arts. 2 and 3 do not apply to vehicles of the armed forces, civil defence, fire and
  other emergency services and forces maintaining public order; nor to vehicles that by
  construction cannot exceed the limits, vehicles used for scientific tests on roads, and vehicles
  used only for public services in urban areas.
* Art. 6a: Commission assessment, within the road safety action programme 2002 to 2010, of
  extending the speeds to M2 and to N2 of 7,5 tonnes or less.
* Art. 7: transposition before 1 October 1993, with a reference to the Directive and
  communication of the national texts. Art. 8: addressed to the Member States.

## Assumptions

* Art. 4(1)(b) and 4(2)(b): "between" date A "and" date B includes A and excludes B, since
  vehicles registered on date B fall under point (a).
* Art. 4(2): "at the latest" gives the latest date; a Member State may apply Arts. 2 and 3
  earlier. The module returns the latest date required by the Directive.
* Vehicles of the Art. 4(1) group registered before 1 January 1988, and Art. 4(2) vehicles
  registered before 1 October 2001 or not meeting the Directive 88/77 limit values, are not
  required by the Directive to be fitted (`applicationDate` is `none`).
* Art. 2, second paragraph: "set at 100 kilometres per hour" is read as a set speed of at most
  100 km/h, as against the first paragraph, under which the speed actually reachable may not
  exceed 100 km/h.
* Art. 4(3): the mass bracket of 3,5 to 7,5 tonnes qualifies N2 only (M2 is at most 5 tonnes),
  consistently with Art. 6a, which names "category M2 vehicles and ... category N2 vehicles with
  a maximum mass of 7,5 tonnes or less". The three years end on 1 January 2008 (exclusive).
* Art. 4(3): `Case.travelsAbroad` defaults to `true`, so the exemption applies only when the
  vehicle is stated not to travel on the territory of another Member State.
* Art. 6, second indent of the second paragraph: "cannot drive faster than the limits" compares
  the maximum design speed with the limit of Art. 2 or 3, not with a lower Art. 3(2) setting.
* Compliance with Directive 92/24 or with national requirements, approval of the installer, and
  compliance with Directive 88/77 limit values are Boolean inputs. Tamper-proofing is a matter
  for the Annex to Directive 92/24 (the recitals of 92/6 only say that fraud must not be
  possible); it is not modelled separately.
-/

namespace EuLaw.Transport.SpeedLimiters

open EuLaw.Time
open EuLaw.InternalMarket.VehicleTypeApproval (Category Vehicle categorise)

/-! ## Art. 1: scope -/

/-- Art. 1: the categories covered, M2, M3, N2 and N3. -/
def coveredCategory : Category → Bool
  | .M2 | .M3 | .N2 | .N3 => true
  | _ => false

/-- Art. 1: a "motor vehicle" within the Directive: power-driven, at least four wheels, design
    speed above 25 km/h (`Vehicle.isMotorVehicle`), intended for use on the road, and in one of
    the four categories. -/
def inScope (v : Vehicle) : Bool :=
  v.isMotorVehicle && v.publicRoads &&
    match categorise v with
    | some c => coveredCategory c
    | none => false

/-- Helper for Art. 1 and Art. 4(2): a vehicle categorised M3 has a maximum mass above
    5 tonnes. -/
theorem categorise_M3_mass (v : Vehicle) (h : categorise v = some .M3) : 5000 < v.maxMassKg := by
  unfold categorise at h
  by_cases h1 : v.isMotorVehicle = true <;> by_cases h2 : v.forGoods = true <;>
    by_cases h3 : v.seatsExDriver ≤ 8 <;> by_cases h4 : v.maxMassKg ≤ 5000 <;>
    simp [h1, h2, h3, h4] at h <;> (try omega) <;> (repeat' split at h) <;> simp_all

/-! ## Arts. 2 and 3: the speeds -/

/-- Art. 2, first paragraph: the speed for M2 and M3, in km/h. -/
def passengerLimitKmh : Nat := 100

/-- Art. 3(1): the speed for N2 and N3, in km/h. -/
def goodsLimitKmh : Nat := 90

/-- Arts. 2 and 3(1): the speed that the vehicle may not exceed, by category (`none`: not a
    category of the Directive). -/
def speedLimit : Category → Option Nat
  | .M2 | .M3 => some passengerLimitKmh
  | .N2 | .N3 => some goodsLimitKmh
  | _ => none

/-- Arts. 2 and 3(1): a speed is set exactly for the categories of Art. 1. -/
theorem speedLimit_isSome_iff (c : Category) :
    (speedLimit c).isSome = coveredCategory c := by
  cases c <;> rfl

/-- Arts. 2 and 3(1): no limit exceeds 100 km/h. -/
theorem speedLimit_le_100 (c : Category) (k : Nat) (h : speedLimit c = some k) : k ≤ 100 := by
  cases c <;> simp [speedLimit, passengerLimitKmh, goodsLimitKmh] at h <;> omega

/-- Arts. 2 and 3(1): goods vehicles are limited more strictly than buses and coaches. -/
theorem goods_lt_passenger : goodsLimitKmh < passengerLimitKmh := by decide

/-- Art. 3(1): the goods categories N2 and N3. -/
def isGoods : Category → Bool
  | .N2 | .N3 => true
  | _ => false

/-- Art. 3(2): the lower setting a Member State may require (`nationalCap`) applies only to N2
    and N3 vehicles registered in its territory and used exclusively for the transport of
    dangerous goods, and only if it is below 90 km/h. -/
def dangerousGoodsSetting (c : Category) (registeredHere exclusivelyDangerousGoods : Bool)
    (nationalCap : Option Nat) : Option Nat :=
  if isGoods c && registeredHere && exclusivelyDangerousGoods then
    match nationalCap with
    | some m => if m < goodsLimitKmh then some m else none
    | none => none
  else none

/-- Art. 3(2): a national dangerous goods setting is always below 90 km/h. -/
theorem dangerousGoodsSetting_lt (c : Category) (r e : Bool) (n : Option Nat) (m : Nat)
    (h : dangerousGoodsSetting c r e n = some m) : m < goodsLimitKmh := by
  unfold dangerousGoodsSetting at h
  split at h
  · split at h
    · split at h
      · simp at h; omega
      · simp at h
    · simp at h
  · simp at h

/-- Art. 3(2): only goods vehicles can be subject to a dangerous goods setting. -/
theorem dangerousGoodsSetting_goods (c : Category) (r e : Bool) (n : Option Nat) (m : Nat)
    (h : dangerousGoodsSetting c r e n = some m) : isGoods c = true := by
  unfold dangerousGoodsSetting at h
  split at h
  · rename_i hc; simp only [Bool.and_eq_true] at hc; exact hc.1.1
  · simp at h

/-- Arts. 2, 3(1) and 3(2): the speed applicable to a vehicle, the Art. 3(2) setting replacing
    the Art. 3(1) limit when it applies. -/
def applicableLimit (c : Category) (registeredHere exclusivelyDangerousGoods : Bool)
    (nationalCap : Option Nat) : Option Nat :=
  match speedLimit c with
  | none => none
  | some k =>
    some (match dangerousGoodsSetting c registeredHere exclusivelyDangerousGoods nationalCap with
      | some m => min k m
      | none => k)

/-- Arts. 2, 3(1) and 3(2): the applicable speed never exceeds the Art. 2 or 3(1) limit. -/
theorem applicableLimit_le (c : Category) (r e : Bool) (n : Option Nat) (k m : Nat)
    (hk : speedLimit c = some k) (h : applicableLimit c r e n = some m) : m ≤ k := by
  simp only [applicableLimit, hk] at h
  cases hd : dangerousGoodsSetting c r e n <;> simp [hd] at h <;> omega

/-! ## Arts. 2, 5 and the device -/

/-- Arts. 2, 3 and 5: a speed limitation device fitted to a vehicle. -/
structure Device where
  /-- Arts. 2 and 3(1): the highest speed the vehicle can reach with the device, in km/h. -/
  reachableKmh : Nat
  /-- Art. 2, second paragraph: the maximum speed set on the device, in km/h. -/
  setKmh : Nat
  /-- Art. 5(1), first sentence: meets the technical requirements of the Annex to Directive
      92/24/EEC. -/
  meetsDir92_24 : Bool := true
  /-- Art. 5(1), second sentence: meets the technical requirements of the competent national
      authorities. -/
  meetsNational : Bool := false
  /-- Art. 5(2): installed by a workshop or body approved by a Member State. -/
  approvedInstaller : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 2, 4(2), 5(1): 1 January 2005, the date separating new vehicles from the fleet. -/
def newVehiclesDate : Date := ⟨2005, 1, 1⟩

/-- Art. 2, second paragraph: an M3 vehicle above 10 tonnes registered before 1 January 2005
    may keep a device on which the maximum speed is set at 100 km/h. -/
def grandfatheredSetting (c : Category) (maxMassKg : Nat) (registered : Date) : Bool :=
  c == .M3 && decide (10000 < maxMassKg) && decide (registered.toDays < newVehiclesDate.toDays)

/-- Art. 2, second paragraph: the grandfathering covers only vehicles registered before
    1 January 2005. -/
theorem grandfathered_before_2005 (c : Category) (m : Nat) (r : Date)
    (h : grandfatheredSetting c m r = true) : r < newVehiclesDate := by
  simp only [grandfatheredSetting, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Arts. 2 and 3: the setting is lawful if the reachable speed does not exceed the limit, or,
    for a grandfathered vehicle (Art. 2, second paragraph), if the set speed is at most
    100 km/h. -/
def settingOk (limit : Nat) (grandfathered : Bool) (d : Device) : Bool :=
  decide (d.reachableKmh ≤ limit) || (grandfathered && decide (d.setKmh ≤ passengerLimitKmh))

/-- Art. 2, second paragraph: grandfathering only widens what is lawful. -/
theorem settingOk_grandfather_weaker (limit : Nat) (d : Device)
    (h : settingOk limit false d = true) : settingOk limit true d = true := by
  simp only [settingOk, Bool.false_and, Bool.or_false] at h
  simp [settingOk, h]

/-- Art. 5(1): the device meets Directive 92/24, or, for vehicles registered before
    1 January 2005, the national technical requirements. -/
def technicalOk (registered : Date) (d : Device) : Bool :=
  d.meetsDir92_24 || (decide (registered.toDays < newVehiclesDate.toDays) && d.meetsNational)

/-- Art. 5(1): from 1 January 2005 national requirements no longer suffice. -/
theorem technicalOk_new (r : Date) (d : Device) (hr : newVehiclesDate ≤ r)
    (h : technicalOk r d = true) : d.meetsDir92_24 = true := by
  have hr' : newVehiclesDate.toDays ≤ r.toDays := hr
  simp only [technicalOk, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with h | h
  · exact h
  · omega

/-! ## Art. 4: application dates by registration date -/

/-- Art. 4(1)(a): 1 January 1994. -/
def heavyNewDate : Date := ⟨1994, 1, 1⟩

/-- Art. 4(1)(b): 1 January 1988, start of the registrations caught by the retrofit. -/
def heavyFleetStart : Date := ⟨1988, 1, 1⟩

/-- Art. 4(2)(b): 1 October 2001, start of the registrations caught by the retrofit. -/
def lightFleetStart : Date := ⟨2001, 10, 1⟩

/-- Arts. 4(1)(b) and 4(2)(b): the kind of transport operations the vehicle is used for. -/
inductive Operations where
  /-- Points (i): national and international transport. -/
  | nationalAndInternational
  /-- Points (ii): exclusively (Art. 4(1)) or solely (Art. 4(2)) national transport. -/
  | nationalOnly
  deriving DecidableEq, Repr

/-- Art. 4(1)(b)(i) and (ii): 1 January 1995 or 1 January 1996. -/
def heavyFleetDate : Operations → Date
  | .nationalAndInternational => ⟨1995, 1, 1⟩
  | .nationalOnly => ⟨1996, 1, 1⟩

/-- Art. 4(2)(b)(i) and (ii): 1 January 2006 or 1 January 2007. -/
def lightFleetDate : Operations → Date
  | .nationalAndInternational => ⟨2006, 1, 1⟩
  | .nationalOnly => ⟨2007, 1, 1⟩

/-- Art. 4(1): M3 above 10 tonnes and N3. -/
def heavyGroup : Category → Nat → Bool
  | .M3, m => decide (10000 < m)
  | .N3, _ => true
  | _, _ => false

/-- Art. 4(2): M2, M3 above 5 and up to 10 tonnes, and N2. -/
def lightGroup : Category → Nat → Bool
  | .M2, _ => true
  | .M3, m => decide (5000 < m) && decide (m ≤ 10000)
  | .N2, _ => true
  | _, _ => false

/-- Art. 4(1) and (2): the two groups are disjoint. -/
theorem groups_disjoint (c : Category) (m : Nat) : (heavyGroup c m && lightGroup c m) = false := by
  cases c <;> simp [heavyGroup, lightGroup] <;> omega

/-- Art. 4(1) and (2): every vehicle of the Directive is in one of the two groups (an M3
    vehicle being above 5 tonnes by definition). -/
theorem groups_cover (v : Vehicle) (c : Category) (hc : categorise v = some c)
    (hcov : coveredCategory c = true) :
    (heavyGroup c v.maxMassKg || lightGroup c v.maxMassKg) = true := by
  cases c <;> simp [coveredCategory] at hcov <;> simp [heavyGroup, lightGroup]
  have := categorise_M3_mass v hc
  omega

/-- Art. 4(1): the date from which Arts. 2 and 3 apply to a vehicle of the heavy group. -/
def heavyDate (registered : Date) (ops : Operations) : Option Date :=
  if heavyNewDate.toDays ≤ registered.toDays then some heavyNewDate
  else if heavyFleetStart.toDays ≤ registered.toDays then some (heavyFleetDate ops)
  else none

/-- Art. 4(2): the latest date from which Arts. 2 and 3 apply to a vehicle of the light group;
    `meetsDir88_77` is compliance with the limit values of Directive 88/77/EEC. -/
def lightDate (registered : Date) (ops : Operations) (meetsDir88_77 : Bool) : Option Date :=
  if newVehiclesDate.toDays ≤ registered.toDays then some newVehiclesDate
  else if lightFleetStart.toDays ≤ registered.toDays && meetsDir88_77 then
    some (lightFleetDate ops)
  else none

/-- Art. 4(1) and (2): the date from which Arts. 2 and 3 apply (`none`: not required by the
    Directive). -/
def applicationDate (c : Category) (maxMassKg : Nat) (registered : Date) (ops : Operations)
    (meetsDir88_77 : Bool) : Option Date :=
  if heavyGroup c maxMassKg then heavyDate registered ops
  else if lightGroup c maxMassKg then lightDate registered ops meetsDir88_77
  else none

/-- Art. 4: Arts. 2 and 3 apply on date `d`. -/
def applies (c : Category) (maxMassKg : Nat) (registered : Date) (ops : Operations)
    (meetsDir88_77 : Bool) (d : Date) : Bool :=
  match applicationDate c maxMassKg registered ops meetsDir88_77 with
  | some a => decide (a.toDays ≤ d.toDays)
  | none => false

/-- Art. 4(1): no heavy vehicle had to be fitted before 1 January 1994. -/
theorem heavyDate_ge (r : Date) (ops : Operations) (a : Date) (h : heavyDate r ops = some a) :
    heavyNewDate ≤ a := by
  unfold heavyDate at h
  split at h
  · simp at h; subst h; decide
  · split at h
    · simp at h; subst h; cases ops <;> decide
    · simp at h

/-- Art. 4(2): no light vehicle had to be fitted before 1 January 2005. -/
theorem lightDate_ge (r : Date) (ops : Operations) (e : Bool) (a : Date)
    (h : lightDate r ops e = some a) : newVehiclesDate ≤ a := by
  unfold lightDate at h
  split at h
  · simp at h; subst h; decide
  · split at h
    · simp at h; subst h; cases ops <;> decide
    · simp at h

/-- Art. 4(1)(b) and 4(2)(b): vehicles used only nationally get the later date. -/
theorem nationalOnly_later :
    heavyFleetDate .nationalAndInternational < heavyFleetDate .nationalOnly ∧
    lightFleetDate .nationalAndInternational < lightFleetDate .nationalOnly := by decide

/-- Art. 4(1): a heavy vehicle registered later is never outside the obligation when one
    registered earlier is within it. -/
theorem heavyDate_mono (r₁ r₂ : Date) (ops : Operations) (a : Date)
    (h : heavyDate r₁ ops = some a) (hr : r₁ ≤ r₂) : (heavyDate r₂ ops).isSome = true := by
  have hr' : r₁.toDays ≤ r₂.toDays := hr
  unfold heavyDate at h ⊢
  split at h
  · simp [show heavyNewDate.toDays ≤ r₂.toDays by omega]
  · split at h
    · by_cases h3 : heavyNewDate.toDays ≤ r₂.toDays
      · simp [h3]
      · simp [h3, show heavyFleetStart.toDays ≤ r₂.toDays by omega]
    · simp at h

/-- Art. 4(2): the same for the light group. -/
theorem lightDate_mono (r₁ r₂ : Date) (ops : Operations) (e : Bool) (a : Date)
    (h : lightDate r₁ ops e = some a) (hr : r₁ ≤ r₂) : (lightDate r₂ ops e).isSome = true := by
  have hr' : r₁.toDays ≤ r₂.toDays := hr
  unfold lightDate at h ⊢
  split at h
  · simp [show newVehiclesDate.toDays ≤ r₂.toDays by omega]
  · split at h
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      by_cases h3 : newVehiclesDate.toDays ≤ r₂.toDays
      · simp [h3]
      · simp [h3, hc.2, show lightFleetStart.toDays ≤ r₂.toDays by omega]
    · simp at h

/-- Art. 4(2)(a): every light vehicle registered from 1 January 2005 is covered, whatever its
    engine emissions. -/
theorem lightDate_new (r : Date) (ops : Operations) (e : Bool) (hr : newVehiclesDate ≤ r) :
    lightDate r ops e = some newVehiclesDate := by
  have hr' : newVehiclesDate.toDays ≤ r.toDays := hr
  simp [lightDate, hr']

/-- Art. 4: once Arts. 2 and 3 apply they keep applying. -/
theorem applies_mono (c : Category) (m : Nat) (r : Date) (ops : Operations) (e : Bool)
    (d₁ d₂ : Date) (h : applies c m r ops e d₁ = true) (hd : d₁ ≤ d₂) :
    applies c m r ops e d₂ = true := by
  have hd' : d₁.toDays ≤ d₂.toDays := hd
  unfold applies at h ⊢
  split at h
  · simp only [decide_eq_true_eq] at h ⊢; omega
  · simp at h

/-! ## Art. 4(3): temporary national exemption -/

/-- Art. 4(3): the end (exclusive) of the three years from 1 January 2005. -/
def exemptionEnd : Date := newVehiclesDate.addMonths 36

/-- Art. 4(3): the exemption ended on 1 January 2008. -/
theorem exemptionEnd_eq : exemptionEnd = ⟨2008, 1, 1⟩ := by decide

/-- Art. 4(3): the vehicles that may be exempted: M2, and N2 of more than 3,5 and up to
    7,5 tonnes. -/
def exemptableClass : Category → Nat → Bool
  | .M2, _ => true
  | .N2, m => decide (3500 < m) && decide (m ≤ 7500)
  | _, _ => false

/-- Art. 4(3): the exemption is available on date `d` for a vehicle in the national register
    that does not travel on the territory of another Member State. -/
def exemptionAvailable (c : Category) (maxMassKg : Nat) (nationalRegister travelsAbroad : Bool)
    (d : Date) : Bool :=
  exemptableClass c maxMassKg && nationalRegister && !travelsAbroad &&
    decide (newVehiclesDate.toDays ≤ d.toDays) && decide (d.toDays < exemptionEnd.toDays)

/-- Art. 4(3): no exemption from 1 January 2008. -/
theorem exemption_expired (c : Category) (m : Nat) (n t : Bool) (d : Date)
    (hd : exemptionEnd ≤ d) : exemptionAvailable c m n t d = false := by
  have hd' : exemptionEnd.toDays ≤ d.toDays := hd
  have : decide (d.toDays < exemptionEnd.toDays) = false := decide_eq_false (by omega)
  simp [exemptionAvailable, this]

/-- Art. 4(3): a vehicle travelling in another Member State cannot be exempted. -/
theorem exemption_not_abroad (c : Category) (m : Nat) (n : Bool) (d : Date) :
    exemptionAvailable c m n true d = false := by
  simp [exemptionAvailable]

/-! ## Art. 6: exemptions -/

/-- Art. 6, first paragraph: the user of the vehicle. -/
inductive User where
  /-- No exempt user. -/
  | ordinary
  /-- Armed forces. -/
  | armedForces
  /-- Civil defence. -/
  | civilDefence
  /-- Fire services. -/
  | fireService
  /-- Other emergency services. -/
  | otherEmergency
  /-- Forces responsible for maintaining public order. -/
  | publicOrder
  deriving DecidableEq, Repr

/-- Art. 6, first paragraph: users whose vehicles are exempt. -/
def User.exempt : User → Bool
  | .ordinary => false
  | _ => true

/-- Arts. 1 to 6: a vehicle and the facts the Directive relies on. -/
structure Case where
  /-- Art. 1: the vehicle (category, maximum mass, design speed, use on the road). -/
  vehicle : Vehicle
  /-- Art. 4: date of registration. -/
  registered : Date
  /-- Art. 4(1)(b), 4(2)(b): transport operations. -/
  operations : Operations := .nationalAndInternational
  /-- Art. 4(2)(b): complies with the limit values of Directive 88/77/EEC. -/
  meetsDir88_77 : Bool := true
  /-- Art. 3(2) and 4(3): registered in the (national register of the) Member State applying the
      rules. -/
  registeredHere : Bool := true
  /-- Art. 4(3): travels on the territory of another Member State. -/
  travelsAbroad : Bool := true
  /-- Art. 3(2): used exclusively for the transport of dangerous goods. -/
  exclusivelyDangerousGoods : Bool := false
  /-- Art. 6, first paragraph: user. -/
  user : User := .ordinary
  /-- Art. 6, second paragraph, second indent: used for scientific tests on roads. -/
  scientificTests : Bool := false
  /-- Art. 6, second paragraph, third indent: used only for public services in urban areas. -/
  urbanPublicServiceOnly : Bool := false
  /-- Arts. 2, 3, 5: the device fitted, if any. -/
  device : Option Device := none
  deriving Repr

/-- Art. 6: the vehicle is exempt from Arts. 2 and 3, where `limit` is the speed of Art. 2 or
    3(1) for its category. -/
def art6Exempt (k : Case) (limit : Nat) : Bool :=
  k.user.exempt || decide (k.vehicle.designSpeedKmh ≤ limit) || k.scientificTests ||
    k.urbanPublicServiceOnly

/-- Arts. 3(2) and 4(3): the choices of the Member State applying the rules. -/
structure MemberStateOptions where
  /-- Art. 3(2): lower setting for dangerous goods vehicles, in km/h. -/
  dangerousGoodsKmh : Option Nat := none
  /-- Art. 4(3): uses the temporary exemption. -/
  usesTemporaryExemption : Bool := false
  deriving DecidableEq, Repr

/-! ## The obligation and compliance -/

/-- Arts. 1 to 4 and 6: on date `d`, the vehicle may be used on the road only if fitted with a
    compliant device. -/
def mustBeFitted (ms : MemberStateOptions) (k : Case) (d : Date) : Bool :=
  match categorise k.vehicle with
  | none => false
  | some c =>
    match speedLimit c with
    | none => false
    | some limit =>
      inScope k.vehicle
        && applies c k.vehicle.maxMassKg k.registered k.operations k.meetsDir88_77 d
        && !art6Exempt k limit
        && !(ms.usesTemporaryExemption
              && exemptionAvailable c k.vehicle.maxMassKg k.registeredHere k.travelsAbroad d)

/-- Arts. 2, 3 and 5: the device fitted meets the speed, technical and installation rules. -/
def deviceOk (ms : MemberStateOptions) (k : Case) : Bool :=
  match categorise k.vehicle, k.device with
  | some c, some dev =>
    match applicableLimit c k.registeredHere k.exclusivelyDangerousGoods ms.dangerousGoodsKmh with
    | some limit =>
      settingOk limit (grandfatheredSetting c k.vehicle.maxMassKg k.registered) dev
        && technicalOk k.registered dev && dev.approvedInstaller
    | none => false
  | _, _ => false

/-- Arts. 2 to 6: the vehicle may lawfully be used on the road on date `d`. -/
def mayBeUsed (ms : MemberStateOptions) (k : Case) (d : Date) : Bool :=
  !mustBeFitted ms k d || deviceOk ms k

/-- Art. 6, first paragraph: vehicles of the armed forces, civil defence, fire and other
    emergency services and public order forces never need a device. -/
theorem exempt_user (ms : MemberStateOptions) (k : Case) (d : Date) (h : k.user.exempt = true) :
    mustBeFitted ms k d = false := by
  unfold mustBeFitted
  split
  · rfl
  · split
    · rfl
    · simp [art6Exempt, h]

/-- Art. 6, second paragraph, third indent: vehicles used only for urban public services never
    need a device. -/
theorem exempt_urban (ms : MemberStateOptions) (k : Case) (d : Date)
    (h : k.urbanPublicServiceOnly = true) : mustBeFitted ms k d = false := by
  unfold mustBeFitted
  split
  · rfl
  · split
    · rfl
    · simp [art6Exempt, h]

/-- Art. 1: vehicles outside the four categories never need a device under the Directive. -/
theorem not_covered (ms : MemberStateOptions) (k : Case) (d : Date) (c : Category)
    (hc : categorise k.vehicle = some c) (hn : coveredCategory c = false) :
    mustBeFitted ms k d = false := by
  unfold mustBeFitted
  rw [hc]
  cases c <;> simp [coveredCategory] at hn <;> rfl

/-- Arts. 2 to 6: a vehicle not subject to the obligation may always be used. -/
theorem mayBeUsed_of_not_fitted (ms : MemberStateOptions) (k : Case) (d : Date)
    (h : mustBeFitted ms k d = false) : mayBeUsed ms k d = true := by
  simp [mayBeUsed, h]

/-- Arts. 2 and 3: a vehicle subject to the obligation without any device may not be used. -/
theorem no_device (ms : MemberStateOptions) (k : Case) (d : Date) (h : mustBeFitted ms k d = true)
    (hd : k.device = none) : mayBeUsed ms k d = false := by
  simp only [mayBeUsed, h, Bool.not_true, Bool.false_or]
  unfold deviceOk
  rw [hd]
  split <;> simp_all

/-! ## Art. 6a: review -/

/-- Art. 6a: the road safety action programme 2002 to 2010, first and last year. -/
def reviewProgramme : Nat × Nat := (2002, 2010)

/-- Art. 6a: the vehicles whose devices the Commission assesses: M2 and N2 of 7,5 tonnes or
    less. -/
def reviewClass : Category → Nat → Bool
  | .M2, _ => true
  | .N2, m => decide (m ≤ 7500)
  | _, _ => false

/-- Arts. 4(3) and 6a: every vehicle that could be exempted temporarily is in the review. -/
theorem exemptable_reviewed (c : Category) (m : Nat) (h : exemptableClass c m = true) :
    reviewClass c m = true := by
  cases c <;> simp_all [exemptableClass, reviewClass]

/-! ## Art. 7: transposition -/

/-- Art. 7(1): the national measures had to be in force before 1 October 1993. -/
def transpositionDeadline : Date := ⟨1993, 10, 1⟩

/-- Art. 7(1): national measures in force on `d` are in time if `d` is before
    1 October 1993. -/
def transposedInTime (d : Date) : Bool := decide (d.toDays < transpositionDeadline.toDays)

/-- Arts. 4(1) and 7(1): the transposition deadline precedes the first application date. -/
theorem transposition_before_application : transpositionDeadline < heavyNewDate := by decide

/-! ## Witnesses -/

/-- Art. 2: a 2010 touring coach of 18 tonnes, without a device (non-vacuity witness). -/
def coach2010 : Case :=
  { vehicle := { seatsExDriver := 50, maxMassKg := 18000 }, registered := ⟨2010, 5, 3⟩ }

/-- Art. 2: the coach must be fitted on 1 June 2026. -/
theorem coach2010_mustBeFitted : mustBeFitted {} coach2010 ⟨2026, 6, 1⟩ = true := by decide

/-- Art. 2: without a device it may not be used. -/
theorem coach2010_not_usable : mayBeUsed {} coach2010 ⟨2026, 6, 1⟩ = false := by decide

/-- Art. 2, second paragraph: a device set at 100 km/h that lets the coach reach 102 km/h. -/
def loose : Device := { reachableKmh := 102, setKmh := 100 }

/-- Art. 2, second paragraph (counterexample): the same device is lawful on an 18 tonne coach
    registered in 2003, but not on one registered in 2010. -/
theorem setting_counterexample :
    mayBeUsed {} { coach2010 with registered := ⟨2003, 5, 3⟩, device := some loose }
      ⟨2026, 6, 1⟩ = true ∧
    mayBeUsed {} { coach2010 with device := some loose } ⟨2026, 6, 1⟩ = false := by decide

end EuLaw.Transport.SpeedLimiters
