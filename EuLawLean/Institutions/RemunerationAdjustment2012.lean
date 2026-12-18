import EuLawLean.Institutions.OfficialJournal

/-!
# Adjustment of remuneration and pensions from 1 July 2012:
Regulation (EU) No 423/2014

Source: Regulation (EU) No 423/2014 of the European Parliament and of the Council of
16 April 2014 adjusting with effect from 1 July 2012 the remuneration and pensions of
officials and other servants of the European Union and the correction coefficients applied
thereto, OJ L 129, 30.4.2014, p. 12, ELI <http://data.europa.eu/eli/reg/2014/423/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the reference date in Art. 63 of the Staff Regulations is replaced, 1 July 2011
  by 1 July 2012.
* Art. 2: the table of basic monthly salaries of Art. 66 (placeholder, not modelled).
* Art. 3: the correction coefficients per country (table, recorded but not modelled).
* Art. 4: parental leave allowance EUR 919,02, EUR 1225,36 for single parents.
* Art. 5: household allowance EUR 171,88, dependent child EUR 375,59, education
  EUR 254,83 and EUR 91,75, expatriation minimum EUR 509,43 and EUR 366,22.
* Art. 7: daily subsistence allowance, EUR 39,48 with the household allowance and
  EUR 31,83 without.
* Art. 8: installation allowance lower limit for other servants, EUR 1 123,91 with the
  household allowance and EUR 668,27 without.
* Art. 9: unemployment allowance limits, EUR 1 347,89 to EUR 2 695,79.
* Art. 6: the kilometric allowance bands (0 up to 200 km, 0,3820 from 201, 0,6367 from
  1001, 0,3820 from 2001, 0,1272 from 3001, 0,0614 from 4001, 0 over 10 000) and the train
  supplements, EUR 191,00 from 725 km and EUR 381,96 above 1 450 km.
* Art. 11 and Art. 12: unemployment allowance lower and upper limits.
* Art. 13: shiftwork allowances EUR 385,23, EUR 581,45, EUR 635,74 and EUR 866,72.
* Art. 14: coefficient 5,5609 for the tax amounts of Regulation 260/68.
* Art. 16: fixed allowances, EUR 132,89 for Grades C4 or C5 against EUR 203,76 for
  Grades C1, C2 or C3.
* Art. 18: entry into force on the day following publication, 1 May 2014.

Assumptions: amounts in cents. Not modelled: the salary tables of Arts. 2, 10, 15 and 17
and the correction-coefficient table of Art. 3, which keep the act partial.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2012

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Two amounts are ordered when the lower is strictly below the upper. -/
def orderedLimits (lower upper : Nat) : Bool :=
  lower < upper

/-- The adjustment date, 1 July 2012 (Arts. 1 and 2). -/
def adjustmentDate : Date := ⟨2012, 7, 1⟩

/-- The replaced reference date, 1 July 2011 (Art. 1). -/
def replacedDate : Date := ⟨2011, 7, 1⟩

/-- Art. 1 replaces an earlier date by a later one. -/
theorem replacement_later : replacedDate.toDays < adjustmentDate.toDays := by decide

/-- The 2012 adjustment, 0,8 %, in basis points (recital 4). -/
def adjustment2012Bp : Nat := 80

/-- The 2011 adjustment, 0 %. -/
def adjustment2011Bp : Nat := 0

/-- The 2012 adjustment is the larger. -/
theorem adjustment_2012_larger : adjustment2011Bp < adjustment2012Bp := by decide

/-! ## Allowances (Arts. 4 and 5) -/

/-- Art. 4: parental leave allowance, in cents. -/
def parentalLeaveCents : Nat := 91902

/-- For single parents. -/
def parentalLeaveSingleCents : Nat := 122536

/-- A single parent receives more. -/
theorem single_parent_higher : parentalLeaveCents < parentalLeaveSingleCents := by decide

/-- Art. 5: the two education allowance amounts, in cents. -/
def educationCents : Nat := 25483

/-- The second paragraph's amount. -/
def educationSecondCents : Nat := 9175

/-- The first is the larger. -/
theorem education_ordering : educationSecondCents < educationCents := by decide

/-- Art. 5: the expatriation minimum, in cents. -/
def expatriationMinimumCents : Nat := 50943

/-- The other servants' expatriation allowance. -/
def expatriationOtherCents : Nat := 36622

/-- Officials' minimum is higher. -/
theorem expatriation_ordering : expatriationOtherCents < expatriationMinimumCents := by decide

/-! ## Subsistence, installation and unemployment (Arts. 7 to 9) -/

/-- Art. 7: daily subsistence allowance with the household allowance, in cents. -/
def subsistenceWithHouseholdCents : Nat := 3948

/-- Without it. -/
def subsistenceWithoutHouseholdCents : Nat := 3183

/-- The household allowance gives the higher amount. -/
theorem subsistence_ordering :
    subsistenceWithoutHouseholdCents < subsistenceWithHouseholdCents := by decide

/-- Art. 8: installation allowance lower limit with the household allowance, in cents. -/
def installationWithHouseholdCents : Nat := 112391

/-- Without it. -/
def installationWithoutHouseholdCents : Nat := 66827

/-- Again the household allowance gives more. -/
theorem installation_ordering :
    installationWithoutHouseholdCents < installationWithHouseholdCents := by decide

/-- Art. 9: the lower and upper limits of the unemployment allowance, in cents. -/
theorem unemployment_limits : orderedLimits 134789 269579 = true := by decide

/-! ## Kilometric allowance (Art. 6) -/

/-- Art. 6: the rate per kilometre band, in ten-thousandths of a euro. -/
def kmRate (km : Nat) : Nat :=
  if km ≤ 200 then 0
  else if km ≤ 1000 then 3820
  else if km ≤ 2000 then 6367
  else if km ≤ 3000 then 3820
  else if km ≤ 4000 then 1272
  else if km ≤ 10000 then 614
  else 0

/-- Up to 200 km nothing. -/
theorem km_200 : kmRate 200 = 0 := by decide

/-- From 201 km, 0,3820. -/
theorem km_201 : kmRate 201 = 3820 := by decide

/-- The highest band rate is between 1001 and 2000 km. -/
theorem km_1001 : kmRate 1001 = 6367 := by decide

/-- At 2000 still. -/
theorem km_2000 : kmRate 2000 = 6367 := by decide

/-- At 2001 the rate drops. -/
theorem km_2001 : kmRate 2001 = 3820 := by decide

/-- Over 10 000 km nothing. -/
theorem km_over : kmRate 10001 = 0 := by decide

/-- The train supplement, in cents: none below 725 km, EUR 191,00 up to 1 450 km,
    EUR 381,96 above. -/
def trainSupplementCents (km : Nat) : Nat :=
  if km > 1450 then 38196 else if 725 ≤ km then 19100 else 0

/-- Just below 725 km, nothing. -/
theorem train_724 : trainSupplementCents 724 = 0 := by decide

/-- At 725 km, EUR 191,00. -/
theorem train_725 : trainSupplementCents 725 = 19100 := by decide

/-- At 1 450 km, still EUR 191,00. -/
theorem train_1450 : trainSupplementCents 1450 = 19100 := by decide

/-- Above 1 450 km, EUR 381,96. -/
theorem train_1451 : trainSupplementCents 1451 = 38196 := by decide

/-! ## Unemployment limits (Arts. 11 and 12) -/

/-- Art. 11: 1 010,92 against 2 021,83. -/
theorem limits_11 : orderedLimits 101092 202183 = true := by decide

/-- Art. 12: 889,39 against 2 092,68. -/
theorem limits_12 : orderedLimits 88939 209268 = true := by decide

/-- The same limit is not ordered. -/
theorem not_ordered : orderedLimits 100 100 = false := by decide

/-! ## Shiftwork allowances (Art. 13) -/

/-- The four allowances, in cents. -/
def shiftworkCents : List Nat := [38523, 58145, 63574, 86672]

/-- Four of them. -/
theorem shiftwork_count : shiftworkCents.length = 4 := rfl

/-- The largest is the last, 866,72. -/
theorem shiftwork_max : shiftworkCents.foldl max 0 = 86672 := by decide

/-! ## Coefficient and fixed allowances (Arts. 14 and 16) -/

/-- Art. 14: the coefficient for the tax amounts, in ten-thousandths. -/
def taxCoefficient : Nat := 55609

/-- It is between 5 and 6.
    -/
theorem coefficient_range : 50000 < taxCoefficient ∧ taxCoefficient < 60000 := by decide

/-- Art. 16: the fixed allowance of the lower grades, in cents. -/
def fixedLowerGradesCents : Nat := 13289

/-- Of the higher ones. -/
def fixedHigherGradesCents : Nat := 20376

/-- The C1 to C3 allowance is the higher one.
    -/
theorem higher_grades_more : fixedLowerGradesCents < fixedHigherGradesCents := by decide

/-! ## Entry into force (Art. 18) -/

/-- Published on 30 April 2014 (OJ L 129). -/
def publishedOn : Date := ⟨2014, 4, 30⟩

/-- Art. 18: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 1 May 2014. -/
theorem inForceOn_eq : inForceOn = ⟨2014, 5, 1⟩ := by decide

/-- The adjustment of 1 July 2012 is retroactive, nearly two years before the entry into
    force. -/
theorem retroactive : adjustmentDate.toDays < inForceOn.toDays := by decide

/-- By more than 600 days. -/
theorem retroactive_span : 600 < inForceOn.toDays - adjustmentDate.toDays := by decide

end EuLaw.Institutions.RemunerationAdjustment2012
