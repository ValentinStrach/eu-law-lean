import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community list of less-favoured farming areas (France, hill areas): Council
Directive 75/271/EEC

Source: Council Directive 75/271/EEC of 28 April 1975 concerning the Community list of
less-favoured farming areas within the meaning of Directive No 75/268/EEC, OJ L 128,
19.5.1975, p. 1, ELI <http://data.europa.eu/eli/dir/1975/271/oj>, consolidated version
01975L0271-19980414, retrieved from CELLAR. Sibling of Directives 75/273/EEC (Italy) and
76/631/EEC (the French overseas departments).

Checked figures and rules:
* Art. 1: the areas of the French Republic in the Annex are part of the Community list
  within the meaning of Art. 3(3) of Directive 75/268/EEC, the hill areas only, unlike
  the sibling Directives, which refer to Art. 3(3), (4) and (5).
* Art. 2: the Member State forwards to the Commission, by the end of 1975 at the latest,
  a detailed communication on the time within which the infrastructure measures will be
  effective in the listed areas.
* Art. 3: addressed to the French Republic, one Member State.

Assumptions: none. Not modelled: the immense Annex listing the French areas.
-/

namespace EuLaw.Agriculture.FrenchHillAreas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The single category (Art. 1) -/

/-- Art. 1: the only category referred to, the hill areas of Art. 3(3). -/
def categories : List String := ["Art. 3(3)"]

/-- One category. -/
theorem category_count : categories.length = 1 := rfl

/-- The hill category is the only one. -/
theorem only_hill : categories = ["Art. 3(3)"] := rfl

/-- An area is less-favoured when listed in the Annex. -/
def lessFavoured (inAnnex : Bool) : Bool := inAnnex

/-- Listed, less-favoured. -/
theorem listed_less_favoured : lessFavoured true = true := rfl

/-- Unlisted, not. -/
theorem unlisted_not : lessFavoured false = false := rfl

/-! ## The communication (Art. 2) -/

/-- Art. 2: the deadline, the end of 1975. -/
def communicationDeadline : Date := ⟨1975, 12, 31⟩

/-- Whether a communication is in time. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ communicationDeadline.toDays)

/-- On the last day of 1975, in time. -/
theorem in_time : communicatedBy ⟨1975, 12, 31⟩ = true := by decide

/-- On 1 January 1976, late. -/
theorem late : communicatedBy ⟨1976, 1, 1⟩ = false := by decide

/-- The Directive was adopted on 28 April 1975. -/
def adopted : Date := ⟨1975, 4, 28⟩

/-- Over 240 days between the adoption and the deadline. -/
theorem days_available : 240 < communicationDeadline.toDays - adopted.toDays := by decide

/-! ## The addressee (Art. 3) -/

/-- Art. 3: the French Republic. -/
def addressees : List String := ["French Republic"]

/-- One addressee, against the 27 Member States. -/
theorem single_addressee : addressees.length = 1 ∧ (1 : Nat) < 27 := by decide

/-- The addressee is a Member State. -/
theorem is_member_state : addressees.contains "French Republic" = true := by decide

end EuLaw.Agriculture.FrenchHillAreas
