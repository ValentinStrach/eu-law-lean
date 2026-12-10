import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 1224/2009 (Control Regulation) as amended by Regulation (EU) 2023/2842

Sources, retrieved from CELLAR on 10 December 2026: consolidated versions 02009R1224-20260110
and 02009R1224-20280110 (the latter anticipates the provisions applicable from 10 January 2028;
the articles modelled here are identical in both), and Regulation (EU) 2023/2842
(<http://publications.europa.eu/resource/celex/32023R2842>, OJ L, 20.12.2023). The last
amendment recorded is Regulation (EU) 2024/2594 (not relevant here).

## Logbook margins of tolerance, Art. 14(3) and (4)

* Art. 14(3): compared with the quantities landed or the result of an inspection, the permitted
  margin of tolerance in logbook estimates of fish retained on board is 10 % per species; 20 %
  per species for species retained on board in quantities not exceeding 100 kg live weight.
* Art. 14(4): for unsorted landings in the small pelagic and industrial fisheries (Art. 15(1)(a),
  first and third indents, of Regulation 1380/2013) and in tropical tuna purse seine fisheries:
  (a) landings in listed ports: species of 2 % or more (by weight of all species landed): 10 % of
  the total quantity of all species recorded in the logbook; species under 2 %: 200 kg or 0.5 %
  of that total, whichever is greater; and, in any event, 10 % for the total of all species;
  (b) other landings: species of 2 % or more: 10 % per species; species under 2 %: 200 kg or 20 %
  per species, whichever is greater.
* Regulation (EU) 2016/1139 (Baltic multiannual plan), Art. 13 as replaced by Art. 5(2) of
  Regulation 2023/2842: until 10 January 2028, for unsorted landings under that plan, 20 % per
  species, except in listed ports, where Art. 14(4)(a) applies.
* Regulation 2023/2842, Art. 7(5): these margins apply from 10 July 2024.

## Point system, Art. 92 (Title VIII as replaced by point (75) of Art. 1 of Regulation
2023/2842, applicable from 10 January 2026)

* Art. 92(2) and (4): points under Annex III are assigned to the licence holder and the master.
* Art. 92(5): several serious infringements detected in one inspection: at most 12 points.
* Art. 92(6): at 18 points or more, automatic suspension of the licence or right to command for
  at least two months; four months for a second suspension at 36 points or more; eight months
  for a third at 54; one year for a fourth at 72; withdrawal at a fifth suspension at 90 points.
* Art. 92(8): all points are deleted if no serious infringement is committed within three years
  of the last confirmed one.

## Application dates of Regulation 2023/2842 (Arts. 7 and 8)

* Entry into force: 9 January 2024 (20 days after publication on 20 December 2023); points (7),
  (8), (9), (49), (63) of Art. 1, Art. 2, and the empowerments apply from that date (Art. 7(3),
  (9), (14)).
* 10 July 2024: margins of tolerance (Art. 7(5)), Art. 5(2).
* 1 January 2026: point (76) (Arts. 93a and following, national control programmes) (Art. 7(6)).
* 10 January 2026: Art. 1 in general, Arts. 3, 4 and 6 (Art. 7(2), (10), (11), (13)).
* 10 January 2027: end of the old sampling plans, control plans and common control programmes
  (Art. 8(3)).
* 10 January 2028: points (10), (14), (22), (36) to (42) and (50) (Art. 7(7)); points (58),
  (60), (62) for fishing without a vessel (Art. 7(8)); Art. 5(1) (Art. 7(12)); for vessels under
  12 m, Arts. 9, 14(1), (2) and (7) to (12), 15, 19a, 21 to 24 and 48 (Art. 8(2)).
* 31 December 2029: last day on which a Member State may exempt vessels under 9 m from carrying
  a vessel monitoring system (Art. 9(4) as replaced).

No date in 2030 was found in the text.

Assumptions:
* A margin is a percentage of the landed or inspected quantity of the species (the reference),
  and the 100 kg threshold refers to that quantity; both are inputs in kilograms.
* Art. 92(6): the n-th suspension is triggered when the points reach 18 times n; the "at least"
  two months of the first suspension is represented by its minimum.
* Art. 92(8): three years after the last infringement is the same calendar date three years
  later.
-/

namespace EuLaw.Fisheries.Control

open EuLaw.Time

/-! ## Logbook margins of tolerance -/

/-- Absolute difference. -/
def diff (a b : Nat) : Nat := (a - b) + (b - a)

/-- The applicable tolerance regime. -/
inductive Regime where
  /-- Art. 14(3). -/
  | general
  /-- Art. 14(4)(a): unsorted pelagic, industrial or tropical tuna landings in a listed port. -/
  | unsortedListedPort
  /-- Art. 14(4)(b): such landings elsewhere. -/
  | unsortedOther
  /-- Art. 13 of Regulation 2016/1139: unsorted Baltic landings outside listed ports. -/
  | balticUnsorted
  deriving DecidableEq, Repr

/-- One species on one trip. -/
structure SpeciesRecord where
  /-- Logbook estimate (kg). -/
  estimate : Nat
  /-- Landed or inspected quantity (kg). -/
  actual : Nat
  deriving DecidableEq, Repr

/-- The whole trip. -/
structure Trip where
  /-- Total of all species recorded in the logbook (kg). -/
  totalRecorded : Nat
  /-- Total of all species landed (kg). -/
  totalLanded : Nat
  deriving DecidableEq, Repr

/-- Art. 14(4): the species represents 2 % or more of all species landed. -/
def major (t : Trip) (s : SpeciesRecord) : Bool := decide (2 * t.totalLanded ≤ s.actual * 100)

/-- Date until which the Baltic derogation applies (exclusive). -/
def balticEnd : Date := ⟨2028, 1, 10⟩

/-- The regime, given the fishery, the port and the date. -/
def regime (unsortedPelagicOrTuna unsortedBaltic listedPort : Bool) (d : Date) : Regime :=
  if unsortedPelagicOrTuna && listedPort then .unsortedListedPort
  else if unsortedBaltic && listedPort then .unsortedListedPort
  else if unsortedBaltic && decide (d.toDays < balticEnd.toDays) then .balticUnsorted
  else if unsortedPelagicOrTuna || unsortedBaltic then .unsortedOther
  else .general

/-- Art. 14(3) and (4): the estimate for the species is within the margin of tolerance. -/
def withinTolerance (r : Regime) (t : Trip) (s : SpeciesRecord) : Bool :=
  let e := diff s.estimate s.actual
  match r with
  | .general =>
      if s.actual ≤ 100 then decide (e * 100 ≤ 20 * s.actual)
      else decide (e * 100 ≤ 10 * s.actual)
  | .unsortedListedPort =>
      if major t s then decide (e * 100 ≤ 10 * t.totalRecorded)
      else decide (e ≤ 200 ∨ e * 1000 ≤ 5 * t.totalRecorded)
  | .unsortedOther =>
      if major t s then decide (e * 100 ≤ 10 * s.actual)
      else decide (e ≤ 200 ∨ e * 100 ≤ 20 * s.actual)
  | .balticUnsorted => decide (e * 100 ≤ 20 * s.actual)

/-- Art. 14(4)(a), second subparagraph: the total of all species within 10 %. -/
def totalWithinTolerance (t : Trip) : Bool :=
  decide (diff t.totalRecorded t.totalLanded * 100 ≤ 10 * t.totalRecorded)

/-- Art. 14(3): above 100 kg, an exact estimate is within tolerance, and so is an error of
    10 %. -/
theorem general_ten_percent (t : Trip) (s : SpeciesRecord)
    (h : diff s.estimate s.actual * 100 ≤ 10 * s.actual) :
    withinTolerance .general t s = true := by
  simp only [withinTolerance]; split <;> simp <;> omega

/-- Art. 14(3): above 100 kg, an error of more than 10 % is outside tolerance. -/
theorem general_over_ten (t : Trip) (s : SpeciesRecord) (h1 : 100 < s.actual)
    (h : 10 * s.actual < diff s.estimate s.actual * 100) :
    withinTolerance .general t s = false := by
  simp only [withinTolerance]
  split
  · omega
  · simp; omega

/-- Art. 14(4)(b): an error of 200 kg on a minor species is always within tolerance. -/
theorem minor_200kg (t : Trip) (s : SpeciesRecord) (hm : major t s = false)
    (h : diff s.estimate s.actual ≤ 200) :
    withinTolerance .unsortedOther t s = true := by
  simp [withinTolerance, hm, h]

/-- The Baltic derogation ends on 10 January 2028. -/
theorem baltic_ends (p l : Bool) :
    regime p true l ⟨2028, 1, 10⟩ ≠ .balticUnsorted := by
  cases p <;> cases l <;> decide

/-! ## Point system, Art. 92 -/

/-- Art. 92(5): points for one inspection, capped at 12. -/
def inspectionPoints (pts : List Nat) : Nat := min pts.sum 12

theorem inspectionPoints_le (pts : List Nat) : inspectionPoints pts ≤ 12 := Nat.min_le_right _ _

/-- Art. 92(6): consequence of reaching a number of points. -/
inductive Outcome where
  | none
  /-- Suspension of the licence and right to command, in months (minimum for the first). -/
  | suspension (months : Nat)
  /-- Permanent withdrawal. -/
  | withdrawal
  deriving DecidableEq, Repr

/-- Art. 92(6): outcome for a holder with `prior` earlier suspensions and `points` in total. -/
def outcome (prior points : Nat) : Outcome :=
  if points < 18 * (prior + 1) then .none
  else match prior with
    | 0 => .suspension 2
    | 1 => .suspension 4
    | 2 => .suspension 8
    | 3 => .suspension 12
    | _ => .withdrawal

/-- Withdrawal requires at least 90 points. -/
theorem withdrawal_ge_90 {k p : Nat} (h : outcome k p = .withdrawal) : 90 ≤ p := by
  simp only [outcome] at h
  split at h
  · cases h
  · match k, h with
    | k + 4, _ => omega

/-- Under 18 points there is never any suspension. -/
theorem below_18 (k p : Nat) (h : p < 18) : outcome k p = .none := by
  simp only [outcome]
  split
  · rfl
  · omega

/-- Art. 92(8): points remaining on `today` after the last serious infringement on `last`. -/
def pointsOn (points : Nat) (last today : Date) : Nat :=
  if (⟨last.year + 3, last.month, last.day⟩ : Date).toDays ≤ today.toDays then 0 else points

/-! ## Application dates of Regulation 2023/2842 -/

/-- Milestones (Arts. 7 and 8 of Regulation 2023/2842, Art. 9(4) as replaced). -/
inductive Milestone where
  | entryIntoForce
  | toleranceMargins
  | nationalControlProgrammes
  | general
  | oldControlProgrammesEnd
  | lateProvisionsAndSmallVessels
  | vmsExemptionUnder9mEnds
  deriving DecidableEq, Repr

/-- The date of each milestone (for `vmsExemptionUnder9mEnds`, the last day of the
    exemption). -/
def Milestone.date : Milestone → Date
  | .entryIntoForce => ⟨2024, 1, 9⟩
  | .toleranceMargins => ⟨2024, 7, 10⟩
  | .nationalControlProgrammes => ⟨2026, 1, 1⟩
  | .general => ⟨2026, 1, 10⟩
  | .oldControlProgrammesEnd => ⟨2027, 1, 10⟩
  | .lateProvisionsAndSmallVessels => ⟨2028, 1, 10⟩
  | .vmsExemptionUnder9mEnds => ⟨2029, 12, 31⟩

/-- Whether a milestone has been reached on a date. -/
def reached (m : Milestone) (d : Date) : Bool := decide (m.date.toDays ≤ d.toDays)

/-- Art. 8(2): the amended logbook rules of Art. 14(1) and (2) apply to a vessel on a date. -/
def amendedLogbookApplies (under12m : Bool) (d : Date) : Bool :=
  if under12m then reached .lateProvisionsAndSmallVessels d else reached .general d

/-- On 10 December 2026, the general application date has passed, the 2028 one has not. -/
theorem state_on_10_december_2026 :
    reached .general ⟨2026, 12, 10⟩ = true ∧
      reached .lateProvisionsAndSmallVessels ⟨2026, 12, 10⟩ = false := by decide

end EuLaw.Fisheries.Control
