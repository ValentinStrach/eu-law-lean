import EuLawLean.AirPassenger.Reg261.Assistance

/-!
# Regulation (EC) No 261/2004, Article 8: reimbursement or rerouting

* Art. 8(1): the passenger chooses between
  (a) reimbursement within seven days of the full cost of the ticket at the price at which it was
      bought, for the parts of the journey not made, and for the parts already made if the flight
      no longer serves any purpose in relation to the original travel plan, together with, when
      relevant, a return flight to the first point of departure at the earliest opportunity;
  (b) rerouting, under comparable transport conditions, to the final destination at the earliest
      opportunity;
  (c) rerouting at a later date at the passenger's convenience, subject to availability of seats.
* Art. 8(2): 8(1)(a) also applies to package travel, except the reimbursement where that right
  arises under Directive 90/314/EEC (repealed and replaced by Directive (EU) 2015/2302, to which
  references are to be read).
* Art. 8(3): rerouting to an alternative airport serving the same town, city or region: the
  carrier bears the cost of the transfer to the booked airport or to a close-by destination
  agreed with the passenger.

When Art. 8 is owed:
* cancellation, Art. 5(1)(a), whatever the notice and whatever the cause;
* denied boarding against the passenger's will, Art. 4(3), and to volunteers, Art. 4(1);
* delay at departure of at least five hours, Art. 6(1)(iii), but only the option of Art. 8(1)(a).

Not modelled: "comparable transport conditions", seat availability, the means of payment of
Art. 7(3).
-/

namespace EuLaw.AirPassenger.Reg261

/-- The three options of Art. 8(1). -/
inductive Article8Option where
  /-- Art. 8(1)(a): reimbursement (and, when relevant, a return flight). -/
  | reimbursement
  /-- Art. 8(1)(b): rerouting at the earliest opportunity. -/
  | reroutingEarliest
  /-- Art. 8(1)(c): rerouting at a later date at the passenger's convenience. -/
  | reroutingLater
  deriving DecidableEq, Repr

/-- Art. 6(1)(iii): the delay at departure from which reimbursement is offered. -/
def article8DelayThreshold : Minutes := hours 5

/-- Art. 8(1)(a): the refund is due within seven days. -/
def reimbursementDays : Nat := 7

/-- The options the passenger must be offered (empty if Art. 8 does not apply). Art. 3 scope
    is required, as for compensation. -/
def article8Options (f : Flight) : Event → List Article8Option
  | .delay d _ _ =>
      if inScope f && decide (d ≥ article8DelayThreshold) then [.reimbursement] else []
  | .cancellation _ _ _ | .deniedBoarding _ | .volunteered =>
      if inScope f then [.reimbursement, .reroutingEarliest, .reroutingLater] else []

/-- One part of the journey covered by the ticket, with its share of the price paid. -/
structure Leg where
  price : Cents
  /-- This part has already been flown. -/
  made : Bool
  deriving Repr

/-- The ticket for the purposes of Art. 8(1)(a). Assumption: the price at which the ticket was
    bought can be split among its legs (`price` of each leg). -/
structure Booking where
  legs : List Leg
  /-- The flight still serves a purpose in relation to the passenger's original travel plan. -/
  stillServesPurpose : Bool
  deriving Repr

/-- Sum of the prices of a list of legs. -/
def sumPrices : List Leg → Cents
  | [] => 0
  | l :: ls => l.price + sumPrices ls

/-- Full price of the ticket. -/
def Booking.price (b : Booking) : Cents := sumPrices b.legs

/-- A leg is refunded if not made, or if made but the journey no longer serves its purpose. -/
def Leg.refunded (purpose : Bool) (l : Leg) : Bool := !l.made || !purpose

/-- Art. 8(1)(a), first indent: the amount to reimburse. -/
def refundAmount (b : Booking) : Cents :=
  sumPrices (b.legs.filter (Leg.refunded b.stillServesPurpose))

/-- Art. 8(1)(a), second indent: a return flight to the first point of departure is "relevant"
    when the passenger has already flown part of a journey that no longer serves its purpose
    (interpretation). -/
def returnFlightOwed (b : Booking) : Bool :=
  !b.stillServesPurpose && b.legs.any (·.made)

/-- Art. 8(2): is the reimbursement owed under the Regulation? Not for a package traveller whose
    right to a refund arises under the package travel directive. The return flight of 8(1)(a)
    is still owed. -/
def reimbursementUnderRegulation (package refundUnderPackageDirective : Bool) : Bool :=
  !(package && refundUnderPackageDirective)

/-- Art. 8(3): the carrier pays the transfer from an alternative airport it chose. -/
def carrierPaysAirportTransfer (alternativeAirport : Bool) : Bool := alternativeAirport

/-! ## Theorems -/

theorem sumPrices_filter_le (p : Leg → Bool) (ls : List Leg) :
    sumPrices (ls.filter p) ≤ sumPrices ls := by
  induction ls with
  | nil => simp [sumPrices]
  | cons l ls ih =>
    unfold Cents at *
    by_cases h : p l = true <;> simp [List.filter, h, sumPrices] <;> omega

/-- The refund never exceeds the price paid for the ticket. -/
theorem refundAmount_le_price (b : Booking) : refundAmount b ≤ b.price :=
  sumPrices_filter_le _ _

/-- If nothing has been flown yet, the whole ticket is refunded. -/
theorem refundAmount_nothing_made (b : Booking) (h : ∀ l ∈ b.legs, l.made = false) :
    refundAmount b = b.price := by
  unfold refundAmount Booking.price
  rw [List.filter_eq_self.mpr (by intro l hl; simp [Leg.refunded, h l hl])]

/-- If the journey no longer serves any purpose, the whole ticket is refunded, legs already
    flown included. -/
theorem refundAmount_no_purpose (b : Booking) (h : b.stillServesPurpose = false) :
    refundAmount b = b.price := by
  unfold refundAmount Booking.price
  rw [List.filter_eq_self.mpr (by intro l _; simp [Leg.refunded, h])]

/-- A cancellation always opens the three options of Art. 8(1) to a passenger in scope,
    whatever the notice (Art. 5(1)(a) has no exception, not even Art. 5(3)). -/
theorem cancellation_all_options (f : Flight) (n : Nat) (r : Option (Minutes × Minutes))
    (nd : Bool) (h : inScope f = true) :
    article8Options f (.cancellation n r nd) =
      [.reimbursement, .reroutingEarliest, .reroutingLater] := by
  simp [article8Options, h]

/-- A delay never gives a right to rerouting under Art. 8(1)(b) or (c), only to reimbursement. -/
theorem delay_no_rerouting (f : Flight) (d a : Minutes) (nd : Bool) (o : Article8Option)
    (h : o ∈ article8Options f (.delay d a nd)) : o = .reimbursement := by
  simp only [article8Options] at h
  split at h <;> simp_all

/-- More delay never takes the reimbursement option away. -/
theorem article8_delay_mono (f : Flight) {d1 d2 : Minutes} (a1 a2 : Minutes) (n1 n2 : Bool)
    (h : d1 ≤ d2) (o : Article8Option) (ho : o ∈ article8Options f (.delay d1 a1 n1)) :
    o ∈ article8Options f (.delay d2 a2 n2) := by
  simp only [article8Options, article8DelayThreshold, hours] at *
  cases hs : inScope f <;> simp_all
  unfold Minutes at *
  omega

end EuLaw.AirPassenger.Reg261
