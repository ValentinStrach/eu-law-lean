import EuLawLean.Time.Calendar

/-!
# Regulation (EU) No 1303/2013: Common Provisions Regulation 2014-2020 (closure rules)

Source: Regulation (EU) No 1303/2013 of the European Parliament and of the Council of
17 December 2013 laying down common provisions on the European Regional Development Fund, the
European Social Fund, the Cohesion Fund, the European Agricultural Fund for Rural Development and
the European Maritime and Fisheries Fund (...), OJ L 347, 20.12.2013, p. 320. Consolidated text
02013R1303-20240301 retrieved from CELLAR on 10 December 2026
(<http://publications.europa.eu/resource/celex/02013R1303-20240301>), the latest of the 17
consolidated versions CELLAR lists.

## Legal status on 10 December 2026

* In force (CELLAR: in force, end of validity 9999-12-31). It has not been repealed: the
  2021-2027 Common Provisions Regulation (EU) 2021/1060 does not repeal it; its Art. 117(1)
  provides that Regulation (EU) No 1303/2013 continues to apply to the 2014-2020 operational
  programmes and operations of the ERDF, ESF, Cohesion Fund and EMFF (recital 93: until closure).
* It is not spent. Its programming and eligibility periods are over (expenditure eligible until
  31 December 2023, Art. 65(2)), but closure is under way in 2026: the closure documents for the
  final accounting year (1 July 2023 to 30 June 2024) were due by 15 February 2026 (Art. 138, as
  amended by Regulation (EU) 2024/795, STEP), the Commission then examines and accepts the
  accounts and pays the final balance (Arts. 139, 141), and several duties run for years after
  closure: availability of documents (Art. 140, at least until 31 December 2028 or 2029 for the
  final accounting year), durability of operations (Art. 71, five or ten years after the final
  payment) and financial corrections (Arts. 143 to 147). No overrides entry is needed.
* Last amendment: Regulation (EU) 2024/795 (STEP, OJ L, 29.2.2024), which added Art. 25a(1b)
  (100 % co-financing for the final accounting year), raised the closure flexibility of
  Art. 130(3) to 15 %, moved the final interim payment application to 31 July 2025 with a 1 % cap
  on 2025 interim payments (Art. 135(6)) and the closure documents to 15 February 2026 (Art. 138).
  CELLAR lists no consolidated version after 1 March 2024.
* Earlier crisis amendments modelled: CRII (2020/460) and CRII+ (2020/558): Art. 25a, Art. 30(5),
  Art. 65(10); REACT-EU (2020/2221): Arts. 92a, 92b; CARE (2022/562) and its follow-up
  (2022/613): Art. 25a(1a), Art. 65(10), Art. 98(4), Art. 68c, Art. 92b(7); FAST-CARE (2022/2039):
  Art. 30(6), (7), Art. 65(10a), Art. 70(2), Art. 98(4) (30 % local share), Art. 120(9), Art. 68c
  at EUR 100 per week; Regulation (EU) 2023/435 (REPowerEU): Art. 25b (energy crisis support).

## Corrections to the task brief

* Closure documents: the general deadline is 15 February of the year after the accounting year
  (Financial Regulation 2018/1046, Art. 63(5)), which would be 15 February 2025 for the final
  accounting year; Art. 138 as amended by 2024/795 extends it to 15 February 2026.
* "10 % retention": Art. 130(1) reimburses as interim payments 90 % of the amount obtained by
  applying the co-financing rate; the other 10 % is settled at the acceptance of the accounts
  (Art. 139(6), (7)). So the brief's two readings agree.
* Co-financing caps of Art. 120(3): 85 % (Cohesion Fund; less developed regions of Member States
  whose GDP per head 2007-2009 was below 85 % of the EU-27 average; outermost regions), 80 % (other
  less developed regions and the 2007-2013 phasing-out and transitional regions), 60 % (transition
  regions), 50 % (more developed regions): confirmed, with the extra rules of Art. 120(3) to (9).

## Provisions modelled

* Art. 65: eligibility period, the YEI start, starting dates after programme amendments and their
  crisis derogations (Arts. 25a(7), 25b(5), 65(9), (10), (10a), 92b(11), 120(8)), the bar on
  completed operations (Art. 65(6)) and its exceptions.
* Accounting years (Art. 2(29)), the final interim payment application (Art. 135(2), (6)), the
  closure documents deadline (Art. 138, Financial Regulation Art. 63(5), (7)), the Commission's
  acceptance deadline (Art. 84) and the final balance (Art. 141(2)); payment deadlines
  (Arts. 132, 135(5), 139(7)), interruption (Art. 83).
* Decommitment: n+3 (Art. 136(1)), closure decommitment (Art. 136(2)), REACT-EU (Art. 92b(5)),
  exceptions (Art. 87).
* Co-financing caps by Fund and category of region (Art. 120(3) to (9)), the floor of
  Art. 120(6), temporary 100 % rates (Arts. 25a, 25b, 92b(12)), region categories (Art. 90).
* Interim payments at 90 % (Art. 130(1)), the ceilings of Art. 130(2), the 15 % closure
  flexibility (Art. 130(3)), the 2025 cap (Art. 135(6)), pro-rata ceilings of Art. 25a(1a).
* Pre-financing (Art. 134, Art. 92b(7)), performance reserve (Arts. 20, 22).
* Percentage limits: technical assistance (Art. 119), operations outside the programme area
  (Art. 70(2)), transfers (Arts. 30(5), 93(2), 94(3)), cross-financing (Art. 98(2)), Art. 25b(3),
  Art. 120(8), land (Art. 69(3)(b)), simplified costs (Arts. 67(2a), 68, 68a, 68b, 68c), the
  30 % local share of Art. 98(4).
* Thresholds: net revenue (Art. 65(8)), irregularities (Art. 122(2)), separation of authorities
  (Arts. 123(5), 124(3)), proportional control (Art. 148(1)), State aid advances (Art. 131(4)).
* Durability (Art. 71), availability of documents (Art. 140), financial correction procedure
  (Art. 145), repayment and interest (Art. 147).
* Financial framework: Art. 91(1), Art. 92(1), (9), REACT-EU (Arts. 92a, 92b(2), (3)).

Not modelled: programming content (Partnership Agreements, thematic objectives, ex ante
conditionalities), financial instruments (Arts. 37 to 46), major projects, monitoring and
evaluation, the management verification and audit procedures, and the EAFRD and EMFF specifics.

## Case law

The Court has read "irregularity" broadly for the corrections of Arts. 85, 143 and 144: a breach
of public procurement rules by a beneficiary is an irregularity that can justify a financial
correction (C-406/14 Wrocław, 14 July 2016; C-260/14 and C-261/14 Județul Neamț, 26 May 2016,
under Regulation (EC) No 1083/2006, whose rules Arts. 143 to 145 carry over), and the amount must
respect proportionality (Art. 143(2), Art. 144(2)). This is a qualitative element; the model only
gives the procedure deadlines.

## Conventions

Amounts in euro (natural numbers). Percentages as natural numbers with the stated unit; integer
divisions round down. Date comparisons use `Date.key` (yyyymmdd). Accounting years are named by
the calendar year in which they end: `2024` is the final accounting year 1 July 2023 to
30 June 2024; `2015` is the first one (start of eligibility to 30 June 2015).
-/

namespace EuLaw.Regional.CPR2014

open EuLaw.Time

/-! ## Dates helpers -/

/-- The earlier of two dates (by `key`). -/
def earlier (a b : Date) : Date := if a.key ≤ b.key then a else b

/-- The later of two dates (by `key`). -/
def later (a b : Date) : Date := if a.key ≤ b.key then b else a

/-- `a` is on or before `b`. -/
def onOrBefore (a b : Date) : Bool := decide (a.key ≤ b.key)

theorem later_ge_left (a b : Date) : a.key ≤ (later a b).key := by
  unfold later; split <;> omega

theorem later_ge_right (a b : Date) : b.key ≤ (later a b).key := by
  unfold later; split <;> omega

theorem earlier_le_left (a b : Date) : (earlier a b).key ≤ a.key := by
  unfold earlier; split <;> omega

/-! ## Art. 65: eligibility of expenditure -/

/-- Art. 65(2): 1 January 2014 (unless the programme was submitted earlier). -/
def periodStart : Date := ⟨2014, 1, 1⟩

/-- Art. 65(2): last day on which expenditure can be incurred and paid. -/
def eligibilityEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 65(3): expenditure under the Youth Employment Initiative is eligible as of
1 September 2013. -/
def yeiStart : Date := ⟨2013, 9, 1⟩

/-- Kinds of operation with their own eligibility rules. -/
inductive OpKind where
  /-- No special rule. -/
  | ordinary
  /-- Youth Employment Initiative (Art. 65(3)). -/
  | yei
  /-- Fostering crisis response capacities to COVID-19 (Art. 65(10), CRII). -/
  | covidCrisis
  /-- Addressing migratory challenges from the Russian aggression (Art. 65(10), CARE). -/
  | ukraineMigration
  /-- Energy crisis support of Art. 25b (SMEs, households, short-time work). -/
  | energyCrisis
  /-- REACT-EU thematic objective (Art. 92b(9)). -/
  | reactEU
  /-- Reconstruction after a natural disaster under a separate axis (Art. 120(8)), with the date
  of the disaster. -/
  | naturalDisaster (occurred : Date)
  deriving DecidableEq, Repr

/-- Art. 65(2): start of eligibility, the date of submission of the programme or 1 January 2014,
whichever is earlier. -/
def generalStart (programmeSubmitted : Date) : Date := earlier programmeSubmitted periodStart

/-- Special starting dates that derogate from Art. 65(9) for expenditure made eligible by a
programme amendment: Art. 65(10) (1 February 2020, 24 February 2022), Art. 25b(5)
(1 February 2022), Art. 92b(11) (1 February 2020), Art. 120(8) (date of the disaster). -/
def specialStart : OpKind → Option Date
  | .covidCrisis => some ⟨2020, 2, 1⟩
  | .ukraineMigration => some ⟨2022, 2, 24⟩
  | .energyCrisis => some ⟨2022, 2, 1⟩
  | .reactEU => some ⟨2020, 2, 1⟩
  | .naturalDisaster d => some d
  | _ => none

/-- First day of eligibility. `amendment` is `some d` when the expenditure became eligible
through a programme amendment requested on `d` (Art. 65(9)); otherwise the general rule applies.
YEI expenditure is eligible from 1 September 2013 (Art. 65(3)). -/
def eligibleFrom (kind : OpKind) (programmeSubmitted : Date) (amendment : Option Date) : Date :=
  match kind with
  | .yei => yeiStart
  | _ =>
    match amendment, specialStart kind with
    | none, _ => generalStart programmeSubmitted
    | some a, none => a
    | some _, some s => s

/-- Art. 65(2): expenditure paid on `paid` is eligible (as to time). -/
def eligiblePaid (kind : OpKind) (programmeSubmitted : Date) (amendment : Option Date)
    (paid : Date) : Bool :=
  onOrBefore (eligibleFrom kind programmeSubmitted amendment) paid && onOrBefore paid eligibilityEnd

/-- Art. 65(2): nothing paid after 31 December 2023 is eligible, whatever the operation. -/
theorem not_eligible_after_2023 (k : OpKind) (s : Date) (a : Option Date) (p : Date)
    (h : eligibilityEnd.key < p.key) : eligiblePaid k s a p = false := by
  unfold eligiblePaid onOrBefore
  have : ¬ p.key ≤ eligibilityEnd.key := by omega
  simp [this]

/-- Art. 65(9): an ordinary operation made eligible by an amendment is eligible only from the
amendment request, even when the programme was submitted earlier. -/
theorem ordinary_amendment_start (s a : Date) :
    eligibleFrom .ordinary s (some a) = a := rfl

/-- Art. 65(6) bar on operations completed before the application. It does not apply to COVID-19
crisis operations (Art. 25a(7)), operations for migrants from the Russian aggression
(Art. 65(10a)), energy crisis operations (Art. 25b(5)) and REACT-EU operations started from
1 February 2020 (Art. 92b(13)(d)). -/
def completionBarApplies (kind : OpKind) (started : Date) : Bool :=
  match kind with
  | .covidCrisis | .ukraineMigration | .energyCrisis => false
  | .reactEU => !onOrBefore ⟨2020, 2, 1⟩ started
  | _ => true

/-- Art. 65(6): the operation can be selected. -/
def maySelect (kind : OpKind) (started : Date) (completedBeforeApplication : Bool) : Bool :=
  !(completionBarApplies kind started && completedBeforeApplication)

/-- An ordinary operation completed before the application is never selected. -/
theorem ordinary_completed_not_selected (st : Date) : maySelect .ordinary st true = false := rfl

/-! ## Accounting years, closure documents and payment deadlines -/

/-- Art. 2(29): first accounting year (start of eligibility to 30 June 2015). -/
def firstAY : Nat := 2015

/-- Art. 2(29): the final accounting year, 1 July 2023 to 30 June 2024. -/
def finalAY : Nat := 2024

/-- The accounting year (named by its end year) in which a date falls. -/
def ayOf (d : Date) : Nat := max firstAY (if 7 ≤ d.month then d.year + 1 else d.year)

/-- Last day of accounting year `y`. -/
def ayEnd (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 135(2), (6): deadline for the final application for an interim payment of accounting
year `y`: 31 July following its end, and 31 July 2025 for the final accounting year (STEP). -/
def finalInterimDeadline (y : Nat) : Date :=
  if y = finalAY then ⟨2025, 7, 31⟩ else ⟨y, 7, 31⟩

/-- Art. 138 with Financial Regulation Art. 63(5), (7): accounts, management declaration and
audit opinion for accounting year `y` are due by 15 February of the next year, extendable
exceptionally by the Commission to 1 March; for the final accounting year, 15 February 2026
(Art. 138 second subparagraph, STEP). Assumption: the 1 March extension of the Financial
Regulation also applies to the derogating date. -/
def docsDeadline (y : Nat) (extended : Bool) : Date :=
  let base := if y = finalAY then 2026 else y + 1
  if extended then ⟨base, 3, 1⟩ else ⟨base, 2, 15⟩

/-- Art. 84: the Commission informs the Member State whether it accepts the accounts by 31 May of
the year following the end of the accounting period. -/
def acceptanceDeadline (y : Nat) : Date := ⟨y + 1, 5, 31⟩

/-- STEP gave the final accounting year one more year for the closure documents. -/
theorem final_docs_one_year_later :
    docsDeadline finalAY false = ⟨2026, 2, 15⟩ ∧ docsDeadline 2023 false = ⟨2024, 2, 15⟩ :=
  ⟨rfl, rfl⟩

/-- For every ordinary accounting year the acceptance deadline of Art. 84 follows the documents
deadline, even extended. -/
theorem acceptance_after_docs (y : Nat) (h : y ≠ finalAY) (e : Bool) :
    (docsDeadline y e).key < (acceptanceDeadline y).key := by
  unfold docsDeadline acceptanceDeadline Date.key
  simp only [h, ite_false]
  cases e <;> simp <;> omega

/-- Counterexample: read literally, Art. 84 (31 May 2025) falls before the derogating closure
documents deadline of Art. 138 (15 February 2026) for the final accounting year. STEP did not
adapt Art. 84; the model flags the conflict and does not resolve it. -/
theorem final_acceptance_conflict :
    (acceptanceDeadline finalAY).key < (docsDeadline finalAY false).key := by decide

/-- Art. 132(1): the beneficiary is paid within 90 days of the payment claim (subject to
interruption under Art. 132(2)). -/
def beneficiaryPaymentDue (claim : Date) : Date := claim.addDays 90

/-- Art. 135(5): the Commission makes the interim payment within 60 days of registration. -/
def interimPaymentDue (registered : Date) : Date := registered.addDays 60

/-- Art. 83(1): an interruption lasts at most six months, plus three if the Member State
agrees. -/
def interruptionMaxEnd (start : Date) (msAgrees : Bool) : Date :=
  start.addMonths (if msAgrees then 9 else 6)

/-- Art. 139(7): annual pre-financing is cleared and any additional amount paid within 30 days of
the acceptance of the accounts. -/
def clearanceDue (accepted : Date) : Date := accepted.addDays 30

/-- Art. 141(2): the final balance is paid within three months of the acceptance of the accounts
of the final accounting year or one month of the acceptance of the final implementation report,
whichever is later. -/
def finalBalanceDue (accountsAccepted reportAccepted : Date) : Date :=
  later (accountsAccepted.addMonths 3) (reportAccepted.addMonths 1)

/-- Art. 141(2): the final balance is never due before either of its two triggers. -/
theorem finalBalanceDue_after (a r : Date) :
    (a.addMonths 3).key ≤ (finalBalanceDue a r).key ∧
    (r.addMonths 1).key ≤ (finalBalanceDue a r).key :=
  ⟨later_ge_left _ _, later_ge_right _ _⟩

/-! ## Decommitment (Arts. 86, 87, 136, 92b(5)) -/

/-- Art. 136(1): commitments of budget year `c` must be used by pre-financing, interim payments or
payment applications by 31 December of the third following year (n+3). Commitments of 2021 and
2022 are REACT-EU resources, decommitted only at closure (Art. 92b(5)): `none`. -/
def decommitDeadline (c : Nat) : Option Date :=
  if c ≤ 2020 then some ⟨c + 3, 12, 31⟩ else none

/-- The last n+3 deadline (2020 commitments) coincides with the end of eligibility. -/
theorem last_n3_is_eligibility_end : decommitDeadline 2020 = some eligibilityEnd := rfl

/-- REACT-EU commitments escape the n+3 rule. -/
theorem reactEU_no_n3 : decommitDeadline 2021 = none ∧ decommitDeadline 2022 = none := ⟨rfl, rfl⟩

/-- Art. 136(1) with Art. 87(1): the amount decommitted from cumulative commitments, given the
cumulative amount covered by pre-financing, interim payments and payment applications by the
deadline, and the amounts excepted (legal proceedings or force majeure). -/
def decommitted (committed covered excepted : Nat) : Nat := committed - (covered + excepted)

/-- No decommitment iff the commitments are covered (or excepted). -/
theorem decommitted_zero_iff (c v e : Nat) : decommitted c v e = 0 ↔ c ≤ v + e := by
  unfold decommitted; omega

/-- More coverage never increases the decommitment. -/
theorem decommitted_antitone {v w : Nat} (c e : Nat) (h : v ≤ w) :
    decommitted c w e ≤ decommitted c v e := by
  unfold decommitted; omega

/-- Art. 87(1) third subparagraph: the reduction may be requested once if the suspension or force
majeure lasted no longer than a year, otherwise as many times as its duration in years. -/
def exceptionRequests (years : Nat) : Nat := max 1 years

/-- Art. 136(2): the commitments still open on 31 December 2023 are decommitted if any closure
document of Art. 141(1) was not submitted by the deadline. -/
def closureDecommitment (openOn2023 : Nat) (docsOnTime : Bool) : Nat :=
  if docsOnTime then 0 else openOn2023

/-! ## Region categories (Art. 90) -/

/-- Categories of NUTS 2 regions under the Investment for growth and jobs goal. -/
inductive Category where
  | lessDeveloped
  | transition
  | moreDeveloped
  deriving DecidableEq, Repr

/-- Art. 90(2): category from GDP per head in PPS 2007-2009 as per mille of the EU-27 average:
below 75 % less developed, 75 % to 90 % transition, above 90 % more developed (a region exactly
at 75 % or 90 % is a transition region, "between 75 % and 90 %"). -/
def categoryOf (gdpPermille : Nat) : Category :=
  if gdpPermille < 750 then .lessDeveloped
  else if gdpPermille ≤ 900 then .transition
  else .moreDeveloped

/-- Art. 90(3): Cohesion Fund eligibility, GNI per head below 90 % of the EU-27 average. -/
def cohesionFundEligible (gniPermille : Nat) : Bool := decide (gniPermille < 900)

/-- The Funds of Part Three. -/
inductive Fund where
  | erdf
  | esf
  | cf
  deriving DecidableEq, Repr

/-- What Art. 120(3) needs to know about the area of a priority axis. -/
structure Area where
  category : Category
  /-- Art. 120(3)(b): average GDP per head of the Member State 2007-2009 below 85 % EU-27. -/
  msLowGdp : Bool := false
  /-- Outermost region (Art. 349 TFEU). -/
  outermost : Bool := false
  /-- Art. 120(3)(c): GDP per head used for 2007-2013 below 75 % of EU-25 but above 75 % of
  EU-27 (statistical effect), or transitional support under Art. 8(1) of Reg. 1083/2006. -/
  formerConvergence : Bool := false
  /-- Art. 120(3) second subparagraph: Cyprus. -/
  cyprus : Bool := false
  deriving DecidableEq, Repr

/-! ## Co-financing (Arts. 120, 121, 25a, 25b, 92b(12)) -/

/-- Art. 120(3): maximum co-financing rate (percent) for a priority axis of the Investment for
growth and jobs goal, by Fund and area. -/
def maxRate (f : Fund) (a : Area) : Nat :=
  if f = .cf then 85
  else if a.cyprus || a.outermost then 85
  else match a.category with
    | .lessDeveloped => if a.msLowGdp then 85 else 80
    | .transition => if a.formerConvergence then 80 else 60
    | .moreDeveloped => if a.formerConvergence then 80 else 50

/-- Art. 120(3) fourth subparagraph: European territorial cooperation, at most 85 %. -/
def etcMaxRate : Nat := 85

/-- Art. 120(4): additional allocation for regions of Protocol No 6 (1994 Act of Accession). -/
def protocol6MaxRate : Nat := 50

/-- Art. 120(5): plus ten percentage points where the whole axis is delivered through financial
instruments or community-led local development. -/
def maxRateAxis (f : Fund) (a : Area) (fiOrClld : Bool) : Nat :=
  maxRate f a + (if fiOrClld then 10 else 0)

/-- Separate axes with their own rates. -/
inductive SpecialAxis where
  /-- Art. 120(7): Union-level financial instruments. -/
  | unionFI
  /-- Art. 120(8): reconstruction after natural disasters (ERDF). -/
  | naturalDisaster
  /-- Art. 120(9): socioeconomic integration of third-country nationals (FAST-CARE). -/
  | tcnIntegration
  /-- Art. 25b(3): energy crisis support. -/
  | energyCrisis
  /-- Art. 92b(12): REACT-EU. -/
  | reactEU
  deriving DecidableEq, Repr

/-- Maximum rate of a special axis. -/
def specialMaxRate : SpecialAxis → Nat
  | .naturalDisaster => 95
  | _ => 100

/-- Art. 25a(1), (1a), (1b): a 100 % rate could be applied to expenditure declared for the
accounting years 2020-2021, 2021-2022 and 2023-2024 (named 2021, 2022, 2024). -/
def temporary100 (ay : Nat) : Bool := ay == 2021 || ay == 2022 || ay == 2024

/-- Counterexample: there was no 100 % rate for the accounting year 2022-2023. -/
theorem no_100_in_2022_23 : temporary100 2023 = false := rfl

/-- Rate applicable to declared expenditure: 100 % in a temporary year if the Member State used
it, otherwise the rate fixed in the programme. -/
def applicableRate (ay : Nat) (msUses100 : Bool) (programmeRate : Nat) : Nat :=
  if temporary100 ay && msUses100 then 100 else programmeRate

/-- Art. 120(6): the Fund contribution is at least 20 % of eligible public expenditure. -/
def meetsFloor (contribution publicExp : Nat) : Bool := decide (publicExp ≤ 5 * contribution)

/-- The caps of Art. 120(3) range from 50 % to 85 %. -/
theorem maxRate_bounds (f : Fund) (a : Area) : 50 ≤ maxRate f a ∧ maxRate f a ≤ 85 := by
  unfold maxRate
  split
  · omega
  · split
    · omega
    · cases a.category <;> simp <;> split <;> omega

/-- With financial instruments or CLLD the cap never exceeds 95 %. -/
theorem maxRateAxis_le (f : Fund) (a : Area) (b : Bool) : maxRateAxis f a b ≤ 95 := by
  unfold maxRateAxis
  have := (maxRate_bounds f a).2
  cases b <;> simp <;> omega

/-- The cap is never below the floor of Art. 120(6), so both can be respected together. -/
theorem floor_below_cap (f : Fund) (a : Area) : 20 ≤ maxRate f a := by
  have := (maxRate_bounds f a).1; omega

/-- Less developed regions never have a lower cap than transition regions, nor transition
regions than more developed regions (same Fund and flags). -/
theorem maxRate_category_order (f : Fund) (a : Area) :
    maxRate f { a with category := .transition } ≤ maxRate f { a with category := .lessDeveloped } ∧
    maxRate f { a with category := .moreDeveloped } ≤ maxRate f { a with category := .transition } := by
  unfold maxRate
  constructor <;> split <;> (try omega) <;> split <;> (try omega) <;> simp <;>
    (try split) <;> (try split) <;> omega

/-- Cohesion Fund axes are always at 85 %, whatever the region. -/
theorem cf_85 (a : Area) : maxRate .cf a = 85 := by simp [maxRate]

/-- Art. 90(2): a richer region never falls into a more favourable category (by rate). -/
theorem categoryOf_mono {x y : Nat} (h : x ≤ y) (f : Fund) (a : Area) :
    maxRate f { a with category := categoryOf y } ≤ maxRate f { a with category := categoryOf x } := by
  have ho := maxRate_category_order f a
  unfold categoryOf
  by_cases hx : x < 750
  · by_cases hy : y < 750
    · simp [hx, hy]
    · by_cases hy2 : y ≤ 900
      · simp [hx, hy, hy2]; exact ho.1
      · simp [hx, hy, hy2]; omega
  · have hy : ¬ y < 750 := by omega
    by_cases hx2 : x ≤ 900
    · by_cases hy2 : y ≤ 900
      · simp [hx, hy, hx2, hy2]
      · simp [hx, hy, hx2, hy2]; exact ho.2
    · have hy2 : ¬ y ≤ 900 := by omega
      simp [hx, hy, hx2, hy2]

/-! ## Interim payments and the final balance (Arts. 130, 135(6), 139) -/

/-- Expenditure times a rate in percent (rounded down). -/
def atRate (expenditure rate : Nat) : Nat := expenditure * rate / 100

/-- Art. 130(1): interim payment, 90 % of the co-financed amount (rounded down). -/
def interimPayment (expenditure rate : Nat) : Nat := expenditure * rate * 90 / 10000

/-- The interim payment never exceeds the co-financed amount. -/
theorem interim_le (e r : Nat) : interimPayment e r ≤ atRate e r := by
  unfold interimPayment atRate
  generalize e * r = x
  omega

/-- The 10 % held back at interim stage: the interim payment plus a tenth of the co-financed
amount covers it, up to one euro of rounding. -/
theorem retention_tenth (e r : Nat) : atRate e r ≤ interimPayment e r + atRate e r / 10 + 1 := by
  unfold interimPayment atRate
  generalize e * r = x
  omega

/-- Art. 130(2): the Fund contribution to a priority through interim payments and the final
balance is at most the eligible public expenditure declared or the programme contribution,
whichever is lower. -/
def ordinaryCap (publicExp decided : Nat) : Nat := min publicExp decided

/-- Art. 130(3) first subparagraph (STEP): in the final accounting year the final balance of a
priority (per Fund and category of region) may exceed the programme contribution by up to 15 %. -/
def closurePriorityCap (publicExp decided : Nat) : Nat := min publicExp (decided * 115 / 100)

/-- Art. 130(3) second subparagraph: at programme level (per Fund and category of region) the
total stays within the declared public expenditure and the programme contribution. Each priority
is given as (eligible public expenditure, contribution decided). -/
def closureTotal (priorities : List (Nat × Nat)) (programmeContribution : Nat) : Nat :=
  min (priorities.map fun p => closurePriorityCap p.1 p.2).sum programmeContribution

/-- The closure flexibility never lowers the cap of a priority. -/
theorem closure_cap_ge_ordinary (p d : Nat) : ordinaryCap p d ≤ closurePriorityCap p d := by
  unfold ordinaryCap closurePriorityCap; omega

/-- Flexibility is bounded: a priority never receives more than 115 % of its contribution. -/
theorem closure_cap_le_115 (p d : Nat) : 100 * closurePriorityCap p d ≤ 115 * d := by
  unfold closurePriorityCap; omega

/-- The programme total at closure never exceeds the programme contribution. -/
theorem closureTotal_le (ps : List (Nat × Nat)) (c : Nat) : closureTotal ps c ≤ c := by
  unfold closureTotal; omega

/-- Art. 135(6): 2025 interim payments from resources other than REACT-EU are capped at 1 % of
the total financial appropriations of the programme per Fund. -/
def cap2025 (appropriations : Nat) : Nat := appropriations / 100

/-- Art. 135(6): the part of an amount due in 2025 that is paid (within what is left under the
cap); the rest is used only for clearing pre-financing at closure. -/
def paid2025 (due alreadyPaid appropriations : Nat) : Nat :=
  min due (cap2025 appropriations - alreadyPaid)

/-- Art. 135(6): what is not paid is kept for clearing; nothing is lost. -/
def keptForClearing (due alreadyPaid appropriations : Nat) : Nat :=
  due - paid2025 due alreadyPaid appropriations

theorem paid2025_split (d p a : Nat) :
    paid2025 d p a + keptForClearing d p a = d := by
  unfold keptForClearing paid2025; omega

/-- Payments in 2025 never exceed the 1 % cap overall. -/
theorem paid2025_within_cap (d p a : Nat) (hp : p ≤ cap2025 a) :
    p + paid2025 d p a ≤ cap2025 a := by
  unfold paid2025; omega

/-! ## Pro-rata ceilings (Art. 25a(1a), Art. 25b(8)) -/

/-- Scale claims down pro rata when their total exceeds the ceiling (Art. 25a(1a) fourth
subparagraph: additional 100 % payments "where necessary on a pro-rata basis"). -/
def prorata (claims : List Nat) (ceiling : Nat) : List Nat :=
  if claims.sum ≤ ceiling then claims else claims.map fun c => c * ceiling / claims.sum

theorem div_add_div_le (a b t : Nat) : a / t + b / t ≤ (a + b) / t := by
  rcases Nat.eq_zero_or_pos t with h | h
  · subst h; simp
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a t) (Nat.div_mul_le_self b t)

theorem sum_map_div_le (cs : List Nat) (k t : Nat) :
    (cs.map fun c => c * k / t).sum ≤ cs.sum * k / t := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    simp only [List.map_cons, List.sum_cons]
    calc c * k / t + (cs.map fun c => c * k / t).sum ≤ c * k / t + cs.sum * k / t :=
          Nat.add_le_add_left ih _
      _ ≤ (c * k + cs.sum * k) / t := div_add_div_le _ _ _
      _ = (c + cs.sum) * k / t := by rw [Nat.add_mul]

/-- Art. 25a(1a): after pro-rating, the payments respect the ceiling. -/
theorem prorata_within (cs : List Nat) (cap : Nat) : (prorata cs cap).sum ≤ cap := by
  unfold prorata
  split
  · assumption
  · rename_i h
    have hpos : 0 < cs.sum := by omega
    calc (cs.map fun c => c * cap / cs.sum).sum ≤ cs.sum * cap / cs.sum := sum_map_div_le _ _ _
      _ = cap := Nat.mul_div_cancel_left cap hpos

/-- Art. 25a(1a): ceilings of additional payments from the 100 % rate of 2021-2022. -/
def ceiling100_2022 : Nat := 5000000000
def ceiling100_2023 : Nat := 1000000000

/-- Art. 25b(8): ceiling of 2023 payments for the energy crisis axes. -/
def ceilingEnergy2023 : Nat := 5000000000

/-! ## Pre-financing (Art. 134, Art. 92b(7)), in thousandths of a percent -/

/-- Art. 134(1), (1a): initial pre-financing instalment of year `y`, in 1/1000 % of support for
the whole period: 1 % in 2014, 2015 and 2016; 1,5 % in 2014 and 2015 for Member States under
financial assistance (`assisted`, assessed for that year); plus 3,5 % in 2015 and 2016 for
Greece. -/
def initialPct (y : Nat) (assisted greece : Bool) : Nat :=
  match y with
  | 2014 => if assisted then 1500 else 1000
  | 2015 => (if assisted then 1500 else 1000) + (if greece then 3500 else 0)
  | 2016 => 1000 + (if greece then 3500 else 0)
  | _ => 0

/-- Art. 134(2) as amended by 2020/1542: annual pre-financing paid before 1 July of each year
2016 to 2023. -/
def annualPct : Nat → Nat
  | 2016 => 2000
  | 2017 => 2625
  | 2018 => 2750
  | 2019 => 2875
  | 2020 => 3000
  | 2021 => 2000
  | 2022 => 2000
  | 2023 => 2000
  | _ => 0

/-- Art. 134(3), Art. 92b(7) fourth subparagraph: base of the annual pre-financing of year `y`:
up to 2020 the support excludes the performance reserve initially allocated; for 2021 to 2023 it
includes the reserve and the REACT-EU resources. `support` excludes REACT-EU. -/
def annualBase (y support reserve react : Nat) : Nat :=
  if y ≤ 2020 then support - reserve else support + react

/-- Amount at a rate in 1/1000 %. -/
def atMilli (base milli : Nat) : Nat := base * milli / 100000

/-- Total initial pre-financing: 3 % normally, 4 % with financial assistance in 2014 and 2015,
11 % for Greece under assistance. -/
theorem initial_totals :
    initialPct 2014 false false + initialPct 2015 false false + initialPct 2016 false false = 3000 ∧
    initialPct 2014 true false + initialPct 2015 true false + initialPct 2016 false false = 4000 ∧
    initialPct 2014 true true + initialPct 2015 true true + initialPct 2016 false true = 11000 := by
  decide

/-- Total annual pre-financing 2016 to 2023: 19,25 %. -/
theorem annual_total : ((List.range' 2016 8).map annualPct).sum = 19250 := by decide

/-- No annual pre-financing outside 2016 to 2023. -/
theorem annual_zero_outside (y : Nat) (h : y < 2016 ∨ 2023 < y) : annualPct y = 0 := by
  unfold annualPct
  split <;> omega

/-- Art. 92b(7): REACT-EU initial pre-financing, 11 % of the 2021 REACT-EU allocation, plus 4 %
in 2022 (34 % where arrivals from Ukraine between 24 February and 23 March 2022 exceeded 1 % of
the national population). Percentages. -/
def reactInitialPct (arrivals population : Nat) : Nat :=
  11 + (if population < 100 * arrivals then 34 else 4)

/-! ## Performance reserve (Arts. 20, 22) -/

/-- Art. 20: the reserve is 6 % of the resources net of the excluded ones (YEI, Commission
technical assistance, CAP transfers, the CEF transfer, FEAD and urban innovative actions). -/
def reserveBase (resources excluded : Nat) : Nat := resources - excluded

/-- Art. 22(1): the reserve of a priority (other than technical assistance and SME initiative
programmes) is between 5 % and 7 % of its allocation. -/
def priorityReserveOk (allocation reserve : Nat) : Bool :=
  decide (5 * allocation ≤ 100 * reserve) && decide (100 * reserve ≤ 7 * allocation)

/-- Art. 22(1): the total by Fund and category of region is 6 % (rounded down). -/
def totalReserveOk (base reserve : Nat) : Bool := reserve == base * 6 / 100

/-- If every priority is within 5 % to 7 %, so is the total: the per-priority band is consistent
with the 6 % total. Priorities given as (allocation, reserve). -/
theorem reserve_band_sum (ps : List (Nat × Nat)) (h : ∀ p ∈ ps, priorityReserveOk p.1 p.2 = true) :
    5 * (ps.map Prod.fst).sum ≤ 100 * (ps.map Prod.snd).sum ∧
    100 * (ps.map Prod.snd).sum ≤ 7 * (ps.map Prod.fst).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ih' := ih (fun q hq => h q (by simp [hq]))
    simp only [priorityReserveOk, Bool.and_eq_true, decide_eq_true_eq] at hp
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Art. 22(3), (4): fate of a priority's reserve after the 2019 performance review. -/
inductive ReserveFate where
  /-- Milestones achieved: definitively allocated. -/
  | allocated
  /-- Not achieved: the Member State proposes a reallocation by the given date. -/
  | reallocateBy (deadline : Date)
  deriving DecidableEq, Repr

/-- Art. 22(3), (4): the reallocation proposal is due three months after the Commission decision
of Art. 22(2). -/
def reserveFate (milestonesAchieved : Bool) (decision : Date) : ReserveFate :=
  if milestonesAchieved then .allocated else .reallocateBy (decision.addMonths 3)

/-- Art. 22(6): interim payments may be suspended for serious failure no earlier than five months
after the Commission's communication of the weaknesses. -/
def earliestSuspension (communication : Date) : Date := communication.addMonths 5

/-! ## Percentage limits -/

/-- `part` is at most `pct` percent of `whole`. -/
def withinPct (part whole pct : Nat) : Bool := decide (100 * part ≤ pct * whole)

/-- Art. 119(1), (5): technical assistance allowance of a Member State: 4 % of the Funds under
the Investment for growth and jobs goal; where that total is at most EUR 1 000 000 000, up to
6 % or EUR 50 000 000, whichever is lower. -/
def taAllowance (total : Nat) : Nat :=
  if total ≤ 1000000000 then max (total * 4 / 100) (min (total * 6 / 100) 50000000)
  else total * 4 / 100

/-- Art. 119(5) is a favour: for small envelopes the derogation never gives less than 4 %, and
indeed `max` is not needed since 4 % stays below both limits. -/
theorem ta_small_favour (t : Nat) (h : t ≤ 1000000000) :
    t * 4 / 100 ≤ min (t * 6 / 100) 50000000 := by omega

/-- Art. 119(2): per Fund and category of region, technical assistance at most 10 %. -/
def taFundOk (ta fundAllocation : Nat) : Bool := withinPct ta fundAllocation 10

/-- Art. 70(2)(b): operations outside the programme area, at most 15 % of the priority's support
(ERDF, CF, EAFRD, EMFF) at adoption. -/
def outsideAreaOk (outside prioritySupport : Nat) : Bool := withinPct outside prioritySupport 15

/-- Art. 93(2): transfer between categories of regions, at most 3 % of the category's
appropriation. -/
def categoryTransferOk (transfer appropriation : Nat) : Bool := withinPct transfer appropriation 3

/-- Art. 94(3): an ETC to IGJ transfer requires an ETC share of at least 35 % of the combined
total before and 25 % after. -/
def goalTransferOk (etc igj transfer : Nat) : Bool :=
  decide (transfer ≤ etc) && decide (35 * (etc + igj) ≤ 100 * etc) &&
    decide (25 * (etc + igj) ≤ 100 * (etc - transfer))

/-- Art. 94(3): an allowed transfer leaves the ETC share at 25 % at least; starting from the
minimum share of 35 %, at most 10 % of the combined total can move. -/
theorem goalTransfer_bound (etc igj t : Nat) (h : goalTransferOk etc igj t = true) :
    100 * t + 25 * (etc + igj) ≤ 100 * etc := by
  simp [goalTransferOk] at h
  omega

theorem goalTransfer_at_minimum (etc igj t : Nat) (h : goalTransferOk etc igj t = true)
    (hmin : 100 * etc = 35 * (etc + igj)) : 10 * t ≤ etc + igj := by
  have := goalTransfer_bound etc igj t h
  omega

/-- Art. 98(2): cross-financing ERDF/ESF at most 10 % of Union funding per priority axis. -/
def crossFinancingOk (amount axisFunding : Nat) : Bool := withinPct amount axisFunding 10

/-- Art. 30(5) (CRII+): transfer between priorities of the same Fund without a Commission
decision: at most 8 % of the priority allocation as of 1 February 2020 and at most 4 % of the
programme budget. -/
def priorityTransferOk (amount priorityAlloc programmeBudget : Nat) : Bool :=
  withinPct amount priorityAlloc 8 && withinPct amount programmeBudget 4

/-- Art. 25b(3): energy crisis axes at most 10 % of the Member State's ERDF, ESF and Cohesion
Fund resources (REACT-EU included) for 2014-2020. -/
def energyAxesOk (axes total : Nat) : Bool := withinPct axes total 10

/-- Art. 120(8): natural disaster axis at most 5 % of the Member State's total ERDF
allocation. -/
def disasterAxisOk (amount erdfTotal : Nat) : Bool := withinPct amount erdfTotal 5

/-- Art. 69(3)(b): land purchase eligible up to 10 % of the operation's eligible expenditure,
15 % for derelict or former industrial sites with buildings. -/
def landOk (land total : Nat) (derelict : Bool) : Bool :=
  withinPct land total (if derelict then 15 else 10)

/-! ## Simplified cost options (Arts. 67(2a), 68, 68a, 68b, 68c) -/

/-- Art. 67(2a): ERDF and ESF grants with public support up to EUR 100 000 must use unit costs,
lump sums or flat rates, unless the operation is fully procured (Art. 67(4)) or the support is
State aid other than de minimis. -/
def scoMandatory (publicSupport : Nat) (fullyProcured nonDeMinimisAid : Bool) : Bool :=
  decide (publicSupport ≤ 100000) && !fullyProcured && !nonDeMinimisAid

/-- Art. 68: indirect costs at a flat rate: up to 25 % of direct costs (with a calculation),
or up to 15 % of direct staff costs (no calculation). -/
def indirectMax (directCosts directStaff : Nat) (calculated : Bool) : Nat :=
  if calculated then directCosts * 25 / 100 else directStaff * 15 / 100

/-- Art. 68a(1): direct staff costs at up to 20 % of the other direct costs. -/
def staffFlatMax (otherDirect : Nat) : Nat := otherDirect * 20 / 100

/-- Art. 68a(2): hourly rate, annual gross employment costs divided by 1 720 hours (pro rata for
part time: `partTimePct` percent of full time). -/
def hourlyRate (annualCost partTimePct : Nat) : Nat := annualCost * 100 / (1720 * partTimePct)

/-- Art. 68a(3): hours declared per person and year at most those used for the rate. -/
def hoursOk (declared partTimePct : Nat) : Bool := decide (100 * declared ≤ 1720 * partTimePct)

/-- Art. 68b(1): remaining costs at a flat rate of up to 40 % of direct staff costs. -/
def remainingFlatMax (directStaff : Nat) : Nat := directStaff * 40 / 100

/-- Art. 68c (FAST-CARE): EUR 100 per full or partial week of stay, for at most 26 weeks from
arrival in the Union, for each person under temporary protection. -/
def unitCostWeeks (daysSinceArrival : Nat) : Nat := min 26 ((daysSinceArrival + 6) / 7)

def unitCostAmount (daysSinceArrival : Nat) : Nat := 100 * unitCostWeeks daysSinceArrival

/-- Art. 68c: at most EUR 2 600 per person. -/
theorem unitCost_le (d : Nat) : unitCostAmount d ≤ 2600 := by
  unfold unitCostAmount unitCostWeeks; omega

/-- Art. 98(4) third subparagraph (FAST-CARE): at least 30 % of a dedicated migration axis goes to
operations with local authorities or local civil society organisations as beneficiaries. -/
def localShareOk (axis loc : Nat) : Bool := decide (3 * axis ≤ 10 * loc)

/-- Art. 98(4): if the 30 % condition fails, reimbursement is reduced proportionately so that the
condition is respected: the axis amount is cut to the largest amount of which `loc` is 30 %.
Assumption: this reading of "reduced proportionately". -/
def migrationAxisBase (axis loc : Nat) : Nat :=
  if localShareOk axis loc then axis else loc * 10 / 3

/-- After the reduction the 30 % condition holds, and the base never grows. -/
theorem migrationAxisBase_ok (axis loc : Nat) :
    localShareOk (migrationAxisBase axis loc) loc = true ∧ migrationAxisBase axis loc ≤ axis := by
  unfold migrationAxisBase localShareOk
  by_cases h : 3 * axis ≤ 10 * loc
  · simp [h]
  · simp [h]; omega

/-! ## Thresholds -/

/-- Art. 65(8)(i): the net revenue rule does not apply to operations of at most EUR 100 000. -/
def netRevenueRuleApplies (totalEligibleCost : Nat) : Bool := decide (100000 < totalEligibleCost)

/-- Art. 122(2): irregularities above EUR 10 000 of Fund contribution are notified (unless an
exception of points (a) to (c) applies). -/
def notifyIrregularity (contribution : Nat) (excepted : Bool) : Bool :=
  decide (10000 < contribution) && !excepted

/-- Art. 122(2): the Member State may decide not to recover up to EUR 250 (without interest) per
operation and accounting year. -/
def mayWaiveRecovery (amount : Nat) : Bool := decide (amount ≤ 250)

/-- Art. 123(5), Art. 124(3): support above EUR 250 000 000 (Funds) or EUR 100 000 000 (EMFF) is
a large programme. -/
def largeProgramme (support : Nat) (emff : Bool) : Bool :=
  decide ((if emff then 100000000 else 250000000) < support)

/-- Art. 148(1): an operation is audited at most once before the accounts of its completion year
if its total eligible expenditure is at most EUR 400 000 (ERDF, CF), EUR 300 000 (ESF) or
EUR 200 000 (EMFF); `emff` overrides the Fund. -/
def singleAuditThreshold (f : Fund) (emff : Bool) : Nat :=
  if emff then 200000 else match f with
    | .esf => 300000
    | _ => 400000

def singleAudit (f : Fund) (emff : Bool) (expenditure : Nat) : Bool :=
  decide (expenditure ≤ singleAuditThreshold f emff)

/-- Art. 131(4)(b): State aid advances at most 40 % of the aid. -/
def advanceOk (advance aid : Nat) : Bool := withinPct advance aid 40

/-- Art. 131(4)(c): an advance must be covered by expenditure within three years of the year of
payment or by 31 December 2023, whichever is earlier. -/
def advanceCoverDeadline (paidYear : Nat) : Date :=
  earlier ⟨paidYear + 3, 12, 31⟩ eligibilityEnd

/-! ## Durability (Art. 71) -/

/-- Art. 71(1): durability period in years: five, or three where the Member State reduces it for
SMEs maintaining investments or jobs; a State aid period overrides it. -/
def durabilityYears (sme msReduces : Bool) : Nat := if sme && msReduces then 3 else 5

/-- End of the Art. 71(1) period, from the final payment to the beneficiary. -/
def durabilityEnd (finalPayment : Date) (sme msReduces : Bool) (stateAidYears : Option Nat) :
    Date :=
  finalPayment.addMonths (12 * (stateAidYears.getD (durabilityYears sme msReduces)))

/-- Art. 71(2): relocation outside the Union within ten years (or the State aid period) triggers
repayment, except for SMEs. -/
def relocationEnd (finalPayment : Date) (sme : Bool) (stateAidYears : Option Nat) : Option Date :=
  if sme then none else some (finalPayment.addMonths (12 * stateAidYears.getD 10))

/-- Art. 71(4): no durability claim for financial instruments or non-fraudulent bankruptcy. -/
def durabilityApplies (financialInstrument nonFraudulentBankruptcy : Bool) : Bool :=
  !financialInstrument && !nonFraudulentBankruptcy

/-- Art. 71(1) second subparagraph: recovery in proportion to the period of non-compliance (in
months, out of the whole period). -/
def durabilityRecovery (contribution monthsBreached periodMonths : Nat) : Nat :=
  contribution * monthsBreached / periodMonths

/-- The recovery never exceeds the contribution. -/
theorem durabilityRecovery_le (c b p : Nat) (h : b ≤ p) : durabilityRecovery c b p ≤ c := by
  unfold durabilityRecovery
  rcases Nat.eq_zero_or_pos p with hp | hp
  · subst hp; simp
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm p c]
    exact Nat.mul_le_mul_left c h

/-- The SME option shortens, never lengthens, the period. -/
theorem durability_sme_shorter (s r : Bool) : durabilityYears s r ≤ 5 := by
  unfold durabilityYears; split <;> omega

/-! ## Availability of documents (Art. 140) -/

/-- Art. 140(1): documents are available until 31 December of the third year (operations below
EUR 1 000 000, unless the managing authority applies the general rule) or second year (other
operations) after the 31 December following the submission of the accounts in which the
(final) expenditure is included. Interruptions (legal proceedings, Commission request) are not
modelled. -/
def availabilityEnd (accountsSubmitted : Date) (totalEligible : Nat) (maElectsTwoYears : Bool) :
    Date :=
  let years := if totalEligible < 1000000 && !maElectsTwoYears then 3 else 2
  ⟨accountsSubmitted.year + years, 12, 31⟩

/-- Small operations never have a shorter retention than large ones. -/
theorem availability_small_longer (d : Date) (a b : Nat) (ha : a < 1000000) :
    (availabilityEnd d b false).year ≤ (availabilityEnd d a false).year := by
  unfold availabilityEnd
  simp [ha]
  split <;> omega

/-! ## Financial corrections and repayment (Arts. 145, 147) -/

/-- Art. 145(1), (2): the Member State comments within two months; where the correction is
extrapolated or flat-rate, a further two months for its own examination (save justified
cases). -/
def commentsDue (notified : Date) (flatOrExtrapolated : Bool) : Date :=
  notified.addMonths (if flatOrExtrapolated then 4 else 2)

/-- Art. 145(6): decision within six months of the hearing (or of the additional information);
without a hearing, the six months start two months after the invitation. -/
def correctionDecisionDue (hearing : Option Date) (invitation : Date) : Date :=
  match hearing with
  | some h => h.addMonths 6
  | none => (invitation.addMonths 2).addMonths 6

/-- Art. 147(1): repayment due date, the last day of the second month after the recovery order. -/
def repaymentDue (order : Date) : Date :=
  let d := order.addMonths 2
  ⟨d.year, d.month, daysInMonth d.year d.month⟩

/-- Art. 147(2): late-payment interest rate, ECB main refinancing rate plus 1,5 points (basis
points). -/
def lateInterestBp (ecbMroBp : Nat) : Nat := ecbMroBp + 150

/-! ## Financial framework (Arts. 91, 92, 92a, 92b) -/

/-- Art. 91(1): resources for cohesion 2014-2020, EUR in 2011 prices. -/
def cohesionResources : Nat := 330105627309

/-- Art. 91(1): global resources for the ERDF, the ESF and the Cohesion Fund. -/
def globalResources : Nat := 325938694233

/-- Art. 91(1), Art. 92(5): specific allocation for the YEI. -/
def yeiAllocation : Nat := 4166933076

/-- Art. 92(1): Investment for growth and jobs total. -/
def igjTotal : Nat := 317073545392

/-- Art. 92(9): European territorial cooperation total. -/
def etcTotal : Nat := 8865148841

/-- Art. 92(1)(a) to (e): the five IGJ envelopes with their stated percentages (basis points). -/
def igjSplit : List (String × Nat × Nat) :=
  [("less developed regions", 163359380738, 5152),
   ("transition regions", 34319221039, 1082),
   ("more developed regions", 51773321432, 1633),
   ("Cohesion Fund Member States", 66236030665, 2089),
   ("outermost and sparsely populated regions", 1385591518, 44)]

/-- Art. 91(1): global resources plus the YEI make the cohesion resources. -/
theorem resources_sum : globalResources + yeiAllocation = cohesionResources := by decide

/-- Art. 92(1), (9): IGJ and ETC exhaust the global resources exactly. -/
theorem goals_sum : igjTotal + etcTotal = globalResources := by decide

/-- Art. 92(1): the five envelopes sum exactly to the IGJ total. -/
theorem igj_split_sum : (igjSplit.map fun x => x.2.1).sum = igjTotal := by decide

/-- Art. 92(1): the stated percentages sum to 100 %. -/
theorem igj_pct_sum : (igjSplit.map fun x => x.2.2).sum = 10000 := by decide

/-- Art. 92(1): each envelope is its stated percentage of the IGJ total, rounded to the nearest
basis point. -/
theorem igj_pct_rounded :
    igjSplit.all (fun x => (x.2.1 * 10000 + igjTotal / 2) / igjTotal == x.2.2) = true := by decide

/-- Counterexample: the headline percentages of Art. 92(1) (96,09 %) and 92(9) (2,69 %) do not
reproduce the amounts against the global resources of Art. 91(1) (they are 97,28 % and 2,72 %).
The model takes the euro amounts as authoritative. -/
theorem headline_pct_mismatch :
    (igjTotal * 10000 + globalResources / 2) / globalResources = 9728 ∧
    (etcTotal * 10000 + globalResources / 2) / globalResources = 272 := by decide

/-- Art. 92(6), (7), (8): CEF transfer, minimum aid for the most deprived, innovative urban
actions. -/
def cefTransfer : Nat := 10000000000
def feadMinimum : Nat := 2500000000
def feadVoluntaryMax : Nat := 1000000000
def urbanInnovative : Nat := 330000000

/-- Art. 92b(2): REACT-EU commitments 2021 and 2022 (EUR, 2018 prices). -/
def react2021 : Nat := 37500000000
def react2022 : Nat := 10000000000

/-- Art. 92a: REACT-EU amounts to EUR 47 500 000 000. -/
theorem react_total : react2021 + react2022 = 47500000000 := by decide

/-- Art. 91(3), Art. 92b(3): 0,35 % to Commission technical assistance (basis points: 35). -/
def commissionTaBp : Nat := 35

/-- Art. 92b(6): up to 4 % of the ERDF and ESF REACT-EU resources for Member State technical
assistance; up to 6 % of the REACT-EU ERDF added to a cross-border programme. -/
def reactTaOk (ta reactErdfEsf : Nat) (crossBorder : Bool) : Bool :=
  withinPct ta reactErdfEsf (if crossBorder then 6 else 4)

/-- Art. 92b(2) third subparagraph: REACT-EU operations may be selected up to the end of 2023. -/
def reactSelectable (selected : Date) : Bool := onOrBefore selected ⟨2023, 12, 31⟩

end EuLaw.Regional.CPR2014
