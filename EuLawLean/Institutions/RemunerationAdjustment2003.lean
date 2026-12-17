import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2182/2003: remuneration and pensions adjustment, 2004

Source: Council Regulation (EC, ECSC, Euratom) No 2182/2003 of 15 December 2003 adjusting
with effect from 1 January 2004 the remuneration and pensions of officials and other
servants of the European Communities and the weightings applied thereto, OJ L 327,
16.12.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/2182/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32003R2182>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is a placeholder.
* Art. 2: the salary table for other servants is a placeholder; cited only.
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 January 2004, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2002 replaced by 1 July 2003, proved later.
* Art. 6(1): the 16 May 2003 weighting list proved empty (the text says "none");
  Art. 6(2) weightings table is a placeholder; Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,833264 in millionths, proved between 4 and 5 and above
  the 2002 factor 4,628955.
* Art. 10: entry into force on 17 December 2003, the day after publication, and the
  adjustment date of 1 January 2004 proved to follow it: unlike the other annual
  adjustments of the series, this one applies only in the future.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨18614, 19247⟩, ⟨23971, 24786⟩, ⟨42822, 44278⟩, ⟨21422, 22150⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 11551
def fixedAllowanceC13 : Nat := 17710

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2004, 1, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2004, 1, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2004, 1, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2002, 7, 1⟩ : Date) < ⟨2003, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): no country is listed for 16 May 2003, the text says "none". -/
def earlyWeightings : List (String × Nat) := []

theorem early_weightings_empty : earlyWeightings.length = 0 := rfl

def earlyDate : Date := ⟨2003, 5, 16⟩
def generalDate : Date := ⟨2004, 1, 1⟩

theorem early_before_general : earlyDate < generalDate := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [33482, 50536, 55255, 75331]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    33482 < 50536 ∧ 50536 < 55255 ∧ 55255 < 75331 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 75331 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4833264
def factor2002 : Nat := 4628955

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2002_factor : factor2002 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2003, 12, 16⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2003, 12, 17⟩ := by decide

/-- Unlike the retroactive annual adjustments, the 1 January 2004 adjustment date follows
this entry into force. -/
theorem adjustment_in_future : entryOn publication < generalDate := by decide

end EuLaw.Institutions.RemunerationAdjustment2003
