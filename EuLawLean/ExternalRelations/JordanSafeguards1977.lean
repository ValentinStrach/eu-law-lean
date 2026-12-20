import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1659/77: safeguard measures under the Jordan agreements

Source: Council Regulation (EEC) No 1659/77 of 18 July 1977 on the safeguard measures provided
for in the Cooperation Agreement and the Interim Agreement between the European Economic
Community and the Hashemite Kingdom of Jordan, OJ L 186, 26.7.1977, p. 3,
<https://eur-lex.europa.eu/eli/reg/1977/1659/oj>, text of CELEX 31977R1659 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31977R1659>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: for practices liable to lay the Community open to safeguard measures under Art. 32 of
  the Cooperation Agreement and Art. 24 of the Interim Agreement, the Commission decides
  compatibility.
* Art. 2: dumping or public aids under Art. 30 of the Cooperation Agreement and Art. 22 of the
  Interim Agreement, with anti-dumping or countervailing duties under Regulation 459/68.
* Art. 3: practices under Arts. 31 and 40 of the Cooperation Agreement and Arts. 23 and 31 of the
  Interim Agreement, with Council measures under Regulation 1439/74 Art. 13(2) and (3); in an
  emergency the Commission acts under Art. 12(2) and (3), and a Member State may take interim
  measures under Art. 14(1) to (4).
* Art. 4: the Regulation complements the agricultural market organisations, the second indent
  of the second paragraph of Art. 3 not applying to their products.
* Art. 5: notification to the Cooperation Council and the Joint Committee, under Art. 32 of the
  Cooperation Agreement and Art. 24 of the Interim Agreement.
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* The article pairs are modelled as explicit equations, one per pair.
-/

namespace EuLaw.ExternalRelations.JordanSafeguards1977

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The corresponding articles of the two agreements -/

/-- Art. 1 and Art. 5: the cooperation article pair (safeguard and notification).
-/
def cooperationPair : Nat × Nat := (32, 24)

/-- Art. 2: the dumping article pair.
-/
def dumpingPair : Nat × Nat := (30, 22)

/-- Art. 3: the first measure pair.
-/
def measurePairA : Nat × Nat := (31, 23)

/-- Art. 3: the second measure pair.
-/
def measurePairB : Nat × Nat := (40, 31)

theorem cooperation_pair : cooperationPair = (32, 24) := rfl

theorem dumping_pair : dumpingPair = (30, 22) := rfl

theorem measure_pair_A : measurePairA = (31, 23) := rfl

theorem measure_pair_B : measurePairB = (40, 31) := rfl

/-- In every pair the Cooperation Agreement article is later than the Interim one.
-/
theorem cooperation_articles_later :
    cooperationPair.2 < cooperationPair.1 ∧ dumpingPair.2 < dumpingPair.1 ∧
    measurePairA.2 < measurePairA.1 ∧ measurePairB.2 < measurePairB.1 := by
  decide

/-! ## Art. 2 and Art. 3: the procedure references -/

/-- The anti-dumping Regulation.
-/
def antiDumpingRegulation : String := "459/68"

/-- The safeguard Regulation.
-/
def safeguardRegulation : String := "1439/74"

theorem distinct_regulations : antiDumpingRegulation ≠ safeguardRegulation := by decide

/-- The safeguard Regulation's references: ordinary (13), emergency (12), interim (14).
-/
def safeguardArticles : List Nat := [13, 12, 14]

theorem safeguardArticles_count : safeguardArticles.length = 3 := rfl

theorem safeguardArticles_distinct : safeguardArticles.eraseDups.length = 3 := by decide

/-- The emergency procedure comes before the ordinary one in the numbering, the interim
measures after it.
-/
theorem procedure_order : 12 < 13 ∧ 13 < 14 := by decide

/-! ## Art. 4: agricultural products -/

/-- Art. 4(2): the second indent applies only outside the agricultural market organisations.
-/
def secondIndentApplies (agriculturalProduct : Bool) : Bool :=
  !agriculturalProduct

theorem applies_to_non_agricultural : secondIndentApplies false = true := rfl

theorem excluded_for_agricultural : secondIndentApplies true = false := rfl

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 186, 26/07/1977").
-/
def publicationDate : Date := ⟨1977, 7, 26⟩

/-- Art. 6: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("18 July 1977").
-/
def adoptionDate : Date := ⟨1977, 7, 18⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.JordanSafeguards1977
