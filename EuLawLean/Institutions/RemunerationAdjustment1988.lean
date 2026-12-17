import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EEC, Euratom) No 3982/88: adjustment of remuneration and pensions

Source: Council Regulation (ECSC, EEC, Euratom) No 3982/88 of 19 December 1988 adjusting the
remuneration and pensions of officials and other servants of the European Communities, OJ
L 354, 22.12.1988, p. 1, ELI <http://data.europa.eu/eli/reg/1988/3982/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/31988R3982>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on the day following publication, 23 December 1988, while the
  adjustments apply from 1 July 1988: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances, Bfrs 3 075 for grades C4 and C5 and Bfrs 4 713 for C1 to C3,
  proved ordered.
* Art. 4 and Art. 10: the 1 July 1988 date of pension recalculation proved before the entry
  into force (retroactivity).
* Art. 5: the reference date moved from 1 July 1987 to 1 July 1988, proved to be 366 days
  apart, the leap day of 1988 included.
* Art. 6: the fifteen country weightings as data in basis points, with the maximum (Denmark,
  131.7 %) and the minimum (Greece, 70.5 %) computed by a fold and proved, and Belgium at
  100 %.
* Art. 8: the three shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.188816 kept in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved.

## Assumptions and readings

* Percentages are kept in basis points (131.7 % is 13170) and the exact decimal of Art. 9 in
  millionths (3.188816 is 3188816). The salary tables give amounts in Belgian francs.
* The country names of the table are not modelled as a State enumeration: the table is a list
  of pairs and its extreme values are computed from the values alone.
* Not modelled: the salary tables of Arts. 1(a) and 2 (thousands of rows), the Bfrs amounts of
  Art. 1(b), the daily allowances of Art. 7.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1988

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for officials in grade C4 or C5. -/
def allowanceC4C5 : Nat := 3075

/-- Art. 3: Bfrs per month for officials in grade C1, C2 or C3. -/
def allowanceC1C3 : Nat := 4713

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 4: pension recalculation -/

/-- Art. 4: pensions accrued by 1 July 1988 are recalculated from that date. -/
def pensionRecalculationFrom : Date := ⟨1988, 7, 1⟩

/-! ## Art. 5: the replaced date -/

/-- The date replaced in the Staff Regulations, 1 July 1987. -/
def oldReferenceDate : Date := ⟨1987, 7, 1⟩

/-- Its replacement, 1 July 1988. -/
def newReferenceDate : Date := ⟨1988, 7, 1⟩

/-- One year later, and 1988 being a leap year, 366 days apart. -/
theorem reference_date_span : newReferenceDate.toDays = oldReferenceDate.toDays + 366 := by
  decide

/-- The reference date moved forward. -/
theorem reference_date_moved : oldReferenceDate < newReferenceDate := by decide

/-! ## Art. 6: country weightings -/

/-- Art. 6(1): the weightings of 1 July 1988, in basis points, as (country, weighting) pairs. -/
def weightings : List (String × Nat) :=
  [("Belgium", 10000), ("Denmark", 13170), ("Germany except Berlin", 10020),
   ("Germany Berlin", 10990), ("France", 11000), ("Greece", 7050), ("Ireland", 9660),
   ("Italy except Varese", 9990), ("Italy Varese", 10180), ("Luxembourg", 10000),
   ("Netherlands", 9100), ("United Kingdom except Culham", 10240),
   ("United Kingdom Culham", 9800), ("Spain", 8610), ("Portugal", 7260)]

theorem weightings_length : weightings.length = 15 := rfl

/-- The highest weighting is Denmark's, 131.7 %. -/
theorem highest_weighting : (weightings.map (·.2)).foldl max 0 = 13170 := by decide

/-- The lowest is Greece's, 70.5 %. -/
theorem lowest_weighting : (weightings.map (·.2)).foldl min 100000 = 7050 := by decide

/-- Every weighting is positive. -/
theorem weightings_positive : (weightings.map (·.2)).all (fun w => 0 < w) = true := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- Art. 8: the three shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [8911, 14705, 20049]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 3 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered : 8911 < 14705 ∧ 14705 < 20049 := ⟨by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.188816, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3188816

/-- Above 3. -/
theorem weighting_above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem weighting_below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 354 of 22 December 1988. -/
def publication : Date := ⟨1988, 12, 22⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 10 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 23 December 1988. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1988, 12, 23⟩ := by decide

/-- The 1 July 1988 effects precede the entry into force. -/
theorem retroactive : pensionRecalculationFrom < entryOn publication := by decide

/-! ## Art. 7: daily subsistence allowances (Annex VII, Art. 10(1)) -/

/-- Art. 7: the four daily rates in Bfrs per grade group, from 1 July 1988: entitled to the
    household allowance (1st to 15th day, from 16th day), then not entitled (same split). -/
def subsistenceRates : List (String × List Nat) :=
  [("A 1 to A 3 and LA 3", [1998, 941, 1373, 788]),
   ("A 4 to A 8, LA 4 to LA 8 and category B", [1939, 879, 1315, 687]),
   ("Other grades", [1759, 819, 1132, 566])]

/-- Art. 7: three grade groups. -/
theorem subsistence_groups : subsistenceRates.length = 3 := rfl

/-- Art. 7: in every group the rate drops from the 16th day, with or without the household
    allowance. -/
theorem drops_from_day_16 :
    subsistenceRates.all (fun r => match r.2 with
      | [a, b, c, d] => decide (b < a) && decide (d < c)
      | _ => false) = true := by decide

/-- Art. 7: holders of the household allowance always get more. -/
theorem household_higher :
    subsistenceRates.all (fun r => match r.2 with
      | [a, b, c, d] => decide (c < a) && decide (d < b)
      | _ => false) = true := by decide

/-- Art. 7: with effect from 1 July 1988, the same date as the pension recalculation. -/
def subsistenceFrom : Date := ⟨1988, 7, 1⟩

theorem subsistence_same_date : subsistenceFrom = pensionRecalculationFrom := rfl

end EuLaw.Institutions.RemunerationAdjustment1988
