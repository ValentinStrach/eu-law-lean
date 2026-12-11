import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Programmes.HorizonEurope
import EuLawLean.Programmes.Erasmus
import EuLawLean.Programmes.CreativeEurope
import EuLawLean.Regional.SolidarityFund

/-!
# Regulation (EU, Euratom) 2020/2093: the multiannual financial framework 2021 to 2027

## Sources

* Council Regulation (EU, Euratom) 2020/2093 of 17 December 2020 laying down the multiannual
  financial framework for the years 2021 to 2027, OJ L 433I, 22.12.2020, p. 11, CELEX 32020R2093,
  ELI <http://data.europa.eu/eli/reg/2020/2093/oj>.
* Version used: consolidated version 02020R2093-20260424, retrieved from CELLAR on 11 December
  2026. It includes the three amending acts recorded by CELLAR: Council Regulation (EU, Euratom)
  2022/2496 (M1), Council Regulation (EU, Euratom) 2024/765 (M2, mid-term revision: Annex I,
  Annex II, Arts. 5, 9, 10a, 10b, 11(3) and (3a), 12(1)) and Council Regulation (EU) 2026/469 of
  23 April 2026 (M3: Art. 2(3) fourth subparagraph on the Ukraine Support Loan guarantee, Art. 10c
  on the Ukraine Support Loan Instrument). No later amending act is recorded. Only the
  consolidated text is modelled; the figures of the original 2020 text and of the earlier
  versions were not read and are not modelled.
* Reused modules: the Annex II amounts are bridged to the additional allocations already stated
  in `EuLaw.Programmes.HorizonEurope` (Art. 12(3) of Regulation 2021/695), `EuLaw.Programmes.Erasmus`
  (Art. 17(2) of Regulation 2021/817), `EuLaw.Programmes.CreativeEurope` (Art. 8(2) of
  Regulation 2021/818) and `EuLaw.Programmes.CERV` (Art. 7(2) of Regulation 2021/692); the
  European Solidarity Reserve of Art. 9(2) is bridged to `EuLaw.Regional.SolidarityFund`. Entry
  into force uses `EuLaw.Institutions.OfficialJournal.entryIntoForce`.
* Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is cited. The two judgments CELLAR links to the act
(C-156/21 and C-157/21, conditionality regulation) mention this Regulation only in the
procedural history and in the arguments of Hungary; they interpret none of its articles.

## Units

Amounts of Annex I and II and of Arts. 5, 8 to 12 and 18 are in EUR million at 2018 prices,
the unit of the text, as plain `Nat`; `toCents` converts them to the repository convention.
Arts. 2(3) and 10b state amounts in current prices; they are kept in their own unit. Percentages
of Annex II and Art. 11(2) are in basis points (36,36 % = 3 636; 0,04 % = 4).

## Checked figures and rules

* Art. 1: the MFF covers the years 2021 to 2027.
* Art. 2(1): the Institutions comply with the annual ceilings of Annex I, including the
  sub-ceiling of heading 3 (market related expenditure and direct payments).
* Art. 2(2): appropriations of the special instruments of Arts. 8, 9, 10, 10a, 10b, 10c and 12,
  and of the Single Margin Instrument (Art. 11), are entered over and above the ceilings.
* Art. 2(3): guarantees mobilised over and above the ceilings: financial assistance to Member
  States; Ukraine 2023 and 2024; Ukraine Facility 2024 to 2027, loans up to EUR 33 000 million
  (current prices, Regulation 2024/792); Ukraine Support Loan 2026 and 2027, up to
  EUR 90 000 000 000 (Regulation 2026/467, Art. 223(1) of Regulation 2024/2509).
* Art. 3: payments must not produce a call-in rate above the own resources ceiling of the Own
  Resources Decision; the ceilings are lowered where necessary.
* Art. 4: the seven technical adjustments (points (a) to (g)) on the basis of a fixed deflator of
  2 % per year; no further technical adjustment for the year concerned (Art. 4(4)).
* Art. 5: fines revenue (Regulations 1/2003 and 139/2004) entered in year n-1, minus the amount
  of Art. 141(1) of the Withdrawal Agreement, finances additional allocations for years n+1 from
  2022 to 2027; total EUR 10 155 million; each of 2022 to 2026 at least EUR 1 500 million and at
  most EUR 2 000 million; heading ceilings raised by the Annex II key, payment ceiling raised by
  the full amount.
* Annex I (as replaced by 2024/765): every commitment and payment row of the table, with the
  stated totals 2021-2027 (total commitments EUR 1 079 523 million, total payments
  EUR 1 065 558 million).
* Annex II (as replaced by 2024/765): seven programmes, distribution keys for 2022-2024 and
  2025-2027, totals Horizon Europe 3 000, InvestEU Fund 1 000, EU4Health 2 055, Erasmus+ 1 700,
  Creative Europe 600, Rights and Values 800, Integrated Border Management Fund 1 000;
  headings 1 (36,36 % / 41,79 %, 4 000), 2b (54,55 % / 47,76 %, 5 155), 4 (9,09 % / 10,45 %,
  1 000).
* Art. 6: suspended commitments transferred to later years; those of year n not entered beyond
  year n+2.
* Art. 7: allocations not used in 2021 transferred in equal proportions to 2022 to 2025 when
  new shared-management rules are adopted after 1 January 2021.
* Art. 8: EGF at most EUR 30 million a year.
* Art. 9: European Solidarity Reserve at most EUR 1 016 million a year, Emergency Aid Reserve
  at most EUR 508 million a year; carry-over to n+1, previous year drawn first, lapse after
  n+1; one quarter of the European Solidarity Reserve still available on 1 October; advance
  from the next year's amount up to EUR 400 million.
* Art. 10: Brexit Adjustment Reserve at most EUR 4 491 million.
* Art. 10a: EURI Instrument from 2025 for interest costs above EUR 2 332 million (2025),
  EUR 3 196 million (2026) and EUR 4 168 million (2027); decommitments drawn first.
* Art. 10b: Ukraine Reserve at most EUR 17 000 million (current prices) for 2024 to 2027, at
  most EUR 5 000 million a year, unused portions usable in later years until 2027.
* Art. 10c: Ukraine Support Loan Instrument, mobilised after the ceilings and then the other
  special instruments, only for debt service of the enhanced-cooperation loan.
* Art. 11: Single Margin Instrument (points (a) to (c)); recourse under (a) and (c) at most
  0,04 % of GNI in commitments and 0,03 % in payments; payment adjustments at most
  EUR 8 000 million (2025), EUR 13 000 million (2026), EUR 15 000 million (2027), offset against
  year n-1; Art. 11(3a) carry of the unused 2025 maximum into 2026.
* Art. 12: Flexibility Instrument EUR 915 million a year for 2021 to 2023 and EUR 1 346 million
  for 2024 to 2027, increased by the lapsed portions of the Art. 9 reserves; carry-over to n+2,
  oldest first.
* Arts. 13 to 17: revision grounds.
* Art. 18: space programme at most EUR 13 202 million and ITER at most EUR 5 000 million.
* Art. 20: unity of the budget.
* Art. 21: proposal for a new MFF before 1 July 2025.
* Art. 22: entry into force on the third day after publication (25 December 2020); application
  from 1 January 2021.

## Assumptions

* Art. 4(2): the revaluation at year-y prices multiplies by 1,02 to the power y - 2018 and
  rounds down in the unit of the input; the Commission's own rounding is not stated.
* Art. 5(1): the amount equivalent to fines revenue is computed (`finesAvailable`) but not
  modelled as a cap on the annual allocation, since the second subparagraph fixes the total
  and the annual floor independently of the fines collected.
* Annex II: the 2022-2024 key applies to the allocations for years 2022 to 2024 and the
  2025-2027 key to 2025 to 2027 (the column headings do not say whether "year" means n+1).
* Art. 7: "equal proportions" is computed in cents; the indivisible remainder (at most three
  cents) is added to 2022.
* Art. 9(2) second subparagraph: "at least one quarter ... shall remain available" is read as
  remaining amount times four at least the annual amount.
* Art. 10a: the EURI thresholds and the interest costs are compared in the same price basis;
  converting them is left to the caller (for instance with `revalue`).
* Art. 10b(3): the annual EUR 5 000 million and the carry-over of unused portions are read as a
  cumulative cap: by the k-th year from 2024 at most k times EUR 5 000 million in total.
* Art. 11(3): the "second subparagraph of Article 5(2)" is read as the payment-ceiling
  adjustment of Art. 5(2) (in the consolidated text Art. 5(2) is a single paragraph of two
  sentences); Art. 11(3a) "adjusted by" is read as an increase by the unused part of the
  EUR 8 000 million maximum for 2025.
* Arts. 3, 6, 10a(2), 10c, 11(1)(c), 13 to 17 and 20: qualitative conditions (unforeseen
  circumstances, other means sought, last resort, good faith) are Boolean inputs.
-/

namespace EuLaw.Budget.MFF

open EuLaw.Time

/-! ## Units and years (Art. 1) -/

/-- Units section: converts EUR million (the unit of Annexes I and II) into cents. -/
def toCents (m : Nat) : Nat := m * 100000000

/-- Art. 1: the years covered by the MFF. -/
def years : List Nat := [2021, 2022, 2023, 2024, 2025, 2026, 2027]

/-- Art. 1: whether a year is covered by the MFF (2021 to 2027). -/
def covered (y : Nat) : Bool := 2021 ≤ y && y ≤ 2027

/-! ## Annex I: ceilings in EUR million, 2018 prices -/

/-- Annex I: the rows of the table (headings, sub-headings, sub-ceilings and totals). -/
inductive Line where
  /-- Heading 1, Single Market, Innovation and Digital. -/
  | h1
  /-- Heading 2, Cohesion, Resilience and Values. -/
  | h2
  /-- Heading 2a, Economic, social and territorial cohesion. -/
  | h2a
  /-- Heading 2b, Resilience and Values. -/
  | h2b
  /-- Heading 3, Natural Resources and Environment. -/
  | h3
  /-- Heading 3, of which market related expenditure and direct payments (Art. 2(1) sub-ceiling). -/
  | h3Market
  /-- Heading 4, Migration and Border Management. -/
  | h4
  /-- Heading 5, Security and Defence. -/
  | h5
  /-- Heading 6, Neighbourhood and the World. -/
  | h6
  /-- Heading 7, European Public Administration. -/
  | h7
  /-- Heading 7, of which administrative expenditure of the institutions. -/
  | h7Admin
  /-- Total commitment appropriations. -/
  | totalCommitments
  /-- Total payment appropriations. -/
  | totalPayments
  deriving DecidableEq, Repr

/-- Annex I: every row. -/
def Line.all : List Line :=
  [.h1, .h2, .h2a, .h2b, .h3, .h3Market, .h4, .h5, .h6, .h7, .h7Admin, .totalCommitments,
   .totalPayments]

/-- Annex I: the seven headings whose sum is the total of commitment appropriations. -/
def headings : List Line := [.h1, .h2, .h3, .h4, .h5, .h6, .h7]

/-- Annex I: the yearly amounts of a row, 2021 to 2027, EUR million at 2018 prices. -/
def row : Line → List Nat
  | .h1 => [19712, 20211, 19678, 19178, 18173, 18120, 17565]
  | .h2 => [5996, 62642, 63525, 65079, 65184, 56675, 58680]
  | .h2a => [1666, 56673, 57005, 57436, 57772, 48302, 48937]
  | .h2b => [4330, 5969, 6520, 7643, 7412, 8373, 9743]
  | .h3 => [53562, 52626, 51893, 51013, 49914, 48734, 47960]
  | .h3Market => [38040, 37544, 36857, 36054, 35283, 34602, 33886]
  | .h4 => [1687, 3104, 3454, 3569, 4083, 4145, 4701]
  | .h5 => [1598, 1750, 1762, 2112, 2277, 2398, 2576]
  | .h6 => [15309, 15522, 14789, 14500, 14192, 13326, 13447]
  | .h7 => [10021, 10215, 10342, 10454, 10554, 10673, 10843]
  | .h7Admin => [7742, 7878, 7945, 7997, 8025, 8077, 8188]
  | .totalCommitments => [107885, 166070, 165443, 165905, 164377, 154071, 155772]
  | .totalPayments => [154065, 153850, 152682, 151436, 151175, 151175, 151175]

/-- Annex I: the column "Total 2021-2027" as printed. -/
def statedTotal : Line → Nat
  | .h1 => 132637
  | .h2 => 377781
  | .h2a => 327791
  | .h2b => 49990
  | .h3 => 355702
  | .h3Market => 252266
  | .h4 => 24743
  | .h5 => 14473
  | .h6 => 101085
  | .h7 => 73102
  | .h7Admin => 55852
  | .totalCommitments => 1079523
  | .totalPayments => 1065558

/-- Art. 2(1) with Annex I: the ceiling of a row for a year (zero outside 2021 to 2027). -/
def ceiling (l : Line) (y : Nat) : Nat :=
  if covered y then (row l).getD (y - 2021) 0 else 0

/-- Annex I: every row has seven yearly amounts. -/
theorem row_length (l : Line) : (row l).length = 7 := by
  cases l <;> rfl

/-- Annex I: every row adds up to the printed total 2021-2027. -/
theorem row_sum (l : Line) : (row l).sum = statedTotal l := by
  cases l <;> decide

/-- Annex I: in every year heading 2 is the sum of headings 2a and 2b. -/
theorem h2_eq (y : Nat) : ceiling .h2 y = ceiling .h2a y + ceiling .h2b y := by
  unfold ceiling
  by_cases hc : covered y = true
  · simp only [hc, ite_true]
    have h1 : 2021 ≤ y ∧ y ≤ 2027 := by simpa [covered] using hc
    have : y - 2021 < 7 := by omega
    generalize y - 2021 = k at this
    match k, this with
    | 0, _ => rfl
    | 1, _ => rfl
    | 2, _ => rfl
    | 3, _ => rfl
    | 4, _ => rfl
    | 5, _ => rfl
    | 6, _ => rfl
  · simp [hc]

/-- Annex I: the yearly total of commitments, as the sum of the seven headings. -/
def headingSum (y : Nat) : Nat := (headings.map (fun l => ceiling l y)).sum

/-- Annex I: in every year 2021 to 2027 the printed total of commitments equals the sum of the
    seven headings. -/
theorem totalCommitments_eq : ∀ y ∈ years, ceiling .totalCommitments y = headingSum y := by
  decide

/-- Annex I: the column totals also add up over the whole period. -/
theorem total_column :
    (headings.map statedTotal).sum = statedTotal .totalCommitments ∧
    statedTotal .h2a + statedTotal .h2b = statedTotal .h2 := by
  decide

/-- Annex I: the "of which" sub-ceilings never exceed their heading. -/
theorem subceilings_le : ∀ y ∈ years,
    ceiling .h3Market y ≤ ceiling .h3 y ∧ ceiling .h7Admin y ≤ ceiling .h7 y := by
  decide

/-- Annex I: counterexample to "payments never exceed commitments": in 2021 the payment ceiling
    is above the commitment ceiling (the first year of cohesion carries few commitments). -/
theorem payments_exceed_commitments_2021 :
    ceiling .totalCommitments 2021 < ceiling .totalPayments 2021 := by decide

/-- Annex I: over the whole period commitments exceed payments by EUR 13 965 million. -/
theorem commitments_minus_payments :
    statedTotal .totalCommitments - statedTotal .totalPayments = 13965 := by decide

/-- Annex I: the payment ceiling is constant from 2025 to 2027. -/
theorem payments_flat_2025_2027 :
    ceiling .totalPayments 2025 = 151175 ∧ ceiling .totalPayments 2026 = 151175 ∧
    ceiling .totalPayments 2027 = 151175 := by decide

/-- Art. 1 with Annex I: no ceiling outside 2021 to 2027. -/
theorem ceiling_outside (l : Line) (y : Nat) (h : covered y = false) : ceiling l y = 0 := by
  simp [ceiling, h]

/-! ## Art. 2: compliance with the ceilings, special instruments and guarantees -/

/-- Art. 2(2): the special instruments whose appropriations are entered over and above the
    ceilings (Arts. 8, 9, 10, 10a, 10b, 10c, 11 and 12). -/
inductive Instrument where
  /-- Art. 8: European Globalisation Adjustment Fund. -/
  | egf
  /-- Art. 9(1)(a): European Solidarity Reserve. -/
  | solidarityReserve
  /-- Art. 9(1)(b): Emergency Aid Reserve. -/
  | emergencyAidReserve
  /-- Art. 10: Brexit Adjustment Reserve. -/
  | brexitReserve
  /-- Art. 10a: EURI Instrument. -/
  | euri
  /-- Art. 10b: Ukraine Reserve. -/
  | ukraineReserve
  /-- Art. 10c: Ukraine Support Loan Instrument. -/
  | ukraineSupportLoan
  /-- Art. 11: Single Margin Instrument. -/
  | singleMargin
  /-- Art. 12: Flexibility Instrument. -/
  | flexibility
  deriving DecidableEq, Repr

/-- Arts. 8 to 12: the article establishing each special instrument. -/
def Instrument.article : Instrument → String
  | .egf => "8"
  | .solidarityReserve => "9"
  | .emergencyAidReserve => "9"
  | .brexitReserve => "10"
  | .euri => "10a"
  | .ukraineReserve => "10b"
  | .ukraineSupportLoan => "10c"
  | .singleMargin => "11"
  | .flexibility => "12"

/-- Chapter 3: thematic (Section 1, Arts. 8 to 10c) or non-thematic (Section 2, Arts. 11 and
    12) special instrument. -/
def Instrument.thematic : Instrument → Bool
  | .singleMargin | .flexibility => false
  | _ => true

/-- Art. 2(3): the guarantees mobilised over and above the ceilings. -/
inductive Guarantee where
  /-- First subparagraph: financial assistance to Member States. -/
  | memberStates
  /-- Second subparagraph: financial assistance to Ukraine available for 2023 and 2024. -/
  | ukraine2023
  /-- Third subparagraph: Ukraine Facility loans, 2024 to 2027 (Regulation 2024/792). -/
  | ukraineFacility
  /-- Fourth subparagraph: Ukraine Support Loan, 2026 and 2027 (Regulation 2026/467). -/
  | ukraineSupportLoan
  deriving DecidableEq, Repr

/-- Art. 2(3): the overall loan amount covered, in EUR million at current prices, if stated. -/
def Guarantee.loanCap : Guarantee → Option Nat
  | .ukraineFacility => some 33000
  | .ukraineSupportLoan => some 90000
  | _ => none

/-- Art. 2(3): the years for which the guarantee is available, if stated. -/
def Guarantee.years : Guarantee → Option (Nat × Nat)
  | .memberStates => none
  | .ukraine2023 => some (2023, 2024)
  | .ukraineFacility => some (2024, 2027)
  | .ukraineSupportLoan => some (2026, 2027)

/-- Art. 2: how an appropriation is financed. -/
inductive Funding where
  /-- Within the MFF ceilings of Annex I. -/
  | underCeilings
  /-- A special instrument of Arts. 8 to 12 (Art. 2(2)). -/
  | instrument (i : Instrument)
  /-- The mobilisation of a guarantee (Art. 2(3)). -/
  | guarantee (g : Guarantee)
  deriving DecidableEq, Repr

/-- Art. 2(2) and (3): only appropriations under the ceilings count against them. -/
def Funding.countsAgainstCeiling : Funding → Bool
  | .underCeilings => true
  | _ => false

/-- Art. 2(1) to (3): the amount charged against a ceiling by a list of appropriations. -/
def charged (items : List (Funding × Nat)) : Nat :=
  ((items.filter (fun p => p.1.countsAgainstCeiling)).map Prod.snd).sum

/-- Art. 2(1): compliance of the amount charged with a ceiling. -/
def complies (items : List (Funding × Nat)) (ceil : Nat) : Bool := charged items ≤ ceil

/-- Art. 2(2): adding a special-instrument appropriation does not change what is charged against
    the ceilings. -/
theorem charged_instrument (items : List (Funding × Nat)) (i : Instrument) (a : Nat) :
    charged ((.instrument i, a) :: items) = charged items := by
  simp [charged, Funding.countsAgainstCeiling]

/-- Art. 2(3): the same holds for a guarantee. -/
theorem charged_guarantee (items : List (Funding × Nat)) (g : Guarantee) (a : Nat) :
    charged ((.guarantee g, a) :: items) = charged items := by
  simp [charged, Funding.countsAgainstCeiling]

/-- Art. 2(2): compliance is preserved by special-instrument appropriations. -/
theorem complies_instrument (items : List (Funding × Nat)) (i : Instrument) (a c : Nat)
    (h : complies items c = true) : complies ((.instrument i, a) :: items) c = true := by
  simpa [complies, charged_instrument] using h

/-! ## Art. 3: own resources ceiling -/

/-- Art. 3(1): the payments of a year respect the own resources ceiling of the Own Resources
    Decision, given as basis points of GNI (an input: the Decision is a separate act). -/
def respectsOwnResources (payments gni ceilingBp : Nat) : Bool :=
  payments * 10000 ≤ gni * ceilingBp

/-- Art. 3(2): the MFF ceiling lowered where necessary to the amount compatible with the own
    resources ceiling. -/
def lowered (ceil compatible : Nat) : Nat := min ceil compatible

/-- Art. 3(2): lowering never raises a ceiling. -/
theorem lowered_le (c k : Nat) : lowered c k ≤ c := Nat.min_le_left c k

/-! ## Art. 4: technical adjustments with the 2 % deflator -/

/-- Art. 4(1): the seven technical adjustments made each year ahead of the procedure for n+1. -/
inductive TechnicalAdjustment where
  /-- Point (a): revaluation of the ceilings at year n+1 prices. -/
  | revaluation
  /-- Point (b): margin under the own resources ceiling. -/
  | ownResourcesMargin
  /-- Point (c): commitments available under the Single Margin Instrument. -/
  | smiCommitments
  /-- Point (d): payment ceiling adjustment under the Single Margin Instrument. -/
  | smiPayments
  /-- Point (e): Art. 5 additional allocations. -/
  | programmeSpecific
  /-- Point (f): amount available for the EURI Instrument (Art. 10a(3)(a)). -/
  | euriAvailable
  /-- Point (g): amounts made available to the Flexibility Instrument (Art. 12(1)). -/
  | flexibilityAmounts
  deriving DecidableEq, Repr

/-- Art. 4(2): the fixed deflator, in basis points (2 %). -/
def deflatorBp : Nat := 200

/-- Art. 4(1)(a) and (2): revaluation of an amount at 2018 prices into year-`y` prices with the
    fixed 2 % deflator, rounded down in the unit of the input. -/
def revalue (amount y : Nat) : Nat :=
  amount * (10000 + deflatorBp) ^ (y - 2018) / 10000 ^ (y - 2018)

/-- Helper for Art. 4(2): one more year of deflator never lowers an amount. -/
theorem revalue_step (a k : Nat) :
    a * 10200 ^ k / 10000 ^ k ≤ a * 10200 ^ (k + 1) / 10000 ^ (k + 1) := by
  have hpos : 0 < 10000 := by decide
  have h1 : a * 10200 ^ k / 10000 ^ k = (a * 10200 ^ k * 10000) / (10000 ^ k * 10000) :=
    (Nat.mul_div_mul_right _ _ hpos).symm
  rw [h1, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc]
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ (by decide)

/-- Helper for Art. 4(2): the revaluation factor is monotone in the number of years. -/
theorem revalue_le_add (a k j : Nat) :
    a * 10200 ^ k / 10000 ^ k ≤ a * 10200 ^ (k + j) / 10000 ^ (k + j) := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih => exact Nat.le_trans ih (revalue_step a (k + j))

/-- Art. 4(2): at 2018 prices nothing changes. -/
theorem revalue_2018 (a : Nat) : revalue a 2018 = a := by
  simp [revalue]

/-- Art. 4(2): a revalued amount is never below its 2018 value. -/
theorem le_revalue (a y : Nat) : a ≤ revalue a y := by
  have h := revalue_le_add a 0 (y - 2018)
  simp only [Nat.pow_zero, Nat.mul_one, Nat.div_one, Nat.zero_add] at h
  simpa [revalue, deflatorBp] using h

/-- Art. 4(2): the revaluation is monotone in the year. -/
theorem revalue_mono_year (a : Nat) {y y' : Nat} (h : y ≤ y') : revalue a y ≤ revalue a y' := by
  have hk : y' - 2018 = (y - 2018) + (y' - 2018 - (y - 2018)) := by omega
  unfold revalue deflatorBp
  rw [hk]
  exact revalue_le_add a _ _

/-- Art. 4(2): the revaluation is monotone in the amount. -/
theorem revalue_mono_amount {a b : Nat} (h : a ≤ b) (y : Nat) : revalue a y ≤ revalue b y := by
  unfold revalue
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 4(4): after the technical adjustment no further technical adjustment of the year is
    made, except the adjustments of Arts. 6 and 7. -/
def furtherAdjustmentAllowed (underArt6or7 : Bool) : Bool := underArt6or7

/-! ## Art. 5 and Annex II: programme-specific adjustment -/

/-- Art. 5(1): the amount equivalent to fines revenue under Regulations 1/2003 and 139/2004
    entered in the budget of year n-1, after deduction of the year n-1 amount of Art. 141(1) of
    the Withdrawal Agreement. -/
def finesAvailable (finesRevenue withdrawalAgreementAmount : Nat) : Nat :=
  finesRevenue - withdrawalAgreementAmount

/-- Art. 5(1) second subparagraph: total additional allocations 2022 to 2027, EUR million at
    2018 prices. -/
def art5Total : Nat := 10155

/-- Art. 5(1) second subparagraph: annual floor for 2022 to 2026. -/
def annualFloor : Nat := 1500

/-- Art. 5(1) second subparagraph: annual cap for 2022 to 2026. -/
def annualCap : Nat := 2000

/-- Art. 5(1): the years n+1 that receive additional allocations, 2022 to 2027. -/
def allocationYear (y : Nat) : Bool := 2022 ≤ y && y ≤ 2027

/-- Art. 5(1): a schedule of annual additional allocations, EUR million at 2018 prices. -/
structure Schedule where
  /-- Allocation for 2022. -/
  a22 : Nat
  /-- Allocation for 2023. -/
  a23 : Nat
  /-- Allocation for 2024. -/
  a24 : Nat
  /-- Allocation for 2025. -/
  a25 : Nat
  /-- Allocation for 2026. -/
  a26 : Nat
  /-- Allocation for 2027. -/
  a27 : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): total of a schedule. -/
def Schedule.total (s : Schedule) : Nat := s.a22 + s.a23 + s.a24 + s.a25 + s.a26 + s.a27

/-- Art. 5(1) second subparagraph: the total is EUR 10 155 million and each of 2022 to 2026 lies
    between EUR 1 500 and 2 000 million. -/
def Schedule.valid (s : Schedule) : Prop :=
  s.a22 + s.a23 + s.a24 + s.a25 + s.a26 + s.a27 = 10155 ∧
  1500 ≤ s.a22 ∧ s.a22 ≤ 2000 ∧ 1500 ≤ s.a23 ∧ s.a23 ≤ 2000 ∧ 1500 ≤ s.a24 ∧ s.a24 ≤ 2000 ∧
  1500 ≤ s.a25 ∧ s.a25 ≤ 2000 ∧ 1500 ≤ s.a26 ∧ s.a26 ≤ 2000

/-- Art. 5(1): validity is decidable. -/
instance (s : Schedule) : Decidable s.valid := by
  unfold Schedule.valid; infer_instance

/-- Art. 5(1): the stated figures match `art5Total`, `annualFloor` and `annualCap`. -/
theorem schedule_constants : art5Total = 10155 ∧ annualFloor = 1500 ∧ annualCap = 2000 :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 5(1): in a valid schedule 2027 receives between EUR 155 and 2 655 million, since
    2027 has no floor or cap of its own. -/
theorem schedule_2027_bounds (s : Schedule) (h : s.valid) : 155 ≤ s.a27 ∧ s.a27 ≤ 2655 := by
  unfold Schedule.valid at h
  omega

/-- Art. 5(1): non-vacuity witness: an even schedule is valid. -/
def evenSchedule : Schedule := ⟨1700, 1700, 1700, 1700, 1700, 1655⟩

/-- Art. 5(1): the witness is valid. -/
theorem evenSchedule_valid : evenSchedule.valid := by decide

/-- Annex II: the programmes receiving additional allocations. -/
inductive Programme where
  /-- Horizon Europe (heading 1). -/
  | horizonEurope
  /-- InvestEU Fund (heading 1). -/
  | investEU
  /-- EU4Health (heading 2b). -/
  | eu4Health
  /-- Erasmus+ (heading 2b). -/
  | erasmus
  /-- Creative Europe (heading 2b). -/
  | creativeEurope
  /-- Rights and Values (heading 2b). -/
  | rightsAndValues
  /-- Integrated Border Management Fund (heading 4). -/
  | ibmf
  deriving DecidableEq, Repr

/-- Annex II: every programme. -/
def Programme.all : List Programme :=
  [.horizonEurope, .investEU, .eu4Health, .erasmus, .creativeEurope, .rightsAndValues, .ibmf]

/-- Annex II: the heading of each programme. -/
def Programme.heading : Programme → Line
  | .horizonEurope | .investEU => .h1
  | .eu4Health | .erasmus | .creativeEurope | .rightsAndValues => .h2b
  | .ibmf => .h4

/-- Annex II: distribution key 2022-2024, in basis points. -/
def Programme.key1 : Programme → Nat
  | .horizonEurope => 2727
  | .investEU => 909
  | .eu4Health => 2637
  | .erasmus => 1546
  | .creativeEurope => 545
  | .rightsAndValues => 727
  | .ibmf => 909

/-- Annex II: distribution key 2025-2027, in basis points. -/
def Programme.key2 : Programme → Nat
  | .horizonEurope => 3134
  | .investEU => 1045
  | .eu4Health => 1537
  | .erasmus => 1777
  | .creativeEurope => 626
  | .rightsAndValues => 836
  | .ibmf => 1045

/-- Annex II: total additional allocation of commitment appropriations, EUR million at 2018
    prices. -/
def Programme.total : Programme → Nat
  | .horizonEurope => 3000
  | .investEU => 1000
  | .eu4Health => 2055
  | .erasmus => 1700
  | .creativeEurope => 600
  | .rightsAndValues => 800
  | .ibmf => 1000

/-- Annex II: the key of a programme for the allocation of year `y` (2022-2024 or 2025-2027). -/
def Programme.key (p : Programme) (y : Nat) : Nat := if y ≤ 2024 then p.key1 else p.key2

/-- Annex II: the key of a heading, the sum of the keys of its programmes; heading 2 carries the
    key of 2b and the total of commitments 100 %. -/
def headingKey (l : Line) (y : Nat) : Nat :=
  match l with
  | .h2 => ((Programme.all.filter (·.heading == .h2b)).map (·.key y)).sum
  | .totalCommitments => ((Programme.all).map (·.key y)).sum
  | l => ((Programme.all.filter (·.heading == l)).map (·.key y)).sum

/-- Annex II: the heading keys and totals as printed (36,36 %, 41,79 %, 4 000; 54,55 %,
    47,76 %, 5 155; 9,09 %, 10,45 %, 1 000) follow from the programme rows. -/
theorem annexII_headings :
    headingKey .h1 2022 = 3636 ∧ headingKey .h1 2025 = 4179 ∧
    headingKey .h2b 2022 = 5455 ∧ headingKey .h2b 2025 = 4776 ∧
    headingKey .h4 2022 = 909 ∧ headingKey .h4 2025 = 1045 ∧
    ((Programme.all.filter (·.heading == .h1)).map Programme.total).sum = 4000 ∧
    ((Programme.all.filter (·.heading == .h2b)).map Programme.total).sum = 5155 ∧
    ((Programme.all.filter (·.heading == .h4)).map Programme.total).sum = 1000 := by
  decide

/-- Annex II: both keys add up to 100,00 % and the totals to the EUR 10 155 million of Art. 5(1). -/
theorem annexII_totals :
    headingKey .totalCommitments 2022 = 10000 ∧ headingKey .totalCommitments 2025 = 10000 ∧
    (Programme.all.map Programme.total).sum = art5Total := by
  decide

/-- Annex II: consistency of keys and totals. With EUR 4 486 million allocated over 2022-2024 and
    EUR 5 669 million over 2025-2027 (a witness, not a figure of the text), each programme's keyed
    share is within EUR 1 million of its printed total. -/
theorem annexII_keys_consistent : ∀ p ∈ Programme.all,
    p.key1 * 4486 + p.key2 * 5669 ≤ p.total * 10000 + 10000 ∧
    p.total * 10000 ≤ p.key1 * 4486 + p.key2 * 5669 + 10000 := by
  decide

/-- Art. 5(1)(a): the additional allocation of a programme for year `y`, rounded down. -/
def programmeAllocation (p : Programme) (y amount : Nat) : Nat := amount * p.key y / 10000

/-- Art. 5(2): the commitment ceiling of a row for year `y`, adjusted upwards by its key share of
    the additional allocation (from 2022 to 2027). -/
def adjustedCommitmentCeiling (l : Line) (y amount : Nat) : Nat :=
  if allocationYear y then ceiling l y + amount * headingKey l y / 10000 else ceiling l y

/-- Art. 5(2): the payment ceiling for year `y`, adjusted upwards by the full additional
    allocation (from 2022 to 2027). -/
def adjustedPaymentCeiling (y amount : Nat) : Nat :=
  if allocationYear y then ceiling .totalPayments y + amount else ceiling .totalPayments y

/-- Art. 5(2): the adjustment only raises ceilings. -/
theorem le_adjustedCommitmentCeiling (l : Line) (y a : Nat) :
    ceiling l y ≤ adjustedCommitmentCeiling l y a := by
  unfold adjustedCommitmentCeiling
  split <;> omega

/-- Art. 5(2): headings not listed in Annex II are not adjusted. -/
theorem adjusted_h3 (y a : Nat) : adjustedCommitmentCeiling .h3 y a = ceiling .h3 y := by
  unfold adjustedCommitmentCeiling
  split <;> simp [headingKey, Programme.all, Programme.heading, Programme.key]

/-- Art. 5(2): the total commitment ceiling rises by the whole additional allocation. -/
theorem adjusted_total (y a : Nat) (h : allocationYear y = true) :
    adjustedCommitmentCeiling .totalCommitments y a = ceiling .totalCommitments y + a := by
  have hk : headingKey .totalCommitments y = 10000 := by
    unfold headingKey
    by_cases hy : y ≤ 2024 <;> simp [Programme.all, Programme.key, hy, Programme.key1,
      Programme.key2]
  simp [adjustedCommitmentCeiling, h, hk]

/-- Bridge to Regulation 2021/695, Art. 12(3) (`EuLaw.Programmes.HorizonEurope`, cents). -/
theorem bridge_horizon :
    toCents Programme.horizonEurope.total = EuLaw.Programmes.HorizonEurope.topUp2018 := by
  decide

/-- Bridge to Regulation 2021/817, Art. 17(2) (`EuLaw.Programmes.Erasmus`, euros). -/
theorem bridge_erasmus :
    Programme.erasmus.total * 1000000 = EuLaw.Programmes.Erasmus.additionalAllocation := by
  decide

/-- Bridge to Regulation 2021/818, Art. 8(2) (`EuLaw.Programmes.CreativeEurope`, euros). -/
theorem bridge_creativeEurope :
    Programme.creativeEurope.total * 1000000 =
      EuLaw.Programmes.CreativeEurope.additionalAllocation2018Prices := by
  decide

/-- Bridge to Regulation 2021/692, Art. 7(2) (`EuLaw.Programmes.CERV`, euros). -/
theorem bridge_cerv :
    Programme.rightsAndValues.total * 1000000 = EuLaw.Programmes.CERV.additional := by
  decide

/-! ## Arts. 6 and 7: adjustments -/

/-- Art. 6(3): suspended commitments of year `n` may be entered in the budget of year `m` only
    up to year n+2 (and, by Art. 6(1), in a following year). -/
def suspendedEntryAllowed (n m : Nat) : Bool := n < m && m ≤ n + 2

/-- Art. 6(3): the last year in which suspended commitments of year `n` may be entered. -/
theorem suspendedEntry_last (n : Nat) :
    suspendedEntryAllowed n (n + 2) = true ∧ suspendedEntryAllowed n (n + 3) = false := by
  simp [suspendedEntryAllowed]

/-- Art. 7(1): the shared-management funds concerned. -/
inductive SharedFund where
  /-- The Structural Funds. -/
  | structuralFunds
  /-- The Cohesion Fund. -/
  | cohesionFund
  /-- The Just Transition Fund. -/
  | justTransitionFund
  /-- The European Agricultural Fund for Rural Development. -/
  | eafrd
  /-- The European Maritime and Fisheries Fund. -/
  | emff
  /-- The Asylum and Migration Fund. -/
  | amf
  /-- The Internal Security Fund. -/
  | isf
  /-- The Border Management and Visa Instrument. -/
  | bmvi
  deriving DecidableEq, Repr

/-- Art. 7(1): the transfer applies to rules or programmes adopted after 1 January 2021. -/
def art7Applies (adopted : Date) : Bool := decide ((⟨2021, 1, 1⟩ : Date) < adopted)

/-- Art. 7(1): allocations not used in 2021 (in cents) transferred in equal proportions to 2022,
    2023, 2024 and 2025; the indivisible remainder goes to 2022 (assumption). -/
def art7Transfer (unused : Nat) : List Nat :=
  [unused / 4 + unused % 4, unused / 4, unused / 4, unused / 4]

/-- Art. 7(1): the transfer moves exactly the unused amount. -/
theorem art7Transfer_sum (u : Nat) : (art7Transfer u).sum = u := by
  simp [art7Transfer]
  omega

/-! ## Arts. 8 to 10: thematic special instruments -/

/-- Art. 8(1): EGF maximum annual amount, EUR million at 2018 prices. -/
def egfAnnualMax : Nat := 30

/-- Art. 9(2): European Solidarity Reserve maximum annual amount. -/
def solidarityReserveMax : Nat := 1016

/-- Art. 9(3): Emergency Aid Reserve maximum annual amount. -/
def emergencyAidReserveMax : Nat := 508

/-- Art. 9(2) third subparagraph: maximum advance from the following year's European Solidarity
    Reserve. -/
def solidarityAdvanceMax : Nat := 400

/-- Art. 10(2): Brexit Adjustment Reserve maximum amount. -/
def brexitReserveMax : Nat := 4491

/-- Art. 9(2) second subparagraph: on 1 October at least one quarter of the annual amount of
    the European Solidarity Reserve remains available. -/
def octoberQuarterOk (annual remaining : Nat) : Bool := annual ≤ 4 * remaining

/-- Art. 9(2) second subparagraph: the most that may be used before 1 October. -/
def usableBeforeOctober (annual : Nat) : Nat := annual - (annual + 3) / 4

/-- Art. 9(2): using `usableBeforeOctober` keeps the quarter. -/
theorem usableBeforeOctober_ok (a : Nat) :
    octoberQuarterOk a (a - usableBeforeOctober a) = true := by
  unfold octoberQuarterOk usableBeforeOctober
  simp only [decide_eq_true_eq]
  omega

/-- Art. 9(2) third subparagraph: an advance on the following year's amount, in exceptional
    cases where the resources are insufficient, up to EUR 400 million. -/
def solidarityAdvanceAllowed (exceptional insufficient : Bool) (amount : Nat) : Bool :=
  exceptional && insufficient && amount ≤ solidarityAdvanceMax

/-- Bridge to Regulation 2012/2002 (`EuLaw.Regional.SolidarityFund`): its reserve ceiling from
    2024 is the European Solidarity Reserve of Art. 9(2). -/
theorem bridge_solidarityFund (y : Nat) (h : 2024 ≤ y) :
    EuLaw.Regional.SolidarityFund.reserveCeiling2018 y = solidarityReserveMax := by
  simp [EuLaw.Regional.SolidarityFund.reserveCeiling2018, h, solidarityReserveMax]

/-- Art. 9(1): the two reserves together, EUR 1 524 million a year. -/
theorem reserves_sum : solidarityReserveMax + emergencyAidReserveMax = 1524 := by decide

/-! ## Carry-over: Arts. 9(2), 9(3) and 12(2) -/

/-- Arts. 9(2), 9(3) and 12(2): drawing an amount from tranches listed oldest first, the oldest
    being used first; returns the remaining tranches. -/
def drawOldestFirst : List Nat → Nat → List Nat
  | [], _ => []
  | t :: ts, d => if d ≤ t then (t - d) :: ts else 0 :: drawOldestFirst ts (d - t)

/-- Helper for Arts. 9 and 12: drawing never changes the number of tranches. -/
theorem drawOldestFirst_length (ts : List Nat) (d : Nat) :
    (drawOldestFirst ts d).length = ts.length := by
  induction ts generalizing d with
  | nil => rfl
  | cons t ts ih =>
    simp only [drawOldestFirst]
    split <;> simp [ih]

/-- Arts. 9 and 12: a draw within the available amount removes exactly that amount. -/
theorem drawOldestFirst_sum (ts : List Nat) (d : Nat) (h : d ≤ ts.sum) :
    (drawOldestFirst ts d).sum + d = ts.sum := by
  induction ts generalizing d with
  | nil => simp at h; simp [drawOldestFirst, h]
  | cons t ts ih =>
    simp only [drawOldestFirst]
    split
    · simp; omega
    · simp only [List.sum_cons] at h ⊢
      have := ih (d - t) (by omega)
      omega

/-- Arts. 9(2) and 12(2): when the oldest tranche covers the draw, the younger tranches are
    untouched. -/
theorem drawOldestFirst_oldest (t : Nat) (ts : List Nat) (d : Nat) (h : d ≤ t) :
    drawOldestFirst (t :: ts) d = (t - d) :: ts := by
  simp [drawOldestFirst, h]

/-- Arts. 9 and 12: at the end of a year, with tranches oldest first and a carry-over window of
    `window` years, the oldest tranche lapses once it reaches the window; returns the lapsed
    amount and the tranches kept. -/
def yearEnd (window : Nat) (ts : List Nat) : Nat × List Nat :=
  match ts with
  | t :: rest => if ts.length = window + 1 then (t, rest) else (0, ts)
  | [] => (0, [])

/-- Arts. 9 and 12: nothing is lost at year end: lapsed plus kept equals what remained. -/
theorem yearEnd_sum (w : Nat) (ts : List Nat) : (yearEnd w ts).1 + (yearEnd w ts).2.sum = ts.sum := by
  unfold yearEnd
  split
  · split <;> simp
  · rfl

/-- Arts. 9(2) and 9(3): carry-over window of the two reserves (n+1). -/
def reserveWindow : Nat := 1

/-- Art. 12(2): carry-over window of the Flexibility Instrument (n+2). -/
def flexibilityWindow : Nat := 2

/-- Art. 12(1) first subparagraph: base annual amount of the Flexibility Instrument. -/
def flexibilityBase (y : Nat) : Nat :=
  if !covered y then 0 else if y ≤ 2023 then 915 else 1346

/-- Art. 12(1) second subparagraph: the annual amount, increased by the portions of the European
    Solidarity Reserve and the Emergency Aid Reserve that lapsed in the previous year. -/
def flexibilityAnnual (y lapsedSolidarity lapsedEmergency : Nat) : Nat :=
  flexibilityBase y + lapsedSolidarity + lapsedEmergency

/-- Art. 12(1): the base amount rises from 2024. -/
theorem flexibilityBase_mono : ∀ y ∈ years, ∀ y' ∈ years, y ≤ y' →
    flexibilityBase y ≤ flexibilityBase y' := by
  decide

/-- Art. 12(1): lapsed reserves only increase the Flexibility Instrument. -/
theorem flexibilityAnnual_ge (y a b : Nat) : flexibilityBase y ≤ flexibilityAnnual y a b := by
  unfold flexibilityAnnual; omega

/-! ## Art. 10a: EURI Instrument -/

/-- Art. 10a(1): the yearly threshold of interest costs above which the EURI Instrument may be
    mobilised (from 2025), EUR million at 2018 prices. -/
def euriThreshold : Nat → Option Nat
  | 2025 => some 2332
  | 2026 => some 3196
  | 2027 => some 4168
  | _ => none

/-- Art. 10a(1): the costs that the EURI Instrument may cover in year `y`. -/
def euriCoverable (y cost : Nat) : Nat :=
  match euriThreshold y with
  | some t => cost - t
  | none => 0

/-- Art. 10a(1): nothing before 2025. -/
theorem euri_before_2025 (y c : Nat) (h : y < 2025) : euriCoverable y c = 0 := by
  have ht : euriThreshold y = none := by
    unfold euriThreshold
    split <;> first | rfl | omega
  simp [euriCoverable, ht]

/-- Art. 10a(1): the thresholds rise each year. -/
theorem euriThreshold_increasing :
    euriThreshold 2025 = some 2332 ∧ euriThreshold 2026 = some 3196 ∧
    euriThreshold 2027 = some 4168 ∧ 2332 < 3196 ∧ 3196 < 4168 := by decide

/-- Art. 10a(3): the split of a EURI amount between decommitments (point (a), drawn first) and an
    additional amount (point (b)). -/
def euriSplit (need decommitments : Nat) : Nat × Nat :=
  (min need decommitments, need - decommitments)

/-- Art. 10a(3): the two components add up to the amount needed. -/
theorem euriSplit_sum (n d : Nat) : (euriSplit n d).1 + (euriSplit n d).2 = n := by
  simp [euriSplit]; omega

/-- Art. 10a(3)(b): an additional amount only if the decommitments are insufficient. -/
theorem euriSplit_additional (n d : Nat) (h : 0 < (euriSplit n d).2) : d < n := by
  simp [euriSplit] at h; omega

/-- Art. 10a(2): the European Parliament and the Council may mobilise the instrument only after
    seeking other means of financing; the amount cannot exceed what Art. 10a(1) allows. -/
def euriMobilisable (y cost amount : Nat) (otherMeansSought : Bool) : Bool :=
  otherMeansSought && amount ≤ euriCoverable y cost

/-! ## Arts. 10b and 10c: Ukraine -/

/-- Art. 10b(2): Ukraine Reserve, EUR million at current prices, 2024 to 2027. -/
def ukraineReserveMax : Nat := 17000

/-- Art. 10b(3): annual amount of the Ukraine Reserve, EUR million at current prices. -/
def ukraineReserveAnnual : Nat := 5000

/-- Art. 10b(3): the cumulative check, `k` years from 2024 and `acc` already mobilised. -/
def ukraineCumulativeOk : Nat → Nat → List Nat → Bool
  | _, _, [] => true
  | k, acc, x :: xs =>
    acc + x ≤ ukraineReserveAnnual * (k + 1) && ukraineCumulativeOk (k + 1) (acc + x) xs

/-- Arts. 10b(2) and (3): a schedule of mobilisations from 2024 (at most four years) respects the
    overall amount and the annual amount with carry-over of unused portions. -/
def ukraineScheduleValid (s : List Nat) : Bool :=
  s.length ≤ 4 && s.sum ≤ ukraineReserveMax && ukraineCumulativeOk 0 0 s

/-- Art. 10b(3): four full annual amounts would exceed the overall amount: the overall cap
    binds. -/
theorem ukraine_overall_binds : ukraineScheduleValid [5000, 5000, 5000, 5000] = false := by
  decide

/-- Art. 10b(3): unused portions carry over: nothing in 2024 and 2025 allows EUR 10 000 million
    in 2026. -/
theorem ukraine_carry_over : ukraineScheduleValid [0, 0, 10000, 7000] = true := by decide

/-- Art. 10b(3): but the first year cannot exceed the annual amount. -/
theorem ukraine_first_year : ukraineScheduleValid [6000] = false := by decide

/-- Art. 10c: the purposes for which the Ukraine Support Loan Instrument could be invoked. -/
inductive UkrainePurpose where
  /-- Debt service costs of the loan to Ukraine provided through enhanced cooperation. -/
  | enhancedCooperationDebtService
  /-- Any other expenditure. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10c: mobilisation only after seeking availabilities under the ceilings and then under
    the other special instruments, and only for debt service of the enhanced-cooperation loan. -/
def ukraineSupportLoanMobilisable (ceilingsSought otherInstrumentsSought : Bool)
    (p : UkrainePurpose) : Bool :=
  ceilingsSought && otherInstrumentsSought && p == .enhancedCooperationDebtService

/-- Art. 10c: the instrument is never available for another purpose. -/
theorem ukraineSupportLoan_sole_purpose (a b : Bool) :
    ukraineSupportLoanMobilisable a b .other = false := by
  simp [ukraineSupportLoanMobilisable]

/-! ## Art. 11: Single Margin Instrument -/

/-- Art. 11(2)(a): cap on recourse under Art. 11(1)(a) and (c) in commitments: 0,04 % of GNI. -/
def smiCommitmentCap (gni : Nat) : Nat := gni * 4 / 10000

/-- Art. 11(2)(b): cap on recourse in payments: 0,03 % of GNI. -/
def smiPaymentCap (gni : Nat) : Nat := gni * 3 / 10000

/-- Art. 11: a recourse to the Single Margin Instrument in a year. -/
structure SmiRecourse where
  /-- Art. 11(1)(a): margins of year n-1 used in commitments. -/
  marginsUsed : Nat
  /-- Art. 11(1)(a): margins of year n-1 available. -/
  marginsAvailable : Nat
  /-- Art. 11(1)(c): additional commitments, offset against margins. -/
  offsetCommitments : Nat
  /-- Art. 11(1)(c): additional payments, offset against future payment margins. -/
  offsetPayments : Nat
  /-- Art. 11(1)(c): fully offset as the text requires. -/
  fullyOffset : Bool
  /-- Art. 11(1) second subparagraph: used as a last resort for unforeseen circumstances. -/
  lastResort : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the recourse is lawful: point (a) within the margins available, point (c)
    only offset, as a last resort and once point (a) is exhausted, and the GNI caps respected. -/
def SmiRecourse.lawful (r : SmiRecourse) (gni : Nat) : Bool :=
  r.marginsUsed ≤ r.marginsAvailable &&
  ((r.offsetCommitments == 0 && r.offsetPayments == 0) ||
    (r.fullyOffset && r.lastResort && r.marginsUsed == r.marginsAvailable)) &&
  r.marginsUsed + r.offsetCommitments ≤ smiCommitmentCap gni &&
  r.offsetPayments ≤ smiPaymentCap gni

/-- Art. 11(1) second subparagraph: point (c) is never used while margins under point (a)
    remain unused. -/
theorem smi_last_resort (r : SmiRecourse) (gni : Nat) (h : r.lawful gni = true)
    (hc : 0 < r.offsetCommitments) : r.marginsUsed = r.marginsAvailable := by
  simp [SmiRecourse.lawful] at h
  obtain ⟨⟨⟨_, h2⟩, _⟩, _⟩ := h
  rcases h2 with h2 | h2
  · omega
  · exact h2.2

/-- Art. 11(3): maximum payment ceiling adjustment for 2025 to 2027 (none stated for earlier
    years), EUR million at 2018 prices, before the Art. 5(2) amounts and Art. 11(3a). -/
def paymentAdjustmentMax : Nat → Option Nat
  | 2025 => some 8000
  | 2026 => some 13000
  | 2027 => some 15000
  | _ => none

/-- Art. 11(3) and (3a): the maximum for year `y`, increased by the Art. 5(2) payment adjustment
    of the year and, for 2026, by the unused part of the 2025 maximum. -/
def paymentAdjustmentCap (y art5 used2025 : Nat) : Option Nat :=
  match paymentAdjustmentMax y with
  | none => none
  | some m => some (m + art5 + (if y = 2026 then 8000 - used2025 else 0))

/-- Art. 11(3a): an unused 2025 margin raises the 2026 cap one for one. -/
theorem cap2026_unused (a u : Nat) (h : u ≤ 8000) :
    paymentAdjustmentCap 2026 a u = some (21000 + a - u) := by
  simp [paymentAdjustmentCap, paymentAdjustmentMax]
  omega

/-- Art. 11(3) third subparagraph: an upward adjustment `x` of year n is offset by reducing the
    payment ceiling of year n-1; returns the ceilings of n-1 and n. -/
def offsetAdjustment (ceilPrev ceilN x : Nat) : Nat × Nat := (ceilPrev - x, ceilN + x)

/-- Art. 11(3): the offset leaves the sum of the two payment ceilings unchanged. -/
theorem offsetAdjustment_sum (p n x : Nat) (h : x ≤ p) :
    (offsetAdjustment p n x).1 + (offsetAdjustment p n x).2 = p + n := by
  simp [offsetAdjustment]; omega

/-! ## Arts. 13 to 17: revision -/

/-- Arts. 13 to 17: the grounds for revising the MFF. -/
inductive RevisionGround where
  /-- Art. 13: unforeseen circumstances. -/
  | unforeseen
  /-- Art. 14: implementation (payment appropriations). -/
  | implementation
  /-- Art. 15: revision of the Treaties with budgetary implications. -/
  | treatyRevision
  /-- Art. 16: enlargement. -/
  | enlargement
  /-- Art. 17: reunification of Cyprus. -/
  | cyprusReunification
  deriving DecidableEq, Repr

/-- Arts. 15 to 17: the revision is mandatory ("shall be revised"); under Arts. 13 and 14 it is
    a possibility. -/
def RevisionGround.mandatory : RevisionGround → Bool
  | .treatyRevision | .enlargement | .cyprusReunification => true
  | _ => false

/-- Art. 13(1): a revision for unforeseen circumstances must comply with the own resources
    ceiling. -/
def unforeseenRevisionAllowed (unforeseen withinOwnResources : Bool) : Bool :=
  unforeseen && withinOwnResources

/-! ## Art. 18: large-scale projects -/

/-- Art. 18(1): maximum for the space programme large-scale projects, EUR million at 2018 prices. -/
def spaceMax : Nat := 13202

/-- Art. 18(2): maximum for ITER, EUR million at 2018 prices. -/
def iterMax : Nat := 5000

/-! ## Art. 20: unity of the budget -/

/-- Art. 20: an item of Union or Euratom expenditure or revenue. -/
structure BudgetItem where
  /-- Whether it is included in the general budget. -/
  inGeneralBudget : Bool
  /-- Whether it results from a Council decision under Art. 332 TFEU. -/
  art332 : Bool
  deriving DecidableEq, Repr

/-- Art. 20: all expenditure and revenue, including that under Art. 332 TFEU, is in the general
    budget. -/
def unityRespected (items : List BudgetItem) : Bool := items.all (·.inGeneralBudget)

/-! ## Arts. 21 and 22: dates -/

/-- Art. 21: the Commission presents a proposal for a new MFF before 1 July 2025. -/
def proposalDeadline : Date := ⟨2025, 7, 1⟩

/-- Art. 21: whether a proposal presented on `d` is in time. -/
def proposalInTime (d : Date) : Bool := decide (d < proposalDeadline)

/-- Art. 22: publication in OJ L 433I of 22 December 2020. -/
def published : Date := ⟨2020, 12, 22⟩

/-- Art. 22 first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 22 second paragraph: application from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 22: entry into force on 25 December 2020. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2020, 12, 25⟩ := by decide

/-- Art. 22: in force before it applies. -/
theorem entryIntoForce_before_application : entryIntoForce < applicationDate := by decide

end EuLaw.Budget.MFF
