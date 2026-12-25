import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.SugarLevies2013

/-!
# Council Regulation (EU) 2018/264: sugar production levies 1999/2000 and 2000/2001

Source: Council Regulation (EU) 2018/264 of 19 February 2018 fixing the production levies and
the coefficient for calculating the additional levy in the sugar sector for the 1999/2000
marketing year and fixing the production levies in the sugar sector for the 2000/2001 marketing
year, OJ L 51, 23.2.2018, p. 1, ELI <http://data.europa.eu/eli/reg/2018/264/oj>,
CELEX 32018R0264.

The Regulation re-fixes, after the judgment of the Court of Justice of 9 February 2017 in Case
C-585/15, Raffinerie Tirlemontoise (ECLI:EU:C:2017:105), the levies that Commission Regulations
(EC) No 2267/2000 and (EC) No 1993/2001 had fixed under Council Regulation (EC) No 2038/1999
and that the Court declared invalid. The companion act for the later marketing years
2001/2002 to 2005/2006 is Regulation (EU) No 1360/2013, modelled in
`EuLaw.Agriculture.SugarLevies2013`, which this module reuses for a cross-check.

## Version used

The original text, CELEX 32018R0264, read on EUR-Lex on 24 December 2026. EUR-Lex lists the
act as in force and shows no consolidated version. The act is spent in substance: it fixes
levies for two marketing years that ended in 2001, its establishment deadline was
30 September 2018, and the levy system it applies ended with the 2006 reform. It is modelled as
written.

## Checked figures and rules

* Art. 1(1) and Annex point (1), in EUR per tonne: basic levy on A and B sugar 12,638 for both
  years; B levy on B sugar 236,963 (1999/2000) and 111,114 (2000/2001); basic levy on A and B
  isoglucose 5,330 for both years; B levy on B isoglucose 99,425 and 46,636; inulin syrup rows
  (e) and (f) equal to rows (a) and (b).
* Art. 1(2) and Annex point (2): additional levy coefficient 0,10034 for 1999/2000 only.
* Art. 1(3) and Annex point (3): 9,816 EUR per tonne of B beet of the standard quality for
  2000/2001 only.
* Recital (9): maximum A levy 2 % and maximum B levy 37,5 % of the intervention price for
  white sugar; manufacturers pass 60 % of the difference to beet sellers.
* Art. 2(1): date of establishment no later than 30 September 2018, unless national law on
  the recovery of sums paid but not due prevents it.
* Art. 2(2): the difference between the old and the new levies is reimbursed to the operators
  that paid, on duly justified application.
* Art. 3: entry into force on the day after publication (23 February 2018), so 24 February
  2018; Art. 1 applies from 13 October 2000 (1999/2000) and 12 October 2001 (2000/2001), the
  publication dates of Regulations 2267/2000 (OJ L 259, 13.10.2000) and 1993/2001
  (OJ L 271, 12.10.2001), as recital (15) requires.

## Assumptions

* Amounts are kept in thousandths of a euro per tonne (the Annex uses three decimals with a
  decimal comma), so 12,638 EUR per tonne is 12638. The coefficient 0,10034 is kept in
  hundred-thousandths, 10034.
* The intervention price for white sugar, EUR 63,19 per 100 kg (Regulation 2038/1999,
  Art. 2(1)(a)), is not in this act; it is used only to check the maximum levies of recital (9).
  37,5 % of it is 236,9625 EUR, which the Annex rounds to 236,963; the rounding is half up.
* The levy due by an undertaking is the basic levy times its A and B production plus the B levy
  times its B production, read from the row labels of Annex point (1).
* The additional levy is the coefficient applied to the basic and B levies due by the
  undertaking (Regulation 2038/1999, Art. 34(2), not reproduced here). Integer division
  truncates.
* The Annex point (3) amount is recorded as data. Its link to the 60 % rule (conversion from a
  tonne of sugar to a tonne of beet, and offsetting of amounts already paid under recital (10))
  is not modelled.
* The levies fixed by Regulations 2267/2000 and 1993/2001 are not in this act; Art. 2(2) is
  modelled with the old amount as a parameter.

Not modelled: the recitals on the average loss and overall loss (EUR 66 941 664 and
EUR 49 376 802), the procedure for establishment under Regulation 609/2014, the national law
exception beyond a flag, and the beet price conversion.
-/

namespace EuLaw.Agriculture.SugarLevies2018

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The marketing years -/

/-- The two marketing years covered by the Regulation (Art. 1). -/
inductive MarketingYear where
  /-- The 1999/2000 marketing year (Art. 1(1), (2)). -/
  | y1999_2000
  /-- The 2000/2001 marketing year (Art. 1(1), (3)). -/
  | y2000_2001
  deriving DecidableEq, Repr

/-- The two years in order (Art. 1(1)). -/
def marketingYears : List MarketingYear := [.y1999_2000, .y2000_2001]

/-! ## Art. 1(1): the production levies of Annex point (1) -/

/-- One column of Annex point (1), in thousandths of a euro per tonne (white sugar, dry matter
for isoglucose, dry matter sugar/isoglucose equivalent for inulin syrup). -/
structure LevyRow where
  /-- Row (a): basic production levy on A sugar and B sugar. -/
  aSugar : Nat
  /-- Row (b): B levy on B sugar. -/
  bSugarB : Nat
  /-- Row (c): basic production levy on A isoglucose and B isoglucose. -/
  cIsoglucose : Nat
  /-- Row (d): B levy on B isoglucose. -/
  dIsoglucoseB : Nat
  /-- Row (e): basic production levy on A inulin syrup and B inulin syrup. -/
  eInulin : Nat
  /-- Row (f): B levy on B inulin syrup. -/
  fInulinB : Nat
  deriving DecidableEq, Repr

/-- Art. 1(1) and Annex point (1): the levies for each marketing year. -/
def levies : MarketingYear → LevyRow
  | .y1999_2000 => ⟨12638, 236963, 5330, 99425, 12638, 236963⟩
  | .y2000_2001 => ⟨12638, 111114, 5330, 46636, 12638, 111114⟩

/-- Annex point (1), row (a): the basic sugar levy is the same in both years. -/
theorem basic_levy_constant :
    (levies .y1999_2000).aSugar = (levies .y2000_2001).aSugar := rfl

/-- Annex point (1), rows (b) and (d): the B levies fell in 2000/2001, for sugar and for
isoglucose. -/
theorem b_levies_fell :
    (levies .y2000_2001).bSugarB < (levies .y1999_2000).bSugarB ∧
      (levies .y2000_2001).dIsoglucoseB < (levies .y1999_2000).dIsoglucoseB := by
  decide

/-- Annex point (1), rows (e) and (f): the inulin syrup levies equal the sugar levies in both
years. -/
theorem inulin_equals_sugar :
    marketingYears.all (fun y =>
      (levies y).eInulin == (levies y).aSugar && (levies y).fInulinB == (levies y).bSugarB)
      = true := by
  decide

/-- Annex point (1): the isoglucose levies are below the sugar levies in both years. -/
theorem isoglucose_below_sugar :
    marketingYears.all (fun y =>
      decide ((levies y).cIsoglucose < (levies y).aSugar) &&
        decide ((levies y).dIsoglucoseB < (levies y).bSugarB)) = true := by
  decide

/-! ## Recital (9): the maximum levies -/

/-- Intervention price for white sugar, EUR 63,19 per 100 kg, in thousandths of a euro per
tonne (Regulation 2038/1999, Art. 2(1)(a), assumed; recital (9) refers to it). -/
def interventionPrice : Nat := 631900

/-- Recital (9): the maximum basic (A) levy, 2 % of the intervention price. -/
def maxBasicLevy : Nat := interventionPrice * 2 / 100

/-- Recital (9): the maximum B levy, 37,5 % of the intervention price, rounded half up to the
thousandth of a euro as in the Annex. -/
def maxBLevy : Nat := (interventionPrice * 375 + 500) / 1000

/-- Recital (9): the maximum levies are 12,638 and 236,963 EUR per tonne. -/
theorem max_levies : maxBasicLevy = 12638 ∧ maxBLevy = 236963 := by decide

/-- Recital (9) and Annex point (1), row (a): the basic sugar levy is at the maximum in both
years. -/
theorem basic_levy_at_maximum :
    marketingYears.all (fun y => (levies y).aSugar == maxBasicLevy) = true := by
  decide

/-- Recital (9) and Annex point (1), row (b): the 1999/2000 B levy is at the maximum. -/
theorem b_levy_1999_at_maximum : (levies .y1999_2000).bSugarB = maxBLevy := by decide

/-- Recital (9) and Annex point (1), row (b): the 2000/2001 B levy is below the maximum. -/
theorem b_levy_2000_below_maximum : (levies .y2000_2001).bSugarB < maxBLevy := by decide

/-- Recital (9): whether a levy below the maximum is passed on to beet sellers for a year, that
is whether the basic or the B sugar levy is below its maximum. -/
def belowMaximum (y : MarketingYear) : Bool :=
  decide ((levies y).aSugar < maxBasicLevy) || decide ((levies y).bSugarB < maxBLevy)

/-- Recital (9): 60 % of the gap between the maximum B levy and the B levy charged, per tonne of
sugar, in thousandths of a euro (truncated). -/
def beetSellerShareOfBGap (y : MarketingYear) : Nat := (maxBLevy - (levies y).bSugarB) * 60 / 100

/-- Recital (9) and Art. 1(3): only 2000/2001 has a levy below the maximum, which is why
Art. 1(3) fixes a beet seller amount for that year alone. -/
theorem only_2000_below_maximum :
    marketingYears.map belowMaximum = [false, true] := by decide

/-- Recital (9): for 2000/2001, 60 % of the B levy gap is 75,509 EUR per tonne of sugar; for
1999/2000 it is nil. -/
theorem beet_share_of_gap :
    beetSellerShareOfBGap .y1999_2000 = 0 ∧ beetSellerShareOfBGap .y2000_2001 = 75509 := by
  decide

/-! ## Levy due by an undertaking -/

/-- Production of an undertaking for a marketing year, in tonnes of white sugar. -/
structure Production where
  /-- A sugar produced, in tonnes. -/
  aTonnes : Nat
  /-- B sugar produced, in tonnes. -/
  bTonnes : Nat
  deriving DecidableEq, Repr

/-- Art. 1(1) and Annex point (1), rows (a) and (b): the sugar levies due, in thousandths of a
euro: the basic levy on A and B sugar and the B levy on B sugar. -/
def sugarLevyDue (y : MarketingYear) (p : Production) : Nat :=
  (levies y).aSugar * (p.aTonnes + p.bTonnes) + (levies y).bSugarB * p.bTonnes

/-- Annex point (1): with no B sugar, only the basic levy is due. -/
theorem no_b_sugar_only_basic (y : MarketingYear) (a : Nat) :
    sugarLevyDue y ⟨a, 0⟩ = (levies y).aSugar * a := by
  simp [sugarLevyDue]

/-- Annex point (1): for the same production, the 2000/2001 levy never exceeds the 1999/2000
levy. -/
theorem levy_2000_le_1999 (p : Production) :
    sugarLevyDue .y2000_2001 p ≤ sugarLevyDue .y1999_2000 p := by
  simp only [sugarLevyDue, levies]
  omega

/-! ## Art. 1(2): the additional levy coefficient of Annex point (2) -/

/-- Art. 1(2) and Annex point (2): the coefficient in hundred-thousandths (0,10034), fixed for
1999/2000 only. -/
def additionalLevyCoefficient : MarketingYear → Option Nat
  | .y1999_2000 => some 10034
  | .y2000_2001 => none

/-- Art. 1(2): the additional levy of an undertaking, in thousandths of a euro, applying the
coefficient to the basic and B levies due (assumption on Regulation 2038/1999, Art. 34(2));
nil where no coefficient is fixed. -/
def additionalLevy (y : MarketingYear) (p : Production) : Nat :=
  match additionalLevyCoefficient y with
  | some c => sugarLevyDue y p * c / 100000
  | none => 0

/-- Art. 1(2): no additional levy is fixed for 2000/2001. -/
theorem no_additional_levy_2000 (p : Production) : additionalLevy .y2000_2001 p = 0 := rfl

/-- Art. 1(2): the additional levy is below the levies it is computed from (the coefficient is
about 10 %). -/
theorem additional_levy_le (p : Production) :
    additionalLevy .y1999_2000 p ≤ sugarLevyDue .y1999_2000 p := by
  simp only [additionalLevy, additionalLevyCoefficient]
  exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide : 10034 ≤ 100000)))
    (by rw [Nat.mul_div_cancel _ (by decide)]; exact Nat.le_refl _)

/-! ## Art. 1(3): the amount payable to beet sellers, Annex point (3) -/

/-- Art. 1(3) and Annex point (3): the amount per tonne of B beet of the standard quality, in
thousandths of a euro, fixed for 2000/2001 only. -/
def bBeetAmount : MarketingYear → Option Nat
  | .y1999_2000 => none
  | .y2000_2001 => some 9816

/-- Art. 1(3) and recital (9): an amount for beet sellers is fixed exactly for the years where
the levy is below the maximum. -/
theorem beet_amount_iff_below_maximum :
    marketingYears.all (fun y => (bBeetAmount y).isSome == belowMaximum y) = true := by
  decide

/-- Art. 1(3): the amount owed for a delivery of B beet, in thousandths of a euro. -/
def beetPayment (y : MarketingYear) (bBeetTonnes : Nat) : Nat :=
  (bBeetAmount y).getD 0 * bBeetTonnes

/-! ## Art. 2: establishment and reimbursement -/

/-- Art. 2(1): the latest date of establishment of the levies. -/
def establishmentDeadline : Date := ⟨2018, 9, 30⟩

/-- Art. 2(1): an establishment is in time if made by 30 September 2018, or if national law on
the recovery of sums paid but not due prevented the Member State from respecting the deadline.
-/
def establishmentInTime (established : Date) (nationalLawPrevents : Bool) : Bool :=
  nationalLawPrevents || decide (established ≤ establishmentDeadline)

/-- Art. 2(1): without the national law exception, a late establishment is out of time. -/
theorem late_establishment (d : Date) (h : establishmentDeadline < d) :
    establishmentInTime d false = false := by
  simp only [establishmentInTime, Bool.false_or, decide_eq_false_iff_not]
  intro hle
  exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hle)

/-- Art. 2(2): the reimbursement due to an operator, in thousandths of a euro: the difference
between the levy paid under Regulation 2267/2000 or 1993/2001 and the levy due under Art. 1,
on duly justified application. -/
def reimbursement (oldLevyPaid newLevyDue : Nat) (dulyJustified : Bool) : Nat :=
  if dulyJustified then oldLevyPaid - newLevyDue else 0

/-- Art. 2(2): the reimbursement never exceeds what was paid. -/
theorem reimbursement_le_paid (old new : Nat) (j : Bool) : reimbursement old new j ≤ old := by
  cases j <;> simp [reimbursement]

/-- Art. 2(2): without a duly justified application nothing is reimbursed. -/
theorem no_application_no_reimbursement (old new : Nat) : reimbursement old new false = 0 := rfl

/-- Art. 2(2): the new levy plus the reimbursement give back the old levy, where the new levy is
lower. -/
theorem reimbursement_restores (old new : Nat) (h : new ≤ old) :
    new + reimbursement old new true = old := by
  simp only [reimbursement, ite_true]
  omega

/-! ## Art. 3: entry into force and retroactive application -/

/-- Publication date, from the OJ reference (OJ L 51, 23.2.2018). -/
def publicationDate : Date := ⟨2018, 2, 23⟩

/-- Art. 3, first paragraph: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

/-- Art. 3, first paragraph: entry into force is exactly one day after publication. -/
theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 3, second paragraph: the date from which Art. 1 applies for each marketing year. -/
def article1Applies : MarketingYear → Date
  | .y1999_2000 => ⟨2000, 10, 13⟩
  | .y2000_2001 => ⟨2001, 10, 12⟩

/-- Art. 3 and recital (15): the publication dates of the invalidated Regulations 2267/2000
(OJ L 259, 13.10.2000) and 1993/2001 (OJ L 271, 12.10.2001). -/
def invalidatedRegulationPublished : MarketingYear → Date
  | .y1999_2000 => ⟨2000, 10, 13⟩
  | .y2000_2001 => ⟨2001, 10, 12⟩

/-- Art. 3 and recital (15): the corrected levies apply from the same dates as the invalidated
ones. -/
theorem same_dates_as_invalidated :
    marketingYears.all (fun y => article1Applies y == invalidatedRegulationPublished y)
      = true := by
  decide

/-- Art. 3: Art. 1 applies retroactively, well before entry into force, for both years. -/
theorem article1_retroactive :
    marketingYears.all (fun y => decide (article1Applies y < entryDate)) = true := by
  decide

/-- Art. 2(1) and Art. 3: the establishment deadline falls after entry into force. -/
theorem deadline_after_entry : entryDate < establishmentDeadline := by decide

/-- Art. 2(1): the act is spent in substance; on 24 December 2026 the establishment deadline
has long passed. -/
theorem deadline_passed_today : establishmentDeadline < (⟨2026, 12, 24⟩ : Date) := by decide

/-! ## Cross-check with Regulation 1360/2013 -/

/-- Annex point (1), rows (a) and (b), compared with Regulation 1360/2013, Annex point 1: the
1999/2000 sugar levies are the same maximum levies as those re-fixed for 2001/2002. -/
theorem same_sugar_levies_as_2001 :
    (SugarLevies2013.levyRows.head?.map (fun r => (r.aSugar, r.bSugarB)))
      = some ((levies .y1999_2000).aSugar, some (levies .y1999_2000).bSugarB) := rfl

end EuLaw.Agriculture.SugarLevies2018
