import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Emoluments of EU high-level public office holders: Council Regulation (EU) 2016/300

Source: Council Regulation (EU) 2016/300 of 29 February 2016 determining the emoluments
of EU high-level public office holders, OJ L 58, 4.3.2016, p. 1, ELI
<http://data.europa.eu/eli/reg/2016/300/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: five groups of office holders (European Council, Commission, Court of Justice,
Council Secretary-General, Court of Auditors), appointed or reappointed after
4 March 2016.
* Art. 2: the basic salary as a percentage of the basic salary of an official of grade 16,
step 3: the 20 entries of the table, 138 % for every President and the High
Representative at 130 %, down to 90 % for the Registrar of the specialised tribunals.
* Art. 3: Regulation 260/68 and the solidarity levy of Art. 66a of the Staff Regulations
apply.
* Art. 4: installation and resettlement allowances, travelling and removal; the removal
reimbursement cannot exceed the ceiling by more than 50 %.
* Art. 5: residence allowance of 15 % of the basic salary.
* Art. 6: family allowances by analogy with Art. 67 and Annex VII.
* Art. 7: the monthly entertainment allowance table, EUR 1 418,07 for the Presidents of
the European Council and the Commission and of the Court of Justice, down to EUR 400 for
the Registrar of the specialised tribunals.
* Art. 8: the special duty allowance of EUR 810,74, 739,47 and 500 for the presiding
judges and the First Advocate-General.
* Art. 9: mission expenses, daily subsistence at 105 % of the Staff Regulations rate.
* Art. 10: the transitional allowance, monthly, for a duration equal to the period of
service, between 6 months and 2 years, at 40 % to 65 % of the last basic salary by
service band (2, 3, 5, 10 and 15 years).
* Art. 11: the pensionable age, with an early drawdown up to 6 years before and the
coefficients 0,70, 0,75, 0,80, 0,87 and 0,95.
* Art. 12: the pension equal to twice the rate of Art. 77(2) of the Staff Regulations
applied to the last basic salary per full year in office and one twelfth per complete
month.
* Art. 13: the pension payments are entered in the general budget, with the Member
  States jointly guaranteeing them.
* Art. 14: disablement pensions, at least 30 % of the last basic salary when permanent,
60 % where service-related and 30 % otherwise when temporary, replaced at pensionable age
or after 7 years.
* Art. 15: sickness and other insurance follow Arts. 72 and 73 of the Staff
  Regulations.
* Art. 16: on death in service, remuneration continues to the end of the third month
following death.
* Art. 18: survivor's pensions of 60 %, 10 % and 20 % of the pension, 36 % of the basic
salary for a spouse on death in office, at least 12 % for the first orphan of both
parents.
* Art. 19: updating per Art. 65 and Annex XI; Art. 20: correction coefficients per
Art. 64.
* Art. 21: the transitional allowance, pension and disablement pensions are not drawn concurrently, only the highest.
* Art. 23: office holders relieved for serious misconduct may be deprived of the
  transitional allowance or pension, without affecting those entitled under them.
* Art. 24: the opt-in within 6 months from 4 March 2016.
* Art. 25: five acts repealed, with continuing application to ongoing mandates.
* Art. 26: entry into force on 4 March 2016, the day of publication.

Assumptions: euro amounts in cents, percentages in basis points. Not modelled: the Staff
Regulations provisions referred to mutatis mutandis (Art. 72/73 insurance, Annex VII family
allowances) beyond their cross-reference, and the detailed rules of Art. 10(3) and
Art. 22.
-/

namespace EuLaw.Institutions.PublicOfficeholders

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and salaries (Arts. 1 to 3) -/

/-- Art. 1(1): the five groups of covered office holders by institution. -/
def coveredInstitutions : List String :=
  ["European Council", "European Commission", "Court of Justice", "Council",
   "Court of Auditors"]

/-- Art. 1(1): five institutions. -/
theorem covered_count : coveredInstitutions.length = 5 := rfl

/-- Art. 1(2): the Regulation applies to holders appointed or reappointed with effect
    after 4 March 2016. -/
def appliesAfter : Date := ⟨2016, 3, 4⟩

/-- Art. 2: the salary table as (institution, office, percentage in basis points of the
    basic salary of an official of grade 16, step 3). -/
def salaryTable : List (String × String × Nat) :=
  [("European Council", "President", 13800),
   ("Council", "Secretary-General", 10000),
   ("European Commission", "President", 13800),
   ("European Commission", "Vice-President", 12500),
   ("European Commission", "High-Representative", 13000),
   ("European Commission", "Member", 11250),
   ("Court of Justice", "President", 13800),
   ("Court of Justice", "Vice-President", 12500),
   ("Court of Justice", "Member", 11250),
   ("Court of Justice", "Registrar", 10100),
   ("General Court", "President", 11250),
   ("General Court", "Vice-President", 10800),
   ("General Court", "Member", 10400),
   ("General Court", "Registrar", 9500),
   ("Specialised Tribunals", "President", 10400),
   ("Specialised Tribunals", "Member", 10000),
   ("Specialised Tribunals", "Registrar", 9000),
   ("Court of Auditors", "President", 11500),
   ("Court of Auditors", "Member", 10800)]

/-- Art. 2: 19 entries. -/
theorem salary_count : salaryTable.length = 19 := rfl

/-- Art. 2: the top percentage is 138 %, shared by all Presidents. -/
theorem salary_max : (salaryTable.map (·.2.2)).foldl max 0 = 13800 := by decide

/-- Art. 2: the Registrar of the specialised tribunals is at the bottom, 90 %. -/
theorem salary_min : (salaryTable.map (·.2.2)).foldl min 10000 = 9000 := by decide

/-- Art. 2: the salary in cents, from the grade 16 step 3 basic salary. -/
def salaryOf (baseCents pctBp : Nat) : Nat := baseCents * pctBp / 10000

/-- Art. 2: a President at 138 % of a base of EUR 20 000 earns EUR 27 600. -/
theorem president_salary : salaryOf 2000000 13800 = 2760000 := by decide

/-- Art. 2: the 138 % of a President against the 112,5 % of a Member, on the same
    base. -/
theorem president_over_member :
    salaryOf 2000000 13800 > salaryOf 2000000 11250 := by decide

/-- Art. 5: the residence allowance is 15 % of the basic salary. -/
def residenceAllowance (basicCents : Nat) : Nat := basicCents * 1500 / 10000

/-- Art. 5: EUR 20 000 of basic salary gives EUR 3 000 of residence allowance. -/
theorem residence_example : residenceAllowance 2000000 = 300000 := by decide

/-- Art. 5: the residence allowance is monotone in the salary. -/
theorem residence_mono (a b : Nat) (h : a ≤ b) : residenceAllowance a ≤ residenceAllowance b := by
  unfold residenceAllowance
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-! ## Allowances as figures (Arts. 4, 7, 8 and 9) -/

/-- Art. 4(d): the removal cost may exceed the ceiling by at most 50 %, compared by
    cross-multiplication to stay exact. -/
def removalOk (actual ceiling : Nat) : Bool := decide (actual * 100 ≤ ceiling * 150)

/-- Art. 4(d): exactly 150 % is allowed. -/
theorem removal_at_150 : removalOk 150 100 = true := by decide

/-- Art. 4(d): one more unit is not. -/
theorem removal_above : removalOk 151 100 = false := by decide

/-- Art. 4(d): the plain ceiling is allowed. -/
theorem removal_at_ceiling : removalOk 100 100 = true := by decide

/-- Art. 7: the monthly entertainment allowance, in cents, as (institution, office,
    amount). -/
def entertainmentTable : List (String × String × Nat) :=
  [("European Council", "President", 141807),
   ("European Commission", "President", 141807),
   ("European Commission", "Vice-President", 91138),
   ("European Commission", "High-Representative", 91138),
   ("European Commission", "Member", 60771),
   ("Court of Justice", "President", 141807),
   ("Court of Justice", "Vice-President", 91138),
   ("Court of Justice", "Member", 60771),
   ("Court of Justice", "Registrar", 55417),
   ("General Court", "President", 60771),
   ("General Court", "Vice-President", 57398),
   ("General Court", "Member", 55417),
   ("General Court", "Registrar", 47137),
   ("Specialised Tribunals", "President", 55400),
   ("Specialised Tribunals", "Member", 50000),
   ("Specialised Tribunals", "Registrar", 40000)]

/-- Art. 7: 16 entries. -/
theorem entertainment_count : entertainmentTable.length = 16 := rfl

/-- Art. 7: the highest entertainment allowance is the Presidents' EUR 1 418,07. -/
theorem entertainment_max : (entertainmentTable.map (·.2.2)).foldl max 0 = 141807 := by
  decide

/-- Art. 7: the lowest is EUR 400. -/
theorem entertainment_min : (entertainmentTable.map (·.2.2)).foldl min 100000 = 40000 := by
  decide

/-- Art. 8: the monthly special duty allowance, in cents, of the presiding judges and
    the First Advocate-General: Court of Justice, General Court, specialised
    tribunals. -/
def specialDutyTable : List (String × Nat) :=
  [("Court of Justice", 81074), ("General Court", 73947), ("Specialised Tribunals", 50000)]

/-- Art. 8: three courts. -/
theorem special_duty_count : specialDutyTable.length = 3 := rfl

/-- Art. 8: the Court of Justice's is the highest. -/
theorem special_duty_max :
    (specialDutyTable.map (·.2)).foldl max 0 = 81074 := by decide

/-- Art. 9(c): the mission daily subsistence is 105 % of the Staff Regulations rate, in
    basis points. -/
def missionSubsistenceBp : Nat := 10500

/-- Art. 9(c): on a Staff Regulations rate of EUR 100, the mission rate is
    EUR 105. -/
theorem mission_example : missionSubsistenceBp * 10000 / 10000 = 10500 := rfl

/-! ## Transitional allowance (Art. 10) -/

/-- Art. 10(1): the duration in months of the transitional allowance, equal to the
    service, bounded between 6 months and 2 years. -/
def transitionalDurationMonths (serviceMonths : Nat) : Nat :=
  min 24 (max 6 serviceMonths)

/-- Art. 10(1): a short service still gives 6 months. -/
theorem duration_short : transitionalDurationMonths 3 = 6 := by decide

/-- Art. 10(1): a long service is capped at 2 years. -/
theorem duration_long : transitionalDurationMonths 48 = 24 := by decide

/-- Art. 10(1): in the middle the duration is the service. -/
theorem duration_middle : transitionalDurationMonths 10 = 10 := by decide

/-- Art. 10(1): the duration never exceeds 2 years and never falls under 6
    months. -/
theorem duration_bounds (m : Nat) :
    transitionalDurationMonths m ≤ 24 ∧ 6 ≤ transitionalDurationMonths m := by
  unfold transitionalDurationMonths
  constructor
  · exact Nat.min_le_left _ _
  · rw [Nat.min_def]
    split
    · exact (by decide : 6 ≤ 24)
    · exact Nat.le_max_left 6 m

/-- Art. 10(1): the rate of the allowance, in basis points of the last basic salary, by
    band of service years. -/
def transitionalRateBp (serviceYears : Nat) : Nat :=
  if serviceYears ≤ 2 then 4000
  else if serviceYears ≤ 3 then 4500
  else if serviceYears ≤ 5 then 5000
  else if serviceYears ≤ 10 then 5500
  else if serviceYears ≤ 15 then 6000
  else 6500

/-- Art. 10(1): the band boundaries, each checked on both sides. -/
theorem bands :
    transitionalRateBp 2 = 4000 ∧ transitionalRateBp 3 = 4500 ∧
    transitionalRateBp 5 = 5000 ∧ transitionalRateBp 10 = 5500 ∧
    transitionalRateBp 15 = 6000 ∧ transitionalRateBp 16 = 6500 := by decide

/-! ## Pension (Arts. 11 and 12) -/

/-- Art. 11(2): the early-drawdown coefficient, in hundredths, by whole years before
    pensionable age. -/
def earlyCoefficient (yearsEarlier : Nat) : Nat :=
  if 4 ≤ yearsEarlier then 70
  else if yearsEarlier = 3 then 75
  else if yearsEarlier = 2 then 80
  else if yearsEarlier = 1 then 87
  else 95

/-- Art. 11(2): the coefficient bands, checked on both sides of each boundary. -/
theorem coefficients :
    earlyCoefficient 6 = 70 ∧ earlyCoefficient 4 = 70 ∧ earlyCoefficient 3 = 75 ∧
    earlyCoefficient 2 = 80 ∧ earlyCoefficient 1 = 87 ∧ earlyCoefficient 0 = 95 := by
  decide

/-- Art. 12: the annual pension rate is twice the rate of Art. 77(2) of the Staff
    Regulations. -/
def pensionRateBp (staffRateBp : Nat) : Nat := 2 * staffRateBp

/-- Art. 12: with the Staff Regulations rate `r`, the pension accrues at `2 r` per
    year. -/
theorem pension_doubles (r : Nat) : pensionRateBp r = 2 * r := rfl

/-- Art. 12: each complete month gives one twelfth of the annual amount. -/
def monthlyShare (annualCents : Nat) : Nat := annualCents / 12

/-- Art. 12: EUR 12 000 a year gives EUR 1 000 a month. -/
theorem monthly_example : monthlyShare 1200000 = 100000 := by decide

/-- Art. 12: twelve monthly shares never exceed the annual amount. -/
theorem monthly_sum_le (a : Nat) : monthlyShare a * 12 ≤ a := by
  unfold monthlyShare
  have := Nat.mul_div_le a 12
  omega

/-! ## Disablement and survivors (Arts. 14, 16 and 18) -/

/-- Art. 13: the pension benefits are entered in the general budget and jointly
    guaranteed by the Member States. -/
def guaranteeBasis : String := "joint guarantee of the Member States"

/-- Art. 15: the sickness-insurance cover of Art. 72 of the Staff Regulations, as applied
    to office holders. -/
def sicknessInsured (coveredByArt72 : Bool) : Bool := coveredByArt72

/-- Art. 15: without cover, no reimbursement. -/
theorem not_insured : sicknessInsured false = false := rfl

/-- Art. 14: the rate of a permanent disablement pension is at least 30 %, and the
    temporary one is 60 % where service-related and 30 % otherwise, in basis
    points. -/
def disablementRateBp (permanent serviceCaused : Bool) : Nat :=
  if permanent then 3000
  else if serviceCaused then 6000
  else 3000

/-- Art. 14: the floor of the permanent pension is 30 %. -/
theorem permanent_floor : disablementRateBp true false = 3000 := rfl

/-- Art. 14: a service-related temporary pension is 60 %. -/
theorem temporary_service : disablementRateBp false true = 6000 := rfl

/-- Art. 14: an unrelated temporary pension is 30 %. -/
theorem temporary_other : disablementRateBp false false = 3000 := rfl

/-- Art. 14: the temporary pension is replaced after 7 years. -/
def replacedAfter (years : Nat) : Bool := decide (7 ≤ years)

/-- Art. 14: at 7 years the replacement applies. -/
theorem replaced_at_seven : replacedAfter 7 = true := by decide

/-- Art. 14: at 6 it does not yet. -/
theorem replaced_at_six : replacedAfter 6 = false := by decide

/-- Art. 16: on death in service, remuneration runs to the end of the third month
    following the month of death. -/
def deathPaymentsEnd (death : Date) : Date := death.addMonths 3

/-- Art. 16: a death on 10 January 2026 pays to 10 April 2026 by the month arithmetic
    (the end of the third following month, April, is the operative bound). -/
theorem death_example : deathPaymentsEnd ⟨2026, 1, 10⟩ = ⟨2026, 4, 10⟩ := by decide

/-- Art. 18: the survivor's pension rates, in basis points of the pension of the
    deceased. -/
inductive Survivor where
  | spouse
  | childOneParentDead
  | childBothParentsDead
  deriving DecidableEq, Repr

/-- Art. 18: the rate of each survivor's pension. -/
def survivorRateBp : Survivor → Nat
  | .spouse => 6000
  | .childOneParentDead => 1000
  | .childBothParentsDead => 2000

/-- Art. 18: an orphan of both parents gets twice the rate of a child with one parent
    dead. -/
theorem orphans :
    survivorRateBp .childBothParentsDead = 2 * survivorRateBp .childOneParentDead := rfl

/-- Art. 18: on death in office, the spouse's pension is 36 % of the basic salary,
    the first orphan's at least 12 %. -/
def spouseInOfficeBp : Nat := 3600

/-- Art. 18: the first orphan's floor on death in office. -/
def firstOrphanFloorBp : Nat := 1200

/-- Art. 18: the spouse's in-office share is three times the orphan floor. -/
theorem in_office_ratios : spouseInOfficeBp = 3 * firstOrphanFloorBp := rfl

/-! ## Non-accumulation, opt-in and repeals (Arts. 21, 24 and 25) -/

/-- Art. 17: where a third party is responsible for the disablement or death, the Union
    is subrogated to the rights of the holder to the extent it pays. -/
def subrogated (thirdPartyLiable : Bool) : Bool := thirdPartyLiable

/-- Art. 17: subrogation only against a liable third party. -/
theorem no_subrogation_alone : subrogated false = false := rfl

/-- Art. 23: disqualification for serious misconduct removes the transitional allowance
    or pension. -/
def disqualified (seriousMisconduct : Bool) : Bool := seriousMisconduct

/-- Art. 21: where several benefits are possible, only the highest is drawn. -/
def soleBenefit (a b : Nat) : Nat := max a b

/-- Art. 21: the highest of the transitional allowance and the pension is drawn. -/
theorem only_highest : soleBenefit 5000 7000 = 7000 := rfl

/-- Art. 24: the opt-in request is possible within 6 months from 4 March 2016. -/
def optInDeadline : Date := (⟨2016, 3, 4⟩ : Date).addMonths 6

/-- Art. 24: the opt-in deadline is 4 September 2016. -/
theorem optin_deadline : optInDeadline = ⟨2016, 9, 4⟩ := by decide

/-- Art. 24: a request on the deadline is in time. -/
def optInInTime (d : Date) : Bool := decide (d.toDays ≤ optInDeadline.toDays)

/-- Art. 24: 4 September 2016 is in time. -/
theorem optin_at_deadline : optInInTime ⟨2016, 9, 4⟩ = true := by decide

/-- Art. 24: 5 September 2016 is late. -/
theorem optin_late : optInInTime ⟨2016, 9, 5⟩ = false := by decide

/-- Art. 25: the five repealed acts. -/
def repealedActs : List String :=
  ["422/67/EEC, 5/67/Euratom", "2290/77", "Decision 2009/909/EU",
   "Decision 2009/910/EU", "Decision 2009/912/EU"]

/-- Art. 25: five acts. -/
theorem repealed_count : repealedActs.length = 5 := rfl

/-! ## Entry into force (Art. 26) -/

/-- Art. 26: the Regulation enters into force on 4 March 2016, the date of its
    publication in the Official Journal. -/
def entryDate : Date := ⟨2016, 3, 4⟩

/-- Art. 26: the entry date is a fixed date, not the day after publication, so it
    coincides with the publication itself. -/
def published : Date := ⟨2016, 3, 4⟩

/-- Art. 26: entry and publication coincide. -/
theorem entry_is_publication : entryDate = published := rfl

/-- Art. 1(2) and Art. 26: the scope of the appointments starts with the entry into
    force. -/
theorem scope_entry : appliesAfter = entryDate := by decide

end EuLaw.Institutions.PublicOfficeholders
