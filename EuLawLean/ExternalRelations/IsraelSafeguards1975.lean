import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1625/75: safeguard measures under the Israel Agreement

Source: Council Regulation (EEC) No 1625/75 of 26 June 1975 on the safeguard measures provided for
in the Agreement between the European Economic Community and the State of Israel, OJ L 165,
28.6.1975, p. 1, <https://eur-lex.europa.eu/eli/reg/1975/1625/oj>, text of CELEX 31975R1625
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31975R1625>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: for practices under Art. 12 of the Agreement (Community measures) or Art. 16 (measures
  against the Community), the Commission decides compatibility, and the Council may adopt
  measures under Regulation 1439/74, in particular Art. 13(2) and (3).
* Art. 2: dumping or public aids under Arts. 12 and 14, with anti-dumping or countervailing
  duties under Regulation 459/68.
* Art. 3: practices under Arts. 13, 15 and 25, with Council measures under Regulation 1439/74
  Art. 13(2) and (3); in urgency the Commission acts under Art. 12(2) and (3), and a Member State
  may take provisional measures under Art. 14(1).
* Art. 4: the Regulation complements the agricultural market organisations; the second indent
  of Art. 3(2) does not apply to their products.
* Art. 5: the Commission notifies the Joint Committee under Art. 16 of the Agreement.
* Art. 6: entry into force on 1 July 1975.

Assumptions and readings:
* The articles of the Agreement and of Regulation 1439/74 are modelled as data.
* The entry date is fixed by the Regulation itself, not by publication.
-/

namespace EuLaw.ExternalRelations.IsraelSafeguards1975

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 to Art. 3: the Agreement articles and the procedures -/

/-- The articles of the Agreement referred to by Arts. 1 to 3.
-/
def agreementArticles : List Nat := [12, 13, 14, 15, 16, 25]

theorem agreementArticles_count : agreementArticles.length = 6 := rfl

theorem agreementArticles_distinct : agreementArticles.eraseDups.length = 6 := by decide

/-- Art. 16 of the Agreement is the notification article (Art. 5) and also a safeguard one.
-/
theorem sixteen_referred : 16 ∈ agreementArticles := by decide

/-- The references to Regulation 1439/74 as (article, paragraph) pairs.
-/
def procedureReferences : List (Nat × Nat) := [(13, 2), (13, 3), (12, 2), (12, 3)]

theorem procedureReferences_count : procedureReferences.length = 4 := rfl

theorem procedureReferences_distinct : procedureReferences.eraseDups.length = 4 := by decide

/-- Art. 3: the urgency references (Art. 12) are to an earlier article of Regulation 1439/74 than
the ordinary ones (Art. 13).
-/
theorem urgency_article_earlier : 12 < 13 := by decide

/-- Art. 1 and Art. 3: the ordinary procedure references are present.
-/
theorem ordinary_references :
    (13, 2) ∈ procedureReferences ∧ (13, 3) ∈ procedureReferences := by
  decide

/-- Art. 3: the urgency references are present.
-/
theorem urgency_references :
    (12, 2) ∈ procedureReferences ∧ (12, 3) ∈ procedureReferences := by
  decide

/-- Art. 2: the anti-dumping procedure is Regulation 459/68.
-/
def antiDumpingRegulation : String := "459/68"

/-- Art. 1 and Art. 3: the safeguard procedure is Regulation 1439/74.
-/
def safeguardRegulation : String := "1439/74"

theorem two_distinct_regulations : antiDumpingRegulation ≠ safeguardRegulation := by decide

/-! ## Art. 4: agricultural products -/

/-- Art. 4(2): the second indent of Art. 3(2) applies only outside the agricultural market
organisations.
-/
def secondIndentApplies (agriculturalProduct : Bool) : Bool :=
  !agriculturalProduct

theorem applies_to_non_agricultural : secondIndentApplies false = true := rfl

theorem excluded_for_agricultural : secondIndentApplies true = false := rfl

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 165, 28/06/1975"). -/
def publicationDate : Date := ⟨1975, 6, 28⟩

/-- Art. 6: entry into force on 1 July 1975.
-/
def entryDate : Date := ⟨1975, 7, 1⟩

/-- Art. 6: entry into force comes after publication.
-/
theorem entry_after_publication : publicationDate.toDays < entryDate.toDays := by
  decide

/-- Adoption date, from the title ("26 June 1975"). -/
def adoptionDate : Date := ⟨1975, 6, 26⟩

/-- Art. 6: adoption precedes publication.
-/
theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.ExternalRelations.IsraelSafeguards1975
