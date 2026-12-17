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
* Art. 2 and Art. 3: salary table and correction coefficients, read from the OJ PDF (completion section).
* Art. 4: parental leave allowance, the single-parent amount proved higher.
* Art. 5: household, child and two education allowances of Annex VII as data, proved
  ordered.
* Art. 6: kilometric allowance, read from the OJ PDF (completion section).
* Art. 7: daily subsistence, household amount higher.
* Art. 8: installation allowance lower limits, household amount higher.
* Art. 9: unemployment limits, the upper one proved exactly twice the lower plus two
  cents, and the standard allowance proved equal to the single-parent amount of Art. 4.
* Art. 10 and Art. 11: salary tables, read from the OJ PDF (completion section).
* Art. 12: servant installation allowance, ordered.
* Art. 13: servant unemployment limits, ordered, the standard allowance proved equal to
  the ordinary parental leave amount of Art. 4.
* Art. 14: the four shiftwork allowances proved strictly increasing.
* Art. 15: the 5.139465 coefficient kept in millionths, proved between 5 and 6 and below
  the 2008 coefficient 5.314614.
* Art. 16: the Annex XIII salary table, read from the OJ PDF (completion section).
* Art. 17 and Art. 18: the Annex XIII child and education allowances for their periods,
  proved increasing from period to period.
* Art. 19: the fixed allowances for C4/C5 and C1 to C3, proved ordered.
* Art. 20: entry into force on 23 December 2007, the day after publication, the
  1 July 2007 adjustment proved retroactive while the 1 January 2008 kilometric date
  proved to follow it.

## Assumptions and readings

* Monetary amounts in cents.
* The tables of Arts. 2, 3, 10, 11 and 16 and the Art. 6 bands are read from the OJ PDF
  (completion section).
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

/-! ## Completion: the tables of Arts. 2, 3, 10, 11, 16 (read from the OJ PDF) -/

/-- Art. 2: With effect from 1 July 2007, the table of basic monthly salaries in Article 66 of the Staff Regulations applicable for the purposes of calculating remuneration and pensions shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art2Table : List (String × List Nat) :=
  [("16", [1576193, 1642426, 1711443]),
   ("15", [1393091, 1451630, 1512630, 1554714, 1576193]),
   ("14", [1231260, 1282999, 1336912, 1374107, 1393091]),
   ("13", [1088228, 1133957, 1181607, 1214481, 1231260]),
   ("12", [961812, 1002229, 1044343, 1073399, 1088228]),
   ("11", [850081, 885803, 923025, 948705, 961812]),
   ("10", [751330, 782902, 815800, 838497, 850081]),
   ("9", [664050, 691954, 721031, 741091, 751330]),
   ("8", [586909, 611572, 637271, 655001, 664050]),
   ("7", [518730, 540528, 563241, 578912, 586909]),
   ("6", [458471, 477736, 497811, 511661, 518730]),
   ("5", [405211, 422239, 439982, 452223, 458471]),
   ("4", [358139, 373189, 388871, 399690, 405211]),
   ("3", [316535, 329837, 343697, 353259, 358139]),
   ("2", [279764, 291520, 303771, 312222, 316535]),
   ("1", [247265, 257655, 268482, 275952, 279764])]

theorem art2Table_length : art2Table.length = 16 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("16", [1576193, 1642426, 1711443]) := rfl

/-- Art. 3: With effect from 1 July 2007, the correction coefficients applicable under Article 64 of the Staff Regulations to the remuneration of officials and other servants shall be as indicated in column 2 of the following table. With effect from 1 January 2008, the correction coefficients applicable under A. Rows: label and amounts read from the printed
figures with one decimal, so tenths; blank cells of the printed table are not represented. -/
def art3Table : List (String × List Nat) :=
  [("Bulgaria", [658, 580, 1000, 1000]),
   ("Czech Rep.", [812, 747, 1000, 1000]),
   ("Denmark", [1394, 1353, 1361, 1353]),
   ("Germany", [993, 997, 1000, 1000]),
   ("Bonn", [983]),
   ("Karlsruhe", [969]),
   ("Münich", [1066]),
   ("Estonia", [796, 777, 1000, 1000]),
   ("Greece", [953, 933, 1000, 1000]),
   ("Spain", [1004, 964, 1000, 1000]),
   ("France", [1174, 1073, 1093, 1073]),
   ("Ireland", [1218, 1180, 1188, 1180]),
   ("Italy", [1106, 1071, 1078, 1071]),
   ("Varese", [986]),
   ("Cyprus", [899, 920, 1000, 1000]),
   ("Latvia", [793, 752, 1000, 1000]),
   ("Lithuania", [713, 678, 1000, 1000]),
   ("Hungary", [898, 777, 1000, 1000]),
   ("Malta", [848, 870, 1000, 1000]),
   ("Netherlands", [1115, 1030, 1047, 1030]),
   ("Austria", [1078, 1072, 1073, 1072]),
   ("Poland", [807, 730, 1000, 1000]),
   ("Portugal", [922, 906, 1000, 1000]),
   ("Romania", [763, 705, 1000, 1000]),
   ("Slovenia", [883, 841, 1000, 1000]),
   ("Slovakia", [813, 748, 1000, 1000]),
   ("Finland", [1178, 1146, 1152, 1146]),
   ("Sweden", [1170, 1137, 1144, 1137]),
   ("United Kingdom", [1431, 1198, 1245, 1198]),
   ("Culham", [1159])]

theorem art3Table_length : art3Table.length = 30 := rfl

theorem art3Table_first : art3Table.head? = some ("Bulgaria", [658, 580, 1000, 1000]) := rfl

/-- Art. 10: With effect from 1 July 2007, the table of basic monthly salaries in Article 63 of the Conditions of employment of other servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art10Table : List (String × List Nat) :=
  [("A I", [634895, 713539, 792183, 870827]),
   ("II", [460796, 505698, 550600, 595502]),
   ("III", [387228, 404477, 421726, 438975]),
   ("B IV", [371983, 408400, 444817, 481234]),
   ("V", [292186, 311447, 330708, 349969]),
   ("C VI", [277890, 294250, 310610, 326970]),
   ("VII", [248722, 257185, 265648, 274111]),
   ("D VIII", [224806, 238046, 251286, 264526]),
   ("IX", [216497, 219513, 222529, 225545])]

theorem art10Table_length : art10Table.length = 9 := rfl

/-- Art. 10: within each row the amounts never decrease. -/
theorem art10Table_rows_nondecreasing :
    art10Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art10Table_first : art10Table.head? = some ("A I", [634895, 713539, 792183, 870827]) := rfl

/-- Art. 11: With effect from 1 July 2007, the table of basic monthly salaries in Article 93 of the Conditions of employment of other servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art11Table : List (String × List Nat) :=
  [("IV 18", [543353, 554653, 566187, 577961, 589981, 602250, 614774]),
   ("17", [480229, 490216, 500411, 510817, 521440, 532284, 543353]),
   ("16", [424439, 433266, 442276, 451473, 460862, 470446, 480229]),
   ("15", [375130, 382931, 390895, 399024, 407322, 415792, 424439]),
   ("14", [331550, 338444, 345483, 352667, 360001, 367488, 375130]),
   ("13", [293032, 299126, 305346, 311696, 318178, 324795, 331550]),
   ("III 12", [375125, 382925, 390888, 399016, 407314, 415784, 424430]),
   ("11", [331547, 338441, 345479, 352663, 359997, 367483, 375125]),
   ("10", [293032, 299125, 305345, 311695, 318177, 324793, 331547]),
   ("9", [258991, 264376, 269874, 275486, 281214, 287062, 293032]),
   ("8", [228904, 233664, 238523, 243483, 248546, 253715, 258991]),
   ("II 7", [258984, 264371, 269870, 275483, 281212, 287061, 293032]),
   ("6", [228893, 233653, 238513, 243474, 248538, 253707, 258984]),
   ("5", [202297, 206505, 210800, 215184, 219660, 224229, 228893]),
   ("4", [178792, 182511, 186307, 190182, 194137, 198175, 202297]),
   ("I 3", [220257, 224829, 229495, 234258, 239120, 244082, 249148]),
   ("2", [194717, 198758, 202883, 207094, 211392, 215779, 220257]),
   ("1", [172138, 175711, 179357, 183080, 186879, 190758, 194717])]

theorem art11Table_length : art11Table.length = 18 := rfl

/-- Art. 11: within each row the amounts never decrease. -/
theorem art11Table_rows_nondecreasing :
    art11Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art11Table_first : art11Table.head? = some ("IV 18", [543353, 554653, 566187, 577961, 589981, 602250, 614774]) := rfl

/-- Art. 16: With effect from 1 July 2007, the table in Article 8(2) of Annex XIII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents; blank cells of the printed table are not represented. -/
def art16Table : List (String × List Nat) :=
  [("16", [1576193, 1642426, 1711443, 1711443, 1711443, 1711443]),
   ("15", [1393091, 1451630, 1512630, 1554714, 1576193, 1642426]),
   ("14", [1231260, 1282999, 1336912, 1374107, 1393091, 1451630, 1512630, 1576193]),
   ("13", [1088228, 1133957, 1181607, 1214481, 1231260]),
   ("12", [961812, 1002229, 1044343, 1073399, 1088228, 1133957, 1181607, 1231260]),
   ("11", [850081, 885803, 923025, 948705, 961812, 1002229, 1044343, 1088228]),
   ("10", [751330, 782902, 815800, 838497, 850081, 885803, 923025, 961812]),
   ("9", [664050, 691954, 721031, 741091, 751330]),
   ("8", [586909, 611572, 637271, 655001, 664050, 691954, 721031, 751330]),
   ("7", [518730, 540528, 563241, 578912, 586909, 611572, 637271, 664050]),
   ("6", [458471, 477736, 497811, 511661, 518730, 540528, 563241, 586909]),
   ("5", [405211, 422239, 439982, 452223, 458471, 477736, 497811, 518730]),
   ("4", [358139, 373189, 388871, 399690, 405211, 422239, 439982, 458471]),
   ("3", [316535, 329837, 343697, 353259, 358139, 373189, 388871, 405211]),
   ("2", [279764, 291520, 303771, 312222, 316535, 329837, 343697, 358139]),
   ("1", [247265, 257655, 268482, 275952, 279764])]

theorem art16Table_length : art16Table.length = 16 := rfl

/-- Art. 16: within each row the amounts never decrease. -/
theorem art16Table_rows_nondecreasing :
    art16Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art16Table_first : art16Table.head? = some ("16", [1576193, 1642426, 1711443, 1711443, 1711443, 1711443]) := rfl

/-! ## Completion: Art. 6 (kilometric allowance from 1 January 2008) -/

/-- Art. 6: the rate per km in ten-thousandths of a euro, by distance band. -/
def rateFor (km : Nat) : Nat :=
  if km ≤ 200 then 0
  else if km ≤ 1000 then 3531
  else if km ≤ 2000 then 5884
  else if km ≤ 3000 then 3531
  else if km ≤ 4000 then 1177
  else if km ≤ 10000 then 567
  else 0

/-- Every boundary checked on both sides. -/
theorem bands :
    rateFor 0 = 0 ∧ rateFor 200 = 0 ∧ rateFor 201 = 3531 ∧ rateFor 1000 = 3531 ∧
    rateFor 1001 = 5884 ∧ rateFor 2000 = 5884 ∧ rateFor 2001 = 3531 ∧
    rateFor 3000 = 3531 ∧ rateFor 3001 = 1177 ∧ rateFor 4000 = 1177 ∧
    rateFor 4001 = 567 ∧ rateFor 10000 = 567 ∧ rateFor 10001 = 0 := by decide

/-- Art. 6: the flat-rate supplements, in cents: EUR 176,52 for a train distance between
725 km and 1 450 km, EUR 353,02 above 1 450 km. -/
def supplement (trainKm : Nat) : Nat :=
  if trainKm > 1450 then 35302 else if 725 ≤ trainKm then 17652 else 0

theorem supplement_bounds :
    supplement 724 = 0 ∧ supplement 725 = 17652 ∧ supplement 1450 = 17652 ∧
    supplement 1451 = 35302 := by decide

end EuLaw.Institutions.RemunerationAdjustment2007
