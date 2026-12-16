import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (Belgium): Council Directive
75/269/EEC

Source: Council Directive 75/269/EEC of 28 April 1975 concerning the Community list of
less-favoured farming areas within the meaning of Directive No 75/268/EEC (Belgium),
OJ L 128, 19.5.1975, p. 51, ELI <http://data.europa.eu/eli/dir/1975/269/oj>, consolidated
version 01975L0269-19770719, retrieved from CELLAR. Sibling of Directives 75/271, 75/273,
75/274 and 76/631.

Checked figures and rules:
* Art. 1: the area of the Kingdom of Belgium in the Annex (one area) is part of the
  Community list within the meaning of Art. 3(4) of Directive 75/268/EEC, one category
  only: neither the hill areas (3) nor the specific handicaps (5).
* Art. 2: addressed to the Kingdom of Belgium.
* Two articles only, without the communication obligation of some siblings.

Assumptions: none. Not modelled: the Annex.
-/

namespace EuLaw.Agriculture.BelgianLessFavouredArea

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## One category -/

/-- Art. 1: the only category, Art. 3(4). -/
def categories : List String := ["Art. 3(4)"]

/-- One category. -/
theorem category_count : categories.length = 1 := rfl

/-- The hill category is absent. -/
theorem no_hill : categories.contains "Art. 3(3)" = false := by decide

/-- The specific-handicap category is absent too. -/
theorem no_specific : categories.contains "Art. 3(5)" = false := by decide

/-- The areas listed: one area. -/
def listedAreas : Nat := 1

/-- Art. 1 speaks of one area, in the singular. -/
theorem one_area : listedAreas = 1 := rfl

/-- An area is less-favoured when listed. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The addressee and the dates -/

/-- Art. 2: the Kingdom of Belgium. -/
def addressees : List String := ["Kingdom of Belgium"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

/-- The adoption, 28 April 1975. -/
def adopted : Date := ⟨1975, 4, 28⟩

/-- The publication, 19 May 1975. -/
def published : Date := ⟨1975, 5, 19⟩

/-- Twenty-one days between them. -/
theorem publication_delay : published.toDays - adopted.toDays = 21 := by decide

end EuLaw.Agriculture.BelgianLessFavouredArea
