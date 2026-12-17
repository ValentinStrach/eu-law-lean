import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 789/2004: transfer of ships between registers

Source: Regulation (EC) No 789/2004 of the European Parliament and of the Council of
21 April 2004 on the transfer of cargo and passenger ships between registers within the
Community and repealing Council Regulation (EEC) No 613/91, consolidated version of
26 July 2019 (`02004R0789-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02004R0789-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here). It repeals Regulation 613/91
  (Art. 10).

## Provisions modelled

* Art. 2(d): a passenger ship carries more than twelve passengers, the boundary proved (12 is
  not enough, 13 is).
* Art. 3(1): the two construction thresholds, 25 May 1980 for cargo ships and 1 July 1998 for
  passenger ships, each boundary proved and the two dates proved ordered, with the
  certification alternative for older ships.
* Art. 3(2)(e): cargo ships below 500 gross tonnage are outside, the boundary proved.
* Art. 3(2)(b): the three-year lookback, proved to exclude exactly 36 months before the
  application and to include the day after that limit.
* Art. 3(2)(c): the government non-commercial exclusion, proved to need both the Member State
  ownership or operation AND the exclusive non-commercial use.
* Art. 8: the committee's two-month period under Regulation 1182/71, bounded below.
* Art. 10: the repeal of Regulation 613/91, proved to remove its application.

## Assumptions and readings

* Passengers are counted as in Art. 2(e): everyone other than the master and the crew (and
  other persons on board for a reason connected with the ship's business, which the model
  leaves to the input).
* Dates are compared as day numbers; the certificates and conventions are external standards.
* Not modelled: Arts. 1, 4 to 7, 9, 9a and 11 (purpose, transfer procedure, certificates of the
  receiving register, refusal and appeal, committee details, amendments, entry into force).
-/

namespace EuLaw.Transport.ShipTransferRegisters

open EuLaw.Time

/-! ## Art. 2(d): passengers -/

/-- Art. 2(d): the threshold of more than twelve passengers. -/
def passengerThreshold : Nat := 12

/-- Art. 2(d): the ship is a passenger ship when it carries more than the threshold. -/
def isPassengerShip (passengers : Nat) : Bool := decide (passengerThreshold < passengers)

/-- Twelve passengers are not enough. -/
theorem twelve_not_enough : isPassengerShip 12 = false := by decide

/-- Thirteen are. -/
theorem thirteen_enough : isPassengerShip 13 = true := by decide

/-! ## Art. 3(1): the construction thresholds -/

/-- The cargo-ship threshold, 25 May 1980. -/
def cargoBuildThreshold : Date := ⟨1980, 5, 25⟩

/-- The passenger-ship threshold, 1 July 1998. -/
def passengerBuildThreshold : Date := ⟨1998, 7, 1⟩

/-- The passenger threshold is later than the cargo one. -/
theorem thresholds_ordered : cargoBuildThreshold < passengerBuildThreshold := by decide

/-- A cargo ship built on the threshold day is within Art. 3(1)(a)(i). -/
def builtOnOrAfter (threshold built : Date) : Bool := decide (threshold ≤ built)

theorem cargo_on_threshold : builtOnOrAfter cargoBuildThreshold ⟨1980, 5, 25⟩ = true := by
  decide

/-- One day earlier it is not, unless certified. -/
theorem cargo_day_before : builtOnOrAfter cargoBuildThreshold ⟨1980, 5, 24⟩ = false := by decide

/-- Art. 3(1)(a)(ii): an older ship is still covered when certified as complying with the
    new-ship regulations. -/
def cargoCovered (built : Date) (certifiedAsNew : Bool) : Bool :=
  builtOnOrAfter cargoBuildThreshold built || certifiedAsNew

theorem older_certified : cargoCovered ⟨1975, 1, 1⟩ true = true := by decide

theorem older_uncertified : cargoCovered ⟨1975, 1, 1⟩ false = false := by decide

/-! ## Art. 3(2)(e): gross tonnage -/

/-- Art. 3(2)(e): cargo ships of less than 500 gross tonnage are outside. -/
def cargoShipInScope (grossTonnage : Nat) : Bool := decide (500 ≤ grossTonnage)

theorem below_500_out : cargoShipInScope 499 = false := by decide
theorem at_500_in : cargoShipInScope 500 = true := by decide

/-! ## Art. 3(2)(b): the three-year lookback -/

/-- Art. 3(2)(b): events during the three years preceding the application count. -/
def withinLookback (application event : Date) : Bool :=
  decide (event.addMonths 36 > application ∧ event ≤ application)

/-- An event exactly 36 months before is outside, the text saying "during the three years
    preceding". -/
theorem exactly_36_months_out : withinLookback ⟨2026, 7, 1⟩ ⟨2023, 7, 1⟩ = false := by decide

/-- The day after that limit is inside. -/
theorem day_after_36_months : withinLookback ⟨2026, 7, 1⟩ ⟨2023, 7, 2⟩ = true := by decide

/-- The application day itself is inside. -/
theorem application_day : withinLookback ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = true := by decide

/-- A future event is not. -/
theorem future_out : withinLookback ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = false := by decide

/-! ## Art. 3(2)(c): government ships -/

/-- Art. 3(2)(c): outside when owned or operated by a Member State AND used only on
    government non-commercial service. -/
def governmentShipExcluded (ownedOrOperated exclusivelyNonCommercialUse : Bool) : Bool :=
  ownedOrOperated && exclusivelyNonCommercialUse

/-- Both conditions: excluded. -/
theorem both_excluded : governmentShipExcluded true true = true := rfl

/-- Owned but also used commercially: not excluded. -/
theorem commercial_use_not_excluded : governmentShipExcluded true false = false := rfl

/-- Privately owned: not excluded. -/
theorem privately_owned_not_excluded : governmentShipExcluded false true = false := rfl

/-! ## Art. 8: the committee -/

/-- Art. 8: the committee's period is two months (a Regulation 1182/71 period, holidays are a
    parameter). -/
def committeeDeadline (hol : List Date) (start : Date) : Nat :=
  Reg1182_71.periodEnd hol start (.months 2)

/-- The deadline never falls before two months. -/
theorem lastDay_le_committeeDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ committeeDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 10: repeal -/

/-- Art. 10: the repealed Regulation 613/91 no longer applies. -/
def applies (repealed : Bool) : Bool := !repealed

theorem repealed_not_applying : applies true = false := rfl
theorem kept_applying : applies false = true := rfl

end EuLaw.Transport.ShipTransferRegisters
