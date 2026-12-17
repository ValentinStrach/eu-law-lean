import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EC, Euratom) No 2963/95: remuneration and pensions from 1 July 1995

Source: Council Regulation (ECSC, EC, Euratom) No 2963/95 of 18 December 1995 adjusting, with
effect from 1 July 1995, the remuneration and pensions of officials and other servants of the
European Communities and the weightings applied thereto, OJ L 310, 22.12.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/2963/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31995R2963>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on 23 December 1995, the day after the OJ of 22 December 1995,
  while the adjustments apply from 1 July 1995: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances for grades C4/C5 and C1 to C3, proved ordered.
* Art. 5: the reference date moved from 1 July 1994 to 1 July 1995, proved to be 365 days.
* Art. 6(2): the recovery of sums overpaid after the 1996 adjustment spread over not more
  than twelve months, the boundary proved, and the 31 December 1996 date of the next
  adjustment proved after the entry into force.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.944527, in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved, with the July date proved
  retroactive.

## Assumptions and readings

* The weightings table of Art. 6(1) is a graphic in the CELLAR text (`>TABLE>`) and is not
  modelled; the recovery rule of Art. 6(2) is.
* The tax weighting is kept in millionths (3.944527 is 3944527).
* The salary table, pensions and the remaining allowances are data, not modelled.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1995

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3803

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 5830

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 5: the reference date -/

/-- The replaced date, 1 July 1994. -/
def oldReferenceDate : Date := ⟨1994, 7, 1⟩

/-- Its replacement, 1 July 1995. -/
def newReferenceDate : Date := ⟨1995, 7, 1⟩

/-- 365 days apart. -/
theorem reference_span : newReferenceDate.toDays = oldReferenceDate.toDays + 365 := by decide

/-! ## Art. 6(2): recovery and the 1996 adjustment -/

/-- The maximum spread of the recovery of overpaid sums, twelve months. -/
def maxRecoveryMonths : Nat := 12

/-- A recovery spread is lawful up to twelve months. -/
def recoverySpreadOk (months : Nat) : Bool :=
  decide (months ≤ maxRecoveryMonths)

/-- Twelve months are allowed. -/
theorem twelve_ok : recoverySpreadOk 12 = true := by decide

/-- Thirteen are not. -/
theorem thirteen_not_ok : recoverySpreadOk 13 = false := by decide

/-- The next adjustment had to come by 31 December 1996. -/
def nextAdjustmentBy : Date := ⟨1996, 12, 31⟩

/-- It comes after the entry into force of this Regulation. -/
theorem next_after_entry : (⟨1995, 12, 23⟩ : Date) < nextAdjustmentBy := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- The four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [11023, 16637, 18191, 24801]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    11023 < 16637 ∧ 16637 < 18191 ∧ 18191 < 24801 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.944527, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3944527

/-- Above 3. -/
theorem above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 310 of 22 December 1995. -/
def publication : Date := ⟨1995, 12, 22⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The offset lemma. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 23 December 1995. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1995, 12, 23⟩ := by decide

/-- The July adjustment date is retroactive. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment1995
