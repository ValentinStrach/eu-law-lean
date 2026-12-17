import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2804/2000: remuneration and pensions adjustment, 2000

Source: Council Regulation (EC, ECSC, Euratom) No 2804/2000 of 18 December 2000 adjusting
with effect from 1 July 2000 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 326, 22.12.2000, p. 1,
ELI <http://data.europa.eu/eli/reg/2000/2804/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32000R2804>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the tables for one reference date, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Annex VII amounts replaced, in cents, each replacement proved an
  increase and the old values proved to be exactly the new values of the 1999
  Regulation 2700/1999 (the annual series chains); the salary table is read from the OJ PDF (completion section).
* Art. 2: the salary table for other servants is read from the OJ PDF (completion section).
* Art. 3: the fixed allowances for Grades C4 or C5 and C1 to C3, proved ordered and both
  above their 1999 values.
* Art. 4: the pension cutoff of 1 July 2000, proved inclusive, the next day excluded.
* Art. 5: the date 1 July 1999 replaced by 1 July 2000, proved later; and the payment of
  Greek remuneration in euro from 1 January 2001, proved to come after the entry into
  force.
* Art. 6(1): the Ireland weighting of 118.9 % from 16 May 2000, proved earlier than the
  1 July 2000 date; Art. 6(3) pension weightings and Arts. 3 to 10 of Regulation 2175/88
  kept (eight articles as data).
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the weighting factor 4,367713 in millionths, proved between 4 and 5 and above
  the 1999 factor 4,277878.
* Art. 10: entry into force on 23 December 2000, the day after publication, both
  adjustment dates proved retroactive.

## Assumptions and readings

* Amounts in cents, factors in millionths.
* Arts. 2, 6(2) and 7 replace tables rendered as placeholders; tables read from the OJ PDF.
-/

namespace EuLaw.Institutions.RemunerationAdjustment2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the four Annex VII amounts replaced from 1 July 2000, in cents. -/
def replacements : List Replacement :=
  [⟨17035, 17393⟩, ⟨21938, 22399⟩, ⟨39191, 40014⟩, ⟨19605, 20017⟩]

theorem replacements_length : replacements.length = 4 := rfl

theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The old values are the new values of Regulation 2700/1999: the series chains. -/
def previousYearNewAmounts : List Nat := [17035, 21938, 39191, 19605]

theorem chains_with_1999 : replacements.map (·.oldAmount) = previousYearNewAmounts := rfl

/-! ## Art. 3: fixed allowances -/

def fixedAllowanceC45 : Nat := 10439
def fixedAllowanceC13 : Nat := 16004

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

/-- Both are above the 1999 values (10224 and 15675). -/
theorem above_1999 : 10224 < fixedAllowanceC45 ∧ 15675 < fixedAllowanceC13 := by decide

/-! ## Art. 4 and Art. 5 -/

def pensionCutoff : Date := ⟨2000, 7, 1⟩

def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

theorem cutoff_included : accruedBy ⟨2000, 7, 1⟩ = true := by decide
theorem after_cutoff_excluded : accruedBy ⟨2000, 7, 2⟩ = false := by decide

/-- Art. 5: '1 July 1999' replaced by '1 July 2000'. -/
theorem replaced_date_later : (⟨1999, 7, 1⟩ : Date) < ⟨2000, 7, 1⟩ := by decide

/-- Art. 5: remuneration in Greece is paid in euro from 1 January 2001. -/
def greekEuroPayment : Date := ⟨2001, 1, 1⟩

/-! ## Art. 6: weightings -/

def irelandWeighting : Nat := 11890
def irelandFrom : Date := ⟨2000, 5, 16⟩
def generalDate : Date := ⟨2000, 7, 1⟩

theorem ireland_earlier : irelandFrom < generalDate := by decide

/-- The Ireland weighting is above the 1999 value of 112.7 %. -/
theorem ireland_above_1999 : 11270 < irelandWeighting := by decide

def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl

/-! ## Art. 8: shiftwork allowances -/

def shiftworkAllowances : List Nat := [30256, 45667, 49933, 68074]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl
theorem shiftwork_ordered :
    30256 < 45667 ∧ 45667 < 49933 ∧ 49933 < 68074 := by decide
theorem shiftwork_max : shiftworkAllowances.foldl max 0 = 68074 := by decide

/-! ## Art. 9: the weighting factor -/

def amountsFactor : Nat := 4367713
def factor1999 : Nat := 4277878

theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide
theorem above_1999_factor : factor1999 < amountsFactor := by decide

/-! ## Art. 10: entry into force -/

def publication : Date := ⟨2000, 12, 22⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2000, 12, 23⟩ := by decide

/-- Greece pays in euro after the entry into force. -/
theorem greek_euro_after_entry : entryOn publication < greekEuroPayment := by decide

theorem retroactive_ireland : irelandFrom < entryOn publication := by decide
theorem retroactive_general : generalDate < entryOn publication := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 July 2000. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art1Table : List (String × List Nat) :=
  [("A1", [1149216, 1210264, 1271312, 1332360, 1393408, 1454456]),
   ("A2", [1019834, 1078087, 1136340, 1194593, 1252846, 1311099]),
   ("A 3/LA 3", [844608, 895563, 946518, 997473, 1048428, 1099383, 1150338, 1201293]),
   ("A 4/LA 4", [709560, 749332, 789104, 828876, 868648, 908420, 948192, 987964]),
   ("A 5/LA 5", [584997, 619654, 654311, 688968, 723625, 758282, 792939, 827596]),
   ("A 6/LA 6", [505547, 533130, 560713, 588296, 615879, 643462, 671045, 698628]),
   ("A 7/LA 7", [435174, 456827, 478480, 500133, 521786, 543439]),
   ("A 8/LA 8", [384872, 400393]),
   ("B1", [505547, 533130, 560713, 588296, 615879, 643462, 671045, 698628]),
   ("B2", [438018, 458553, 479088, 499623, 520158, 540693, 561228, 581763]),
   ("B3", [367405, 384480, 401555, 418630, 435705, 452780, 469855, 486930]),
   ("B4", [317773, 332581, 347389, 362197, 377005, 391813, 406621, 421429]),
   ("B5", [284047, 296030, 308013, 319996]),
   ("C1", [324115, 337185, 350255, 363325, 376395, 389465, 402535, 415605]),
   ("C2", [281912, 293889, 305866, 317843, 329820, 341797, 353774, 365751]),
   ("C3", [262971, 273233, 283495, 293757, 304019, 314281, 324543, 334805]),
   ("C4", [237614, 247239, 256864, 266489, 276114, 285739, 295364, 304989]),
   ("C5", [219095, 228073, 237051, 246029]),
   ("D1", [247610, 258437, 269264, 280091, 290918, 301745, 312572, 323399]),
   ("D2", [225773, 235389, 245005, 254621, 264237, 273853, 283469, 293085]),
   ("D3", [210135, 219129, 228123, 237117, 246111, 255105, 264099, 273093]),
   ("D4", [198129, 206254, 214379, 222504])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [1149216, 1210264, 1271312, 1332360, 1393408, 1454456]) := rfl

/-- Art. 2: With effect from 1 July 2000, the table of basic monthly salaries in Article 63 of the Conditions of Employment of Other Servants shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art2Table : List (String × List Nat) :=
  [("A I", [539558, 606392, 673226, 740060]),
   ("II", [391603, 429762, 467921, 506080]),
   ("III", [329081, 343741, 358401, 373061]),
   ("B IV", [316125, 347073, 378021, 408969]),
   ("V", [248311, 264679, 281047, 297415]),
   ("C VI", [236162, 250066, 263970, 277874]),
   ("VII", [211373, 218565, 225757, 232949]),
   ("D VIII", [191047, 202299, 213551, 224803]),
   ("IX", [183986, 186549, 189112, 191675])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [539558, 606392, 673226, 740060]) := rfl

/-- Art. 6: 1. With effect from 16 May 2000, the weightings applicable to the remuneration of Officials and Other Servants employed in the countries and places listed below shall be as follows. Rows: label and amounts read from the printed
figures with one decimal, so tenths. -/
def art6Table : List (String × List Nat) :=
  [("Ireland", [1189]),
   ("Belgium", [1000]),
   ("Denmark", [1324]),
   ("Germany", [1069]),
   ("except: Bonn", [1002]),
   ("Karlsruhe", [974]),
   ("Munich", [1080]),
   ("Greece", [846]),
   ("Spain", [938]),
   ("France", [1176]),
   ("Ireland", [1165]),
   ("Italy", [1019]),
   ("except: Varese", [953]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1145]),
   ("Austria", [1106]),
   ("Portugal", [872]),
   ("Finland", [1205]),
   ("Sweden", [1259]),
   ("United Kingdom", [1603]),
   ("except: Culham", [1276]),
   ("Servants employed in Greece shall be", [836])]

theorem art6Table_length : art6Table.length = 22 := rfl

theorem art6Table_first : art6Table.head? = some ("Ireland", [1189]) := rfl

/-- Art. 7: With effect from 1 July 2000, the table in Article 10(1) of Annex VII to the Staff Regulations shall be replaced by the following. Rows: label and amounts read from the printed
figures with two decimals, so cents. -/
def art7Table : List (String × List Nat) :=
  [("A 1-A 3 & LA 3", [6785, 3197, 4658, 2677]),
   ("A 4-A 8 & LA 4-LA 8", [6584, 2981, 4468, 2332]),
   ("Other grades", [5974, 2781, 3844, 1924])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A 1-A 3 & LA 3", [6785, 3197, 4658, 2677]) := rfl

end EuLaw.Institutions.RemunerationAdjustment2000
