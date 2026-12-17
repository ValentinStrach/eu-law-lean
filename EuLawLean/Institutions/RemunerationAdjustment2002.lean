import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2265/2002: remuneration and pensions adjustment, 2002

Source: Council Regulation (EC, ECSC, Euratom) No 2265/2002 of 16 December 2002 adjusting
with effect from 1 July 2002 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 347, 20.12.2002, p. 1,
ELI <http://data.europa.eu/eli/reg/2002/2265/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32002R2265>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each proved an increase; the
  salary table is read from the OJ PDF (completion section).
* Art. 2: the salary table for other servants is read from the OJ PDF (completion section).
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered.
* Art. 4: the pension cutoff of 1 July 2002, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 2001 replaced by 1 July 2002, proved later.
* Art. 6(1): the 16 May 2002 weighting list proved empty (the text says "none");
  Art. 6(2) weightings table is read from the OJ PDF (completion section); Art. 6(3) pension weightings and the
  Regulation 2175/88 articles kept.
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,628955 in millionths, proved between 4 and 5 and above
  the 2000 factor 4,367713.
* Art. 10: entry into force on 21 December 2002, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; tables read from the OJ PDF.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2002

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

def replacements : List Replacement :=
  [⟨18072, 18433⟩, ⟨23273, 23738⟩, ⟨41575, 42407⟩, ⟨20798, 21214⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 11063
def fixedAllowanceC13 : Nat := 16962

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2002, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2002, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2002, 7, 2⟩ = false := by decide

theorem replaced_date_later : (⟨2001, 7, 1⟩ : Date) < ⟨2002, 7, 1⟩ := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): no country is listed for 16 May 2002, the text says "none". -/
def earlyWeightings : List (String × Nat) := []

theorem early_weightings_empty : earlyWeightings.length = 0 := rfl

def generalDate : Date := ⟨2002, 7, 1⟩
def earlyDate : Date := ⟨2002, 5, 16⟩

theorem early_before_general : earlyDate < generalDate := by decide

/-- Art. 6(3): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [32067, 48399, 52920, 72147]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    32067 < 48399 ∧ 48399 < 52920 ∧ 52920 < 72147 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 72147 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4628955
def factor2000 : Nat := 4367713

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_2000_factor : factor2000 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2002, 12, 20⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2002, 12, 21⟩ := by decide

theorem retroactive_early : earlyDate < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 July 2002. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art1Table : List (String × List Nat) :=
  [("A1", [1217952, 1282651, 1347350, 1412049, 1476748, 1541447]),
   ("A2", [1080833, 1142571, 1204309, 1266047, 1327785, 1389523]),
   ("A 3/LA 3", [895125, 949128, 1003131, 1057134, 1111137, 1165140, 1219143, 1273146]),
   ("A 4/LA 4", [752000, 794150, 836300, 878450, 920600, 962750, 1004900, 1047050]),
   ("A 5/LA 5", [619987, 656717, 693447, 730177, 766907, 803637, 840367, 877097]),
   ("A 6/LA 6", [535785, 565018, 594251, 623484, 652717, 681950, 711183, 740416]),
   ("A 7/LA 7", [461202, 484151, 507100, 530049, 552998, 575947]),
   ("A 8/LA 8", [407892, 424342]),
   ("B1", [535785, 565018, 594251, 623484, 652717, 681950, 711183, 740416]),
   ("B2", [464216, 485980, 507744, 529508, 551272, 573036, 594800, 616564]),
   ("B3", [389381, 407478, 425575, 443672, 461769, 479866, 497963, 516060]),
   ("B4", [336780, 352474, 368168, 383862, 399556, 415250, 430944, 446638]),
   ("B5", [301037, 313737, 326437, 339137]),
   ("C1", [343501, 357353, 371205, 385057, 398909, 412761, 426613, 440465]),
   ("C2", [298774, 311468, 324162, 336856, 349550, 362244, 374938, 387632]),
   ("C3", [278700, 289575, 300450, 311325, 322200, 333075, 343950, 354825]),
   ("C4", [251827, 262028, 272229, 282430, 292631, 302832, 313033, 323234]),
   ("C5", [232200, 241715, 251230, 260745]),
   ("D1", [262421, 273895, 285369, 296843, 308317, 319791, 331265, 342739]),
   ("D2", [239277, 249468, 259659, 269850, 280041, 290232, 300423, 310614]),
   ("D3", [222704, 232236, 241768, 251300, 260832, 270364, 279896, 289428]),
   ("D4", [209979, 218590, 227201, 235812])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [1217952, 1282651, 1347350, 1412049, 1476748, 1541447]) := rfl

/-- Art. 2: With effect from 1 July 2002, the table of basic monthly salaries in Article 63 of the Conditions of Employment of Other Servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art2Table : List (String × List Nat) :=
  [("A I", [571830, 642662, 713494, 784326]),
   ("II", [415026, 455468, 495910, 536352]),
   ("III", [348764, 364300, 379836, 395372]),
   ("B IV", [335033, 367831, 400629, 433427]),
   ("V", [263164, 280511, 297858, 315205]),
   ("C VI", [250288, 265023, 279758, 294493]),
   ("VII", [224015, 231637, 239259, 246881]),
   ("D VIII", [202475, 214400, 226325, 238250]),
   ("IX", [194991, 197707, 200423, 203139])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [571830, 642662, 713494, 784326]) := rfl

/-- Art. 6: 1. With effect from 16 May 2002, the weightings applicable to the remuneration of officials and other servants employed in the countries and places listed below shall be as follows. Rows: label and amounts read from the printed
figures with one decimal, so tenths. -/
def art6Table : List (String × List Nat) :=
  [("Belgium", [1000]),
   ("Denmark", [1349]),
   ("Germany", [1040]),
   ("except: Bonn", [975]),
   ("Karlsruhe", [957]),
   ("Munich", [1091]),
   ("Greece", [901]),
   ("Spain", [974]),
   ("France", [1187]),
   ("Ireland", [1248]),
   ("Italy", [1054]),
   ("except: Varese", [972]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1169]),
   ("Austria", [1081]),
   ("Portugal", [901]),
   ("Finland", [1220]),
   ("Sweden", [1188]),
   ("United Kingdom", [1494]),
   ("except: Culham", [1211])]

theorem art6Table_length : art6Table.length = 20 := rfl

theorem art6Table_first : art6Table.head? = some ("Belgium", [1000]) := rfl

/-- Art. 7: With effect from 1 July 2002, the table in Article 10(1) of Annex VII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art7Table : List (String × List Nat) :=
  [("A1—A3 and LA3", [7191, 3388, 4937, 2837]),
   ("A 4 —A 8 and LA 4", [6978, 3160, 4736, 2471]),
   ("Other grades", [6331, 2948, 4075, 2038])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A1—A3 and LA3", [7191, 3388, 4937, 2837]) := rfl

end EuLaw.Institutions.RemunerationAdjustment2002
