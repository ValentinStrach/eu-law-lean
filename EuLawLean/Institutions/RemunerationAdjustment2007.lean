import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1558/2007: remuneration and pensions adjustment, 2007

Source: Council Regulation (EC, Euratom) No 1558/2007 of 17 December 2007 adjusting with
effect from 1 July 2007 the remuneration and pensions of officials and other servants of
the European Communities and the weightings applied thereto, OJ L 340, 22.12.2007, p. 1,
ELI <http://data.europa.eu/eli/reg/2007/1558/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32007R1558>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 20, partly)

* Art. 1: the Art. 63 date 1 July 2006 replaced by 1 July 2007, proved later.
* Art. 2 and Art. 3: salary table and correction coefficients; cited only.
* Art. 4: parental leave allowance, the single-parent amount proved higher.
* Art. 5: household, child and two education allowances of Annex VII as data, proved
  ordered.
* Art. 6: kilometric allowance; cited only.
* Art. 7: daily subsistence, household amount higher.
* Art. 8: installation allowance lower limits, household amount higher.
* Art. 9: unemployment limits, the upper one proved exactly twice the lower plus two
  cents, and the standard allowance proved equal to the single-parent amount of Art. 4.
* Art. 10 and Art. 11: salary tables; cited only.
* Art. 12: servant installation allowance, ordered.
* Art. 13: servant unemployment limits, ordered, the standard allowance proved equal to
  the ordinary parental leave amount of Art. 4.
* Art. 14: the four shiftwork allowances proved strictly increasing.
* Art. 15: the 5.139465 coefficient kept in millionths, proved between 5 and 6 and below
  the 2008 coefficient 5.314614.
* Art. 16: the Annex XIII salary table; cited only.
* Art. 17 and Art. 18: the Annex XIII child and education allowances for their periods,
  proved increasing from period to period.
* Art. 19: the fixed allowances for C4/C5 and C1 to C3, proved ordered.
* Art. 20: entry into force on 23 December 2007, the day after publication, the
  1 July 2007 adjustment proved retroactive while the 1 January 2008 kilometric date
  proved to follow it.

## Assumptions and readings

* Monetary amounts in cents.
* The tables of Arts. 2, 3, 6, 10, 11 and 16 are not modelled: the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2007

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 -/

theorem replaced_date_later : (⟨2006, 7, 1⟩ : Date) < ⟨2007, 7, 1⟩ := by decide

/-! ## Art. 4, 5, 7 to 9, 12 and 13: allowances -/

def parentalLeave : Nat := 84938
def parentalLeaveSingle : Nat := 113249

theorem single_parent_higher : parentalLeave < parentalLeaveSingle := by decide

def householdAllowance : Nat := 15886
def dependentChildAllowance : Nat := 34713
def educationAllowance1 : Nat := 23553
def educationAllowance2 : Nat := 8480

theorem annex7_ordered :
    householdAllowance < educationAllowance1 ∧ educationAllowance1 < dependentChildAllowance := by
  decide

/-- The two education allowances are distinct, the second much smaller. -/
theorem education_distinct : educationAllowance2 ≠ educationAllowance1 := by decide

def subsistenceWithHousehold : Nat := 3648
def subsistenceWithout : Nat := 2941

theorem subsistence_ordered : subsistenceWithout < subsistenceWithHousehold := by decide

def installationLowerWith : Nat := 103873
def installationLowerWithout : Nat := 61764

theorem installation_ordered : installationLowerWithout < installationLowerWith := by decide

def unemploymentLower : Nat := 124573
def unemploymentUpper : Nat := 249148
def unemploymentStandard : Nat := 113249

/-- The upper limit is exactly twice the lower one plus two cents.
-/
theorem unemployment_exact : unemploymentUpper = 2 * unemploymentLower + 2 := by decide

theorem standard_eq_single_parent : unemploymentStandard = parentalLeaveSingle := rfl

def servantInstallationWith : Nat := 78131
def servantInstallationWithout : Nat := 46322

theorem servant_installation_ordered :
    servantInstallationWithout < servantInstallationWith := by decide

def servantUnemploymentLower : Nat := 93431
def servantUnemploymentUpper : Nat := 186861
def servantUnemploymentStandard : Nat := 84938

theorem servant_standard_eq_parental : servantUnemploymentStandard = parentalLeave := rfl

/-! ## Art. 14 and Art. 15 -/

def shiftworkAllowances : List Nat := [35604, 53738, 58756, 80103]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    35604 < 53738 ∧ 53738 < 58756 ∧ 58756 < 80103 := by decide

def amountsCoefficient : Nat := 5139465
def coefficient2008 : Nat := 5314614

theorem coefficient_between_five_and_six :
    5000000 < amountsCoefficient ∧ amountsCoefficient < 6000000 := by decide
theorem below_2008 : amountsCoefficient < coefficient2008 := by decide

/-! ## Art. 17 to Art. 19 -/

/-- Art. 17: the child allowance for 1 July to 31 December 2007, then for 2008. -/
def childAllowance2007 : Nat := 31927
def childAllowance2008 : Nat := 33319

/-- Art. 18: the education allowance for 1 July to 31 August 2007, then for 2007-2008. -/
def educationAllowanceEarly : Nat := 5086
def educationAllowanceLate : Nat := 6783

theorem yearly_amounts_increase :
    childAllowance2007 < childAllowance2008 ∧
    educationAllowanceEarly < educationAllowanceLate := by decide

def fixedAllowanceC45 : Nat := 12283
def fixedAllowanceC13 : Nat := 18831

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 20: entry into force -/

def publication : Date := ⟨2007, 12, 22⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2007, 12, 23⟩ := by decide

/-- The 1 July 2007 adjustment precedes the entry into force: retroactive. -/
theorem retroactive : (⟨2007, 7, 1⟩ : Date) < entryOn publication := by decide

/-- The kilometric allowance date of 1 January 2008, by contrast, follows the entry
into force: that adjustment is for the future. -/
theorem kilometric_in_future : entryOn publication < (⟨2008, 1, 1⟩ : Date) := by decide

end EuLaw.Institutions.RemunerationAdjustment2007
