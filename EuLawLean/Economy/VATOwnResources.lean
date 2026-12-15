import EuLawLean.Time.Reg1182_71
import EuLawLean.Tax.VAT.Basic

/-!
# VAT-based own resource: Council Regulation (EEC, Euratom) No 1553/89

Council Regulation (EEC, Euratom) No 1553/89 of 29 May 1989 on the definitive uniform
arrangements for the collection of own resources accruing from value added tax, OJ L 155,
7.6.1989, p. 9, ELI <http://data.europa.eu/eli/reg/1989/1553/oj>.

Version used: consolidated text 01989R1553-20210101, retrieved from CELLAR on 11 December 2026.
It includes all three amending acts recorded by CELLAR: Regulation (EC, Euratom) No 1026/1999
(M1), Regulation (EC) No 807/2003 (M2, comitology) and Regulation (EU, Euratom) 2021/769 (M3).
Regulation 2021/769 is dated 30 April 2021, after the date of the consolidated version, but the
consolidated text already contains it (marked M3): it rewrote Arts. 1 to 4, 7, 9 to 13 and 13a
and deleted Arts. 5 and 6. CELLAR records no later amendment. Pending proposals were not
checked against their text; none is modelled.

Since 2021/769, Arts. 5 and 6 are deleted: the former compensations for exemptions and
derogations, and the yearly computation of the weighted average rate, are gone. The base is
now the net VAT receipts, corrected under Art. 3(2), divided by a frozen rate, the 2016
percentage of each Member State (Art. 4(3)).

## Units

Amounts are natural numbers of euro cents (signed `Int` where a correction can go either way).
Rates are in millionths, that is a percentage with four decimals (Art. 4(4)) times 10 000:
15.1234 % is `151234` and 100 % is `1000000`. Divisions round down.

## Checked figures and rules

* Art. 1 and Art. 3(3): the resource is the uniform call rate of point (b) of Art. 2(1) of
  Decision (EU, Euratom) 2020/2053 applied to the base. That Decision was not read in this run:
  the call rate is a parameter, and the capping of the base, which the Decision governs, is not
  modelled.
* Art. 2: the base derives from the taxable transactions of Art. 2 of Directive 2006/112/EC.
* Art. 3(1): base = corrected total net VAT receipts / definitive multi-annual weighted
  average rate.
* Art. 3(2): corrections (a) for territories of Art. 6 of Directive 2006/112, (b) for places of
  Art. 7 of that Directive only insofar as the Member State proves the transfer of the revenue,
  (c) for infringements of the Directive.
* Art. 4(1): calendar years; Art. 4(3): the rate is the percentage computed for financial year
  2016 under the pre-2021 rules; Art. 4(4): four decimals; Art. 4(5)-(7): definitive only when
  inspected and free of notified outstanding points, otherwise provisional; once resolved, the
  resolved rate is definitive from financial year 2021 onwards; Art. 4(8): the difference goes
  to the yearly balance exercise of Art. 10b(5) of Regulation 609/2014.
* Art. 7(1): statement of the base for year N by 31 July of N + 1; Art. 7(4), (5): one
  extension, at most two months, on a written reasoned request for exceptional circumstances
  beyond the Member State's control; Art. 7(2), (3): content of the statement.
* Art. 8: estimate of the base for the following financial year by 15 April.
* Art. 9(1): corrections by agreement, otherwise by a Commission letter (a "measure" under
  Art. 12(2)(c) of Regulation 609/2014); Art. 9(1a): review request within two months of
  receipt of the letter, Commission decision within three months of receipt of the request,
  no suspensive effect of the request or of an action for annulment; Art. 9(2): no correction
  after 31 July of the fourth year following the financial year concerned, unless it concerns
  points previously notified by the Commission or by the Member State.
* Art. 10(1): proposed solutions by 30 April, forwarded by the Commission by 31 May;
  Art. 10(2): implementing acts within 60 days after the committee opinion (advisory
  procedure).
* Art. 11: corrections after inspections follow Art. 9; the Commission assesses corrections
  resolving notified points on the rate.
* Art. 12(3): a report every five years, the first by 31 December 2025; Art. 13a: report on
  the functioning of the system by 1 January 2025.
* Art. 13: ACOR/VAT; Art. 13(2) advisory procedure (Art. 4 of Regulation 182/2011), Art. 13(3)
  examination procedure (Art. 5).
* Art. 14: entry into force on the day after publication (8 June 1989), application from
  1 January 1989; statements for years before 1989 stay under Regulation 2892/77.

## Case law

* C-276/97 Commission v France (12 September 2000), paras. 64 to 69 and operative part (read in
  this run): Art. 9(2), then worded "after 31 July of the fourth year following the financial
  year concerned" as now, does not apply directly to infringement proceedings, but legal
  certainty justifies applying it by analogy; an action brought on 30 July 1997 allowed
  retrospective payment of VAT own resources only from the 1993 budgetary year
  (`firstRecoverableYear`). The judgments C-358/97 and C-359/97 of the same day contain the same
  reasoning.

## Assumptions

* Art. 3(2)(a) is a signed adjustment (the text does not say in which direction it runs);
  (b) is a deduction, only where the transfer is proved; (c) is an addition ("amounts due").
* A negative corrected total gives a base of zero.
* Art. 9(2): "previously notified" is read as notified on or before 31 July of the fourth
  year; the fixed dates of Arts. 7, 8, 9(2) and 10 are not moved to the next working day,
  whereas the periods of Art. 9(1a) and 10(2) follow Regulation 1182/71 (`periodEnd`).
* Art. 7(5): a two-month extension of 31 July ends on 30 September, by month counting as in
  Art. 3(2)(c) of Regulation 1182/71 (`Date.addMonths`).
* Art. 9(1a): once the Commission has decided on the review, the amount it decides replaces the
  amount of the letter.
-/

namespace EuLaw.Economy.VATOwnResources

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Tax.VAT (MemberState)

/-! ## Arts. 2 and 3: the base -/

/-- Art. 3(2): the corrections to the total net VAT receipts of a Member State. -/
structure Corrections where
  /-- Art. 3(2)(a): amounts from territories of Art. 6 of Directive 2006/112 treated as
  originating in or destined for the Member State (signed). -/
  art6Territories : Int
  /-- Art. 3(2)(b): amounts from transactions with a place of Art. 7 of Directive 2006/112. -/
  art7Places : Nat
  /-- Art. 3(2)(b): whether the Member State proves that the revenue was transferred there. -/
  transferProved : Bool
  /-- Art. 3(2)(c): amounts due following corrections for infringements of the Directive. -/
  infringements : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2): no correction at all. -/
def Corrections.none : Corrections := ⟨0, 0, false, 0⟩

/-- Art. 3(2)(b): the deduction for a place of Art. 7 of Directive 2006/112, only insofar as
    the Member State proves that the revenue was transferred to that place. -/
def art7Deduction (c : Corrections) : Nat :=
  if c.transferProved then c.art7Places else 0

/-- Art. 3(1), (2): the total net VAT receipts of the year, corrected. -/
def correctedReceipts (net : Nat) (c : Corrections) : Int :=
  (net : Int) + c.art6Territories - (art7Deduction c : Int) + (c.infringements : Int)

/-- Art. 3(1): the base, corrected receipts divided by the definitive multi-annual weighted
    average rate (`rate` in millionths, Art. 4(4)); rounded down, zero if negative. -/
def base (net : Nat) (c : Corrections) (rate : Nat) : Nat :=
  (correctedReceipts net c).toNat * 1000000 / rate

/-- Art. 1 and Art. 3(3): the VAT-based own resource, the base times the uniform call rate of
    Art. 2(1)(b) of Decision 2020/2053 (a parameter, in millionths). -/
def ownResource (b callRate : Nat) : Nat :=
  b * callRate / 1000000

/-- Art. 3(2)(b): without proof of the transfer, the amounts of a place of Art. 7 are not
    deducted. -/
theorem art7_needs_proof (net : Nat) (c : Corrections) (h : c.transferProved = false) :
    correctedReceipts net c = (net : Int) + c.art6Territories + (c.infringements : Int) := by
  unfold correctedReceipts art7Deduction
  simp [h]

/-- Helper for Art. 3(1): corrected receipts grow with net receipts. -/
theorem correctedReceipts_mono {n₁ n₂ : Nat} (c : Corrections) (h : n₁ ≤ n₂) :
    correctedReceipts n₁ c ≤ correctedReceipts n₂ c := by
  unfold correctedReceipts
  omega

/-- Art. 3(1): the base never falls when net VAT receipts rise. -/
theorem base_mono_receipts {n₁ n₂ : Nat} (c : Corrections) (rate : Nat) (h : n₁ ≤ n₂) :
    base n₁ c rate ≤ base n₂ c rate := by
  unfold base
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  have := correctedReceipts_mono c h
  omega

/-- Art. 3(1): a higher weighted average rate gives a lower (or equal) base. -/
theorem base_antitone_rate (net : Nat) (c : Corrections) {r₁ r₂ : Nat} (hpos : 0 < r₁)
    (h : r₁ ≤ r₂) : base net c r₂ ≤ base net c r₁ := by
  unfold base
  exact Nat.div_le_div_left h hpos

/-- Art. 3(1): the base times the rate never exceeds the corrected receipts (in millionths). -/
theorem base_mul_rate_le (net : Nat) (c : Corrections) (rate : Nat) :
    base net c rate * rate ≤ (correctedReceipts net c).toNat * 1000000 := by
  unfold base
  exact Nat.div_mul_le_self _ _

/-- Art. 3(3): with a call rate of at most 100 %, the resource never exceeds the base. -/
theorem ownResource_le_base (b callRate : Nat) (h : callRate ≤ 1000000) :
    ownResource b callRate ≤ b := by
  unfold ownResource
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 1000000 b]
  exact Nat.mul_le_mul_left b h

/-- Art. 3(3): the resource grows with the base. -/
theorem ownResource_mono {b₁ b₂ : Nat} (callRate : Nat) (h : b₁ ≤ b₂) :
    ownResource b₁ callRate ≤ ownResource b₂ callRate := by
  unfold ownResource
  exact Nat.div_le_div_right (Nat.mul_le_mul_right callRate h)

/-- Art. 3(3), counterexample to strict monotonicity: because of rounding, higher receipts do
    not always raise the resource (rate 15.1234 %, call rate 0.3 %, a hypothetical value). -/
theorem ownResource_not_strict :
    ownResource (base 1 Corrections.none 151234) 3000 =
      ownResource (base 2 Corrections.none 151234) 3000 := by
  decide

/-! ## Art. 4: the definitive multi-annual weighted average rate -/

/-- Art. 4(3): the reference financial year of the frozen rate. -/
def referenceYear : Nat := 2016

/-- Art. 4(5), (6): a rate is definitive or, while notified points are outstanding,
    provisional. -/
inductive RateStatus where
  | definitive
  | provisional
  deriving DecidableEq, Repr

/-- Art. 4(3)-(6): the weighted average rate of a Member State, in millionths (four decimals,
    Art. 4(4)), with its inspection state. -/
structure WeightedRate where
  /-- The percentage computed for financial year 2016, times 10 000. -/
  millionths : Nat
  /-- Art. 4(5): the rate has been inspected. -/
  inspected : Bool
  /-- Art. 4(5), (6): notifications on outstanding points under Art. 9(2) remain. -/
  outstandingPoints : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5), (6): definitive only when inspected and free of notified outstanding points. -/
def WeightedRate.status (w : WeightedRate) : RateStatus :=
  if w.inspected && !w.outstandingPoints then .definitive else .provisional

/-- Art. 4(7) and Art. 11(2): once the notified points are resolved, the resulting percentage
    replaces the provisional rate and becomes definitive. -/
def WeightedRate.resolve (resolved : Nat) : WeightedRate :=
  ⟨resolved, true, false⟩

/-- Art. 4(7): the resolved rate is definitive. -/
theorem resolve_definitive (r : Nat) : (WeightedRate.resolve r).status = .definitive := rfl

/-- Art. 4(6): a rate with notified outstanding points is provisional. -/
theorem outstanding_provisional (w : WeightedRate) (h : w.outstandingPoints = true) :
    w.status = .provisional := by
  simp [WeightedRate.status, h]

/-- Art. 4(7): the resolved rate is definitive from financial year 2021 onwards. -/
def resolvedRateApplies (fy : Nat) : Bool := decide (2021 ≤ fy)

/-- Art. 4(8): the budgetary effect, for a year from 2021, of replacing the provisional rate by
    the definitive one, settled in the yearly balance exercise (Art. 10b(5) of Regulation
    609/2014); positive means the Member State owes more. -/
def yearlyBalance (fy net : Nat) (c : Corrections) (callRate provisional definitive : Nat) :
    Int :=
  if resolvedRateApplies fy then
    (ownResource (base net c definitive) callRate : Int) -
      (ownResource (base net c provisional) callRate : Int)
  else 0

/-- Art. 4(8): a definitive rate higher than the provisional one never makes the Member State
    owe more. -/
theorem yearlyBalance_nonpos (fy net : Nat) (c : Corrections) (callRate : Nat)
    {p d : Nat} (hp : 0 < p) (h : p ≤ d) : yearlyBalance fy net c callRate p d ≤ 0 := by
  unfold yearlyBalance
  have := ownResource_mono callRate (base_antitone_rate net c hp h)
  split <;> omega

/-- Art. 4(7): no balance for financial years before 2021. -/
theorem yearlyBalance_before_2021 (fy net : Nat) (c : Corrections) (callRate p d : Nat)
    (h : fy < 2021) : yearlyBalance fy net c callRate p d = 0 := by
  unfold yearlyBalance resolvedRateApplies
  have : ¬ 2021 ≤ fy := by omega
  simp [this]

/-! ## Arts. 7 and 8: statement and estimate -/

/-- Art. 7(1), (2), (3): the statement of the base of a Member State for a calendar year. -/
structure Statement where
  /-- The Member State. -/
  memberState : MemberState
  /-- Art. 4(1): the calendar year concerned. -/
  year : Nat
  /-- Art. 3(1): total net VAT receipts collected that year, in cents. -/
  netReceipts : Nat
  /-- Art. 3(2): corrections. -/
  corrections : Corrections
  /-- Art. 4: the weighted average rate. -/
  rate : WeightedRate
  /-- Art. 7(2): all the data needed for the inspections of Art. 2(4) of Regulation 2021/768. -/
  allInspectionData : Bool
  /-- Art. 7(3): the most recent data available. -/
  mostRecentData : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the base declared in a statement. -/
def Statement.base (s : Statement) : Nat :=
  VATOwnResources.base s.netReceipts s.corrections s.rate.millionths

/-- Art. 7(1): the statement for year `fy` is due by 31 July of the following year. -/
def statementDeadline (fy : Nat) : Date := ⟨fy + 1, 7, 31⟩

/-- Art. 7(4): a request for extension, made in writing and setting out the exceptional
    circumstances beyond the Member State's control. -/
structure ExtensionRequest where
  /-- Exceptional circumstances beyond its control make the calculation impossible. -/
  exceptionalBeyondControl : Bool
  /-- The request is in writing. -/
  inWriting : Bool
  /-- The request sets out the reasons. -/
  reasonsGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 7(4): the request is admissible. -/
def ExtensionRequest.admissible (r : ExtensionRequest) : Bool :=
  r.exceptionalBeyondControl && r.inWriting && r.reasonsGiven

/-- Art. 7(5): the deadline after a single extension of `months` granted by the Commission,
    capped at two months; nothing if no admissible request. -/
def extendedDeadline (fy : Nat) (req : Option ExtensionRequest) (months : Nat) : Date :=
  match req with
  | some r => if r.admissible then (statementDeadline fy).addMonths (min months 2)
              else statementDeadline fy
  | none => statementDeadline fy

/-- Art. 7(1), (2), (3), (5): the statement is sent in time and has the required content. -/
def statementCompliant (s : Statement) (sent : Date) (req : Option ExtensionRequest)
    (months : Nat) : Bool :=
  decide (sent.toDays ≤ (extendedDeadline s.year req months).toDays) &&
    s.allInspectionData && s.mostRecentData

/-- Art. 8: the estimate of the base for financial year `fy` is due by 15 April of the year
    before. -/
def estimateDeadline (fy : Nat) : Date := ⟨fy - 1, 4, 15⟩

/-- Helper for Arts. 7 and 9(2): 31 July of a year is a valid date. -/
theorem july31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 7, 31⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Helper for Art. 8: 15 April of a year is a valid date. -/
theorem april15_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 4, 15⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩ <;> simp [daysInMonth]

/-- Art. 7(5): an extension never brings the deadline forward. -/
theorem statementDeadline_le_extended (fy : Nat) (req : Option ExtensionRequest) (m : Nat) :
    (statementDeadline fy).toDays ≤ (extendedDeadline fy req m).toDays := by
  unfold extendedDeadline
  split
  · split
    · exact Date.toDays_le_addMonths (july31_valid (fy + 1) (by omega)) _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 7(4): without an admissible request, there is no extension. -/
theorem no_extension_without_request (fy m : Nat) :
    extendedDeadline fy none m = statementDeadline fy := rfl

/-- Arts. 7(1) and 8: the estimate for a financial year falls due before the statement for the
    same year. -/
theorem estimate_before_statement (fy : Nat) (h : 2 ≤ fy) :
    (estimateDeadline fy).toDays < (statementDeadline fy).toDays := by
  apply Date.toDays_lt_of_key_lt (april15_valid (fy - 1) (by omega))
    (july31_valid (fy + 1) (by omega))
  simp only [Date.key]
  omega

/-! ## Art. 9: corrections and the time bar -/

/-- Art. 9(1): a correction is made by agreement or, failing it, by a Commission letter, which is
    a "measure" under Art. 12(2)(c) of Regulation 609/2014. -/
inductive CorrectionRoute where
  | agreement
  | commissionLetter
  deriving DecidableEq, Repr

/-- Art. 9(1): the route of a correction, depending on whether the Member State agrees. -/
def correctionRoute (agreed : Bool) : CorrectionRoute :=
  if agreed then .agreement else .commissionLetter

/-- Art. 9(2): 31 July of the fourth year following the financial year concerned. -/
def correctionBar (fy : Nat) : Date := ⟨fy + 4, 7, 31⟩

/-- Art. 9(2): a point notified by the Commission or the Member State on or before the bar. -/
def notifiedInTime (fy : Nat) : Option Date → Bool
  | none => false
  | some n => decide (n.toDays ≤ (correctionBar fy).toDays)

/-- Art. 9(2): a correction to the statement for `fy` may be made on `d` if `d` is not after
    the bar, or if it concerns a point notified in time. -/
def correctionAllowed (fy : Nat) (d : Date) (notified : Option Date) : Bool :=
  decide (d.toDays ≤ (correctionBar fy).toDays) || notifiedInTime fy notified

/-- Helper for Art. 9(2): the bar is a valid date. -/
theorem correctionBar_valid (fy : Nat) : (correctionBar fy).Valid :=
  july31_valid (fy + 4) (by omega)

/-- Art. 9(2): a statement more than four years old (any date from 1 January of the fifth year
    following the financial year) can no longer be corrected unless a point was notified. -/
theorem time_barred {fy : Nat} {d : Date} (hd : d.Valid) (h : fy + 5 ≤ d.year) :
    correctionAllowed fy d none = false := by
  have hlt : (correctionBar fy).toDays < d.toDays := by
    apply Date.toDays_lt_of_key_lt (correctionBar_valid fy) hd
    obtain ⟨_, h2, _, h4, _⟩ := hd
    simp only [Date.key, correctionBar]
    omega
  simp [correctionAllowed, notifiedInTime]
  omega

/-- Art. 9(2): already from 1 August of the fourth year, an unnotified point is time-barred. -/
theorem time_barred_from_august {fy : Nat} {d : Date} (hd : d.Valid) (hy : d.year = fy + 4)
    (hm : 8 ≤ d.month) : correctionAllowed fy d none = false := by
  have hlt : (correctionBar fy).toDays < d.toDays := by
    apply Date.toDays_lt_of_key_lt (correctionBar_valid fy) hd
    simp only [Date.key, correctionBar]
    omega
  simp [correctionAllowed, notifiedInTime]
  omega

/-- Art. 9(2): a point notified in time can be corrected at any later date. -/
theorem notified_always_correctable (fy : Nat) (d n : Date)
    (h : n.toDays ≤ (correctionBar fy).toDays) : correctionAllowed fy d (some n) = true := by
  simp [correctionAllowed, notifiedInTime, h]

/-- Art. 9(2): what may be corrected at a later date may be corrected at an earlier one. -/
theorem correctionAllowed_antitone {fy : Nat} {d₁ d₂ : Date} (n : Option Date)
    (h : d₁.toDays ≤ d₂.toDays) (h2 : correctionAllowed fy d₂ n = true) :
    correctionAllowed fy d₁ n = true := by
  unfold correctionAllowed at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  rcases h2 with h2 | h2
  · exact Or.inl (Nat.le_trans h h2)
  · exact Or.inr h2

/-- Art. 9(2): the bar of a later financial year is later. -/
theorem correctionBar_mono {f₁ f₂ : Nat} (h : f₁ ≤ f₂) :
    (correctionBar f₁).toDays ≤ (correctionBar f₂).toDays := by
  apply Date.toDays_le_of_key_le (correctionBar_valid f₁) (correctionBar_valid f₂)
  simp only [Date.key, correctionBar]
  omega

/-- Art. 9(2) applied by analogy to infringement proceedings (C-276/97, paras. 67 to 69): the
    first financial year for which VAT own resources can still be claimed on `action`. -/
def firstRecoverableYear (action : Date) : Nat :=
  if action.month ≤ 7 then action.year - 4 else action.year - 3

/-- Art. 9(2) and C-276/97: `firstRecoverableYear` is exactly the first financial year whose
    statement is not time-barred on the date of the action. -/
theorem firstRecoverableYear_spec {a : Date} (ha : a.Valid) (hy : 4 ≤ a.year) (fy : Nat) :
    correctionAllowed fy a none = true ↔ firstRecoverableYear a ≤ fy := by
  have hb := correctionBar_valid fy
  have hdm := daysInMonth_le a.year a.month
  have hv := ha
  obtain ⟨_, h2, h3, h4, h5⟩ := hv
  simp only [correctionAllowed, notifiedInTime, Bool.or_false, decide_eq_true_eq]
  constructor
  · intro h
    have hk := Date.key_le_of_toDays_le ha hb h
    simp only [Date.key, correctionBar] at hk
    unfold firstRecoverableYear
    split <;> omega
  · intro h
    apply Date.toDays_le_of_key_le ha hb
    simp only [Date.key, correctionBar]
    unfold firstRecoverableYear at h
    split at h <;> omega

/-- Art. 9(1a): the time limit for the Member State's request for review, two months from
    receipt of the Commission letter (day number, Regulation 1182/71). -/
def reviewRequestDeadline (hol : List Date) (letterReceived : Date) : Nat :=
  periodEnd hol letterReceived (.months 2)

/-- Art. 9(1a): the time limit for the Commission's review decision, three months from receipt
    of the request (day number, Regulation 1182/71). -/
def reviewDecisionDeadline (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 3)

/-- Art. 9(1a): a request for review is admissible if made within two months of receipt of the
    letter. -/
def reviewRequestTimely (hol : List Date) (letterReceived request : Date) : Bool :=
  decide (request.toDays ≤ reviewRequestDeadline hol letterReceived)

/-- Art. 9(1a): the review deadline never falls before the letter is received. -/
theorem letter_le_reviewRequestDeadline (hol : List Date) {l : Date} (hl : l.Valid) :
    l.toDays ≤ reviewRequestDeadline hol l :=
  Nat.le_trans (Date.toDays_le_addMonths hl 2) (lastDay_le_periodEnd hol l (.months 2))

/-- Art. 9(1a): the state of the review procedure. -/
inductive ReviewState where
  | noRequest
  | pending
  | decided (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 9(1a), second subparagraph: the amount to make available; neither the request nor an
    action for annulment (`_annulment`) suspends the obligation. -/
def amountToMakeAvailable (letterAmount : Nat) (s : ReviewState) (_annulment : Bool) : Nat :=
  match s with
  | .decided a => a
  | _ => letterAmount

/-- Art. 9(1a): a pending review does not suspend payment of the corrected amount. -/
theorem review_not_suspensive (x : Nat) (b : Bool) :
    amountToMakeAvailable x .pending b = x := rfl

/-- Art. 9(1a): an action for annulment does not suspend payment either. -/
theorem annulment_not_suspensive (x : Nat) (s : ReviewState) :
    amountToMakeAvailable x s true = amountToMakeAvailable x s false := rfl

/-! ## Arts. 10 to 14 -/

/-- Art. 10(1): Member States' proposed solutions for Art. 3(2)(a), (b), due by 30 April. -/
def solutionsDeadline (y : Nat) : Date := ⟨y, 4, 30⟩

/-- Art. 10(1): the Commission forwards them to the other Member States by 31 May. -/
def forwardDeadline (y : Nat) : Date := ⟨y, 5, 31⟩

/-- Art. 10(2): implementing acts within 60 days after the committee's opinion (day number,
    Regulation 1182/71). -/
def implementingActDeadline (hol : List Date) (opinion : Date) : Nat :=
  periodEnd hol opinion (.days 60)

/-- Art. 13(2), (3): the comitology procedures of Regulation 182/2011 used by the act. -/
inductive Procedure where
  /-- Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 9(1b), 10(2) and 13: the implementing powers of the act. -/
inductive Power where
  /-- Art. 9(1b): review procedure. -/
  | reviewProcedure
  /-- Art. 10(2): Member States' solutions. -/
  | solutions
  deriving DecidableEq, Repr

/-- Arts. 9(1b), 10(2), 13: the procedure for each power, before ACOR/VAT (Art. 13(1)). -/
def procedureFor : Power → Procedure
  | .reviewProcedure => .examination
  | .solutions => .advisory

/-- Art. 12(1): each year each Member State informs the Commission of all relevant changes to
    its administrative processes and procedures for collecting VAT, compared with what it last
    submitted; Art. 12(2): the Commission considers with it whether they can be improved. -/
structure CollectionUpdate where
  year : Nat
  changesReported : Bool
  improvementDiscussed : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) and (2): the yearly update is complete. -/
def CollectionUpdate.ok (u : CollectionUpdate) : Bool := u.changesReported && u.improvementDiscussed

/-- Art. 12(3): the reports go to Parliament and the Council. -/
def collectionReportAddressees : List String := ["European Parliament", "Council"]

/-- Art. 13a(1)(a), (b) and (2): the functioning report states the number of Member States still
    with notified outstanding points on the weighted average rate and changes to national VAT
    rates, and assesses whether the system is effective and adequate, with a proposal where
    appropriate. -/
structure FunctioningReport where
  statesWithOutstandingPoints : Nat
  rateChangesListed : Bool
  effectivenessAssessed : Bool
  deriving DecidableEq, Repr

/-- Art. 13a: the report contains the required elements. -/
def FunctioningReport.complete (r : FunctioningReport) : Bool :=
  r.rateChangesListed && r.effectivenessAssessed

/-- Art. 7(1), (4), (5) and Art. 11(1): the statement for year `y` is due by 31 July of `y + 1`
    and is corrected after inspection under Art. 9. -/
def statementDue (y : Nat) : Date := ⟨y + 1, 7, 31⟩

/-- Art. 12(3): the `k`-th five-yearly report on VAT collection (`k = 0` is the first). -/
def collectionReportDeadline (k : Nat) : Date := ⟨2025 + 5 * k, 12, 31⟩

/-- Art. 13a(1): the report on the functioning of the VAT-based own resource system. -/
def functioningReportDeadline : Date := ⟨2025, 1, 1⟩

/-- Art. 14: publication in the Official Journal (OJ L 155, 7.6.1989). -/
def published : Date := ⟨1989, 6, 7⟩

/-- Art. 14: entry into force on the day following publication. -/
def entryIntoForce : Date := published.addDays 1

/-- Art. 14: date of application. -/
def applicationDate : Date := ⟨1989, 1, 1⟩

/-- Art. 14: the regulation governing the statement of a given year. -/
inductive Regime where
  /-- Regulation (EEC, Euratom, ECSC) No 2892/77, for years before 1989. -/
  | reg2892_77
  /-- This Regulation. -/
  | reg1553_89
  deriving DecidableEq, Repr

/-- Art. 14, third paragraph: statements for years before 1989 stay under Regulation 2892/77. -/
def regimeFor (fy : Nat) : Regime :=
  if fy < 1989 then .reg2892_77 else .reg1553_89

/-- Art. 14: every year from 1989 is governed by this Regulation. -/
theorem regimeFor_from_1989 (fy : Nat) (h : 1989 ≤ fy) : regimeFor fy = .reg1553_89 := by
  unfold regimeFor
  have : ¬ fy < 1989 := by omega
  simp [this]

end EuLaw.Economy.VATOwnResources
