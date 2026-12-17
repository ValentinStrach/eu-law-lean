import EuLawLean.Time.Calendar

/-!
# Permissible sound level and exhaust system of motor vehicles:
Council Directive 70/157/EEC

Source: Council Directive 70/157/EEC of 6 February 1970 on the approximation of the laws of
the Member States relating to the permissible sound level and the exhaust system of motor
vehicles, OJ L 42, 23.2.1970, p. 16, ELI <http://data.europa.eu/eli/dir/1970/157/oj>,
consolidated version of 1 July 2013 (`01970L0157-20130701`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: a vehicle is a road motor vehicle with at least four wheels and a maximum design
  speed exceeding 25 km/h, excluding rail vehicles, agricultural and forestry tractors and
  mobile machinery.
* Art. 2: on grounds of the permissible sound level and the exhaust system no Member State
  may refuse EEC or national type-approval of a vehicle satisfying Annex I, or of a
  separate technical unit satisfying Annex II.
* Art. 2a: no Member State may refuse or prohibit the sale, registration, entry into service
  or use of a vehicle satisfying Annex I (paragraph 1), nor prohibit the placing on the
  market of a type-approved separate unit (paragraph 2).
* Art. 3: amendments for technical progress follow Art. 13 of the type-approval Directive,
  except for items 5.2.2.1 and 5.2.2.5 of Annex I.
* Art. 4: Member States transpose within eighteen months of notification and communicate
  the main national provisions to the Commission.
* Art. 5: the Directive is addressed to the Member States.

Assumptions: none. Not modelled: the Annexes I and II (limit values and test methods), which
carry the substance of the sound-level requirements, so the act is partial.
-/

namespace EuLaw.Transport.VehicleSoundLevel

open EuLaw.Time

/-! ## The vehicle (Art. 1) -/

/-- Art. 1: a road motor vehicle with at least four wheels and a maximum design speed
    exceeding 25 km/h, excluding rail vehicles, agricultural and forestry tractors and
    mobile machinery. -/
def isVehicle (onRoad : Bool) (wheels maxSpeed : Nat)
    (railVehicle tractor machinery : Bool) : Bool :=
  onRoad && wheels >= 4 && maxSpeed > 25 && !railVehicle && !tractor && !machinery

/-- An ordinary car is a vehicle. -/
theorem car_is_vehicle : isVehicle true 4 26 false false false = true := by decide

/-- Three wheels are not enough. -/
theorem three_wheels_not : isVehicle true 3 100 false false false = false := by decide

/-- At exactly 25 km/h the speed does not exceed the limit. -/
theorem speed_25_not : isVehicle true 4 25 false false false = false := by decide

/-- 26 km/h does. -/
theorem speed_26_is : isVehicle true 4 26 false false false = true := by decide

/-- Rail vehicles are excluded. -/
theorem rail_excluded : isVehicle true 4 100 true false false = false := by decide

/-- So are agricultural and forestry tractors. -/
theorem tractor_excluded : isVehicle true 4 100 false true false = false := by decide

/-- And mobile machinery. -/
theorem machinery_excluded : isVehicle true 4 100 false false true = false := by decide

/-! ## Type-approval (Art. 2) -/

/-- Art. 2: on sound-level and exhaust grounds, type-approval may be refused only when the
    Annex requirements are not satisfied. -/
def mayRefuse (requirementsMet : Bool) : Bool := !requirementsMet

/-- Requirements met, no refusal. -/
theorem no_refusal_when_met : mayRefuse true = false := rfl

/-- Requirements not met, refusal possible. -/
theorem refusal_when_unmet : mayRefuse false = true := rfl

/-! ## Prohibited measures (Art. 2a) -/

/-- Art. 2a(1): the measures that may not be refused or prohibited when Annex I is
    satisfied: sale, registration, entry into service and use. -/
def protectedMeasures : List String := ["sale", "registration", "entry into service", "use"]

/-- Four measures. -/
theorem protected_count : protectedMeasures.length = 4 := rfl

/-- They are distinct. -/
theorem protected_distinct : protectedMeasures.eraseDups.length = 4 := by decide

/-- Whether a measure is one of the four. -/
def protectedMeasure (m : String) : Bool := decide (m ∈ protectedMeasures)

/-- Sale is protected. -/
theorem sale_protected : protectedMeasure "sale" = true := by decide

/-- A measure outside the list is not. -/
theorem export_not_protected : protectedMeasure "export" = false := by decide

/-- Art. 2a(1): a protected measure may be prohibited only when Annex I is not satisfied. -/
def mayProhibit (m : String) (annexISatisfied : Bool) : Bool :=
  protectedMeasure m && !annexISatisfied

/-- With Annex I satisfied no measure may be prohibited. -/
theorem no_prohibition (m : String) : mayProhibit m true = false := by
  unfold mayProhibit
  cases protectedMeasure m <;> rfl

/-- With Annex I not satisfied, sale can be prohibited. -/
theorem prohibition_possible : mayProhibit "sale" false = true := by decide

/-- Art. 2a(2): a separate technical unit of a type-approval granted may not be prohibited
    from the market. -/
def mayProhibitUnit (typeApproved : Bool) : Bool := !typeApproved

/-- Approved, no prohibition. -/
theorem unit_not_prohibited : mayProhibitUnit true = false := rfl

/-- Unapproved, prohibition possible. -/
theorem unit_prohibited : mayProhibitUnit false = true := rfl

/-! ## Amendments for technical progress (Art. 3) -/

/-- Art. 3: the Annex I items whose requirements cannot be amended for technical progress. -/
def fixedItems : List String := ["5.2.2.1", "5.2.2.5"]

/-- Two fixed items. -/
theorem fixed_count : fixedItems.length = 2 := rfl

/-- Whether an Annex I item may be amended for technical progress. -/
def amendable (item : String) : Bool := !(decide (item ∈ fixedItems))

/-- Item 5.2.2.1 is fixed. -/
theorem item_521_fixed : amendable "5.2.2.1" = false := by decide

/-- Item 5.2.2.5 is fixed. -/
theorem item_525_fixed : amendable "5.2.2.5" = false := by decide

/-- Another item is amendable. -/
theorem item_522_amendable : amendable "5.2.2.2" = true := by decide

/-- The procedure is that of Art. 13 of the type-approval Directive. -/
def amendmentProcedure : String := "Article 13 of Directive 70/156/EEC"

/-- The stated procedure. -/
theorem procedure_eq : amendmentProcedure = "Article 13 of Directive 70/156/EEC" := rfl

/-! ## Transposition (Art. 4) -/

/-- Art. 4(1): the transposition period is eighteen months from notification. -/
def transpositionDeadline (notification : Date) : Date := notification.addMonths 18

/-- The deadline never precedes the notification. -/
theorem notification_le_deadline {d : Date} (hd : d.Valid) :
    d.toDays ≤ (transpositionDeadline d).toDays :=
  Date.toDays_le_addMonths hd 18

/-- A notification on 1 February 1970 gives 1 August 1971. -/
theorem deadline_example : transpositionDeadline ⟨1970, 2, 1⟩ = ⟨1971, 8, 1⟩ := by decide

/-- Art. 4(2): the main national provisions adopted are communicated to the Commission. -/
def mustCommunicate (adoptedMainProvisions : Bool) : Bool := adoptedMainProvisions

/-- Adopted provisions are communicated. -/
theorem communicate_when_adopted : mustCommunicate true = true := rfl

/-! ## Addressees (Art. 5) -/

/-- Art. 5: the Member States are the addressees. -/
def addressees : List String := ["Member States"]

/-- One class of addressee. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.Transport.VehicleSoundLevel
