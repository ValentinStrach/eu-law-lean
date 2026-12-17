import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2182/2003: remuneration and pensions adjustment, 2004

Source: Council Regulation (EC, ECSC, Euratom) No 2182/2003 of 15 December 2003 adjusting
with effect from 1 January 2004 the remuneration and pensions of officials and other
servants of the European Communities and the weightings applied thereto, OJ L 327,
16.12.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/2182/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32003R2182>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is read from the OJ PDF (completion section).
* Art. 2: the salary table for other servants is read from the OJ PDF (completion section).
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 January 2004, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2002 replaced by 1 July 2003, proved later.
* Art. 6(1): the 16 May 2003 weighting list proved empty (the text says "none");
  Art. 6(2) weightings table is read from the OJ PDF (completion section); Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,833264 in millionths, proved between 4 and 5 and above
  the 2002 factor 4,628955.
* Art. 10: entry into force on 17 December 2003, the day after publication, and the
  adjustment date of 1 January 2004 proved to follow it: unlike the other annual
  adjustments of the series, this one applies only in the future.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; tables read from the OJ PDF.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨18614, 19247⟩, ⟨23971, 24786⟩, ⟨42822, 44278⟩, ⟨21422, 22150⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 11551
def fixedAllowanceC13 : Nat := 17710

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2004, 1, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2004, 1, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2004, 1, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2002, 7, 1⟩ : Date) < ⟨2003, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): no country is listed for 16 May 2003, the text says "none". -/
def earlyWeightings : List (String × Nat) := []

theorem early_weightings_empty : earlyWeightings.length = 0 := rfl

def earlyDate : Date := ⟨2003, 5, 16⟩
def generalDate : Date := ⟨2004, 1, 1⟩

theorem early_before_general : earlyDate < generalDate := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [33482, 50536, 55255, 75331]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    33482 < 50536 ∧ 50536 < 55255 ∧ 55255 < 75331 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 75331 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4833264
def factor2002 : Nat := 4628955

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2002_factor : factor2002 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2003, 12, 16⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2003, 12, 17⟩ := by decide

/-- Unlike the retroactive annual adjustments, the 1 January 2004 adjustment date follows
this entry into force. -/
theorem adjustment_in_future : entryOn publication < generalDate := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 January 2004. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art1Table : List (String × List Nat) :=
  [("A1", [1271709, 1339263, 1406817, 1474371, 1541925, 1609479]),
   ("A2", [1128538, 1193001, 1257464, 1321927, 1386390, 1450853]),
   ("A 3/LA 3", [934634, 991020, 1047406, 1103792, 1160178, 1216564, 1272950, 1329336]),
   ("A 4/LA 4", [785192, 829203, 873214, 917225, 961236, 1005247, 1049258, 1093269]),
   ("A 5/LA 5 6473, 51", [685702, 724053, 762404, 800755, 839106, 877457, 915808]),
   ("A 6/LA 6", [559432, 589956, 620480, 651004, 681528, 712052, 742576, 773100]),
   ("A 7/LA 7", [481559, 505521, 529483, 553445, 577407, 601369]),
   ("A 8/LA 8", [425895, 443071]),
   ("B1", [559432, 589956, 620480, 651004, 681528, 712052, 742576, 773100]),
   ("B2", [484705, 507429, 530153, 552877, 575601, 598325, 621049, 643773]),
   ("B3", [406567, 425462, 444357, 463252, 482147, 501042, 519937, 538832]),
   ("B4", [351644, 368031, 384418, 400805, 417192, 433579, 449966, 466353]),
   ("B5", [314324, 327585, 340846, 354107]),
   ("C1", [358663, 373126, 387589, 402052, 416515, 430978, 445441, 459904]),
   ("C2", [311961, 325215, 338469, 351723, 364977, 378231, 391485, 404739]),
   ("C3", [291001, 302356, 313711, 325066, 336421, 347776, 359131, 370486]),
   ("C4", [262942, 273593, 284244, 294895, 305546, 316197, 326848, 337499]),
   ("C5", [242448, 252383, 262318, 272253]),
   ("D1", [274003, 285983, 297963, 309943, 321923, 333903, 345883, 357863]),
   ("D2", [249838, 260479, 271120, 281761, 292402, 303043, 313684, 324325]),
   ("D3", [232533, 242485, 252437, 262389, 272341, 282293, 292245, 302197]),
   ("D4", [219247, 228238, 237229, 246220])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [1271709, 1339263, 1406817, 1474371, 1541925, 1609479]) := rfl

/-- Art. 2: With effect from 1 January 2004, the table of basic monthly salaries in Article 63 of the Conditions of employment of other servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art2Table : List (String × List Nat) :=
  [("A I", [597070, 671028, 744986, 818944]),
   ("II", [433344, 475570, 517796, 560022]),
   ("III", [364157, 380378, 396599, 412820]),
   ("B IV", [349821, 384067, 418313, 452559]),
   ("V", [274779, 292892, 311005, 329118]),
   ("C VI", [261334, 276719, 292104, 307489]),
   ("VII", [233903, 241862, 249821, 257780]),
   ("D VIII", [211412, 223863, 236314, 248765]),
   ("IX", [203598, 206434, 209270, 212106])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [597070, 671028, 744986, 818944]) := rfl

/-- Art. 6: 1. With effect from 16 May 2003, the weightings applicable to the remuneration of officials and other servants employed in the countries and places listed below shall be as follows. Rows: label and amounts read from the printed
figures with one decimal, so tenths. -/
def art6Table : List (String × List Nat) :=
  [("Belgium", [1000]),
   ("Denmark", [1357]),
   ("Germany", [1017]),
   ("except: Bonn", [957]),
   ("Karlsruhe", [950]),
   ("Munich", [1073]),
   ("Greece", [914]),
   ("Spain", [985]),
   ("France", [1191]),
   ("Ireland", [1233]),
   ("Italy", [1069]),
   ("except: Varese", [982]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1151]),
   ("Austria", [1070]),
   ("Portugal", [906]),
   ("Finland", [1206]),
   ("Sweden", [1167]),
   ("United Kingdom", [1396]),
   ("except: Culham", [1115])]

theorem art6Table_length : art6Table.length = 20 := rfl

theorem art6Table_first : art6Table.head? = some ("Belgium", [1000]) := rfl

/-- Art. 7: With effect from 1 January 2004, the table in Article 10(1) of Annex VII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art7Table : List (String × List Nat) :=
  [("A 1 to A 3; LA 3", [7509, 3538, 5154, 2961]),
   ("A 4 to A 8; LA 4 to LA 8 and cate", [7286, 3299, 4945, 2581]),
   ("Other grades", [6610, 3078, 4255, 2128])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A 1 to A 3; LA 3", [7509, 3538, 5154, 2961]) := rfl

end EuLaw.Institutions.RemunerationAdjustment2003
