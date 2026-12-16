import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (Netherlands): Council Directive
75/275/EEC

Source: Council Directive 75/275/EEC of 28 April 1975 concerning the Community list of
less-favoured farming areas within the meaning of Directive No 75/268/EEC (Netherlands),
OJ L 128, 19.5.1975, p. 229, ELI <http://data.europa.eu/eli/dir/1975/275/oj>, consolidated
version 01975L0275-19930407, retrieved from CELLAR. Sibling of Directives 75/269/EEC
(Belgium), 75/271/EEC (France) and others.

Checked figures and rules:
* Art. 1: the areas of the Kingdom of the Netherlands in the Annex form part of the
  Community list within the meaning of Art. 3(5) of Directive 75/268/EEC, one category
  only: the specific handicaps, neither the hill areas (3) nor the other disadvantaged
  areas (4).
* Art. 2: addressed to the Kingdom of the Netherlands.
* Two articles only, without a communication obligation.

Assumptions: none. Not modelled: the Annex.
-/

namespace EuLaw.Agriculture.DutchLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## One category -/

/-- Art. 1: the only category, Art. 3(5). -/
def categories : List String := ["Art. 3(5)"]

/-- One category. -/
theorem category_count : categories.length = 1 := rfl

/-- The hill category is absent. -/
theorem no_hill : categories.contains "Art. 3(3)" = false := by decide

/-- The other-disadvantaged category is absent. -/
theorem no_other : categories.contains "Art. 3(4)" = false := by decide

/-- The specific-handicap category is the one present. -/
theorem specific_present : categories.contains "Art. 3(5)" = true := by decide

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The addressee and the dates -/

/-- Art. 2: the Kingdom of the Netherlands. -/
def addressees : List String := ["Kingdom of the Netherlands"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

/-- The adoption, 28 April 1975. -/
def adopted : Date := ⟨1975, 4, 28⟩

/-- The publication, 19 May 1975. -/
def published : Date := ⟨1975, 5, 19⟩

/-- Twenty-one days between them. -/
theorem publication_delay : published.toDays - adopted.toDays = 21 := by decide

end EuLaw.Agriculture.DutchLessFavouredAreas
