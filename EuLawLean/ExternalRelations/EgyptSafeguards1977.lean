import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1658/77: safeguard measures under the Egypt agreements

Source: Council Regulation (EEC) No 1658/77 of 18 July 1977 on the safeguard measures provided
for in the Cooperation Agreement and the Interim Agreement between the European Economic
Community and the Arab Republic of Egypt, OJ L 186, 26.7.1977, p. 1,
<https://eur-lex.europa.eu/eli/reg/1977/1658/oj>, text of CELEX 31977R1658 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31977R1658>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: for practices liable to lay the Community open to safeguard measures under Art. 35 of
  the Cooperation Agreement and Art. 27 of the Interim Agreement, the Commission decides
  compatibility.
* Art. 2: dumping or public aids under Art. 33 of the Cooperation Agreement and Art. 25 of the
  Interim Agreement, with anti-dumping or countervailing duties under Regulation 459/68.
* Art. 3: practices under Arts. 34 and 43 of the Cooperation Agreement and Arts. 26 and 33 of the
  Interim Agreement, with Council measures under Regulation 1439/74 Art. 13(2) and (3); in an
  emergency the Commission acts under Art. 12(2) and (3), and a Member State may take interim
  measures under Art. 14(1) to (4).
* Art. 4: the Regulation complements the agricultural market organisations, the second indent
  of the second paragraph of Art. 3 not applying to their products.
* Art. 5: the Commission notifies the Cooperation Council and the Joint Committee.
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* Each pair of corresponding articles (Cooperation Agreement, Interim Agreement) is modelled as
  explicit equations, never as arithmetic.
-/

namespace EuLaw.ExternalRelations.EgyptSafeguards1977

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The corresponding articles of the two agreements -/

/-- The safeguard article: Art. 35 of the Cooperation Agreement, Art. 27 of the Interim one.
-/
def safeguardArticle (cooperation : Bool) : Nat :=
  if cooperation then 35 else 27

/-- The dumping article: Art. 33 / Art. 25.
-/
def dumpingArticle (cooperation : Bool) : Nat :=
  if cooperation then 33 else 25

/-- The first safeguard-measure article: Art. 34 / Art. 26.
-/
def measureArticleA (cooperation : Bool) : Nat :=
  if cooperation then 34 else 26

/-- The second safeguard-measure article: Art. 43 / Art. 33.
-/
def measureArticleB (cooperation : Bool) : Nat :=
  if cooperation then 43 else 33

theorem safeguard_agreement : safeguardArticle true = 35 := rfl

theorem safeguard_interim : safeguardArticle false = 27 := rfl

theorem dumping_agreement : dumpingArticle true = 33 := rfl

theorem dumping_interim : dumpingArticle false = 25 := rfl

theorem measureA_agreement : measureArticleA true = 34 := rfl

theorem measureA_interim : measureArticleA false = 26 := rfl

theorem measureB_agreement : measureArticleB true = 43 := rfl

theorem measureB_interim : measureArticleB false = 33 := rfl

/-- The Cooperation Agreement articles are all later than their Interim counterparts.
-/
theorem agreement_articles_later :
    safeguardArticle false < safeguardArticle true ∧
    dumpingArticle false < dumpingArticle true ∧
    measureArticleA false < measureArticleA true ∧
    measureArticleB false < measureArticleB true := by
  decide

/-- The four Cooperation Agreement articles are all different.
-/
theorem agreement_articles_distinct :
    [safeguardArticle true, dumpingArticle true, measureArticleA true,
     measureArticleB true].eraseDups.length = 4 := by
  decide

/-! ## Art. 3: the procedure references -/

/-- The references to Regulation 1439/74 as (article, paragraph) pairs.
-/
def procedureReferences : List (Nat × Nat) := [(13, 2), (13, 3), (12, 2), (12, 3)]

theorem procedureReferences_count : procedureReferences.length = 4 := rfl

theorem procedureReferences_distinct : procedureReferences.eraseDups.length = 4 := by decide

/-- The emergency references (Art. 12) are to an earlier article than the ordinary ones
(Art. 13).
-/
theorem emergency_article_earlier : 12 < 13 := by decide

/-- Art. 3: the interim measures are taken under Art. 14(1) to (4) of Regulation 1439/74.
-/
def interimMeasureArticle : Nat := 14

theorem interim_after_emergency : 12 < interimMeasureArticle := by decide

/-! ## Art. 4: agricultural products -/

/-- Art. 4(2): the second indent applies only outside the agricultural market organisations.
-/
def secondIndentApplies (agriculturalProduct : Bool) : Bool :=
  !agriculturalProduct

theorem applies_to_non_agricultural : secondIndentApplies false = true := rfl

theorem excluded_for_agricultural : secondIndentApplies true = false := rfl

/-! ## Art. 5: notification -/

/-- Art. 5: the two notified bodies.
-/
def notifiedBodies : List String := ["Cooperation Council", "Joint Committee"]

theorem notifiedBodies_count : notifiedBodies.length = 2 := rfl

theorem notifiedBodies_distinct : notifiedBodies.eraseDups.length = 2 := by decide

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 186, 26/07/1977"). -/
def publicationDate : Date := ⟨1977, 7, 26⟩

/-- Art. 6: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("18 July 1977"). -/
def adoptionDate : Date := ⟨1977, 7, 18⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.EgyptSafeguards1977
