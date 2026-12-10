import EuLawLean.AirPassenger.Reg2026_2202.Extraordinary

/-!
# Regulation (EU) 2026/2202: right to assistance (care)

"Art. n" means Article n of Regulation (EC) No 261/2004 as amended by Regulation (EU) 2026/2202
(Art. 9 is replaced by Art. 1, point 12, of the amending act).

* Arts. 4(4), 5(3), 6(2), 6b(1): assistance under Art. 9 is owed in case of denied boarding,
  cancellation, delay and missed connection. Unlike the old Art. 6(1), the amended Art. 6(2) sets
  no distance-dependent delay threshold: the time conditions are those of Art. 9 itself.
* Art. 9(1)(a): refreshments every two hours of waiting time.
* Art. 9(1)(b): a meal after three hours and every five hours of waiting time thereafter, with a
  maximum of three meals per day.
* Art. 9(1)(c): internet access and two telephone calls.
* Art. 9(1), second subparagraph: the carrier may limit or decline (a) to (c) if providing them
  would further delay the departure of the flight or of the rerouting.
* Art. 9(2): hotel accommodation and transport to and from it, where a stay of one or more nights
  becomes necessary.
* Art. 9(6): if the disruption is caused by extraordinary circumstances and could not have been
  avoided with all reasonable measures, the carrier may limit hotel accommodation to three nights.
* Art. 11(10): Art. 9(6) does not apply to passengers with specific needs (Art. 11(3): persons with
  disabilities or reduced mobility and pregnant women who notified their needs, infants,
  unaccompanied minors, persons needing medical assistance under medical clearance) nor to the
  persons and recognised assistance dogs accompanying them.
* Art. 4(4): on denied boarding, refreshments are granted immediately.
* Art. 9(7): a passenger who opts for reimbursement while at the initial point of departure, or for
  rerouting at a later date, has no further right to assistance under Art. 9(1) and (2).

Modelling choices and assumptions:
* Waiting time runs from the scheduled time of departure (recital 31), in minutes.
* "Refreshments every two hours of waiting time": one refreshment per completed two hours (plus one
  at once on denied boarding).
* Meals fall due at 3 h, 8 h, 13 h, ...; "three meals per day" is read as at most three meals per
  started period of 24 hours of waiting.
* Art. 9(1)(c) has no time condition: internet access and two calls are owed as soon as there is
  any waiting time (or at once on denied boarding).
* The number of nights for which a stay "becomes necessary" is an input.
* The model gives the *minimum* the carrier must offer: when the carrier "may limit or decline",
  the minimum is the limited amount. A carrier may always give more.
* The Art. 9(6) condition ("caused by extraordinary circumstances" and unavoidable with all
  reasonable measures) is read as the Art. 6c(2) defence, including the direct causal link.
-/

namespace EuLaw.AirPassenger.Reg2026_2202

/-- The disruption that triggers assistance. -/
inductive CareTrigger where
  | deniedBoarding
  | cancellation
  | delay
  | missedConnection
  deriving DecidableEq, Repr

/-- The facts relevant to assistance. -/
structure CareCase where
  trigger : CareTrigger
  /-- Waiting time since the scheduled time of departure. -/
  waiting : Minutes
  /-- Nights for which a stay becomes necessary (Art. 9(2)). -/
  nightsNeeded : Nat := 0
  /-- What the carrier proves about extraordinary circumstances (Art. 9(6), Art. 6c(2)). -/
  defence : Option Defence := none
  /-- The passenger, or the person they accompany, has specific needs (Art. 11(3), 11(10)). -/
  specificNeeds : Bool := false
  /-- Providing refreshments, meals or communication would further delay the departure
      (Art. 9(1), second subparagraph). -/
  wouldFurtherDelay : Bool := false
  /-- The passenger opted for reimbursement at the initial point of departure or for rerouting at
      a later date (Art. 9(7)). -/
  optedOut : Bool := false
  deriving Repr

/-- The minimum assistance owed. -/
structure Care where
  refreshments : Nat
  meals : Nat
  /-- Internet access and two telephone calls. -/
  communication : Bool
  hotelNights : Nat
  /-- Transport between the airport and the hotel, and back. -/
  hotelTransport : Bool
  deriving DecidableEq, Repr

/-- Art. 9(6): the hotel cap in extraordinary circumstances. -/
def hotelCap : Nat := 3

/-- Art. 9(1)(a) and Art. 4(4): refreshments due after `w` minutes of waiting. -/
def refreshmentsDue (immediate : Bool) (w : Minutes) : Nat :=
  (if immediate then 1 else 0) + w / hours 2

/-- Art. 9(1)(b): meals due after `w` minutes of waiting, before the daily cap. -/
def mealsRaw (w : Minutes) : Nat :=
  if w < hours 3 then 0 else 1 + (w - hours 3) / hours 5

/-- Art. 9(1)(b): at most three meals per (started) day of waiting. -/
def mealsDue (w : Minutes) : Nat :=
  min (mealsRaw w) (3 * (w / hours 24 + 1))

/-- Art. 9(6) and Art. 11(10): whether the carrier may cap hotel nights. -/
def hotelCapApplies (c : CareCase) : Bool :=
  defenceHolds c.defence && !c.specificNeeds

/-- Art. 9(2), 9(6), 11(10): hotel nights owed. -/
def hotelNightsDue (c : CareCase) : Nat :=
  if hotelCapApplies c then min c.nightsNeeded hotelCap else c.nightsNeeded

/-- The minimum assistance owed under Art. 9 (with Arts. 4(4) and 11(10)). -/
def care (c : CareCase) : Care :=
  if c.optedOut then ⟨0, 0, false, 0, false⟩
  else
    let basic := !c.wouldFurtherDelay
    let immediate := c.trigger == .deniedBoarding
    { refreshments := if basic then refreshmentsDue immediate c.waiting else 0
      meals := if basic then mealsDue c.waiting else 0
      communication := basic && (immediate || c.waiting > 0)
      hotelNights := hotelNightsDue c
      hotelTransport := hotelNightsDue c > 0 }

/-! ## Theorems -/

theorem refreshmentsDue_mono (i : Bool) {w₁ w₂ : Minutes} (h : w₁ ≤ w₂) :
    refreshmentsDue i w₁ ≤ refreshmentsDue i w₂ := by
  unfold refreshmentsDue hours
  have := Nat.div_le_div_right (c := 60 * 2) h
  omega

theorem mealsRaw_mono {w₁ w₂ : Minutes} (h : w₁ ≤ w₂) : mealsRaw w₁ ≤ mealsRaw w₂ := by
  unfold mealsRaw hours
  unfold Minutes at *
  have := Nat.div_le_div_right (c := 60 * 5) (Nat.sub_le_sub_right h (60 * 3))
  split <;> split <;> omega

theorem mealsDue_mono {w₁ w₂ : Minutes} (h : w₁ ≤ w₂) : mealsDue w₁ ≤ mealsDue w₂ := by
  unfold mealsDue
  have h1 := mealsRaw_mono h
  have h2 := Nat.div_le_div_right (c := hours 24) h
  omega

/-- Care is monotone in the waiting time: waiting longer never gives fewer refreshments, fewer
    meals, or loses communication; hotel nights do not depend on the waiting time as such. -/
theorem care_mono_waiting (c : CareCase) {w : Minutes} (h : c.waiting ≤ w) :
    (care c).refreshments ≤ (care { c with waiting := w }).refreshments ∧
    (care c).meals ≤ (care { c with waiting := w }).meals ∧
    ((care c).communication = true → (care { c with waiting := w }).communication = true) ∧
    (care c).hotelNights = (care { c with waiting := w }).hotelNights := by
  unfold care hotelNightsDue hotelCapApplies
  cases c.optedOut <;> cases c.wouldFurtherDelay <;> simp
  refine ⟨refreshmentsDue_mono _ h, mealsDue_mono h, ?_⟩
  intro h'
  rcases h' with h' | h'
  · exact Or.inl h'
  · right; unfold Minutes at *; omega

/-- More nights needed never gives fewer hotel nights. -/
theorem hotelNightsDue_mono (c : CareCase) {n : Nat} (h : c.nightsNeeded ≤ n) :
    hotelNightsDue c ≤ hotelNightsDue { c with nightsNeeded := n } := by
  unfold hotelNightsDue hotelCapApplies
  split <;> simp_all <;> omega

/-- Art. 9(6): in extraordinary circumstances (defence proved), the carrier owes at most three
    hotel nights to a passenger without specific needs. -/
theorem hotel_cap (c : CareCase) (hd : defenceHolds c.defence = true)
    (hs : c.specificNeeds = false) : (care c).hotelNights ≤ 3 := by
  unfold care hotelNightsDue hotelCapApplies hotelCap
  cases c.optedOut <;> simp [hd, hs] <;> omega

/-- Art. 11(10): passengers with specific needs get every night needed, extraordinary
    circumstances or not. -/
theorem specific_needs_no_cap (c : CareCase) (hs : c.specificNeeds = true)
    (ho : c.optedOut = false) : (care c).hotelNights = c.nightsNeeded := by
  simp [care, hotelNightsDue, hotelCapApplies, hs, ho]

/-- Extraordinary circumstances never remove refreshments, meals or communication: they are the
    same whatever the carrier proves. -/
theorem defence_keeps_basic_care (c : CareCase) (d : Option Defence) :
    (care { c with defence := d }).refreshments = (care c).refreshments ∧
    (care { c with defence := d }).meals = (care c).meals ∧
    (care { c with defence := d }).communication = (care c).communication := by
  unfold care
  cases c.optedOut <;> simp

/-- Extraordinary circumstances never remove the hotel altogether: the passenger still gets
    the first three nights (or all of them, if fewer are needed). -/
theorem defence_keeps_three_nights (c : CareCase) (ho : c.optedOut = false) :
    min c.nightsNeeded hotelCap ≤ (care c).hotelNights := by
  simp only [care, ho, hotelNightsDue, Bool.false_eq_true, ite_false]
  split <;> omega

/-- Without a proved defence, the passenger gets every night needed. -/
theorem no_defence_all_nights (c : CareCase) (hd : defenceHolds c.defence = false)
    (ho : c.optedOut = false) : (care c).hotelNights = c.nightsNeeded := by
  simp [care, hotelNightsDue, hotelCapApplies, hd, ho]

/-- Art. 9(7): opting for reimbursement at the initial point of departure, or rerouting at a later
    date, ends assistance. -/
theorem opted_out_no_care (c : CareCase) (h : c.optedOut = true) :
    care c = ⟨0, 0, false, 0, false⟩ := by
  simp [care, h]

end EuLaw.AirPassenger.Reg2026_2202
