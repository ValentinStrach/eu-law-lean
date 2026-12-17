import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EC, Euratom) No 2485/96: remuneration and pensions from 1 July 1996

Source: Council Regulation (ECSC, EC, Euratom) No 2485/96 of 20 December 1996 adjusting, with
effect from 1 July 1996, the remuneration and pensions of officials and other servants of the
European Communities and the weightings applied thereto, OJ L 338, 28.12.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/2485/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31996R2485>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on 29 December 1996, the day after the OJ of 28 December 1996,
  while the adjustments apply from 1 July 1996 (and the tax weighting from 1 July 1995): the
  Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances for grades C4/C5 and C1 to C3, proved ordered.
* Art. 5: the reference date moved to 1 July 1996, proved to be 366 days after 1 July 1995,
  with the leap day of 1996 proved to lie inside.
* Art. 9 against Art. 1: the tax-scale weighting is stated with effect from 1 July 1995, one
  year BEFORE the salary adjustment date of 1 July 1996, an anomaly of the act recorded as a
  theorem.
* Art. 9: the weighting 3.999750, in millionths, proved to be 250 below 4 000 000 and below it.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 10: entry into force one day after publication, proved, with the July date proved
  retroactive.

## Assumptions and readings

* Weightings in millionths (3.999750 is 3999750).
* The salary table and the weightings table of Art. 1 and Art. 6 are graphics in the CELLAR
  text (`>TABLE>`) and are not modelled, nor are pensions.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1996

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3856

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 5912

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 5: the reference date -/

/-- The replaced date, 1 July 1995. -/
def oldReferenceDate : Date := ⟨1995, 7, 1⟩

/-- Its replacement, 1 July 1996. -/
def newReferenceDate : Date := ⟨1996, 7, 1⟩

/-- 366 days apart: 1996 is a leap year. -/
theorem reference_span : newReferenceDate.toDays = oldReferenceDate.toDays + 366 := by decide

/-- The leap day of 1996 lies between them. -/
theorem leap_day_inside :
    oldReferenceDate < (⟨1996, 2, 29⟩ : Date) ∧ (⟨1996, 2, 29⟩ : Date) < newReferenceDate :=
  ⟨by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.999750, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3999750

/-- It is just below 4. -/
theorem below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-- Exactly 250 millionths below it. -/
theorem distance_to_four : 4000000 - taxScaleWeightingMillionths = 250 := by decide

/-- It is above 3.99. -/
theorem above_399 : 3990000 < taxScaleWeightingMillionths := by decide

/-- Art. 9 applies from 1 July 1995, one year before the salary adjustment. -/
def taxWeightingDate : Date := ⟨1995, 7, 1⟩

/-- The tax weighting's date is EARLIER than the salary adjustment date of 1 July 1996: an
    anomaly of the act, the two dates being in the reverse order of the usual one. -/
theorem tax_before_salary_date : taxWeightingDate < newReferenceDate := by decide

/-- And the tax weighting date equals the date replaced in Art. 5. -/
theorem tax_date_is_old_reference : taxWeightingDate = oldReferenceDate := rfl

/-! ## Art. 8: shiftwork allowances -/

/-- The four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [11177, 16870, 18446, 25148]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    11177 < 16870 ∧ 16870 < 18446 ∧ 18446 < 25148 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 10: entry into force -/

/-- OJ L 338 of 28 December 1996. -/
def publication : Date := ⟨1996, 12, 28⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The offset lemma. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 29 December 1996. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1996, 12, 29⟩ := by decide

/-- The July adjustment date is retroactive. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

/-- The tax weighting date is retroactive by a further year. -/
theorem tax_retroactive : taxWeightingDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment1996
