import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2581/2001: remuneration and pensions adjustment, 2001

Source: Council Regulation (EC, ECSC, Euratom) No 2581/2001 of 19 December 2001 adjusting
with effect from 1 July 2001 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 345, 29.12.2001, p. 1,
ELI <http://data.europa.eu/eli/reg/2001/2581/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32001R2581>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is read from the OJ PDF (completion section).
* Art. 2: the salary table for other servants is read from the OJ PDF (completion section).
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 July 2001, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2000 replaced by 1 July 2001, proved later.
* Art. 6(1): the Ireland (126.6 %) and Greece (90.4 %) weightings from 16 May 2001, kept as
  data, the Ireland one proved above the Brussels 100 % reference and the Greece one below,
  both from a date proved earlier than the 1 July 2001 general date.
* Art. 6(2) weightings table is read from the OJ PDF (completion section); Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,538191 in millionths, proved between 4 and 5 and above
  the 2000 factor 4,367713.
* Art. 10: entry into force on 30 December 2001, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, weightings in basis points, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; tables read from the OJ PDF.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2001

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨17427, 18072⟩, ⟨22443, 23273⟩, ⟨40092, 41575⟩, ⟨20056, 20798⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 10846
def fixedAllowanceC13 : Nat := 16629

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2001, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2001, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2001, 7, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2000, 7, 1⟩ : Date) < ⟨2001, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): the two weightings from 16 May 2001, in basis points. -/
def irelandWeighting : Nat := 12660
def greeceWeighting : Nat := 9040

theorem ireland_above_brussels : 10000 < irelandWeighting := by decide
theorem greece_below_brussels : greeceWeighting < 10000 := by decide

def earlyDate : Date := ⟨2001, 5, 16⟩
def generalDate : Date := ⟨2001, 7, 1⟩

theorem early_before_general : earlyDate < generalDate := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [31438, 47450, 51882, 70732]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    31438 < 47450 ∧ 47450 < 51882 ∧ 51882 < 70732 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 70732 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4538191
def factor2000 : Nat := 4367713

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2000_factor : factor2000 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2001, 12, 29⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2001, 12, 30⟩ := by decide

theorem retroactive_early : earlyDate < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 July 2001. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art1Table : List (String × List Nat) :=
  [("A1", [1194071, 1257501, 1320931, 1384361, 1447791, 1511221]),
   ("A2", [1059640, 1120167, 1180694, 1241221, 1301748, 1362275]),
   ("A 3/LA 3", [877574, 930518, 983462, 1036406, 1089350, 1142294, 1195238, 1248182]),
   ("A 4/LA 4", [737255, 778579, 819903, 861227, 902551, 943875, 985199, 1026523]),
   ("A 5/LA 5", [607830, 643840, 679850, 715860, 751870, 787880, 823890, 859900]),
   ("A 6/LA 6", [525279, 553939, 582599, 611259, 639919, 668579, 697239, 725899]),
   ("A 7/LA 7", [452159, 474658, 497157, 519656, 542155, 564654]),
   ("A 8/LA 8", [399894, 416021]),
   ("B1", [525279, 553939, 582599, 611259, 639919, 668579, 697239, 725899]),
   ("B2", [455114, 476451, 497788, 519125, 540462, 561799, 583136, 604473]),
   ("B3", [381746, 399488, 417230, 434972, 452714, 470456, 488198, 505940]),
   ("B4", [330176, 345562, 360948, 376334, 391720, 407106, 422492, 437878]),
   ("B5", [295134, 307585, 320036, 332487]),
   ("C1", [336766, 350346, 363926, 377506, 391086, 404666, 418246, 431826]),
   ("C2", [292916, 305361, 317806, 330251, 342696, 355141, 367586, 380031]),
   ("C3", [273235, 283897, 294559, 305221, 315883, 326545, 337207, 347869]),
   ("C4", [246889, 256890, 266891, 276892, 286893, 296894, 306895, 316896]),
   ("C5", [227647, 236975, 246303, 255631]),
   ("D1", [257275, 268524, 279773, 291022, 302271, 313520, 324769, 336018]),
   ("D2", [234585, 244576, 254567, 264558, 274540, 284540, 294531, 304522]),
   ("D3", [218337, 227682, 237027, 246372, 255717, 265062, 274407, 283752]),
   ("D4", [205862, 214304, 222746, 231188])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [1194071, 1257501, 1320931, 1384361, 1447791, 1511221]) := rfl

/-- Art. 2: With effect from 1 July 2001, the table of basic monthly salaries in Article 63 of the Conditions of Employment of Other Servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art2Table : List (String × List Nat) :=
  [("A I", [560618, 630061, 699504, 768947]),
   ("II", [406888, 446537, 486186, 525835]),
   ("III", [341925, 357156, 372387, 387618]),
   ("B IV", [328464, 360619, 392774, 424929]),
   ("V", [258004, 275011, 292018, 309025]),
   ("C VI", [245380, 259826, 274272, 288718]),
   ("VII", [219623, 227096, 234569, 242042]),
   ("D VIII", [198505, 210196, 221887, 233578]),
   ("IX", [191168, 193831, 196494, 199157])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [560618, 630061, 699504, 768947]) := rfl

/-- Art. 6: 1. With effect from 16 May 2001, the weightings applicable to the remuneration of officials and other servants employed in the countries and places listed below shall be as follows. Rows: label and amounts read from the printed
figures with one decimal, so tenths. -/
def art6Table : List (String × List Nat) :=
  [("Ireland", [1266]),
   ("Greece", [904]),
   ("Belgium", [1000]),
   ("Denmark", [1330]),
   ("Germany", [1051]),
   ("except: Bonn", [983]),
   ("Karlsruhe", [958]),
   ("Munich", [1084]),
   ("Greece", [872]),
   ("Spain", [953]),
   ("France", [1178]),
   ("Ireland", [1221]),
   ("Italy", [1031]),
   ("except: Varese", [956]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1152]),
   ("Austria", [1085]),
   ("Portugal", [886]),
   ("Finland", [1221]),
   ("Sweden", [1166]),
   ("United Kingdom", [1640]),
   ("except: Culham", [1320])]

theorem art6Table_length : art6Table.length = 22 := rfl

theorem art6Table_first : art6Table.head? = some ("Ireland", [1266]) := rfl

/-- Art. 7: With effect from 1 July 2001, the table in Article 10(1) of Annex VII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art7Table : List (String × List Nat) :=
  [("A1—A3 and LA3", [7050, 3322, 4840, 2781]),
   ("A 4 —A 8 and LA 4", [6841, 3098, 4643, 2423]),
   ("Other grades", [6207, 2890, 3995, 1998])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A1—A3 and LA3", [7050, 3322, 4840, 2781]) := rfl

end EuLaw.Institutions.RemunerationAdjustment2001
