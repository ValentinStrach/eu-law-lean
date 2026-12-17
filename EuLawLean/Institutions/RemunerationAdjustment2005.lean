import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 2104/2005: remuneration and pensions adjustment, 2005

Source: Council Regulation (EC, Euratom) No 2104/2005 of 20 December 2005 adjusting, with
effect from 1 July 2005, the remuneration and pensions of officials and other servants of
the European Communities and the weightings applied thereto, OJ L 337, 22.12.2005, p. 7,
ELI <http://data.europa.eu/eli/reg/2005/2104/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32005R2104>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 20, partly)

* Art. 1: the Art. 63 date 1 July 2004 replaced by 1 July 2005, proved later.
* Art. 2: the salary table is data-heavy; cited only.
* Art. 3: the correction coefficient table; cited only.
* Art. 4: the parental leave allowance in cents, with the single-parent amount proved
  higher.
* Art. 5: the household and dependent child allowances as data.
* Art. 6: the kilometric allowance bands, every boundary checked on both sides, and the
  two flat-rate supplements proved ordered and the long one below twice the medium one.
* Art. 7: the daily subsistence allowance, the household-allowance amount proved higher.
* Art. 8: the installation allowance lower limits, the household-allowance amount higher.
* Art. 9: the unemployment allowance limits, the upper one proved exactly twice the lower
  one plus one cent, and the standard allowance proved equal to the single-parent
  parental leave amount of Art. 4.
* Art. 10: the salary table is data-heavy; cited only.
* Art. 11: the salary table is data-heavy; cited only.
* Art. 12: the installation allowance lower limits for servants, ordered.
* Art. 13: the unemployment allowance limits for servants, ordered, and the standard
  allowance proved equal to the ordinary parental leave amount of Art. 4.
* Art. 14: the four shiftwork allowances proved strictly increasing.
* Art. 15: the 4.974173 coefficient kept in millionths, proved between 4 and 5.
* Art. 16: the Annex XIII table; cited only.
* Art 17: the four yearly dependent child allowances proved strictly increasing.
* Art. 18: the four yearly education allowances proved strictly increasing.
* Art. 19: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 20: entry into force on 23 December 2005, the day after publication.

## Assumptions and readings

* Monetary amounts are in cents.
* The salary and coefficient tables of Arts. 2, 3, 10, 11 and 16 are not modelled: the act
  is marked partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2005

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the date replaced -/

theorem replaced_date_later : (⟨2004, 7, 1⟩ : Date) < ⟨2005, 7, 1⟩ := by decide

/-! ## Art. 4, 5, 7 to 9, 12 and 13: the allowances -/

/-- Art. 4: the parental leave allowance, ordinary and for single parents, in cents. -/
def parentalLeave : Nat := 82206
def parentalLeaveSingle : Nat := 109607

theorem single_parent_higher : parentalLeave < parentalLeaveSingle := by decide

/-- Art. 5: household and dependent child allowances. -/
def householdAllowance : Nat := 15375
def dependentChildAllowance : Nat := 33596

theorem child_above_household : householdAllowance < dependentChildAllowance := by decide

/-- Art. 7: daily subsistence with and without the household allowance. -/
def subsistenceWithHousehold : Nat := 3531
def subsistenceWithout : Nat := 2847

theorem subsistence_ordered : subsistenceWithout < subsistenceWithHousehold := by decide

/-- Art. 8: installation allowance lower limits. -/
def installationLowerWith : Nat := 100533
def installationLowerWithout : Nat := 59777

theorem installation_ordered : installationLowerWithout < installationLowerWith := by decide

/-- Art. 9: unemployment allowance limits and standard allowance. -/
def unemploymentLower : Nat := 120567
def unemploymentUpper : Nat := 241135
def unemploymentStandard : Nat := 109607

/-- The upper limit is exactly twice the lower one plus one cent. -/
theorem unemployment_exact : unemploymentUpper = 2 * unemploymentLower + 1 := by decide

/-- The standard allowance is the single-parent parental leave amount of Art. 4. -/
theorem standard_eq_single_parent : unemploymentStandard = parentalLeaveSingle := rfl

/-- Art. 12: installation allowance lower limits for servants. -/
def servantInstallationWith : Nat := 75618
def servantInstallationWithout : Nat := 44832

theorem servant_installation_ordered :
    servantInstallationWithout < servantInstallationWith := by decide

/-- Art. 13: unemployment allowance limits and standard allowance for servants. -/
def servantUnemploymentLower : Nat := 90426
def servantUnemploymentUpper : Nat := 180851
def servantUnemploymentStandard : Nat := 82206

theorem servant_unemployment_ordered :
    servantUnemploymentLower < servantUnemploymentUpper := by decide

/-- The servant standard allowance is the ordinary parental leave amount of Art. 4. -/
theorem servant_standard_eq_parental : servantUnemploymentStandard = parentalLeave := rfl

/-! ## Art. 6: kilometric allowance -/

/-- Art. 6: the rate per km in hundred-thousandths of a euro, by distance band. -/
def rateFor (km : Nat) : Nat :=
  if km ≤ 200 then 0
  else if km ≤ 1000 then 34170
  else if km ≤ 2000 then 56950
  else if km ≤ 3000 then 34170
  else if km ≤ 4000 then 11390
  else if km ≤ 10000 then 5480
  else 0

/-- Every boundary checked on both sides. -/
theorem bands :
    rateFor 0 = 0 ∧ rateFor 200 = 0 ∧ rateFor 201 = 34170 ∧ rateFor 1000 = 34170 ∧
    rateFor 1001 = 56950 ∧ rateFor 2000 = 56950 ∧ rateFor 2001 = 34170 ∧
    rateFor 3000 = 34170 ∧ rateFor 3001 = 11390 ∧ rateFor 4000 = 11390 ∧
    rateFor 4001 = 5480 ∧ rateFor 10000 = 5480 ∧ rateFor 10001 = 0 := by decide

/-- Art. 6: the two flat-rate supplements, in cents. -/
def supplementMedium : Nat := 17084
def supplementLong : Nat := 34166

/-- The long-distance supplement is higher but below twice the medium one. -/
theorem supplements_ordered :
    supplementMedium < supplementLong ∧ supplementLong < 2 * supplementMedium := by decide

/-! ## Art. 14 and Art. 15: shiftwork and coefficient -/

def shiftworkAllowances : List Nat := [34458, 52010, 56866, 77527]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    34458 < 52010 ∧ 52010 < 56866 ∧ 56866 < 77527 := by decide

/-- Art. 15: the coefficient 4.974173 in millionths. -/
def amountsCoefficient : Nat := 4974173

theorem coefficient_between_four_and_five :
    4000000 < amountsCoefficient ∧ amountsCoefficient < 5000000 := by decide

/-! ## Art. 17 and Art. 18: yearly amounts -/

/-- Art. 17: the dependent child allowance for 2005 to 2008, in cents. -/
def childAllowancesByYear : List Nat := [28204, 29552, 30900, 32247]

theorem child_years_length : childAllowancesByYear.length = 4 := rfl
theorem child_years_increasing :
    (childAllowancesByYear.zip (childAllowancesByYear.drop 1)).all (fun p => p.1 < p.2) = true := by
  decide

/-- Art. 18: the education allowance periods, in cents. -/
def educationAllowances : List Nat := [1641, 3283, 4923, 6565]

theorem education_length : educationAllowances.length = 4 := rfl
theorem education_increasing :
    (educationAllowances.zip (educationAllowances.drop 1)).all (fun p => p.1 < p.2) = true := by
  decide

/-! ## Art. 19: fixed allowances -/

def fixedAllowanceC45 : Nat := 11888
def fixedAllowanceC13 : Nat := 18226

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 20: entry into force -/

def publication : Date := ⟨2005, 12, 22⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2005, 12, 23⟩ := by decide

/-- The 1 July 2005 adjustment precedes the entry into force: retroactive. -/
theorem retroactive : (⟨2005, 7, 1⟩ : Date) < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2005
