import EuLawLean.Time.Reg1182_71

/-!
# Directive 2014/24/EU: minimum time limits (Arts. 27 to 31, 47 and 53)

Source: consolidated text 02014L0024-20260101 (CELLAR, 10 December 2026); none of these
articles has been amended. Recital 106: Regulation (EEC, Euratom) No 1182/71 applies to the
calculation of the time limits of the Directive, so the day on which the notice or invitation is
sent does not count, and a period ending on a Saturday, Sunday or public holiday ends on the next
working day (`EuLaw.Time.Reg1182_71`).

Minimum time limits in days, counted from the day the contract notice (or the invitation to
tender, or to confirm interest) was sent:

| Procedure | Requests to participate | Tenders |
|---|---|---|
| Open, Art. 27 | (none) | 35; 15 with a PIN (27(2)); 30 with electronic submission (27(4)); 15 in urgency (27(3)) |
| Restricted, Art. 28 | 30; 15 in urgency (28(6)(a)) | 30; 10 with a PIN (28(3)); 25 with electronic submission (28(5)); 10 in urgency (28(6)(b)); by agreement for sub-central authorities where the Member State allows it, otherwise 10 (28(4)) |
| Competitive procedure with negotiation, Art. 29 | as restricted (29(1): Art. 28(3) to (6) apply) | 30 for initial tenders, reductions as restricted |
| Competitive dialogue, Art. 30 | 30 | no minimum |
| Innovation partnership, Art. 31 | 30 | no minimum |

* Art. 27(4) and 28(5): the five-day reduction for electronic submission applies to the standard
  time limit (27(1), 28(2)) only, not to the PIN or urgency limits: the PIN and urgency limits
  are floors. Since 18 October 2018 electronic submission is the rule (Art. 22(1), Art. 90(2)),
  so 30 days for open procedures is the usual minimum.
* Art. 53(1): where procurement documents cannot be accessed electronically (Art. 22(1) second
  subparagraph, or confidentiality under Art. 21(2)), the time limit for tenders is prolonged by
  five days, except in duly substantiated urgency.
* Art. 47(1): time limits must take account of complexity "without prejudice to the minimum
  time limits"; Art. 47(2): where a site visit is needed, the time limits shall be longer than
  the minima; Art. 47(3) and Art. 53(2): additional information requested in good time must be
  supplied at least six days (four in urgency) before the deadline, failing which the deadline
  is extended.

Assumptions:
* An authority may use any reduction whose conditions are met, so the minimum is the smallest of
  the limits available. The PIN conditions (27(2)(a),(b), 28(3)(a),(b): PIN with the Annex V
  Part B section I information, sent 35 days to 12 months before the notice) are an input.
* Urgency must be "duly substantiated" (CJEU: the conditions are interpreted strictly); it is an
  input.
* A deadline is a calendar date at whose end tenders are due; it complies when it is not earlier
  than the end of the minimum period computed under Regulation 1182/71.
-/

namespace EuLaw.Procurement.TimeLimits

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- The procedures of Art. 26. (The negotiated procedure without prior publication, Art. 32,
    has no time limits.) -/
inductive Procedure where
  | openProcedure
  | restricted
  | competitiveNegotiation
  | competitiveDialogue
  | innovationPartnership
  deriving DecidableEq, Repr

/-- The two stages that may have a minimum time limit. -/
inductive Stage where
  | requests
  | tenders
  deriving DecidableEq, Repr

/-- Facts that allow shorter (or require longer) time limits. -/
structure Options where
  /-- A prior information notice meeting Art. 27(2) or 28(3) was published. -/
  pin : Bool := false
  /-- Tenders may be submitted by electronic means (Art. 22(1), (5), (6)). -/
  electronic : Bool := false
  /-- A state of urgency duly substantiated by the contracting authority. -/
  urgency : Bool := false
  /-- Art. 28(4): the Member State allows this sub-central authority to fix the time limit by
      mutual agreement with the selected candidates; `some d` if agreement was reached on `d`
      days, `none` if not. Only meaningful when `subCentralOption` is true. -/
  subCentralOption : Bool := false
  agreedDays : Option Nat := none
  /-- Art. 53(1): some procurement documents are not available electronically. -/
  documentsNotElectronic : Bool := false
  deriving Repr

/-- The minimum of a non-empty list given by its head and tail. -/
def minOf (x : Nat) (xs : List Nat) : Nat := xs.foldl min x

theorem minOf_le_head (x : Nat) (xs : List Nat) : minOf x xs ≤ x := by
  induction xs generalizing x with
  | nil => simp [minOf]
  | cons y ys ih =>
    simp only [minOf, List.foldl] at *
    exact Nat.le_trans (ih (min x y)) (Nat.min_le_left _ _)

theorem le_minOf (b x : Nat) (xs : List Nat) (hx : b ≤ x) (hxs : ∀ y ∈ xs, b ≤ y) :
    b ≤ minOf x xs := by
  induction xs generalizing x with
  | nil => simpa [minOf]
  | cons y ys ih =>
    simp only [minOf, List.foldl] at *
    apply ih
    · exact Nat.le_min.mpr ⟨hx, hxs y (by simp)⟩
    · intro z hz; exact hxs z (by simp [hz])

/-- Art. 53(1): five more days for tenders, except in urgency. -/
def docsExtra (o : Options) : Nat := if o.documentsNotElectronic then 5 else 0

/-- The time limits available for tenders in an open procedure (Art. 27), each with Art. 53(1)
    where applicable. -/
def openCandidates (o : Options) : Nat × List Nat :=
  (35 + docsExtra o,
    (if o.electronic then [30 + docsExtra o] else []) ++
    (if o.pin then [15 + docsExtra o] else []) ++
    (if o.urgency then [15] else []))

/-- Restricted procedure and competitive procedure with negotiation, tenders (Art. 28(2) to (6),
    Art. 29(1)). -/
def restrictedTenderCandidates (o : Options) : Nat × List Nat :=
  (30 + docsExtra o,
    (if o.electronic then [25 + docsExtra o] else []) ++
    (if o.pin then [10 + docsExtra o] else []) ++
    (if o.urgency then [10] else []) ++
    (if o.subCentralOption then [(o.agreedDays.getD 10) + docsExtra o] else []))

/-- The minimum time limit in days, or `none` if the Directive sets none for that stage. -/
def minDays (p : Procedure) (s : Stage) (o : Options) : Option Nat :=
  match p, s with
  | .openProcedure, .requests => none
  | .openProcedure, .tenders => some (minOf (openCandidates o).1 (openCandidates o).2)
  | .restricted, .requests | .competitiveNegotiation, .requests =>
    some (if o.urgency then 15 else 30)
  | .restricted, .tenders | .competitiveNegotiation, .tenders =>
    some (minOf (restrictedTenderCandidates o).1 (restrictedTenderCandidates o).2)
  | .competitiveDialogue, .requests | .innovationPartnership, .requests => some 30
  | .competitiveDialogue, .tenders | .innovationPartnership, .tenders => none

/-- The earliest compliant deadline (as a day number) for a time limit of `days` days running
    from the day `sent`: the end of the period under Regulation 1182/71. -/
def earliestDeadline (hol : List Date) (sent : Date) (days : Nat) : Nat :=
  periodEnd hol sent (.days days)

/-- The same, as a date. -/
def earliestDeadlineDate (hol : List Date) (sent : Date) (days : Nat) : Date :=
  Date.ofDays (earliestDeadline hol sent days)

/-- A deadline fixed by the authority complies with the minimum. -/
def compliant (hol : List Date) (p : Procedure) (s : Stage) (o : Options) (sent deadline : Date) :
    Bool :=
  match minDays p s o with
  | none => true
  | some d => decide (earliestDeadline hol sent d ≤ deadline.toDays)

/-- Art. 47(2): where a site visit is needed, the deadline must be later than the earliest
    deadline allowed by the minimum time limit. -/
def compliantSiteVisit (hol : List Date) (p : Procedure) (s : Stage) (o : Options)
    (sent deadline : Date) : Bool :=
  match minDays p s o with
  | none => true
  | some d => decide (earliestDeadline hol sent d < deadline.toDays)

/-- Art. 53(2), Art. 47(3)(a): the last day on which additional information may be supplied
    without extending the deadline: six days before it, four in urgency. -/
def lastInfoDay (o : Options) (deadline : Date) : Date :=
  Date.ofDays (deadline.toDays - (if o.urgency then 4 else 6))

/-! ## Theorems -/

theorem openCandidates_ge (o : Options) :
    15 ≤ (openCandidates o).1 ∧ ∀ y ∈ (openCandidates o).2, 15 ≤ y := by
  refine ⟨by simp [openCandidates]; omega, ?_⟩
  intro y hy
  simp only [openCandidates, List.mem_append] at hy
  rcases hy with (hy | hy) | hy <;> split at hy <;> simp at hy <;> omega

/-- Open procedure: the time limit for tenders is never below 15 days (Art. 27(2), (3)). -/
theorem open_ge_15 (o : Options) :
    ∃ d, minDays .openProcedure .tenders o = some d ∧ 15 ≤ d := by
  have := openCandidates_ge o
  exact ⟨_, rfl, le_minOf 15 _ _ this.1 this.2⟩

theorem restrictedTenderCandidates_ge (o : Options) (h : o.subCentralOption = false) :
    10 ≤ (restrictedTenderCandidates o).1 ∧ ∀ y ∈ (restrictedTenderCandidates o).2, 10 ≤ y := by
  refine ⟨by simp [restrictedTenderCandidates]; omega, ?_⟩
  intro y hy
  simp only [restrictedTenderCandidates, h, Bool.false_eq_true, ↓reduceIte, List.mem_append,
    List.not_mem_nil, or_false] at hy
  rcases hy with (hy | hy) | hy <;> (try split at hy) <;> (try simp at hy) <;> omega

/-- Restricted procedure and competitive procedure with negotiation: the time limit for tenders
    is never below 10 days, unless a sub-central authority agreed a shorter one with all
    candidates under Art. 28(4). -/
theorem restricted_tenders_ge_10 (p : Procedure) (o : Options)
    (hp : p = .restricted ∨ p = .competitiveNegotiation) (h : o.subCentralOption = false) :
    ∃ d, minDays p .tenders o = some d ∧ 10 ≤ d := by
  have := restrictedTenderCandidates_ge o h
  rcases hp with rfl | rfl <;> exact ⟨_, rfl, le_minOf 10 _ _ this.1 this.2⟩

/-- Under Art. 28(4) without agreement, the floor of 10 days still applies. -/
theorem restricted_tenders_noAgreement (p : Procedure) (o : Options)
    (hp : p = .restricted ∨ p = .competitiveNegotiation) (h : o.agreedDays = none) :
    ∃ d, minDays p .tenders o = some d ∧ 10 ≤ d := by
  have hc : 10 ≤ (restrictedTenderCandidates o).1 ∧
      ∀ y ∈ (restrictedTenderCandidates o).2, 10 ≤ y := by
    refine ⟨by simp [restrictedTenderCandidates]; omega, ?_⟩
    intro y hy
    simp only [restrictedTenderCandidates, h, List.mem_append] at hy
    rcases hy with ((hy | hy) | hy) | hy <;> (try split at hy) <;> (try simp at hy) <;> omega
  rcases hp with rfl | rfl <;> exact ⟨_, rfl, le_minOf 10 _ _ hc.1 hc.2⟩

/-- Requests to participate: never less than 15 days, in any procedure that has them. -/
theorem requests_ge_15 (p : Procedure) (o : Options) (d : Nat)
    (h : minDays p .requests o = some d) : 15 ≤ d := by
  cases p <;> simp [minDays] at h <;> (try split at h) <;> omega

/-- The minimum never exceeds the standard limit (plus Art. 53(1)): the options only ever
    shorten the time limits of Arts. 27 and 28. -/
theorem open_le_standard (o : Options) (d : Nat) (h : minDays .openProcedure .tenders o = some d) :
    d ≤ 35 + docsExtra o := by
  simp [minDays] at h; rw [← h]; exact minOf_le_head _ _

theorem restricted_le_standard (o : Options) (d : Nat)
    (h : minDays .restricted .tenders o = some d) : d ≤ 30 + docsExtra o := by
  simp [minDays] at h; rw [← h]; exact minOf_le_head _ _

/-- Without any option, the standard limits apply: 35 days (open), 30 + 30 days (restricted). -/
theorem standard_limits :
    minDays .openProcedure .tenders {} = some 35 ∧
    minDays .restricted .requests {} = some 30 ∧
    minDays .restricted .tenders {} = some 30 := by decide

/-- A compliant deadline is at least the minimum number of days after the notice was sent. -/
theorem compliant_ge (hol : List Date) (p : Procedure) (s : Stage) (o : Options)
    (sent deadline : Date) (d : Nat) (hd : minDays p s o = some d)
    (h : compliant hol p s o sent deadline = true) : sent.toDays + d ≤ deadline.toDays := by
  simp only [compliant, hd, decide_eq_true_eq] at h
  exact Nat.le_trans (days_le_periodEnd hol sent d) h

/-- The earliest deadline is always a working day (Art. 3(4) of Regulation 1182/71). -/
theorem earliestDeadline_working (hol : List Date) (sent : Date) (d : Nat) :
    isWorkingDay hol (earliestDeadline hol sent d) = true :=
  periodEnd_isWorking hol sent (.days d)

/-- A longer minimum never gives an earlier deadline. -/
theorem earliestDeadline_mono (hol : List Date) (sent : Date) {m n : Nat} (h : m ≤ n) :
    earliestDeadline hol sent m ≤ earliestDeadline hol sent n := by
  unfold earliestDeadline periodEnd
  have hl : nextWorkingDay hol (Period.lastDay sent (.days m)) ≤
      nextWorkingDay hol (Period.lastDay sent (.days n)) :=
    nextWorkingDay_mono hol (by simp [Period.lastDay]; omega)
  simp only [Period.twoDaysOrMore]
  by_cases hm : m ≥ 2 <;> by_cases hn : n ≥ 2 <;> simp [hm, hn] <;> omega

/-- Shorter time limits through a PIN, electronic submission or urgency can only bring the
    earliest deadline forward, never push it back. -/
theorem open_deadline_le_standard (hol : List Date) (sent : Date) (o : Options) (d : Nat)
    (h : minDays .openProcedure .tenders o = some d) :
    earliestDeadline hol sent d ≤ earliestDeadline hol sent (35 + docsExtra o) :=
  earliestDeadline_mono hol sent (open_le_standard o d h)

/-! ## Tests -/

/-- Christmas and New Year holidays in 2026-2027 (25, 26 December, 1 January, as in many Member
    States). -/
def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- Open procedure, notice sent Thursday 10 December 2026, electronic submission: 30 days end on
-- Saturday 9 January 2027, so the earliest deadline is Monday 11 January 2027.
#guard minDays .openProcedure .tenders { electronic := true } == some 30
#guard earliestDeadlineDate christmas2026 ⟨2026, 12, 10⟩ 30 == ⟨2027, 1, 11⟩
-- With a PIN published in June 2026: 15 days, Friday 25 December (holiday), Saturday, Sunday:
-- Monday 28 December 2026.
#guard minDays .openProcedure .tenders { pin := true, electronic := true } == some 15
#guard earliestDeadlineDate christmas2026 ⟨2026, 12, 10⟩ 15 == ⟨2026, 12, 28⟩
-- Electronic reduction does not stack on the PIN limit.
#guard minDays .openProcedure .tenders { pin := true, electronic := true } != some 10
-- Documents not available electronically: 35 + 5 = 40 days.
#guard minDays .openProcedure .tenders { documentsNotElectronic := true } == some 40
-- Urgency: 15 days, and Art. 53(1) prolongation does not apply.
#guard minDays .openProcedure .tenders { urgency := true, documentsNotElectronic := true } == some 15
-- Restricted procedure: requests by 30 days after 10 December 2026: Saturday 9 January 2027,
-- so Monday 11 January; then invitations sent 1 February 2027, electronic tenders 25 days:
-- Friday 26 February 2027.
#guard minDays .restricted .requests {} == some 30
#guard minDays .restricted .tenders { electronic := true } == some 25
#guard earliestDeadlineDate [] ⟨2027, 2, 1⟩ 25 == ⟨2027, 2, 26⟩
-- Urgency in a restricted procedure: 15 + 10 days.
#guard minDays .restricted .requests { urgency := true } == some 15
#guard minDays .restricted .tenders { urgency := true } == some 10
-- Art. 28(4): a sub-central authority agreeing 7 days with all candidates; without agreement 10.
#guard minDays .restricted .tenders { subCentralOption := true, agreedDays := some 7 } == some 7
#guard minDays .restricted .tenders { subCentralOption := true } == some 10
-- Competitive procedure with negotiation follows the restricted procedure.
#guard minDays .competitiveNegotiation .tenders { pin := true } == some 10
-- Competitive dialogue: 30 days for requests, no minimum for tenders.
#guard minDays .competitiveDialogue .tenders {} == none
-- A deadline of Friday 8 January 2027 for a 30-day open procedure from 10 December 2026 is too
-- early; Monday 11 January is fine.
#guard !compliant christmas2026 .openProcedure .tenders { electronic := true }
  ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩
#guard compliant christmas2026 .openProcedure .tenders { electronic := true }
  ⟨2026, 12, 10⟩ ⟨2027, 1, 11⟩
-- Art. 47(2): with a site visit, 11 January is no longer enough; 12 January is.
#guard !compliantSiteVisit christmas2026 .openProcedure .tenders { electronic := true }
  ⟨2026, 12, 10⟩ ⟨2027, 1, 11⟩
#guard compliantSiteVisit christmas2026 .openProcedure .tenders { electronic := true }
  ⟨2026, 12, 10⟩ ⟨2027, 1, 12⟩
-- Art. 53(2): with a deadline of 11 January 2027, answers are due by 5 January 2027.
#guard lastInfoDay {} ⟨2027, 1, 11⟩ == ⟨2027, 1, 5⟩

end EuLaw.Procurement.TimeLimits
