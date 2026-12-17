import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2700/1999: remuneration and pensions adjustment, 1999

Source: Council Regulation (EC, ECSC, Euratom) No 2700/1999 of 17 December 1999 adjusting
with effect from 1 July 1999 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 327, 21.12.1999, p. 1,
ELI <http://data.europa.eu/eli/reg/1999/2700/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31999R2700>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in euro this time (unlike the 1997
  Regulation 2591/97, in Belgian francs), each replacement proved an increase; the salary
  table is read from the OJ PDF (completion section).
* Art. 2: the table of basic monthly salaries for other servants is read from the OJ PDF (completion section).
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: pensions accrued by 1 July 1999 calculated by the new table, the cutoff proved
  inclusive and the next day excluded.
* Art. 5: the date 1 July 1998 replaced by 1 July 1999, proved later.
* Art. 6(1), (2): the Ireland weighting of 112.7 % from 16 May 1999, proved earlier than
  the 1 July 1999 date, both proved retroactive to the entry into force; Art. 6(3) pension
  weightings under Art. 82(1) and Arts. 3 to 10 of Regulation 2175/88 kept (eight articles
  as data).
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,277878 in millionths, proved between 4 and 5 and proved
  above the 1997 (4,087745) and 1998 (4,165412) factors.
* Art. 10: entry into force on 22 December 1999, the day after publication.

## Assumptions and readings

* Amounts are in cents, the factor in millionths.
* Arts. 2, 6(2) and 7 replace tables the CELLAR text renders as ">TABLE>"; the tables are read from the OJ PDF.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1999

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

/-- One amount replaced in Annex VII, in cents. -/
structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the four Annex VII amounts replaced from 1 July 1999. -/
def replacements : List Replacement :=
  [⟨16587, 17035⟩, ⟨21361, 21938⟩, ⟨38161, 39191⟩, ⟨19090, 19605⟩]

theorem replacements_length : replacements.length = 4 := rfl

/-- Every replacement increases the amount. -/
theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The household allowance base is the smallest, the Art. 69 amount the largest. -/
theorem sizes_ordered :
    (replacements.map (·.oldAmount)).foldl min 1000000 = 16587 ∧
    (replacements.map (·.oldAmount)).foldl max 0 = 38161 := by decide

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: the fixed allowance for Grades C4 or C5 and for C1 to C3, in cents. -/
def fixedAllowanceC45 : Nat := 10224
def fixedAllowanceC13 : Nat := 15675

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5: pension cutoff and replaced date -/

/-- Art. 4: the cutoff of 1 July 1999, entitlement accrued by that date included. -/
def pensionCutoff : Date := ⟨1999, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨1999, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨1999, 7, 2⟩ = false := by decide

/-- Art. 5: '1 July 1998' replaced by '1 July 1999'. -/
theorem replaced_date_later : (⟨1998, 7, 1⟩ : Date) < ⟨1999, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): the Ireland weighting of 112.7 %, in basis points, from 16 May 1999. -/
def irelandWeighting : Nat := 11270
def irelandFrom : Date := ⟨1999, 5, 16⟩

/-- Art. 6(2): the other weightings from 1 July 1999. -/
def generalDate : Date := ⟨1999, 7, 1⟩

theorem ireland_earlier : irelandFrom < generalDate := by decide

/-- Art. 6(3): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl
theorem two_not_continued : 2 ∉ continuedArticles := by decide

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [29634, 44728, 48906, 66674]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    29634 < 44728 ∧ 44728 < 48906 ∧ 48906 < 66674 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 66674 := by decide

/-! ## Art. 9: the weighting factor -/

/-- Art. 9: the factor 4,277878 in millionths. -/
def amountsFactor : Nat := 4277878

/-- The 1998 factor of Regulation 2762/98 and the 1997 factor of Regulation 2591/97. -/
def factor1998 : Nat := 4165412
def factor1997 : Nat := 4087745

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide

/-- The factor increases year after year. -/
theorem factor_series : factor1997 < factor1998 ∧ factor1998 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 327 of 21 December 1999. -/
def publication : Date := ⟨1999, 12, 21⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨1999, 12, 22⟩ := by decide

/-- The adjustment dates precede the entry into force: retroactive adjustment. -/
theorem retroactive_ireland : irelandFrom < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 July 1999. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art1Table : List (String × List Nat) :=
  [("A1", [1125579, 1185371, 1245163, 1304955, 1364747, 1424539]),
   ("A2", [998858, 1055913, 1112968, 1170023, 1227078, 1284133]),
   ("A 3/LA 3", [827236, 877143, 927050, 976957, 1026864, 1076771, 1126678, 1176585]),
   ("A 4/LA 4", [694966, 733920, 772874, 811828, 850782, 889736, 928690, 967644]),
   ("A 5/LA 5", [572965, 606909, 640853, 674797, 708741, 742685, 776629, 810573]),
   ("A 6/LA 6", [495149, 522165, 549181, 576197, 603213, 630229, 657245, 684261]),
   ("A 7/LA 7", [426223, 447431, 468639, 489847, 511055, 532263]),
   ("A 8/LA 8", [376956, 392158]),
   ("B1", [495149, 522165, 549181, 576197, 603213, 630229, 657245, 684261]),
   ("B2", [429009, 449122, 469235, 489348, 509461, 529574, 549687, 569800]),
   ("B3", [359848, 376572, 393296, 410020, 426744, 443468, 460192, 476916]),
   ("B4", [311237, 325740, 340243, 354746, 369249, 383752, 398255, 412758]),
   ("B5", [278205, 289942, 301679, 313416]),
   ("C1", [317449, 330250, 343051, 355852, 368653, 381454, 394255, 407056]),
   ("C2", [276114, 287845, 299576, 311307, 323038, 334769, 346500, 358231]),
   ("C3", [257562, 267613, 277664, 287715, 297766, 307817, 317868, 327919]),
   ("C4", [232727, 242154, 251581, 261008, 270435, 279862, 289289, 298716]),
   ("C5", [214589, 223382, 232175, 240968]),
   ("D1", [242517, 253121, 263725, 274329, 284933, 295537, 306141, 316745]),
   ("D2", [221129, 230547, 239965, 249383, 258801, 268219, 277637, 287055]),
   ("D3", [205813, 214622, 223431, 232240, 241049, 249858, 258667, 267476]),
   ("D4", [194054, 202012, 209970, 217928])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [1125579, 1185371, 1245163, 1304955, 1364747, 1424539]) := rfl

/-- Art. 2: With effect from 1 July 1999, the table of basic monthly salaries in Article 63 of the Conditions of Employment of Other Servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art2Table : List (String × List Nat) :=
  [("A I", [528460, 593919, 659378, 724837]),
   ("II", [383548, 420922, 458296, 495670]),
   ("III", [322312, 336670, 351028, 365386]),
   ("B IV", [309623, 339934, 370245, 400556]),
   ("V", [243204, 259235, 275266, 291297]),
   ("C VI", [231305, 244923, 258541, 272159]),
   ("VII", [207025, 214069, 221113, 228157]),
   ("D VIII", [187118, 198139, 209160, 220181]),
   ("IX", [180202, 182712, 185222, 187732])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [528460, 593919, 659378, 724837]) := rfl

/-- Art. 6: 1. With effect from 16 May 1999, the weightings applicable to the remuneration of officials and other servants employed in the countries and places listed below shall be as follows. Rows: label and amounts read from the printed
figures with one decimal, so tenths. -/
def art6Table : List (String × List Nat) :=
  [("Ireland", [1127]),
   ("Belgium", [1000]),
   ("Denmark", [1317]),
   ("Germany", [1076]),
   ("except: Bonn", [1017]),
   ("Karlsruhe", [988]),
   ("Munich", [1088]),
   ("Greece", [865]),
   ("Spain", [923]),
   ("France", [1188]),
   ("Ireland", [1097]),
   ("Italy", [1013]),
   ("except: Varese", [947]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1144]),
   ("Austria", [1102]),
   ("Portugal", [854]),
   ("Finland", [1178]),
   ("Sweden", [1200]),
   ("United Kingdom", [1565]),
   ("except: Culham", [1238])]

theorem art6Table_length : art6Table.length = 21 := rfl

theorem art6Table_first : art6Table.head? = some ("Ireland", [1127]) := rfl

/-- Art. 7: With effect from 1 July 1999, the table in Article 10(1) of Annex VII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art7Table : List (String × List Nat) :=
  [("A 1-A 3 & LA 3", [6645, 3131, 4562, 2622]),
   ("A 4-A 8 & LA 4-LA 8", [6449, 2920, 4376, 2284]),
   ("Other grades", [5851, 2724, 3765, 1884])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A 1-A 3 & LA 3", [6645, 3131, 4562, 2622]) := rfl

end EuLaw.Institutions.RemunerationAdjustment1999
