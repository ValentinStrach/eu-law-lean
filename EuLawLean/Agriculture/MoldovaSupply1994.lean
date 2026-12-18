import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 2621/94: free supply to the people of Moldova

Source: Council Regulation (EC) No 2621/94 of 24 October 1994 on the free supply of agricultural
products to the people of Moldova, OJ L 280, 29.10.1994, p. 2,
<https://eur-lex.europa.eu/eli/reg/1994/2621/oj>, text of CELEX 31994R2621 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R2621>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: in the title and in Art. 1 of Regulation (EC) No 1999/94, "and Tajikistan" is replaced
  by ", Tajikistan and Moldova".
* Art. 2: entry into force on the day following publication (OJ of 29 October 1994).

Assumptions and readings:
* The list of beneficiary countries is modelled as it changes: Tajikistan is kept, Moldova is
  added, and no country is removed.
-/

namespace EuLaw.Agriculture.MoldovaSupply1994

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the amendment -/

/-- The countries named before the amendment (the tail of the list). -/
def countriesBefore : List String := ["Tajikistan"]

/-- The countries named after the amendment (the tail of the list). -/
def countriesAfter : List String := ["Tajikistan", "Moldova"]

/-- Exactly one country is added. -/
theorem one_added : countriesAfter.length = countriesBefore.length + 1 := rfl

/-- Tajikistan stays in the list. -/
theorem tajikistan_kept : "Tajikistan" ∈ countriesAfter := by decide

/-- Moldova is added. -/
theorem moldova_added : "Moldova" ∈ countriesAfter := by decide

/-- Moldova was not named before. -/
theorem moldova_not_before : "Moldova" ∉ countriesBefore := by decide

/-- The two places amended: the title and Art. 1 of Regulation 1999/94. -/
inductive AmendedPlace where
  | title
  | article1
  deriving DecidableEq, Repr

/-- Art. 1: the two amended places. -/
def amendedPlaces : List AmendedPlace := [.title, .article1]

theorem amendedPlaces_count : amendedPlaces.length = 2 := rfl

theorem amendedPlaces_distinct : amendedPlaces.eraseDups.length = 2 := by decide

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ reference ("L 280, 29/10/1994"). -/
def publicationDate : Date := ⟨1994, 10, 29⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

/-- Art. 2: entry into force is exactly one day after publication. -/
theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("24 October 1994"). -/
def adoptionDate : Date := ⟨1994, 10, 24⟩

/-- Art. 2: entry into force comes after adoption. -/
theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.MoldovaSupply1994
