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
  basic monthly salary table is a placeholder in the text and not modelled.
* Art. 2: the table of basic monthly salaries for other servants is a placeholder in the
  text; cited only.
* Art. 3: the table in Art. 63 of the Conditions of Employment is a placeholder; cited only.
* Art. 4: pensions accrued by 1 July 1998 are calculated from that date by the new table,
  the cutoff proved to include exactly 1 July 1998 and to exclude 2 July 1998.
* Art. 5: the date 1 July 1997 replaced by 1 July 1998 in Art. 63 of the Staff Regulations,
  the replacement proved to be a later date.
* Art. 6(1): the United Kingdom weighting of 153.6 % from 16 May 1998, proved earlier than
  the general 1 July 1998 date and both proved before publication.
* Art. 6(3): pension weightings under Art. 82(1) of the Staff Regulations, and Arts. 3 to
  10 of Regulation 2175/88 kept in force (eight articles as data).
* Art. 7: the Annex VII table is a placeholder; cited only.
* Art. 8: the four shiftwork allowance amounts as data, proved strictly increasing.
* Art. 9: the weighting factor of 4,165412 applied to the amounts of Art. 4 of Regulation
  260/68, kept in millionths and proved between 4 and 5.
* Art. 10: entry into force the day after publication, proved to be 23 December 1998, and
  the adjustment dates proved retroactive.

## Assumptions and readings

* Percentages are kept in basis points (153.6 % is 15360), and the Art. 9 factor in
  millionths (4,165412 is 4165412).
* Several articles replace tables that the CELLAR text renders as ">TABLE>"; they are
  marked partly covered and the act is marked partial.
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

end EuLaw.Institutions.RemunerationAdjustment1998
