import EuLawLean.Time.Calendar

/-!
# Late payment in commercial transactions: Directive 2011/7/EU

Source: Directive 2011/7/EU of the European Parliament and of the Council of 16 February 2011
on combating late payment in commercial transactions (recast), OJ L 48, 23.2.2011, p. 1,
<http://publications.europa.eu/resource/celex/32011L0007>, retrieved from CELLAR on
10 December 2026.

## Status on 10 December 2026

* In force (CELLAR `resource_legal_in-force` = true, end of validity 9999-12-31). Never
  amended: CELLAR lists no amending act, only the initial consolidation 02011L0007-20110315 and
  four corrigenda (32011L0007R(01) to R(04)). It repealed Directive 2000/35/EC with effect from
  16 March 2013 (Art. 13), which still governs contracts concluded before that date where a
  Member State used the option of Art. 12(4).
* Proposal COM(2023) 533 for a Late Payment Regulation (procedure 2023/0323(COD), adopted
  12 September 2023) would have replaced the Directive (a strict 30-day cap, no "expressly
  agreed" derogation). It never reached a Council position. The Commission work programme
  2027 (COM(2026) 710, 4 November 2026, Annex III, item 8; Council doc. 15343/26 ADD 1) lists
  it among the proposals the Commission "intends to withdraw within six months", because "a
  sizeable number of Member States opposes further work on the proposal". On 10 December 2026
  the withdrawal is announced but not yet formally effected (no OJ withdrawal notice found).
  Nothing of the proposal is modelled.

## Case law shaping the rules

* C-256/15 Nemec (15 December 2016, under Directive 2000/35): a self-employed natural person
  can be an undertaking; a national rule stopping interest once it equals the principal is not
  precluded (`nemecCap`).
* C-555/14 IOS Finance (16 February 2017): a waiver of interest and compensation freely agreed
  in exchange for immediate payment of the principal is not precluded by Art. 7(2) and (3)
  (`Waiver`).
* C-287/17 Ceska pojistovna (13 September 2018): costs of reminders above EUR 40 are
  recoverable under Art. 6(3) (`compensation`).
* C-122/18 Commission v Italy (Grand Chamber, 28 January 2020): Member States must ensure
  that public authorities actually comply with the periods of Art. 4(3) and (4).
* C-199/19 RL (9 July 2020): leases of business premises are commercial transactions (services);
  periodic rents fall under Arts. 3 and 5.
* C-585/20 BFF Finance Iberia (20 October 2022): the EUR 40 is due per invoice paid late, even
  when claimed together; a general national 60-day period for all public contracts (30 days
  acceptance + 30 days payment) is precluded (`generalPublicCapCompliant`); the amount due
  includes VAT whether or not the creditor has already paid it to the tax authority.
* C-370/21 DOMUS-Software (1 December 2022): under one contract with periodic deliveries, EUR 40
  is due for each late payment.
* C-725/23 Tusnia (12 December 2024): the amount due includes costs the debtor undertook to reimburse.

## Modelling choices

* Days are day numbers (`Date.toDays`). The Directive's periods are in "calendar days"; the
  payment period counts from the day after the trigger, so the last day for payment is
  `trigger + 30`, and interest runs from the following day up to and including the day of
  payment: paying on `due + k` costs `k` days of interest. National rules may differ.
* Money in euro cents, rates in basis points (1 % = 100 bp). Simple interest
  (Art. 2(6)) is `amount * (sum over late days of the daily annual rate) / (10000 * basis)`,
  rounded down to the cent; `basis` (365 or 360) is a national choice the Directive leaves open.
* Open-textured conditions ("grossly unfair", "objectively justified", "reasonable") are
  Boolean inputs; their statutory presumptions (Art. 7(2) and (3)) are modelled.
-/

namespace EuLaw.Company.LatePayment

open EuLaw.Time

/-- Amounts in euro cents. -/
abbrev Cents := Nat
/-- Interest rates in basis points (1 % = 100). -/
abbrev Bp := Nat

/-! ## Scope: Arts. 1 and 2 -/

/-- Parties to a transaction, Art. 2(2) and (3). A natural person acting in an independent
economic or professional activity is an undertaking (Art. 2(3); C-256/15 Nemec). -/
inductive Party where
  | undertaking
  | publicAuthority
  | consumer
  deriving DecidableEq, Repr

/-- The regime applicable to a payment, by who is creditor and who is debtor. -/
inductive Regime where
  /-- Art. 3: between undertakings. -/
  | art3
  /-- Art. 4: the debtor is a public authority. -/
  | art4
  /-- A commercial transaction (Art. 2(1)) where a public authority is the creditor:
  Arts. 5 to 7 and 10 apply, but neither Art. 3 nor Art. 4 sets its period or interest. -/
  | publicCreditor
  /-- Outside Art. 2(1): consumers, or two public authorities. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1): commercial transactions are between undertakings or between undertakings and
public authorities; Arts. 3 and 4 then split them by the debtor. -/
def regime (creditor debtor : Party) : Regime :=
  match creditor, debtor with
  | .undertaking, .undertaking => .art3
  | .undertaking, .publicAuthority => .art4
  | .publicAuthority, .undertaking => .publicCreditor
  | _, _ => .outside

/-- Consumer transactions are never covered (Art. 2(1)). -/
theorem regime_consumer_creditor (d : Party) : regime .consumer d = .outside := by
  cases d <;> rfl

/-- Consumer transactions are never covered (Art. 2(1)). -/
theorem regime_consumer_debtor (c : Party) : regime c .consumer = .outside := by
  cases c <;> rfl

/-- Art. 1(3): debts subject to insolvency proceedings against the debtor may be excluded by a
Member State. `msExcludesInsolvency` is the national option. -/
def covered (creditor debtor : Party) (inInsolvency msExcludesInsolvency : Bool) : Bool :=
  regime creditor debtor != .outside && !(inInsolvency && msExcludesInsolvency)

/-! ## Reference rate: Arts. 2(7), 3(2) and 4(2) -/

/-- A rate history: chronologically sorted list of (date from which the rate applies, rate). -/
abbrev Schedule := List (Date × Bp)

/-- The rate in force on `d`: the last entry taking effect on or before `d` (0 if none). -/
def rateInForce (s : Schedule) (d : Date) : Bp :=
  match (s.filter fun e => decide (e.1.toDays ≤ d.toDays)).getLast? with
  | some e => e.2
  | none => 0

/-- Arts. 3(2) and 4(2): the reference day of the half-year containing `d`: 1 January for the
first semester, 1 July for the second. -/
def semesterRefDate (d : Date) : Date :=
  if d.month ≤ 6 then ⟨d.year, 1, 1⟩ else ⟨d.year, 7, 1⟩

/-- The reference rate applicable on `d`: the rate in force on the first day of its half-year. -/
def referenceRate (s : Schedule) (d : Date) : Bp := rateInForce s (semesterRefDate d)

/-- The reference rate is fixed for the whole half-year: rate changes during a semester only
take effect on the next 1 January or 1 July. -/
theorem referenceRate_same_semester (s : Schedule) {d₁ d₂ : Date} (hy : d₁.year = d₂.year)
    (hm : d₁.month ≤ 6 ↔ d₂.month ≤ 6) : referenceRate s d₁ = referenceRate s d₂ := by
  unfold referenceRate semesterRefDate
  by_cases h : d₁.month ≤ 6
  · have h2 := hm.mp h
    simp [h, h2, hy]
  · have h2 : ¬ d₂.month ≤ 6 := fun h' => h (hm.mpr h')
    simp [h, h2, hy]

/-- Art. 2(7)(a)(i): the ECB main refinancing operations (fixed) rate, from the ECB Data Portal
series FM.B.U2.EUR.4F.KR.MRR_FR.LEV (dates from which each rate applies), retrieved
10 December 2026. Only changes from mid-2022 are listed. -/
def ecbMRO : Schedule :=
  [ (⟨2022, 7, 27⟩, 50), (⟨2022, 9, 14⟩, 125), (⟨2022, 11, 2⟩, 200), (⟨2022, 12, 21⟩, 250),
    (⟨2023, 2, 8⟩, 300), (⟨2023, 3, 22⟩, 350), (⟨2023, 5, 10⟩, 375), (⟨2023, 6, 21⟩, 400),
    (⟨2023, 8, 2⟩, 425), (⟨2023, 9, 20⟩, 450), (⟨2024, 6, 12⟩, 425), (⟨2024, 9, 18⟩, 365),
    (⟨2024, 10, 23⟩, 340), (⟨2024, 12, 18⟩, 315), (⟨2025, 2, 5⟩, 290), (⟨2025, 3, 12⟩, 265),
    (⟨2025, 4, 23⟩, 240), (⟨2025, 6, 11⟩, 215), (⟨2026, 6, 17⟩, 240), (⟨2026, 9, 16⟩, 265) ]

/-- Art. 2(6): statutory interest is the reference rate plus at least 8 percentage points. -/
def minimumMargin : Bp := 800

/-- A national margin complies if it is at least 8 points (Art. 2(6); Art. 12(3) allows more). -/
def MarginValid (margin : Bp) : Prop := minimumMargin ≤ margin

/-- Statutory rate with national margin `margin`. -/
def statutoryRate (margin ref : Bp) : Bp := ref + margin

/-- Every valid statutory rate is at least reference rate + 8 points. -/
theorem statutoryRate_ge (margin ref : Bp) (h : MarginValid margin) :
    ref + 800 ≤ statutoryRate margin ref := by
  have h' : (800 : Nat) ≤ margin := h
  exact Nat.add_le_add_left h' ref

/-- The statutory rate on day number `n` with margin `margin` and reference schedule `s`. -/
def statutoryRateOn (s : Schedule) (margin : Bp) (n : Nat) : Bp :=
  statutoryRate margin (referenceRate s (Date.ofDays n))

/-! ## Simple interest, Art. 2(6) -/

/-- Sum of the daily annual rates for `k` days starting at day `start`. -/
def rateSum (rateOn : Nat → Bp) (start : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => rateSum rateOn start k + rateOn (start + k)

/-- Simple interest on `amount` for `days` days from `start`, on a `basis`-day year, rounded down
to the cent. -/
def interest (amount : Cents) (rateOn : Nat → Bp) (start days basis : Nat) : Cents :=
  amount * rateSum rateOn start days / (10000 * basis)

/-- With a constant rate the sum is rate times days. -/
theorem rateSum_const (r start k : Nat) : rateSum (fun _ => r) start k = r * k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [rateSum, ih, Nat.mul_succ]

/-- With a constant rate, interest is the textbook formula amount * rate * days / (10000 * basis). -/
theorem interest_const (amount r start days basis : Nat) :
    interest amount (fun _ => r) start days basis = amount * (r * days) / (10000 * basis) := by
  simp [interest, rateSum_const]

/-- More days late never reduce the interest. -/
theorem rateSum_mono (f : Nat → Bp) (start : Nat) {k k' : Nat} (h : k ≤ k') :
    rateSum f start k ≤ rateSum f start k' := by
  induction k' with
  | zero => simp at h; subst h; exact Nat.le_refl _
  | succ k' ih =>
    rcases Nat.lt_or_ge k (k' + 1) with hl | hl
    · exact Nat.le_trans (ih (by omega)) (by simp [rateSum])
    · have : k = k' + 1 := by omega
      subst this; exact Nat.le_refl _

/-- Interest grows with the delay. -/
theorem interest_mono_days (amount : Cents) (f : Nat → Bp) (start basis : Nat) {k k' : Nat}
    (h : k ≤ k') : interest amount f start k basis ≤ interest amount f start k' basis :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ (rateSum_mono f start h))

/-- Interest grows with the amount due. -/
theorem interest_mono_amount {a a' : Cents} (f : Nat → Bp) (start days basis : Nat) (h : a ≤ a') :
    interest a f start days basis ≤ interest a' f start days basis :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Interest grows with the rate (e.g. a higher national margin, Art. 12(3)). -/
theorem interest_mono_rate (a : Cents) {f g : Nat → Bp} (start days basis : Nat)
    (h : ∀ n, f n ≤ g n) : interest a f start days basis ≤ interest a g start days basis := by
  have : rateSum f start days ≤ rateSum g start days := by
    induction days with
    | zero => exact Nat.le_refl _
    | succ k ih => simp only [rateSum]; exact Nat.add_le_add ih (h _)
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ this)

/-- Interest for late payment: last day for payment `due`, payment on `paid`. Interest runs
from `due + 1` (Art. 3(3)(a)) to `paid` inclusive. -/
def lateInterest (amount : Cents) (rateOn : Nat → Bp) (due paid basis : Nat) : Cents :=
  interest amount rateOn (due + 1) (paid - due) basis

/-- Payment on time costs no interest. -/
theorem lateInterest_on_time (amount : Cents) (f : Nat → Bp) {due paid : Nat} (basis : Nat)
    (h : paid ≤ due) : lateInterest amount f due paid basis = 0 := by
  unfold lateInterest interest
  rw [show paid - due = 0 by omega]
  simp [rateSum]

/-- C-256/15 Nemec: a Member State may stop interest running once it equals the principal.
`capAtPrincipal` is that national option. -/
def nemecCap (capAtPrincipal : Bool) (principal i : Cents) : Cents :=
  if capAtPrincipal then min i principal else i

/-- Under the Nemec cap, interest never exceeds the principal. -/
theorem nemecCap_le (principal i : Cents) : nemecCap true principal i ≤ principal := by
  simp [nemecCap, Nat.min_le_right]

/-! ## Entitlement and start of interest: Arts. 3(1), 3(3) and 4(1) -/

/-- Art. 3(1) and 4(1): the creditor is entitled to interest, without a reminder, if it has
performed, was not paid on time, and the debtor is responsible for the delay. -/
def entitled (creditorPerformed debtorResponsible : Bool) (due paid : Nat) : Bool :=
  creditorPerformed && decide (due < paid) && debtorResponsible

/-- No interest entitlement without a late payment. -/
theorem not_entitled_on_time (cp dr : Bool) {due paid : Nat} (h : paid ≤ due) :
    entitled cp dr due paid = false := by
  simp [entitled]; intro _; omega

/-- The events relevant to the default period, as day numbers. -/
structure Receipts where
  /-- Receipt of the invoice or equivalent request; `none` when the date is uncertain. -/
  invoice : Option Nat
  /-- Receipt of the goods or services. -/
  goods : Nat
  /-- Date of an acceptance or verification procedure provided by statute or contract. -/
  acceptance : Option Nat
  deriving Repr

/-- Art. 3(3)(b) and Art. 4(3)(a): the day from which the 30 calendar days run:
(iv) the acceptance date if the invoice came earlier or on that day; (ii) the receipt of the
goods if the invoice date is uncertain; (iii) the receipt of the goods if the invoice came
earlier; otherwise (i) the receipt of the invoice. -/
def trigger (r : Receipts) : Nat :=
  match r.invoice, r.acceptance with
  | none, _ => r.goods
  | some i, some a => if i ≤ a then a else max i r.goods
  | some i, none => max i r.goods

/-- The 30 days never start before the goods or services are received (when any acceptance
procedure follows receipt). -/
theorem goods_le_trigger (r : Receipts) (h : ∀ a, r.acceptance = some a → r.goods ≤ a) :
    r.goods ≤ trigger r := by
  unfold trigger
  match hi : r.invoice, ha : r.acceptance with
  | none, _ => exact Nat.le_refl _
  | some i, some a =>
    have := h a ha
    simp only; split <;> omega
  | some i, none => simp only; omega

/-- Default payment period of Art. 3(3)(b) and statutory period of Art. 4(3)(a): 30 days. -/
def defaultPeriod : Nat := 30

/-- Last day for payment: the contractual date if one is fixed (Art. 3(3)(a)), otherwise
30 days after the trigger (Art. 3(3)(b)). -/
def dueDay (contractDue : Option Nat) (r : Receipts) : Nat :=
  match contractDue with
  | some d => d
  | none => trigger r + defaultPeriod

/-! ## Payment periods between undertakings: Art. 3(4) and (5) -/

/-- Art. 3(5): a contractual period over 60 days is allowed only if expressly agreed and not
grossly unfair to the creditor (Art. 7). -/
def b2bPeriodPermitted (days : Nat) (expresslyAgreed grosslyUnfair : Bool) : Bool :=
  decide (days ≤ 60) || (expresslyAgreed && !grosslyUnfair)

/-- Art. 3(4): acceptance or verification lasts at most 30 days from receipt, unless expressly
agreed and not grossly unfair. -/
def b2bAcceptancePermitted (days : Nat) (expresslyAgreed grosslyUnfair : Bool) : Bool :=
  decide (days ≤ 30) || (expresslyAgreed && !grosslyUnfair)

/-- Up to 60 days is always permitted between undertakings. -/
theorem b2b_le_60 {days : Nat} (h : days ≤ 60) (e u : Bool) : b2bPeriodPermitted days e u := by
  simp [b2bPeriodPermitted, h]

/-- Beyond 60 days, an express agreement is necessary. -/
theorem b2b_over_60_needs_agreement {days : Nat} (h : 60 < days) (u : Bool) :
    b2bPeriodPermitted days false u = false := by
  simp [b2bPeriodPermitted]; omega

/-- Between undertakings there is no absolute ceiling (contrast `public_le_60`): 120 days
expressly agreed and not grossly unfair is permitted. -/
theorem b2b_no_absolute_cap : b2bPeriodPermitted 120 true false = true := by decide

/-! ## Public authorities: Art. 4 -/

/-- Kinds of public debtor, Art. 4(4). -/
inductive Authority where
  | ordinary
  /-- Art. 4(4)(a): public undertakings subject to Directive 2006/111/EC. -/
  | publicUndertaking
  /-- Art. 4(4)(b): duly recognised public entities providing healthcare. -/
  | healthcare
  deriving DecidableEq, Repr

/-- Art. 4(3)(a) and (4): the statutory maximum. `msExtension` is the period a Member State
chose under Art. 4(4) (30 if it did not use the option); it is clamped to [30, 60]. -/
def publicLimit (k : Authority) (msExtension : Nat) : Nat :=
  match k with
  | .ordinary => 30
  | _ => max 30 (min msExtension 60)

/-- The statutory limit is between 30 and 60 days. -/
theorem publicLimit_bounds (k : Authority) (e : Nat) :
    30 ≤ publicLimit k e ∧ publicLimit k e ≤ 60 := by
  cases k <;> simp [publicLimit] <;> omega

/-- Ordinary public authorities: 30 days, whatever the Member State chose under Art. 4(4). -/
theorem publicLimit_ordinary (e : Nat) : publicLimit .ordinary e = 30 := rfl

/-- Art. 4(6): a contractual period beyond the statutory limit must be expressly agreed and
objectively justified by the nature or features of the contract, and never exceeds 60 days. -/
def publicPeriodPermitted (k : Authority) (msExtension days : Nat)
    (expresslyAgreed objectivelyJustified : Bool) : Bool :=
  decide (days ≤ publicLimit k msExtension) ||
    (expresslyAgreed && objectivelyJustified && decide (days ≤ 60))

/-- Art. 4(6) "in any event": a public debtor's period never exceeds 60 days. -/
theorem public_le_60 {k : Authority} {e days : Nat} {ea oj : Bool}
    (h : publicPeriodPermitted k e days ea oj = true) : days ≤ 60 := by
  have := (publicLimit_bounds k e).2
  simp [publicPeriodPermitted] at h; omega

/-- Art. 4(5): acceptance or verification at most 30 days, unless expressly agreed in the
contract and any tender documents and not grossly unfair. -/
def publicAcceptancePermitted (days : Nat) (agreedInContractAndTender grosslyUnfair : Bool) :
    Bool :=
  decide (days ≤ 30) || (agreedInContractAndTender && !grosslyUnfair)

/-- Art. 4(3)(b): the date of receipt of the invoice may not be fixed by agreement; such a
term is disregarded and the actual receipt counts. -/
def invoiceReceiptFor (actual : Nat) (_agreed : Option Nat) : Nat := actual

/-- C-585/20, point 2: a national rule fixing for all public contracts in general a maximum of
`cap` days complies only if it does not exceed the 30 days of Art. 4(3)(a); longer periods
need a case-by-case justification under Art. 4(4) or (6). -/
def generalPublicCapCompliant (cap : Nat) : Bool := decide (cap ≤ 30)

/-- The Spanish 30 + 30 = 60 day rule examined in C-585/20 is precluded. -/
theorem bff_sixty_days_precluded : generalPublicCapCompliant (30 + 30) = false := by decide

/-! ## Instalments: Art. 5 -/

/-- One instalment or periodic payment (C-199/19 rents, C-370/21 periodic deliveries). -/
structure Instalment where
  amount : Cents
  due : Nat
  /-- Day of payment; `none` if still unpaid on the assessment day. -/
  paidOn : Option Nat
  deriving Repr

/-- Day up to which interest is counted on the assessment day `t`. -/
def Instalment.stop (i : Instalment) (t : Nat) : Nat :=
  match i.paidOn with
  | some p => min p t
  | none => t

/-- The instalment is paid late (or overdue on `t`). -/
def Instalment.isLate (i : Instalment) (t : Nat) : Bool := decide (i.due < i.stop t)

/-- Art. 5: interest is calculated solely on overdue amounts. -/
def Instalment.interest (i : Instalment) (rateOn : Nat → Bp) (basis t : Nat) : Cents :=
  lateInterest i.amount rateOn i.due (i.stop t) basis

/-- An instalment paid on time carries no interest. -/
theorem Instalment.interest_on_time (i : Instalment) (f : Nat → Bp) (basis t : Nat)
    (h : i.isLate t = false) : i.interest f basis t = 0 := by
  unfold Instalment.isLate at h
  exact lateInterest_on_time _ _ _ (by simpa using h)

/-! ## Compensation for recovery costs: Art. 6 -/

/-- Art. 6(1): the fixed sum, at least EUR 40 (4000 cents). -/
def fixedSum : Cents := 4000

/-- Art. 6: compensation for `latePayments` payments made late (one per invoice, C-585/20, and
per periodic payment, C-370/21), with actual recovery costs `costs` (reminders included,
C-287/17). The excess over the fixed sums is due if reasonable (Art. 6(3)). -/
def compensation (latePayments : Nat) (costs : Cents) (reasonable : Bool) : Cents :=
  fixedSum * latePayments + (if reasonable then costs - fixedSum * latePayments else 0)

/-- The fixed sum is due regardless of actual costs (Art. 6(1) and (2)). -/
theorem compensation_ge_fixed (n : Nat) (c : Cents) (r : Bool) :
    fixedSum * n ≤ compensation n c r := Nat.le_add_right _ _

/-- With reasonable costs, the creditor gets the larger of the fixed sums and its costs. -/
theorem compensation_reasonable (n : Nat) (c : Cents) :
    compensation n c true = max (fixedSum * n) c := by
  show fixedSum * n + (if true = true then c - fixedSum * n else 0) = max (fixedSum * n) c
  simp only [ite_true]
  have key : ∀ x y : Nat, x + (y - x) = max x y := by intro x y; omega
  exact key _ _

/-- Total compensation over several instalments on assessment day `t`. -/
def instalmentCompensation (is : List Instalment) (t : Nat) (costs : Cents) (reasonable : Bool) :
    Cents :=
  compensation (is.countP fun i => i.isLate t) costs reasonable

/-! ## Grossly unfair terms and practices: Art. 7 -/

/-- A contractual term or practice on the payment date or period, the interest rate or the
compensation. -/
structure Term where
  /-- Excludes interest for late payment. -/
  excludesInterest : Bool
  /-- Excludes compensation for recovery costs. -/
  excludesCompensation : Bool
  /-- The debtor rebutted the Art. 7(3) presumption. -/
  presumptionRebutted : Bool
  /-- Outcome of the overall assessment of Art. 7(1), second subparagraph: gross deviation
  from good commercial practice, nature of the product, objective reason to deviate. -/
  unfairOnAssessment : Bool
  deriving Repr

/-- Art. 7(1) to (3): excluding interest is grossly unfair (irrebuttable); excluding
compensation is presumed grossly unfair (rebuttable); otherwise the overall assessment. -/
def grosslyUnfair (t : Term) : Bool :=
  t.excludesInterest || (t.excludesCompensation && !t.presumptionRebutted) || t.unfairOnAssessment

/-- Art. 7(2): a term excluding interest is always grossly unfair. -/
theorem grosslyUnfair_of_excludesInterest (t : Term) (h : t.excludesInterest = true) :
    grosslyUnfair t = true := by simp [grosslyUnfair, h]

/-- Art. 7(3): excluding compensation is grossly unfair unless the presumption is rebutted. -/
theorem grosslyUnfair_of_excludesCompensation (t : Term) (h : t.excludesCompensation = true)
    (hr : t.presumptionRebutted = false) : grosslyUnfair t = true := by
  simp [grosslyUnfair, h, hr]

/-- The presumption of Art. 7(3) is rebuttable: a rebutted exclusion of compensation, with a
favourable overall assessment, is not grossly unfair. -/
theorem compensation_exclusion_rebuttable :
    grosslyUnfair ⟨false, true, true, false⟩ = false := by decide

/-- Art. 7(1): a grossly unfair term is unenforceable or gives rise to damages, as the Member
State chooses. -/
inductive Consequence where
  | unenforceable
  | damages
  | none
  deriving DecidableEq, Repr

/-- Consequence under the national choice `msChoosesDamages`. -/
def consequence (t : Term) (msChoosesDamages : Bool) : Consequence :=
  if grosslyUnfair t then (if msChoosesDamages then .damages else .unenforceable) else .none

/-- C-555/14 IOS Finance: a waiver of interest and compensation given after the debt arose, in
exchange for immediate payment of the principal, is valid if freely agreed. -/
structure Waiver where
  freelyAgreed : Bool
  immediatePrincipal : Bool
  deriving Repr

/-- Validity of such a waiver. -/
def Waiver.valid (w : Waiver) : Bool := w.freelyAgreed && w.immediatePrincipal

/-- A contract term excluding interest is grossly unfair, yet a freely agreed IOS Finance
waiver of the same interest is valid: Art. 7(2) does not reach it. -/
theorem ios_contrast : grosslyUnfair ⟨true, false, false, false⟩ = true ∧
    (Waiver.mk true true).valid = true := by decide

/-! ## Recovery of unchallenged claims: Art. 10 -/

/-- Art. 10(1) and (3): an enforceable title is normally obtained within 90 days of lodging,
not counting periods for service of documents and delays caused by the creditor. -/
def recoveryCompliant (total service creditorDelay : Nat) : Bool :=
  decide (total - service - creditorDelay ≤ 90)

/-- More excluded time never turns a compliant procedure non-compliant. -/
theorem recoveryCompliant_mono {total s s' c : Nat} (h : s ≤ s')
    (hc : recoveryCompliant total s c = true) : recoveryCompliant total s' c = true := by
  simp [recoveryCompliant] at *; omega

/-! ## Transposition and the repealed Directive: Arts. 12 and 13 -/

/-- Art. 12(1): transposition deadline, also the date of repeal of Directive 2000/35/EC. -/
def transpositionDeadline : Date := ⟨2013, 3, 16⟩

/-- Which directive governs a contract. -/
inductive Governing where
  | dir2011_7
  | dir2000_35
  deriving DecidableEq, Repr

/-- Arts. 12(4) and 13: contracts concluded before 16 March 2013 stay under Directive
2000/35/EC if the Member State excluded them. -/
def governing (concluded : Date) (msExcludesOld : Bool) : Governing :=
  if msExcludesOld && decide (concluded.toDays < transpositionDeadline.toDays) then .dir2000_35
  else .dir2011_7

/-- Contracts concluded from 16 March 2013 are always under Directive 2011/7. -/
theorem governing_new (d : Date) (b : Bool) (h : transpositionDeadline.toDays ≤ d.toDays) :
    governing d b = .dir2011_7 := by
  simp [governing]; intro _; omega

/-! ## A full B2B claim -/

/-- A claim between undertakings at the statutory rate: principal `amount` (VAT and
reimbursable costs included, C-585/20, C-725/23), last day `due`, payment on `paid`. Returns
interest plus compensation, or 0 if no entitlement. -/
def statutoryClaim (s : Schedule) (margin : Bp) (basis : Nat) (amount : Cents) (due paid : Nat)
    (creditorPerformed debtorResponsible : Bool) (costs : Cents) (reasonable : Bool) : Cents :=
  if entitled creditorPerformed debtorResponsible due paid then
    lateInterest amount (statutoryRateOn s margin) due paid basis + compensation 1 costs reasonable
  else 0

/-- Whenever the creditor is entitled, it gets at least EUR 40. -/
theorem statutoryClaim_ge_40 (s : Schedule) (m : Bp) (b : Nat) (a : Cents) (due paid : Nat)
    (cp dr : Bool) (c : Cents) (r : Bool) (h : entitled cp dr due paid = true) :
    4000 ≤ statutoryClaim s m b a due paid cp dr c r := by
  have := compensation_ge_fixed 1 c r
  simp only [statutoryClaim, h, ite_true]
  have h2 : (4000 : Nat) ≤ fixedSum * 1 := Nat.le_refl _
  exact Nat.le_trans (Nat.le_trans h2 this) (Nat.le_add_left _ _)

/-! ## Aim, transparency, retention of title, report and final provisions -/

/-- Art. 1(1): aim: combat late payment in commercial transactions for the proper functioning
    of the internal market and the competitiveness of undertakings, in particular SMEs;
    Art. 1(2): it applies to all payments made as remuneration for commercial transactions. -/
def appliesToPayment (remunerationForCommercialTransaction : Bool) : Bool :=
  remunerationForCommercialTransaction

/-- Art. 8(1): Member States publish the applicable statutory rate; Art. 8(2): the Commission
    publishes the current statutory rates of all Member States on the Internet; Art. 8(3):
    awareness measures where appropriate; Art. 8(4): prompt payment codes may be encouraged. -/
def transparencyOk (statutoryRatePublic : Bool) : Bool := statutoryRatePublic

/-- Art. 9(1): the seller retains title until full payment if a retention of title clause was
    expressly agreed before delivery (under the law designated by private international law);
    Art. 9(2): national rules on down payments may be kept. -/
def titleRetained (clauseExpresslyAgreed agreedBeforeDelivery fullyPaid : Bool) : Bool :=
  clauseExpresslyAgreed && agreedBeforeDelivery && !fullyPaid

/-- Art. 9(1): a clause agreed only after delivery does not retain title. -/
theorem no_retention_after_delivery (paid : Bool) : titleRetained true false paid = false := by
  simp [titleRetained]

/-- Art. 11: Commission report on implementation by 16 March 2016. -/
def reportDeadline : Date := ⟨2016, 3, 16⟩

/-- Art. 14: entry into force on the 20th day following publication (OJ L 48, 23.2.2011), that
    is 15 March 2011. Art. 15: addressed to the Member States. -/
def entryIntoForce : Date := ⟨2011, 3, 15⟩

end EuLaw.Company.LatePayment
