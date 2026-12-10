import EuLawLean.AirPassenger.Reg261

/-!
# Regulation (EC) No 261/2004: properties of the compensation model

Structural theorems about `compensation`, checked by Lean.

Proof note: `omega` does not see through the unit abbreviations `Km`, `Minutes` and `Euros`,
so they are unfolded (`unfold Km Euros at *`) before calling it.
-/

namespace EuLaw.AirPassenger.Reg261

/-- More delay never gives less compensation: if a passenger arriving `d1` minutes late is
    compensated, so is a passenger on the same flight arriving `d2 ≥ d1` minutes late. -/
theorem compensation_delay_mono (f : Flight) (e : Bool) {d1 d2 : Minutes} (h : d1 ≤ d2) :
    compensation f (.delay d1) e ≤ compensation f (.delay d2) e := by
  simp only [compensation, triggers, delayThreshold, hours]
  cases inScope f <;> cases e <;> simp
  unfold Minutes Euros at *
  split <;> split <;> omega

/-- Art. 7(1): among flights of the same kind (both intra-Community or both not), a longer flight
    never falls in a cheaper distance band. -/
theorem bandAmount_distance_mono (f1 f2 : Flight) (hEU : f1.intraEU = f2.intraEU)
    (h : f1.distance ≤ f2.distance) : bandAmount f1 ≤ bandAmount f2 := by
  unfold bandAmount
  rw [hEU]
  cases f2.intraEU <;> simp <;> repeat (first | (unfold Km Euros at *; omega) | split)

/-- Art. 7(1): the amounts of the bands are exactly 250, 400 and 600 euros. -/
theorem bandAmount_values (f : Flight) :
    bandAmount f = 250 ∨ bandAmount f = 400 ∨ bandAmount f = 600 := by
  unfold bandAmount
  split
  · simp
  · split <;> simp

private theorem ite_zero_or (c : Prop) [Decidable c] (x : Nat) :
    (if c then x else 0) = 0 ∨ (if c then x else 0) = x := by
  split <;> simp

/-- Compensation is all or nothing: either nothing, or the full amount of the distance band
    (the Art. 7(2) reduction is not modelled). -/
theorem compensation_eq (f : Flight) (dis : Disruption) (e : Bool) :
    compensation f dis e = 0 ∨ compensation f dis e = bandAmount f :=
  ite_zero_or _ _

/-- Compensation is either nothing or one of the three fixed amounts of Art. 7(1):
    the Regulation never gives any other sum. -/
theorem compensation_values (f : Flight) (dis : Disruption) (e : Bool) :
    compensation f dis e = 0 ∨ compensation f dis e = 250 ∨
    compensation f dis e = 400 ∨ compensation f dis e = 600 := by
  rcases compensation_eq f dis e with h | h <;> rw [h]
  · exact Or.inl rfl
  · exact Or.inr (bandAmount_values f)

/-- Art. 3: a passenger outside the scope of the Regulation is owed nothing under it. -/
theorem compensation_out_of_scope (f : Flight) (dis : Disruption) (e : Bool)
    (h : inScope f = false) : compensation f dis e = 0 := by
  simp [compensation, h]

/-- Art. 5(3) covers cancellations (and, through *Sturgeon*, delays) only: extraordinary
    circumstances never remove the compensation owed for denied boarding (Art. 4(3)). -/
theorem deniedBoarding_ignores_extraordinary (f : Flight) :
    compensation f .deniedBoarding true = compensation f .deniedBoarding false := by
  simp [compensation]

/-- Art. 5(1)(c): a cancellation exemption obtained with some notice still holds with more notice
    and the same rerouting. -/
theorem cancellationExempt_mono {n1 n2 : Nat} (r : Option (Minutes × Minutes)) (h : n1 ≤ n2)
    (hx : cancellationExempt n1 r = true) : cancellationExempt n2 r = true := by
  unfold cancellationExempt at *
  cases r with
  | none => simp at *; omega
  | some p =>
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
    rcases hx with h14 | ⟨⟨h7, ha⟩, hb⟩ | h1
    · exact Or.inl (by omega)
    · exact Or.inr (Or.inl ⟨⟨by omega, ha⟩, hb⟩)
    · exact Or.inr (Or.inr h1)

private theorem ite_anti (s e b1 b2 : Bool) (x : Nat) (hb : b1 = true → b2 = true) :
    (if (s && !b2 && !e) = true then x else 0) ≤ (if (s && !b1 && !e) = true then x else 0) := by
  cases b1 <;> cases b2 <;> cases s <;> cases e <;> simp_all

/-- Art. 5(1)(c): with the same rerouting offer, being told of the cancellation earlier never
    gives the passenger more compensation. -/
theorem compensation_notice_mono (f : Flight) (e : Bool) (r : Option (Minutes × Minutes))
    {n1 n2 : Nat} (h : n1 ≤ n2) :
    compensation f (.cancellation n2 r) e ≤ compensation f (.cancellation n1 r) e :=
  ite_anti _ _ _ _ _ (cancellationExempt_mono r h)

/-- Art. 3(1): a flight between two third countries is never covered, whatever the carrier. -/
theorem not_inScope_third_to_third (f : Flight) (hd : f.departure = .thirdCountry)
    (ha : f.arrival = .thirdCountry) : inScope f = false := by
  simp [inScope, hd, ha]

/-- Art. 3(1)(a): every passenger departing from an airport in a Member State is covered,
    whatever the destination and the carrier. -/
theorem inScope_of_departure_memberState (f : Flight) (hd : f.departure = .memberState) :
    inScope f = true := by
  simp [inScope, hd]

end EuLaw.AirPassenger.Reg261
