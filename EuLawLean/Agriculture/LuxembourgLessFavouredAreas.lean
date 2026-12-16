import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (Luxembourg): Council Directive
75/274/EEC

Source: Council Directive 75/274/EEC of 28 April 1975 concerning the Community list of
less-favoured farming areas within the meaning of Directive No 75/268/EEC (Luxembourg),
OJ L 128, 19.5.1975, p. 78, ELI <http://data.europa.eu/eli/dir/1975/274/oj>, original
text, retrieved from CELLAR. Sibling of Directives 75/271, 75/273 and 76/631.

Checked figures and rules:
* Art. 1: the areas of the Grand Duchy of Luxembourg in the Annex form part of the
  Community list within the meaning of Art. 3(4) and (5) of Directive 75/268/EEC, two
  categories, and no hill areas: Art. 3(3) is absent, unlike the sibling Directives.
* Art. 2: addressed to the Grand Duchy of Luxembourg.
* The Directive has only two articles: no communication obligation on infrastructure
  measures, unlike the 1975 Directives 75/271 and 75/273, which have three.

Assumptions: none. Not modelled: the Annex.
-/

namespace EuLaw.Agriculture.LuxembourgLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two categories (Art. 1) -/

/-- The categories referred to: Art. 3(4) and (5). -/
def categories : List String := ["Art. 3(4)", "Art. 3(5)"]

/-- Two categories. -/
theorem category_count : categories.length = 2 := rfl

/-- No hill areas: Art. 3(3) is absent. -/
theorem no_hill : categories.contains "Art. 3(3)" = false := by decide

/-- The other two categories are present. -/
theorem both_present :
    categories.contains "Art. 3(4)" = true ∧ categories.contains "Art. 3(5)" = true := by
  decide

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The addressee (Art. 2) -/

/-- Art. 2: the Grand Duchy of Luxembourg. -/
def addressees : List String := ["Grand Duchy of Luxembourg"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

/-- The addressee is a Member State. -/
theorem is_member_state : addressees.contains "Grand Duchy of Luxembourg" = true := by decide

/-! ## Dates -/

/-- The adoption, 28 April 1975. -/
def adopted : Date := ⟨1975, 4, 28⟩

/-- The publication, 19 May 1975. -/
def published : Date := ⟨1975, 5, 19⟩

/-- Twenty-one days between the two. -/
theorem publication_delay : published.toDays - adopted.toDays = 21 := by decide

end EuLaw.Agriculture.LuxembourgLessFavouredAreas
