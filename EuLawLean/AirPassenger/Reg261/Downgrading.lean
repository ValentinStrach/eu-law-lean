import EuLawLean.AirPassenger.Reg261.Assistance

/-!
# Regulation (EC) No 261/2004, Article 10: upgrading and downgrading

* Art. 10(1): a carrier placing a passenger in a higher class may not request any supplementary
  payment.
* Art. 10(2): a carrier placing a passenger in a lower class must reimburse, within seven days,
  (a) 30 % of the price of the ticket for flights of 1500 km or less;
  (b) 50 % for intra-Community flights over 1500 km, except flights between the European territory
      of the Member States and the French overseas departments, and for other flights between
      1500 and 3500 km;
  (c) 75 % for all other flights, including flights between the European territory of the Member
      States and the French overseas departments.

The "price of the ticket": C-255/15 *Mennens v Emirates*, ECLI:EU:C:2016:472:
1. it is the price of the flight on which the passenger was downgraded; if the ticket does not
   show that price, it is the share of the ticket price given by the distance of that flight
   over the total distance the passenger is entitled to travel;
2. it excludes taxes and charges shown on the ticket, as long as neither the requirement to pay
   them nor their amount depends on the class purchased.

Rounding: amounts are in euro cents and every division rounds down (to the cent below). The
Regulation says nothing on rounding; the error is under one cent per division.

Modelling choice on (b)/(c): a flight between European territory and a French overseas
department over 1500 km always gets 75 %, as point (c) expressly includes those flights
(in practice they are all well over 3500 km).
-/

namespace EuLaw.AirPassenger.Reg261

/-- Classes of carriage, ordered by `rank`. -/
inductive CabinClass where
  | economy
  | premiumEconomy
  | business
  | first
  deriving DecidableEq, Repr

def CabinClass.rank : CabinClass → Nat
  | .economy => 0
  | .premiumEconomy => 1
  | .business => 2
  | .first => 3

/-- Art. 10(1): the supplement a carrier may ask for an upgrade it decided: nothing. -/
def upgradeSupplement (_booked _flown : CabinClass) : Cents := 0

/-- The price elements needed for Art. 10(2), as read in *Mennens*. -/
structure DowngradeTicket where
  /-- Price of the whole ticket, taxes and charges excluded. -/
  fare : Cents
  /-- Price of the flight on which the passenger was downgraded, if the ticket shows it
      (taxes and charges excluded). -/
  flightFare : Option Cents
  /-- Taxes and charges of that flight whose requirement or amount depends on the class. -/
  classDependentCharges : Cents
  /-- Distance of the flight on which the passenger was downgraded. -/
  flightDistance : Km
  /-- Total distance the ticket entitles the passenger to travel. -/
  totalDistance : Km
  deriving Repr

/-- *Mennens*: the price of the ticket for Art. 10(2). -/
def DowngradeTicket.price (t : DowngradeTicket) : Cents :=
  (match t.flightFare with
    | some p => p
    | none => t.fare * t.flightDistance / t.totalDistance) +
  t.classDependentCharges

/-- Art. 10(2)(a) to (c): the percentage. `frenchOverseas` marks a flight between the European
    territory of the Member States and a French overseas department. -/
def downgradePercent (f : Flight) (frenchOverseas : Bool) : Nat :=
  if f.distance ≤ 1500 then 30
  else if frenchOverseas then 75
  else if f.intraEU || f.distance ≤ 3500 then 50
  else 75

/-- Art. 10(2): the reimbursement owed (zero if the passenger was not downgraded, or out of
    scope). -/
def downgradeReimbursement (f : Flight) (frenchOverseas : Bool) (booked flown : CabinClass)
    (t : DowngradeTicket) : Cents :=
  if inScope f && decide (flown.rank < booked.rank) then
    t.price * downgradePercent f frenchOverseas / 100
  else 0

/-! ## Theorems -/

/-- Art. 10(1): an upgrade is free. -/
theorem upgradeSupplement_zero (b f : CabinClass) : upgradeSupplement b f = 0 := rfl

/-- The percentages are exactly 30, 50 and 75. -/
theorem downgradePercent_values (f : Flight) (fo : Bool) :
    downgradePercent f fo = 30 ∨ downgradePercent f fo = 50 ∨ downgradePercent f fo = 75 := by
  unfold downgradePercent
  split
  · simp
  · split
    · simp
    · split <;> simp

/-- Among flights of the same kind, a longer flight never gives a smaller percentage. -/
theorem downgradePercent_distance_mono (f1 f2 : Flight) (fo : Bool)
    (hEU : f1.intraEU = f2.intraEU) (h : f1.distance ≤ f2.distance) :
    downgradePercent f1 fo ≤ downgradePercent f2 fo := by
  unfold downgradePercent
  rw [hEU]
  cases fo <;> cases f2.intraEU <;> simp <;> repeat (first | (unfold Km at *; omega) | split)

theorem downgradePercent_le_100 (f : Flight) (fo : Bool) : downgradePercent f fo ≤ 100 := by
  rcases downgradePercent_values f fo with h | h | h <;> omega

/-- The reimbursement never exceeds the price of the ticket. -/
theorem downgradeReimbursement_le_price (f : Flight) (fo : Bool) (b fl : CabinClass)
    (t : DowngradeTicket) : downgradeReimbursement f fo b fl t ≤ t.price := by
  unfold downgradeReimbursement
  split
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm 100]
    exact Nat.mul_le_mul_left _ (downgradePercent_le_100 f fo)
  · exact Nat.zero_le _

/-- No downgrade (same or higher class), no reimbursement. -/
theorem downgradeReimbursement_not_downgraded (f : Flight) (fo : Bool) (b fl : CabinClass)
    (t : DowngradeTicket) (h : b.rank ≤ fl.rank) : downgradeReimbursement f fo b fl t = 0 := by
  unfold downgradeReimbursement
  have : ¬ fl.rank < b.rank := by omega
  simp [this]

/-- *Mennens*, point 1: the prorated price is never more than the whole fare. -/
theorem prorated_le_fare (t : DowngradeTicket) (h : t.flightDistance ≤ t.totalDistance) :
    t.fare * t.flightDistance / t.totalDistance ≤ t.fare := by
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm t.totalDistance]
  exact Nat.mul_le_mul_left _ h

end EuLaw.AirPassenger.Reg261
