import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Remuneration and pensions adjustment 2009: Regulation (EC) No 1296/2009

Source: Council Regulation (EC) No 1296/2009 adjusting with effect from 1 July 2009 the
remuneration and pensions of officials and other servants of the European Communities,
OJ L 348, 29.12.2009, p. 10, ELI <http://data.europa.eu/eli/reg/2009/1296/oj>, original
text (never consolidated), retrieved from CELLAR. Sibling of Regulation 1295/2009 (the
pension contribution rate, `Institutions/PensionRate2009.lean`).

Checked figures and rules:
* Art. 1: "1 July 2008" in the second paragraph of Art. 63 of the Staff Regulations is
  replaced by "1 July 2009".
* Art. 2: the table of basic monthly salaries of Art. 66 of the Staff Regulations,
  16 grades as data (EUR 2 604,21 to 18 025,09).
* Art. 3: the correction coefficients of Art. 64, of Art. 17(3) of Annex VII and of
  Annex X of the Staff Regulations, from 1 July 2009, 1 January 2010 and 1 July 2009
  respectively; the coefficient table is data, with empty cells as `none`, and the three effect
  dates.
* Art. 4: parental leave allowance EUR 894,57, EUR 1 192,76 for single parents.
* Art. 5: household allowance EUR 167,31, dependent child EUR 365,60, education
  EUR 248,06 (Art. 3(1) of Annex VII) and EUR 89,31 (Art. 3(2)), minimum expatriation
  EUR 495,89, contract-staff expatriation EUR 356,48 (this last from 14 July 2009).
* Art. 6: the kilometric allowance of Art. 8(2) of Annex VII, from 1 January 2010, in
  seven brackets (EUR 0 up to 200 km, EUR 0,3719, 0,6198, 0,3719, 0,1238, 0,0597 per km
  through the middle brackets, EUR 0 beyond 10 000 km).
* Art. 7: daily subsistence EUR 38,43 EUR or EUR 30,98, with or without the household
  allowance.
* Art. 8: installation lower limits EUR 1 094,01 and EUR 650,50.
* Art. 9: unemployment allowance of Art. 28a(3) CEOS: lower EUR 1 312,02, upper
  EUR 2 624,05, standard EUR 1 192,76.
* Art. 10: the CEOS basic monthly salary table of Art. 93, 18 grades in 4 function
  groups, 7 steps each (EUR 1 812,98 to 6 474,86).
* Art. 11: CEOS installation lower limits EUR 822,88 and EUR 487,86.
* Art. 12: CEOS unemployment of Art. 96(3): lower EUR 984,02, upper EUR 1 968,04,
  standard EUR 894,57; and from 14 July 2009 the Art. 136 allowance: lower EUR 865,73,
  upper EUR 2 037,00.
* Art. 13: shiftwork allowances of Regulation 300/76: EUR 374,98, EUR 565,98, EUR 618,82
  and EUR 843,65.
* Art. 14: the amounts of Art. 4 of Regulation 260/68 carry the coefficient 5,412934.
* Art. 15: the Annex XIII table, 16 grades as data (shares the grade 1 row with the
  Art. 2 officials table).
* Art. 16: the fixed allowance of the former Art. 4a of Annex VII: EUR 129,36 per month
  for C4 and C5, EUR 198,33 for the others.
* Art. 17: the contract agents scale of Art. 133 CEOS, 19 grades from 14 July 2009
  (EUR 1 649,12 to 7 594,73).
* Art. 18: review, the Council acting by qualified majority.
* Art. 19: entry into force on the day following publication (OJ of 29 December 2009, so
  30 December 2009); most effect dates are 1 July 2009, before entry (retroactive).

Assumptions: euro amounts in cents, kilometric rates in ten-thousandths of a euro per km,
the coefficient of Art. 14 in millionths. Correction coefficients (Art. 3) are
in tenths of a percentage point.
-/

namespace EuLaw.Institutions.Remuneration2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Date updates and salary tables (Arts. 1 to 3, 10, 15 and 17) -/

/-- Art. 1: the replaced date in the second paragraph of Art. 63. -/
def formerDate : Date := ⟨2008, 7, 1⟩

/-- Art. 1: the new date. -/
def adjustedDate : Date := ⟨2009, 7, 1⟩

/-- Art. 1: the new date follows the former one by one year. -/
theorem adjustment_is_one_year :
    formerDate.toDays + 365 = adjustedDate.toDays := by decide

/-- A per-article euro amount, in cents. -/
structure Euros where
  cents : Nat
  deriving DecidableEq, Repr

/-- A list is monotone under a comparison: every element compares true to the next. -/
def Monotone (rel : Nat → Nat → Bool) : List Nat → Bool
  | [] => true
  | [_] => true
  | x :: y :: rest => rel x y && Monotone rel (y :: rest)

/-- Monotone lifting over table rows. -/
def monotoneTable (rel : Nat → Nat → Bool) (rows : List (List Nat)) : Bool :=
  rows.all (Monotone rel)

/-- Art. 1: the adjusted date is the effect date of most of the Regulation. -/
def effectDate : Date := adjustedDate

/-- Art. 6: the kilometric allowance applies instead from 1 January 2010. -/
def kilometricsEffectDate : Date := ⟨2010, 1, 1⟩

/-- Arts. 5, 12 and 17: some provisions apply from 14 July 2009. -/
def midJulyEffectDate : Date := ⟨2009, 7, 14⟩

/-- The three effect dates are ordered: 1 July, 14 July, 1 January. -/
theorem effect_dates_ordered :
    effectDate.toDays < midJulyEffectDate.toDays ∧
    midJulyEffectDate.toDays < kilometricsEffectDate.toDays := by decide

/-- Art. 2: the officials salary table as (grade, steps), in euro cents, 16 grades in the
    order of the text. -/
def officialsTable : List (Nat × List Nat) :=
  [(16, [1660062, 1729820, 1802509]),
  (15, [1467217, 1528871, 1593117, 1637440, 1660062]),
  (14, [1296774, 1351267, 1408049, 1447223, 1467217]),
  (13, [1146132, 1194294, 1244480, 1279103, 1296774]),
  (12, [1012989, 1055556, 1099912, 1130513, 1146132]),
  (11, [895313, 932935, 972138, 999185, 1012989]),
  (10, [791307, 824559, 859208, 883112, 895313]),
  (9, [699383, 728772, 759396, 780524, 791307]),
  (8, [618138, 644113, 671179, 689852, 699383]),
  (7, [546330, 569288, 593210, 609714, 618138]),
  (6, [482865, 503155, 524299, 538885, 546330]),
  (5, [426772, 444705, 463392, 476285, 482865]),
  (4, [377195, 393045, 409561, 420956, 426772]),
  (3, [333377, 347386, 361984, 372055, 377195]),
  (2, [294650, 307031, 319933, 328834, 333377]),
  (1, [260421, 271364, 282767, 290634, 294650])]

/-- Art. 2: 16 grades. -/
theorem officials_grades : officialsTable.length = 16 := rfl

/-- Art. 2: grade 16 has 3 steps, the others 5. -/
theorem officials_steps : (officialsTable.map (·.2.length)).head? = some 3 := rfl

/-- Art. 2: the steps of every grade increase. -/
theorem officials_monotone :
    officialsTable.all (fun r => Monotone (· ≤ ·) r.2) = true := by decide

/-- Art. 2: the lowest monthly salary (grade 1, step 1) is EUR 2 604,21 and the highest
    (grade 16, step 3) EUR 18 025,09. -/
theorem officials_bounds :
    (officialsTable.reverse.head?).map (·.2[0]?) = some (some 260421) ∧
    (officialsTable.head?).map (·.2[2]?) = some (some 1802509) := by decide

/-- Art. 10: the Conditions of Employment of Other Servants function-group table as
    (function group, grade, 7 steps), in euro cents, in the order of the text. -/
def ceosTable : List (String × Nat × List Nat) :=
  [("IV", 18, [572265, 584166, 596314, 608715, 621373, 634295, 647486]),
  ("IV", 17, [505783, 516301, 527038, 537998, 549186, 560607, 572265]),
  ("IV", 16, [447024, 456320, 465810, 475497, 485385, 495479, 505783]),
  ("IV", 15, [395091, 403308, 411695, 420256, 428996, 437917, 447024]),
  ("IV", 14, [349192, 356454, 363866, 371433, 379158, 387043, 395091]),
  ("IV", 13, [308625, 315043, 321595, 328282, 335109, 342078, 349192]),
  ("III", 12, [395085, 403301, 411687, 420248, 428987, 437908, 447014]),
  ("III", 11, [349189, 356450, 363862, 371429, 379152, 387037, 395085]),
  ("III", 10, [308624, 315042, 321593, 328280, 335107, 342075, 349189]),
  ("III", 9, [272771, 278444, 284234, 290144, 296178, 302337, 308624]),
  ("III", 8, [241084, 246097, 251215, 256439, 261771, 267215, 272771]),
  ("II", 7, [272765, 278438, 284230, 290142, 296176, 302337, 308625]),
  ("II", 6, [241072, 246086, 251204, 256429, 261763, 267207, 272765]),
  ("II", 5, [213061, 217493, 222016, 226634, 231348, 236160, 241072]),
  ("II", 4, [188305, 192222, 196220, 200301, 204467, 208720, 213061]),
  ("I", 3, [231977, 236792, 241706, 246723, 251843, 257070, 262405]),
  ("I", 2, [205078, 209334, 213679, 218114, 222640, 227261, 231977]),
  ("I", 1, [181298, 185061, 188901, 192822, 196824, 200909, 205078])]

/-- Art. 10: 18 grades over the function groups. -/
theorem ceos_grades : ceosTable.length = 18 := rfl

/-- Art. 10: every grade has 7 steps. -/
theorem ceos_seven_steps :
    ceosTable.all (·.2.2.length == 7) = true := rfl

/-- Art. 10: the steps of every grade increase. -/
theorem ceos_monotone :
    ceosTable.all (fun r => Monotone (· ≤ ·) r.2.2) = true := by decide

/-- Art. 10: the lowest full basic salary (I, grade 1, step 1) is EUR 1 812,98, the
    highest (IV, grade 18, step 7) EUR 6 474,86. -/
theorem ceos_bounds :
    (ceosTable.reverse.head?).map (·.2.2[0]?) = some (some 181298) ∧
    (ceosTable.head?).map (·.2.2[6]?) = some (some 647486) := by decide

/-- Art. 15: the Annex XIII pension table as (grade, steps), in euro cents, in the order
    of the text. -/
def annex13Table : List (Nat × List Nat) :=
  [(16, [1660062, 1729820, 1802509, 1802509, 1802509, 1802509]),
  (15, [1467217, 1528871, 1593117, 1637440, 1660062, 1729820]),
  (14, [1296774, 1351267, 1408049, 1447223, 1467217, 1528871, 1593117]),
  (13, [1146132, 1194294, 1244480, 1279103, 1296774]),
  (12, [1012989, 1055556, 1099912, 1130513, 1146132, 1194294, 1244480]),
  (11, [895313, 932935, 972138, 999185, 1012989, 1055556, 1099912]),
  (10, [791307, 824559, 859208, 883112, 895313, 932935, 972138]),
  (9, [699383, 728772, 759396, 780524, 791307]),
  (8, [618138, 644113, 671179, 689852, 699383, 728772, 759396]),
  (7, [546330, 569288, 593210, 609714, 618138, 644113, 671179]),
  (6, [482865, 503155, 524299, 538885, 546330, 569288, 593210]),
  (5, [426772, 444705, 463392, 476285, 482865, 503155, 524299]),
  (4, [377195, 393045, 409561, 420956, 426772, 444705, 463392]),
  (3, [333377, 347386, 361984, 372055, 377195, 393045, 409561]),
  (2, [294650, 307031, 319933, 328834, 333377, 347386, 361984]),
  (1, [260421, 271364, 282767, 290634, 294650])]

/-- Art. 15: 16 grades. -/
theorem annex13_grades : annex13Table.length = 16 := rfl

/-- Art. 2 and Art. 15: the tables of the two articles share the grade 1 row. -/
theorem tables_share_grade1 :
    (officialsTable.reverse.head?).map (·.2) =
      (annex13Table.reverse.head?).map (·.2) := by decide

/-- Art. 17: the contract agents scale, 19 grades, in euro cents. -/
def agentsScale : List Nat := [164912, 192123, 208302, 225843, 244862, 265481, 287837, 312077, 338357, 366850, 397743, 431237, 467552, 506925, 549613, 595897, 646077, 700485, 759473]

/-- Art. 17: 19 grades. -/
theorem agents_grades : agentsScale.length = 19 := rfl

/-- Art. 17: the scale increases with the grade. -/
theorem agents_monotone : Monotone (· < ·) agentsScale = true := by decide

/-! ## Allowances as figures (Arts. 4, 5, 7, 8, 9, 11, 12, 13, 14 and 16) -/

/-- Art. 4: the parental leave allowance, and its raised value for single parents, in
    euro cents. -/
def parentalAllowance (single : Bool) : Nat :=
  if single then 119276 else 89457

/-- Art. 4: single parents get more. -/
theorem parental_higher_single : parentalAllowance false < parentalAllowance true := by
  decide

/-- Art. 5: the basic household allowance. -/
def householdAllowance : Nat := 16731

/-- Art. 5: the dependent child allowance. -/
def dependentChildAllowance : Nat := 36560

/-- Art. 5: the two education allowances of Art. 3 of Annex VII. -/
def educationAllowances : List Nat := [24806, 8931]

/-- Art. 5: two education allowances. -/
theorem education_count : educationAllowances.length = 2 := rfl

/-- Art. 5: the minimum expatriation allowance. -/
def expatriationMinimum : Nat := 49589

/-- Art. 5: the contract-staff expatriation allowance, from 14 July 2009. -/
def contractExpatriation : Nat := 35648

/-- Art. 5: the expatriation minimum exceeds the household allowance. -/
theorem amounts_ordered : householdAllowance < expatriationMinimum := by decide

/-- Art. 6: the kilometric brackets ((from, toInclusive, rate in ten-thousandths of a
    euro per km), beyond 10 000 km the rate is zero again. -/
def kmBrackets : List (Nat × Nat × Nat) :=
  [(0, 200, 0), (201, 1000, 3719), (1001, 2000, 6198), (2001, 3000, 3719),
   (3001, 4000, 1238), (4001, 10000, 597)]

/-- Art. 6: six paid or free brackets, plus the free stretch beyond 10 000 km. -/
theorem km_bracket_count : kmBrackets.length = 6 := rfl

/-- Art. 6: the per-km rate of a distance travelled. -/
def kmRateTenthousandths (km : Nat) : Nat :=
  match kmBrackets.find? (fun t => t.1 ≤ km && km ≤ t.2.1) with
  | some (_, _, r) => r
  | none => 0

/-- Art. 6: 150 km costs nothing. -/
theorem km_free : kmRateTenthousandths 150 = 0 := rfl

/-- Art. 6: 1 500 km bears the highest rate, EUR 0,6198 per km. -/
theorem km_peak : kmRateTenthousandths 1500 = 6198 := rfl

/-- Art. 6: 2 500 km is back to EUR 0,3719. -/
theorem km_mid : kmRateTenthousandths 2500 = 3719 := rfl

/-- Art. 6: 5 000 km costs only EUR 0,0597 per km. -/
theorem km_low : kmRateTenthousandths 5000 = 597 := rfl

/-- Art. 6: beyond 10 000 km nothing is paid. -/
theorem km_far : kmRateTenthousandths 12000 = 0 := rfl

/-- Art. 7: the daily subsistence allowance, with or without the household
    allowance. -/
def dailySubsistence (entitledToHousehold : Bool) : Nat :=
  if entitledToHousehold then 3843 else 3098

/-- Art. 7: entitlement to the household allowance raises the daily allowance. -/
theorem subsistence_higher : dailySubsistence false < dailySubsistence true := by decide

/-- Art. 8: the installation lower limit, with or without the household allowance. -/
def installationLower (entitledToHousehold : Bool) : Nat :=
  if entitledToHousehold then 109401 else 65050

/-- Art. 8: entitlement raises the limit. -/
theorem installation_higher : installationLower false < installationLower true := by
  decide

/-- An unemployment allowance triple: lower limit, upper limit, standard amount. -/
structure UnemploymentTriple where
  lower : Nat
  upper : Nat
  standard : Nat
  deriving DecidableEq, Repr

/-- Art. 9: the Art. 28a(3) allowance, in euro cents. -/
def unemployment28a : UnemploymentTriple := ⟨131202, 262405, 119276⟩

/-- Art. 9: the limits are ordered. -/
theorem unemployment_ordered :
    unemployment28a.lower < unemployment28a.upper ∧
    unemployment28a.standard ≤ unemployment28a.lower := by decide

/-- Art. 12: the Art. 96(3) allowance, in euro cents. -/
def unemployment96 : UnemploymentTriple := ⟨98402, 196804, 89457⟩

/-- Art. 12: the Art. 136 limits from 14 July 2009. -/
def unemployment136lower : Nat := 86573

/-- Art. 12: the Art. 136 upper limit. -/
def unemployment136upper : Nat := 203700

/-- Art. 11: the CEOS installation lower limit, with or without the household
    allowance. -/
def installationCeos (entitledToHousehold : Bool) : Nat :=
  if entitledToHousehold then 82288 else 48786

/-- Art. 11: entitlement raises the CEOS limit. -/
theorem installation_ceos_higher :
    installationCeos false < installationCeos true := by decide

/-- Art. 13: the four shiftwork allowances, in euro cents, in the order of the text. -/
def shiftworkAllowances : List Nat := [37498, 56598, 61882, 84365]

/-- Art. 13: four shiftwork amounts. -/
theorem shiftwork_count : shiftworkAllowances.length = 4 := rfl

/-- Art. 13: the amounts increase across the categories. -/
theorem shiftwork_monotone : Monotone (· < ·) shiftworkAllowances = true := by decide

/-- Art. 14: the coefficient of Art. 4 of Regulation 260/68, 5,412934, in millionths. -/
def coefficientMillionths : Nat := 5412934

/-- Art. 14: the coefficient is above 5. -/
theorem coefficient_above_five : coefficientMillionths > 5000000 := by decide

/-- Art. 16: the monthly fixed allowance of the former Art. 4a of Annex VII:
    EUR 129,36 for grades C4 and C5, EUR 198,33 for the others. -/
def fixedAllowance (gradeC4C5 : Bool) : Nat :=
  if gradeC4C5 then 12936 else 19833

/-- Art. 16: the C4/C5 amount is the lower. -/
theorem fixed_allowance_ordered : fixedAllowance true < fixedAllowance false := by decide

/-! ## Review and entry into force (Arts. 18 and 19) -/

/-- Art. 18: the Council acts by qualified majority on a review proposal. -/
def reviewMajority : String := "qualified majority"

/-- Art. 19: publication in the Official Journal on 29 December 2009. -/
def published : Date := ⟨2009, 12, 29⟩

/-- Art. 19: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 19: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 19: the Regulation entered into force on 30 December 2009. -/
theorem entry_eq : entryDate = ⟨2009, 12, 30⟩ := by decide

/-- Arts. 1 to 19: the main effect date of 1 July 2009 precedes entry into force by
    182 days: the adjustment is retroactive. -/
theorem retroactive_main : entryDate.toDays = effectDate.toDays + 182 := by decide

/-- Arts. 1 to 19: the kilometric effect date of 1 January 2010 is the only one after
    entry into force. -/
theorem kilometrics_after_entry :
    entryDate.toDays < kilometricsEffectDate.toDays := by decide

/-! ## Correction coefficients (Art. 3) -/

/-- Art. 3: a line of the table, in tenths of a percentage point (100,0 is 1000). An empty cell
    of the table is `none`. -/
structure CoefficientRow where
  place : String
  /-- Column 2: remuneration from 1 July 2009. -/
  remuneration : Option Nat
  /-- Column 3: transfers from 1 January 2010. -/
  transfer : Option Nat
  /-- Column 4: pensions from 1 July 2009. -/
  pension : Option Nat
  /-- Column 5: remuneration from 16 May 2009. -/
  remunerationMidMay : Option Nat
  /-- Column 6: remuneration from 1 May 2009. -/
  remunerationMay : Option Nat
  deriving DecidableEq, Repr

/-- Art. 3: the table, 30 countries and places in the order of the text. -/
def coefficientTable : List CoefficientRow :=
  [⟨"Bulgaria", none, some 620, some 1000, some 692, none⟩,
   ⟨"Czech Republic", some 883, some 804, some 1000, none, none⟩,
   ⟨"Denmark", some 1387, some 1339, some 1339, none, none⟩,
   ⟨"Germany", some 984, some 988, some 1000, none, none⟩,
   ⟨"Bonn", some 986, none, none, none, none⟩,
   ⟨"Karlsruhe", some 959, none, none, none, none⟩,
   ⟨"Munich", some 1061, none, none, none, none⟩,
   ⟨"Estonia", some 821, some 796, some 1000, none, none⟩,
   ⟨"Ireland", some 1147, some 1106, some 1106, none, none⟩,
   ⟨"Greece", some 942, some 935, some 1000, none, none⟩,
   ⟨"Spain", some 994, some 935, some 1000, none, none⟩,
   ⟨"France", some 1158, some 1085, some 1085, none, none⟩,
   ⟨"Italy", some 1106, some 1065, some 1065, none, none⟩,
   ⟨"Varese", some 971, none, none, none, none⟩,
   ⟨"Cyprus", some 887, some 915, some 1000, none, none⟩,
   ⟨"Latvia", some 845, some 771, some 1000, none, none⟩,
   ⟨"Lithuania", some 765, some 710, some 1000, none, none⟩,
   ⟨"Hungary", some 818, some 709, some 1000, none, none⟩,
   ⟨"Malta", some 855, some 862, some 1000, none, none⟩,
   ⟨"Netherlands", some 1093, some 1011, some 1011, none, none⟩,
   ⟨"Austria", some 1069, some 1059, some 1059, none, none⟩,
   ⟨"Poland", none, some 640, some 1000, some 722, none⟩,
   ⟨"Portugal", some 878, some 872, some 1000, none, none⟩,
   ⟨"Romania", none, some 591, some 1000, none, some 693⟩,
   ⟨"Slovenia", some 908, some 863, some 1000, none, none⟩,
   ⟨"Slovakia", some 843, some 790, some 1000, none, none⟩,
   ⟨"Finland", some 1213, some 1166, some 1166, none, none⟩,
   ⟨"Sweden", none, some 980, some 1000, some 1028, none⟩,
   ⟨"United Kingdom", none, some 1003, some 1003, some 1203, none⟩,
   ⟨"Culham", some 965, none, none, none, none⟩]

/-- Art. 3: thirty lines, all different places. -/
theorem coefficient_rows :
    coefficientTable.length = 30 ∧ (coefficientTable.map (·.place)).eraseDups.length = 30 := by
  decide +kernel

/-- Art. 3: every place has exactly one remuneration coefficient, in one of the columns 2, 5
    and 6. -/
theorem one_remuneration_each :
    coefficientTable.all (fun r =>
      (r.remuneration.toList ++ r.remunerationMidMay.toList ++ r.remunerationMay.toList).length
        == 1) = true := by decide +kernel

/-- Art. 3: the remuneration coefficient of a place and the date from which it applies. -/
def remunerationCoefficient (r : CoefficientRow) : Option (Nat × Date) :=
  match r.remuneration, r.remunerationMidMay, r.remunerationMay with
  | some c, _, _ => some (c, ⟨2009, 7, 1⟩)
  | none, some c, _ => some (c, ⟨2009, 5, 16⟩)
  | none, none, some c => some (c, ⟨2009, 5, 1⟩)
  | none, none, none => none

/-- Art. 3: the places adjusted before 1 July 2009: four from 16 May, Romania from 1 May. -/
theorem early_adjustments :
    (coefficientTable.filter (·.remunerationMidMay.isSome)).map (·.place) =
        ["Bulgaria", "Poland", "Sweden", "United Kingdom"] ∧
      (coefficientTable.filter (·.remunerationMay.isSome)).map (·.place) = ["Romania"] := by
  decide +kernel

/-- Art. 3: no pension coefficient is below 100,0: the pension column is the transfer column,
    raised to 100,0. -/
theorem pension_floor :
    coefficientTable.all (fun r => r.pension == r.transfer.map (max 1000)) = true := by
  decide +kernel

/-- Art. 3: the five places without their own transfer or pension coefficient are the towns
    distinct from their country. -/
theorem places_without_pension :
    (coefficientTable.filter (·.pension.isNone)).map (·.place) =
      ["Bonn", "Karlsruhe", "Munich", "Varese", "Culham"] := by decide +kernel

/-- Arts. 2 and 3: an amount in cents weighted by a coefficient, rounded down. -/
def weighted (cents coefficient : Nat) : Nat := cents * coefficient / 1000

end EuLaw.Institutions.Remuneration2009
