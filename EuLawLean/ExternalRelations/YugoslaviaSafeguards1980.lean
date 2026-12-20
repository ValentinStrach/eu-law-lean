import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 1661/80: safeguard measures under the Yugoslavia agreements

Source: Council Regulation (EEC) No 1661/80 of 27 June 1980 on the safeguard measures provided
for in the Cooperation Agreement and the Interim Agreement concerning trade and commercial
cooperation between the European Economic Community and the Socialist Federative Republic of
Yugoslavia, OJ L 164, 30.6.1980, p. 1,
<https://eur-lex.europa.eu/eli/reg/1980/1661/oj>, text of CELEX 31980R1661 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31980R1661>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: dumping or subsidies under Art. 35 of the Cooperation Agreement and Art. 22 of the
  Interim Agreement, with anti-dumping or countervailing duties under Regulation 3017/79.
* Art. 2: measures under Arts. 36 and 55 of the Cooperation Agreement and Arts. 23 and 36 of the
  Interim Agreement, with Council measures under Regulation 926/79 Art. 13; in urgent cases the
  Commission acts under Art. 12 of that Regulation, and a Member State may take interim measures
  under Art. 14.
* Art. 3: the Regulation complements the agricultural market organisations; the second indent of
  Art. 2(2) does not apply as such to their products.
* Art. 4: notification to the Cooperation Council and the Joint Commission, under Art. 38 of the
  Cooperation Agreement and Art. 25 of the Interim Agreement.
* Art. 5: entry into force on 1 July 1980.

Assumptions and readings:
* The article pairs are modelled as explicit equations, one per pair.
-/

namespace EuLaw.ExternalRelations.YugoslaviaSafeguards1980

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The corresponding articles of the two agreements -/

/-- Art. 1: the dumping article pair (Cooperation, Interim).
-/
def dumpingPair : Nat × Nat := (35, 22)

/-- Art. 2: the first safeguard pair.
-/
def measurePairA : Nat × Nat := (36, 23)

/-- Art. 2: the second safeguard pair.
-/
def measurePairB : Nat × Nat := (55, 36)

/-- Art. 4: the notification article pair.
-/
def notificationPair : Nat × Nat := (38, 25)

theorem dumping_pair : dumpingPair = (35, 22) := rfl

theorem measure_pair_A : measurePairA = (36, 23) := rfl

theorem measure_pair_B : measurePairB = (55, 36) := rfl

theorem notification_pair : notificationPair = (38, 25) := rfl

/-- In every pair the Cooperation Agreement article is later than the Interim one.
-/
theorem cooperation_articles_later :
    dumpingPair.2 < dumpingPair.1 ∧ measurePairA.2 < measurePairA.1 ∧
    measurePairB.2 < measurePairB.1 ∧ notificationPair.2 < notificationPair.1 := by
  decide

/-! ## Art. 1 and Art. 2: the procedure references -/

/-- The anti-dumping Regulation.
-/
def antiDumpingRegulation : String := "3017/79"

/-- The safeguard Regulation.
-/
def safeguardRegulation : String := "926/79"

theorem distinct_regulations : antiDumpingRegulation ≠ safeguardRegulation := by decide

/-- The safeguard Regulation's articles used: ordinary (13), urgency (12) and interim (14).
-/
def safeguardArticles : List Nat := [13, 12, 14]

theorem safeguardArticles_count : safeguardArticles.length = 3 := rfl

theorem safeguardArticles_distinct : safeguardArticles.eraseDups.length = 3 := by decide

/-- The urgency procedure comes before the ordinary one in the numbering, and the interim
measures after it.
-/
theorem procedure_order : 12 < 13 ∧ 13 < 14 := by decide

theorem interim_article : 14 ∈ safeguardArticles := by decide

/-! ## Art. 3: agricultural products -/

/-- Art. 3(2): the second indent applies only outside the agricultural market organisations.
-/
def secondIndentApplies (agriculturalProduct : Bool) : Bool :=
  !agriculturalProduct

theorem applies_to_non_agricultural : secondIndentApplies false = true := rfl

theorem excluded_for_agricultural : secondIndentApplies true = false := rfl

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ reference ("L 164, 30/06/1980").
-/
def publicationDate : Date := ⟨1980, 6, 30⟩

/-- Art. 5: entry into force on 1 July 1980.
-/
def entryDate : Date := ⟨1980, 7, 1⟩

/-- Art. 5: entry into force comes after publication.
-/
theorem entry_after_publication : publicationDate.toDays < entryDate.toDays := by
  decide

/-- Adoption date, from the title ("27 June 1980").
-/
def adoptionDate : Date := ⟨1980, 6, 27⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.ExternalRelations.YugoslaviaSafeguards1980
