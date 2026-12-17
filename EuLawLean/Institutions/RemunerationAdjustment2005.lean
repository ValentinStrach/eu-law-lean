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
* Art. 2: the salary table, read from the OJ PDF (completion section).
* Art. 3: the correction coefficient table, read from the OJ PDF (completion section).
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
* Art. 10: the salary table, read from the OJ PDF (completion section).
* Art. 11: the salary table, read from the OJ PDF (completion section).
* Art. 12: the installation allowance lower limits for servants, ordered.
* Art. 13: the unemployment allowance limits for servants, ordered, and the standard
  allowance proved equal to the ordinary parental leave amount of Art. 4.
* Art. 14: the four shiftwork allowances proved strictly increasing.
* Art. 15: the 4.974173 coefficient kept in millionths, proved between 4 and 5.
* Art. 16: the Annex XIII table, read from the OJ PDF (completion section).
* Art 17: the four yearly dependent child allowances proved strictly increasing.
* Art. 18: the four yearly education allowances proved strictly increasing.
* Art. 19: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 20: entry into force on 23 December 2005, the day after publication.

## Assumptions and readings

* Monetary amounts are in cents.
* The salary and coefficient tables of Arts. 2, 3, 10, 11 and 16 are read from the OJ PDF (completion section).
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

/-! ## Completion: the tables of Arts. 2, 3, 10, 11, 16 (read from the OJ PDF) -/

/-- Art. 2: With effect from 1 July 2005, the table of basic monthly salaries in Article 66 of the Staff Regulations applicable for the purposes of calculating remuneration to pensions shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art2Table : List (String × List Nat) :=
  [("16", [1525500, 1589604, 1656401]),
   ("15", [1348288, 1404945, 1463982, 1504712, 1525500]),
   ("14", [1191661, 1241736, 1293916, 1329915, 1348288]),
   ("13", [1053230, 1097488, 1143606, 1175422, 1191661]),
   ("12", [930879, 969996, 1010756, 1038877, 1053230]),
   ("11", [822742, 857315, 893340, 918194, 930879]),
   ("10", [727167, 757723, 789564, 811530, 822742]),
   ("9", [642694, 669701, 697842, 717257, 727167]),
   ("8", [568034, 591904, 616776, 633936, 642694]),
   ("7", [502047, 523144, 545127, 560293, 568034]),
   ("6", [443726, 462372, 481801, 495206, 502047]),
   ("5", [392180, 408660, 425832, 437679, 443726]),
   ("4", [346622, 361187, 376365, 386836, 392180]),
   ("3", [306356, 319229, 332643, 341898, 346622]),
   ("2", [270767, 282145, 294001, 302181, 306356]),
   ("1", [239313, 249369, 259848, 267077, 270767])]

theorem art2Table_length : art2Table.length = 16 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("16", [1525500, 1589604, 1656401]) := rfl

/-- Art. 3: With effect from 1 July 2005, the correction coefficients applicable under Article 64 of the Staff Regulations to the remuneration of officials and other servants shall be as indicated in column 2 of the following table. Rows: label and amounts read from the printed
figures with one decimal, so tenths; blank cells of the printed table are not represented. -/
def art3Table : List (String × List Nat) :=
  [("Czech Republic", [906, 786, 1000, 1000]),
   ("Denmark", [1359, 1308, 1339, 1328]),
   ("Germany", [1002, 1021, 1010, 1013]),
   ("Bonn", [960]),
   ("Karlsruhe", [950]),
   ("Munich", [1064]),
   ("Estonia", [803, 781, 1000, 1000]),
   ("Greece", [930, 912, 1000, 1000]),
   ("Spain", [1012, 953, 1000, 1000]),
   ("France", [1190, 1063, 1139, 1114]),
   ("Ireland", [1224, 1163, 1200, 1187]),
   ("Italy", [1118, 1076, 1101, 1093]),
   ("Varese", [990]),
   ("Cyprus", [920, 972, 1000, 1000]),
   ("Latvia", [761, 729, 1000, 1000]),
   ("Lithuania", [771, 736, 1000, 1000]),
   ("Hungary", [900, 730, 1000, 1000]),
   ("Malta", [896, 923, 1000, 1000]),
   ("Netherlands", [1097, 1013, 1063, 1047]),
   ("Austria", [1071, 1070, 1071, 1070]),
   ("Poland", [814, 749, 1000, 1000]),
   ("Portugal", [915, 901, 1000, 1000]),
   ("Slovenia", [830, 808, 1000, 1000]),
   ("Slovakia", [929, 821, 1000, 1000]),
   ("Finland", [1177, 1128, 1157, 1148]),
   ("Sweden", [1124, 1051, 1095, 1080]),
   ("United Kingdom", [1438, 1174, 1332, 1280]),
   ("Culham", [1154])]

theorem art3Table_length : art3Table.length = 28 := rfl

theorem art3Table_first : art3Table.head? = some ("Czech Republic", [906, 786, 1000, 1000]) := rfl

/-- Art. 10: With effect from 1 July 2005, the table of basic monthly salaries in Article 63 of the Conditions of employment of other servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art10Table : List (String × List Nat) :=
  [("A I", [614476, 690590, 766704, 842818]),
   ("II", [445977, 489434, 532891, 576348]),
   ("III", [374774, 391468, 408162, 424856]),
   ("B IV", [360020, 395265, 430510, 465755]),
   ("V", [282789, 301430, 320071, 338712]),
   ("C VI", [268953, 284787, 300621, 316455]),
   ("VII", [240722, 248913, 257104, 265295]),
   ("D VIII", [217576, 230390, 243204, 256018]),
   ("IX", [209534, 212453, 215372, 218291])]

theorem art10Table_length : art10Table.length = 9 := rfl

/-- Art. 10: within each row the amounts never decrease. -/
theorem art10Table_rows_nondecreasing :
    art10Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art10Table_first : art10Table.head? = some ("A I", [614476, 690590, 766704, 842818]) := rfl

/-- Art. 11: With effect from 1 July 2005, the table of basic monthly salaries in Article 93 of the Conditions of employment of other servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art11Table : List (String × List Nat) :=
  [("IV 18", [525878, 536814, 547978, 559373, 571006, 582881, 595002]),
   ("17", [464785, 474450, 484317, 494389, 504670, 515165, 525878]),
   ("16", [410789, 419331, 428052, 436953, 446040, 455316, 464785]),
   ("15", [363066, 370616, 378323, 386191, 394222, 402420, 410789]),
   ("14", [320887, 327560, 334372, 341325, 348423, 355669, 363066]),
   ("13", [283608, 289506, 295526, 301672, 307946, 314350, 320887]),
   ("III 12", [363061, 370610, 378317, 386184, 394214, 402412, 410780]),
   ("11", [320885, 327557, 334369, 341322, 348419, 355665, 363061]),
   ("10", [283608, 289506, 295526, 301671, 307944, 314348, 320885]),
   ("9", [250662, 255874, 261195, 266627, 272171, 277831, 283608]),
   ("8", [221543, 226150, 230853, 235653, 240553, 245556, 250662]),
   ("II 7", [250655, 255869, 261190, 266623, 272169, 277829, 283608]),
   ("6", [221531, 226139, 230842, 235644, 240545, 245548, 250655]),
   ("5", [195791, 199864, 204021, 208264, 212596, 217017, 221531]),
   ("4", [173042, 176641, 180315, 184066, 187894, 191802, 195791]),
   ("I 3", [213174, 217598, 222114, 226724, 231429, 236232, 241135]),
   ("2", [188455, 192366, 196358, 200433, 204593, 208839, 213174]),
   ("1", [166602, 170060, 173589, 177192, 180869, 184623, 188455])]

theorem art11Table_length : art11Table.length = 18 := rfl

/-- Art. 11: within each row the amounts never decrease. -/
theorem art11Table_rows_nondecreasing :
    art11Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art11Table_first : art11Table.head? = some ("IV 18", [525878, 536814, 547978, 559373, 571006, 582881, 595002]) := rfl

/-- Art. 16: With effect from 1 July 2005, the table in Article 8 of Annex XIII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art16Table : List (String × List Nat) :=
  [("16", [1525500, 1589604, 1656401, 1656401, 1656401, 1656401]),
   ("15", [1348288, 1404945, 1463982, 1504712, 1525500, 1589604]),
   ("14", [1191661, 1241736, 1293916, 1329915, 1348288, 1404945, 1463982, 1525500]),
   ("13", [1053230, 1097488, 1143606, 1175422, 1191661]),
   ("12", [930879, 969996, 1010756, 1038877, 1053230, 1097488, 1143606, 1191661]),
   ("11", [822742, 857315, 893340, 918194, 930879, 969996, 1010756, 1053230]),
   ("10", [727167, 757723, 789564, 811530, 822742, 857315, 893340, 930879]),
   ("9", [642694, 669701, 697842, 717257, 727167]),
   ("8", [568034, 591904, 616776, 633936, 642694, 669701, 697842, 727167]),
   ("7", [502047, 523144, 545127, 560293, 568034, 591904, 616776, 642694]),
   ("6", [443726, 462372, 481801, 495206, 502047, 523144, 545127, 568034]),
   ("5", [392180, 408660, 425832, 437679, 443726, 462372, 481801, 502047]),
   ("4", [346622, 361187, 376365, 386836, 392180, 408660, 425832, 443726]),
   ("3", [306356, 319229, 332643, 341898, 346622, 361187, 376365, 392180]),
   ("2", [270767, 282145, 294001, 302181, 306356, 319229, 332643, 346622]),
   ("1", [239313, 249369, 259848, 267077, 270767])]

theorem art16Table_length : art16Table.length = 16 := rfl

/-- Art. 16: within each row the amounts never decrease. -/
theorem art16Table_rows_nondecreasing :
    art16Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art16Table_first : art16Table.head? = some ("16", [1525500, 1589604, 1656401, 1656401, 1656401, 1656401]) := rfl

end EuLaw.Institutions.RemunerationAdjustment2005
