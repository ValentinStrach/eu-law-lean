import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2581/2001: remuneration and pensions adjustment, 2001

Source: Council Regulation (EC, ECSC, Euratom) No 2581/2001 of 19 December 2001 adjusting
with effect from 1 July 2001 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 345, 29.12.2001, p. 1,
ELI <http://data.europa.eu/eli/reg/2001/2581/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32001R2581>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is a placeholder.
* Art. 2: the salary table for other servants is a placeholder; cited only.
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 July 2001, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2000 replaced by 1 July 2001, proved later.
* Art. 6(1): the Ireland (126.6 %) and Greece (90.4 %) weightings from 16 May 2001, kept as
  data, the Ireland one proved above the Brussels 100 % reference and the Greece one below,
  both from a date proved earlier than the 1 July 2001 general date.
* Art. 6(2) weightings table is a placeholder; Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,538191 in millionths, proved between 4 and 5 and above
  the 2000 factor 4,367713.
* Art. 10: entry into force on 30 December 2001, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, weightings in basis points, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2001

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨17427, 18072⟩, ⟨22443, 23273⟩, ⟨40092, 41575⟩, ⟨20056, 20798⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 10846
def fixedAllowanceC13 : Nat := 16629

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2001, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2001, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2001, 7, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2000, 7, 1⟩ : Date) < ⟨2001, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): the two weightings from 16 May 2001, in basis points. -/
def irelandWeighting : Nat := 12660
def greeceWeighting : Nat := 9040

theorem ireland_above_brussels : 10000 < irelandWeighting := by decide
theorem greece_below_brussels : greeceWeighting < 10000 := by decide

def earlyDate : Date := ⟨2001, 5, 16⟩
def generalDate : Date := ⟨2001, 7, 1⟩

theorem early_before_general : earlyDate < generalDate := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [31438, 47450, 51882, 70732]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    31438 < 47450 ∧ 47450 < 51882 ∧ 51882 < 70732 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 70732 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4538191
def factor2000 : Nat := 4367713

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2000_factor : factor2000 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2001, 12, 29⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2001, 12, 30⟩ := by decide

theorem retroactive_early : earlyDate < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2001
