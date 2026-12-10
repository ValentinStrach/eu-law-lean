import EuLawLean.AirPassenger.Reg261
import EuLawLean.AirPassenger.Reg2026_2202

/-!
# Which regime governs a flight

Regulation (EU) 2026/2202 enters into force on 22 October 2026 (twentieth day after its
publication on 2 October 2026) and applies from 23 October 2027 (its Art. 3). It contains no
transitional provision, for instance on tickets booked before that date.

Modelling choice: the regime is picked by the flight's scheduled departure date. This is an
assumption, not a rule of the text: for a ticket bought before 23 October 2027 for a later flight,
or a disruption straddling midnight on 22/23 October 2027, a court could reason differently.
-/

namespace EuLaw.AirPassenger

/-- A calendar date. Only the order matters here, so no validity check is made. -/
structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

namespace Date

/-- A number that orders dates lexicographically (valid when `month < 100` and `day < 100`). -/
def key (d : Date) : Nat := d.year * 10000 + d.month * 100 + d.day

instance : LE Date := ⟨fun a b => a.key ≤ b.key⟩
instance : LT Date := ⟨fun a b => a.key < b.key⟩
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.key ≤ b.key))
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.key < b.key))

end Date

/-- Art. 3 of Regulation (EU) 2026/2202: "It shall apply from 23 October 2027." -/
def applicationDate : Date := ⟨2027, 10, 23⟩

/-- Art. 3 of Regulation (EU) 2026/2202: entry into force, 22 October 2026. -/
def entryIntoForce : Date := ⟨2026, 10, 22⟩

inductive Regime where
  /-- Regulation (EC) No 261/2004 in its original version, with the *Sturgeon* case law. -/
  | reg261
  /-- Regulation (EC) No 261/2004 as amended by Regulation (EU) 2026/2202. -/
  | reg2026_2202
  deriving DecidableEq, Repr

/-- The regime governing a flight, by its scheduled departure date (see the module note). -/
def applicableRegime (scheduledDeparture : Date) : Regime :=
  if scheduledDeparture < applicationDate then .reg261 else .reg2026_2202

/-- Compensation under the regime that governs the flight. The optional Art. 7(2) reduction of
    the amended text is not applied. -/
def compensation (scheduledDeparture : Date) (f : Flight) (dis : Disruption)
    (extraordinary : Bool := false) : Euros :=
  match applicableRegime scheduledDeparture with
  | .reg261 => Reg261.compensation f dis extraordinary
  | .reg2026_2202 => Reg2026_2202.compensation f dis extraordinary

/-! ## Theorems -/

/-- Flights scheduled before the application date stay under Regulation 261/2004. -/
theorem compensation_before_application (d : Date) (h : d < applicationDate)
    (f : Flight) (dis : Disruption) (ex : Bool) :
    compensation d f dis ex = Reg261.compensation f dis ex := by
  unfold compensation applicableRegime
  rw [ite_eq_left h]

/-- Flights scheduled on or after the application date fall under the amended text. -/
theorem compensation_from_application (d : Date) (h : applicationDate ≤ d)
    (f : Flight) (dis : Disruption) (ex : Bool) :
    compensation d f dis ex = Reg2026_2202.compensation f dis ex := by
  have : ¬ d < applicationDate := by
    show ¬ d.key < applicationDate.key
    exact Nat.not_lt.mpr h
  unfold compensation applicableRegime
  rw [ite_eq_right this]

/-- Under the amended text, compensation for delay is monotone in the delay at arrival,
    with or without the Art. 7(2) reduction. -/
theorem reg2026_2202_delay_monotone (f : Flight) (ex r : Bool) (d₁ d₂ : Nat)
    (h : d₁ ≤ d₂) :
    Reg2026_2202.compensation f (.delay d₁) ex r ≤
      Reg2026_2202.compensation f (.delay d₂) ex r := by
  have hb : Reg2026_2202.bandAmount f = 250 ∨ Reg2026_2202.bandAmount f = 400 ∨
      Reg2026_2202.bandAmount f = 600 := by
    unfold Reg2026_2202.bandAmount; split <;> (try split) <;> simp
  simp only [Reg2026_2202.compensation, Reg2026_2202.triggers,
    Reg2026_2202.arrivesWithinFourHours, Reg2026_2202.delayThreshold, hours]
  generalize (Reg2026_2202.bandAmount f : Nat) = b at *
  cases Reg2026_2202.inScope f <;> cases ex <;> cases r <;> simp <;>
    by_cases h1 : 180 < d₁ <;> by_cases h2 : 180 < d₂ <;>
    by_cases h3 : d₁ ≤ 240 <;> by_cases h4 : d₂ ≤ 240 <;> by_cases h5 : b = 600 <;>
    simp [h1, h2, h3, h4, h5] <;> omega

/-- Below 1 500 km the band is unchanged: 250 euros under both texts. -/
theorem band_short_unchanged (f : Flight) :
    Reg261.bandAmount f = Reg2026_2202.bandAmount f := rfl

/-! ## Worked comparisons -/

/-- A 1 000 km intra-EU flight on an EU carrier. -/
def shortHaul : Flight :=
  { departure := .memberState, arrival := .memberState, euCarrier := true, distance := 1000 }

/-- A 6 000 km flight from a Member State to a third country. -/
def longHaul : Flight :=
  { departure := .memberState, arrival := .thirdCountry, euCarrier := true, distance := 6000 }

/-- 3h30 late on 1 000 km: 250 euros under both texts; the threshold change does not bite. -/
theorem threeHalf_hours_1000km :
    Reg261.compensation shortHaul (.delay 210) = 250 ∧
      Reg2026_2202.compensation shortHaul (.delay 210) = 250 := by decide

/-- Exactly three hours late: 250 euros under *Sturgeon* ("three hours or more"),
    nothing under Art. 6(4) as amended ("exceeding three hours"). -/
theorem exactly_three_hours :
    Reg261.compensation shortHaul (.delay 180) = 250 ∧
      Reg2026_2202.compensation shortHaul (.delay 180) = 0 := by decide

/-- Cancellation notified 10 days ahead with a rerouting leaving 90 minutes earlier and
    arriving 3 hours later: exempt under old Art. 5(1)(c)(ii), 250 euros under new Art. 5(5). -/
theorem cancellation_ten_days :
    Reg261.compensation shortHaul (.cancellation 10 (some (90, 180))) = 0 ∧
      Reg2026_2202.compensation shortHaul (.cancellation 10 (some (90, 180))) = 250 := by decide

/-- Long haul, 3h30 late: 600 euros, or 300 if the carrier uses Art. 7(2). -/
theorem longHaul_reduction :
    Reg2026_2202.compensation longHaul (.delay 210) = 600 ∧
      Reg2026_2202.compensation longHaul (.delay 210) (reduced := true) = 300 ∧
      Reg2026_2202.compensation longHaul (.delay 241) (reduced := true) = 600 := by decide

/-! ## Tests -/

example : applicableRegime ⟨2027, 10, 22⟩ = .reg261 := by decide
example : applicableRegime ⟨2027, 10, 23⟩ = .reg2026_2202 := by decide
example : applicableRegime ⟨2026, 12, 31⟩ = .reg261 := by decide
example : compensation ⟨2027, 10, 22⟩ shortHaul (.delay 180) = 250 := by decide
example : compensation ⟨2027, 10, 23⟩ shortHaul (.delay 180) = 0 := by decide
example : compensation ⟨2028, 1, 1⟩ shortHaul (.delay 181) = 250 := by decide
example : compensation ⟨2028, 1, 1⟩ shortHaul .deniedBoarding (extraordinary := true) = 250 := by
  decide
example : compensation ⟨2028, 1, 1⟩ longHaul (.delay 300) (extraordinary := true) = 0 := by decide
example : Reg2026_2202.compensation shortHaul (.cancellation 14 none) = 0 := by decide
example : Reg2026_2202.compensation shortHaul (.cancellation 3 (some (60, 119))) = 0 := by decide
example : Reg2026_2202.compensation shortHaul (.cancellation 3 (some (60, 120))) = 250 := by decide
/-- Inbound flight from a third country on a non-EU carrier: out of scope. -/
example : Reg2026_2202.compensation
    { departure := .thirdCountry, arrival := .memberState, euCarrier := false, distance := 2000 }
    (.delay 400) = 0 := by decide

end EuLaw.AirPassenger
