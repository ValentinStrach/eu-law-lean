import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (Greece): Council Directive
81/645/EEC

Source: Council Directive 81/645/EEC of 20 July 1981 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC (Greece),
OJ L 238, 24.8.1981, p. 1, ELI <http://data.europa.eu/eli/dir/1981/645/oj>, consolidated
version 01981L0645-19940728, retrieved from CELLAR. Sibling of Directives 75/273/EEC,
75/271/EEC and 76/631/EEC.

Checked figures and rules:
* Art. 1: the areas of the Hellenic Republic in the Annex form part of the Community
  list within the meaning of Art. 3(3), (4) and (5) of Directive 75/268/EEC, three
  categories.
* Art. 2: the Hellenic Republic forwards to the Commission, within ONE YEAR of the
  adoption of this Directive, a detailed communication on the time within which the
  infrastructure measures will be effective (unlike the 1975 Directives, whose deadline
  was a fixed date, the end of 1975).
* Art. 3: addressed to the Hellenic Republic, one Member State.

Assumptions: none. Not modelled: the immense Annex.
-/

namespace EuLaw.Agriculture.GreekLessFavouredAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three categories (Art. 1) -/

/-- The three categories referred to. -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The one-year communication (Art. 2) -/

/-- The adoption date, 20 July 1981. -/
def adopted : Date := ⟨1981, 7, 20⟩

/-- The communication deadline, one year after the adoption. -/
def communicationDeadline : Date := adopted.addMonths 12

/-- The deadline is 20 July 1982. -/
theorem deadline_eq : communicationDeadline = ⟨1982, 7, 20⟩ := by decide

/-- Whether a communication is in time. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ communicationDeadline.toDays)

/-- On the deadline, in time. -/
theorem in_time : communicatedBy ⟨1982, 7, 20⟩ = true := by decide

/-- One day later, late. -/
theorem late : communicatedBy ⟨1982, 7, 21⟩ = false := by decide

/-- The deadline is exactly one calendar year after the adoption, 365 days. -/
theorem one_year : communicationDeadline.toDays - adopted.toDays = 365 := by decide

/-! ## The addressee (Art. 3) -/

/-- Art. 3: the Hellenic Republic. -/
def addressees : List String := ["Hellenic Republic"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

/-- The publication, 24 August 1981, over a month after the adoption. -/
def published : Date := ⟨1981, 8, 24⟩

/-- Thirty-five days between the adoption and the publication. -/
theorem publication_delay : published.toDays - adopted.toDays = 35 := by decide

end EuLaw.Agriculture.GreekLessFavouredAreas
