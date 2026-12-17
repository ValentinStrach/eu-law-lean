import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2700/1999: remuneration and pensions adjustment, 1999

Source: Council Regulation (EC, ECSC, Euratom) No 2700/1999 of 17 December 1999 adjusting
with effect from 1 July 1999 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 327, 21.12.1999, p. 1,
ELI <http://data.europa.eu/eli/reg/1999/2700/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31999R2700>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in euro this time (unlike the 1997
  Regulation 2591/97, in Belgian francs), each replacement proved an increase; the salary
  table is a placeholder and not modelled.
* Art. 2: the table of basic monthly salaries for other servants is a placeholder; cited
  only.
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: pensions accrued by 1 July 1999 calculated by the new table, the cutoff proved
  inclusive and the next day excluded.
* Art. 5: the date 1 July 1998 replaced by 1 July 1999, proved later.
* Art. 6(1), (2): the Ireland weighting of 112.7 % from 16 May 1999, proved earlier than
  the 1 July 1999 date, both proved retroactive to the entry into force; Art. 6(3) pension
  weightings under Art. 82(1) and Arts. 3 to 10 of Regulation 2175/88 kept (eight articles
  as data).
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,277878 in millionths, proved between 4 and 5 and proved
  above the 1997 (4,087745) and 1998 (4,165412) factors.
* Art. 10: entry into force on 22 December 1999, the day after publication.

## Assumptions and readings

* Amounts are in cents, the factor in millionths.
* Arts. 2, 6(2) and 7 replace tables the CELLAR text renders as ">TABLE>"; the act is
  marked partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

/-- One amount replaced in Annex VII, in cents. -/
structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the four Annex VII amounts replaced from 1 July 1999. -/
def replacements : List Replacement :=
  [⟨16587, 17035⟩, ⟨21361, 21938⟩, ⟨38161, 39191⟩, ⟨19090, 19605⟩]

theorem replacements_length : replacements.length = 4 := rfl

/-- Every replacement increases the amount. -/
theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The household allowance base is the smallest, the Art. 69 amount the largest. -/
theorem sizes_ordered :
    (replacements.map (·.oldAmount)).foldl min 1000000 = 16587 ∧
    (replacements.map (·.oldAmount)).foldl max 0 = 38161 := by decide

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: the fixed allowance for Grades C4 or C5 and for C1 to C3, in cents. -/
def fixedAllowanceC45 : Nat := 10224
def fixedAllowanceC13 : Nat := 15675

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5: pension cutoff and replaced date -/

/-- Art. 4: the cutoff of 1 July 1999, entitlement accrued by that date included. -/
def pensionCutoff : Date := ⟨1999, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨1999, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨1999, 7, 2⟩ = false := by decide

/-- Art. 5: '1 July 1998' replaced by '1 July 1999'. -/
theorem replaced_date_later : (⟨1998, 7, 1⟩ : Date) < ⟨1999, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): the Ireland weighting of 112.7 %, in basis points, from 16 May 1999. -/
def irelandWeighting : Nat := 11270
def irelandFrom : Date := ⟨1999, 5, 16⟩

/-- Art. 6(2): the other weightings from 1 July 1999. -/
def generalDate : Date := ⟨1999, 7, 1⟩

theorem ireland_earlier : irelandFrom < generalDate := by decide

/-- Art. 6(3): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl
theorem two_not_continued : 2 ∉ continuedArticles := by decide

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [29634, 44728, 48906, 66674]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    29634 < 44728 ∧ 44728 < 48906 ∧ 48906 < 66674 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 66674 := by decide

/-! ## Art. 9: the weighting factor -/

/-- Art. 9: the factor 4,277878 in millionths. -/
def amountsFactor : Nat := 4277878

/-- The 1998 factor of Regulation 2762/98 and the 1997 factor of Regulation 2591/97. -/
def factor1998 : Nat := 4165412
def factor1997 : Nat := 4087745

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide

/-- The factor increases year after year. -/
theorem factor_series : factor1997 < factor1998 ∧ factor1998 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 327 of 21 December 1999. -/
def publication : Date := ⟨1999, 12, 21⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨1999, 12, 22⟩ := by decide

/-- The adjustment dates precede the entry into force: retroactive adjustment. -/
theorem retroactive_ireland : irelandFrom < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment1999
