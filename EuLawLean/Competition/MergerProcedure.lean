import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 139/2004: deadlines in working days and referrals

Sources, retrieved from CELLAR on 10 December 2026:
* Regulation (EC) No 139/2004, OJ L 24, 29.1.2004, p. 1 (unamended), Arts. 4(5), 10 and 22,
  <http://publications.europa.eu/resource/celex/32004R0139>.
* Commission Implementing Regulation (EU) 2023/914, OJ L 119, 5.5.2023, p. 22, which replaced
  Regulation (EC) No 802/2004 from 1 September 2023: Art. 7 (time periods begin on the working
  day following the event), Art. 8(1) (a period in working days expires at the end of its last
  working day), Art. 24 ("working days" are all days other than Saturdays, Sundays and
  Commission holidays as published in the Official Journal before the beginning of each year).
  The EU-wide Regulation 1182/71 is therefore not the rule here; only its weekend and holiday
  predicates are reused.
* Commission holidays: Commission Decisions C/2025/4103 (2026) and C/2025/4102 (2027) on public
  holidays for staff serving in Brussels and Luxembourg (OJ C, 24.7.2025). DG Competition sits in
  Brussels, so the Brussels list is used (21 July, not 23 June).
* Joined Cases C-611/22 P and C-625/22 P, Illumina v Commission, judgment of 3 September 2024,
  ECLI:EU:C:2024:677: Art. 22 does not allow the Commission to accept a referral request from a
  Member State that has no competence to examine the concentration under its national law. The
  Commission withdrew its 2021 Art. 22 Guidance (OJ C 113, 31.3.2021, p. 1) on 29 November 2024.
  National call-in powers (nine Member States in 2026; Commission/ECN Joint Statement of
  23 June 2026 on call-in mechanisms) give a Member State that competence. The use of call-in
  based referrals is under review by the General Court (Nvidia/Run:ai, pending). Separately,
  Case C-449/21 Towercast (16 March 2023) allows below-threshold concentrations to be reviewed
  ex post under Art. 102 TFEU; not modelled.

## Art. 10 (time limits)

* Art. 10(1): Phase I decisions (Art. 6(1)) within 25 working days, from the working day after
  receipt of a complete notification; 35 working days if a Member State requests a referral
  under Art. 9(2) or the undertakings offer commitments under Art. 6(2).
* Art. 10(3): Phase II decisions (Art. 8(1) to (3)) within 90 working days of the initiation of
  proceedings; 105 working days if commitments are offered under Art. 8(2), unless offered less
  than 55 working days after initiation; extended at the parties' request (one request, not
  later than 15 working days after initiation) or by the Commission with the parties' agreement,
  the extensions totalling at most 20 working days. Maximum: 90 + 15 + 20 = 125 working days.
* Art. 10(4) (suspension, "stop the clock") and Art. 10(5) (re-examination after annulment) are
  not modelled; a suspension can be represented by a later starting day.

The brief's figures (25/35, 90, +15, +20) are confirmed.

## Referrals

* Art. 4(5): before notification, for a concentration without Community dimension that is
  capable of being reviewed under the national law of at least three Member States, the parties
  may ask for examination by the Commission; any competent Member State may disagree within
  15 working days, and one disagreement blocks the referral; otherwise the concentration is
  deemed to have a Community dimension.
* Art. 22(1): one or more Member States may request the Commission to examine a concentration
  without Community dimension that affects trade between Member States and threatens to
  significantly affect competition within their territory, within 15 working days of its
  notification or, if no notification is required, of its being made known to them.
  Art. 22(2): other Member States may join within 15 working days of being informed.
  Art. 22(3): the Commission decides at the latest 10 working days after that period, failing
  which it is deemed to have decided to examine the concentration.

## Simplified procedure

Commission Notice on a simplified treatment for certain concentrations, OJ C 160, 5.5.2023,
p. 1 (2023/C 160/01), point 5: (a) joint venture with no current or expected EEA turnover and no
EEA assets transferred; (b) joint venture with EEA turnover (current, contributed and expected)
below EUR 100 million and EEA asset transfers below EUR 100 million; (c) no horizontal overlap
and no vertical relationship; (d) horizontal overlaps with combined share below 20 %, or below
50 % with an HHI delta below 150, and vertical relationships with shares below 30 % upstream and
downstream, or below 30 % upstream with a purchasing share below 30 %, or below 50 % with HHI
deltas below 150 and the same smaller party upstream and downstream; (e) acquisition of sole
control over a jointly controlled undertaking. The flexibility clause (points 8 to 11) and the
safeguards (points 12 to 21) are not modelled.

Market shares are in basis points (1 % = 100). HHI is in the usual units (shares in percent,
squared), so the HHI delta of a merger of two parties with shares `a` and `b` percent is `2ab`.
-/

namespace EuLaw.Competition.MergerProcedure

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Working days (Implementing Regulation 2023/914, Arts. 7, 8 and 24) -/

/-- The `k`-th working day after day `n` (`n` itself for `k = 0`). A period of `k` working days
    triggered by an event on day `n` begins on the next working day (Art. 7) and expires at the
    end of this day (Art. 8(1)). -/
def addWorkingDays (hol : List Date) (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextWorkingDay hol (addWorkingDays hol n k + 1)

/-- The last day of a period of `k` working days triggered by an event on `event`. -/
def periodEnd (hol : List Date) (event : Date) (k : Nat) : Date :=
  Date.ofDays (addWorkingDays hol event.toDays k)

/-- Periods chain: `a + b` working days after `n` is `b` working days after the end of `a`. -/
theorem addWorkingDays_add (hol : List Date) (n a : Nat) :
    ∀ b, addWorkingDays hol n (a + b) = addWorkingDays hol (addWorkingDays hol n a) b
  | 0 => rfl
  | b + 1 => by
    show nextWorkingDay hol (addWorkingDays hol n (a + b) + 1) = _
    rw [addWorkingDays_add hol n a b]; rfl

/-- The last day of a period of at least one working day is a working day. -/
theorem addWorkingDays_isWorking (hol : List Date) (n k : Nat) :
    isWorkingDay hol (addWorkingDays hol n (k + 1)) = true :=
  nextWorkingDay_isWorking hol _

/-- Each further working day is strictly later. -/
theorem addWorkingDays_lt_succ (hol : List Date) (n k : Nat) :
    addWorkingDays hol n k < addWorkingDays hol n (k + 1) :=
  Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_nextWorkingDay hol _)

/-- A period of `k` working days lasts at least `k` calendar days. -/
theorem add_le_addWorkingDays (hol : List Date) (n : Nat) :
    ∀ k, n + k ≤ addWorkingDays hol n k
  | 0 => Nat.le_refl _
  | k + 1 => Nat.succ_le_of_lt
      (Nat.lt_of_le_of_lt (add_le_addWorkingDays hol n k) (addWorkingDays_lt_succ hol n k))

/-- More working days, later deadline. -/
theorem addWorkingDays_mono_days (hol : List Date) (n : Nat) {a b : Nat} (h : a ≤ b) :
    addWorkingDays hol n a ≤ addWorkingDays hol n b := by
  induction b with
  | zero => rw [Nat.le_zero.mp h]; exact Nat.le_refl _
  | succ b ih =>
    rcases Nat.lt_or_eq_of_le h with h' | h'
    · exact Nat.le_of_lt (Nat.lt_of_le_of_lt (ih (Nat.le_of_lt_succ h'))
        (addWorkingDays_lt_succ hol n b))
    · rw [h']; exact Nat.le_refl _

/-- A later event, a later (or the same) deadline. -/
theorem addWorkingDays_mono_start (hol : List Date) {n m : Nat} (h : n ≤ m) :
    ∀ k, addWorkingDays hol n k ≤ addWorkingDays hol m k
  | 0 => h
  | k + 1 => nextWorkingDay_mono hol (Nat.succ_le_succ (addWorkingDays_mono_start hol h k))

/-- A holiday of `hol` is a holiday of any list containing it. -/
theorem isWorkingDay_of_subset {hol hol' : List Date} (hs : ∀ d ∈ hol, d ∈ hol') {x : Nat}
    (h : isWorkingDay hol' x = true) : isWorkingDay hol x = true := by
  simp only [isWorkingDay, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  cases hh : isHoliday hol x
  · rfl
  · simp only [isHoliday, List.any_eq_true, beq_iff_eq] at hh
    obtain ⟨d, hd, hdx⟩ := hh
    have : isHoliday hol' x = true := by
      simp only [isHoliday, List.any_eq_true, beq_iff_eq]; exact ⟨d, hs d hd, hdx⟩
    rw [this] at h; exact absurd h.2 (by decide)

/-- More Commission holidays never bring a deadline forward. -/
theorem addWorkingDays_mono_holidays {hol hol' : List Date} (hs : ∀ d ∈ hol, d ∈ hol') (n : Nat) :
    ∀ k, addWorkingDays hol n k ≤ addWorkingDays hol' n k
  | 0 => Nat.le_refl _
  | k + 1 => by
    have ih := addWorkingDays_mono_holidays hs n k
    show nextWorkingDay hol _ ≤ nextWorkingDay hol' _
    apply Nat.not_lt.mp
    intro hlt
    have hw := isWorkingDay_of_subset hs (nextWorkingDay_isWorking hol' (addWorkingDays hol' n k + 1))
    have := nextWorkingDay_min hol (Nat.le_trans (Nat.succ_le_succ ih)
      (le_nextWorkingDay hol' (addWorkingDays hol' n k + 1))) hlt
    rw [hw] at this; exact absurd this (by decide)

/-! ### Without holidays: five working days are one calendar week -/

/-- Without holidays, the next working day skips the weekend only. -/
theorem nextWorkingDay_nil (n : Nat) :
    nextWorkingDay [] n = if n % 7 = 5 then n + 2 else if n % 7 = 6 then n + 1 else n := by
  have hw : nextWorkingDay [] n % 7 < 5 := by
    have := nextWorkingDay_isWorking [] n
    simp [isWorkingDay, isWeekend, isHoliday] at this; omega
  have hge := le_nextWorkingDay [] n
  have hmin : ∀ x, n ≤ x → nextWorkingDay [] n ≤ x ∨ x % 7 ≥ 5 := fun x h1 =>
    (Nat.lt_or_ge x (nextWorkingDay [] n)).elim
      (fun h2 => by
        have := nextWorkingDay_min [] h1 h2
        simp [isWorkingDay, isWeekend, isHoliday] at this; omega)
      Or.inl
  have a0 := hmin n (by omega)
  have a1 := hmin (n + 1) (by omega)
  have a2 := hmin (n + 2) (by omega)
  generalize nextWorkingDay [] n = w at *
  by_cases h5 : n % 7 = 5 <;> by_cases h6 : n % 7 = 6 <;> simp [h5, h6] <;> omega

/-- Without holidays, five working days after a working day fall exactly one week later. -/
theorem addWorkingDays_nil_five (n : Nat) (h : n % 7 < 5) : addWorkingDays [] n 5 = n + 7 := by
  simp only [addWorkingDays, nextWorkingDay_nil]
  have : n % 7 = 0 ∨ n % 7 = 1 ∨ n % 7 = 2 ∨ n % 7 = 3 ∨ n % 7 = 4 := by omega
  rcases this with h | h | h | h | h <;> simp [show (n + 1) % 7 = (n % 7 + 1) % 7 by omega, h] <;>
    simp (config := { decide := true }) [Nat.add_mod, h] <;> omega

/-- Without holidays, `5q` working days after a working day fall exactly `q` weeks later. -/
theorem addWorkingDays_nil_weeks (n : Nat) (h : n % 7 < 5) :
    ∀ q, addWorkingDays [] n (5 * q) = n + 7 * q
  | 0 => rfl
  | q + 1 => by
    rw [show 5 * (q + 1) = 5 * q + 5 by omega, addWorkingDays_add, addWorkingDays_nil_weeks n h q,
      addWorkingDays_nil_five _ (by omega)]
    omega

/-! ## Art. 10: Phase I and Phase II -/

/-- Phase I facts (Art. 10(1)). -/
structure PhaseI where
  /-- A Member State has requested a referral under Art. 9(2). -/
  referralRequest : Bool
  /-- The undertakings concerned have offered commitments under Art. 6(2). -/
  commitments : Bool

/-- Art. 10(1): length of Phase I in working days. -/
def PhaseI.workingDays (p : PhaseI) : Nat :=
  if p.referralRequest || p.commitments then 35 else 25

/-- Art. 10(1): last day for the Phase I decision, for a complete notification received on
    `receipt`. -/
def PhaseI.deadline (hol : List Date) (receipt : Date) (p : PhaseI) : Date :=
  periodEnd hol receipt p.workingDays

/-- Phase II facts (Art. 10(3)), counted in working days after the initiation of proceedings. -/
structure PhaseII where
  /-- Working day on which commitments were offered under Art. 8(2), if any. -/
  commitmentsDay : Option Nat
  /-- Extension requested by the notifying parties: the working day of the request and the
      number of working days asked for. -/
  partiesRequest : Option (Nat × Nat)
  /-- Extensions decided by the Commission with the parties' agreement, in working days. -/
  commissionExtension : Nat

/-- Art. 10(3), first subparagraph: +15 working days for commitments offered 55 or more working
    days after initiation. -/
def PhaseII.commitmentsBonus (p : PhaseII) : Nat :=
  match p.commitmentsDay with
  | some d => if 55 ≤ d then 15 else 0
  | none => 0

/-- Art. 10(3), second subparagraph: extensions, the parties' request counting only if made not
    later than 15 working days after initiation; at most 20 working days in total. -/
def PhaseII.extension (p : PhaseII) : Nat :=
  let parties := match p.partiesRequest with
    | some (d, x) => if d ≤ 15 then x else 0
    | none => 0
  min 20 (parties + p.commissionExtension)

/-- Art. 10(3): length of Phase II in working days. -/
def PhaseII.workingDays (p : PhaseII) : Nat := 90 + p.commitmentsBonus + p.extension

/-- Art. 10(3): last day for the Phase II decision, proceedings initiated on `initiation`. -/
def PhaseII.deadline (hol : List Date) (initiation : Date) (p : PhaseII) : Date :=
  periodEnd hol initiation p.workingDays

/-- Phase I lasts 25 or 35 working days. -/
theorem PhaseI.workingDays_cases (p : PhaseI) : p.workingDays = 25 ∨ p.workingDays = 35 := by
  unfold PhaseI.workingDays; split <;> simp

/-- Phase II lasts between 90 and 125 working days. -/
theorem PhaseII.workingDays_bounds (p : PhaseII) : 90 ≤ p.workingDays ∧ p.workingDays ≤ 125 := by
  have hb : p.commitmentsBonus ≤ 15 := by
    unfold PhaseII.commitmentsBonus; split
    · split <;> omega
    · omega
  have he : p.extension ≤ 20 := Nat.min_le_left _ _
  unfold PhaseII.workingDays; omega

/-- Commitments offered before working day 55 do not extend Phase II. -/
theorem PhaseII.early_commitments_no_bonus (p : PhaseII) (d : Nat) (h : p.commitmentsDay = some d)
    (hd : d < 55) : p.commitmentsBonus = 0 := by
  simp [PhaseII.commitmentsBonus, h]; omega

/-- A late extension request by the parties (after working day 15) has no effect. -/
theorem PhaseII.late_request_ignored (p : PhaseII) (d x : Nat) (h : p.partiesRequest = some (d, x))
    (hd : 15 < d) : p.extension = min 20 p.commissionExtension := by
  simp [PhaseII.extension, h, show ¬ d ≤ 15 by omega]

/-- Overall bound: if proceedings are initiated at the latest at the end of Phase I, the Phase II
    decision is due within 160 working days (35 + 125) of the receipt of the notification. -/
theorem overall_bound (hol : List Date) (receipt initiation : Nat) (p1 : PhaseI) (p2 : PhaseII)
    (h : initiation ≤ addWorkingDays hol receipt p1.workingDays) :
    addWorkingDays hol initiation p2.workingDays ≤ addWorkingDays hol receipt 160 := by
  have h1 : p1.workingDays ≤ 35 := by rcases PhaseI.workingDays_cases p1 with h | h <;> omega
  have h2 := (PhaseII.workingDays_bounds p2).2
  calc addWorkingDays hol initiation p2.workingDays
      ≤ addWorkingDays hol (addWorkingDays hol receipt 35) 125 :=
        Nat.le_trans (addWorkingDays_mono_start hol
            (Nat.le_trans h (addWorkingDays_mono_days hol receipt h1)) _)
          (addWorkingDays_mono_days hol _ h2)
    _ = addWorkingDays hol receipt 160 := (addWorkingDays_add hol receipt 35 125).symm

/-- Without Commission holidays, a 25-working-day Phase I starting from a notification received
    on a working day ends exactly 35 calendar days later (five weeks). -/
theorem phaseI_nil_calendar (n : Nat) (h : n % 7 < 5) : addWorkingDays [] n 25 = n + 35 :=
  addWorkingDays_nil_weeks n h 5

/-- Without Commission holidays, the longest Phase II (125 working days) from a working day is
    25 calendar weeks. -/
theorem phaseII_nil_calendar (n : Nat) (h : n % 7 < 5) : addWorkingDays [] n 125 = n + 175 :=
  addWorkingDays_nil_weeks n h 25

/-! ## Art. 4(5) and Art. 22 referrals -/

/-- Art. 4(5) facts. -/
structure Art4_5 where
  /-- The concentration has a Community dimension under Art. 1. -/
  communityDimension : Bool
  /-- Number of Member States under whose national law it can be reviewed. -/
  reviewableStates : Nat
  /-- Number of competent Member States that expressed disagreement within 15 working days. -/
  disagreements : Nat

/-- Art. 4(5): the concentration is deemed to have a Community dimension. -/
def Art4_5.referred (r : Art4_5) : Bool :=
  !r.communityDimension && decide (3 ≤ r.reviewableStates) && r.disagreements == 0

/-- Art. 4(5): a single disagreeing Member State blocks the referral. -/
theorem Art4_5.veto (r : Art4_5) (h : 1 ≤ r.disagreements) : r.referred = false := by
  simp [Art4_5.referred]; intro _ _; omega

/-- Art. 4(5): reviewable in fewer than three Member States, no referral. -/
theorem Art4_5.needs_three (r : Art4_5) (h : r.reviewableStates < 3) : r.referred = false := by
  simp [Art4_5.referred]; intro _ h'; omega

/-- An Art. 22(1) request by a Member State. -/
structure Art22Request where
  /-- The concentration has a Community dimension under Art. 1. -/
  communityDimension : Bool
  /-- The requesting Member State is competent to examine the concentration under its national
      merger control law (including a call-in power). -/
  nationallyCompetent : Bool
  /-- The concentration affects trade between Member States. -/
  affectsTrade : Bool
  /-- It threatens to significantly affect competition within the requesting State. -/
  threatensCompetition : Bool
  /-- Working days between the national notification (or the concentration being made known)
      and the request. -/
  requestDay : Nat

/-- Art. 22(1), read with Illumina/Grail: the request is admissible. -/
def Art22Request.admissible (r : Art22Request) : Bool :=
  !r.communityDimension && r.nationallyCompetent && r.affectsTrade && r.threatensCompetition &&
    decide (r.requestDay ≤ 15)

/-- Illumina/Grail (C-611/22 P, 3 September 2024): a Member State without competence under its
    national law cannot refer a concentration under Art. 22, whatever its effects. -/
theorem Art22Request.illumina (r : Art22Request) (h : r.nationallyCompetent = false) :
    r.admissible = false := by simp [Art22Request.admissible, h]

/-- Art. 22(3): last day of the Commission's decision on a referral, counted from the day on which
    the Commission informed the Member States (15 working days to join, then 10 working days to
    decide). The Commission is deemed to have decided to examine the case if it does not decide
    by then. -/
def art22DecisionDeadline (hol : List Date) (informed : Date) : Date :=
  periodEnd hol informed 25

/-- Art. 22(2) and (3) chain into one period of 25 working days. -/
theorem art22_chain (hol : List Date) (informed : Date) :
    addWorkingDays hol (addWorkingDays hol informed.toDays 15) 10 =
      addWorkingDays hol informed.toDays 25 :=
  (addWorkingDays_add hol _ 15 10).symm

/-! ## Simplified procedure (Notice 2023/C 160/01, point 5) -/

/-- Facts for point 5 of the Notice. Shares in basis points, HHI deltas in HHI points. -/
structure SimplifiedFacts where
  /-- Point 5(e): acquisition of sole control by a party already holding joint control. -/
  soleFromJoint : Bool
  /-- Acquisition of joint control of a joint venture. -/
  jointVenture : Bool
  /-- The joint venture's EEA turnover (current, contributed, expected), euros. -/
  jvEEATurnover : Nat
  /-- EEA assets planned to be transferred to the joint venture, euros. -/
  jvEEAAssets : Nat
  /-- Horizontal overlaps: (combined share, HHI delta) on each overlap market. -/
  horizontal : List (Nat × Nat)
  /-- Vertical relationships: (max upstream share, max downstream share, downstream purchasing
      share, max HHI delta, same smaller party up and downstream). -/
  vertical : List (Nat × Nat × Nat × Nat × Bool)

/-- Point 5(d)(i): a horizontal overlap qualifies. -/
def horizontalOk : Nat × Nat → Bool
  | (s, d) => decide (s < 2000) || (decide (s < 5000) && decide (d < 150))

/-- Point 5(d)(ii): a vertical relationship qualifies. -/
def verticalOk : Nat × Nat × Nat × Nat × Bool → Bool
  | (up, down, purchasing, delta, same) =>
    (decide (up < 3000) && decide (down < 3000)) ||
    (decide (up < 3000) && decide (purchasing < 3000)) ||
    (decide (up < 5000) && decide (down < 5000) && decide (delta < 150) && same)

/-- Point 5: the concentration falls into a simplified-procedure category. -/
def simplified (f : SimplifiedFacts) : Bool :=
  f.soleFromJoint ||
  (f.jointVenture && f.jvEEATurnover == 0 && f.jvEEAAssets == 0) ||
  (f.jointVenture && decide (f.jvEEATurnover < 100000000) && decide (f.jvEEAAssets < 100000000)) ||
  (f.horizontal.isEmpty && f.vertical.isEmpty) ||
  (f.horizontal.all horizontalOk && f.vertical.all verticalOk)

/-- HHI delta of a two-party horizontal merger, shares in whole percent. -/
def hhiDelta (a b : Nat) : Nat := (a + b) * (a + b) - (a * a + b * b)

theorem hhiDelta_eq (a b : Nat) : hhiDelta a b = 2 * a * b := by
  unfold hhiDelta
  rw [show (a + b) * (a + b) = a * a + b * b + 2 * a * b by
    simp only [Nat.add_mul, Nat.mul_add, Nat.two_mul, Nat.mul_comm b a]; omega]
  omega

/-- Point 5(d)(i)(aa): a combined share below 20 % always qualifies. -/
theorem horizontal_below_20 (s d : Nat) (h : s < 2000) : horizontalOk (s, d) = true := by
  simp [horizontalOk, h]

/-- A two-party overlap with combined share below 50 % qualifies when the smaller party has at
    most 1 % and the larger at most 74 %: the delta `2ab` is then at most 148. -/
theorem horizontal_small_increment (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 74) (hs : a + b < 50) :
    horizontalOk ((a + b) * 100, hhiDelta a b) = true := by
  rw [hhiDelta_eq, Nat.mul_assoc]
  have : 2 * (a * b) < 150 := by
    have : a * b ≤ 1 * 74 := Nat.mul_le_mul ha hb
    omega
  simp [horizontalOk]; omega

/-! ## Commission holidays -/

/-- Commission holidays 2026, Brussels (Decision C/2025/4103): 1 and 2 January, 2, 3 and
    6 April, 1 May, 14 and 15 May, 25 May, 21 July, 2 November, 24 to 31 December. -/
def holidays2026 : List Date :=
  [⟨2026, 1, 1⟩, ⟨2026, 1, 2⟩, ⟨2026, 4, 2⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩,
   ⟨2026, 5, 14⟩, ⟨2026, 5, 15⟩, ⟨2026, 5, 25⟩, ⟨2026, 7, 21⟩, ⟨2026, 11, 2⟩,
   ⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2026, 12, 27⟩, ⟨2026, 12, 28⟩,
   ⟨2026, 12, 29⟩, ⟨2026, 12, 30⟩, ⟨2026, 12, 31⟩]

/-- Commission holidays 2027, Brussels (Decision C/2025/4102): 1 January, 25, 26 and 29 March,
    6 and 7 May, 17 May, 21 July, 1 and 2 November, 23 to 31 December. -/
def holidays2027 : List Date :=
  [⟨2027, 1, 1⟩, ⟨2027, 3, 25⟩, ⟨2027, 3, 26⟩, ⟨2027, 3, 29⟩, ⟨2027, 5, 6⟩, ⟨2027, 5, 7⟩,
   ⟨2027, 5, 17⟩, ⟨2027, 7, 21⟩, ⟨2027, 11, 1⟩, ⟨2027, 11, 2⟩,
   ⟨2027, 12, 23⟩, ⟨2027, 12, 24⟩, ⟨2027, 12, 25⟩, ⟨2027, 12, 26⟩, ⟨2027, 12, 27⟩,
   ⟨2027, 12, 28⟩, ⟨2027, 12, 29⟩, ⟨2027, 12, 30⟩, ⟨2027, 12, 31⟩]

/-- Commission holidays for 2026 and 2027. -/
def commissionHolidays : List Date := holidays2026 ++ holidays2027

end EuLaw.Competition.MergerProcedure
