import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2016/399: the Schengen Borders Code

Regulation (EU) 2016/399 of the European Parliament and of the Council of 9 March 2016 on a
Union Code on the rules governing the movement of persons across borders (Schengen Borders
Code) (codification), OJ L 77, 23.3.2016, p. 1, ELI <http://data.europa.eu/eli/reg/2016/399/oj>,
CELEX 32016R0399.

## Version used

Consolidated version 02016R0399-20251012 (CELLAR), which includes:
* Regulation (EU) 2016/1624 (M1) and Regulation (EU) 2017/458 (M2, systematic checks against
  databases, Art. 8(2a) to (2d));
* Regulation (EU) 2017/2225 (M3, Entry/Exit System: Arts. 6(1)(f), 6(1a), 6a, 8, 9(3), 9(3a),
  11, 12, 12a, 14(2) and (3), 42a and Annex V), which takes effect with the start of operations
  of the EES; Commission Implementing Decision (EU) 2025/1544 (M4, read on CELLAR in this run),
  Art. 1: the EES "shall start operations on 12 October 2025" (recital: Cyprus does not
  operate it from the start);
* Regulation (EU) 2019/817 (M5) and Regulation (EU) 2021/1134 (M6, interoperability);
* Regulation (EU) 2024/1717 (M7), the reform of internal border control (Arts. 25 to 28, 25a,
  27a, 42b), and the corrigendum C1 to Regulation 2017/2225.

CELLAR records no amending act after Regulation 2024/1717. Regulation (EU) 2018/1240 (ETIAS) is
recorded as an amending act but its amendments to this Code are not in the consolidated version
used; whether ETIAS had started operations by 11 December 2026 was not checked in this run, so
the travel authorisation is not modelled. No pending proposal is modelled.

Regulation (EU) 2025/1534 of 18 July 2025 on temporary derogations as regards the progressive
start of operations of the EES (OJ L, 2025/1534, 23.7.2025), read on CELLAR in this run, does
not amend the Code but derogates from it: its Art. 2(1) defines the "progressive start of
operations" as "the period of 180 days starting from" the EES start date; its Art. 5(2)
requires systematic stamping of the persons registered in the EES during that period; its
Art. 5(13) moves the transitional period of Art. 12a of the Code to "the first day after the
end of the progressive start"; its Art. 8(2) makes it cease to apply 180 days after the start
date (with longer periods for some provisions, not modelled).

## Checked figures and rules

* Art. 6(1): short stays of no more than 90 days in any 180-day period, "which entails
  considering the 180-day period preceding each day of stay"; travel document valid at least
  three months after the intended departure (waivable in a justified emergency) and issued
  within the previous 10 years; visa if required unless the holder has a residence permit or
  a long-stay visa; purpose and means; no SIS alert; no threat; biometric data for the EES.
* Art. 6(1a): one single 90/180 period for the Member States operating the EES.
* Art. 6(2): the date of entry is the first day and the date of exit the last day of stay;
  stays under a residence permit or long-stay visa are not counted.
* Art. 6(5): transit of residence permit and long-stay visa holders, visa issued at the
  border, humanitarian grounds, national interest or international obligations.
* Art. 6a: persons registered in the EES (Art. 6a(1)) and persons not registered (Art. 6a(3)).
* Art. 8: checks on persons enjoying free movement (Art. 8(2)) and thorough checks on
  third-country nationals (Art. 8(3)), including the verification of the maximum authorised
  stay for persons registered in the EES on entry (Art. 8(3)(a)(iiia)) and exit
  (Art. 8(3)(g)(iv)).
* Art. 9: relaxation only for exceptional and unforeseen circumstances (traffic intensity,
  excessive waiting, resources exhausted); entry before exit; EES data still entered.
* Art. 11: stamping after the EES start: optional for residence permit and long-stay visa
  holders where national law so provides (Art. 11(1)), mandatory for holders of a Facilitated
  (Rail) Transit Document (Art. 11(2)).
* Art. 12: presumption of overstay without an EES file, rebuttable.
* Art. 12a: transitional period of 180 days during which stamps are checked as well as EES
  data.
* Art. 14: refusal for failure of any Art. 6(1) condition outside Art. 6(5); substantiated
  decision on the Annex V, Part B standard form (grounds (A) to (I)), immediate effect; appeal
  without suspensive effect; EES registration of refusals (Art. 14(2), third subparagraph).
* Art. 25: serious threat to public policy or internal security; last resort; Art. 25(3) same
  threat where the justification rests on the same grounds.
* Art. 25a: unforeseeable threat requiring immediate action: no longer than 1 month,
  prolongable up to a maximum duration of three months (Art. 25a(3)); foreseeable threat:
  notification at the latest 4 weeks before (Art. 25a(4)), up to six months, renewable periods
  of up to 6 months, maximum 2 years (Art. 25a(5)); major exceptional situation: an additional
  period of up to 6 months and a further and final additional period of up to 6 months
  (Art. 25a(6)); Commission opinion within 3 months after the notification (Art. 25a(6),
  second subparagraph).
* Arts. 26(2) and 27(2): risk assessment once the control has been in place for 6 months.
* Art. 27a(3): Commission opinion where a prolongation leads to 12 months in total.
* Art. 28: Council implementing decision for up to 6 months, renewable for periods of up to 6
  months as long as the public health emergency persists (no overall maximum).
* Art. 29: up to six months, prolonged no more than three times for up to six months each.
* Art. 42a: stamping in the Member States not yet operating the EES (Art. 42a(1), (2), (6) and
  (7)).
* Art. 45: entry into force on the twentieth day following publication (12 April 2016).

## Case law

* NW v Landespolizeidirektion Steiermark, C-368/20 and C-369/20 (Grand Chamber, 26 April 2022),
  operative part read on CELLAR in this run: Art. 25(4), as amended by Regulation 2016/1624,
  precludes reintroduction under Arts. 25 and 27 beyond the maximum total duration of six
  months where no new threat exists that would justify applying afresh the periods of Art. 25.
  The rule was written for the version before Regulation 2024/1717; the model keeps its logic
  (durations are counted per threat, a new threat restarts the count, `monthsForThreat`) with
  the caps of the amended Art. 25a.

## Assumptions

* The 180-day period. "The 180-day period preceding each day of stay" is read as the day of
  stay itself and the 179 days before it (`windowStart`), so that a stay of exactly 90 days is
  lawful and the 91st day is not. The alternative reading (the 180 days strictly before the
  day) is not modelled.
* Art. 6(1) and Annex V, Part B (F) concern the intended stay: only the days of the intended
  stay are checked against their 180-day periods (`Applicant.stayOk`); an old overstay outside
  those periods is not a ground of refusal under (F).
* Days are `EuLaw.Time.Date` day numbers. The caller lists the stays in all the Member States
  operating the EES (Art. 6(1a), single period); stays under a residence permit or long-stay
  visa are flagged and not counted (Art. 6(2)).
* Ten years. "Issued within the previous 10 years" is checked on the date of entry: the entry
  date is no later than the issue date plus 120 months (`Date.addMonths`).
* Annex V, Part B has no letter for missing biometric data (Art. 6(1)(f)); the model lists it as
  a separate ground (`noBiometrics`). An alert in a national register is reported under (H),
  as on the form.
* Qualitative conditions (purpose, means, threat, necessity and proportionality, last resort)
  are Boolean inputs.
* Durations of internal border control are counted in whole months; the end of a period is the
  same day `n` months later (`controlEnd`, `Date.addMonths`). Additional periods under
  Art. 25a(6) are allowed only once the two-year maximum of Art. 25a(5) has been reached (they
  are periods "in excess of the maximum period"); the second one requires the confirmation
  procedure of Art. 25a(6), third subparagraph (`finalConfirmed`). Each procedure is capped
  separately: whether months under Art. 25a(3) count towards the two years of Art. 25a(5) is
  not modelled.
* Progressive start. The 180 days "starting from" 12 October 2025 include that day: the
  progressive start runs from 12 October 2025 to 9 April 2026, and the Art. 12a transitional
  period from 10 April to 6 October 2026. The persons of Art. 2(1) and (2) of Regulation
  2017/2226 stamped under Art. 5(2) of Regulation 2025/1534 are taken to be those of
  Art. 6a(1) of the Code.
* Stamping before 12 October 2025 followed the former Art. 11, which is not in the version
  used: `stamping` returns `none` for that phase.

Not modelled: Arts. 2 to 5, 7, 8a to 8d (self-service systems, e-gates, national facilitation
programmes), 10, 13, 15 to 24 (staff, cooperation, specific rules, checks within the territory
and the Art. 23a transfer procedure), 30 to 44 except the provisions listed above, and the
Annexes except Annex V.
-/

namespace EuLaw.Migration.SchengenBorders

open EuLaw.Time

/-! ## Art. 6(1) and 6(2): counting days of stay -/

/-- Art. 6(1), first subparagraph: the number of days `n` in the run `[a, a + l)` on which the
    person is present (`p n = true`). -/
def cnt (p : Nat → Bool) (a : Nat) : Nat → Nat
  | 0 => 0
  | l + 1 => cnt p a l + if p (a + l) then 1 else 0

/-- Helper for Art. 6(1): splitting a run of days in two. -/
theorem cnt_add (p : Nat → Bool) (a l : Nat) :
    ∀ m, cnt p a (l + m) = cnt p a l + cnt p (a + l) m
  | 0 => rfl
  | m + 1 => by
    show cnt p a (l + m) + (if p (a + (l + m)) then 1 else 0) =
      cnt p a l + (cnt p (a + l) m + if p (a + l + m) then 1 else 0)
    rw [cnt_add p a l m, Nat.add_assoc a l m, Nat.add_assoc]

/-- Helper for Art. 6(1): a run of `l` days contains at most `l` days of stay. -/
theorem cnt_le (p : Nat → Bool) (a : Nat) : ∀ l, cnt p a l ≤ l
  | 0 => Nat.le_refl 0
  | l + 1 => by
    have := cnt_le p a l
    show cnt p a l + (if p (a + l) then 1 else 0) ≤ l + 1
    split <;> omega

/-- Helper for Art. 6(1): a longer run contains at least as many days of stay. -/
theorem cnt_mono_len (p : Nat → Bool) (a : Nat) {l m : Nat} (h : l ≤ m) :
    cnt p a l ≤ cnt p a m := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [cnt_add]; omega

/-- Helper for Art. 6(1): a run inside another run contains at most as many days of stay. -/
theorem cnt_sub (p : Nat → Bool) {a s l L : Nat} (ha : a ≤ s) (hs : s + l ≤ a + L) :
    cnt p s l ≤ cnt p a L := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le ha
  have hL : L = d + (L - d) := by omega
  rw [hL, cnt_add]
  have := cnt_mono_len p (a + d) (show l ≤ L - d by omega)
  omega

/-- Helper for Art. 6(1): fewer days of presence give fewer days of stay in every run. -/
theorem cnt_le_of_imp {p q : Nat → Bool} (h : ∀ n, p n = true → q n = true) (a : Nat) :
    ∀ l, cnt p a l ≤ cnt q a l
  | 0 => Nat.le_refl 0
  | l + 1 => by
    have ih := cnt_le_of_imp h a l
    show cnt p a l + (if p (a + l) then 1 else 0) ≤ cnt q a l + (if q (a + l) then 1 else 0)
    by_cases hp : p (a + l) = true
    · have hq := h _ hp
      simp only [hp, hq, ↓reduceIte]; omega
    · have hp' : p (a + l) = false := by simpa using hp
      simp only [hp', Bool.false_eq_true, ↓reduceIte]; split <;> omega

/-- Helper for Art. 6(1): the days of stay on which one of two predicates holds. -/
theorem cnt_or (p q : Nat → Bool) (a : Nat) :
    ∀ l, cnt (fun n => p n || q n) a l ≤ cnt p a l + cnt q a l
  | 0 => Nat.le_refl 0
  | l + 1 => by
    have ih := cnt_or p q a l
    show cnt (fun n => p n || q n) a l + (if (p (a + l) || q (a + l)) = true then 1 else 0) ≤
      (cnt p a l + if p (a + l) = true then 1 else 0) +
        (cnt q a l + if q (a + l) = true then 1 else 0)
    cases p (a + l) <;> cases q (a + l) <;> simp <;> omega

/-- Helper for Art. 6(2): a single stay from day `e` to day `x` (both counted) contributes at
    most the days of the run that fall in `[e, x]`. -/
theorem cnt_interval (e x a : Nat) :
    ∀ l, cnt (fun n => decide (e ≤ n) && decide (n ≤ x)) a l ≤ min (a + l) (x + 1) - e
  | 0 => Nat.zero_le _
  | l + 1 => by
    have ih := cnt_interval e x a l
    show cnt (fun n => decide (e ≤ n) && decide (n ≤ x)) a l +
      (if (decide (e ≤ a + l) && decide (a + l ≤ x)) = true then 1 else 0) ≤ _
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      omega
    · omega

/-! ## Art. 6(1): the sliding 180-day window -/

/-- Art. 6(1), first subparagraph: first day of "the 180-day period preceding" day `n`, read as
    day `n` and the 179 days before it (see the assumptions). -/
def windowStart (n : Nat) : Nat := n + 1 - 180

/-- Art. 6(1) and 6(2): the days of stay in the 180-day period ending on day `n`. -/
def windowDays (p : Nat → Bool) (n : Nat) : Nat :=
  cnt p (windowStart n) (n + 1 - windowStart n)

/-- Art. 6(1): a 180-day period never contains more than 180 days of stay. -/
theorem windowDays_le_180 (p : Nat → Bool) (n : Nat) : windowDays p n ≤ 180 := by
  unfold windowDays
  have h1 := cnt_le p (windowStart n) (n + 1 - windowStart n)
  have h2 : n + 1 - windowStart n ≤ 180 := by unfold windowStart; omega
  omega

/-- Art. 6(1): the 90/180-day rule, checked as the text says, on each day of stay. -/
def RespectsRule (p : Nat → Bool) : Prop := ∀ n, p n = true → windowDays p n ≤ 90

/-- Art. 6(1): the 90/180-day rule read as "no 180-day period whatever contains more than 90
    days of stay". -/
def AllWindowsOk (p : Nat → Bool) : Prop := ∀ s, cnt p s 180 ≤ 90

/-- Art. 6(1): the two readings coincide. Checking the 180-day period preceding each day of stay
    is the same as checking every 180-day window. -/
theorem respects_iff_allWindows (p : Nat → Bool) : RespectsRule p ↔ AllWindowsOk p := by
  constructor
  · intro H s
    suffices key : ∀ l, l ≤ 180 → cnt p s l ≤ 90 from key 180 (Nat.le_refl _)
    intro l
    induction l with
    | zero => intro _; exact Nat.zero_le _
    | succ l ih =>
      intro hl
      by_cases hp : p (s + l) = true
      · have hw := H (s + l) hp
        have hsub : cnt p s (l + 1) ≤ windowDays p (s + l) := by
          unfold windowDays
          exact cnt_sub p (by unfold windowStart; omega) (by unfold windowStart; omega)
        omega
      · have ih' := ih (by omega)
        have hp' : p (s + l) = false := by simpa using hp
        show cnt p s l + (if p (s + l) then 1 else 0) ≤ 90
        simp only [hp', Bool.false_eq_true, ↓reduceIte]; omega
  · intro H n _
    have h1 : windowDays p n ≤ cnt p (windowStart n) 180 := by
      unfold windowDays
      exact cnt_mono_len p _ (by unfold windowStart; omega)
    have := H (windowStart n)
    omega

/-- Art. 6(1): the rule is antitone in presence. Removing days of stay (for example a stay under
    a residence permit, Art. 6(2)) never creates a breach. -/
theorem respects_of_imp {p q : Nat → Bool} (h : ∀ n, p n = true → q n = true)
    (hq : RespectsRule q) : RespectsRule p :=
  (respects_iff_allWindows p).2 fun s =>
    Nat.le_trans (cnt_le_of_imp h s 180) ((respects_iff_allWindows q).1 hq s)

/-! ## Art. 6(2): stays -/

/-- Art. 6(2): a stay on the territory of the Member States operating the EES (one single
    period, Art. 6(1a)), from the date of entry (first day of stay) to the date of exit (last
    day of stay). `underPermit` marks a stay under a residence permit or a long-stay visa, which
    is not taken into account. -/
structure Stay where
  /-- Art. 6(2): the date of entry, the first day of stay. -/
  entryDate : Date
  /-- Art. 6(2): the date of exit, the last day of stay. -/
  exitDate : Date
  /-- Art. 6(2), second sentence: stay authorised under a residence permit or long-stay visa. -/
  underPermit : Bool := false
  deriving Repr, DecidableEq

/-- Art. 6(2): whether day number `n` is a counted day of the stay. -/
def Stay.covers (s : Stay) (n : Nat) : Bool :=
  !s.underPermit && decide (s.entryDate.toDays ≤ n) && decide (n ≤ s.exitDate.toDays)

/-- Art. 6(2): the length of a stay in days, entry and exit days included. -/
def Stay.length (s : Stay) : Nat := s.exitDate.toDays + 1 - s.entryDate.toDays

/-- Art. 6(1) and 6(2): whether the person is on the territory on day number `n`. -/
def presence (h : List Stay) (n : Nat) : Bool := h.any (fun s => s.covers n)

/-- Art. 6(1): days of stay in the 180-day period ending on date `d`. -/
def daysInWindow (h : List Stay) (d : Date) : Nat := windowDays (presence h) d.toDays

/-- Art. 6(1) and Art. 8(3)(a)(iiia): days still available on date `d` (0 if the maximum is
    reached or exceeded). -/
def remainingDays (h : List Stay) (d : Date) : Nat := 90 - daysInWindow h d

/-- Art. 6(1): the rule on one day: either no stay that day, or at most 90 days in its window. -/
def dayOk (h : List Stay) (n : Nat) : Bool :=
  !presence h n || decide (windowDays (presence h) n ≤ 90)

/-- Art. 6(1): the computable check, day by day over every stay. -/
def compliant (h : List Stay) : Bool :=
  h.all (fun s => (List.range s.length).all (fun i => dayOk h (s.entryDate.toDays + i)))

/-- Art. 6(1): the computable check is exactly the rule. -/
theorem compliant_iff (h : List Stay) : compliant h = true ↔ RespectsRule (presence h) := by
  constructor
  · intro hc n hn
    have hn' := hn
    simp only [presence, List.any_eq_true] at hn'
    obtain ⟨s, hs, hcov⟩ := hn'
    simp only [Stay.covers, Bool.and_eq_true, decide_eq_true_eq] at hcov
    obtain ⟨⟨_, h1⟩, h2⟩ := hcov
    simp only [compliant, List.all_eq_true, List.mem_range] at hc
    have hd := hc s hs (n - s.entryDate.toDays) (by unfold Stay.length; omega)
    rw [show s.entryDate.toDays + (n - s.entryDate.toDays) = n by omega] at hd
    simp only [dayOk, hn, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hd
    exact hd
  · intro H
    simp only [compliant, List.all_eq_true, List.mem_range]
    intro s _ i _
    unfold dayOk
    cases hp : presence h (s.entryDate.toDays + i)
    · rfl
    · simp only [Bool.not_true, Bool.false_or, decide_eq_true_eq]
      exact H _ hp

/-- Helper for Art. 6(1): no run contains more days of stay than the stays add up to. -/
theorem cnt_presence_le (a : Nat) :
    ∀ (h : List Stay) (l : Nat), cnt (presence h) a l ≤ (h.map Stay.length).sum
  | [], l => by
    have : cnt (presence []) a l ≤ cnt (fun _ => false) a l :=
      cnt_le_of_imp (fun n hn => by simp [presence] at hn) a l
    have h0 : ∀ m, cnt (fun _ => false) a m = 0 := by
      intro m
      induction m with
      | zero => rfl
      | succ m ih => show cnt (fun _ => false) a m + (if false = true then 1 else 0) = 0; simp [ih]
    rw [h0] at this
    simp only [List.map_nil, List.sum_nil]
    exact this
  | s :: t, l => by
    have h1 : ∀ n, presence (s :: t) n = true →
        ((decide (s.entryDate.toDays ≤ n) && decide (n ≤ s.exitDate.toDays)) ||
          presence t n) = true := by
      intro n hn
      simp only [presence, List.any_cons, Bool.or_eq_true] at hn ⊢
      rcases hn with hc | hc
      · left
        simp only [Stay.covers, Bool.and_eq_true] at hc
        simp only [Bool.and_eq_true]
        exact ⟨hc.1.2, hc.2⟩
      · right; exact hc
    have h2 := cnt_le_of_imp h1 a l
    have h3 := cnt_or (fun n => decide (s.entryDate.toDays ≤ n) && decide (n ≤ s.exitDate.toDays))
      (presence t) a l
    have h4 := cnt_interval s.entryDate.toDays s.exitDate.toDays a l
    have h5 := cnt_presence_le a t l
    have h6 : cnt (presence (s :: t)) a l ≤
        (s.exitDate.toDays + 1 - s.entryDate.toDays) + (t.map Stay.length).sum :=
      Nat.le_trans h2 (Nat.le_trans h3 (Nat.add_le_add (Nat.le_trans h4 (by omega)) h5))
    simp only [List.map_cons, List.sum_cons]
    exact h6

/-- Art. 6(1): sufficient condition. Stays adding up to at most 90 days can never breach the
    rule, whatever their pattern. -/
theorem respects_of_total_le (h : List Stay) (ht : (h.map Stay.length).sum ≤ 90) :
    RespectsRule (presence h) :=
  (respects_iff_allWindows _).2 fun s => Nat.le_trans (cnt_presence_le s h 180) ht

/-- Art. 6(1): non-vacuity witness, a single stay of exactly 90 days (1 January to 31 March
    2026). -/
def ninetyDays : List Stay := [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 31⟩ }]

/-- Art. 6(1): the 90-day stay is lawful on every day. -/
theorem ninetyDays_respects : RespectsRule (presence ninetyDays) :=
  respects_of_total_le _ (by decide)

set_option maxRecDepth 100000 in
/-- Art. 6(1): one more day breaks the rule. A stay from 1 January to 1 April 2026 has 91 days
    in the window ending on 1 April. -/
theorem ninetyOneDays_breach :
    ¬ RespectsRule (presence [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 4, 1⟩ }]) := by
  intro H
  have h1 := H (Date.toDays ⟨2026, 4, 1⟩) (by decide)
  have h2 : windowDays (presence [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 4, 1⟩ }])
      (Date.toDays ⟨2026, 4, 1⟩) = 91 := by decide
  omega

/-- Art. 6(1): counterexample. Two short stays, of 90 and 10 days, none longer than 90 days:
    1 January to 31 March 2026, then 10 to 19 April 2026. -/
def shortStays : List Stay :=
  [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 31⟩ },
   { entryDate := ⟨2026, 4, 10⟩, exitDate := ⟨2026, 4, 19⟩ }]

/-- Art. 6(1): no single stay of `shortStays` exceeds 90 days. -/
theorem shortStays_each_short : ∀ s ∈ shortStays, s.length ≤ 90 := by decide

set_option maxRecDepth 100000 in
/-- Art. 6(1): yet the rule is breached on 10 April 2026 (91 days in its 180-day period): a
    limit on each stay is not enough, the window must be checked. -/
theorem shortStays_breach : ¬ RespectsRule (presence shortStays) := by
  intro H
  have h1 := H (Date.toDays ⟨2026, 4, 10⟩) (by decide)
  have h2 : windowDays (presence shortStays) (Date.toDays ⟨2026, 4, 10⟩) = 91 := by decide
  omega

/-! ## Art. 6(1): entry conditions -/

/-- Art. 6(1) and Annex V, Part B: a third-country national presenting at the external border
    for a short stay. Qualitative conditions are Boolean inputs. -/
structure Applicant where
  /-- Art. 6(2): intended date of entry. -/
  entry : Date
  /-- Art. 6(1)(a)(i): intended date of departure. -/
  departure : Date
  /-- Art. 6(1)(a): expiry date of the travel document, `none` if there is no valid one. -/
  documentExpiry : Option Date
  /-- Art. 6(1)(a)(ii): date of issue of the travel document. -/
  documentIssued : Date
  /-- Annex V, Part B (B): false, counterfeit or forged travel document. -/
  falseDocument : Bool := false
  /-- Art. 6(1)(a)(i): justified case of emergency waiving the three-month validity. -/
  emergencyWaiver : Bool := false
  /-- Art. 6(1)(b): a visa is required under Regulation 539/2001 (now 2018/1806). -/
  visaRequired : Bool
  /-- Art. 6(1)(b): holds a valid visa. -/
  validVisa : Bool := false
  /-- Art. 6(1)(b) and 6(5)(a): holds a valid residence permit or long-stay visa. -/
  permitOrLongStayVisa : Bool := false
  /-- Annex V, Part B (D): false, counterfeit or forged visa or residence permit. -/
  falseVisa : Bool := false
  /-- Art. 6(1)(c): justifies the purpose and conditions of the intended stay. -/
  purposeJustified : Bool := true
  /-- Art. 6(1)(c) and 6(4): sufficient means of subsistence. -/
  sufficientMeans : Bool := true
  /-- Art. 6(1)(d): SIS alert for the purposes of refusing entry. -/
  sisAlert : Bool := false
  /-- Art. 6(1)(e) and Art. 6(5)(a): national alert for the purposes of refusing entry. -/
  nationalAlert : Bool := false
  /-- Art. 6(1)(e): threat to public policy, internal security, public health or international
      relations. -/
  threat : Bool := false
  /-- Art. 6(1)(f): provides biometric data where required. -/
  biometricsProvided : Bool := true
  /-- Art. 6(1) and 6(1a): earlier stays in the Member States operating the EES. -/
  history : List Stay := []
  /-- Art. 6(5)(b): a visa is issued at the border. -/
  visaIssuedAtBorder : Bool := false
  deriving Repr

/-- Art. 6(1)(a): valid travel document, valid three months after the intended departure (unless
    waived in an emergency) and issued within the previous 10 years. -/
def Applicant.documentOk (a : Applicant) : Bool :=
  match a.documentExpiry with
  | none => false
  | some exp =>
      !a.falseDocument &&
      (a.emergencyWaiver || decide (a.departure.addMonths 3 ≤ exp)) &&
      decide (a.entry ≤ a.documentIssued.addMonths 120)

/-- Art. 6(1)(b): a valid visa if required, unless a residence permit or long-stay visa is held. -/
def Applicant.visaOk (a : Applicant) : Bool :=
  !a.visaRequired || a.validVisa || a.permitOrLongStayVisa

/-- Art. 6(2): the intended stay, entry and departure days included. -/
def Applicant.intendedStay (a : Applicant) : Stay :=
  { entryDate := a.entry, exitDate := a.departure }

/-- Art. 6(1), first subparagraph: on each day of the intended stay, the 180-day period ending
    on that day (earlier stays included) contains at most 90 days of stay. -/
def Applicant.stayOk (a : Applicant) : Bool :=
  (List.range a.intendedStay.length).all
    (fun i => dayOk (a.history ++ [a.intendedStay]) (a.entry.toDays + i))

/-- Annex V, Part B: the grounds for refusal of entry, letters (A) to (I), plus missing biometric
    data under Art. 6(1)(f), which has no letter on the form. -/
inductive RefusalGround where
  /-- (A) no valid travel document (Art. 6(1)(a)). -/
  | noValidDocument
  /-- (B) false, counterfeit or forged travel document. -/
  | falseDocument
  /-- (C) no valid visa or residence permit (Art. 6(1)(b)). -/
  | noValidVisa
  /-- (D) false, counterfeit or forged visa or residence permit. -/
  | falseVisa
  /-- (E) no documentation justifying the purpose and conditions of stay (Art. 6(1)(c)). -/
  | noJustification
  /-- (F) already stayed 90 days in the preceding 180-day period (Art. 6(1)). -/
  | alreadyStayed90
  /-- (G) no sufficient means of subsistence (Art. 6(1)(c)). -/
  | noMeans
  /-- (H) alert for the purposes of refusing entry, in the SIS or a national register
      (Art. 6(1)(d) and (e)). -/
  | alert
  /-- (I) threat to public policy, internal security, public health or international relations
      (Art. 6(1)(e)). -/
  | threat
  /-- Art. 6(1)(f): biometric data not provided (no letter on the form). -/
  | noBiometrics
  deriving DecidableEq, Repr

/-- Annex V, Part B: the letter of a ground on the standard form. -/
def RefusalGround.letter : RefusalGround → Option Char
  | .noValidDocument => some 'A'
  | .falseDocument => some 'B'
  | .noValidVisa => some 'C'
  | .falseVisa => some 'D'
  | .noJustification => some 'E'
  | .alreadyStayed90 => some 'F'
  | .noMeans => some 'G'
  | .alert => some 'H'
  | .threat => some 'I'
  | .noBiometrics => none

/-- Art. 6(1) and Art. 14(2): the precise reasons for refusal, in the order of the form. -/
def refusalGrounds (a : Applicant) : List RefusalGround :=
  (if a.documentExpiry.isNone || !a.documentOk then [.noValidDocument] else []) ++
  (if a.falseDocument then [.falseDocument] else []) ++
  (if a.visaOk then [] else [.noValidVisa]) ++
  (if a.falseVisa then [.falseVisa] else []) ++
  (if a.purposeJustified then [] else [.noJustification]) ++
  (if a.stayOk then [] else [.alreadyStayed90]) ++
  (if a.sufficientMeans then [] else [.noMeans]) ++
  (if a.sisAlert || a.nationalAlert then [.alert] else []) ++
  (if a.threat then [.threat] else []) ++
  (if a.biometricsProvided then [] else [.noBiometrics])

/-- Art. 6(1): all the entry conditions are fulfilled. -/
def meetsConditions (a : Applicant) : Bool := (refusalGrounds a).isEmpty

/-- Art. 6(5): derogations from the entry conditions. -/
inductive Derogation where
  /-- Art. 6(5)(a): transit to the Member State that issued the residence permit or long-stay
      visa. -/
  | transit
  /-- Art. 6(5)(b): a visa issued at the border, all other conditions being met. -/
  | visaAtBorder
  /-- Art. 6(5)(c): humanitarian grounds, national interest or international obligations. -/
  | humanitarian
  deriving DecidableEq, Repr

/-- Art. 6(5): whether the derogation invoked by the Member State is available. -/
def derogationApplies (a : Applicant) : Derogation → Bool
  | .transit => a.permitOrLongStayVisa && !a.nationalAlert
  | .visaAtBorder => a.visaIssuedAtBorder && (refusalGrounds a).all (· == .noValidVisa)
  | .humanitarian => true

/-- Art. 14(1): the outcome at the border. -/
inductive Decision where
  /-- Art. 6(1): entry for a short stay. -/
  | admitted
  /-- Art. 6(5): entry by derogation. -/
  | admittedByDerogation (d : Derogation)
  /-- Art. 14(1) and (2): refusal with the precise reasons. -/
  | refused (grounds : List RefusalGround)
  deriving DecidableEq, Repr

/-- Art. 14(1): refusal of a third-country national who does not fulfil all the Art. 6(1)
    conditions and is not covered by Art. 6(5); `d` is the derogation the Member State invokes,
    if any. -/
def entryDecision (a : Applicant) (d : Option Derogation) : Decision :=
  if (refusalGrounds a).isEmpty then .admitted
  else match d with
    | some g => if derogationApplies a g then .admittedByDerogation g else .refused (refusalGrounds a)
    | none => .refused (refusalGrounds a)

/-- Art. 14(1): admission without derogation exactly when no ground of refusal exists. -/
theorem admitted_iff (a : Applicant) (d : Option Derogation) :
    entryDecision a d = .admitted ↔ refusalGrounds a = [] := by
  unfold entryDecision
  cases hg : refusalGrounds a with
  | nil => simp
  | cons x t =>
    cases d with
    | none => simp
    | some g => by_cases hd : derogationApplies a g = true <;> simp [hd]

/-- Art. 14(2): a refusal always states reasons, and they are the grounds that exist. -/
theorem refused_reasons (a : Applicant) (d : Option Derogation) (g : List RefusalGround)
    (h : entryDecision a d = .refused g) : g = refusalGrounds a ∧ g ≠ [] := by
  unfold entryDecision at h
  cases hg : refusalGrounds a with
  | nil => rw [hg] at h; simp at h
  | cons x t =>
    rw [hg] at h
    cases d with
    | none => simp at h; exact ⟨h.symm, by simp [← h]⟩
    | some e =>
      by_cases hd : derogationApplies a e = true
      · simp [hd] at h
      · simp [hd] at h; exact ⟨h.symm, by simp [← h]⟩

/-- Art. 6(1) and Annex V, Part B (F): a breach of the 90/180-day rule is always a stated
    ground of refusal. -/
theorem stay_ground (a : Applicant) (h : a.stayOk = false) :
    RefusalGround.alreadyStayed90 ∈ refusalGrounds a := by
  simp [refusalGrounds, h]

/-- Art. 6(5)(b): a visa at the border cannot cure any other missing condition. -/
theorem visaAtBorder_only_visa (a : Applicant) (h : derogationApplies a .visaAtBorder = true)
    (g : RefusalGround) (hg : g ∈ refusalGrounds a) : g = .noValidVisa := by
  simp only [derogationApplies, Bool.and_eq_true, List.all_eq_true, beq_iff_eq] at h
  exact h.2 g hg

/-! ## EES start, progressive start and transitional period -/

/-- Commission Implementing Decision (EU) 2025/1544, Art. 1: the EES starts operations on
    12 October 2025 (the date of the consolidated version used, from which Arts. 6a, 11 and 42a
    as amended by Regulation 2017/2225 apply). -/
def eesStart : Date := ⟨2025, 10, 12⟩

/-- Regulation 2025/1534, Art. 2(1): last day of the 180-day progressive start (see the
    assumptions). -/
def progressiveLastDay : Date := eesStart.addDays 179

/-- Art. 12a(1) with Regulation 2025/1534, Art. 5(13): the 180-day transitional period starts
    on the first day after the end of the progressive start. -/
def transitionalFirstDay : Date := eesStart.addDays 180

/-- Art. 12a(1): last day of the 180-day transitional period. -/
def transitionalLastDay : Date := transitionalFirstDay.addDays 179

/-- Art. 12a(1): the dates. -/
theorem ees_dates : progressiveLastDay = ⟨2026, 4, 9⟩ ∧ transitionalFirstDay = ⟨2026, 4, 10⟩ ∧
    transitionalLastDay = ⟨2026, 10, 6⟩ := by decide

/-- Arts. 6a, 11, 12a and 42a: the phases of the switch from stamps to the EES. -/
inductive Phase where
  /-- Before 12 October 2025: stamping under the former Art. 11. -/
  | beforeEES
  /-- Regulation 2025/1534: progressive start, EES and systematic stamping. -/
  | progressive
  /-- Art. 12a: EES, stamps still checked for stays in the previous 180 days. -/
  | transitional
  /-- Full operation of the EES. -/
  | full
  deriving DecidableEq, Repr

/-- Arts. 12a and 42a(7): the phase on date `d`. -/
def phase (d : Date) : Phase :=
  if d < eesStart then .beforeEES
  else if d ≤ progressiveLastDay then .progressive
  else if d ≤ transitionalLastDay then .transitional
  else .full

/-- Art. 12a: on 11 December 2026 the EES is in full operation. -/
theorem phase_today : phase ⟨2026, 12, 11⟩ = .full := by decide

/-- Art. 12a(1): whether border guards still check stamps, in addition to the EES data, when
    verifying stays in the previous 180 days. -/
def stampsChecked (ph : Phase) : Bool := ph == .progressive || ph == .transitional

/-! ## Art. 6a: persons registered in the EES; Arts. 11 and 42a: stamping -/

/-- Art. 6a: categories of persons crossing the external border. -/
inductive Category where
  /-- Art. 6a(1)(a): third-country national admitted for a short stay. -/
  | shortStay
  /-- Art. 6a(1)(b): family member of a Union citizen without a residence card. -/
  | unionFamilyNoCard
  /-- Art. 6a(1)(c): family member of a third-country national with equivalent free movement
      rights, without a residence card or permit. -/
  | equivalentFamilyNoCard
  /-- Art. 6a(3)(a): family member of a Union citizen with a residence card. -/
  | unionFamilyWithCard
  /-- Art. 6a(3)(b): family member with a card under the equivalent agreements. -/
  | equivalentFamilyWithCard
  /-- Art. 6a(3)(c): holder of a residence permit. -/
  | residencePermit
  /-- Art. 6a(3)(d): holder of a long-stay visa. -/
  | longStayVisa
  /-- Art. 6a(3)(e): mobility under Directives 2014/66 and 2016/801. -/
  | mobility
  /-- Art. 6a(3)(f): nationals of Andorra, Monaco, San Marino and Vatican passport holders. -/
  | microstate
  /-- Art. 6a(3)(g)(i), (ii), (iii) and (vii): heads of State and delegations, pilots and crew,
      seamen, cruise ships. -/
  | officialOrCrew
  /-- Art. 6a(3)(g)(iv), (v), (vi), (viii), (h) and (i): cross-border workers, rescue services,
      offshore workers, pleasure boats, Art. 5(2) derogations, local border traffic. -/
  | otherExempt
  /-- Art. 6a(3)(j): crew of international passenger and goods trains. -/
  | trainCrew
  /-- Art. 6a(3)(k): holders of a Facilitated (Rail) Transit Document. -/
  | facilitatedTransit
  deriving DecidableEq, Repr

/-- Art. 6a(1) and (3): whether entries and exits are recorded in the EES. -/
def eesRegistered : Category → Bool
  | .shortStay | .unionFamilyNoCard | .equivalentFamilyNoCard => true
  | _ => false

/-- Art. 42a(2): categories never stamped in a Member State not operating the EES. -/
def noStamp42a : Category → Bool
  | .unionFamilyWithCard | .equivalentFamilyWithCard | .microstate | .officialOrCrew
  | .trainCrew => true
  | _ => false

/-- Arts. 11 and 42a: the stamping duty. -/
inductive Stamping where
  /-- The travel document shall be stamped on entry and exit. -/
  | mandatory
  /-- Art. 11(1): stamping where national law expressly so provides. -/
  | optional
  /-- No stamp. -/
  | noStamp
  deriving DecidableEq, Repr

/-- Arts. 11 and 42a, and Regulation 2025/1534, Art. 5(2): stamping on date phase `ph` in a
    Member State that operates the EES (`operates`) or not (Art. 42a, Member States referred to
    in Art. 66(3) of Regulation 2017/2226). `none` before 12 October 2025 (former Art. 11, not
    in the version used). -/
def stamping (ph : Phase) (operates : Bool) (c : Category) : Option Stamping :=
  if ph == .beforeEES then none
  else if !operates then
    some (if noStamp42a c then .noStamp else .mandatory)
  else if c == .facilitatedTransit then some .mandatory
  else if ph == .progressive && eesRegistered c then some .mandatory
  else if c == .residencePermit || c == .longStayVisa then some .optional
  else some .noStamp

/-- Art. 11 and Art. 6a(1): in full operation, persons registered in the EES are not stamped. -/
theorem no_stamp_when_registered (c : Category) (h : eesRegistered c = true) :
    stamping .full true c = some .noStamp := by
  cases c <;> simp_all [stamping, eesRegistered]

/-- Art. 14(2) and Annex V, Part A, point 1(b) and (d), Art. 42a(6): how a refusal of entry is
    recorded. -/
inductive RefusalRecord where
  /-- Annex V, Part A, point 1(d) and Art. 42a(6): cancelled entry stamp. -/
  | cancelledStamp
  /-- Art. 14(2), third subparagraph: registration in the EES. -/
  | ees
  /-- Regulation 2025/1534, Art. 5(2): both during the progressive start. -/
  | both
  deriving DecidableEq, Repr

/-- Art. 14(2): the record of a refusal of a short stay. -/
def refusalRecord (ph : Phase) (operates : Bool) : RefusalRecord :=
  if ph == .beforeEES || !operates then .cancelledStamp
  else if ph == .progressive then .both
  else .ees

/-- Art. 14(2) and (3): legal effects of a refusal decision. -/
structure RefusalEffects where
  /-- Art. 14(2): substantiated decision on the Annex V, Part B standard form. -/
  standardForm : Bool := true
  /-- Art. 14(2): the decision takes effect immediately. -/
  immediate : Bool := true
  /-- Art. 14(3): right of appeal under national law. -/
  appeal : Bool := true
  /-- Art. 14(3): lodging an appeal has no suspensive effect. -/
  suspensive : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(2) and (3): the effects that every refusal has. -/
def refusalEffects : RefusalEffects := {}

/-! ## Arts. 8, 9 and 12: checks -/

/-- Art. 8(2) and (3): the checks applied. -/
inductive CheckLevel where
  /-- Art. 8(2): identity, nationality, document and threat checks on persons enjoying free
      movement. -/
  | freeMovementChecks
  /-- Art. 8(3): thorough checks on third-country nationals. -/
  | thorough
  deriving DecidableEq, Repr

/-- Art. 8(2) and (3): the level of checks on entry and exit. -/
def checkLevel (freeMovement : Bool) : CheckLevel :=
  if freeMovement then .freeMovementChecks else .thorough

/-- Art. 8(3)(a)(iiia) and (g)(iv): whether the maximum authorised stay is verified in the EES on
    entry and exit; Art. 42a(3) applies the same checks to stamps where the EES is not
    operated. -/
def verifiesAuthorisedStay (freeMovement : Bool) (c : Category) : Bool :=
  !freeMovement && eesRegistered c

/-- Art. 9(1): the circumstances in which border checks may be relaxed. -/
structure Relaxation where
  /-- Art. 9(1): unforeseeable events. -/
  unforeseeable : Bool
  /-- Art. 9(1): waiting time excessive because of the intensity of traffic. -/
  excessiveWaiting : Bool
  /-- Art. 9(1): all resources (staff, facilities, organisation) exhausted. -/
  resourcesExhausted : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): relaxation is allowed only in exceptional and unforeseen circumstances. -/
def relaxationAllowed (r : Relaxation) : Bool :=
  r.unforeseeable && r.excessiveWaiting && r.resourcesExhausted

/-- Art. 9(2): which direction keeps priority when checks are relaxed. -/
inductive Direction where
  /-- Entry checks. -/
  | entry
  /-- Exit checks. -/
  | exit
  deriving DecidableEq, Repr

/-- Art. 9(2): entry checks in principle take priority over exit checks. -/
def relaxedPriority : Direction := .entry

/-- Art. 9(3): even when checks are relaxed, EES data are entered for the registered persons. -/
def eesEntryWhenRelaxed (c : Category) : Bool := eesRegistered c

/-- Art. 9(1): relaxation is never allowed while resources remain. -/
theorem no_relaxation_with_resources (r : Relaxation) (h : r.resourcesExhausted = false) :
    relaxationAllowed r = false := by
  simp [relaxationAllowed, h]

/-- Art. 12(1) to (3): the presumption that a person present on the territory does not fulfil
    the conditions of duration of stay. -/
def presumedOverstay (noEesFile overstayRecorded freeMovementOrPermit rebutted : Bool) : Bool :=
  (noEesFile || overstayRecorded) && !freeMovementOrPermit && !rebutted

/-- Art. 12(2): no presumption against a person with evidence of free movement or a permit. -/
theorem no_presumption_free_movement (a b r : Bool) : presumedOverstay a b true r = false := by
  simp [presumedOverstay]

/-! ## Arts. 25 to 29: temporary reintroduction of border control at internal borders -/

/-- Arts. 25a, 28 and 29: the procedures for reintroducing border control at internal borders. -/
inductive Track where
  /-- Art. 25a(1) to (3): unforeseeable threat requiring immediate action. -/
  | immediate
  /-- Art. 25a(4) to (6): foreseeable threat. -/
  | foreseeable
  /-- Art. 28: large-scale public health emergency, Council implementing decision. -/
  | healthEmergency
  /-- Art. 29: exceptional circumstances putting the area at risk, Council recommendation. -/
  | exceptionalCircumstances
  deriving DecidableEq, Repr

/-- Arts. 25a, 28 and 29: one reintroduction for the same threat (Art. 25(3)): the initial
    period and each prolongation, in months, and under Art. 25a(6) the additional periods. -/
structure Control where
  /-- The procedure followed. -/
  track : Track
  /-- The initial period and the prolongations, in months. -/
  periods : List Nat
  /-- Art. 25a(6): additional periods beyond the two-year maximum, in months. -/
  additional : List Nat := []
  /-- Art. 25a(6), first subparagraph: major exceptional situation notified. -/
  majorExceptional : Bool := false
  /-- Art. 25a(6), third subparagraph: continued need confirmed by the procedure, allowing the
      further and final additional period. -/
  finalConfirmed : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 25a, 28 and 29: total duration in months. -/
def Control.total (c : Control) : Nat := c.periods.sum + c.additional.sum

/-- Helper for Arts. 25a, 28 and 29: every period lasts at most `k` months. -/
def allAtMost (k : Nat) (l : List Nat) : Bool := l.all (fun x => decide (x ≤ k))

/-- Art. 25a(6): the number of additional periods allowed. -/
def Control.allowedAdditional (c : Control) : Nat :=
  if c.majorExceptional then (if c.finalConfirmed then 2 else 1) else 0

/-- Arts. 25a(3), 25a(5), 25a(6), 28(2) and 29(1): whether the periods respect the limits. -/
def Control.valid (c : Control) : Bool :=
  !c.periods.isEmpty &&
  match c.track with
  | .immediate =>
      decide (c.periods.headD 0 ≤ 1) && decide (c.periods.sum ≤ 3) && c.additional.isEmpty
  | .foreseeable =>
      allAtMost 6 c.periods && decide (c.periods.sum ≤ 24) && allAtMost 6 c.additional &&
      (c.additional.isEmpty || decide (c.periods.sum = 24)) &&
      decide (c.additional.length ≤ c.allowedAdditional)
  | .healthEmergency => allAtMost 6 c.periods && c.additional.isEmpty
  | .exceptionalCircumstances =>
      allAtMost 6 c.periods && decide (c.periods.length ≤ 4) && c.additional.isEmpty

/-- Helper for Arts. 25a and 29: periods of at most six months add up to at most six times
    their number. -/
theorem sum_le_six : ∀ l : List Nat, allAtMost 6 l = true → l.sum ≤ 6 * l.length
  | [], _ => by simp
  | x :: t, h => by
    simp only [allAtMost, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have := sum_le_six t h.2
    simp only [List.sum_cons, List.length_cons]
    omega

/-- Helper for Art. 25a(6): at most two additional periods. -/
theorem allowedAdditional_le_two (c : Control) : c.allowedAdditional ≤ 2 := by
  unfold Control.allowedAdditional
  cases c.majorExceptional <;> cases c.finalConfirmed <;> decide

/-- Art. 25a(5): without a major exceptional situation, no additional period. -/
theorem allowedAdditional_not_major (c : Control) (h : c.majorExceptional = false) :
    c.allowedAdditional = 0 := by
  unfold Control.allowedAdditional; rw [h]; rfl

/-- Art. 25a(3): immediate action lasts three months at most. -/
theorem immediate_total_le (c : Control) (ht : c.track = .immediate) (hv : c.valid = true) :
    c.total ≤ 3 := by
  simp only [Control.valid, ht, Bool.and_eq_true, decide_eq_true_eq, List.isEmpty_iff] at hv
  unfold Control.total
  rw [hv.2.2]
  simp only [List.sum_nil]
  omega

/-- Art. 25a(5): without a major exceptional situation, two years at most. -/
theorem foreseeable_total_le_24 (c : Control) (ht : c.track = .foreseeable)
    (hv : c.valid = true) (hm : c.majorExceptional = false) : c.total ≤ 24 := by
  simp only [Control.valid, ht, Bool.and_eq_true, decide_eq_true_eq] at hv
  have hl := hv.2.2
  rw [allowedAdditional_not_major c hm] at hl
  have h0 : c.additional = [] := List.eq_nil_of_length_eq_zero (by omega)
  unfold Control.total
  rw [h0]
  simp only [List.sum_nil]
  omega

/-- Arts. 25a(5) and 25a(6): with the two additional periods of a major exceptional situation,
    three years at most. -/
theorem foreseeable_total_le_36 (c : Control) (ht : c.track = .foreseeable)
    (hv : c.valid = true) : c.total ≤ 36 := by
  simp only [Control.valid, ht, Bool.and_eq_true, decide_eq_true_eq] at hv
  have h1 := sum_le_six c.additional hv.2.1.1.2
  have h2 := allowedAdditional_le_two c
  unfold Control.total
  omega

/-- Art. 29(1): six months, prolonged no more than three times: two years at most. -/
theorem exceptional_total_le_24 (c : Control) (ht : c.track = .exceptionalCircumstances)
    (hv : c.valid = true) : c.total ≤ 24 := by
  simp only [Control.valid, ht, Bool.and_eq_true, decide_eq_true_eq, List.isEmpty_iff] at hv
  have h1 := sum_le_six c.periods hv.2.1.1
  unfold Control.total
  rw [hv.2.2]
  simp only [List.sum_nil]
  omega

/-- Helper for Art. 28(2): periods of six months. -/
theorem sum_replicate_six : ∀ n, (List.replicate n 6).sum = 6 * n
  | 0 => rfl
  | n + 1 => by rw [List.replicate_succ, List.sum_cons, sum_replicate_six n]; omega

/-- Art. 28(2): a health-emergency control renewed `n + 1` times for six months. -/
def healthPlan (n : Nat) : Control :=
  { track := .healthEmergency, periods := List.replicate (n + 1) 6 }

/-- Art. 28(2): no overall maximum. For every `n` there is a valid control lasting longer. -/
theorem health_no_cap (n : Nat) : (healthPlan n).valid = true ∧ n ≤ (healthPlan n).total := by
  constructor
  · simp [healthPlan, Control.valid, allAtMost, List.replicate_succ]
  · simp only [healthPlan, Control.total, sum_replicate_six, List.sum_nil]
    omega

/-- Arts. 25a, 28 and 29: the overall cap in months (`none`: no cap). -/
def cap : Track → Option Nat
  | .immediate => some 3
  | .foreseeable => some 36
  | .healthEmergency => none
  | .exceptionalCircumstances => some 24

/-- Arts. 25a and 29: every valid control stays within the cap of its procedure. -/
theorem total_le_cap (c : Control) (hv : c.valid = true) (k : Nat) (hk : cap c.track = some k) :
    c.total ≤ k := by
  cases ht : c.track with
  | immediate => rw [ht] at hk; cases hk; exact immediate_total_le c ht hv
  | foreseeable => rw [ht] at hk; cases hk; exact foreseeable_total_le_36 c ht hv
  | healthEmergency => rw [ht] at hk; cases hk
  | exceptionalCircumstances => rw [ht] at hk; cases hk; exact exceptional_total_le_24 c ht hv

/-- Art. 25(3) and C-368/20: an episode of control, identified by the threat relied on. -/
structure Episode where
  /-- Art. 25(3): the threat (the grounds relied on). -/
  threat : Nat
  /-- Duration in months. -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 25(3): months of control already spent on threat `t`. -/
def monthsForThreat (eps : List Episode) (t : Nat) : Nat :=
  ((eps.filter (fun e => e.threat == t)).map Episode.months).sum

/-- Art. 25(3) and C-368/20: a control based on a new threat does not count towards the
    maximum for another threat. -/
theorem new_threat_separate (eps : List Episode) (e : Episode) (t : Nat) (h : e.threat ≠ t) :
    monthsForThreat (eps ++ [e]) t = monthsForThreat eps t := by
  simp [monthsForThreat, List.filter_append, h]

/-- Art. 25(3) and C-368/20: prolonging for the same threat adds to the months counted. -/
theorem same_threat_counts (eps : List Episode) (e : Episode) :
    monthsForThreat (eps ++ [e]) e.threat = monthsForThreat eps e.threat + e.months := by
  simp [monthsForThreat, List.filter_append]

/-- Art. 25a(4) and (6): notification at the latest 4 weeks (28 days) before the planned
    reintroduction or prolongation, or as soon as possible when the circumstances became known
    later (`learnedLate`). -/
def notifiedInTime (notified planned : Date) (learnedLate : Bool) : Bool :=
  decide (notified.toDays + 28 ≤ planned.toDays) || learnedLate

/-- Art. 25a(4): an earlier notification is still in time. -/
theorem notifiedInTime_earlier {n₁ n₂ : Date} (planned : Date) (b : Bool) (h : n₁ ≤ n₂)
    (h2 : notifiedInTime n₂ planned b = true) : notifiedInTime n₁ planned b = true := by
  have h' : n₁.toDays ≤ n₂.toDays := h
  simp only [notifiedInTime, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h2 with h2 | h2
  · left; omega
  · right; exact h2

/-- Art. 25a(6), second subparagraph: the Commission opinion is due within 3 months after the
    notification. -/
def opinionDue (notified : Date) : Date := notified.addMonths 3

/-- Arts. 26(2) and 27(2): a risk assessment is required once control has been in place for 6
    months under Art. 25a(5). -/
def riskAssessmentRequired (monthsInPlace : Nat) : Bool := decide (6 ≤ monthsInPlace)

/-- Art. 27a(3): the Commission must issue an opinion on a prolongation that leads to 12
    months in total. -/
def mandatoryOpinion (before after : Nat) : Bool := decide (before < 12) && decide (12 ≤ after)

/-- Arts. 25a, 28 and 29: the day on which a control of `months` months starting on `start`
    ends (see the assumptions). -/
def controlEnd (start : Date) (months : Nat) : Date := start.addMonths months

/-! ## Art. 45: entry into force -/

/-- Art. 45: publication in the Official Journal (OJ L 77, 23.3.2016). -/
def published : Date := ⟨2016, 3, 23⟩

/-- Art. 45: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 45: the Code entered into force on 12 April 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 4, 12⟩ := by decide

end EuLaw.Migration.SchengenBorders
