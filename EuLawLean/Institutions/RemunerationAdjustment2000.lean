import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2804/2000: remuneration and pensions adjustment, 2000

Source: Council Regulation (EC, ECSC, Euratom) No 2804/2000 of 18 December 2000 adjusting
with effect from 1 July 2000 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 326, 22.12.2000, p. 1,
ELI <http://data.europa.eu/eli/reg/2000/2804/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32000R2804>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each replacement proved an
  increase and the old values proved to be exactly the new values of the 1999
  Regulation 2700/1999 (the annual series chains); the salary table is a placeholder.
* Art. 2: the salary table for other servants is a placeholder; cited only.
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered and both
  above their 1999 values.
* Art. 4: the pension cutoff of 1 July 2000, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 1999 replaced by 1 July 2000, proved later; and the payment of
  Greek remuneration in euro from 1 January 2001, proved to come after the entry into
  force.
* Art. 6(1): the Ireland weighting of 118.9 % from 16 May 2000, proved earlier than the
  1 July 2000 date; Art. 6(3) pension weightings and Arts. 3 to 10 of Regulation 2175/88
  kept (eight articles as data).
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,367713 in millionths, proved between 4 and 5 and above
  the 1999 factor 4,277878.
* Art. 10: entry into force on 23 December 2000, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the four Annex VII amounts replaced from 1 July 2000, in cents. -/
def replacements : List Replacement :=
  [⟨17035, 17393⟩, ⟨21938, 22399⟩, ⟨39191, 40014⟩, ⟨19605, 20017⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The old values are the new values of Regulation 2700/1999: the series chains. -/
def previousYearNewAmounts : List Nat := [17035, 21938, 39191, 19605]

theorem chains_with_1999 : replacements.map (·.oldAmount) = previousYearNewAmounts := rfl

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 10439
def fixedAllowanceC13 : Nat := 16004

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-- Both are above the 1999 values (10224 and 15675). -/
theorem above_1999 : 10224 < fixedAllowanceC45 ∧ 15675 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2000, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2000, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2000, 7, 2⟩ = false := by decide

/-- Art. 5: '1 July 1999' replaced by '1 July 2000'. -/
theorem replaced_date_later : (⟨1999, 7, 1⟩ : Date) < ⟨2000, 7, 1⟩ := by decide

/-- Art. 5: remuneration in Greece is paid in euro from 1 January 2001. -/
def greekEuroPayment : Date := ⟨2001, 1, 1⟩

/-! ## Art. 6: weightings -/

def irelandWeighting : Nat := 11890
def irelandFrom : Date := ⟨2000, 5, 16⟩
def generalDate : Date := ⟨2000, 7, 1⟩

theorem ireland_earlier : irelandFrom < generalDate := by decide

/-- The Ireland weighting is above the 1999 value of 112.7 %. -/
theorem ireland_above_1999 : 11270 < irelandWeighting := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [30256, 45667, 49933, 68074]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    30256 < 45667 ∧ 45667 < 49933 ∧ 49933 < 68074 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 68074 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4367713
def factor1999 : Nat := 4277878

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_1999_factor : factor1999 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2000, 12, 22⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2000, 12, 23⟩ := by decide

/-- Greece pays in euro after the entry into force. -/
theorem greek_euro_after_entry : entryOn publication < greekEuroPayment := by decide

theorem retroactive_ireland : irelandFrom < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2000
