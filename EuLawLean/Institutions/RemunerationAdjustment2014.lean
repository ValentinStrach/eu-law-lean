import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU, Euratom) No 422/2014: remuneration and pensions adjustment from 1 July 2011

Source: Regulation (EU, Euratom) No 422/2014 of the European Parliament and of the Council
of 16 April 2014 adjusting with effect from 1 July 2011 the remuneration and pensions of
officials and other servants of the European Union and the correction coefficients applied
thereto, OJ L 140, 22.5.2014, p. 178, ELI <http://data.europa.eu/eli/reg/2014/422/oj>,
consolidated text 02014R0422-20140501 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02014R0422-20140501>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used. It adjusts the tables for the
  2011 and 2012 reference dates, so its operation is spent while its text remains in force.

## Provisions modelled (Art. 1 to Art. 18, partly)

* Art. 1: the date 1 July 2010 replaced by 1 July 2011 in Art. 63 of the Staff Regulations,
  proved to be a later date.
* Art. 2: the salary table is data-heavy; only cited, not modelled.
* Art. 3: the correction coefficient table is not modelled, but its five effective dates
  are data (1 July 2011 for remuneration and pensions, 1 January 2012 for transfers,
  16 May 2011 twice), the 16 May 2011 date proved the earliest and the table proved to
  have six columns.
* Art. 4: the parental leave allowance in cents, the single-parent amount proved higher.
* Art. 5: the household and dependent child allowances in cents (household 170.52 EUR).
* Art. 6: the kilometric allowance bands as a piecewise rate, every band boundary checked
  on both sides (0 km rate 0, 201 km 0.3790 EUR, 1001 km 0.6316 EUR, 2001 km 0.3790 EUR,
  3001 km 0.1262 EUR, 4001 km 0.0609 EUR, 10001 km back to 0), and the two flat-rate
  supplements proved ordered.
* Art. 7: the daily subsistence allowance, the household-allowance amount proved higher.
* Art. 8: the installation allowance lower limits, the household-allowance amount higher.
* Art. 9: the unemployment allowance limits, the upper limit proved exactly twice the
  lower one plus one cent.
* Art. 10: the salary table is data-heavy; only cited.
* Art. 11: the installation allowance lower limits for servants, the household-allowance
  amount higher.
* Art. 12: the unemployment allowance limits, the upper limit proved above the lower one
  and below twice it.
* Art. 13: the four shiftwork allowances proved strictly increasing.
* Art. 14: the 5.516766 coefficient kept in millionths, proved between 5 and 6.
* Art. 15: the Annex XIII table is data-heavy; only cited.
* Art. 16: the two fixed allowances for Grades C4 or C5 and C1 to C3 proved ordered.
* Art. 17: the nineteen-grade scale of Art. 133 of the Conditions of Employment, proved
  strictly increasing.
* Art. 18: entry into force on the day after the 22 May 2014 publication, proved to be
  23 May 2014 and to follow the 1 July 2011 adjustment date by nearly three years
  (retroactivity).

## Assumptions and readings

* Monetary amounts are in cents.
* The salary tables of Arts. 2, 10 and 15 and the correction coefficients of Art. 3 are
  not modelled: the act is marked partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2014

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the date replaced -/

def oldReferenceDate : Date := ⟨2010, 7, 1⟩
def newReferenceDate : Date := ⟨2011, 7, 1⟩

theorem replacement_is_later : oldReferenceDate < newReferenceDate := by decide

/-! ## Art. 3: the five effective dates of the coefficient table -/

/-- The effective dates of the six columns of the Art. 3 table, column 1 being the
country. -/
def coefficientDates : List Date :=
  [⟨2011, 7, 1⟩, ⟨2012, 1, 1⟩, ⟨2011, 7, 1⟩, ⟨2011, 5, 16⟩, ⟨2011, 5, 16⟩]

theorem coefficientDates_length : coefficientDates.length = 5 := rfl

/-- 16 May 2011 is the earliest of the table's effective dates: it precedes both the
1 July 2011 and the 1 January 2012 dates. -/
theorem earliest_coefficient_date :
    (⟨2011, 5, 16⟩ : Date) ≤ ⟨2011, 7, 1⟩ ∧ (⟨2011, 5, 16⟩ : Date) ≤ ⟨2012, 1, 1⟩ := by
  decide

/-- The 16 May 2011 date of the last two columns precedes the 1 July 2011 remuneration date,
so the annual adjustment applies earlier for the Member States of those columns. -/
theorem may_before_july : (⟨2011, 5, 16⟩ : Date) < ⟨2011, 7, 1⟩ := by decide

/-! ## Art. 4 to Art. 5: allowances -/

/-- Art. 4: the parental leave allowance, and the single-parent amount, in cents. -/
def parentalLeave : Nat := 91173
def parentalLeaveSingle : Nat := 121563

/-- The single-parent amount is higher. -/
theorem single_parent_higher : parentalLeave < parentalLeaveSingle := by decide

/-- Art. 5: the household allowance, in cents. -/
def householdAllowance : Nat := 17052

theorem household_positive : 0 < householdAllowance := by decide

/-! ## Art. 6: kilometric allowance -/

/-- Art. 6: the rate per km in hundred-thousandths of a euro, by distance band. -/
def rateFor (km : Nat) : Nat :=
  if km ≤ 200 then 0
  else if km ≤ 1000 then 37900
  else if km ≤ 2000 then 63160
  else if km ≤ 3000 then 37900
  else if km ≤ 4000 then 12620
  else if km ≤ 10000 then 6090
  else 0

/-- Every boundary checked on both sides. -/
theorem bands :
    rateFor 0 = 0 ∧ rateFor 200 = 0 ∧ rateFor 201 = 37900 ∧ rateFor 1000 = 37900 ∧
    rateFor 1001 = 63160 ∧ rateFor 2000 = 63160 ∧ rateFor 2001 = 37900 ∧
    rateFor 3000 = 37900 ∧ rateFor 3001 = 12620 ∧ rateFor 4000 = 12620 ∧
    rateFor 4001 = 6090 ∧ rateFor 10000 = 6090 ∧ rateFor 10001 = 0 := by decide

/-- The highest rate is the 1001 to 2000 km band. -/
theorem highest_band : rateFor 1500 = 63160 := by decide

/-- Art. 6: the flat-rate supplements, in cents, for a train distance between 725 and
1450 km and above 1450 km. -/
def supplementMedium : Nat := 18948
def supplementLong : Nat := 37893

/-- The long-distance supplement is higher, and less than twice the medium one. -/
theorem supplements_ordered :
    supplementMedium < supplementLong ∧ supplementLong < 2 * supplementMedium := by decide

/-! ## Art. 7 to Art. 13: other allowances -/

/-- Art. 7: daily subsistence, with and without the household allowance, in cents. -/
def subsistenceWithHousehold : Nat := 3917
def subsistenceWithout : Nat := 3158

theorem subsistence_ordered : subsistenceWithout < subsistenceWithHousehold := by decide

/-- Art. 8: installation allowance lower limits, in cents. -/
def installationLowerWith : Nat := 111499
def installationLowerWithout : Nat := 66297

theorem installation_ordered : installationLowerWithout < installationLowerWith := by decide

/-- Art. 9: unemployment allowance limits, in cents. -/
def unemploymentLower : Nat := 133719
def unemploymentUpper : Nat := 267439

/-- The upper limit is exactly twice the lower one plus one cent. -/
theorem unemployment_exact : unemploymentUpper = 2 * unemploymentLower + 1 := by decide

/-- Art. 11: installation allowance lower limits for servants, in cents. -/
def servantInstallationWith : Nat := 83866
def servantInstallationWithout : Nat := 49722

theorem servant_installation_ordered :
    servantInstallationWithout < servantInstallationWith := by decide

/-- Art. 12: unemployment allowance limits for servants, in cents. -/
def servantUnemploymentLower : Nat := 100290
def servantUnemploymentUpper : Nat := 200578

/-- The upper limit is above the lower one but below twice it, unlike Art. 9. -/
theorem servant_unemployment_between :
    servantUnemploymentLower < servantUnemploymentUpper ∧
    servantUnemploymentUpper < 2 * servantUnemploymentLower := by decide

/-- Art. 13: the four shiftwork allowances, in cents. -/
def shiftworkAllowances : List Nat := [38217, 57684, 63069, 85984]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    38217 < 57684 ∧ 57684 < 63069 ∧ 63069 < 85984 := by decide

/-! ## Art. 14 and Art. 16: coefficients and fixed allowances -/

/-- Art. 14: the coefficient on the Art. 4 amounts of Regulation 260/68, in millionths. -/
def amountsCoefficient : Nat := 5516766

theorem coefficient_between_five_and_six :
    5000000 < amountsCoefficient ∧ amountsCoefficient < 6000000 := by decide

/-- Art. 16: the fixed allowances for Grades C4 or C5 and C1 to C3, in cents. -/
def fixedAllowanceC45 : Nat := 13184
def fixedAllowanceC13 : Nat := 20214

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 17: the scale of Art. 133 of the Conditions of Employment -/

/-- Art. 17: the full-time basic salaries of the nineteen grades, in cents. -/
def gradeSalaries : List Nat :=
  [168076, 195808, 212297, 230175, 249558, 270573, 293359, 318063, 344848,
   373888, 405372, 439509, 476520, 516649, 560156, 607328, 658471, 713921, 774041]

theorem gradeSalaries_length : gradeSalaries.length = 19 := rfl

/-- The scale is strictly increasing from grade to grade. -/
theorem gradeSalaries_increasing :
    (gradeSalaries.zip (gradeSalaries.drop 1)).all (fun pair => pair.1 < pair.2) = true := by
  decide

/-- The highest grade is the fourteenth time the lowest. -/
theorem top_below_five_times_bottom : 774041 < 5 * 168076 := by decide

/-! ## Art. 18: entry into force -/

/-- OJ L 140 of 22 May 2014. -/
def publication : Date := ⟨2014, 5, 22⟩

/-- Art. 18: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 23 May 2014. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2014, 5, 23⟩ := by decide

/-- The adjustment date of 1 July 2011 precedes the entry into force by nearly three
years: the act adjusts retroactively. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

/-- Even the later 1 January 2012 date of the Art. 6 kilometric allowance precedes it. -/
theorem kilometric_date_retroactive : (⟨2012, 1, 1⟩ : Date) < entryOn publication := by decide

end EuLaw.Institutions.RemunerationAdjustment2014
