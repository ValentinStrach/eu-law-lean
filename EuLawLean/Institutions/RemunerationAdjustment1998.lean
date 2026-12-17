import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC, ECSC, Euratom) No 2762/98: remuneration and pensions adjustment, 1998

Source: Council Regulation (EC, ECSC, Euratom) No 2762/98 of 17 December 1998 adjusting
with effect from 1 July 1998 the remuneration and pensions of officials and other servants
of the European Communities and the weightings applied thereto, OJ L 346, 22.12.1998, p. 1,
ELI <http://data.europa.eu/eli/reg/1998/2762/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998R2762>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). It
  adjusts the salary and pension tables for one reference date, so its operation is spent
  while its text remains in force.

## Provisions modelled (Art. 1 to Art. 10, partly)

* Art. 1: the four Belgian franc amounts of Annex VII replaced, each replacement proved an
  increase (BEF 6 566 to 6 691, 8 456 to 8 617, 15 107 to 15 394 and 7 557 to 7 701); the
  basic monthly salary table, a placeholder in the CELLAR text, is read from the OJ PDF
  (completion section).
* Art. 2: the table of basic monthly salaries for other servants, read from the OJ PDF
  (completion section).
* Art. 3: the fixed allowances of Art. 4a of Annex VII (BEF 4 016 and 6 157), ordered.
* Art. 4: pensions accrued by 1 July 1998 are calculated from that date by the new table,
  the cutoff proved to include exactly 1 July 1998 and to exclude 2 July 1998.
* Art. 5: the date 1 July 1997 replaced by 1 July 1998 in Art. 63 of the Staff Regulations,
  the replacement proved to be a later date.
* Art. 6(1): the United Kingdom weighting of 153.6 % from 16 May 1998, proved earlier than
  the general 1 July 1998 date and both proved before publication.
* Art. 6(3): pension weightings under Art. 82(1) of the Staff Regulations, and Arts. 3 to
  10 of Regulation 2175/88 kept in force (eight articles as data).
* Art. 7: the Annex VII table is read from the OJ PDF (completion section).
* Art. 8: the four shiftwork allowance amounts as data, proved strictly increasing.
* Art. 9: the weighting factor of 4,165412 applied to the amounts of Art. 4 of Regulation
  260/68, kept in millionths and proved between 4 and 5.
* Art. 10: entry into force the day after publication, proved to be 23 December 1998, and
  the adjustment dates proved retroactive.

## Assumptions and readings

* Percentages are kept in basis points (153.6 % is 15360), and the Art. 9 factor in
  millionths (4,165412 is 4165412).
* Several articles replace tables that the CELLAR text renders as ">TABLE>"; they are read
  from the OJ PDF in the completion section, amounts in whole Belgian francs.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1998

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annex VII amounts -/

/-- One amount replaced in Annex VII to the Staff Regulations, in Belgian francs. -/
structure Replacement where
  oldAmount : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 1(b): the four Annex VII amounts replaced from 1 July 1998. -/
def replacements : List Replacement :=
  [⟨6566, 6691⟩, ⟨8456, 8617⟩, ⟨15107, 15394⟩, ⟨7557, 7701⟩]

theorem replacements_length : replacements.length = 4 := rfl

/-- Every replacement increases the amount. -/
theorem replacements_increase :
    replacements.all (fun r => decide (r.oldAmount < r.newAmount)) = true := by decide

/-- The largest increase is the BEF 287 on the 15 107 amount. -/
theorem largest_increase :
    (replacements.map (fun r => r.newAmount - r.oldAmount)).foldl max 0 = 287 := by decide

/-! ## Art. 4: pensions accrued by 1 July 1998 -/

/-- Art. 4: the cutoff, entitlement accrued by 1 July 1998 included. -/
def pensionCutoff : Date := ⟨1998, 7, 1⟩

/-- Art. 4: whether a pension entitlement date falls under the new table. -/
def accruedBy (d : Date) : Bool := decide (d.toDays ≤ pensionCutoff.toDays)

/-- Exactly on the cutoff date counts. -/
theorem cutoff_included : accruedBy ⟨1998, 7, 1⟩ = true := by decide

/-- The day after does not. -/
theorem after_cutoff_excluded : accruedBy ⟨1998, 7, 2⟩ = false := by decide

/-! ## Art. 5: the date replaced in Art. 63 -/

/-- Art. 5: '1 July 1997' is replaced by '1 July 1998'. -/
def oldReferenceDate : Date := ⟨1997, 7, 1⟩
def newReferenceDate : Date := ⟨1998, 7, 1⟩

theorem replacement_is_later : oldReferenceDate < newReferenceDate := by decide

/-! ## Art. 6: weightings -/

/-- Art. 6(1): the United Kingdom weighting of 153.6 %, in basis points. -/
def unitedKingdomWeighting : Nat := 15360

/-- Art. 6(1): it applies from 16 May 1998. -/
def unitedKingdomFrom : Date := ⟨1998, 5, 16⟩

/-- Art. 6(2): the other weightings apply from 1 July 1998. -/
def generalWeightingDate : Date := ⟨1998, 7, 1⟩

/-- The United Kingdom date comes first. -/
theorem uk_date_earlier : unitedKingdomFrom < generalWeightingDate := by decide

/-- Art. 6(3): Arts. 3 to 10 of Regulation 2175/88 remain in force. -/
def continuedArticles : List Nat := [3, 4, 5, 6, 7, 8, 9, 10]

theorem continued_length : continuedArticles.length = 8 := rfl
theorem continued_members : 3 ∈ continuedArticles ∧ 10 ∈ continuedArticles := by decide
theorem two_not_continued : 2 ∉ continuedArticles := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- Art. 8: the four shiftwork allowance amounts, in Belgian francs. -/
def shiftworkAllowances : List Nat := [11640, 17569, 19210, 26189]

theorem shiftwork_length : shiftworkAllowances.length = 4 := rfl

/-- The amounts are strictly increasing in the order of the text. -/
theorem shiftwork_ordered :
    11640 < 17569 ∧ 17569 < 19210 ∧ 19210 < 26189 := by decide
theorem shiftwork_last_largest :
    shiftworkAllowances.foldl max 0 = 26189 := by decide

/-! ## Art. 9: the weighting factor -/

/-- Art. 9: the factor 4,165412 in millionths. -/
def amountsFactor : Nat := 4165412

/-- The factor is between 4 and 5. -/
theorem factor_between_four_and_five :
    4000000 < amountsFactor ∧ amountsFactor < 5000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 346 of 22 December 1998. -/
def publication : Date := ⟨1998, 12, 22⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 23 December 1998. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1998, 12, 23⟩ := by decide

/-- The adjustment dates (16 May and 1 July 1998) precede the entry into force: the
adjustment is retroactive. -/
theorem retroactive_uk : unitedKingdomFrom < entryOn publication := by decide
theorem retroactive_general : generalWeightingDate < entryOn publication := by decide

/-! ## Completion: the tables of Arts. 1, 2, 6, 7 (read from the OJ PDF) -/

/-- Art. 1: With effect from 1 July 1998, (a) the table of basic monthly salaries in Article 66 of the Staff Regulations. Rows: label and amounts read from the printed
figures without decimals (whole Belgian francs); blank cells of the printed table are not represented. -/
def art1Table : List (String × List Nat) :=
  [("A1", [442120, 465606, 489092, 512578, 536064, 559550]),
   ("A2", [392345, 414756, 437167, 459578, 481989, 504400]),
   ("A 3 / LA 3", [324933, 344536, 364139, 383742, 403345, 422948, 442551, 462154]),
   ("A 4 / LA 4", [272978, 288279, 303580, 318881, 334182, 349483, 364784, 380085]),
   ("A 5 / LA 5", [225057, 238390, 251723, 265056, 278389, 291722, 305055, 318388]),
   ("A 6 / LA 6", [194491, 205103, 215715, 226327, 236939, 247551, 258163, 268775]),
   ("A 7 / LA 7", [167418, 175748, 184078, 192408, 200738, 209068]),
   ("A 8 / LA 8", [148066, 154037]),
   ("B1", [194491, 205103, 215715, 226327, 236939, 247551, 258163, 268775]),
   ("B2", [168512, 176412, 184312, 192212, 200112, 208012, 215912, 223812]),
   ("B3", [141346, 147915, 154484, 161053, 167622, 174191, 180760, 187329]),
   ("B4", [122252, 127949, 133646, 139343, 145040, 150737, 156434, 162131]),
   ("B5", [109277, 113887, 118497, 123107]),
   ("C1", [124692, 129720, 134748, 139776, 144804, 149832, 154860, 159888]),
   ("C2", [108456, 113064, 117672, 122280, 126888, 131496, 136104, 140712]),
   ("C3", [101169, 105117, 109065, 113013, 116961, 120909, 124857, 128805]),
   ("C4", [91414, 95117, 98820, 102523, 106226, 109929, 113632, 117335]),
   ("C5", [84289, 87743, 91197, 94651]),
   ("D1", [95259, 99424, 103589, 107754, 111919, 116084, 120249, 124414]),
   ("D2", [86858, 90557, 94256, 97955, 101654, 105353, 109052, 112751]),
   ("D3", [80842, 84302, 87762, 91222, 94682, 98142, 101602, 105062]),
   ("D4", [76223, 79349, 82475, 85601])]

theorem art1Table_length : art1Table.length = 22 := rfl

/-- Art. 1: within each row the amounts never decrease. -/
theorem art1Table_rows_nondecreasing :
    art1Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art1Table_first : art1Table.head? = some ("A1", [442120, 465606, 489092, 512578, 536064, 559550]) := rfl

/-- Art. 2: With effect from 1 July 1998, the table of basic monthly salaries in Article 63 of the Conditions of Employment of Other Servants (category and group, steps 1 to 4). Rows: label and amounts read from the printed
figures without decimals (whole Belgian francs); blank cells of the printed table are not represented. -/
def art2Table : List (String × List Nat) :=
  [("A I", [207576, 233288, 259000, 284712]),
   ("II", [150655, 165335, 180015, 194695]),
   ("III", [126602, 132242, 137882, 143522]),
   ("B IV", [121618, 133524, 145430, 157336]),
   ("V", [95529, 101826, 108123, 114420]),
   ("C VI", [90855, 96204, 101553, 106902]),
   ("VII", [81318, 84085, 86852, 89619]),
   ("D VIII", [73499, 77828, 82157, 86486]),
   ("IX", [70782, 71768, 72754, 73740])]

theorem art2Table_length : art2Table.length = 9 := rfl

/-- Art. 2: within each row the amounts never decrease. -/
theorem art2Table_rows_nondecreasing :
    art2Table.all (fun r => (r.2.zip r.2.tail).all (fun p => decide (p.1 ≤ p.2))) = true := by
  decide

theorem art2Table_first : art2Table.head? = some ("A I", [207576, 233288, 259000, 284712]) := rfl

/-- Art. 6: With effect from 1 July 1998, the weightings of Article 6(2). Rows: label and amounts read from the printed
figures with one decimal, so tenths; blank cells of the printed table are not represented. -/
def art6Table : List (String × List Nat) :=
  [("Belgium", [1000]),
   ("Denmark", [1293]),
   ("Germany", [1082]),
   ("except: Bonn", [1022]),
   ("Karlsruhe", [988]),
   ("Munich", [1090]),
   ("Greece", [843]),
   ("Spain", [910]),
   ("France", [1200]),
   ("Ireland", [1042]),
   ("Italy", [1008]),
   ("except: Varese", [947]),
   ("Luxembourg", [1000]),
   ("Netherlands", [1115]),
   ("Austria", [1112]),
   ("Portugal", [849]),
   ("Finland", [1166]),
   ("Sweden", [1197]),
   ("United Kingdom", [1575]),
   ("except: Culham", [1234])]

theorem art6Table_length : art6Table.length = 20 := rfl

theorem art6Table_first : art6Table.head? = some ("Belgium", [1000]) := rfl

/-- Art. 7: With effect from 1 July 1998, the table in Article 10(1) of Annex VII to the Staff Regulations (daily allowances: with household allowance days 1 to 15 and from day 16, without household allowance days 1 to 15 and from day 16). Rows: label and amounts read from the printed
figures without decimals (whole Belgian francs); blank cells of the printed table are not represented. -/
def art7Table : List (String × List Nat) :=
  [("A1-A3 and LA3", [2610, 1230, 1792, 1030]),
   ("A4-A8; LA4–LA8", [2533, 1147, 1719, 897]),
   ("Other grades", [2298, 1070, 1479, 740])]

theorem art7Table_length : art7Table.length = 3 := rfl

theorem art7Table_first : art7Table.head? = some ("A1-A3 and LA3", [2610, 1230, 1792, 1030]) := rfl

/-! ## Completion: Art. 3 (fixed allowance of Article 4a of Annex VII) -/

/-- Art. 3: the fixed allowance in BEF per month, BEF 4 016 for Grades C4 or C5 and
BEF 6 157 for Grades C1, C2 or C3. -/
def fixedAllowanceC45 : Nat := 4016
def fixedAllowanceC13 : Nat := 6157

theorem fixed_allowances_ordered : fixedAllowanceC45 < fixedAllowanceC13 := by decide

end EuLaw.Institutions.RemunerationAdjustment1998
