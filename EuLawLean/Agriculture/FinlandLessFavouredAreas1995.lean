import EuLawLean.Institutions.OfficialJournal

/-!
# Decision 95/412/EC: less-favoured farming areas in Finland

Source: Commission Decision 95/412/EC of 19 September 1995 concerning the list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Finland),
OJ L 241, 10.10.1995, p. 1, ELI <http://data.europa.eu/eli/dec/1995/412/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/31995L0412>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the three Annexes (I, II and III) and the three paragraphs (3, 4 and 5) of
  Art. 3 of Directive 75/268/EEC they are tied to, both counted and proved distinct; the
  number of Annexes proved to be more than the single Annex of the Danish Decision
  98/9/EC.
* Art. 2: the single addressee, the Republic of Finland, proved to be one Member State and
  not all of them; the Decision has no entry-into-force article, unlike a Directive, its
  two articles exhausting its operative text.

## Assumptions and readings

* The content of Annexes I to III is not modelled.
-/

namespace EuLaw.Agriculture.FinlandLessFavouredAreas1995

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Annexes and the paragraphs -/

/-- Art. 1: the three Annexes. -/
def annexes : List String := ["I", "II", "III"]

/-- And the three paragraphs of Art. 3 of Directive 75/268/EEC. -/
def citedParagraphs : List Nat := [3, 4, 5]

theorem annexes_length : annexes.length = 3 := rfl
theorem paragraphs_length : citedParagraphs.length = 3 := rfl

/-- The two lists have the same size, though the text does not assert a pairing.
-/
theorem same_size : annexes.length = citedParagraphs.length := rfl

theorem annex1_included : "I" ∈ annexes := by decide
theorem annex4_not_included : "IV" ∉ annexes := by decide
theorem paragraph5_cited : 5 ∈ citedParagraphs := by decide
theorem paragraph6_not_cited : 6 ∉ citedParagraphs := by decide

/-- The Danish Decision 98/9/EC has a single Annex; this Decision has more.
-/
theorem more_annexes_than_denmark : 1 < annexes.length := by decide

/-! ## Art. 2: addressee -/

/-- Art. 2: the single addressee. -/
def addressees : List String := ["Finland"]

theorem single_addressee : addressees.length = 1 := rfl
theorem finland_addressed : "Finland" ∈ addressees := by decide

/-- A single-addressee act does not bind every Member State. -/
def bindsAllMemberStates (addrs : List String) : Bool := addrs.length > 1

theorem this_one_does_not : bindsAllMemberStates addressees = false := by decide

/-- The act has exactly the two articles of its article list, with no entry-into-force
article.
-/
def articleNumbers : List Nat := [1, 2]

theorem no_entry_into_force_article : 3 ∉ articleNumbers := by decide

end EuLaw.Agriculture.FinlandLessFavouredAreas1995
