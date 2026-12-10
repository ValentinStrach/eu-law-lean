import EuLawLean.AirPassenger.Reg261.Rerouting

/-!
# Regulation (EC) No 261/2004, Article 9: right to care

* Art. 9(1)(a): meals and refreshments in a reasonable relation to the waiting time.
* Art. 9(1)(b): hotel accommodation where a stay of one or more nights, or a stay additional to
  that intended by the passenger, becomes necessary.
* Art. 9(1)(c): transport between the airport and the place of accommodation.
* Art. 9(2): two telephone calls, telex or fax messages, or e-mails.
* Art. 9(3) (persons with reduced mobility, unaccompanied children) is not modelled.

Triggers:
* Art. 6(1) delay at departure of (a) 2 hours or more for flights of 1500 km or less,
  (b) 3 hours or more for intra-Community flights over 1500 km and other flights between 1500
  and 3500 km, (c) 4 hours or more otherwise: Art. 9(1)(a) and 9(2); plus 9(1)(b) and (c) when
  the expected departure is at least the day after the one previously announced (Art. 6(1)(ii)).
* Art. 5(1)(b) cancellation: 9(1)(a) and 9(2); plus 9(1)(b) and (c) when the rerouting departs
  at least the day after the planned departure.
* Art. 4(3) denied boarding: all of Art. 9.

Case law: C-12/11 *McDonagh v Ryanair*, ECLI:EU:C:2013:43: the closure of airspace after the
Eyjafjallajokull eruption is an extraordinary circumstance, yet it does not release the carrier
from the duty of care under Arts. 5(1)(b) and 9, and that duty has no temporal or monetary
limit; the passenger may recover what proved necessary, appropriate and reasonable to make up for
the carrier's failure. Accordingly `care` has no extraordinary-circumstances argument at all
(see also `Reg261/Extraordinary.lean`).

"Reasonable relation to the waiting time" is not quantified: the model says only whether
meals are owed.
-/

namespace EuLaw.AirPassenger.Reg261

/-- What Art. 9 requires the carrier to offer free of charge. -/
structure Care where
  /-- Art. 9(1)(a). -/
  meals : Bool
  /-- Art. 9(2). -/
  communication : Bool
  /-- Art. 9(1)(b). -/
  hotel : Bool
  /-- Art. 9(1)(c). -/
  hotelTransport : Bool
  deriving DecidableEq, Repr

/-- Care made of the basic part (9(1)(a) and 9(2)) and the overnight part (9(1)(b) and (c)). -/
def Care.of (basic overnight : Bool) : Care := ⟨basic, basic, overnight, overnight⟩

/-- No care at all. -/
def Care.none : Care := Care.of false false

/-- `a ≤ b`: everything owed in `a` is owed in `b`. -/
def Care.le (a b : Care) : Prop :=
  (a.meals = true → b.meals = true) ∧ (a.communication = true → b.communication = true) ∧
  (a.hotel = true → b.hotel = true) ∧ (a.hotelTransport = true → b.hotelTransport = true)

/-- Art. 6(1)(a) to (c): the delay at departure from which care is owed, by distance band. -/
def art6Threshold (f : Flight) : Minutes :=
  if f.distance ≤ 1500 then hours 2
  else if f.intraEU || f.distance ≤ 3500 then hours 3
  else hours 4

/-- The care owed for an event, within the scope of Art. 3. -/
def care (f : Flight) : Event → Care
  | .delay d _ nextDay =>
      let basic := inScope f && decide (d ≥ art6Threshold f)
      Care.of basic (basic && nextDay)
  | .cancellation _ _ nextDay => Care.of (inScope f) (inScope f && nextDay)
  | .deniedBoarding nextDay => Care.of (inScope f) (inScope f && nextDay)
  | .volunteered => Care.none

/-! ## Theorems -/

/-- Art. 6(1): more delay at departure never gives less care. -/
theorem care_delay_mono (f : Flight) {d1 d2 : Minutes} (a1 a2 : Minutes) (n : Bool)
    (h : d1 ≤ d2) : (care f (.delay d1 a1 n)).le (care f (.delay d2 a2 n)) := by
  simp only [care, Care.of, Care.le]
  cases inScope f <;> simp
  unfold Minutes at *
  constructor
  · omega
  · intro h1 h2; exact ⟨by omega, h2⟩

/-- Art. 6(1)(ii): learning that departure slips to the next day never reduces care. -/
theorem care_nextDay_mono (f : Flight) (d a : Minutes) :
    (care f (.delay d a false)).le (care f (.delay d a true)) := by
  simp [care, Care.of, Care.le]

/-- Hotel accommodation is never owed without meals and refreshments. -/
theorem hotel_implies_meals (f : Flight) (ev : Event) (h : (care f ev).hotel = true) :
    (care f ev).meals = true := by
  cases ev <;> simp_all [care, Care.of, Care.none]

/-- The transfer to the hotel goes with the hotel. -/
theorem hotelTransport_iff_hotel (f : Flight) (ev : Event) :
    (care f ev).hotelTransport = (care f ev).hotel := by
  cases ev <;> simp [care, Care.of, Care.none]

/-- Art. 6(1): the threshold is always 2, 3 or 4 hours. -/
theorem art6Threshold_values (f : Flight) :
    art6Threshold f = hours 2 ∨ art6Threshold f = hours 3 ∨ art6Threshold f = hours 4 := by
  unfold art6Threshold
  split
  · simp
  · split <;> simp

/-- Among flights of the same kind, a longer flight never has a shorter threshold. -/
theorem art6Threshold_distance_mono (f1 f2 : Flight) (hEU : f1.intraEU = f2.intraEU)
    (h : f1.distance ≤ f2.distance) : art6Threshold f1 ≤ art6Threshold f2 := by
  unfold art6Threshold hours
  rw [hEU]
  cases f2.intraEU <;> simp <;> repeat (first | (unfold Km Minutes at *; omega) | split)

/-- A delay long enough to open reimbursement under Art. 6(1)(iii) (five hours) is always long
    enough for meals and communication, whatever the distance. -/
theorem reimbursement_delay_implies_meals (f : Flight) (d a : Minutes) (n : Bool)
    (h : Article8Option.reimbursement ∈ article8Options f (.delay d a n)) :
    (care f (.delay d a n)).meals = true := by
  simp only [article8Options, article8DelayThreshold] at h
  have ht := art6Threshold_values f
  cases hs : inScope f <;> simp_all [care, Care.of, hours]
  unfold Minutes at *
  omega

/-- Cancellation and denied boarding always give meals and communication to a passenger in
    scope, with no threshold. -/
theorem cancellation_meals (f : Flight) (n : Nat) (r : Option (Minutes × Minutes)) (nd : Bool)
    (h : inScope f = true) :
    (care f (.cancellation n r nd)).meals = true ∧
    (care f (.cancellation n r nd)).communication = true := by
  simp [care, Care.of, h]

theorem deniedBoarding_meals (f : Flight) (nd : Bool) (h : inScope f = true) :
    (care f (.deniedBoarding nd)).meals = true ∧
    (care f (.deniedBoarding nd)).communication = true := by
  simp [care, Care.of, h]

end EuLaw.AirPassenger.Reg261
