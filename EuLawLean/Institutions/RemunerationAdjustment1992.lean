import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC, Euratom, ECSC) No 3761/92: remuneration and pensions from 1 July 1992

Source: Council Regulation (EEC, Euratom, ECSC) No 3761/92 of 21 December 1992 adjusting, with
effect from 1 July 1992, the remuneration and pensions of officials and other servants of the
European Communities and the weightings applied thereto, OJ L 383, 29.12.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/3761/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R3761>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on 30 December 1992, the day after the OJ of 29 December 1992,
  while the adjustments apply from 16 May and 1 July 1992: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances for grades C4/C5 and C1 to C3, proved ordered.
* Art. 5: the reference date moved from 1 July 1991 to 1 July 1992, proved to be 366 days,
  the leap day of 1992 falling between them (the next move, 1992 to 1993, is 365).
* Art. 6(1): the three weightings of 16 May 1992 as data in basis points, the maximum (Italy
  except Varese, 120.1 %) and minimum (Greece, 93.7 %) computed by a fold and proved.
* Art. 6(1) against Art. 1: the 16 May 1992 weighting date proved earlier than the 1 July
  1992 date of the main adjustment.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.847570, in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved, with both dates proved
  retroactive.

## Assumptions and readings

* Weightings in basis points (120.1 % is 12010), the tax weighting in millionths.
* The salary table of Art. 1(a), the table of Art. 2 and the further weightings of Art. 6(2)
  are data, not modelled.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1992

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3710

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 5687

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 5: the reference date -/

/-- The replaced date, 1 July 1991. -/
def oldReferenceDate : Date := ⟨1991, 7, 1⟩

/-- Its replacement, 1 July 1992. -/
def newReferenceDate : Date := ⟨1992, 7, 1⟩

/-- 366 days apart: 1992 is a leap year and 29 February falls between them. -/
theorem reference_span : newReferenceDate.toDays = oldReferenceDate.toDays + 366 := by decide

/-- The leap day itself lies in the interval. -/
theorem leap_day_inside :
    oldReferenceDate < (⟨1992, 2, 29⟩ : Date) ∧ (⟨1992, 2, 29⟩ : Date) < newReferenceDate :=
  ⟨by decide, by decide⟩

/-! ## Art. 6(1): the weightings of 16 May 1992 -/

/-- The three weightings of Art. 6(1), in basis points. -/
def weightings16May : List (String × Nat) :=
  [("Greece", 9370), ("Italy except Varese", 12010), ("Varese", 11200)]

theorem weightings16May_length : weightings16May.length = 3 := rfl

/-- The highest is Italy's, 120.1 %. -/
theorem highest : (weightings16May.map (·.2)).foldl max 0 = 12010 := by decide

/-- The lowest is Greece's, 93.7 %. -/
theorem lowest : (weightings16May.map (·.2)).foldl min 100000 = 9370 := by decide

/-- The weighting date of 16 May 1992. -/
def weightingDate : Date := ⟨1992, 5, 16⟩

/-- It precedes the 1 July 1992 adjustment date. -/
theorem weighting_before_adjustment : weightingDate < newReferenceDate := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- The four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [10752, 16228, 17743, 24191]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    10752 < 16228 ∧ 16228 < 17743 ∧ 17743 < 24191 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.847570, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3847570

/-- Above 3. -/
theorem above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 383 of 29 December 1992. -/
def publication : Date := ⟨1992, 12, 29⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The offset lemma. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 30 December 1992. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 12, 30⟩ := by decide

/-- The May weighting date is retroactive. -/
theorem retroactive_may : weightingDate < entryOn publication := by decide

/-- The July adjustment date is retroactive too. -/
theorem retroactive_july : newReferenceDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment1992
