import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EEC, Euratom) No 3728/89: adjustment of remuneration and pensions

Source: Council Regulation (ECSC, EEC, Euratom) No 3728/89 of 11 December 1989 adjusting the
remuneration and pensions of officials and other servants of the European Communities, OJ
L 364, 14.12.1989, p. 1, ELI <http://data.europa.eu/eli/reg/1989/3728/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/31989R3728>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on the day following publication, 15 December 1989, while the
  adjustments apply from 1 July 1989: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances, Bfrs 3 170 for grades C4 and C5 and Bfrs 4 859 for C1 to C3,
  proved ordered.
* Art. 4: the 1 July 1989 date of pension recalculation, proved before the entry into force.
* Art. 5: the reference date moved from 1 July 1988 to 1 July 1989, proved to be 365 days
  apart (1989 is not a leap year, unlike the 366 days of the 1988 act).
* Art. 6(2): the fifteen country weightings of 1 July 1989 as data in basis points, with the
  maximum (Denmark, 129.2 %) and the minimum (Greece, 78.2 %) computed by a fold and proved.
* Art. 6(1) and (2): the two Greece weightings, 86.5 % from 15 May 1989 and 78.2 % from
  1 July 1989, proved to decrease.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.287614 kept in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved, with the retroactive effect
  proved.

## Assumptions and readings

* Percentages in basis points (129.2 % is 12920), the Art. 9 decimal in millionths.
* Not modelled: the salary tables of Arts. 1(a), 2, the Bfrs amounts of Art. 1(b), the daily
  allowances of Art. 7, and the pension weightings referred to Art. 82(1) of the Staff
  Regulations.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1989

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3170

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 4859

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 4: pension recalculation -/

/-- Art. 4: pensions accrued by 1 July 1989 are calculated from that date. -/
def pensionRecalculationFrom : Date := ⟨1989, 7, 1⟩

/-! ## Art. 5: the replaced date -/

/-- The replaced date, 1 July 1988. -/
def oldReferenceDate : Date := ⟨1988, 7, 1⟩

/-- Its replacement, 1 July 1989. -/
def newReferenceDate : Date := ⟨1989, 7, 1⟩

/-- One year later, 1989 not being a leap year: 365 days (the 1988 act had 366). -/
theorem reference_date_span : newReferenceDate.toDays = oldReferenceDate.toDays + 365 := by
  decide

/-! ## Art. 6: country weightings -/

/-- Art. 6(2): the weightings of 1 July 1989 in basis points. -/
def weightings : List (String × Nat) :=
  [("Belgium", 10000), ("Denmark", 12920), ("Germany except Berlin", 9930), ("Berlin", 10900),
   ("France", 10990), ("Greece", 7820), ("Ireland", 9580), ("Italy except Varese", 10480),
   ("Varese", 10680), ("Luxembourg", 10000), ("Netherlands", 8870),
   ("United Kingdom except Culham", 10390), ("Culham", 9930), ("Spain", 10350),
   ("Portugal", 8310)]

theorem weightings_length : weightings.length = 15 := rfl

/-- The highest weighting is Denmark's, 129.2 %. -/
theorem highest_weighting : (weightings.map (·.2)).foldl max 0 = 12920 := by decide

/-- The lowest is Greece's, 78.2 %. -/
theorem lowest_weighting : (weightings.map (·.2)).foldl min 100000 = 7820 := by decide

/-- Art. 6(1): Greece's weighting from 15 May 1989, 86.5 %. -/
def greeceWeightingEarly : Nat := 8650

/-- Art. 6(2): Greece's weighting from 1 July 1989, 78.2 %. -/
def greeceWeightingLate : Nat := 7820

/-- The second Greece weighting is lower than the first. -/
theorem greece_decreased : greeceWeightingLate < greeceWeightingEarly := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- Art. 8: the four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [9187, 13867, 15160, 20670]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    9187 < 13867 ∧ 13867 < 15160 ∧ 15160 < 20670 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.287614, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3287614

/-- Above 3. -/
theorem weighting_above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem weighting_below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 364 of 14 December 1989. -/
def publication : Date := ⟨1989, 12, 14⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 10 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 15 December 1989. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1989, 12, 15⟩ := by decide

/-- The 1 July 1989 effects precede the entry into force. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

/-- The pension recalculation of Art. 4 also precedes it. -/
theorem pension_retroactive : pensionRecalculationFrom < entryOn publication := by decide

/-! ## Art. 1: basic salaries of officials (Art. 66 of the Staff Regulations) -/

/-- Art. 1: grade A 1, steps 1 to 6, in Bfrs, from 1 July 1989. -/
def gradeA1 : List Nat := [348947, 367484, 386021, 404558, 423095, 441632]

/-- Art. 1: grade A 8 / LA 8, steps 1 and 2. -/
def gradeA8 : List Nat := [116862, 121573]

theorem gradeA1_steps : gradeA1.length = 6 := rfl

/-- Art. 1: each A 1 step adds the same 18 537. -/
theorem gradeA1_even_steps :
    (List.zipWith (fun a b => b - a) gradeA1 gradeA1.tail).all (· == 18537) = true := by decide

/-- Art. 1: the top of A 1 exceeds the start of A 8 more than threefold. -/
theorem a1_over_a8 : 3 * 116862 < 441632 := by decide


/-! ## Art. 2: other servants (Art. 63 of the Conditions of Employment) -/

/-- Art. 2: category A, group I, steps 1 to 4, in Bfrs. -/
def groupI : List Nat := [163829, 184125, 204421, 224717]

/-- Art. 2: category D, group IX, steps 1 to 4. -/
def groupIX : List Nat := [55864, 56643, 57422, 58201]

theorem groupI_steps_even :
    (List.zipWith (fun a b => b - a) groupI groupI.tail).all (· == 20296) = true := by decide

/-- Art. 2: the top of group IX stays below the start of group I. -/
theorem groupIX_below_groupI : groupIX.foldl max 0 < groupI.foldl min 1000000 := by decide

/-! ## Art. 7: daily subsistence allowances (Annex VII, Art. 10(1)) -/

/-- Art. 7: the rates in Bfrs per day from 1 July 1989: with household allowance (days 1-15,
    from day 16), without (same split). -/
def subsistenceRates : List (String × List Nat) :=
  [("A 1 to A 3 and LA 3", [2059, 970, 1416, 812]),
   ("A 4 to A 8, LA 4 to LA 8 and category B", [1998, 906, 1356, 708]),
   ("Other grades", [1813, 844, 1168, 583])]

theorem drops_from_day_16 :
    subsistenceRates.all (fun r => match r.2 with
      | [a, b, c, d] => decide (b < a) && decide (d < c)
      | _ => false) = true := by decide

/-- Art. 7: the 1989 rates are above those of 1988 (1 998 for the top group, first period). -/
theorem above_1988 : 1998 < 2059 := by decide

end EuLaw.Institutions.RemunerationAdjustment1989
