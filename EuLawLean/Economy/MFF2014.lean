import EuLawLean.Budget.MFF
import EuLawLean.Regional.CPR2014
import EuLawLean.Economy.Assistance

/-!
# Regulation (EU, Euratom) No 1311/2013: the multiannual financial framework 2014 to 2020

## Sources

* Council Regulation (EU, Euratom) No 1311/2013 of 2 December 2013 laying down the multiannual
  financial framework for the years 2014-2020, OJ L 347, 20.12.2013, p. 884, CELEX 32013R1311,
  ELI <http://data.europa.eu/eli/reg/2013/1311/oj>.
* Version used: consolidated version 02013R1311-20200417, retrieved from CELLAR on 11 December
  2026. It includes the three amending acts recorded by CELLAR:
  - Council Regulation (EU, Euratom) 2015/623 of 21 April 2015 (M1, OJ L 103, 22.4.2015): the
    Annex;
  - Council Regulation (EU, Euratom) 2017/1123 of 20 June 2017 (M2, OJ L 163, 24.6.2017):
    Art. 3(2), Art. 5(2), Art. 6(1)(f), Art. 9(2), Art. 11 and Art. 14;
  - Council Regulation (EU, Euratom) 2020/538 of 17 April 2020 (M3, OJ L 119I, 17.4.2020): the
    second sentence of Art. 3(2), the heading and paragraph 1 of Art. 14, and the footnote
    citing Regulation 2012/2002.
  No later amending act is recorded. Only the consolidated text is modelled; the figures of the
  original 2013 text and of the intermediate versions were not read and are not modelled.
* Reused modules: carry-over, the 1 October quarter, the own resources check, the offset of a
  payment adjustment and the unity of the budget come from the 2021-2027 MFF module
  `EuLaw.Budget.MFF` (imported, never opened, to avoid name clashes); the 2 % deflator is the
  one of `EuLaw.Regional.SolidarityFund.in2011Prices`; Cohesion Fund eligibility (Art. 7(3)) is
  `EuLaw.Regional.CPR2014.cohesionFundEligible`; the balance-of-payments facility of Art. 3(3)
  is `EuLaw.Economy.Assistance.BoP`; entry into force uses
  `EuLaw.Institutions.OfficialJournal.entryIntoForce`. No module of the repository holds the
  2014-2020 figures of Galileo, ITER or Copernicus (`Programmes.SpaceProgramme` is the
  2021-2027 programme), so Art. 16 has no bridge.
* Pending proposals were not checked against their text; none is modelled.

No judgment of the Court of Justice is cited: CELLAR links none to the act.

## Legal status on 11 December 2026

CELLAR flags the act in force. Its operative content is limited to 2014-2020 (Art. 1 and the
Annex). The extension of Art. 25 second paragraph applies only if no new MFF Regulation was
adopted before 31 December 2020; Regulation 2020/2093 was adopted on 17 December 2020 and applies
from 1 January 2021 (see `EuLaw.Budget.MFF`), so the extension was never triggered. The longest
run-off windows of the act (n+1 in Arts. 9(2) and 10(1), n+3 in Arts. 8 and 11(2)) ended at the
latest with the year 2023. The act is treated as spent from 1 January 2021 (`spentFrom`); no
repealing act was read.

## Units

Amounts of the Annex and of Arts. 5, 9 to 12, 15 and 16 are in EUR million at 2011 prices, the
unit of the text, as plain `Nat`; `toEuro` and `toCents` convert them. Art. 7 works in euros
(its EUR 4 billion carries no price base). Percentages of GNI in the Annex and in Art. 13 are in
basis points (0,88 % = 88; 0,03 % = 3).

## Checked figures and rules

* Art. 1 and Annex (as replaced by 2015/623): every commitment and payment row for 2014 to 2020
  with the stated totals (total commitments EUR 959 512 million, total payments
  EUR 908 400 million), heading 1 = 1a + 1b, the "of which" sub-ceilings within their heading,
  the four GNI rows (commitments, payments, margin available, own resources ceiling 1,23 %),
  with the margin row equal to the own resources ceiling minus the payments row in every column.
* Art. 2: mid-term review by the end of 2016; preallocated national envelopes not reduced
  except under Art. 7.
* Art. 3(1): compliance with the annual ceilings; the heading 2 sub-ceiling.
* Art. 3(2): the seven resources whose commitment appropriations may be entered over and above
  the ceilings (Emergency Aid Reserve, Solidarity Fund, Flexibility Instrument, EGF,
  Contingency Margin, Art. 15 flexibility, Global Margin for Commitments).
* Art. 3(3): guarantees for loans under Regulations 332/2002 and 407/2010 over and above the
  ceilings.
* Art. 4: payments within the own resources ceiling (Decision 2007/436); ceilings lowered by
  revision where necessary.
* Art. 5 (para. 2 as amended by 2017/1123): from 2015 the payment ceilings of 2015 to 2020 are
  raised by the shortfall of executed payments against the ceiling of year n-1; the uplift
  compared with the original ceiling is at most EUR 7 000 million (2018), 11 000 million (2019)
  and 13 000 million (2020); the uplift is fully offset by reducing the ceiling of year n-1.
* Art. 6: the six technical adjustments (points (a) to (f)), the fixed 2 % deflator, no further
  technical adjustment except under Arts. 7 and 8.
* Art. 7: cohesion envelopes adjusted when the cumulative GDP divergence exceeds 5 %; Cohesion
  Fund eligibility changes; spread in equal proportions over 2017 to 2020; total net effect at
  most EUR 4 billion.
* Art. 8: suspended commitments of year n re-budgeted at the latest in year n+3.
* Art. 9 (para. 2 as amended): Emergency Aid Reserve EUR 300 million a year, usable up to n+1,
  previous year first, then lapse.
* Art. 10: Solidarity Fund at most EUR 500 million a year, one quarter still available on
  1 October, usable up to n+1, previous year first, then lapse; in exceptional cases financed
  from the following year's amount (no cap stated).
* Art. 11 (as amended): Flexibility Instrument EUR 600 million a year, increased from 2017 by
  the lapsed portions of the Solidarity Fund and the EGF of the previous year; usable up to n+3,
  oldest first, then lapse.
* Art. 12: EGF at most EUR 150 million a year.
* Art. 13: Contingency Margin of up to 0,03 % of GNI, last resort, only for an amending or annual
  budget, within the technical-adjustment maximum and the own resources ceiling, fully offset
  against margins.
* Art. 14 (as amended): Global Margin for Commitments for 2016 to 2020, calculated in the
  technical adjustment, from the margins left below the commitment ceilings.
* Art. 15: up to EUR 2 543 million frontloaded in 2014 and 2015, fully offset (annual totals and
  heading totals unchanged).
* Art. 16: Galileo and EGNOS at most EUR 6 300 million, ITER 2 707 million, Copernicus
  3 786 million.
* Arts. 17 to 22: revision grounds; Art. 17(1) own resources ceiling; Art. 17(3) to (5)
  conditions; Art. 18 decision before 1 May of year n; Art. 19 revision adopted before
  1 May 2015 for rules adopted after 1 January 2014.
* Art. 24: unity of the budget.
* Art. 25: proposal before 1 January 2018; extension of the 2020 ceilings if no new MFF is
  adopted before 31 December 2020.
* Art. 26: entry into force on the third day after publication (23 December 2013); application
  from 1 January 2014.

## Assumptions

* Art. 5(1): "year n" is the year in which the technical adjustment is made; the shortfall of
  year n-1 may be spread over any of the years n to 2020 (the text says "the payment ceiling for
  the years 2015-2020"). The maxima of Art. 5(2), measured "as compared to the original payment
  ceiling", cap the cumulative uplift of each target year (`prior` is the uplift already made).
* Art. 6(2): revaluation at year-y prices multiplies by 1,02 to the power y - 2011 and rounds
  down in the unit of the input (the same rule as `SolidarityFund.in2011Prices`).
* Art. 7(1): "more than" 5 % in either direction is strict: a divergence of exactly 5 % does not
  trigger an adjustment. Art. 7(2) and (4): "equal proportions" is computed in euros; the
  indivisible remainder (at most three euros) goes to 2017. Art. 7(5): the EUR 4 billion is
  compared with the net effect in the same unit as the adjustments, without a price base.
* Art. 10(1): "at least one quarter ... shall remain available" is read as remaining amount
  times four at least the annual amount (as in the 2021-2027 module).
* Art. 11(1)(b): Art. 12 does not say when the EGF amount lapses; the portion not used by the
  end of the year is read as lapsed.
* Art. 14(1): the margins are an input (the text does not say of which year); the helper
  `marginsLeft` computes them from the Annex and the commitments used.
* Art. 15: the frontloading is a set of shifts (heading, year, amount); "leave unchanged the
  total annual ceilings ... and the total allocation per heading" is read as every yearly net
  and every heading net being zero; the frontloaded amount is the sum of the increases in 2014
  and 2015.
* Art. 25: "before 31 December 2020" is strict.
* Arts. 2, 4(1), 13, 17 and 18: qualitative conditions (unforeseen circumstances, last resort,
  consistency with the own resources ceiling) are Boolean inputs. Art. 23 (interinstitutional
  cooperation) is not modelled.

## Observations

* Art. 12(1) still refers to Regulation (EC) No 1927/2006 for the objectives of the EGF, while
  Art. 3(2) as amended by 2017/1123 cites Regulation (EU) No 1309/2013, which repealed it.
* Art. 3(2) opens with "the special instruments provided for in Articles 9 to 15"; Art. 16
  (large-scale projects) is not among the resources entered over and above the ceilings.
-/

namespace EuLaw.Economy.MFF2014

open EuLaw.Time

/-! ## Units and years (Art. 1) -/

/-- Units section (Art. 1, Annex): converts EUR million into euros. -/
def toEuro (m : Nat) : Nat := m * 1000000

/-- Units section (Art. 1, Annex): converts EUR million into cents. -/
def toCents (m : Nat) : Nat := m * 100000000

/-- Art. 1: the years covered by the MFF. -/
def years : List Nat := [2014, 2015, 2016, 2017, 2018, 2019, 2020]

/-- Art. 1: whether a year is covered by the MFF (2014 to 2020). -/
def covered (y : Nat) : Bool := 2014 ≤ y && y ≤ 2020

/-! ## Annex: ceilings in EUR million, 2011 prices -/

/-- Annex: the rows of the table (headings, sub-headings, sub-ceilings and totals). -/
inductive Line where
  /-- Heading 1, Smart and Inclusive Growth. -/
  | h1
  /-- Heading 1a, Competitiveness for growth and jobs. -/
  | h1a
  /-- Heading 1b, Economic, social and territorial cohesion. -/
  | h1b
  /-- Heading 2, Sustainable Growth: Natural Resources. -/
  | h2
  /-- Heading 2, of which market related expenditure and direct payments (Art. 3(1)
      sub-ceiling). -/
  | h2Market
  /-- Heading 3, Security and citizenship. -/
  | h3
  /-- Heading 4, Global Europe. -/
  | h4
  /-- Heading 5, Administration. -/
  | h5
  /-- Heading 5, of which administrative expenditure of the institutions. -/
  | h5Admin
  /-- Heading 6, Compensations. -/
  | h6
  /-- Total commitment appropriations. -/
  | totalCommitments
  /-- Total payment appropriations. -/
  | totalPayments
  deriving DecidableEq, Repr

/-- Annex: every row. -/
def Line.all : List Line :=
  [.h1, .h1a, .h1b, .h2, .h2Market, .h3, .h4, .h5, .h5Admin, .h6, .totalCommitments,
   .totalPayments]

/-- Annex: the six headings whose sum is the total of commitment appropriations. -/
def headings : List Line := [.h1, .h2, .h3, .h4, .h5, .h6]

/-- Annex: the yearly amounts of a row, 2014 to 2020, EUR million at 2011 prices. -/
def row : Line → List Nat
  | .h1 => [49713, 72047, 62771, 64277, 65528, 67214, 69004]
  | .h1a => [15605, 16321, 16726, 17693, 18490, 19700, 21079]
  | .h1b => [34108, 55726, 46045, 46584, 47038, 47514, 47925]
  | .h2 => [46981, 59765, 58204, 53448, 52466, 51503, 50558]
  | .h2Market => [41254, 40938, 40418, 39834, 39076, 38332, 37602]
  | .h3 => [1637, 2269, 2306, 2289, 2312, 2391, 2469]
  | .h4 => [7854, 8083, 8281, 8375, 8553, 8764, 8794]
  | .h5 => [8218, 8385, 8589, 8807, 9007, 9206, 9417]
  | .h5Admin => [6649, 6791, 6955, 7110, 7278, 7425, 7590]
  | .h6 => [27, 0, 0, 0, 0, 0, 0]
  | .totalCommitments => [114430, 150549, 140151, 137196, 137866, 139078, 140242]
  | .totalPayments => [128030, 131095, 131046, 126777, 129778, 130893, 130781]

/-- Annex: the column "Total 2014-2020" as printed. -/
def statedTotal : Line → Nat
  | .h1 => 450554
  | .h1a => 125614
  | .h1b => 324940
  | .h2 => 372925
  | .h2Market => 277454
  | .h3 => 15673
  | .h4 => 58704
  | .h5 => 61629
  | .h5Admin => 49798
  | .h6 => 27
  | .totalCommitments => 959512
  | .totalPayments => 908400

/-- Art. 3(1) with the Annex: the ceiling of a row for a year (zero outside 2014 to 2020). -/
def ceiling (l : Line) (y : Nat) : Nat :=
  if covered y then (row l).getD (y - 2014) 0 else 0

/-- Annex: every row has seven yearly amounts. -/
theorem row_length (l : Line) : (row l).length = 7 := by
  cases l <;> rfl

/-- Annex: every row adds up to the printed total 2014-2020. -/
theorem row_sum (l : Line) : (row l).sum = statedTotal l := by
  cases l <;> decide

/-- Annex: in every year heading 1 is the sum of headings 1a and 1b. -/
theorem h1_eq (y : Nat) : ceiling .h1 y = ceiling .h1a y + ceiling .h1b y := by
  unfold ceiling
  by_cases hc : covered y = true
  · simp only [hc, ite_true]
    have h1 : 2014 ≤ y ∧ y ≤ 2020 := by simpa [covered] using hc
    have : y - 2014 < 7 := by omega
    generalize y - 2014 = k at this
    match k, this with
    | 0, _ => rfl
    | 1, _ => rfl
    | 2, _ => rfl
    | 3, _ => rfl
    | 4, _ => rfl
    | 5, _ => rfl
    | 6, _ => rfl
  · simp [hc]

/-- Annex: the yearly total of commitments, as the sum of the six headings. -/
def headingSum (y : Nat) : Nat := (headings.map (fun l => ceiling l y)).sum

/-- Annex: in every year 2014 to 2020 the printed total of commitments equals the sum of the six
    headings. -/
theorem totalCommitments_eq : ∀ y ∈ years, ceiling .totalCommitments y = headingSum y := by
  decide

/-- Annex: the column totals also add up over the whole period. -/
theorem total_column :
    (headings.map statedTotal).sum = statedTotal .totalCommitments ∧
    statedTotal .h1a + statedTotal .h1b = statedTotal .h1 := by
  decide

/-- Annex: the "of which" sub-ceilings never exceed their heading. -/
theorem subceilings_le : ∀ y ∈ years,
    ceiling .h2Market y ≤ ceiling .h2 y ∧ ceiling .h5Admin y ≤ ceiling .h5 y := by
  decide

/-- Annex: counterexample to "payments never exceed commitments": in 2014 the payment ceiling
    is above the commitment ceiling. -/
theorem payments_exceed_commitments_2014 :
    ceiling .totalCommitments 2014 < ceiling .totalPayments 2014 := by decide

/-- Annex: over the whole period commitments exceed payments by EUR 51 112 million. -/
theorem commitments_minus_payments :
    statedTotal .totalCommitments - statedTotal .totalPayments = 51112 := by decide

/-- Annex: heading 6 (Compensations) has an amount only in 2014. -/
theorem h6_only_2014 : ∀ y ∈ years, 2014 < y → ceiling .h6 y = 0 := by decide

/-- Art. 1 with the Annex: no ceiling outside 2014 to 2020. -/
theorem ceiling_outside (l : Line) (y : Nat) (h : covered y = false) : ceiling l y = 0 := by
  simp [ceiling, h]

/-- Annex: the rows expressed as a percentage of GNI, in basis points (seven years, then the
    period). -/
inductive GniRow where
  /-- Total commitment appropriations as a percentage of GNI. -/
  | commitments
  /-- Total payment appropriations as a percentage of GNI. -/
  | payments
  /-- Margin available. -/
  | margin
  /-- Own resources ceiling as a percentage of GNI. -/
  | ownResources
  deriving DecidableEq, Repr

/-- Annex: the printed GNI percentages, in basis points, 2014 to 2020 and the period total. -/
def gniRow : GniRow → List Nat
  | .commitments => [88, 113, 103, 100, 99, 98, 98, 100]
  | .payments => [98, 98, 97, 92, 93, 93, 91, 95]
  | .margin => [25, 25, 26, 31, 30, 30, 32, 28]
  | .ownResources => [123, 123, 123, 123, 123, 123, 123, 123]

/-- Annex: in every column the margin available is the own resources ceiling minus the payment
    appropriations, both as a percentage of GNI. -/
theorem margin_row_eq :
    List.zipWith (· + ·) (gniRow .margin) (gniRow .payments) = gniRow .ownResources := by
  decide

/-- Art. 4(1) with the Annex: in every column the payment appropriations stay within the own
    resources ceiling of 1,23 % of GNI. -/
theorem payments_within_ownResources :
    (List.zip (gniRow .payments) (gniRow .ownResources)).all (fun p => p.1 ≤ p.2) = true := by
  decide

/-- Annex: counterexample to "commitments as a percentage of GNI stay within payments": from
    2015 on the commitments row exceeds the payments row. -/
theorem commitments_pct_above_2015 :
    (gniRow .commitments).getD 1 0 > (gniRow .payments).getD 1 0 := by decide

/-- Bridge to Regulation 1303/2013 (`EuLaw.Regional.CPR2014`): the total of heading 1b, in
    euros, is not the Art. 91(1) CPR amount of resources for cohesion (both in 2011 prices); it
    is EUR 5 165 627 309 lower. -/
theorem h1b_vs_cpr :
    toEuro (statedTotal .h1b) < EuLaw.Regional.CPR2014.cohesionResources ∧
    EuLaw.Regional.CPR2014.cohesionResources - toEuro (statedTotal .h1b) = 5165627309 := by
  decide

/-! ## Art. 2: mid-term review -/

/-- Art. 2: the review is presented by the end of 2016 at the latest. -/
def reviewDeadline : Date := ⟨2016, 12, 31⟩

/-- Art. 2: whether a review presented on `d` is in time. -/
def reviewInTime (d : Date) : Bool := decide (d ≤ reviewDeadline)

/-- Art. 2 last sentence: a revision following the review does not reduce a preallocated
    national envelope, without prejudice to Art. 7. -/
def envelopeRevisionOk (byArt7 : Bool) (before after : Nat) : Bool := byArt7 || before ≤ after

/-! ## Art. 3: compliance with the ceilings, special instruments and guarantees -/

/-- Art. 3(2): the resources whose commitment appropriations may be entered over and above the
    ceilings of the relevant headings. -/
inductive Instrument where
  /-- Art. 9: Emergency Aid Reserve. -/
  | emergencyAidReserve
  /-- Art. 10: European Union Solidarity Fund. -/
  | solidarityFund
  /-- Art. 11: Flexibility Instrument. -/
  | flexibility
  /-- Art. 12: European Globalisation Adjustment Fund. -/
  | egf
  /-- Art. 13: Contingency Margin. -/
  | contingencyMargin
  /-- Art. 15: specific flexibility to tackle youth unemployment and strengthen research. -/
  | youthResearch
  /-- Art. 14: Global Margin for Commitments. -/
  | globalMarginCommitments
  deriving DecidableEq, Repr

/-- Arts. 9 to 15: the article establishing each resource. -/
def Instrument.article : Instrument → Nat
  | .emergencyAidReserve => 9
  | .solidarityFund => 10
  | .flexibility => 11
  | .egf => 12
  | .contingencyMargin => 13
  | .globalMarginCommitments => 14
  | .youthResearch => 15

/-- Art. 3(3): the loan guarantees mobilised over and above the ceilings. -/
inductive Guarantee where
  /-- Regulation (EC) No 332/2002: medium-term financial assistance for Member States' balances
      of payments. -/
  | balanceOfPayments
  /-- Regulation (EU) No 407/2010: European financial stabilisation mechanism. -/
  | efsm
  deriving DecidableEq, Repr

/-- Art. 3: how an appropriation is financed. -/
inductive Funding where
  /-- Within the MFF ceilings of the Annex. -/
  | underCeilings
  /-- One of the resources of Art. 3(2). -/
  | instrument (i : Instrument)
  /-- The mobilisation of a guarantee (Art. 3(3)). -/
  | guarantee (g : Guarantee)
  deriving DecidableEq, Repr

/-- Art. 3(2) and (3): only appropriations under the ceilings count against them. -/
def Funding.countsAgainstCeiling : Funding → Bool
  | .underCeilings => true
  | _ => false

/-- Art. 3(1) to (3): the amount charged against a ceiling by a list of appropriations. -/
def charged (items : List (Funding × Nat)) : Nat :=
  ((items.filter (fun p => p.1.countsAgainstCeiling)).map Prod.snd).sum

/-- Art. 3(1): compliance of the amount charged with the annual ceiling. -/
def complies (items : List (Funding × Nat)) (ceil : Nat) : Bool := charged items ≤ ceil

/-- Art. 3(2): adding an appropriation from a special instrument does not change what is
    charged against the ceilings. -/
theorem charged_instrument (items : List (Funding × Nat)) (i : Instrument) (a : Nat) :
    charged ((.instrument i, a) :: items) = charged items := by
  simp [charged, Funding.countsAgainstCeiling]

/-- Art. 3(3): the same holds for a mobilised guarantee. -/
theorem charged_guarantee (items : List (Funding × Nat)) (g : Guarantee) (a : Nat) :
    charged ((.guarantee g, a) :: items) = charged items := by
  simp [charged, Funding.countsAgainstCeiling]

/-- Art. 3(2): compliance is preserved by special-instrument appropriations. -/
theorem complies_instrument (items : List (Funding × Nat)) (i : Instrument) (a c : Nat)
    (h : complies items c = true) : complies ((.instrument i, a) :: items) c = true := by
  simpa [complies, charged_instrument] using h

/-- Bridge for Art. 3(3) to Regulation 332/2002 (`EuLaw.Economy.Assistance.BoP`): when the MFF
    started to apply, the outstanding balance-of-payments loans were capped at EUR 50 billion. -/
theorem bop_ceiling_2014 :
    EuLaw.Economy.Assistance.BoP.ceilingOn ⟨2014, 1, 1⟩ = 50000000000 := by decide

/-! ## Art. 4: own resources ceiling -/

/-- Art. 4(1): the payments of a year respect the own resources ceiling, in basis points of
    GNI (reuses `EuLaw.Budget.MFF.respectsOwnResources`). -/
def respectsOwnResources (payments gni ceilingBp : Nat) : Bool :=
  EuLaw.Budget.MFF.respectsOwnResources payments gni ceilingBp

/-- Art. 4 with the Annex: the own resources ceiling of Decision 2007/436, 1,23 % of GNI. -/
def ownResourcesCeilingBp : Nat := 123

/-- Art. 4(2): lowering a ceiling by revision never raises it (reuses
    `EuLaw.Budget.MFF.lowered`). -/
theorem lowered_le (c k : Nat) : EuLaw.Budget.MFF.lowered c k ≤ c :=
  EuLaw.Budget.MFF.lowered_le c k

/-! ## Art. 5: global margin for payments -/

/-- Art. 5(1): the years in which the adjustment is made (every year starting in 2015, for the
    ceilings of 2015 to 2020). -/
def art5Year (n : Nat) : Bool := 2015 ≤ n && n ≤ 2020

/-- Art. 5(2): maximum uplift compared with the original payment ceiling, EUR million at 2011
    prices (none stated for 2015 to 2017). -/
def art5Max : Nat → Option Nat
  | 2018 => some 7000
  | 2019 => some 11000
  | 2020 => some 13000
  | _ => none

/-- Art. 5(1): the difference between the payment ceiling and the executed payments of year
    n-1 (zero if the ceiling was used up). -/
def shortfall (ceilPrev executedPrev : Nat) : Nat := ceilPrev - executedPrev

/-- Art. 5(1): an upward adjustment made in year `year`, spread over target years. -/
structure Uplift where
  /-- The year n in which the technical adjustment is made. -/
  year : Nat
  /-- Target years and amounts, EUR million at 2011 prices. -/
  targets : List (Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 5(1): the total uplift. -/
def Uplift.total (u : Uplift) : Nat := (u.targets.map Prod.snd).sum

/-- Art. 5(1): the uplift of one target year. -/
def Uplift.toYear (u : Uplift) (t : Nat) : Nat :=
  ((u.targets.filter (fun p => p.1 == t)).map Prod.snd).sum

/-- Art. 5(2): the cumulative uplift of target year `t` (`prior` already made plus this one)
    stays within its maximum. -/
def withinMax (prior : Nat → Nat) (u : Uplift) (t : Nat) : Bool :=
  match art5Max t with
  | some m => prior t + u.toYear t ≤ m
  | none => true

/-- Art. 5(1) and (2): an uplift is lawful: made in 2015 to 2020, on target years from n to
    2020, equal to the shortfall of year n-1, and within the 2018-2020 maxima. -/
def Uplift.valid (u : Uplift) (sf : Nat) (prior : Nat → Nat) : Bool :=
  art5Year u.year && u.targets.all (fun p => u.year ≤ p.1 && p.1 ≤ 2020) && u.total == sf &&
  [2018, 2019, 2020].all (withinMax prior u)

/-- Art. 5(1): a lawful uplift equals the shortfall. -/
theorem valid_total (u : Uplift) (sf : Nat) (prior : Nat → Nat) (h : u.valid sf prior = true) :
    u.total = sf := by
  simp only [Uplift.valid, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.2

/-- Art. 5(2): after a lawful uplift the 2020 ceiling is at most EUR 13 000 million above the
    original. -/
theorem valid_2020 (u : Uplift) (sf : Nat) (prior : Nat → Nat) (h : u.valid sf prior = true) :
    prior 2020 + u.toYear 2020 ≤ 13000 := by
  simp only [Uplift.valid, Bool.and_eq_true, List.all_cons, List.all_nil, Bool.and_true] at h
  have h4 := h.2.2.2
  simpa [withinMax, art5Max] using h4

/-- Art. 5(1): no adjustment year before 2015 or after 2020. -/
theorem art5Year_bounds (n : Nat) (h : art5Year n = true) : 2015 ≤ n ∧ n ≤ 2020 := by
  simpa [art5Year] using h

/-- Art. 5(3): the ceiling of year n-1 after the offset. -/
def offsetPrev (ceilPrev : Nat) (u : Uplift) : Nat := ceilPrev - u.total

/-- Art. 5(3): the offset removes from year n-1 exactly what the uplift adds. -/
theorem offsetPrev_add (c : Nat) (u : Uplift) (h : u.total ≤ c) :
    offsetPrev c u + u.total = c := by
  unfold offsetPrev; omega

/-- Art. 5(3): for a single target year the pair of ceilings keeps its sum (reuses
    `EuLaw.Budget.MFF.offsetAdjustment_sum`). -/
theorem single_target_sum (p n x : Nat) (h : x ≤ p) :
    (EuLaw.Budget.MFF.offsetAdjustment p n x).1 + (EuLaw.Budget.MFF.offsetAdjustment p n x).2 =
      p + n :=
  EuLaw.Budget.MFF.offsetAdjustment_sum p n x h

/-- Art. 5(2): the three maxima together allow EUR 31 000 million on 2018 to 2020. -/
theorem art5Max_full :
    (⟨2015, [(2018, 7000), (2019, 11000), (2020, 13000)]⟩ : Uplift).valid 31000
      (fun _ => 0) = true := by decide

/-- Art. 5(2): counterexample: EUR 8 000 million on 2018 exceeds its maximum, even when the
    total matches the shortfall. -/
theorem art5Max_2018_binds :
    (⟨2015, [(2018, 8000)]⟩ : Uplift).valid 8000 (fun _ => 0) = false := by decide

/-- Art. 5(2): no maximum for 2015 to 2017. -/
theorem art5_uncapped_2017 :
    (⟨2016, [(2017, 40000)]⟩ : Uplift).valid 40000 (fun _ => 0) = true := by decide

/-! ## Art. 6: technical adjustments with the 2 % deflator -/

/-- Art. 6(1): the six technical adjustments made each year ahead of the procedure for n+1. -/
inductive TechnicalAdjustment where
  /-- Point (a): revaluation of the ceilings at year n+1 prices. -/
  | revaluation
  /-- Point (b): margin under the own resources ceiling. -/
  | ownResourcesMargin
  /-- Point (c): absolute amount of the Contingency Margin (Art. 13). -/
  | contingencyMargin
  /-- Point (d): global margin for payments (Art. 5). -/
  | globalMarginPayments
  /-- Point (e): global margin for commitments (Art. 14). -/
  | globalMarginCommitments
  /-- Point (f): amounts made available to the Flexibility Instrument (Art. 11(1)). -/
  | flexibilityAmounts
  deriving DecidableEq, Repr

/-- Art. 6(1): the list of the six adjustments. -/
def TechnicalAdjustment.all : List TechnicalAdjustment :=
  [.revaluation, .ownResourcesMargin, .contingencyMargin, .globalMarginPayments,
   .globalMarginCommitments, .flexibilityAmounts]

/-- Art. 6(2): the fixed deflator, in basis points (2 %). -/
def deflatorBp : Nat := 200

/-- Art. 6(1)(a) and (2): revaluation of an amount at 2011 prices into year-`y` prices with the
    fixed 2 % deflator, rounded down in the unit of the input. -/
def revalue (amount y : Nat) : Nat :=
  amount * 102 ^ (y - 2011) / 100 ^ (y - 2011)

/-- Art. 6(2): the deflator is the one already used for the Solidarity Fund thresholds
    (`EuLaw.Regional.SolidarityFund.in2011Prices`). -/
theorem revalue_eq_in2011Prices (a y : Nat) :
    revalue a y = EuLaw.Regional.SolidarityFund.in2011Prices a y := rfl

/-- Art. 6(2): 102 / 100 is the deflator of `deflatorBp`. -/
theorem deflator_consistent : 100 * (10000 + deflatorBp) = 102 * 10000 := by decide

/-- Helper for Art. 6(2): one more year of deflator never lowers an amount. -/
theorem revalue_step (a k : Nat) :
    a * 102 ^ k / 100 ^ k ≤ a * 102 ^ (k + 1) / 100 ^ (k + 1) := by
  have hpos : 0 < 100 := by decide
  have h1 : a * 102 ^ k / 100 ^ k = (a * 102 ^ k * 100) / (100 ^ k * 100) :=
    (Nat.mul_div_mul_right _ _ hpos).symm
  rw [h1, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc]
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ (by decide)

/-- Helper for Art. 6(2): the revaluation factor is monotone in the number of years. -/
theorem revalue_le_add (a k j : Nat) :
    a * 102 ^ k / 100 ^ k ≤ a * 102 ^ (k + j) / 100 ^ (k + j) := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih => exact Nat.le_trans ih (revalue_step a (k + j))

/-- Art. 6(2): at 2011 prices nothing changes. -/
theorem revalue_2011 (a : Nat) : revalue a 2011 = a := by
  simp [revalue]

/-- Art. 6(2): a revalued amount is never below its 2011 value. -/
theorem le_revalue (a y : Nat) : a ≤ revalue a y := by
  have h := revalue_le_add a 0 (y - 2011)
  simp only [Nat.pow_zero, Nat.mul_one, Nat.div_one, Nat.zero_add] at h
  simpa [revalue] using h

/-- Art. 6(2): the revaluation is monotone in the year. -/
theorem revalue_mono_year (a : Nat) {y y' : Nat} (h : y ≤ y') : revalue a y ≤ revalue a y' := by
  have hk : y' - 2011 = (y - 2011) + (y' - 2011 - (y - 2011)) := by omega
  unfold revalue
  rw [hk]
  exact revalue_le_add a _ _

/-- Art. 6(2): the revaluation is monotone in the amount. -/
theorem revalue_mono_amount {a b : Nat} (h : a ≤ b) (y : Nat) : revalue a y ≤ revalue b y := by
  unfold revalue
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 6(4): after the technical adjustment no further technical adjustment of the year is
    made, except the adjustments of Arts. 7 and 8. -/
def furtherAdjustmentAllowed (underArt7or8 : Bool) : Bool := underArt7or8

/-! ## Art. 7: adjustment of cohesion policy envelopes -/

/-- Art. 7(1): the cumulative divergence between observed and estimated GDP exceeds 5 % in
    either direction (strictly). -/
def divergenceExceeds (estimated observed : Nat) : Bool :=
  decide (100 * (observed - estimated) > 5 * estimated) ||
  decide (100 * (estimated - observed) > 5 * estimated)

/-- Art. 7(1): no adjustment when observed and estimated GDP coincide. -/
theorem no_divergence (e : Nat) : divergenceExceeds e e = false := by
  simp [divergenceExceeds]

/-- Art. 7(3): change of Cohesion Fund eligibility at the mid-term review of Art. 90(5) of
    Regulation 1303/2013. -/
inductive CohesionFundChange where
  /-- No change. -/
  | unchanged
  /-- The Member State becomes newly eligible: amounts added. -/
  | becomesEligible
  /-- The Member State loses its eligibility: amounts subtracted. -/
  | losesEligibility
  deriving DecidableEq, Repr

/-- Art. 7(3): the change, from GNI per head (per mille of the EU average) before and after the
    review, using `EuLaw.Regional.CPR2014.cohesionFundEligible` (below 90 %). -/
def cohesionFundChange (before after : Nat) : CohesionFundChange :=
  match EuLaw.Regional.CPR2014.cohesionFundEligible before,
      EuLaw.Regional.CPR2014.cohesionFundEligible after with
  | false, true => .becomesEligible
  | true, false => .losesEligibility
  | _, _ => .unchanged

/-- Art. 7(2) and (4): an adjustment (in euros) spread in equal proportions over 2017, 2018,
    2019 and 2020; the indivisible remainder goes to 2017 (assumption). -/
def art7Spread (a : Nat) : List Nat := [a / 4 + a % 4, a / 4, a / 4, a / 4]

/-- Art. 7(2) and (4): the spread moves exactly the adjustment. -/
theorem art7Spread_sum (a : Nat) : (art7Spread a).sum = a := by
  simp [art7Spread]
  omega

/-- Art. 7(5): the cap on the total net effect, EUR 4 billion, in euros. -/
def art7Cap : Nat := 4000000000

/-- Art. 7(5): the total net effect of the increases and decreases under Art. 7(1) and (3)
    stays within EUR 4 billion in either direction. -/
def netEffectOk (increases decreases : Nat) : Bool :=
  increases - decreases ≤ art7Cap && decreases - increases ≤ art7Cap

/-- Art. 7(5): large adjustments in both directions are allowed if they net out. -/
theorem netEffect_offsets : netEffectOk 9000000000 6000000000 = true := by decide

/-! ## Art. 8: suspended commitments -/

/-- Art. 8: suspended commitments of year `n` may be re-budgeted in year `m` only in a following
    year and not beyond year n+3. -/
def rebudgetAllowed (n m : Nat) : Bool := n < m && m ≤ n + 3

/-- Art. 8: the last year of re-budgeting. -/
theorem rebudget_last (n : Nat) :
    rebudgetAllowed n (n + 3) = true ∧ rebudgetAllowed n (n + 4) = false := by
  simp [rebudgetAllowed]

/-- Art. 8 compared with Art. 6(3) of Regulation 2020/2093: one year longer (n+3 instead of
    n+2). -/
theorem rebudget_longer_than_2021 :
    rebudgetAllowed 2020 2023 = true ∧
      EuLaw.Budget.MFF.suspendedEntryAllowed 2020 2023 = false := by
  decide

/-! ## Arts. 9 to 12: special instruments -/

/-- Art. 9(2): annual amount of the Emergency Aid Reserve, EUR million at 2011 prices. -/
def emergencyAidReserve : Nat := 300

/-- Art. 10(1): ceiling on the annual amount of the Solidarity Fund. -/
def solidarityFundMax : Nat := 500

/-- Art. 11(1): ceiling on the annual base amount of the Flexibility Instrument. -/
def flexibilityMax : Nat := 600

/-- Art. 12(1): maximum annual amount of the EGF. -/
def egfMax : Nat := 150

/-- Arts. 9(2) and 10(1): carry-over window of the Emergency Aid Reserve and the Solidarity Fund
    (n+1). -/
def reserveWindow : Nat := 1

/-- Art. 11(2): carry-over window of the Flexibility Instrument (n+3). -/
def flexibilityWindow : Nat := 3

/-- Arts. 9 to 12: the four annual amounts add up to EUR 1 550 million. -/
theorem instruments_sum :
    emergencyAidReserve + solidarityFundMax + flexibilityMax + egfMax = 1550 := by decide

/-- Art. 11(2) compared with Art. 12(2) of Regulation 2020/2093: one year longer. -/
theorem flexibilityWindow_longer : EuLaw.Budget.MFF.flexibilityWindow < flexibilityWindow := by
  decide

/-- Arts. 9(2), 10(1) and 11(2): drawing from tranches, oldest first (reuses
    `EuLaw.Budget.MFF.drawOldestFirst`). -/
def draw (ts : List Nat) (d : Nat) : List Nat := EuLaw.Budget.MFF.drawOldestFirst ts d

/-- Arts. 9(2), 10(1) and 11(2): a draw within the available amount removes exactly that
    amount. -/
theorem draw_sum (ts : List Nat) (d : Nat) (h : d ≤ ts.sum) : (draw ts d).sum + d = ts.sum :=
  EuLaw.Budget.MFF.drawOldestFirst_sum ts d h

/-- Arts. 9(2), 10(1) and 11(2): at year end the oldest tranche lapses once it reaches the
    window; returns the lapsed amount and the tranches kept (reuses `EuLaw.Budget.MFF.yearEnd`). -/
def lapse (window : Nat) (ts : List Nat) : Nat × List Nat := EuLaw.Budget.MFF.yearEnd window ts

/-- Arts. 9 to 11: nothing is lost at year end: lapsed plus kept equals what remained. -/
theorem lapse_sum (w : Nat) (ts : List Nat) : (lapse w ts).1 + (lapse w ts).2.sum = ts.sum :=
  EuLaw.Budget.MFF.yearEnd_sum w ts

/-- Art. 10(1): on 1 October at least one quarter of the annual amount remains available
    (reuses `EuLaw.Budget.MFF.octoberQuarterOk`). -/
def octoberQuarterOk (annual remaining : Nat) : Bool :=
  EuLaw.Budget.MFF.octoberQuarterOk annual remaining

/-- Art. 10(1): the most of the annual amount that may be used before 1 October. -/
def usableBeforeOctober (annual : Nat) : Nat := EuLaw.Budget.MFF.usableBeforeOctober annual

/-- Art. 10(1): using `usableBeforeOctober` keeps the quarter. -/
theorem usableBeforeOctober_ok (a : Nat) :
    octoberQuarterOk a (a - usableBeforeOctober a) = true :=
  EuLaw.Budget.MFF.usableBeforeOctober_ok a

/-- Art. 10(2): in exceptional cases, if the resources of the year of the disaster are
    insufficient, the Commission may propose financing the difference from the following year's
    annual amount; no cap on that advance is stated. -/
def solidarityAdvanceAllowed (exceptional insufficient : Bool) : Bool :=
  exceptional && insufficient

/-- Art. 10(2) compared with Art. 9(2) of Regulation 2020/2093: an advance of EUR 500 million
    is not excluded here, whereas the later text caps it at EUR 400 million (2018 prices). -/
theorem advance_uncapped :
    solidarityAdvanceAllowed true true = true ∧
    EuLaw.Budget.MFF.solidarityAdvanceAllowed true true 500 = false := by decide

/-- Art. 11(1): the base annual amount of the Flexibility Instrument (zero outside 2014 to
    2020). -/
def flexibilityBase (y : Nat) : Nat := if covered y then flexibilityMax else 0

/-- Art. 11(1) second subparagraph: from 2017 the annual amount is increased by the portions of
    the Solidarity Fund and of the EGF that lapsed in the previous year. -/
def flexibilityAnnual (y lapsedSolidarity lapsedEgf : Nat) : Nat :=
  flexibilityBase y + (if 2017 ≤ y then lapsedSolidarity + lapsedEgf else 0)

/-- Art. 11(1): lapsed amounts only increase the Flexibility Instrument. -/
theorem flexibilityAnnual_ge (y a b : Nat) : flexibilityBase y ≤ flexibilityAnnual y a b := by
  unfold flexibilityAnnual; omega

/-- Art. 11(1): before 2017 lapsed amounts do not increase it. -/
theorem flexibilityAnnual_before_2017 (y a b : Nat) (h : y < 2017) :
    flexibilityAnnual y a b = flexibilityBase y := by
  unfold flexibilityAnnual
  have : ¬ 2017 ≤ y := by omega
  simp [this]

/-- Art. 11(1): the increase is monotone in the lapsed amounts. -/
theorem flexibilityAnnual_mono (y : Nat) {a a' b b' : Nat} (ha : a ≤ a') (hb : b ≤ b') :
    flexibilityAnnual y a b ≤ flexibilityAnnual y a' b' := by
  unfold flexibilityAnnual
  split <;> omega

/-! ## Art. 13: Contingency Margin -/

/-- Art. 13(1): the Contingency Margin, 0,03 % of the GNI of the Union (same unit as `gni`). -/
def contingencyCap (gni : Nat) : Nat := gni * 3 / 10000

/-- Art. 13: a recourse to the Contingency Margin. -/
structure ContingencyRecourse where
  /-- The amount mobilised. -/
  amount : Nat
  /-- Art. 13(2): the maximum foreseen in the annual technical adjustment (Art. 6(1)(c)). -/
  technicalMax : Nat
  /-- Art. 13(3): the amount offset against heading margins of current or future years. -/
  offset : Nat
  /-- Art. 13(3) and (4): the margins available for the offset. -/
  marginsAvailable : Nat
  /-- Art. 13(1): mobilised in relation to an amending or annual budget. -/
  inAmendingOrAnnualBudget : Bool
  /-- Art. 13(1): used as a last resort for unforeseen circumstances. -/
  lastResort : Bool
  /-- Art. 13(2): consistent with the own resources ceiling. -/
  withinOwnResources : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) to (4): the recourse is lawful. -/
def ContingencyRecourse.lawful (r : ContingencyRecourse) (gni : Nat) : Bool :=
  r.inAmendingOrAnnualBudget && r.lastResort && r.withinOwnResources &&
  r.amount ≤ contingencyCap gni && r.amount ≤ r.technicalMax &&
  r.offset == r.amount && r.offset ≤ r.marginsAvailable

/-- Art. 13(1): a lawful recourse stays within 0,03 % of GNI. -/
theorem lawful_le_cap (r : ContingencyRecourse) (gni : Nat) (h : r.lawful gni = true) :
    r.amount ≤ contingencyCap gni := by
  simp only [ContingencyRecourse.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 13(3) and (4): a lawful recourse is fully offset within the available margins, so the
    total ceilings are not exceeded. -/
theorem lawful_offset (r : ContingencyRecourse) (gni : Nat) (h : r.lawful gni = true) :
    r.offset = r.amount ∧ r.amount ≤ r.marginsAvailable := by
  simp only [ContingencyRecourse.lawful, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.2, h.1.2 ▸ h.2⟩

/-- Art. 13(1): the cap rises with GNI. -/
theorem contingencyCap_mono {g g' : Nat} (h : g ≤ g') : contingencyCap g ≤ contingencyCap g' :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Art. 14: Global Margin for Commitments -/

/-- Art. 14(1): the years for which the Global Margin for Commitments is made available. -/
def gmcYear (y : Nat) : Bool := 2016 ≤ y && y ≤ 2020

/-- Art. 14(1): the margins left below the commitment ceilings of the headings in year `y`,
    given the commitments used per heading. -/
def marginsLeft (y : Nat) (used : Line → Nat) : Nat :=
  (headings.map (fun l => ceiling l y - used l)).sum

/-- Helper for Art. 14(1): a sum of truncated differences is at most the sum of the minuends. -/
theorem sum_sub_le (ls : List Line) (f g : Line → Nat) :
    (ls.map (fun l => f l - g l)).sum ≤ (ls.map f).sum := by
  induction ls with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Art. 14(1): the margins left never exceed the sum of the heading ceilings. -/
theorem marginsLeft_le (y : Nat) (used : Line → Nat) : marginsLeft y used ≤ headingSum y :=
  sum_sub_le headings _ _

/-- Art. 14(1) and (2): the amount of the Global Margin for Commitments available for year `y`
    over and above the ceilings, from the margins calculated in the technical adjustment. -/
def gmcAvailable (y margins : Nat) : Nat := if gmcYear y then margins else 0

/-- Art. 14(2): the European Parliament and the Council mobilise all or part of it. -/
def gmcMobilisable (y margins amount : Nat) : Bool := amount ≤ gmcAvailable y margins

/-- Art. 14(1): nothing is available for 2014 or 2015. -/
theorem gmc_none_2015 (m : Nat) : gmcAvailable 2015 m = 0 ∧ gmcAvailable 2014 m = 0 := by
  simp [gmcAvailable, gmcYear]

/-! ## Art. 15: frontloading for youth employment and research -/

/-- Art. 15: the maximum frontloaded in 2014 and 2015, EUR million at 2011 prices. -/
def frontloadMax : Nat := 2543

/-- Art. 15: a shift of commitment appropriations of one heading in one year. -/
structure Shift where
  /-- The heading. -/
  line : Line
  /-- The year. -/
  year : Nat
  /-- The change, EUR million at 2011 prices (positive: frontloaded). -/
  delta : Int
  deriving DecidableEq, Repr

/-- Art. 15: the net change of the year's total. -/
def yearNet (fs : List Shift) (y : Nat) : Int :=
  ((fs.filter (fun s => s.year == y)).map (·.delta)).sum

/-- Art. 15: the net change of a heading over the period. -/
def lineNet (fs : List Shift) (l : Line) : Int :=
  ((fs.filter (fun s => s.line == l)).map (·.delta)).sum

/-- Art. 15: the amount frontloaded, the increases in 2014 and 2015. -/
def frontloaded (fs : List Shift) : Int :=
  ((fs.filter (fun s => (s.year == 2014 || s.year == 2015) && decide (0 < s.delta))).map
    (·.delta)).sum

/-- Art. 15: lawful frontloading: on headings and years of the MFF, every annual total and every
    heading total over the period unchanged, at most EUR 2 543 million frontloaded. -/
def frontloadingValid (fs : List Shift) : Bool :=
  fs.all (fun s => covered s.year && headings.contains s.line) &&
  years.all (fun y => yearNet fs y == 0) &&
  headings.all (fun l => lineNet fs l == 0) &&
  decide (frontloaded fs ≤ (frontloadMax : Int))

/-- Art. 15: non-vacuity: EUR 1 000 million moved forward from 2019 to 2014 for heading 1,
    offset against heading 2 in 2014 and returned to it in 2019. -/
theorem frontloading_witness :
    frontloadingValid
      [⟨.h1, 2014, 1000⟩, ⟨.h2, 2014, -1000⟩, ⟨.h1, 2019, -1000⟩,
        ⟨.h2, 2019, 1000⟩] = true := by
  decide

/-- Art. 15: counterexample: raising heading 1 in 2014 and lowering it in 2019 without an
    offset within 2014 changes the annual totals. -/
theorem frontloading_unbalanced :
    frontloadingValid [⟨.h1, 2014, 1000⟩, ⟨.h1, 2019, -1000⟩] = false := by decide

/-! ## Art. 16: large-scale projects -/

/-- Art. 16: the three large-scale projects. -/
inductive LargeProject where
  /-- Art. 16(1): the European satellite navigation programmes (EGNOS and Galileo). -/
  | galileo
  /-- Art. 16(2): the International Thermonuclear Experimental Reactor (ITER). -/
  | iter
  /-- Art. 16(3): Copernicus. -/
  | copernicus
  deriving DecidableEq, Repr

/-- Art. 16: the maximum amount for 2014-2020, EUR million at 2011 prices. -/
def LargeProject.max : LargeProject → Nat
  | .galileo => 6300
  | .iter => 2707
  | .copernicus => 3786

/-- Art. 16: the three maxima add up to EUR 12 793 million. -/
theorem largeProjects_sum :
    LargeProject.max .galileo + LargeProject.max .iter + LargeProject.max .copernicus = 12793 := by
  decide

/-! ## Arts. 17 to 22: revision -/

/-- Arts. 4(2) and 17 to 22: the grounds for revising the MFF. -/
inductive RevisionGround where
  /-- Art. 4(2): compliance with the own resources ceiling. -/
  | ownResources
  /-- Art. 17: unforeseen circumstances. -/
  | unforeseen
  /-- Art. 18: implementation (payment appropriations). -/
  | implementation
  /-- Art. 19: new rules or programmes for shared-management funds adopted after
      1 January 2014. -/
  | newSharedRules
  /-- Art. 20: revision of the Treaties with budgetary implications. -/
  | treatyRevision
  /-- Art. 21: enlargement. -/
  | enlargement
  /-- Art. 22: reunification of Cyprus. -/
  | cyprusReunification
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 19 to 22: the revision is mandatory ("shall"); under Arts. 17 and 18 it is a
    possibility. -/
def RevisionGround.mandatory : RevisionGround → Bool
  | .unforeseen | .implementation => false
  | _ => true

/-- Art. 17: a proposal for revision for unforeseen circumstances. -/
structure RevisionProposal where
  /-- Art. 17(1): unforeseen circumstances. -/
  unforeseen : Bool
  /-- Art. 17(1): in compliance with the own resources ceiling. -/
  withinOwnResources : Bool
  /-- Art. 17(2): presented and adopted before the budgetary procedure (general rule only). -/
  beforeProcedure : Bool
  /-- Art. 17(3): the scope for reallocation within the heading examined. -/
  reallocationExamined : Bool
  /-- Art. 17(4): the scope for offsetting against another heading taken into account. -/
  offsettingConsidered : Bool
  /-- Art. 17(5): an appropriate relationship between commitments and payments maintained. -/
  commitmentPaymentRelation : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1) and (3) to (5): the conditions of a revision for unforeseen circumstances;
    Art. 17(2) is "a general rule" and is not a condition. -/
def RevisionProposal.lawful (r : RevisionProposal) : Bool :=
  r.unforeseen && r.withinOwnResources && r.reallocationExamined && r.offsettingConsidered &&
  r.commitmentPaymentRelation

/-- Art. 17(2): a late proposal is not unlawful for that reason alone. -/
theorem late_proposal_lawful :
    (⟨true, true, false, true, true, true⟩ : RevisionProposal).lawful = true := by decide

/-- Art. 18: the European Parliament and the Council decide before 1 May of year n. -/
def art18Deadline (n : Nat) : Date := ⟨n, 5, 1⟩

/-- Art. 18: whether a decision taken on `d` for year `n` is in time. -/
def art18InTime (n : Nat) (d : Date) : Bool := decide (d < art18Deadline n)

/-- Art. 19(1): the revision applies to rules or programmes adopted after 1 January 2014. -/
def art19Applies (adopted : Date) : Bool := decide ((⟨2014, 1, 1⟩ : Date) < adopted)

/-- Art. 19(2): the revision transferring the unused 2014 allocations is adopted before
    1 May 2015. -/
def art19Deadline : Date := ⟨2015, 5, 1⟩

/-- Art. 19(2): Regulation 2015/623 of 21 April 2015 (M1, which replaced the Annex) was adopted
    before that deadline. -/
theorem m1_before_art19Deadline : (⟨2015, 4, 21⟩ : Date) < art19Deadline := by decide

/-! ## Art. 24: unity of the budget -/

/-- Art. 24: all expenditure and revenue, including that under Art. 332 TFEU, is in the general
    budget (reuses `EuLaw.Budget.MFF.unityRespected`). -/
def unityRespected (items : List EuLaw.Budget.MFF.BudgetItem) : Bool :=
  EuLaw.Budget.MFF.unityRespected items

/-! ## Arts. 25 and 26: dates, transition and status -/

/-- Art. 25 first paragraph: proposal for a new MFF before 1 January 2018. -/
def proposalDeadline : Date := ⟨2018, 1, 1⟩

/-- Art. 25 first paragraph: whether a proposal presented on `d` is in time. -/
def proposalInTime (d : Date) : Bool := decide (d < proposalDeadline)

/-- Art. 25 second paragraph: the date before which a new MFF Regulation must be adopted to
    avoid the extension. -/
def extensionTrigger : Date := ⟨2020, 12, 31⟩

/-- Art. 25 second paragraph: on `asOf`, the 2020 ceilings and provisions are extended if no new
    MFF Regulation was adopted before 31 December 2020, until one is adopted. -/
def extended (newAdopted : Option Date) (asOf : Date) : Bool :=
  decide ((⟨2021, 1, 1⟩ : Date) ≤ asOf) &&
  match newAdopted with
  | none => true
  | some d => decide (extensionTrigger ≤ d) && decide (asOf < d)

/-- Art. 25 with the Annex: the ceiling applicable in year `y`, the 2020 ceiling being extended
    after 2020 where Art. 25 so provides. -/
def applicableCeiling (l : Line) (y : Nat) (newAdopted : Option Date) : Nat :=
  if covered y then ceiling l y
  else if extended newAdopted ⟨y, 1, 1⟩ then ceiling l 2020 else 0

/-- Art. 25 second paragraph: the new MFF Regulation 2020/2093 (`EuLaw.Budget.MFF`) was
    adopted on 17 December 2020. -/
def mff2021Adopted : Date := ⟨2020, 12, 17⟩

/-- Art. 25: the extension was never triggered, since Regulation 2020/2093 was adopted before
    31 December 2020. -/
theorem never_extended (asOf : Date) : extended (some mff2021Adopted) asOf = false := by
  have h : decide (extensionTrigger ≤ mff2021Adopted) = false := by decide
  simp [extended, h]

/-- Art. 25: counterexample with a hypothetical late adoption: the 2020 ceilings would apply in
    2021. -/
theorem extended_if_late :
    applicableCeiling .totalPayments 2021 (some ⟨2021, 3, 1⟩) = 130781 := by decide

/-- Art. 26: publication in OJ L 347 of 20 December 2013. -/
def published : Date := ⟨2013, 12, 20⟩

/-- Art. 26 first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 26 second paragraph: application from 1 January 2014. -/
def applicationDate : Date := ⟨2014, 1, 1⟩

/-- Art. 26: entry into force on 23 December 2013. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 12, 23⟩ := by decide

/-- Art. 26: in force before it applies. -/
theorem entryIntoForce_before_application : entryIntoForce < applicationDate := by decide

/-- Legal status (Art. 1, Art. 25): the act is treated as spent from 1 January 2021, when the
    2021-2027 MFF applies. -/
def spentFrom : Date := ⟨2021, 1, 1⟩

/-- Arts. 8, 9(2), 10(1) and 11(2): the last year of any run-off of the 2020 amounts (n+3). -/
def lastRunOffYear : Nat := 2020 + max flexibilityWindow 3

/-- Arts. 8, 9(2) and 11(2), legal status: every run-off window ended with 2023. -/
theorem lastRunOffYear_eq : lastRunOffYear = 2023 ∧ 2020 + reserveWindow ≤ lastRunOffYear := by
  decide

end EuLaw.Economy.MFF2014
