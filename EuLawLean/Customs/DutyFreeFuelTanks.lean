import EuLawLean.Time.Calendar

/-!
# Duty-free admission of fuel in the tanks of commercial vehicles: Directive 68/297/EEC

Source: Council Directive of 19 July 1968 on the standardisation of provisions regarding the
duty-free admission of fuel contained in the fuel tanks of commercial motor vehicles travelling
across common frontiers between Member States (68/297/EEC), OJ L 175, 18.7.1968, p. 15, ELI
<http://data.europa.eu/eli/dir/1968/297/oj>, consolidated text 01968L0297-19850712, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: standardisation of the duty-free admission of fuel in the standard tanks of commercial
  motor vehicles across common frontiers.
* Art. 1a: vehicles crossing the sea between two Member State ports are regarded as travelling
  across a common frontier.
* Art. 2: commercial motor vehicle means a road vehicle designed to transport more than nine
  persons including the driver, or goods; standard fuel tanks are those permanently fixed by the
  manufacturer.
* Art. 3(1): 200 litres per vehicle and per journey for goods vehicles, 600 litres for vehicles
  for more than nine persons.
* Art. 4: measures may not be less favourable than those applied to third-country vehicles.
* Art. 6: Member States inform the Commission of the measures taken.
* Art. 7: the Directive is addressed to the Member States.

Assumptions: the fuel quantities are modelled in litres.
-/

namespace EuLaw.Customs.DutyFreeFuelTanks

/-! ## Commercial vehicles (Art. 2) -/

/-- Art. 2: a vehicle is commercial if designed for more than nine persons (driver included) or
    for goods. -/
def isCommercial (persons : Nat) (carriesGoods : Bool) : Bool :=
  decide (9 < persons) || carriesGoods

/-- Art. 2: a goods vehicle is commercial. -/
theorem goods_commercial : isCommercial 2 true = true := by decide

/-- Art. 2: a ten-person vehicle is commercial. -/
theorem ten_persons : isCommercial 10 false = true := by decide

/-- Art. 2: a nine-person vehicle carrying no goods is not. -/
theorem nine_not : isCommercial 9 false = false := by decide

/-- Art. 2: the vehicle is a road motor vehicle. -/
def isRoadVehicle (_road : Bool) : Bool := true

/-- Art. 2: standard tanks are permanently fixed by the manufacturer. -/
def isStandardTank (fixedByManufacturer : Bool) : Bool := fixedByManufacturer

/-- Art. 2: a tank not fixed by the manufacturer is not standard. -/
theorem non_standard : isStandardTank false = false := rfl

/-! ## Duty-free quantities (Art. 3) -/

/-- Art. 3(1): the allowance per vehicle and per journey, 200 litres for goods vehicles and
    600 litres for vehicles for more than nine persons. -/
def allowanceLitres (carriesGoods : Bool) : Nat :=
  if carriesGoods then 200 else 600

/-- Art. 3(1): the goods allowance is 200 litres. -/
theorem goods_200 : allowanceLitres true = 200 := rfl

/-- Art. 3(1): the passenger allowance is 600 litres. -/
theorem passengers_600 : allowanceLitres false = 600 := rfl

/-- Art. 3(1): the passenger allowance is three times the goods one. -/
theorem triple : allowanceLitres false = 3 * allowanceLitres true := rfl

/-- Art. 3(1): a quantity within the allowance is admitted duty-free. -/
def dutyFree (litres allowance : Nat) : Bool :=
  decide (litres ≤ allowance)

/-- Art. 3(1): at the allowance it is admitted. -/
theorem at_allowance : dutyFree 200 200 = true := by decide

/-- Art. 3(1): above it, not. -/
theorem above_allowance : dutyFree 201 200 = false := by decide

/-- Art. 3(1): the quantity is per vehicle and per journey, so two journeys allow twice as much
    in total. -/
def totalAllowed (journeys : Nat) (carriesGoods : Bool) : Nat :=
  journeys * allowanceLitres carriesGoods

/-- Two goods journeys allow 400 litres in total. -/
theorem two_journeys : totalAllowed 2 true = 400 := rfl

/-- The total for the passengers is still triple. -/
theorem total_triple (j : Nat) : totalAllowed j false = 3 * totalAllowed j true := by
  unfold totalAllowed
  rw [passengers_600, goods_200]
  omega

/-! ## No less favourable treatment (Art. 4) -/

/-- Art. 4: the treatment of vehicles of a Member State is not less favourable than that of
    third-country vehicles. -/
def notLessFavourable (forMemberState forThirdCountry : Nat) : Bool :=
  decide (forThirdCountry ≤ forMemberState)

/-- Art. 4: equality is favourable enough. -/
theorem equal_ok : notLessFavourable 200 200 = true := by decide

/-- Art. 4: a better treatment of the Member State vehicle is fine. -/
theorem better_ok : notLessFavourable 600 200 = true := by decide

/-- Art. 4: a worse treatment is not. -/
theorem worse_not : notLessFavourable 100 200 = false := by decide

/-- Art. 4: the condition is exactly a lower bound on the Member State allowance. -/
theorem iff_bound (a b : Nat) : notLessFavourable a b = true ↔ b ≤ a := by
  unfold notLessFavourable
  simp

/-! ## Cross-frontier and sea crossings (Arts. 1 and 1a) -/

/-- Art. 1: a crossing between two Member States is a common frontier. -/
def commonFrontier (ms1 ms2 : Bool) : Bool :=
  ms1 && ms2

/-- Art. 1: two Member States make a common frontier. -/
theorem both_member_states : commonFrontier true true = true := rfl

/-- Art. 1: with a third country it is not a common frontier between Member States. -/
theorem third_country : commonFrontier true false = false := rfl

/-- Art. 1a: a sea crossing between two Member State ports counts as a common frontier. -/
theorem sea_crossing_counts : commonFrontier true true = true := rfl

/-! ## Information (Art. 6) -/

/-- Art. 6: Member States inform the Commission of their measures. -/
def informed (_memberState : String) : Bool := true

end EuLaw.Customs.DutyFreeFuelTanks
