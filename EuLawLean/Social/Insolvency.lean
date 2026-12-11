import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Directive 2008/94/EC: protection of employees in the event of the insolvency of their employer

Source: Directive 2008/94/EC of the European Parliament and of the Council of 22 October 2008
on the protection of employees in the event of the insolvency of their employer (codified
version), OJ L 283, 28.10.2008, p. 36, ELI <https://eur-lex.europa.eu/eli/dir/2008/94/oj>.
Text used: the consolidated version 02008L0094-20151009, retrieved from CELLAR on 11 December
2026 (<http://publications.europa.eu/resource/celex/02008L0094-20151009>), and the original text
(CELEX 32008L0094) for Art. 1(3) before its amendment. The only amending act is Directive (EU)
2015/1794 of 6 October 2015 (OJ L 263, 8.10.2015, p. 1), whose Art. 1 replaced Art. 1(3): the
option to exclude share-fishermen was removed, the option for domestic servants kept. Directive
2015/1794 entered into force on the day following its publication (its Art. 9), that is on
9 October 2015, and had to be transposed by 10 October 2017 (its Art. 8(1)).

Checked figures:
* Art. 2(1): insolvency requires a request to open collective proceedings based on insolvency,
  involving the partial or total divestment of the assets and the appointment of a liquidator
  or similar person, and a decision of the competent authority either (a) to open them or
  (b) establishing that the undertaking has been definitively closed down and that the assets
  are insufficient to warrant opening them.
* Art. 4(2): the guarantee period may not be shorter than the remuneration of the last three
  months of the employment relationship prior to and/or after the date of Art. 3, second
  paragraph; these three months may be included in a reference period of not less than six
  months; with a reference period of not less than 18 months, the period may be limited to
  eight weeks, using the periods most favourable to the employee.
* Art. 4(3): ceilings are allowed, at a socially compatible level (no figure is given), and
  the methods used to set them are communicated to the Commission.
* Art. 15: report by 8 October 2010. Art. 17: entry into force on the 20th day following
  publication (28 October 2008), that is 17 November 2008.
* Annex I, Part C: 23 October 1983 (80/987/EEC), 1 January 1986 (87/164/EEC), 7 October 2005
  (2002/74/EC).

Case law of the Court of Justice (judgments read on CELLAR). Cases on Directive 80/987/EEC are
mapped to this Directive through the correlation table of Annex II (Art. 8a of 80/987 is Art. 9
here, Art. 10 of 80/987 is Art. 12 here):
* C-247/12 Mustafa (18 April 2013): the Directive does not require a guarantee for claims at
  every stage of the insolvency proceedings; a Member State may guarantee only claims arising
  before the entry of the decision to open proceedings in the register, even though the
  employer's activity continues.
* C-311/13 Tümer (5 November 2014, on 80/987 as amended by 2002/74): a third-country national
  who is an employee under the civil law of the Member State may not be excluded from the
  guarantee because he is not legally resident there.
* C-201/01 Walcher (11 September 2003, on 80/987, Art. 10 now Art. 12): an employee with a
  significant shareholding but without dominant influence may not lose the guarantee merely for
  failing to demand his pay within 60 days; to avoid abuses a Member State may deny the
  guarantee for pay arising after the date on which a non-shareholder would have resigned, but
  may not presume as a general rule that such an employee would have resigned before his pay
  had been in arrears for three months.
* C-310/07 Holmqvist (16 October 2008, on Art. 8a of 80/987, now Art. 9): an undertaking has
  activities in another Member State only with a stable economic presence there featuring human
  resources; a branch is not needed; a driver delivering goods there is not enough.
* C-278/05 Robins (25 January 2007, on Art. 8 of 80/987): accrued pension rights need not be
  funded by the Member State itself or in full.
* C-398/11 Hogan (25 April 2013): Art. 8 applies where the scheme is underfunded at the date of
  insolvency and the employer, because of its insolvency, lacks the resources to make it good;
  State pension benefits are not taken into account.
* C-17/17 Hampshire (6 September 2018): Art. 8 requires that every individual employee receive
  old-age benefits worth at least 50% of the value of his accrued entitlement.
* C-168/18 Pensions-Sicherungs-Verein (19 December 2019): a reduction is manifestly
  disproportionate, even with at least half of the benefits, where as a result the former
  employee lives or would have to live below the at-risk-of-poverty threshold determined by
  Eurostat for the Member State concerned.

## Model

Days are day numbers (`Date.toDays`). An outstanding pay claim relates to a pay period
`[start, stop)` and is spread evenly over it: its share in a window `[a, b)` is
`amount * overlap / length`, rounded down to the cent. The guarantee institution meets the
claims in the guarantee period set by the Member State (Art. 4(2), first and second
subparagraphs) or in the most favourable weeks of the reference period (third subparagraph),
then applies any ceiling (Art. 4(3)). Severance pay is added where national law includes it
(Art. 3, first paragraph).

## Assumptions

* Art. 3, second paragraph, and Art. 4(2): the Member State fixes the reference date and the
  position of the guarantee period around it ("prior to and/or after"). A guarantee period
  `[from, to)` without a separate reference period must contain the reference date (or end or
  start at it); with a reference period, the guarantee period lies inside the reference period,
  which itself contains the reference date. The length conditions are checked forwards on the
  calendar: `from + 3 months <= to`, `refFrom + 6 months <= refTo`, `refFrom + 18 months <=
  refTo` (with `Date.addMonths`, which keeps the day or takes the last day of a short month).
* "The last three months of the employment relationship" is read as a three-month length of the
  guarantee period. Without a separate reference period, the period touches the reference date,
  so it covers the last months of employment where the relationship runs to that date (when it
  ended earlier, the Member State is assumed to have placed the reference date accordingly, for
  example at the termination date). Inside a reference period of at least six months, the
  position of the three months is read as the Member State's choice, not tied to the end of the
  employment relationship: a window can then leave out the most recent unpaid month. The other
  reading (the three months must be the last ones before the reference date) is the first
  subparagraph's window; the tests compare the two.
* Art. 4(2), third subparagraph: the reference period is cut into weeks of seven days from its
  first day (the last week may be shorter) and the guarantee covers the claims of the `n`
  weeks, not necessarily consecutive, with the highest outstanding claims ("those periods which
  are most favourable"). The other reading, one run of consecutive weeks, is `bestRun`; it
  never gives more (`bestRun_le_bestSum`) and can give less (`run_lt_best`).
* Art. 4(3): whether a ceiling is socially compatible is an input; the Directive gives no
  figure, and the 50% floor of Hampshire concerns Art. 8 only.
* Art. 1(3) and Art. 2(2): the categories of Art. 2(2) (part-time, fixed-term, temporary
  agency) cannot be excluded on any ground, Art. 1(2) included. The original Art. 1(3) applies
  to dates before 9 October 2015 (entry into force of Directive 2015/1794) and the amended one
  from that date; the transposition date 10 October 2017 is recorded separately.
* Art. 8, C-168/18: the poverty test compares the former employee's resources after the
  reduction with the threshold, and only matters where benefits are actually reduced.
* Art. 16: the repeal of Directive 80/987/EEC takes effect when this Directive enters into force.
  Annex I, Part C lists one date per directive under the headings "time-limit for transposition"
  and "date of application"; which heading each date belongs to cannot be read from the
  CELLAR text, so the dates are recorded without that distinction.
-/

namespace EuLaw.Social.Insolvency

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Versions of Art. 1(3) (Directive 2015/1794) -/

/-- The two texts of Art. 1(3). -/
inductive Version where
  /-- Art. 1(3) as adopted: domestic servants and share-fishermen. -/
  | original
  /-- Art. 1(3) as replaced by Art. 1 of Directive 2015/1794: domestic servants only. -/
  | amended2015
  deriving DecidableEq, Repr

/-- Entry into force of Directive 2015/1794 (Art. 9 of that Directive: the day following its
publication on 8 October 2015). -/
def amendmentInForce : Date := ⟨2015, 10, 9⟩

/-- Transposition date of Directive 2015/1794 (Art. 8(1) of that Directive). -/
def amendmentTransposition : Date := ⟨2017, 10, 10⟩

/-- The version of Art. 1(3) applicable on a date (see Assumptions). -/
def versionOn (d : Date) : Version :=
  if d.toDays < amendmentInForce.toDays then .original else .amended2015

/-! ## Scope: Arts. 1 and 2 -/

/-- Categories of employee relevant to the exclusions of Arts. 1(2), 1(3) and 2(2). -/
inductive Category where
  /-- Art. 2(2)(a): part-time employees (Directive 97/81/EC). -/
  | partTime
  /-- Art. 2(2)(b): fixed-term employees (Directive 1999/70/EC). -/
  | fixedTerm
  /-- Art. 2(2)(c): employees with a temporary employment relationship within the meaning of
  Art. 1(2) of Directive 91/383/EEC. -/
  | temporaryRelationship
  /-- Art. 1(3): domestic servants employed by a natural person. -/
  | domesticServant
  /-- Former Art. 1(3)(b): share-fishermen. -/
  | shareFisherman
  /-- Any other category (Art. 1(2)). -/
  | other
  deriving DecidableEq, Repr

/-- A ground on which national law takes employees out of the guarantee. -/
inductive Ground where
  /-- A category, with whether another form of guarantee gives equivalent protection
  (Art. 1(2)) and whether the exclusion already applied in national legislation (Art. 1(3)). -/
  | category (c : Category) (equivalentProtection alreadyApplied : Bool)
  /-- A minimum duration of the contract or relationship, in days (Art. 2(3)). -/
  | minimumDuration (days : Nat)
  /-- Lack of legal residence of an employee who is an employee under civil law (Tümer). -/
  | irregularResidence
  deriving DecidableEq, Repr

/-- Whether a national exclusion is allowed under Arts. 1(2), 1(3), 2(2) and 2(3). -/
def groundPermitted (v : Version) : Ground → Bool
  | .category c equiv already =>
    match c with
    | .partTime | .fixedTerm | .temporaryRelationship => false
    | .domesticServant => already || equiv
    | .shareFisherman => (v == .original && already) || equiv
    | .other => equiv
  | .minimumDuration days => days == 0
  | .irregularResidence => false

/-- Art. 2(2), second subparagraph: part-time, fixed-term and temporary employees can never be
excluded, even with an equivalent guarantee. -/
theorem art2_2_never_excluded (v : Version) (c : Category) (e a : Bool)
    (hc : c = .partTime ∨ c = .fixedTerm ∨ c = .temporaryRelationship) :
    groundPermitted v (.category c e a) = false := by
  rcases hc with h | h | h <;> subst h <;> rfl

/-- Art. 2(3): any positive minimum duration is forbidden. -/
theorem art2_3_no_minimum_duration (v : Version) (d : Nat) (hd : 0 < d) :
    groundPermitted v (.minimumDuration d) = false := by
  simp [groundPermitted]; omega

/-- Directive 2015/1794: from 9 October 2015 share-fishermen can no longer be excluded under
Art. 1(3), even where national law already excluded them; only an equivalent guarantee under
Art. 1(2) remains. -/
theorem shareFishermen_after_2015 (d : Date) (h : amendmentInForce.toDays ≤ d.toDays) :
    groundPermitted (versionOn d) (.category .shareFisherman false true) = false := by
  have : ¬ d.toDays < amendmentInForce.toDays := by omega
  simp [versionOn, this, groundPermitted]

/-- Under the original Art. 1(3) the same exclusion was allowed. -/
theorem shareFishermen_before_2015 :
    groundPermitted .original (.category .shareFisherman false true) = true := rfl

/-- Art. 1(3): domestic servants may be excluded only where the exclusion already applied in
national law (standstill), unless an equivalent guarantee exists (Art. 1(2)). -/
theorem domesticServant_needs_standstill (v : Version) :
    groundPermitted v (.category .domesticServant false false) = false := rfl

/-- The decision of the competent authority on a request to open proceedings. -/
inductive Decision where
  /-- No decision yet. -/
  | pending
  /-- Art. 2(1)(a): decision to open the proceedings. -/
  | opened
  /-- Art. 2(1)(b): undertaking definitively closed down, assets insufficient. -/
  | closedInsufficientAssets
  /-- Request rejected on another ground. -/
  | rejected
  deriving DecidableEq, Repr

/-- A request to open proceedings against the employer. -/
structure Proceedings where
  /-- The Member State in which the opening was requested (Art. 9(3)). -/
  requestedIn : MemberState
  /-- Collective proceedings based on the insolvency of the employer. -/
  collectiveInsolvency : Bool
  /-- Partial or total divestment of the employer's assets. -/
  divestment : Bool
  /-- Appointment of a liquidator or a person performing a similar task. -/
  liquidator : Bool
  decision : Decision
  deriving DecidableEq, Repr

/-- Art. 2(1): the employer is in a state of insolvency. -/
def insolvent (p : Proceedings) : Bool :=
  p.collectiveInsolvency && p.divestment && p.liquidator &&
    (p.decision == .opened || p.decision == .closedInsufficientAssets)

/-- Art. 9(3): proceedings requested in another Member State count in the same way; the state of
insolvency does not depend on where the request was made. -/
theorem insolvent_requestedIn (p : Proceedings) (m : MemberState) :
    insolvent { p with requestedIn := m } = insolvent p := rfl

/-- Art. 2(1): a pending request is not yet insolvency. -/
theorem pending_not_insolvent (p : Proceedings) (h : p.decision = .pending) :
    insolvent p = false := by
  simp [insolvent, h]

/-- The basis on which the guarantee is triggered. -/
inductive Basis where
  /-- Insolvency within the meaning of Art. 2(1). -/
  | directive
  /-- Art. 2(4): another situation of insolvency covered by the national law of a Member State
  (for example a de facto permanent stop of payments). -/
  | nationalExtension (state : MemberState)
  /-- No insolvency. -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 1(1), 2(1) and 2(4): the basis of a case, given the proceedings and the Member State
(if any) whose national law extends protection to the situation. -/
def basis (p : Proceedings) (extension : Option MemberState) : Basis :=
  if insolvent p then .directive else
    match extension with
    | some m => .nationalExtension m
    | none => .none

/-! ## Arts. 3 and 4: outstanding claims, guarantee period and ceilings -/

/-- An outstanding pay claim for the pay period `[start, stop)` (day numbers), in cents. -/
structure PayClaim where
  start : Nat
  stop : Nat
  amount : Nat
  deriving DecidableEq, Repr

/-- Days of the pay period inside the window `[a, b)`. -/
def PayClaim.overlap (c : PayClaim) (a b : Nat) : Nat := min c.stop b - max c.start a

/-- The part of the claim relating to the window `[a, b)`, pro rata by days, rounded down. -/
def PayClaim.share (c : PayClaim) (a b : Nat) : Nat :=
  c.amount * c.overlap a b / (c.stop - c.start)

/-- Art. 3, second paragraph: the outstanding pay claims relating to the window `[a, b)`. -/
def claimsIn (cs : List PayClaim) (a b : Nat) : Nat := (cs.map (·.share a b)).sum

/-- All outstanding pay claims. -/
def total (cs : List PayClaim) : Nat := (cs.map (·.amount)).sum

/-- A wider window contains more days of every pay period. -/
theorem overlap_mono (c : PayClaim) {a b a' b' : Nat} (ha : a' ≤ a) (hb : b ≤ b') :
    c.overlap a b ≤ c.overlap a' b' := by
  unfold PayClaim.overlap; omega

/-- A wider window gives a larger share. -/
theorem share_mono (c : PayClaim) {a b a' b' : Nat} (ha : a' ≤ a) (hb : b ≤ b') :
    c.share a b ≤ c.share a' b' :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (overlap_mono c ha hb))

/-- The share of a claim never exceeds the claim. -/
theorem share_le_amount (c : PayClaim) (a b : Nat) : c.share a b ≤ c.amount := by
  unfold PayClaim.share
  have ho : c.overlap a b ≤ c.stop - c.start := by unfold PayClaim.overlap; omega
  rcases Nat.eq_zero_or_pos (c.stop - c.start) with h | h
  · rw [h, Nat.div_zero]; exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm (c.stop - c.start)]; exact Nat.mul_le_mul_left _ ho)

/-- A window covering the whole pay period gives the whole claim. -/
theorem share_whole (c : PayClaim) (a b : Nat) (hlt : c.start < c.stop) (ha : a ≤ c.start)
    (hb : c.stop ≤ b) : c.share a b = c.amount := by
  unfold PayClaim.share PayClaim.overlap
  have h1 : min c.stop b = c.stop := by omega
  have h2 : max c.start a = c.start := by omega
  rw [h1, h2]
  exact Nat.mul_div_cancel _ (by omega)

/-- Workhorse: the claims met grow with the window. -/
theorem claimsIn_mono (cs : List PayClaim) {a b a' b' : Nat} (ha : a' ≤ a) (hb : b ≤ b') :
    claimsIn cs a b ≤ claimsIn cs a' b' := by
  induction cs with
  | nil => simp [claimsIn]
  | cons c cs ih =>
    simp only [claimsIn, List.map_cons, List.sum_cons] at ih ⊢
    exact Nat.add_le_add (share_mono c ha hb) ih

/-- The claims in a window never exceed all outstanding claims. -/
theorem claimsIn_le_total (cs : List PayClaim) (a b : Nat) : claimsIn cs a b ≤ total cs := by
  induction cs with
  | nil => simp [claimsIn, total]
  | cons c cs ih =>
    simp only [claimsIn, total, List.map_cons, List.sum_cons] at ih ⊢
    exact Nat.add_le_add (share_le_amount c a b) ih

/-! ### Most favourable weeks (Art. 4(2), third subparagraph) -/

/-- The largest sum of at most `k` elements of a list (specification). -/
def bestSum : Nat → List Nat → Nat
  | _, [] => 0
  | 0, _ :: _ => 0
  | k + 1, x :: xs => max (x + bestSum k xs) (bestSum (k + 1) xs)

/-- A selection of elements by a mask: their sum. -/
def selSum : List Bool → List Nat → Nat
  | b :: bs, x :: xs => (if b then x else 0) + selSum bs xs
  | _, _ => 0

/-- A selection of elements by a mask: how many are selected. -/
def selCount : List Bool → List Nat → Nat
  | b :: bs, _ :: xs => (if b then 1 else 0) + selCount bs xs
  | _, _ => 0

@[simp] theorem bestSum_zero (l : List Nat) : bestSum 0 l = 0 := by
  cases l <;> rfl

theorem bestSum_cons_ge (k x : Nat) (xs : List Nat) : bestSum k xs ≤ bestSum k (x :: xs) := by
  cases k with
  | zero => simp
  | succ k => simp only [bestSum]; exact Nat.le_max_right _ _

/-- "Most favourable": the best `k` weeks give at least as much as any choice of at most `k`
weeks. -/
theorem selSum_le_bestSum (l : List Nat) (k : Nat) (m : List Bool) (h : selCount m l ≤ k) :
    selSum m l ≤ bestSum k l := by
  induction l generalizing k m with
  | nil => cases m <;> simp [selSum]
  | cons x xs ih =>
    cases m with
    | nil => simp [selSum]
    | cons b bs =>
      simp only [selCount] at h
      cases b with
      | false =>
        simp only [selSum, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at h ⊢
        exact Nat.le_trans (ih k bs h) (bestSum_cons_ge k x xs)
      | true =>
        simp only [selSum, ↓reduceIte] at h ⊢
        cases k with
        | zero => omega
        | succ k =>
          simp only [bestSum]
          have := ih k bs (by omega)
          exact Nat.le_trans (Nat.add_le_add_left this x) (Nat.le_max_left _ _)

/-- The best `k` elements never exceed the whole list. -/
theorem bestSum_le_sum (k : Nat) (l : List Nat) : bestSum k l ≤ l.sum := by
  induction l generalizing k with
  | nil => simp [bestSum]
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      simp only [bestSum, List.sum_cons]
      have := ih k
      have := ih (k + 1)
      omega

/-- One step of the dynamic programme: entry `j` is the best sum of at most `j` elements. -/
def bestStep (k x : Nat) (row : List Nat) : List Nat :=
  (List.range (k + 1)).map fun j => if j = 0 then 0 else max (x + row.getD (j - 1) 0) (row.getD j 0)

/-- The row of best sums for `0..k` elements, computed in `O(n k)`. -/
def bestRow (k : Nat) : List Nat → List Nat
  | [] => List.replicate (k + 1) 0
  | x :: xs => bestStep k x (bestRow k xs)

/-- The computed best sum of at most `k` elements. -/
def bestSumFast (k : Nat) (l : List Nat) : Nat := (bestRow k l).getD k 0

theorem bestRow_spec (k : Nat) (l : List Nat) (j : Nat) (hj : j ≤ k) :
    (bestRow k l).getD j 0 = bestSum j l := by
  induction l generalizing j with
  | nil =>
    simp only [bestRow, List.getD_eq_getElem?_getD, List.getElem?_replicate]
    split <;> simp [bestSum]
  | cons x xs ih =>
    simp only [bestRow, bestStep, List.getD_eq_getElem?_getD, List.getElem?_map,
      List.getElem?_range (show j < k + 1 by omega), Option.map_some, Option.getD_some]
    cases j with
    | zero => simp
    | succ j =>
      simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel, bestSum]
      rw [← List.getD_eq_getElem?_getD, ← List.getD_eq_getElem?_getD, ih j (by omega),
        ih (j + 1) hj]

/-- The fast computation equals the specification. -/
theorem bestSumFast_eq (k : Nat) (l : List Nat) : bestSumFast k l = bestSum k l :=
  bestRow_spec k l k (Nat.le_refl k)

/-- The best single run of `k` consecutive elements (the other reading of "most favourable
periods"). -/
def bestRun (k : Nat) (l : List Nat) : Nat :=
  ((List.range (l.length)).map fun i => ((l.drop i).take k).sum).foldr max 0

theorem take_sum_le_bestSum (k : Nat) (l : List Nat) : (l.take k).sum ≤ bestSum k l := by
  induction l generalizing k with
  | nil => simp [bestSum]
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      simp only [List.take_succ_cons, List.sum_cons, bestSum]
      exact Nat.le_trans (Nat.add_le_add_left (ih k) x) (Nat.le_max_left _ _)

theorem bestSum_drop_le (k i : Nat) (l : List Nat) : bestSum k (l.drop i) ≤ bestSum k l := by
  induction l generalizing i with
  | nil => simp
  | cons x xs ih =>
    cases i with
    | zero => simp
    | succ i => exact Nat.le_trans (ih i) (bestSum_cons_ge k x xs)

theorem foldr_max_le (L : List Nat) (B : Nat) (h : ∀ x ∈ L, x ≤ B) : L.foldr max 0 ≤ B := by
  induction L with
  | nil => simp
  | cons y ys ih =>
    simp only [List.foldr_cons]
    exact Nat.max_le.mpr ⟨h y (by simp), ih fun x hx => h x (by simp [hx])⟩

/-- The consecutive reading never gives more than the best weeks taken separately. -/
theorem bestRun_le_bestSum (k : Nat) (l : List Nat) : bestRun k l ≤ bestSum k l := by
  unfold bestRun
  apply foldr_max_le
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨i, _, rfl⟩ := hx
  exact Nat.le_trans (take_sum_le_bestSum k _) (bestSum_drop_le k i l)

/-- One run of consecutive weeks gives less than the best weeks taken separately. -/
theorem run_lt_best : bestRun 2 [5, 0, 0, 5] < bestSum 2 [5, 0, 0, 5] := by decide

/-- The seven-day weeks of the window `[a, b)`, from `a`; the last may be shorter. -/
def weeks (a b : Nat) : List (Nat × Nat) :=
  (List.range ((b - a + 6) / 7)).map fun i => (a + 7 * i, min b (a + 7 * i + 7))

/-- The outstanding claims of each week of `[a, b)`. -/
def weeklyClaims (cs : List PayClaim) (a b : Nat) : List Nat :=
  (weeks a b).map fun w => claimsIn cs w.1 w.2

/-! ### The national limitation -/

/-- How a Member State limits the liability of the guarantee institution (Art. 4(1) and (2)). -/
inductive Limit where
  /-- Art. 4(1) not used: all outstanding claims of Art. 3. -/
  | unlimited
  /-- Art. 4(2), first and second subparagraphs: claims relating to `[gFrom, gTo)` are met, inside
  a reference period `[refFrom, refTo)` (equal to the guarantee period where none is used). -/
  | period (refFrom refTo gFrom gTo : Date)
  /-- Art. 4(2), third subparagraph: the `n` most favourable weeks of `[refFrom, refTo)`. -/
  | bestWeeks (refFrom refTo : Date) (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(2): the limitation respects the minimum, given the reference date `r` of Art. 3. -/
def Limit.lawful (r : Date) : Limit → Bool
  | .unlimited => true
  | .period rf rt f t =>
    decide (rf.toDays ≤ r.toDays) && decide (r.toDays ≤ rt.toDays) &&
    decide (rf.toDays ≤ f.toDays) && decide (t.toDays ≤ rt.toDays) &&
    decide ((f.addMonths 3).toDays ≤ t.toDays) &&
    ((rf == f && rt == t) || decide ((rf.addMonths 6).toDays ≤ rt.toDays))
  | .bestWeeks rf rt n =>
    decide (rf.toDays ≤ r.toDays) && decide (r.toDays ≤ rt.toDays) &&
    decide (8 ≤ n) && decide ((rf.addMonths 18).toDays ≤ rt.toDays)

/-- Art. 3 and Art. 4(2): the outstanding pay claims met by the guarantee institution. -/
def guaranteedPay (cs : List PayClaim) : Limit → Nat
  | .unlimited => total cs
  | .period _ _ f t => claimsIn cs f.toDays t.toDays
  | .bestWeeks rf rt n => bestSumFast n (weeklyClaims cs rf.toDays rt.toDays)

/-- A national guarantee scheme (Arts. 3 and 4). -/
structure Scheme where
  /-- Art. 3, second paragraph: the date fixed by the Member State. -/
  referenceDate : Date
  limit : Limit
  /-- Art. 3, first paragraph: whether national law includes severance pay. -/
  severanceCovered : Bool
  /-- Art. 4(3): the ceiling on payments, in cents, if any. -/
  ceiling : Option Nat
  /-- Art. 4(3): the ceiling is at a socially compatible level (assessed outside the model). -/
  ceilingSociallyCompatible : Bool
  /-- Art. 4(3), second subparagraph: the methods used to set it were sent to the Commission. -/
  ceilingMethodsCommunicated : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 4(3): the scheme respects the Directive. -/
def Scheme.lawful (s : Scheme) : Bool :=
  s.limit.lawful s.referenceDate &&
    (s.ceiling.isNone || (s.ceilingSociallyCompatible && s.ceilingMethodsCommunicated))

/-- The payment of the guarantee institution: pay claims, plus severance pay where covered,
capped by the ceiling (Arts. 3 and 4). -/
def payment (s : Scheme) (cs : List PayClaim) (severance : Nat) : Nat :=
  let due := guaranteedPay cs s.limit + (if s.severanceCovered then severance else 0)
  match s.ceiling with
  | some c => min due c
  | none => due

/-- Art. 4(2), first subparagraph: a lawful guarantee period covers a full three-month span: the
claims of the three months from its first day are always met. -/
theorem period_meets_three_months (cs : List PayClaim) (r rf rt f t : Date)
    (h : (Limit.period rf rt f t).lawful r = true) :
    claimsIn cs f.toDays (f.addMonths 3).toDays ≤ guaranteedPay cs (.period rf rt f t) := by
  simp only [Limit.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact claimsIn_mono cs (Nat.le_refl _) h.1.2

/-- Art. 4(2): the claims of any span inside the guarantee period are met in full (no other
condition is needed). -/
theorem period_covers_span (cs : List PayClaim) (rf rt f t : Date) (a b : Nat)
    (ha : f.toDays ≤ a) (hb : b ≤ t.toDays) :
    claimsIn cs a b ≤ guaranteedPay cs (.period rf rt f t) :=
  claimsIn_mono cs ha hb

/-- Art. 4(2), third subparagraph: with a lawful limitation to the best weeks, the claims of any
choice of at most eight weeks of the reference period are met. -/
theorem bestWeeks_meets_any_eight (cs : List PayClaim) (r rf rt : Date) (n : Nat)
    (h : (Limit.bestWeeks rf rt n).lawful r = true) (m : List Bool)
    (hm : selCount m (weeklyClaims cs rf.toDays rt.toDays) ≤ 8) :
    selSum m (weeklyClaims cs rf.toDays rt.toDays) ≤ guaranteedPay cs (.bestWeeks rf rt n) := by
  simp only [Limit.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [guaranteedPay, bestSumFast_eq]
  exact selSum_le_bestSum _ _ _ (by omega)

/-- Art. 4(2), third subparagraph, is a real derogation: a lawful eight-week limitation can meet
less than a lawful three-month period. EUR 3 000 of pay is outstanding for each of January,
February and March 2026; the reference date is 1 April 2026. -/
theorem eightWeeks_below_three_months :
    let cs : List PayClaim :=
      [⟨(Date.mk 2026 1 1).toDays, (Date.mk 2026 2 1).toDays, 300000⟩,
       ⟨(Date.mk 2026 2 1).toDays, (Date.mk 2026 3 1).toDays, 300000⟩,
       ⟨(Date.mk 2026 3 1).toDays, (Date.mk 2026 4 1).toDays, 300000⟩]
    let r : Date := ⟨2026, 4, 1⟩
    (Limit.bestWeeks ⟨2024, 10, 1⟩ r 8).lawful r = true ∧
    (Limit.period ⟨2026, 1, 1⟩ r ⟨2026, 1, 1⟩ r).lawful r = true ∧
    guaranteedPay cs (.bestWeeks ⟨2024, 10, 1⟩ r 8) <
      guaranteedPay cs (.period ⟨2026, 1, 1⟩ r ⟨2026, 1, 1⟩ r) := by
  set_option maxRecDepth 100000 in decide

/-- Art. 4(1): a limited period never gives more than the unlimited guarantee. -/
theorem period_le_unlimited (cs : List PayClaim) (rf rt f t : Date) :
    guaranteedPay cs (.period rf rt f t) ≤ guaranteedPay cs .unlimited :=
  claimsIn_le_total cs _ _

/-- Art. 4(3): the payment never exceeds the ceiling. -/
theorem payment_le_ceiling (s : Scheme) (cs : List PayClaim) (sev c : Nat)
    (h : s.ceiling = some c) : payment s cs sev ≤ c := by
  simp only [payment, h]; exact Nat.min_le_right _ _

/-- Without a ceiling, the payment is the whole guaranteed amount. -/
theorem payment_no_ceiling (s : Scheme) (cs : List PayClaim) (sev : Nat) (h : s.ceiling = none) :
    payment s cs sev = guaranteedPay cs s.limit + (if s.severanceCovered then sev else 0) := by
  simp [payment, h]

/-- Art. 3, first paragraph: severance pay is only due where national law includes it. -/
theorem severance_not_covered (s : Scheme) (cs : List PayClaim) (sev : Nat)
    (h : s.severanceCovered = false) : payment s cs sev = payment s cs 0 := by
  simp [payment, h]

/-! ## Art. 5: organisation and financing of the guarantee institutions -/

/-- How the institution is financed (Art. 5(b)). -/
inductive Financing where
  /-- Employers contribute. -/
  | employerContributions
  /-- Financing fully covered by the public authorities. -/
  | fullyPublic
  /-- Neither: no employer contribution and only partial public funding. -/
  | other
  deriving DecidableEq, Repr

/-- A guarantee institution. -/
structure Institution where
  /-- Art. 5(a): assets independent of the employers' operating capital. -/
  assetsIndependent : Bool
  /-- Art. 5(a): assets inaccessible to proceedings for insolvency. -/
  assetsShielded : Bool
  financing : Financing
  /-- Art. 5(c): liability depends on whether the employer paid its contributions. -/
  liabilityDependsOnContributions : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the principles for the organisation, financing and operation. -/
def Institution.complies (i : Institution) : Bool :=
  i.assetsIndependent && i.assetsShielded && i.financing != .other &&
    !i.liabilityDependsOnContributions

/-- What the institution pays on an amount due, given whether the employer paid its
contributions. -/
def Institution.pays (i : Institution) (contributionsPaid : Bool) (due : Nat) : Nat :=
  if i.liabilityDependsOnContributions && !contributionsPaid then 0 else due

/-- Art. 5(c): in a compliant institution, an employer's failure to contribute never reduces the
payment. -/
theorem pays_independent (i : Institution) (h : i.complies = true) (due : Nat) :
    i.pays false due = i.pays true due := by
  simp only [Institution.complies, Bool.and_eq_true, Bool.not_eq_true'] at h
  simp [Institution.pays, h.2]

/-! ## Chapter III: social security, Arts. 6 to 8 -/

/-- Art. 6: contributions to statutory social security or supplementary pension schemes may be
taken out of the guarantee of Arts. 3 to 5. Returns the contributions met by the institution. -/
def contributionsGuaranteed (art6Option : Bool) (outstandingContributions : Nat) : Nat :=
  if art6Option then 0 else outstandingContributions

/-- A period for which compulsory statutory social security contributions were due from the
employer before the onset of insolvency. -/
structure ContributionPeriod where
  paidByEmployer : Bool
  /-- The employee's contribution was deducted at source from the pay. -/
  deductedAtSource : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the periods that must count for the employee's benefit entitlement: those paid, and
those unpaid where the employee's contribution was deducted at source. -/
def creditedPeriods (ps : List ContributionPeriod) : Nat :=
  (ps.filter fun p => p.paidByEmployer || p.deductedAtSource).length

/-- Art. 7: where the contributions were deducted at source, non-payment by the employer does not
reduce the entitlement. -/
theorem art7_deducted (ps : List ContributionPeriod) (h : ∀ p ∈ ps, p.deductedAtSource = true) :
    creditedPeriods ps = ps.length := by
  unfold creditedPeriods
  rw [List.filter_eq_self.mpr]
  intro p hp; simp [h p hp]

/-- Art. 7 does not require crediting a period that was neither paid nor deducted at source. -/
theorem art7_not_deducted :
    creditedPeriods [⟨false, false⟩, ⟨true, false⟩] = 1 := rfl

/-- Art. 8: an occupational or inter-occupational pension case on the employer's insolvency. -/
structure PensionCase where
  /-- Value of the accrued entitlement to old-age benefits (survivors' benefits included). -/
  accrued : Nat
  /-- Old-age benefits actually received under the scheme and its protection. -/
  received : Nat
  /-- State pension benefits: never taken into account (Hogan). -/
  statePension : Nat
  /-- The former employee's resources after the reduction. -/
  resources : Nat
  /-- The Eurostat at-risk-of-poverty threshold of the Member State (C-168/18). -/
  povertyThreshold : Nat
  /-- The scheme is underfunded at the date of insolvency (Hogan). -/
  underfunded : Bool
  /-- Because of its insolvency, the employer cannot make up the shortfall (Hogan). -/
  employerCannotMakeUp : Bool
  /-- The person had already left the undertaking at the onset of insolvency. -/
  formerEmployee : Bool
  deriving DecidableEq, Repr

/-- Art. 8 (Hogan, point 3): when the article applies. -/
def PensionCase.art8Applies (c : PensionCase) : Bool := c.underfunded && c.employerCannotMakeUp

/-- Art. 8: the minimum protection: at least half of the accrued entitlement (Hampshire), and no
reduction pushing the former employee below the poverty threshold (C-168/18). -/
def PensionCase.protectedEnough (c : PensionCase) : Bool :=
  !c.art8Applies ||
    (decide (c.accrued ≤ 2 * c.received) &&
      (decide (c.accrued ≤ c.received) || decide (c.povertyThreshold ≤ c.resources)))

/-- Robins: the protection need not be full; Hampshire: half of the entitlement can be enough. -/
theorem robins_half_enough :
    PensionCase.protectedEnough ⟨1000, 500, 0, 2000, 1500, true, true, false⟩ = true := rfl

/-- Hampshire: less than half is never enough. -/
theorem hampshire_below_half (c : PensionCase) (h : c.art8Applies = true)
    (hr : 2 * c.received < c.accrued) : c.protectedEnough = false := by
  simp [PensionCase.protectedEnough, h]; omega

/-- C-168/18: half is not enough where the reduction leaves the person below the threshold. -/
theorem poverty_half_not_enough :
    PensionCase.protectedEnough ⟨1000, 500, 0, 900, 1000, true, true, true⟩ = false := rfl

/-- Hogan: State pension benefits never change the assessment. -/
theorem statePension_irrelevant (c : PensionCase) (s : Nat) :
    { c with statePension := s }.protectedEnough = c.protectedEnough := rfl

/-- Art. 8 protects persons who had already left the undertaking in the same way. -/
theorem formerEmployee_irrelevant (c : PensionCase) (b : Bool) :
    { c with formerEmployee := b }.protectedEnough = c.protectedEnough := rfl

/-! ## Chapter IV: transnational situations, Arts. 9 and 10 -/

/-- The presence of an undertaking in another Member State (Holmqvist). -/
inductive Presence where
  /-- A stable economic presence featuring human resources (a branch is not needed). -/
  | stableWithStaff
  /-- Only deliveries or other occasional work by staff based elsewhere. -/
  | occasional
  deriving DecidableEq, Repr

/-- An undertaking: its seat and its presence in other Member States. -/
structure Undertaking where
  seat : MemberState
  presence : List (MemberState × Presence)
  deriving DecidableEq, Repr

/-- Art. 9(1): the undertaking has activities in at least two Member States. -/
def Undertaking.transnational (u : Undertaking) : Bool :=
  u.presence.any fun p => p.2 == .stableWithStaff && p.1 != u.seat

/-- Arts. 3, 9(1) and 2(4): the Member State whose guarantee institution meets the claims of an
employee who works or habitually works in `work`. A national extension (Art. 2(4)) binds only the
institution of the State that made it. -/
def competentState (u : Undertaking) (b : Basis) (work : MemberState) : Option MemberState :=
  let s := if u.transnational then work else u.seat
  match b with
  | .directive => some s
  | .nationalExtension m => if s == m then some m else none
  | .none => none

/-- Art. 9(2): the law governing the competent institution determines the extent of the rights. -/
def governingLaw (u : Undertaking) (b : Basis) (work : MemberState) : Option MemberState :=
  competentState u b work

/-- Art. 9(1): in a transnational case, the institution is that of the State of work. -/
theorem art9_state_of_work (u : Undertaking) (w : MemberState) (h : u.transnational = true) :
    competentState u .directive w = some w := by
  simp [competentState, h]

/-- Holmqvist: deliveries alone do not make the undertaking transnational, so the institution of
the seat stays competent. -/
theorem holmqvist (seat other w : MemberState) :
    competentState ⟨seat, [(other, .occasional)]⟩ .directive w = some seat := by
  simp [competentState, Undertaking.transnational]

/-- Art. 2(4), second subparagraph: a national extension creates no guarantee obligation for the
institution of another Member State. -/
theorem extension_binds_only_own_state (u : Undertaking) (m w : MemberState)
    (s : MemberState) (h : competentState u (.nationalExtension m) w = some s) : s = m := by
  unfold competentState at h
  by_cases hm : (if u.transnational = true then w else u.seat) = m
  · simp only [hm, beq_self_eq_true, ↓reduceIte, Option.some.injEq] at h
    exact h.symm
  · simp only [beq_iff_eq, hm, ↓reduceIte, reduceCtorEq] at h

/-- Art. 10(1): the information to be shared: from the State where the proceedings were requested
to the competent institution, when they differ. -/
def informationFlow (p : Proceedings) (u : Undertaking) (w : MemberState) :
    Option (MemberState × MemberState) :=
  match competentState u (basis p none) w with
  | some s => if s == p.requestedIn then none else some (p.requestedIn, s)
  | none => none

/-- Art. 10(2): contact details notified to the Commission and the other Member States, and made
publicly accessible by the Commission. -/
structure ContactNotification where
  toCommission : Bool
  toOtherMemberStates : Bool
  publishedByCommission : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2) is met. -/
def ContactNotification.complete (n : ContactNotification) : Bool :=
  n.toCommission && n.toOtherMemberStates && n.publishedByCommission

/-! ## Chapter V: general and final provisions, Arts. 11 to 18 -/

/-- Art. 11, first paragraph: more favourable national rules are always allowed. A national
payment complies if it meets the minimum computed under the Directive. -/
def meetsMinimum (national directiveMinimum : Nat) : Bool := directiveMinimum ≤ national

/-- Art. 11, second paragraph: a reduction of the level of protection cannot be justified by the
implementation of the Directive. -/
def changeAllowed (before after : Nat) (justifiedByImplementation : Bool) : Bool :=
  before ≤ after || !justifiedByImplementation

/-- Art. 11, second paragraph: a regression justified only by implementation is refused. -/
theorem no_regression (before after : Nat) (h : after < before) :
    changeAllowed before after true = false := by
  simp [changeAllowed]; omega

/-- Facts relevant to Art. 12. -/
structure AbuseFacts where
  /-- Art. 12(b): special links and common interests resulting in collusion. -/
  collusion : Bool
  /-- Art. 12(c): the employee, alone or with close relatives, owned an essential part of the
  undertaking. -/
  ownsEssentialPart : Bool
  /-- Art. 12(c): and had a considerable influence on its activities. -/
  considerableInfluence : Bool
  deriving DecidableEq, Repr

/-- The obligations that Art. 12 refers to. -/
inductive Obligation where
  /-- Liability of the guarantee institution, Art. 3, first paragraph. -/
  | art3
  /-- Guarantee obligation of Art. 7. -/
  | art7
  /-- Protection of pension rights, Art. 8. -/
  | art8
  deriving DecidableEq, Repr

/-- Art. 12(b) and (c): the Member State may refuse or reduce the obligation. -/
def mayRefuse (f : AbuseFacts) : Obligation → Bool
  | .art3 | .art7 => f.collusion || (f.ownsEssentialPart && f.considerableInfluence)
  | .art8 => false

/-- Art. 12(c) is conjunctive: ownership without considerable influence is not enough (compare
Walcher). -/
theorem art12c_needs_influence :
    mayRefuse ⟨false, true, false⟩ .art3 = false := rfl

/-- Art. 12(b) and (c) do not reach Art. 8. -/
theorem art12_not_art8 (f : AbuseFacts) : mayRefuse f .art8 = false := rfl

/-- Art. 12(a), Walcher: a Member State may deny the guarantee for pay arising after the date on
which a non-shareholder would have resigned, but may not presume, as a general rule, that this
happens before three months of arrears. -/
def walcherPresumptionLawful (presumedMonthsOfArrears : Nat) : Bool := 3 ≤ presumedMonthsOfArrears

/-- Art. 13: notification of the types of national insolvency proceedings and of amendments, and
publication by the Commission in the Official Journal. -/
structure ProceedingsNotification where
  toCommission : Bool
  toOtherMemberStates : Bool
  amendmentsNotified : Bool
  publishedInOJ : Bool
  deriving DecidableEq, Repr

/-- Art. 13 is met. -/
def ProceedingsNotification.complete (n : ProceedingsNotification) : Bool :=
  n.toCommission && n.toOtherMemberStates && n.amendmentsNotified && n.publishedInOJ

/-- Art. 14: the texts of the national provisions adopted in the field are communicated. -/
def art14Complied (adopted communicated : List String) : Bool :=
  adopted.all fun t => communicated.contains t

/-- Art. 15: the date of the Commission report. -/
def reportDate : Date := ⟨2010, 10, 8⟩

/-- Art. 15: the provisions the report covers ("11.2" is Art. 11, second paragraph, and "12c" is
Art. 12, point (c)). -/
def reportCovers : List String := ["1", "2", "3", "4", "9", "10", "11.2", "12c", "13", "14"]

/-- Publication of this Directive in the Official Journal (OJ L 283, 28.10.2008). -/
def publication : Date := ⟨2008, 10, 28⟩

/-- Art. 17: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 17: 17 November 2008. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2008, 11, 17⟩ := by decide

/-- Art. 16: Directive 80/987/EEC is repealed from the entry into force of this Directive
(see Assumptions). -/
def oldDirectiveInForce (d : Date) : Bool := d.toDays < entryIntoForce.toDays

/-- Art. 16 and Annex I, Part C: the dates kept for the repealed directives. -/
def annexIPartC : List (String × Date) :=
  [("80/987/EEC", ⟨1983, 10, 23⟩), ("87/164/EEC", ⟨1986, 1, 1⟩),
   ("2002/74/EC", ⟨2005, 10, 7⟩)]

/-- Art. 16, second paragraph, and Annex II: the article of this Directive that a reference to an
article of Directive 80/987/EEC is read as. Art. 11(1) and Art. 12 of 80/987 have no
counterpart. -/
def correlation : String → Option String
  | "1" => some "1" | "2" => some "2" | "3" => some "3" | "4" => some "4"
  | "5" => some "5" | "6" => some "6" | "7" => some "7" | "8" => some "8"
  | "8a" => some "9" | "8b" => some "10" | "9" => some "11" | "10" => some "12"
  | "10a" => some "13" | "11(2)" => some "14" | "13" => some "18"
  | _ => none

/-- Annex II: Art. 8a of 80/987 (Holmqvist) is Art. 9, and Art. 10 (Walcher) is Art. 12. -/
theorem correlation_cases : correlation "8a" = some "9" ∧ correlation "10" = some "12" :=
  ⟨rfl, rfl⟩

/-- Art. 18: the addressees. -/
inductive Addressee where
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 18: the Directive is addressed to the Member States. -/
def addressees : List Addressee := [.memberStates]

end EuLaw.Social.Insolvency
