/-!
# Proleptic Gregorian calendar

Dates, leap years, day numbers and weekdays, as needed to compute legal time limits.

* Day numbers count days from Monday 1 January of year 1 (day number 0), in the proleptic
  Gregorian calendar. Year 0 and earlier years are not represented.
* `Date.toDays` and `Date.ofDays` are inverse bijections between valid dates and day numbers
  (`Date.toDays_ofDays`, `Date.ofDays_toDays`), and `ofDays` always returns a valid date.
* Dates are ordered by day number; on valid dates this is the chronological (lexicographic) order
  (`Date.toDays_lt_of_key_lt`).
-/

namespace EuLaw.Time

/-- Gregorian leap year: divisible by 4, and not by 100 unless by 400. -/
def isLeapYear (y : Nat) : Bool := y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)

/-- Number of days in month `m` (1 to 12) of year `y`; 0 for an invalid month. -/
def daysInMonth (y m : Nat) : Nat :=
  if m = 2 then (if isLeapYear y then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30
  else if 1 ≤ m ∧ m ≤ 12 then 31
  else 0

/-- Number of days in year `y`. -/
def daysInYear (y : Nat) : Nat := if isLeapYear y then 366 else 365

/-- Number of days in the months of year `y` before month `m`. -/
def daysBeforeMonth (y : Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => daysBeforeMonth y m + daysInMonth y m

/-- Number of days from 1 January of year 1 to 1 January of year `y`. -/
def daysBeforeYear (y : Nat) : Nat :=
  365 * (y - 1) + (y - 1) / 4 - (y - 1) / 100 + (y - 1) / 400

/-- A calendar date. Use `Date.Valid` to require an existing day. -/
structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

/-- Days of the week. -/
inductive Weekday where
  | monday | tuesday | wednesday | thursday | friday | saturday | sunday
  deriving DecidableEq, Repr

/-- Weekday of a day number (day 0, 1 January of year 1, is a Monday). -/
def weekdayOfDays (n : Nat) : Weekday :=
  match n % 7 with
  | 0 => .monday
  | 1 => .tuesday
  | 2 => .wednesday
  | 3 => .thursday
  | 4 => .friday
  | 5 => .saturday
  | _ => .sunday

namespace Date

/-- An existing date: year at least 1, month 1 to 12, day within the month. -/
def Valid (d : Date) : Prop :=
  1 ≤ d.year ∧ 1 ≤ d.month ∧ d.month ≤ 12 ∧ 1 ≤ d.day ∧ d.day ≤ daysInMonth d.year d.month

instance (d : Date) : Decidable d.Valid := inferInstanceAs (Decidable (_ ∧ _))

/-- Day number of a date (0 for 1 January of year 1). -/
def toDays (d : Date) : Nat :=
  daysBeforeYear d.year + daysBeforeMonth d.year d.month + (d.day - 1)

/-- Lexicographic key: orders valid dates chronologically. -/
def key (d : Date) : Nat := d.year * 10000 + d.month * 100 + d.day

/-- Finds the month containing day `r` (0-based) counted from the start of month `m`. -/
def findMonth (y : Nat) : Nat → Nat → Nat → Date
  | 0, m, r => ⟨y, m, r + 1⟩
  | f + 1, m, r =>
      if r < daysInMonth y m then ⟨y, m, r + 1⟩ else findMonth y f (m + 1) (r - daysInMonth y m)

/-- Year index (0-based) and day of year (0-based) of a day number, by 400-, 100-, 4- and
    1-year cycles. -/
def yearAndDay (n : Nat) : Nat × Nat :=
  let q400 := n / 146097
  let r1 := n % 146097
  let q100 := min (r1 / 36524) 3
  let r2 := r1 - q100 * 36524
  let q4 := r2 / 1461
  let r3 := r2 % 1461
  let q1 := min (r3 / 365) 3
  (400 * q400 + 100 * q100 + 4 * q4 + q1, r3 - q1 * 365)

/-- The date of a day number. -/
def ofDays (n : Nat) : Date :=
  let (p, r) := yearAndDay n
  findMonth (p + 1) 11 1 r

/-- The date `k` days later. -/
def addDays (d : Date) (k : Nat) : Date := ofDays (d.toDays + k)

/-- The weekday of a date. -/
def weekday (d : Date) : Weekday := weekdayOfDays d.toDays

/-- The same day `n` months later; if that month is too short, its last day. -/
def addMonths (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) + n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

instance : LE Date := ⟨fun a b => a.toDays ≤ b.toDays⟩
instance : LT Date := ⟨fun a b => a.toDays < b.toDays⟩
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.toDays ≤ b.toDays))
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.toDays < b.toDays))

end Date

/-! ## Arithmetic facts -/

theorem isLeapYear_iff (y : Nat) :
    isLeapYear y = true ↔ (y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0)) := by
  simp [isLeapYear]

theorem daysInYear_eq (y : Nat) :
    daysInYear y = if y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0) then 366 else 365 := by
  unfold daysInYear
  by_cases h : y % 4 = 0 ∧ (y % 100 ≠ 0 ∨ y % 400 = 0)
  · simp only [(isLeapYear_iff y).mpr h, h]; simp
  · have : isLeapYear y = false := by
      cases h' : isLeapYear y
      · rfl
      · exact absurd ((isLeapYear_iff y).mp h') h
    simp only [this, h]; simp

private theorem div4_succ (p : Nat) : (p + 1) / 4 = p / 4 + if (p + 1) % 4 = 0 then 1 else 0 := by
  split <;> omega

private theorem div100_succ (p : Nat) :
    (p + 1) / 100 = p / 100 + if (p + 1) % 100 = 0 then 1 else 0 := by
  split <;> omega

private theorem div400_succ (p : Nat) :
    (p + 1) / 400 = p / 400 + if (p + 1) % 400 = 0 then 1 else 0 := by
  split <;> omega

/-- One more year adds the length of that year. -/
theorem daysBeforeYear_succ (y : Nat) (hy : 1 ≤ y) :
    daysBeforeYear (y + 1) = daysBeforeYear y + daysInYear y := by
  obtain ⟨p, rfl⟩ : ∃ p, y = p + 1 := ⟨y - 1, by omega⟩
  have hle : p / 100 ≤ p / 4 := by omega
  have h4 := div4_succ p
  have h100 := div100_succ p
  have h400 := div400_succ p
  rw [daysInYear_eq]
  simp only [daysBeforeYear, Nat.add_sub_cancel]
  by_cases a : (p + 1) % 4 = 0 <;> by_cases b : (p + 1) % 100 = 0 <;>
    by_cases c : (p + 1) % 400 = 0 <;> simp [a, b, c] at h4 h100 h400 ⊢ <;> omega

theorem daysBeforeYear_le_succ (y : Nat) : daysBeforeYear y ≤ daysBeforeYear (y + 1) := by
  cases y with
  | zero => decide
  | succ y => rw [daysBeforeYear_succ (y + 1) (by omega)]; omega

theorem daysBeforeYear_mono {a b : Nat} (h : a ≤ b) : daysBeforeYear a ≤ daysBeforeYear b := by
  induction b with
  | zero => rw [Nat.le_zero.mp h]; exact Nat.le_refl _
  | succ b ih =>
    rcases Nat.lt_or_eq_of_le h with h | h
    · exact Nat.le_trans (ih (by omega)) (daysBeforeYear_le_succ b)
    · rw [h]; exact Nat.le_refl _

/-- Days of 400-year, 100-year, 4-year and 1-year cycles. -/
theorem daysBeforeYear_cycles (a b c d : Nat) (hb : b ≤ 3) (hc : c ≤ 24) (hd : d ≤ 3) :
    daysBeforeYear (400 * a + 100 * b + 4 * c + d + 1) =
      146097 * a + 36524 * b + 1461 * c + 365 * d := by
  simp only [daysBeforeYear, Nat.add_sub_cancel]
  have e4 : (400 * a + 100 * b + 4 * c + d) / 4 = 100 * a + 25 * b + c := by omega
  have e100 : (400 * a + 100 * b + 4 * c + d) / 100 = 4 * a + b := by omega
  have e400 : (400 * a + 100 * b + 4 * c + d) / 400 = a := by omega
  rw [e4, e100, e400]
  omega

theorem daysInMonth_le (y m : Nat) : daysInMonth y m ≤ 31 := by
  unfold daysInMonth; repeat' split
  all_goals omega

theorem daysInMonth_pos (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 1 ≤ daysInMonth y m := by
  unfold daysInMonth; repeat' split
  all_goals omega

theorem daysBeforeMonth_add_le (y m : Nat) (h : m ≤ 12) :
    daysBeforeMonth y m + daysInMonth y m ≤ daysInYear y := by
  unfold daysInYear
  cases hl : isLeapYear y <;>
    (match m, h with
     | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ | 7, _ | 8, _ | 9, _ | 10, _ | 11, _
     | 12, _ => simp [daysBeforeMonth, daysInMonth, *])

theorem daysBeforeMonth_twelve (y : Nat) :
    daysBeforeMonth y 12 + daysInMonth y 12 = daysInYear y := by
  unfold daysInYear
  cases h : isLeapYear y <;> simp [daysBeforeMonth, daysInMonth, h]

theorem daysBeforeMonth_lt_mono (y : Nat) {a b : Nat} (h : a < b) :
    daysBeforeMonth y a + daysInMonth y a ≤ daysBeforeMonth y b := by
  induction b with
  | zero => omega
  | succ b ih =>
    show _ ≤ daysBeforeMonth y b + daysInMonth y b
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | h
    · have := ih h; omega
    · subst h; omega

/-! ## Round trip between dates and day numbers -/

namespace Date

/-- `findMonth` lands on the right day number. -/
theorem findMonth_spec (y f m r : Nat) :
    (findMonth y f m r).year = y ∧
      daysBeforeMonth y (findMonth y f m r).month + ((findMonth y f m r).day - 1) =
        daysBeforeMonth y m + r := by
  induction f generalizing m r with
  | zero => simp [findMonth]
  | succ f ih =>
    unfold findMonth
    split
    · simp
    · obtain ⟨h1, h2⟩ := ih (m + 1) (r - daysInMonth y m)
      refine ⟨h1, ?_⟩
      rw [h2]
      show daysBeforeMonth y m + daysInMonth y m + (r - daysInMonth y m) = _
      omega

/-- `findMonth` returns an existing day when started on a month and a day within the year. -/
theorem findMonth_valid (y f m r : Nat) (hy : 1 ≤ y) (hm : 1 ≤ m) (hf : m + f = 12)
    (hr : daysBeforeMonth y m + r < daysInYear y) : (findMonth y f m r).Valid := by
  induction f generalizing m r with
  | zero =>
    have := daysBeforeMonth_twelve y
    have hm12 : m = 12 := by omega
    rw [hm12] at hr
    simp only [findMonth, Valid, hm12]
    omega
  | succ f ih =>
    unfold findMonth
    split
    · simp only [Valid]; omega
    · apply ih (m + 1) _ (by omega) (by omega)
      show daysBeforeMonth y m + daysInMonth y m + (r - daysInMonth y m) < _
      omega

theorem yearAndDay_spec (n : Nat) :
    daysBeforeYear ((yearAndDay n).1 + 1) + (yearAndDay n).2 = n ∧
      (yearAndDay n).2 < daysInYear ((yearAndDay n).1 + 1) := by
  simp only [yearAndDay]
  have e1 : n = 146097 * (n / 146097) + n % 146097 := by omega
  have e2 : n % 146097 < 146097 := Nat.mod_lt _ (by decide)
  generalize n / 146097 = a at *
  generalize n % 146097 = r1 at *
  have fb : min (r1 / 36524) 3 ≤ 3 ∧ min (r1 / 36524) 3 * 36524 ≤ r1 ∧
      r1 - min (r1 / 36524) 3 * 36524 ≤ 36524 ∧
      (min (r1 / 36524) 3 < 3 → r1 - min (r1 / 36524) 3 * 36524 < 36524) := by
    rw [Nat.min_def]; split <;> omega
  generalize min (r1 / 36524) 3 = b at *
  have fc : r1 - b * 36524 = 1461 * ((r1 - b * 36524) / 1461) + (r1 - b * 36524) % 1461 ∧
      (r1 - b * 36524) % 1461 < 1461 ∧ (r1 - b * 36524) / 1461 ≤ 24 ∧
      ((r1 - b * 36524) / 1461 = 24 → b < 3 → (r1 - b * 36524) % 1461 < 1460) := by
    omega
  generalize (r1 - b * 36524) / 1461 = c at *
  generalize (r1 - b * 36524) % 1461 = r3 at *
  have fd : min (r3 / 365) 3 ≤ 3 ∧ min (r3 / 365) 3 * 365 ≤ r3 ∧
      r3 - min (r3 / 365) 3 * 365 ≤ 365 ∧
      (r3 - min (r3 / 365) 3 * 365 = 365 → min (r3 / 365) 3 = 3 ∧ r3 = 1460) := by
    rw [Nat.min_def]; split <;> omega
  generalize min (r3 / 365) 3 = d at *
  rw [daysBeforeYear_cycles a b c d (by omega) (by omega) (by omega), daysInYear_eq]
  constructor
  · omega
  · split
    · omega
    · rename_i hl
      apply Nat.lt_of_le_of_ne (by omega)
      intro h
      apply hl
      omega

theorem ofDays_spec (n : Nat) : (ofDays n).Valid ∧ (ofDays n).toDays = n := by
  obtain ⟨h1, h2⟩ := yearAndDay_spec n
  unfold ofDays toDays
  generalize yearAndDay n = q at h1 h2
  obtain ⟨p, r⟩ := q
  simp only at h1 h2 ⊢
  obtain ⟨hy, hd⟩ := findMonth_spec (p + 1) 11 1 r
  refine ⟨findMonth_valid (p + 1) 11 1 r (by omega) (by omega) (by omega) ?_, ?_⟩
  · simpa [daysBeforeMonth, daysInMonth] using h2
  · have h0 : daysBeforeMonth (p + 1) 1 = 0 := by simp [daysBeforeMonth, daysInMonth]
    rw [hy]; omega

/-- `ofDays` always returns an existing date. -/
theorem ofDays_valid (n : Nat) : (ofDays n).Valid := (ofDays_spec n).1

/-- Round trip from day numbers. -/
@[simp] theorem toDays_ofDays (n : Nat) : (ofDays n).toDays = n := (ofDays_spec n).2

/-- On valid dates, chronological order implies order of day numbers. -/
theorem toDays_lt_of_key_lt {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key < b.key) :
    a.toDays < b.toDays := by
  obtain ⟨ha1, ha2, ha3, ha4, ha5⟩ := ha
  obtain ⟨hb1, hb2, hb3, hb4, hb5⟩ := hb
  have la := daysInMonth_le a.year a.month
  have lb := daysInMonth_le b.year b.month
  unfold key at h
  unfold toDays
  have hcases : a.year < b.year ∨ (a.year = b.year ∧ (a.month < b.month ∨
      (a.month = b.month ∧ a.day < b.day))) := by omega
  rcases hcases with hy | ⟨hy, hm | ⟨hm, hd⟩⟩
  · have e1 := daysBeforeMonth_add_le a.year a.month ha3
    have e2 := daysBeforeYear_succ a.year ha1
    have e3 := daysBeforeYear_mono (show a.year + 1 ≤ b.year by omega)
    omega
  · rw [hy] at ha5 ⊢
    have := daysBeforeMonth_lt_mono b.year hm
    omega
  · rw [hy, hm]; omega

theorem key_le_of_toDays_le {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a.toDays ≤ b.toDays) : a.key ≤ b.key :=
  Nat.not_lt.mp fun h' => Nat.not_lt.mpr h (toDays_lt_of_key_lt hb ha h')

theorem eq_of_key_eq {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key = b.key) : a = b := by
  have la := daysInMonth_le a.year a.month
  have lb := daysInMonth_le b.year b.month
  obtain ⟨_, _, _, _, _⟩ := ha
  obtain ⟨_, _, _, _, _⟩ := hb
  unfold key at h
  cases a; cases b
  simp only [mk.injEq]
  simp only at *
  omega

theorem toDays_le_of_key_le {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key ≤ b.key) :
    a.toDays ≤ b.toDays := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · exact Nat.le_of_lt (toDays_lt_of_key_lt ha hb h)
  · rw [eq_of_key_eq ha hb h]; exact Nat.le_refl _

/-- `toDays` is injective on valid dates. -/
theorem eq_of_toDays_eq {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a.toDays = b.toDays) : a = b :=
  eq_of_key_eq ha hb (Nat.le_antisymm (key_le_of_toDays_le ha hb (Nat.le_of_eq h))
    (key_le_of_toDays_le hb ha (Nat.le_of_eq h.symm)))

/-- Round trip from valid dates. -/
theorem ofDays_toDays {d : Date} (hd : d.Valid) : ofDays d.toDays = d :=
  eq_of_toDays_eq (ofDays_valid _) hd (toDays_ofDays _)

/-! ## Adding days and months -/

@[simp] theorem toDays_addDays (d : Date) (k : Nat) : (d.addDays k).toDays = d.toDays + k :=
  toDays_ofDays _

/-- Adding more days gives a later date. -/
theorem addDays_mono (d : Date) {k₁ k₂ : Nat} (h : k₁ ≤ k₂) : d.addDays k₁ ≤ d.addDays k₂ := by
  show (d.addDays k₁).toDays ≤ (d.addDays k₂).toDays
  simp; omega

/-- Adding days is monotone in the starting date. -/
theorem addDays_mono_left {a b : Date} (h : a ≤ b) (k : Nat) : a.addDays k ≤ b.addDays k := by
  show (a.addDays k).toDays ≤ (b.addDays k).toDays
  have : a.toDays ≤ b.toDays := h
  simp; omega

theorem addDays_valid (d : Date) (k : Nat) : (d.addDays k).Valid := ofDays_valid _

/-- A week later is the same weekday. -/
theorem weekday_addDays_seven (d : Date) : (d.addDays 7).weekday = d.weekday := by
  unfold weekday; rw [toDays_addDays]
  unfold weekdayOfDays
  rw [show (d.toDays + 7) % 7 = d.toDays % 7 by omega]

theorem addMonths_valid {d : Date} (hd : d.Valid) (n : Nat) : (d.addMonths n).Valid := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hd
  have := daysInMonth_pos ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1) (by omega) (by omega)
  simp only [addMonths, Valid]
  refine ⟨by omega, by omega, by omega, ?_, Nat.min_le_right _ _⟩
  rw [Nat.le_min]; omega

/-- Adding months is monotone in the starting date (chronological order). -/
private theorem key_step (ia ib da db : Nat) (h : ia < ib) (ha : da ≤ 31) :
    ia / 12 * 10000 + (ia % 12 + 1) * 100 + da ≤ ib / 12 * 10000 + (ib % 12 + 1) * 100 + db := by
  omega

theorem addMonths_key_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a.key ≤ b.key)
    (n : Nat) : (a.addMonths n).key ≤ (b.addMonths n).key := by
  obtain ⟨_, _, _, _, ha5⟩ := ha
  obtain ⟨_, _, _, _, hb5⟩ := hb
  have la := daysInMonth_le a.year a.month
  have lb := daysInMonth_le b.year b.month
  unfold key at h
  simp only [addMonths, key]
  by_cases hym : a.year = b.year ∧ a.month = b.month
  · obtain ⟨hy, hm⟩ := hym
    have hd : a.day ≤ b.day := by omega
    rw [hy, hm]
    have : ∀ c, min a.day c ≤ min b.day c := fun c => by omega
    exact Nat.add_le_add_left (this _) _
  · have hi : a.year * 12 + (a.month - 1) + n < b.year * 12 + (b.month - 1) + n := by omega
    generalize a.year * 12 + (a.month - 1) + n = ia at *
    generalize b.year * 12 + (b.month - 1) + n = ib at *
    exact key_step ia ib _ _ hi (Nat.le_trans (Nat.min_le_left _ _) (by omega))

/-- Adding months never goes back in time. -/
theorem key_le_addMonths {d : Date} (hd : d.Valid) (n : Nat) : d.key ≤ (d.addMonths n).key := by
  obtain ⟨_, _, _, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [addMonths, key]
  by_cases hn : n = 0
  · subst hn
    have e1 : (d.year * 12 + (d.month - 1) + 0) / 12 = d.year := by omega
    have e2 : (d.year * 12 + (d.month - 1) + 0) % 12 + 1 = d.month := by omega
    rw [e1, e2, Nat.min_eq_left h5]; omega
  · have := Nat.min_le_left d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
    omega

theorem toDays_le_addMonths {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ (d.addMonths n).toDays :=
  toDays_le_of_key_le hd (addMonths_valid hd n) (key_le_addMonths hd n)

/-- Adding months is monotone in the starting date. -/
theorem addMonths_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) (n : Nat) :
    a.addMonths n ≤ b.addMonths n :=
  toDays_le_of_key_le (addMonths_valid ha n) (addMonths_valid hb n)
    (addMonths_key_mono ha hb (key_le_of_toDays_le ha hb h) n)

end Date

/-! ## Tests -/

namespace Date

-- Day 0 is Monday 1 January of year 1.
#guard ofDays 0 == ⟨1, 1, 1⟩
#guard weekday ⟨1, 1, 1⟩ == .monday
-- Known weekdays.
#guard weekday ⟨2000, 1, 1⟩ == .saturday
#guard weekday ⟨2025, 12, 19⟩ == .friday
#guard weekday ⟨2026, 12, 10⟩ == .thursday
#guard weekday ⟨1971, 6, 3⟩ == .thursday
-- Leap years.
#guard isLeapYear 2000 && isLeapYear 2024 && !isLeapYear 1900 && !isLeapYear 2025
#guard daysInMonth 2024 2 == 29 && daysInMonth 2100 2 == 28
-- Adding days across month, year and leap-day boundaries.
#guard addDays ⟨2025, 12, 19⟩ 14 == ⟨2026, 1, 2⟩
#guard addDays ⟨2024, 2, 28⟩ 1 == ⟨2024, 2, 29⟩
#guard addDays ⟨2023, 2, 28⟩ 1 == ⟨2023, 3, 1⟩
#guard addDays ⟨1999, 12, 31⟩ 1 == ⟨2000, 1, 1⟩
-- Adding months: end-of-month clamping.
#guard addMonths ⟨2025, 1, 31⟩ 1 == ⟨2025, 2, 28⟩
#guard addMonths ⟨2024, 1, 31⟩ 1 == ⟨2024, 2, 29⟩
#guard addMonths ⟨2024, 2, 29⟩ 12 == ⟨2025, 2, 28⟩
#guard addMonths ⟨2025, 11, 15⟩ 3 == ⟨2026, 2, 15⟩
-- Round trip checked on every day from 1 January 1900 to 31 December 2199 (109 572 days).
#guard (List.range 109572).all fun k =>
  let n := toDays ⟨1900, 1, 1⟩ + k
  (ofDays n).toDays == n && decide (ofDays n).Valid
example : (ofDays 738000).toDays = 738000 := by decide
example : ofDays (toDays ⟨2025, 12, 19⟩) = ⟨2025, 12, 19⟩ := by decide

end Date

end EuLaw.Time
