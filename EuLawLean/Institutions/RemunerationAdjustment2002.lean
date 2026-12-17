import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2265/2002: remuneration and pensions adjustment, 2002

Source: Council Regulation (EC, ECSC, Euratom) No 2265/2002 of 16 December 2002 adjusting
with effect from 1 July 2002 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 347, 20.12.2002, p. 1,
ELI <http://data.europa.eu/eli/reg/2002/2265/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32002R2265>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is a placeholder.
* Art. 2: the salary table for other servants is a placeholder; cited only.
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 July 2002, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2001 replaced by 1 July 2002, proved later.
* Art. 6(1): the 16 May 2002 weighting list proved empty (the text says "none");
  Art. 6(2) weightings table is a placeholder; Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,628955 in millionths, proved between 4 and 5 and above
  the 2000 factor 4,367713.
* Art. 10: entry into force on 21 December 2002, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2002

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨18072, 18433⟩, ⟨23273, 23738⟩, ⟨41575, 42407⟩, ⟨20798, 21214⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 11063
def fixedAllowanceC13 : Nat := 16962

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2002, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2002, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2002, 7, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2001, 7, 1⟩ : Date) < ⟨2002, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): no country is listed for 16 May 2002, the text says "none". -/
def earlyWeightings : List (String × Nat) := []

theorem early_weightings_empty : earlyWeightings.length = 0 := rfl

def generalDate : Date := ⟨2002, 7, 1⟩
def earlyDate : Date := ⟨2002, 5, 16⟩

theorem early_before_general : earlyDate < generalDate := by decide

/-- Art. 6(3): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [32067, 48399, 52920, 72147]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    32067 < 48399 ∧ 48399 < 52920 ∧ 52920 < 72147 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 72147 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4628955
def factor2000 : Nat := 4367713

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2000_factor : factor2000 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2002, 12, 20⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2002, 12, 21⟩ := by decide

theorem retroactive_early : earlyDate < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2002
