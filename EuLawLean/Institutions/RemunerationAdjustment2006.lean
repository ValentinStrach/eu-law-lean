import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, Euratom) No 1895/2006: remuneration and pensions adjustment, 2006

Source: Council Regulation (EC, Euratom) No 1895/2006 of 19 December 2006 adjusting with
effect from 1 July 2006 the remuneration and pensions of officials and other servants of
the European Communities and the weightings applied thereto, OJ L 397, 30.12.2006, p. 6,
ELI <http://data.europa.eu/eli/reg/2006/1895/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1895>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 21, partly)

* Art. 1: the Art. 63 date 1 July 2005 replaced by 1 July 2006, proved later.
* Art. 2: the salary table; cited only.
* Art. 3: the Slovenia correction coefficient of minus 86.8 %, modelled with its sign and
  magnitude, proved negative and below the 100 % reference in magnitude.
* Art. 4: the correction coefficient table; cited only.
* Art. 5: parental leave allowance, the single-parent amount proved higher.
* Art. 6: household, dependent child and education allowances of Annex VII, proved ordered.
* Art. 7 and Art. 8: the kilometric allowance bands split across two article headings in
  the text; cited only.
* Art. 9: installation allowance lower limits, household amount higher.
* Art. 10: unemployment limits, the upper one proved exactly twice the lower plus one
  cent, and the standard allowance proved equal to the single-parent parental leave
  amount of Art. 5.
* Art. 11 and Art. 12: salary tables; cited only.
* Art. 13: servant installation allowance, ordered.
* Art. 14: servant unemployment limits, the upper one proved exactly twice the lower minus
  one cent, and the standard allowance proved equal to the ordinary parental leave amount
  of Art. 5.
* Art. 15: the four shiftwork allowances proved strictly increasing.
* Art. 16: the 5.088579 coefficient kept in millionths, proved between 5 and 6.
* Art. 17: the Annex XIII salary table; cited only.
* Art. 18: the yearly dependent child allowances proved strictly increasing.
* Art. 19: the education allowances, whose middle figure is printed with three decimals
  (50,361), recorded as printed and cited only, the unit being ambiguous.
* Art. 20: the fixed allowances for C4/C5 and C1 to C3, proved ordered.
* Art. 21: entry into force on 31 December 2006, the day after publication, the
  1 July 2006 and 16 May 2006 dates proved retroactive and the 1 January 2007 kilometric
  date proved to follow it.

## Assumptions and readings

* Monetary amounts in cents.
* The tables of Arts. 2, 4, 7, 8, 11, 12 and 17 are not modelled: the act is partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2006

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the date replaced -/

theorem replaced_date_later : (⟨2005, 7, 1⟩ : Date) < ⟨2006, 7, 1⟩ := by decide

/-! ## Art. 3: the Slovenia coefficient -/

/-- A correction coefficient, with its sign and magnitude in basis points. -/
structure Coefficient where
  place : String
  magnitudeBps : Nat
  negative : Bool
  deriving DecidableEq, Repr

/-- Art. 3: Slovenia's coefficient, minus 86.8 %. -/
def sloveniaCoefficient : Coefficient := ⟨"Slovenia", 8680, true⟩

theorem slovenia_negative : sloveniaCoefficient.negative = true := rfl
theorem slovenia_magnitude : sloveniaCoefficient.magnitudeBps < 10000 := by decide

/-! ## Art. 5 to Art. 14: allowances -/

def parentalLeave : Nat := 84097
def parentalLeaveSingle : Nat := 112128

theorem single_parent_higher : parentalLeave < parentalLeaveSingle := by decide

def householdAllowance : Nat := 15729
def dependentChildAllowance : Nat := 34369
def educationAllowance : Nat := 23320

theorem annex7_ordered :
    householdAllowance < educationAllowance ∧ educationAllowance < dependentChildAllowance := by
  decide

def installationLowerWith : Nat := 102845
def installationLowerWithout : Nat := 61152

theorem installation_ordered : installationLowerWithout < installationLowerWith := by decide

def unemploymentLower : Nat := 123340
def unemploymentUpper : Nat := 246681
def unemploymentStandard : Nat := 112128

theorem unemployment_exact : unemploymentUpper = 2 * unemploymentLower + 1 := by decide
theorem standard_eq_single_parent : unemploymentStandard = parentalLeaveSingle := rfl

def servantUnemploymentLower : Nat := 92506
def servantUnemploymentUpper : Nat := 185011
def servantUnemploymentStandard : Nat := 84097

theorem servant_upper_exact : servantUnemploymentUpper = 2 * servantUnemploymentLower - 1 := by
  decide
theorem servant_standard_eq_parental : servantUnemploymentStandard = parentalLeave := rfl

/-! ## Art. 15 and Art. 16 -/

def shiftworkAllowances : List Nat := [35251, 53206, 58174, 79310]

theorem shiftwork_ordered :
    35251 < 53206 ∧ 53206 < 58174 ∧ 58174 < 79310 := by decide

def amountsCoefficient : Nat := 5088579

theorem coefficient_between_five_and_six :
    5000000 < amountsCoefficient ∧ amountsCoefficient < 6000000 := by decide

/-! ## Art. 18 to Art. 20 -/

/-- Art. 18: the dependent child allowances by period (2006, 2007, 2008), in cents. -/
def childAllowancesByPeriod : List Nat := [30232, 31611, 32989]

theorem child_periods_length : childAllowancesByPeriod.length = 3 := rfl
theorem child_periods_increasing :
    (childAllowancesByPeriod.zip (childAllowancesByPeriod.drop 1)).all (fun p => p.1 < p.2) = true := by
  decide

/-- The last period's Annex XIII child allowance is below the Annex VII one of Art. 6.
-/
theorem child_last_below_annex7 : childAllowancesByPeriod.getLast? = some 32989 := rfl
theorem child_below_annex7 : 32989 < dependentChildAllowance := by decide

def fixedAllowanceC45 : Nat := 12161
def fixedAllowanceC13 : Nat := 18645

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 21: entry into force -/

def publication : Date := ⟨2006, 12, 30⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2006, 12, 31⟩ := by decide

theorem retroactive : (⟨2006, 7, 1⟩ : Date) < entryOn publication := by decide

/-- The 16 May 2006 date of Art. 3 is retroactive too. -/
theorem slovenia_retroactive : (⟨2006, 5, 16⟩ : Date) < entryOn publication := by decide

/-- The 1 January 2007 kilometric date of Art. 7, by contrast, follows the entry into
force. -/
theorem kilometric_in_future : entryOn publication < (⟨2007, 1, 1⟩ : Date) := by decide

end EuLaw.Institutions.RemunerationAdjustment2006
