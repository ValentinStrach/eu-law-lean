import EuLawLean.AirPassenger.Basic

/-!
# Regulation (EU) 2026/2202: upgrading and downgrading

"Art. n" means Article n of Regulation (EC) No 261/2004 as amended by Regulation (EU) 2026/2202
(Art. 10 is replaced by Art. 1, point 13, of the amending act).

* Art. 10(1): no supplementary payment for an upgrade.
* Art. 10(2): on a downgrade, within 14 calendar days, an automatic reimbursement *at least
  equivalent to* (a) 30 % of the flight price for flights of 1 500 km or less; (b) 50 % for
  intra-Union flights over 1 500 km (except flights between the European territory of the Member
  States and the French outermost regions) and other flights between 1 500 and 3 500 km;
  (c) 75 % otherwise, including flights between the European territory and the French outermost
  regions.
* Art. 10(3): if the flight price is not on the ticket, it is the share of the ticket price
  proportional to the flight's distance over the total distance of the contract (Art. 7(5)).
* Art. 10(4): the flight price excludes taxes and charges on the ticket, unless their existence or
  amount depends on the class of transport (this codifies C-255/15 *Mennens*).
* Art. 10(5): Art. 10 does not apply to ancillary services sold separately (seats, catering).

Modelling choices:
* Euros are whole numbers; "at least equivalent to p %" is rounded *up* to the next euro, so the
  model gives the minimum the carrier must pay.
* Art. 10(3) proration is rounded down (it defines a price, not a minimum payment); this is an
  assumption.
* A flight to or from a French outermost region over 1 500 km takes 75 % (point (c) names them
  expressly), even if a shorter one could also read as "other flights between 1 500 and
  3 500 km"; real flights of this kind are all well over 3 500 km.
-/

namespace EuLaw.AirPassenger.Reg2026_2202

/-- The facts of a downgrade. -/
structure Downgrade where
  flight : Flight
  /-- Between the European territory of the Member States and a French outermost region. -/
  frenchOutermost : Bool := false
  /-- Flight price, before the Art. 10(4) deduction of class-independent taxes. -/
  price : Euros
  /-- Taxes and charges on the ticket that do not depend on the class of transport. -/
  classIndependentTaxes : Euros := 0
  deriving Repr

/-- Art. 10(2): the percentage by distance band. -/
def downgradePercent (d : Downgrade) : Nat :=
  if d.flight.distance ≤ 1500 then 30
  else if d.frenchOutermost then 75
  else if d.flight.intraEU || d.flight.distance ≤ 3500 then 50
  else 75

/-- Art. 10(4): the flight price on which the percentage is computed. -/
def flightPrice (d : Downgrade) : Euros := d.price - d.classIndependentTaxes

/-- Art. 10(3): the flight price when only the ticket price is known. -/
def proratedPrice (ticketPrice : Euros) (flightKm totalKm : Km) : Euros :=
  ticketPrice * flightKm / totalKm

/-- Art. 10(2): the minimum reimbursement, rounded up to the euro. -/
def downgradeReimbursement (d : Downgrade) : Euros :=
  (flightPrice d * downgradePercent d + 99) / 100

/-- Art. 10(2): days to pay, from the downgrade. -/
def downgradeDays : Nat := 14

/-- Art. 10(1): supplement for an upgrade. -/
def upgradeSupplement : Euros := 0

/-! ## Theorems -/

theorem downgradePercent_values (d : Downgrade) :
    downgradePercent d = 30 ∨ downgradePercent d = 50 ∨ downgradePercent d = 75 := by
  unfold downgradePercent
  split
  · simp
  · split
    · simp
    · split <;> simp

theorem downgradePercent_le (d : Downgrade) : downgradePercent d ≤ 100 := by
  rcases downgradePercent_values d with h | h | h <;> omega

/-- The reimbursement never exceeds the flight price. -/
theorem downgrade_le_flightPrice (d : Downgrade) :
    downgradeReimbursement d ≤ flightPrice d := by
  unfold downgradeReimbursement
  have h := downgradePercent_le d
  generalize flightPrice d = p
  unfold Euros at *
  have : p * downgradePercent d ≤ p * 100 := Nat.mul_le_mul_left _ h
  omega

/-- The reimbursement never exceeds the price paid. -/
theorem downgrade_le_price (d : Downgrade) : downgradeReimbursement d ≤ d.price :=
  Nat.le_trans (downgrade_le_flightPrice d) (Nat.sub_le _ _)

/-- The reimbursement is at least 30 % of the flight price. -/
theorem downgrade_ge_30_percent (d : Downgrade) :
    flightPrice d * 30 ≤ 100 * downgradeReimbursement d := by
  unfold downgradeReimbursement
  have h : 30 ≤ downgradePercent d := by
    rcases downgradePercent_values d with h | h | h <;> omega
  generalize flightPrice d = p
  unfold Euros at *
  have : p * 30 ≤ p * downgradePercent d := Nat.mul_le_mul_left _ h
  omega

/-- A dearer flight never gets a smaller reimbursement. -/
theorem downgrade_mono_price (d : Downgrade) {p : Euros} (h : d.price ≤ p) :
    downgradeReimbursement d ≤ downgradeReimbursement { d with price := p } := by
  unfold downgradeReimbursement flightPrice downgradePercent
  simp only
  generalize (if d.flight.distance ≤ 1500 then 30
    else if d.frenchOutermost = true then 75
    else if (d.flight.intraEU || decide (d.flight.distance ≤ 3500)) = true then 50 else 75) = k
  unfold Euros at *
  have h1 : d.price - d.classIndependentTaxes ≤ p - d.classIndependentTaxes :=
    Nat.sub_le_sub_right h _
  have h2 := Nat.mul_le_mul_right k h1
  exact Nat.div_le_div_right (Nat.add_le_add_right h2 99)

/-- Art. 10(3): the prorated price never exceeds the ticket price. -/
theorem proratedPrice_le (t : Euros) {k n : Km} (h : k ≤ n) : proratedPrice t k n ≤ t := by
  unfold proratedPrice
  unfold Euros Km at *
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm n t]
  exact Nat.mul_le_mul_left t h

end EuLaw.AirPassenger.Reg2026_2202
