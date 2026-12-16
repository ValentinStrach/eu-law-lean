import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (French overseas departments):
Council Directive 76/631/EEC

Source: Council Directive 76/631/EEC of 20 July 1976 concerning the Community list of
less-favoured farming areas within the meaning of Directive 75/268/EEC, OJ L 223,
16.8.1976, p. 7, ELI <http://data.europa.eu/eli/dir/1976/631/oj>, original text,
retrieved from CELLAR. Sibling of Directive 75/273/EEC (Italy), modelled in
Agriculture/LessFavouredAreas.

Checked figures and rules:
* Art. 1: the areas of Guadeloupe, Reunion, Martinique and Guyana listed in the Annex
  form part of the Community list within the meaning of Art. 3(3), (4) and (5) of
  Directive 75/268/EEC: four overseas departments, three categories.
* Art. 2: the Member State forwards to the Commission, by the end of 1976 at the latest,
  a detailed communication on the period within which the infrastructure measures will
  be effective.
* Art. 3: addressed to the French Republic, one Member State; the Directive is done at
  Brussels on 20 July 1976.

Assumptions: none. Not modelled: the Annex's tables (in several languages, ANHANG and
BILAG among them).
-/

namespace EuLaw.Agriculture.OverseasDepartmentsLfa

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The four departments (Art. 1) -/

/-- The four overseas departments listed. -/
def departments : List String := ["Guadeloupe", "Reunion", "Martinique", "Guyana"]

/-- Four departments. -/
theorem department_count : departments.length = 4 := rfl

/-- They are distinct. -/
theorem departments_distinct : departments.eraseDups.length = 4 := by decide

/-- Guadeloupe is one of them. -/
theorem guadeloupe_listed : departments.contains "Guadeloupe" = true := by decide

/-- A mainland department, say Loiret, is not listed here. -/
theorem loiret_not_listed : departments.contains "Loiret" = false := by decide

/-! ## The three categories (Art. 1) -/

/-- The three categories of Directive 75/268 referred to. -/
def categories : List String := ["Art. 3(3)", "Art. 3(4)", "Art. 3(5)"]

/-- Three categories. -/
theorem category_count : categories.length = 3 := rfl

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The communication (Art. 2) -/

/-- Art. 2: the deadline, the end of 1976. -/
def communicationDeadline : Date := ⟨1976, 12, 31⟩

/-- Whether a communication is in time. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ communicationDeadline.toDays)

/-- On the last day of 1976, in time. -/
theorem in_time : communicatedBy ⟨1976, 12, 31⟩ = true := by decide

/-- On 1 January 1977, late. -/
theorem late : communicatedBy ⟨1977, 1, 1⟩ = false := by decide

/-- The Directive was done on 20 July 1976. -/
def adopted : Date := ⟨1976, 7, 20⟩

/-- Over 160 days between the adoption and the deadline. -/
theorem days_available : 160 < communicationDeadline.toDays - adopted.toDays := by decide

/-! ## The addressee (Art. 3) -/

/-- Art. 3: the French Republic. -/
def addressees : List String := ["French Republic"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

end EuLaw.Agriculture.OverseasDepartmentsLfa
