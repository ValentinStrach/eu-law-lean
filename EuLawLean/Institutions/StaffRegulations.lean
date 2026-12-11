import EuLawLean.Time.Reg1182_71

/-!
# Staff Regulations of Officials of the European Union (Regulation No 259/68): core rules

Source: Regulation (EEC, Euratom, ECSC) No 259/68 of the Council of 29 February 1968 (OJ L 56,
4.3.1968, p. 1, ELI <http://data.europa.eu/eli/reg/1968/259(1)/oj>), whose Art. 1 lays down the
Staff Regulations of Officials. EUR-Lex consolidates the Staff Regulations, with the Conditions of
Employment of Other Servants (CEOS), under Regulation No 31 (EEC), 11 (EAEC) (ELI
<http://data.europa.eu/eli/reg/1962/31(1)/oj>): the text used is the consolidated version
01962R0031-20260101, retrieved from CELLAR on 11 December 2026. It includes the 2014 reform by Regulation (EU,
Euratom) No 1023/2013 (M131), Delegated Regulations 2025/101 (M160) and 2025/693 (M162), and the
2025 annual update of remuneration and pensions (C/2025/6564, OJ C 11.12.2025, M163) with effect
from 1 July 2025. The article list of this module is the Staff Regulations proper (Arts. 1 to 113
of that consolidated text, 138 articles in force), not the CEOS and not the eleven articles of
Regulation 259/68 itself.

## Figures

The basic monthly salaries of Art. 66 are those of the table "1.7.2025" inserted by the 2025
annual update (M163), in euro cents. The CELLAR list of consolidated versions ends with
1 January 2026; any later update of remuneration under Art. 65 and Annex XI (published each year
in the C series) is not in that text and is not modelled: it changes the table, not the rules
below. CELLAR records no amending act of Regulation No 31 or of Regulation 259/68 after that
version (checked on 11 December 2026).

## Modelled

* Art. 5(1), (2): function groups AD (grades 5 to 16, twelve grades), AST (grades 1 to 11,
  eleven grades) and AST/SC (grades 1 to 6, six grades); Art. 5(3): minimum qualifications.
* Art. 66: basic salary table (AD/AST grades 1 to 16, five steps, three in grade 16; AST/SC
  grades 1 to 6, five steps); Annex VIII Art. 6: the minimum subsistence figure (AST 1 step 1).
* Art. 34: nine-month probation, extension for absences of at least one month, 15-month ceiling,
  report and comment deadlines, dismissal compensation.
* Art. 44: step advancement after two years (blocked by an unsatisfactory report), at the latest
  after four years unless Art. 51(1) applies, and the step on appointment as manager.
* Art. 45(1), (2): promotion to the next grade of the same function group after at least two
  years in grade, third language before the first promotion; a career lower bound.
* Art. 52: retirement at the end of the month of the 66th birthday, on request from pensionable
  age or from 58, extension to 67 or exceptionally 70 by one-year authorisations.
* Arts. 57 and 58 with Annex V Arts. 1, 2, 4, 6 and 7: annual leave of 24 to 30 working days,
  leave in the year of entry or departure, carry-over of 12 days, compensation, special leave by
  event, home leave of two and a half days; maternity leave of 20 or 24 weeks.
* Art. 77 with Annex VIII Arts. 2, 5, 9 and Annex XIII Arts. 21 and 22: retirement pension
  (ten years' service, 1.80 % per year, 1.90 % or 2 % for earlier entrants, 70 % ceiling, floor
  of 4 % of the minimum subsistence figure per year), pensionable age 66 for entrants from
  1 January 2014 and automatic retirement at 65 for officials in service before that date
  (Annex XIII Art. 23(1)), increase after pensionable age (1.5 % a year, 2.5 % under Annex XIII
  Art. 22(2)), reduction for early payment (entrants from 2014).
* Arts. 90 and 91: request, complaint, four-month reply period and implied rejection, three-month
  periods for the complaint and the appeal, fresh period after a late express rejection, and the
  immediate appeal with interim measures (Art. 91(4)). Periods are computed under Regulation
  1182/71. Since 1 September 2016 the General Court hears these actions (Regulation 2016/1192
  transferred the jurisdiction of the Civil Service Tribunal); the ten-day extension on account
  of distance of the Rules of Procedure of the General Court is not modelled.

## Assumptions

* Art. 57: the age and grade additions to the 24 days are not in the Staff Regulations but in
  the common rules adopted under the first paragraph; only the bounds 24 to 30 are modelled.
* Art. 34(1) "continuous period of at least one month": an absence from day `a` to day `b`
  (both included) lasts at least one month when `b + 1` is not before the same date one month
  after `a`; the extension equals the number of days of absence.
* Art. 34(4): "more than one year's service" is a dismissal after the first anniversary of entry;
  "at least six months" is a dismissal on or after the date six months after entry.
* Art. 58: "premature birth" (before the end of the 34th week of pregnancy) is a birth after
  fewer than 34 completed weeks. The leave lasts 20 or 24 weeks from its start and in any case
  until 14 weeks after the confinement (so a late birth lengthens it).
* Art. 77: pensionable service counts in complete months (Annex VIII Art. 2: a month is one
  twelfth of a year); the accrual rate in basis points is applied as `rate * months / 12`,
  rounded down, and capped at 70 % (Annex VIII Art. 2, second paragraph). Amounts are rounded
  down to the cent. The floor of the fourth paragraph (4 % of the minimum subsistence figure per
  year) is applied first and the 70 % ceiling of the second paragraph last: the ceiling is
  called "maximum retirement pension". `floor_can_exceed_cap` shows that the other order would
  pay more than 70 % to low grades with long service.
* Art. 52(b) and Annex VIII Art. 9: the "requirements for immediate payment of a pension" are
  read as age 58 and entitlement to a retirement pension under Art. 77 (ten years' service).
* Annex XIII Art. 22: for officials in service before 1 January 2014 the pensionable age (60 to
  65 by age and service on 1 May 2014) is an input; its table is not modelled, nor are the
  halved early reduction between 60 and that age (Art. 22(3)), the 5 % minimum increase of
  Art. 22(2), second subparagraph, and the spent early-retirement ages of Art. 23(2), (3).
* Annex XIII Art. 23(1) changes only the automatic retirement age (65): the extension to 67 or
  exceptionally 70 of Art. 52, second paragraph, is read as open to every cohort.
* Arts. 90 and 91: the four-month and three-month periods run from the day of the event under
  Regulation 1182/71 Art. 3 (months, extension to the next working day). The complaint period
  after an implied rejection starts on the day the reply period expired (Art. 90(2), third
  indent), and the appeal period after an implied rejection of the complaint likewise.

Not modelled: Title I general provisions, Title II rights and obligations, recruitment
procedures (Arts. 27 to 33), administrative statuses (Arts. 35 to 43, 46 to 54 except Art. 52),
working conditions other than leave (Arts. 55 to 56c, 59 to 61), remuneration other than the
salary table (Arts. 62 to 76a: allowances, correction coefficients, Annex VII), social security
other than the retirement pension (Arts. 72 to 76a, 78 to 85a), discipline (Art. 86 and
Annex IX), Arts. 90a to 90c, 91a and Titles VIIIa to IX, the CEOS, Art. 45a certification and the
annual update method of Annex XI.
-/

namespace EuLaw.Institutions.StaffRegulations

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 5: function groups and grades -/

/-- Art. 5(1): the three function groups. -/
inductive FunctionGroup where
  /-- Administrators. -/
  | AD
  /-- Assistants. -/
  | AST
  /-- Secretaries and clerks (AST/SC). -/
  | ASTSC
  deriving DecidableEq, Repr

/-- Art. 5(2) and Art. 66: the lowest grade of a function group (AD 5, AST 1, AST/SC 1). -/
def FunctionGroup.minGrade : FunctionGroup → Nat
  | .AD => 5
  | .AST => 1
  | .ASTSC => 1

/-- Art. 5(2) and Art. 66: the highest grade of a function group (AD 16, AST 11, AST/SC 6). -/
def FunctionGroup.maxGrade : FunctionGroup → Nat
  | .AD => 16
  | .AST => 11
  | .ASTSC => 6

/-- Art. 5(2): the number of grades of a function group. -/
def FunctionGroup.gradeCount (f : FunctionGroup) : Nat := f.maxGrade - f.minGrade + 1

/-- Art. 5(2): AD has twelve grades, AST eleven and AST/SC six. -/
theorem gradeCount_eq :
    FunctionGroup.AD.gradeCount = 12 ∧ FunctionGroup.AST.gradeCount = 11 ∧
    FunctionGroup.ASTSC.gradeCount = 6 := by decide

/-- Art. 5(1), (2): a grade in a function group, e.g. AD 7 or AST/SC 2. -/
structure Grade where
  group : FunctionGroup
  grade : Nat
  deriving DecidableEq, Repr

/-- Art. 5(2): the grade exists in its function group. -/
def Grade.valid (g : Grade) : Bool := g.group.minGrade ≤ g.grade && g.grade ≤ g.group.maxGrade

/-- Art. 66: grade 16 has three steps, every other grade five. -/
def Grade.maxStep (g : Grade) : Nat := if g.grade = 16 then 3 else 5

/-- Art. 5(3): education and experience of a candidate. `universityYears` is the normal length
    of completed university studies attested by a diploma (0 if none); `equivalentTraining` is
    professional training or experience of an equivalent level, where justified in the interests
    of the service. -/
structure Qualifications where
  postSecondaryDiploma : Bool
  secondaryDiplomaGivingAccess : Bool
  experienceYears : Nat
  universityYears : Nat
  equivalentTraining : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3)(a) to (c): the minimum qualifications for appointment to a grade. -/
def meetsMinimum (g : Grade) (q : Qualifications) : Bool :=
  match g.group with
  | .AST | .ASTSC =>
    q.postSecondaryDiploma || (q.secondaryDiplomaGivingAccess && 3 ≤ q.experienceYears) ||
      q.equivalentTraining
  | .AD =>
    if g.grade ≤ 6 then 3 ≤ q.universityYears || q.equivalentTraining
    else 4 ≤ q.universityYears || (3 ≤ q.universityYears && 1 ≤ q.experienceYears) ||
      q.equivalentTraining

/-- Art. 5(3)(b), (c): whoever qualifies for AD 7 to 16 qualifies for AD 5 and 6. -/
theorem meetsMinimum_AD_mono (q : Qualifications) (a b : Nat) (ha : a ≤ 6) (hb : 6 < b)
    (h : meetsMinimum ⟨.AD, b⟩ q = true) : meetsMinimum ⟨.AD, a⟩ q = true := by
  have hb' : ¬ b ≤ 6 := by omega
  simp only [meetsMinimum, ha, hb', ite_true, ite_false] at h ⊢
  cases hq : q.equivalentTraining <;> simp [hq] at h ⊢ <;> omega

/-! ## Art. 66: basic monthly salaries (table 1.7.2025, euro cents) -/

/-- Art. 66, first table (1.7.2025, 2025 annual update): AD and AST grades 1 to 16, steps 1 to 5
    (grade 16: steps 1 to 3), in euro cents; row `g - 1` is grade `g`. -/
def adAstTable : List (List Nat) :=
  [ [375439, 391216, 407654, 419001, 424786],
    [424786, 442636, 461236, 474070, 480617],
    [480617, 500816, 521860, 536378, 543791],
    [543791, 566640, 590451, 606880, 615264],
    [615264, 641117, 668058, 686646, 696129],
    [696129, 725384, 755862, 776894, 787627],
    [787627, 820725, 855211, 879006, 891148],
    [891148, 928595, 967616, 994537, 1008277],
    [1008277, 1050646, 1094798, 1125254, 1140803],
    [1140803, 1188738, 1238692, 1273153, 1290741],
    [1290741, 1344979, 1401497, 1440491, 1460392],
    [1460392, 1521759, 1585708, 1629823, 1652341],
    [1652341, 1721774, 1794122, 1844042, 1869513],
    [1869513, 1948076, 2029936, 2086411, 2115238],
    [2115238, 2204125, 2296741, 2360642, 2393255],
    [2393255, 2493824, 2598617] ]

/-- Art. 66, second table (1.7.2025): AST/SC grades 1 to 6, steps 1 to 5, in euro cents. -/
def scTable : List (List Nat) :=
  [ [329194, 343028, 357443, 367385, 372460],
    [372460, 388114, 404424, 415673, 421415],
    [421415, 439123, 457579, 470306, 476806],
    [476806, 496840, 517720, 532123, 539473],
    [539473, 562143, 585849, 602063, 610381],
    [610381, 636031, 662758, 681193, 690606] ]

/-- Art. 66: the basic monthly salary of a grade and step, in cents (`none` if the grade or step
    does not exist). -/
def basicSalary (g : Grade) (step : Nat) : Option Nat :=
  if g.valid && 1 ≤ step && step ≤ g.maxStep then
    let table := if g.group = .ASTSC then scTable else adAstTable
    (table[g.grade - 1]?).bind (·[step - 1]?)
  else none

/-- Annex VIII Art. 6: the minimum subsistence figure is the basic salary of AST 1, step 1. -/
def minimumSubsistence : Nat := 375439

/-- Annex VIII Art. 6: the minimum subsistence figure matches the Art. 66 table. -/
theorem minimumSubsistence_eq : basicSalary ⟨.AST, 1⟩ 1 = some minimumSubsistence := by decide

/-- Helper for Art. 66: a list is strictly increasing. -/
def strictlyIncreasing : List Nat → Bool
  | a :: b :: t => a < b && strictlyIncreasing (b :: t)
  | _ => true

/-- Art. 66: within every grade, the salary rises strictly with the step. -/
theorem salary_rises_with_step :
    adAstTable.all strictlyIncreasing = true ∧ scTable.all strictlyIncreasing = true := by
  decide

/-- Art. 66: the last step of each grade equals the first step of the next grade (the tables
    overlap, so a promotion never lowers the salary of an official at the last step). -/
theorem last_step_eq_next_first :
    (adAstTable.zip adAstTable.tail).all (fun p => p.1.getLast? == p.2.head?) = true ∧
    (scTable.zip scTable.tail).all (fun p => p.1.getLast? == p.2.head?) = true := by
  decide

/-! ## Art. 34: probation -/

/-- Art. 34(1): the probationary period is nine months. -/
def probationMonths : Nat := 9

/-- Art. 34(1), second subparagraph: the probationary period never exceeds 15 months. -/
def maxProbationMonths : Nat := 15

/-- Art. 34(1), second subparagraph: an absence (sickness, maternity leave under Art. 58, or
    accident) from `a` to `b`, both included, lasts a continuous period of at least one month. -/
def absenceLongEnough (a b : Date) : Bool := (a.addMonths 1).toDays ≤ b.toDays + 1

/-- Art. 34(1), second subparagraph: the extension a long absence allows, its length in days. -/
def absenceExtension (a b : Date) : Nat :=
  if absenceLongEnough a b then b.toDays + 1 - a.toDays else 0

/-- Art. 34(1): the last day (day number) of probation whose first day is `start` (nine months:
    from 1 September to 31 May), extended by the absences listed (if the appointing authority so
    decides), never beyond 15 months. -/
def probationEnd (start : Date) (absences : List (Date × Date)) : Nat :=
  min ((start.addMonths probationMonths).toDays - 1 +
      (absences.map (fun p => absenceExtension p.1 p.2)).sum)
    ((start.addMonths maxProbationMonths).toDays - 1)

/-- Art. 34(1): the probationary period never ends after the 15-month ceiling. -/
theorem probationEnd_le_max (start : Date) (absences : List (Date × Date)) :
    probationEnd start absences ≤ (start.addMonths maxProbationMonths).toDays - 1 :=
  Nat.min_le_right _ _

/-- Art. 34(1): absences shorter than a month never extend probation. -/
theorem absenceExtension_short (a b : Date) (h : absenceLongEnough a b = false) :
    absenceExtension a b = 0 := by
  simp [absenceExtension, h]

/-- Helper for Art. 34(2), (3): the day number `n` working days after day `d` (Regulation
    1182/71 Art. 2(2)). -/
def workingDaysAfter (hol : List Date) : Nat → Nat → Nat
  | d, 0 => d
  | d, n + 1 => workingDaysAfter hol (nextWorkingDay hol (d + 1)) n

/-- Art. 34(2), (3): the probationer may comment in writing within eight working days of the
    communication of the report. -/
def commentsDeadline (hol : List Date) (communicated : Date) : Nat :=
  workingDaysAfter hol communicated.toDays 8

/-- Art. 34(2), (3): the appointing authority consults the Joint Reports Committee within three
    weeks of the transmission of the report. -/
def jointCommitteeDeadline (hol : List Date) (transmitted : Date) : Nat :=
  periodEnd hol transmitted (.weeks 3)

/-- Art. 34(3): the final report is made one month at the latest before the expiry of the
    probationary period ending on day `endDay`. -/
def finalReportInTime (report : Date) (endDay : Nat) : Bool :=
  (report.addMonths 1).toDays ≤ endDay

/-- Art. 34(2): dismissal before the end of probation is on one month's notice: the last day of
    service. -/
def earlyDismissalEffective (notified : Date) : Date := notified.addMonths 1

/-- Art. 34(4), (5): compensation of a dismissed probationer, in months of basic salary: three
    after more than one year's service, two after at least six months, one otherwise; none if
    he can forthwith resume employment elsewhere or if he resigned (Art. 34(5)). -/
def dismissalCompensationMonths (entry dismissal : Date) (resumesElsewhere resigned : Bool) :
    Nat :=
  if resigned || resumesElsewhere then 0
  else if (entry.addMonths 12).toDays < dismissal.toDays then 3
  else if (entry.addMonths 6).toDays ≤ dismissal.toDays then 2
  else 1

/-- Art. 34(4): the compensation is at most three months' basic salary. -/
theorem dismissalCompensation_le_three (e d : Date) (r s : Bool) :
    dismissalCompensationMonths e d r s ≤ 3 := by
  unfold dismissalCompensationMonths
  split
  · omega
  · split
    · omega
    · split <;> omega

/-! ## Art. 44: step advancement -/

/-- Art. 44, first paragraph: an official who has been `months` at his step advances to the next
    step after two years unless his last report (Art. 43) is unsatisfactory, and in any case
    after four years unless the procedure of Art. 51(1) (professional incompetence) is applied.
    No advancement beyond the last step of the grade (Art. 66). -/
def advancesStep (g : Grade) (step months : Nat) (unsatisfactory art51 : Bool) : Bool :=
  step < g.maxStep && ((24 ≤ months && !unsatisfactory) || (48 ≤ months && !art51))

/-- Art. 44: no step advancement before two years at the step. -/
theorem advancesStep_two_years (g : Grade) (step months : Nat) (u a : Bool)
    (h : advancesStep g step months u a = true) : 24 ≤ months := by
  simp only [advancesStep, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨_, ⟨h1, _⟩ | ⟨h1, _⟩⟩ <;> omega

/-- Art. 44: after four years the official advances even with an unsatisfactory report, unless
    Art. 51(1) is applied. -/
theorem advancesStep_four_years (g : Grade) (step months : Nat) (u : Bool)
    (hs : step < g.maxStep) (hm : 48 ≤ months) : advancesStep g step months u false = true := by
  simp [advancesStep, hs, hm]

/-- Art. 44: an unsatisfactory report blocks advancement between two and four years. -/
theorem advancesStep_unsatisfactory (g : Grade) (step months : Nat) (a : Bool)
    (hm : months < 48) : advancesStep g step months true a = false := by
  have h48 : ¬ 48 ≤ months := by omega
  simp [advancesStep, h48]

/-- Art. 44, second paragraph: outcome of an appointment as head of unit, director or
    director-general in the same grade. -/
inductive ManagerAppointment where
  /-- Retroactive advancement by one step. -/
  | nextStep (step : Nat)
  /-- Already at the last step: an increase equal to the gap between steps 1 and 2. -/
  | salaryIncrease
  /-- Performance not satisfactory during the first nine months: no advancement. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 44, second paragraph: a manager whose performance was satisfactory during the first
    nine months advances one step retroactively, or receives the first-to-second step increase
    if already at the last step. -/
def managerAppointment (g : Grade) (step : Nat) (satisfactoryNineMonths : Bool) :
    ManagerAppointment :=
  if !satisfactoryNineMonths then .none
  else if step < g.maxStep then .nextStep (step + 1)
  else .salaryIncrease

/-! ## Art. 45: promotion -/

/-- Art. 45(1): promotion is to the next higher grade in the same function group. -/
def Grade.next (g : Grade) : Option Grade :=
  if g.valid && g.grade < g.group.maxGrade then some { g with grade := g.grade + 1 } else none

/-- Art. 45(1), (2): an official is eligible for promotion when a higher grade exists in his
    function group, he has completed at least two years (24 months) in his grade, his post
    corresponds to a type of post for the next grade (Annex I, Section A), and, before his first
    promotion, he has shown the ability to work in a third language. The comparison of merits is
    the appointing authority's and is not modelled. -/
def promotionEligible (g : Grade) (monthsInGrade : Nat) (postForNextGrade firstPromotion
    thirdLanguage : Bool) : Bool :=
  g.next.isSome && 24 ≤ monthsInGrade && postForNextGrade && (!firstPromotion || thirdLanguage)

/-- Art. 45(1): no promotion before two years in grade. -/
theorem promotionEligible_two_years (g : Grade) (m : Nat) (p f t : Bool)
    (h : promotionEligible g m p f t = true) : 24 ≤ m := by
  simp only [promotionEligible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 45(1): promotion keeps the function group and raises the grade by one. -/
theorem next_same_group (g h : Grade) (hn : g.next = some h) :
    h.group = g.group ∧ h.grade = g.grade + 1 := by
  unfold Grade.next at hn
  split at hn
  · cases hn; exact ⟨rfl, rfl⟩
  · cases hn

/-- Art. 45(1): no promotion from the top grade of a function group (AD 16, AST 11, SC 6). -/
theorem no_next_at_top (f : FunctionGroup) : (Grade.mk f f.maxGrade).next = none := by
  cases f <;> decide

/-- Helper for Art. 45(1): every period spent in a grade before a promotion lasts two years. -/
def careerValid (monthsPerGrade : List Nat) : Bool := monthsPerGrade.all (24 ≤ ·)

/-- Art. 45(1): a career with `k` promotions lasts at least `24 * k` months. -/
theorem career_lower_bound : ∀ l : List Nat, careerValid l = true → 24 * l.length ≤ l.sum
  | [], _ => by simp
  | m :: l, h => by
    simp only [careerValid, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have ih := career_lower_bound l h.2
    simp only [List.length_cons, List.sum_cons]
    omega

/-- Art. 45(1) and Art. 5(2): going from AD 5 to AD 16 takes eleven promotions, so at least
    22 years (264 months). -/
theorem ad5_to_ad16 (l : List Nat) (hl : l.length = 16 - 5) (hv : careerValid l = true) :
    264 ≤ l.sum := by
  have := career_lower_bound l hv
  omega

/-! ## Art. 52 and Art. 77: retirement age -/

/-- Annex XIII Arts. 21 and 22: cohorts of officials by date of entry into the service. -/
inductive Cohort where
  /-- Entered before 1 May 2004. -/
  | before2004
  /-- Entered from 1 May 2004 to 31 December 2013. -/
  | from2004To2013
  /-- Entered from 1 January 2014. -/
  | from2014
  deriving DecidableEq, Repr

/-- Annex XIII Arts. 21 and 22: the cohort of an official from the date of entry. -/
def cohortOf (entry : Date) : Cohort :=
  if entry < ⟨2004, 5, 1⟩ then .before2004
  else if entry < ⟨2014, 1, 1⟩ then .from2004To2013
  else .from2014

/-- Art. 77, fifth paragraph: the pensionable age is 66; for officials in service before
    1 January 2014 it is given by Annex XIII Art. 22 (between 60 and 66), an input here. -/
def pensionableAge (c : Cohort) (transitionalAge : Nat) : Nat :=
  match c with
  | .from2014 => 66
  | _ => transitionalAge

/-- Art. 52, second paragraph: an extension of service beyond 66. -/
inductive Extension where
  /-- No extension: automatic retirement at 66 (Art. 52(a)). -/
  | none
  /-- At the official's request in the interests of the service, until 67. -/
  | until67
  /-- Exceptionally, until 70. -/
  | exceptional70
  deriving DecidableEq, Repr

/-- Art. 52 and Annex XIII Art. 23(1): the age at which the official is retired automatically:
    66, or 65 for officials in service before 1 January 2014, unless extended to 67 or 70. -/
def retirementAge (c : Cohort) : Extension → Nat
  | .none => if c = .from2014 then 66 else 65
  | .until67 => 67
  | .exceptional70 => 70

/-- Art. 52 and Annex XIII Art. 23(1): automatic retirement is between 65 and 70. -/
theorem retirementAge_bounds (c : Cohort) (e : Extension) :
    65 ≤ retirementAge c e ∧ retirementAge c e ≤ 70 := by
  cases c <;> cases e <;> decide

/-- Art. 52(a): an official recruited from 1 January 2014 is retired at 66 at the earliest. -/
theorem retirementAge_from2014 (e : Extension) : 66 ≤ retirementAge .from2014 e := by
  cases e <;> decide

/-- Art. 52, third paragraph: an authorisation to remain beyond 66 is for one year at most,
    renewable on request. -/
def extensionAuthorisationMonths : Nat := 12

/-- Art. 52(a): retirement on the last day of the month in which the official reaches `age`. -/
def retirementDate (birth : Date) (age : Nat) : Date :=
  ⟨birth.year + age, birth.month, daysInMonth (birth.year + age) birth.month⟩

/-- Art. 52(b) and Annex VIII Art. 9: retirement at the official's own request is possible from
    pensionable age, or from 58 with entitlement to a retirement pension (ten years' service,
    Art. 77). -/
def mayRetireOnRequest (age pensionableAge serviceMonths : Nat) : Bool :=
  pensionableAge ≤ age || (58 ≤ age && 120 ≤ serviceMonths)

/-- Art. 52(b): nobody under 58 retires on request before pensionable age. -/
theorem mayRetireOnRequest_58 (age pa m : Nat) (h : mayRetireOnRequest age pa m = true)
    (hp : age < pa) : 58 ≤ age := by
  simp only [mayRetireOnRequest, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-! ## Art. 77: retirement pension -/

/-- Art. 77, second paragraph: the maximum pension, 70 % (7000 basis points). -/
def maxPensionBp : Nat := 7000

/-- Art. 77, second paragraph, and Annex XIII Art. 21: annual accrual rate in basis points:
    1.80 % from 2014, 1.90 % for entrants from 1 May 2004 to 2013, 2 % before 1 May 2004. -/
def accrualBp : Cohort → Nat
  | .before2004 => 200
  | .from2004To2013 => 190
  | .from2014 => 180

/-- Art. 77, second paragraph, and Annex VIII Art. 2: the pension rate for `months` of
    pensionable service (each complete month one twelfth of a year), capped at 70 %. -/
def accruedBp (rate months : Nat) : Nat := min (rate * months / 12) maxPensionBp

/-- Art. 77, second paragraph: the 70 % ceiling in cents. -/
def capCents (finalSalary : Nat) : Nat := finalSalary * maxPensionBp / 10000

/-- Art. 77, fourth paragraph: the floor, 4 % of the minimum subsistence figure per year of
    service. -/
def floorCents (minSub months : Nat) : Nat := minSub * 400 * months / 120000

/-- Art. 77, first paragraph: entitlement to a retirement pension: ten years' service, or over
    pensionable age, or not reinstated after non-active status, or retired in the interests of
    the service. -/
def pensionEntitled (serviceMonths age pensionableAge : Nat) (notReinstated interestsOfService :
    Bool) : Bool :=
  120 ≤ serviceMonths || pensionableAge < age || notReinstated || interestsOfService

/-- Art. 77: the monthly retirement pension in cents for a final basic salary (of the last grade
    held for at least one year), the accrual rate and the months of pensionable service. -/
def retirementPension (finalSalary minSub rate months : Nat) : Nat :=
  min (max (finalSalary * accruedBp rate months / 10000) (floorCents minSub months))
    (capCents finalSalary)

/-- Art. 77, second paragraph: the pension never exceeds 70 % of the final basic salary. -/
theorem pension_le_cap (s m r n : Nat) : retirementPension s m r n ≤ capCents s :=
  Nat.min_le_right _ _

/-- Art. 77 and Annex VIII Art. 2: the pension rate never exceeds 70 %. -/
theorem accruedBp_le_max (r n : Nat) : accruedBp r n ≤ maxPensionBp := Nat.min_le_right _ _

/-- Art. 77: the pension rate is monotone in the months of service. -/
theorem accruedBp_mono (r : Nat) {a b : Nat} (h : a ≤ b) : accruedBp r a ≤ accruedBp r b := by
  have h1 : r * a / 12 ≤ r * b / 12 := Nat.div_le_div_right (Nat.mul_le_mul_left r h)
  unfold accruedBp
  generalize r * a / 12 = x at *
  generalize r * b / 12 = y at *
  omega

private theorem min_max_mono {x y u v c : Nat} (h1 : x ≤ y) (h2 : u ≤ v) :
    min (max x u) c ≤ min (max y v) c := by omega

/-- Art. 77: the pension is monotone in the months of service. -/
theorem retirementPension_mono (s m r : Nat) {a b : Nat} (h : a ≤ b) :
    retirementPension s m r a ≤ retirementPension s m r b := by
  have h1 : s * accruedBp r a / 10000 ≤ s * accruedBp r b / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left s (accruedBp_mono r h))
  have h2 : floorCents m a ≤ floorCents m b :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  unfold retirementPension
  exact min_max_mono h1 h2

/-- Art. 77: the pension is monotone in the accrual rate (earlier cohorts never get less). -/
theorem accruedBp_rate_mono {r r' : Nat} (h : r ≤ r') (n : Nat) :
    accruedBp r n ≤ accruedBp r' n := by
  have h1 : r * n / 12 ≤ r' * n / 12 := Nat.div_le_div_right (Nat.mul_le_mul_right n h)
  unfold accruedBp
  generalize r * n / 12 = x at *
  generalize r' * n / 12 = y at *
  omega

/-- Art. 77: at 1.80 % a year the 70 % maximum is reached after 467 months (38 years and
    11 months) of service, not before. -/
theorem max_reached_1_80 : accruedBp 180 467 = 7000 ∧ accruedBp 180 466 < 7000 := by decide

/-- Art. 77, fourth and second paragraphs: counterexample to "floor before ceiling": for an
    AST/SC 1 step 1 official with 40 years' service the floor (4 % of the minimum subsistence
    figure per year) is more than twice the 70 % ceiling. -/
theorem floor_can_exceed_cap : capCents 329194 < floorCents minimumSubsistence 480 := by decide

/-- Annex VIII Art. 5 and Annex XIII Art. 22(2): annual increase, in basis points of the final
    basic salary, for each year worked after pensionable age: 1.5 %, or 2.5 % for officials who
    entered the service before 1 January 2014. -/
def lateIncreaseBp : Cohort → Nat
  | .from2014 => 150
  | _ => 250

/-- Annex VIII Art. 5 and Annex XIII Art. 22(2): the pension with the increase for `monthsAfter`
    months worked after pensionable age, within the 70 % ceiling of Art. 77. -/
def lateRetirementPension (c : Cohort) (pension finalSalary monthsAfter : Nat) : Nat :=
  min (pension + finalSalary * lateIncreaseBp c * monthsAfter / 120000) (capCents finalSalary)

/-- Annex VIII Art. 5: the increase after pensionable age never breaches the ceiling. -/
theorem lateRetirementPension_le_cap (c : Cohort) (p s n : Nat) :
    lateRetirementPension c p s n ≤ capCents s :=
  Nat.min_le_right _ _

/-- Annex VIII Art. 9(b): reduction for immediate payment before pensionable age, 3.5 % (350
    basis points) per year before it, an incomplete year counting as a full one. For officials
    in service before 1 January 2014 Annex XIII Art. 22(3) halves it between 60 and their
    pensionable age; that rule is not modelled. -/
def earlyReductionBp (monthsBeforePensionableAge : Nat) : Nat :=
  350 * ((monthsBeforePensionableAge + 11) / 12)

/-- Annex VIII Art. 9(b): the reduced pension for immediate payment from age 58. -/
def reducedPension (pension monthsBefore : Nat) : Nat :=
  pension * (10000 - min (earlyReductionBp monthsBefore) 10000) / 10000

/-- Annex VIII Art. 9(b): the reduction never increases the pension. -/
theorem reducedPension_le (p n : Nat) : reducedPension p n ≤ p := by
  unfold reducedPension
  have : p * (10000 - min (earlyReductionBp n) 10000) ≤ p * 10000 :=
    Nat.mul_le_mul_left p (Nat.sub_le _ _)
  have h2 : p * (10000 - min (earlyReductionBp n) 10000) / 10000 ≤ p * 10000 / 10000 :=
    Nat.div_le_div_right this
  rwa [Nat.mul_div_cancel p (by decide : 0 < 10000)] at h2

/-! ## Art. 57, Art. 58 and Annex V: leave -/

/-- Art. 57, first paragraph: annual leave is between 24 and 30 working days per calendar year
    (the common rules of the appointing authorities fix the days within these bounds). -/
def annualLeaveInBounds (days : Nat) : Bool := 24 ≤ days && days ≤ 30

/-- Annex V Art. 1: leave in the year of entry or departure, two working days per complete month,
    two for an incomplete month of more than fifteen days, one for fifteen days or less. -/
def partYearLeave (completeMonths incompleteMonthDays : Nat) : Nat :=
  2 * completeMonths +
    (if 15 < incompleteMonthDays then 2 else if 0 < incompleteMonthDays then 1 else 0)

/-- Annex V Art. 1: a full year of service in the year of entry gives 24 days, the minimum of
    Art. 57. -/
theorem partYearLeave_full_year : partYearLeave 12 0 = 24 := by decide

/-- Annex V Art. 2: leave is granted to a new official only after three months' duty (save
    exceptional cases), and must include one period of two consecutive weeks. -/
def leaveAvailableFrom (entry : Date) : Date := entry.addMonths 3

/-- Annex V Art. 4, first paragraph: leave not taken for reasons other than the requirements of
    the service is carried over up to twelve days. -/
def carryOver (unused : Nat) (serviceReasons : Bool) : Nat :=
  if serviceReasons then unused else min unused 12

/-- Annex V Art. 4: carry-over for personal reasons never exceeds twelve days. -/
theorem carryOver_le_12 (u : Nat) : carryOver u false ≤ 12 := Nat.min_le_right _ _

/-- Annex V Art. 4, second paragraph: compensation for leave not taken on leaving the service,
    one thirtieth of the monthly remuneration per day, in cents. -/
def unusedLeaveCompensation (monthlyRemuneration days : Nat) : Nat :=
  monthlyRemuneration * days / 30

/-- Annex V Art. 7: home leave, two and a half days a year for officials entitled to the
    expatriation or foreign residence allowance, in half-days. -/
def homeLeaveHalfDays (expatriation : Bool) : Nat := if expatriation then 5 else 0

/-- Annex V Art. 6: events giving special leave (the list "in particular"; further training and
    exceptional work are left to the institution). -/
inductive SpecialLeaveEvent where
  | marriage | changeOfResidence | seriousIllnessSpouse | deathSpouse
  | seriousIllnessAscendant | deathAscendant | marriageChild | birth | birthDisabledChild
  | seriousIllnessChild | verySeriousIllnessChild | deathChild
  deriving DecidableEq, Repr

/-- Annex V Art. 6: the (maximum) number of days of special leave for each event. -/
def specialLeaveDays : SpecialLeaveEvent → Nat
  | .marriage => 4
  | .changeOfResidence => 2
  | .seriousIllnessSpouse => 3
  | .deathSpouse => 4
  | .seriousIllnessAscendant => 2
  | .deathAscendant => 2
  | .marriageChild => 2
  | .birth => 10
  | .birthDisabledChild => 20
  | .seriousIllnessChild => 2
  | .verySeriousIllnessChild => 5
  | .deathChild => 4

/-- Annex V Art. 6: birth leave is taken within the 14 weeks following the birth: the last day
    (day number). -/
def birthLeaveWindowEnd (birth : Date) : Nat := birth.toDays + 98

/-- Annex V Art. 6: adoption leave in weeks, 20, or 24 for a disabled child. -/
def adoptionLeaveWeeks (disabledChild : Bool) : Nat := if disabledChild then 24 else 20

/-- Art. 58: facts on a birth. `completedWeeks` is the length of pregnancy in completed weeks. -/
structure Birth where
  multiple : Bool
  completedWeeks : Nat
  disabledOrSeriouslyIll : Bool
  deriving DecidableEq, Repr

/-- Art. 58: premature birth is a birth before the end of the 34th week of pregnancy. -/
def Birth.premature (b : Birth) : Bool := b.completedWeeks < 34

/-- Art. 58: maternity leave of 20 weeks, 24 for a multiple or premature birth or a child with a
    disability or serious illness. -/
def maternityWeeks (b : Birth) : Nat :=
  if b.multiple || b.premature || b.disabledOrSeriouslyIll then 24 else 20

/-- Art. 58: the leave lasts 20 or 24 weeks. -/
theorem maternityWeeks_cases (b : Birth) : maternityWeeks b = 20 ∨ maternityWeeks b = 24 := by
  unfold maternityWeeks; split <;> simp

/-- Art. 58: the leave starts not earlier than six weeks before the expected date of
    confinement. -/
def maternityStartAllowed (start expected : Date) : Bool := expected.toDays ≤ start.toDays + 42

/-- Art. 58: the last day of maternity leave: the full duration from its start, and not earlier
    than 14 weeks after the confinement. -/
def maternityLeaveEnd (start confinement : Date) (b : Birth) : Nat :=
  max (start.toDays + 7 * maternityWeeks b) (confinement.toDays + 98)

/-- Art. 58: the leave never ends earlier than 14 weeks after the confinement. -/
theorem maternityLeaveEnd_after_confinement (s c : Date) (b : Birth) :
    c.toDays + 98 ≤ maternityLeaveEnd s c b := Nat.le_max_right _ _

/-! ## Arts. 90 and 91: requests, complaints and appeals -/

/-- Art. 90(1), (2): the authority replies within four months of the request or complaint:
    the day the period ends (Regulation 1182/71 Art. 3). -/
def replyDeadline (hol : List Date) (lodged : Date) : Nat := periodEnd hol lodged (.months 4)

/-- Art. 90(1), (2): implied rejection on `day` when the four-month period has expired without a
    reply received within it. -/
def impliedRejection (hol : List Date) (lodged : Date) (reply : Option Date) (day : Date) :
    Bool :=
  decide (replyDeadline hol lodged < day.toDays) &&
    match reply with
    | none => true
    | some r => decide (replyDeadline hol lodged < r.toDays)

/-- Art. 90(1): without any reply, the request is impliedly rejected exactly from the day after
    the four-month period. -/
theorem impliedRejection_none (hol : List Date) (lodged day : Date) :
    impliedRejection hol lodged none day = true ↔ replyDeadline hol lodged < day.toDays := by
  simp [impliedRejection]

/-- Art. 90(1): the four-month period is never shortened: no implied rejection within four
    months of the request. -/
theorem no_implied_rejection_within_four_months (hol : List Date) (lodged day : Date)
    (r : Option Date) (h : day.toDays ≤ (lodged.addMonths 4).toDays) :
    impliedRejection hol lodged r day = false := by
  have h1 : (lodged.addMonths 4).toDays ≤ replyDeadline hol lodged :=
    lastDay_le_periodEnd hol lodged (.months 4)
  have h2 : ¬ replyDeadline hol lodged < day.toDays := by omega
  simp [impliedRejection, h2]

/-- Art. 90(1): a reply within the period prevents the implied rejection. -/
theorem reply_in_time (hol : List Date) (lodged day r : Date)
    (h : r.toDays ≤ replyDeadline hol lodged) :
    impliedRejection hol lodged (some r) day = false := by
  have h2 : ¬ replyDeadline hol lodged < r.toDays := by omega
  simp [impliedRejection, h2]

/-- Art. 90(2): the event from which the three-month complaint period runs. -/
inductive ComplaintTrigger where
  /-- First indent: publication of a measure of a general nature. -/
  | publication (d : Date)
  /-- Second indent: notification of an individual decision. -/
  | notification (d : Date)
  /-- Third indent: implied rejection of a request lodged on `requestLodged`. -/
  | impliedRejectionOf (requestLodged : Date)
  deriving DecidableEq, Repr

/-- Art. 90(2): the start of the complaint period. -/
def complaintStart (hol : List Date) : ComplaintTrigger → Date
  | .publication d => d
  | .notification d => d
  | .impliedRejectionOf r => Date.ofDays (replyDeadline hol r)

/-- Art. 90(2): the complaint must be lodged within three months. -/
def complaintDeadline (hol : List Date) (t : ComplaintTrigger) : Nat :=
  periodEnd hol (complaintStart hol t) (.months 3)

/-- Art. 90(2): the complaint is lodged in time. -/
def complaintInTime (hol : List Date) (t : ComplaintTrigger) (lodged : Date) : Bool :=
  lodged.toDays ≤ complaintDeadline hol t

/-- Art. 91(2), (3): how the complaint was rejected. -/
inductive ComplaintOutcome where
  /-- Express rejection notified on the date. -/
  | express (notified : Date)
  /-- Implied rejection (no reply within four months, Art. 90(2)). -/
  | implied
  /-- Implied rejection followed by an express rejection notified on the date. -/
  | impliedThenExpress (notified : Date)
  deriving DecidableEq, Repr

/-- Art. 91(3): the appeal period after an implied rejection of a complaint lodged on `c`. -/
def impliedAppealDeadline (hol : List Date) (c : Date) : Nat :=
  periodEnd hol (Date.ofDays (replyDeadline hol c)) (.months 3)

/-- Art. 91(3): the appeal must be filed within three months of the notification of the
    decision, or of the expiry of the reply period; an express rejection after an implied one,
    but before the appeal period has expired, makes the period run afresh. -/
def appealDeadline (hol : List Date) (complaintLodged : Date) : ComplaintOutcome → Nat
  | .express n => periodEnd hol n (.months 3)
  | .implied => impliedAppealDeadline hol complaintLodged
  | .impliedThenExpress n =>
    if n.toDays ≤ impliedAppealDeadline hol complaintLodged then periodEnd hol n (.months 3)
    else impliedAppealDeadline hol complaintLodged

/-- Art. 91(3): the first day an appeal against the rejection may be filed. -/
def rejectionDay (hol : List Date) (complaintLodged : Date) : ComplaintOutcome → Nat
  | .express n => n.toDays
  | .implied => replyDeadline hol complaintLodged + 1
  | .impliedThenExpress _ => replyDeadline hol complaintLodged + 1

/-- Art. 91(2) to (4): an appeal is admissible if a complaint was lodged in time under
    Art. 90(2), it was rejected, and the appeal is filed within the period of Art. 91(3); by way
    of derogation from Art. 91(2) only, an appeal accompanied by an application for interim
    measures (Art. 91(4)) may be filed as soon as the complaint is lodged. -/
def appealAdmissible (hol : List Date) (t : ComplaintTrigger) (complaintLodged : Date)
    (o : ComplaintOutcome) (filed : Date) (interimMeasures : Bool) : Bool :=
  complaintInTime hol t complaintLodged &&
    (if interimMeasures then complaintLodged.toDays ≤ filed.toDays
     else rejectionDay hol complaintLodged o ≤ filed.toDays) &&
    filed.toDays ≤ appealDeadline hol complaintLodged o

/-- Art. 91(3): an admissible appeal, with or without interim measures, is filed within the
    appeal period. -/
theorem appealAdmissible_in_time (hol : List Date) (t : ComplaintTrigger) (c : Date)
    (o : ComplaintOutcome) (f : Date) (i : Bool) (h : appealAdmissible hol t c o f i = true) :
    f.toDays ≤ appealDeadline hol c o := by
  simp only [appealAdmissible, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 91(2): no appeal without a complaint lodged in time. -/
theorem appeal_needs_timely_complaint (hol : List Date) (t : ComplaintTrigger) (c : Date)
    (o : ComplaintOutcome) (f : Date) (i : Bool) (h : complaintInTime hol t c = false) :
    appealAdmissible hol t c o f i = false := by
  simp [appealAdmissible, h]

/-- Art. 91(3): the fresh period after a late express rejection never ends before the period
    that ran from the implied rejection. -/
theorem afresh_not_shorter (hol : List Date) (c n : Date) (hn : n.Valid)
    (h1 : replyDeadline hol c ≤ n.toDays) :
    impliedAppealDeadline hol c ≤ appealDeadline hol c (.impliedThenExpress n) := by
  simp only [appealDeadline]
  split
  · have hle : Date.ofDays (replyDeadline hol c) ≤ n := by
      show (Date.ofDays (replyDeadline hol c)).toDays ≤ n.toDays
      rw [Date.toDays_ofDays]; exact h1
    exact periodEnd_mono (Date.ofDays_valid _) hn hle hol (.months 3)
  · exact Nat.le_refl _

end EuLaw.Institutions.StaffRegulations
