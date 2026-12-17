import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1323/2008: remuneration and pensions adjustment, 2008

Source: Council Regulation (EC, Euratom) No 1323/2008 of 18 December 2008 adjusting with
effect from 1 July 2008 the remuneration and pensions of officials and other servants of
the European Communities and the weightings applied thereto, OJ L 345, 23.12.2008, p. 10,
ELI <http://data.europa.eu/eli/reg/2008/1323/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R1323>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 20, partly)

* Art. 1: the Art. 63 date 1 July 2007 replaced by 1 July 2008, proved later.
* Art. 2 and Art. 3: the salary table and the correction coefficient table; cited only.
* Art. 4: the parental leave allowance in cents, the single-parent amount proved higher.
* Art. 5: the household, dependent child and education allowances of Annex VII as data,
  proved ordered.
* Art. 6: the kilometric allowance; cited only (its figures are read in the data table of the text).
* Art. 7: daily subsistence, the household-allowance amount proved higher.
* Art. 8: installation allowance lower limits, household amount higher.
* Art. 9: unemployment limits, the upper one proved exactly twice the lower plus one
  cent, and the standard allowance proved equal to the single-parent parental leave
  amount of Art. 4.
* Art. 10 and Art. 11: salary tables; cited only.
* Art. 12: servant installation allowance, ordered.
* Art. 13: servant unemployment limits, ordered, and the standard allowance proved equal
  to the ordinary parental leave amount of Art. 4.
* Art. 14: the four shiftwork allowances proved strictly increasing.
* Art. 15: the 5.314614 coefficient kept in millionths, proved between 5 and 6 and above
  the 2005 coefficient 4.974173.
* Art. 16: the Annex XIII salary table; cited only.
* Art. 17 and Art. 18: the Annex XIII child and education allowance amounts as data.
* Art. 19: the fixed allowances for C4/C5 and C1 to C3, proved ordered.
* Art. 20: entry into force on 24 December 2008, the day after publication, the 1 July
  2008 adjustment date proved retroactive.

## Assumptions and readings

* Monetary amounts are in cents.
* The salary and coefficient tables of Arts. 2, 3, 6, 10, 11 and 16 are not modelled: the
  act is marked partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the date replaced -/

theorem replaced_date_later : (⟨2007, 7, 1⟩ : Date) < ⟨2008, 7, 1⟩ := by decide

/-! ## Art. 4, 5, 7 to 9, 12 and 13: allowances -/

def parentalLeave : Nat := 87832
def parentalLeaveSingle : Nat := 117109

theorem single_parent_higher : parentalLeave < parentalLeaveSingle := by decide

/-- Art. 5: household, dependent child and education allowances. -/
def householdAllowance : Nat := 16427
def dependentChildAllowance : Nat := 35896
def educationAllowance : Nat := 24355

theorem annex7_allowances_ordered :
    householdAllowance < educationAllowance ∧ educationAllowance < dependentChildAllowance := by
  decide

def subsistenceWithHousehold : Nat := 3773
def subsistenceWithout : Nat := 3042

theorem subsistence_ordered : subsistenceWithout < subsistenceWithHousehold := by decide

def installationLowerWith : Nat := 107414
def installationLowerWithout : Nat := 63868

theorem installation_ordered : installationLowerWithout < installationLowerWith := by decide

def unemploymentLower : Nat := 128819
def unemploymentUpper : Nat := 257639
def unemploymentStandard : Nat := 117109

theorem unemployment_exact : unemploymentUpper = 2 * unemploymentLower + 1 := by decide
theorem standard_eq_single_parent : unemploymentStandard = parentalLeaveSingle := rfl

def servantInstallationWith : Nat := 80793
def servantInstallationWithout : Nat := 47900

theorem servant_installation_ordered :
    servantInstallationWithout < servantInstallationWith := by decide

def servantUnemploymentLower : Nat := 96615
def servantUnemploymentUpper : Nat := 193229
def servantUnemploymentStandard : Nat := 87832

theorem servant_unemployment_ordered :
    servantUnemploymentLower < servantUnemploymentUpper := by decide

theorem servant_standard_eq_parental : servantUnemploymentStandard = parentalLeave := rfl

/-! ## Art. 14 and Art. 15: shiftwork and coefficient -/

def shiftworkAllowances : List Nat := [36817, 55570, 60758, 82833]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    36817 < 55570 ∧ 55570 < 60758 ∧ 60758 < 82833 := by decide

def amountsCoefficient : Nat := 5314614
def coefficient2005 : Nat := 4974173

theorem coefficient_between_five_and_six :
    5000000 < amountsCoefficient ∧ amountsCoefficient < 6000000 := by decide
theorem above_2005 : coefficient2005 < amountsCoefficient := by decide

/-! ## Art. 17 to Art. 19 -/

/-- Art. 17 and Art. 18: the Annex XIII child and education allowance amounts. -/
def annex13Child : Nat := 34455
def annex13Education : Nat := 7014

theorem annex13_ordered : annex13Education < annex13Child := by decide

def fixedAllowanceC45 : Nat := 12701
def fixedAllowanceC13 : Nat := 19473

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 20: entry into force -/

def publication : Date := ⟨2008, 12, 23⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 12, 24⟩ := by decide

theorem retroactive : (⟨2008, 7, 1⟩ : Date) < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2008
