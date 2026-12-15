import EuLawLean.Time.Calendar

/-!
# Export rules in the French overseas departments: Regulation (EEC) No 2604/69

Source: Council Regulation (EEC) No 2604/69 of 20 December 1969 applying to the French overseas
departments Regulation (EEC) No 2603/69 establishing common rules for exports,
OJ L 324, 27.12.1969, p. 34, ELI <http://data.europa.eu/eli/reg/1969/2604/oj>, original text
31969R2604 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the provisions of Regulation 2603/69 establishing common rules for exports apply in the
  French overseas departments.
* Art. 2: entry into force on 31 December 1969.

Assumptions: the content of the export rules is that of Regulation 2603/69, not repeated here;
only their territorial extension and the date are modelled.
-/

namespace EuLaw.Trade.ExportRulesOverseasDepartments

open EuLaw.Time

/-! ## Territorial application (Art. 1) -/

/-- Art. 1: the territories whose export regime is modelled: the metropolitan Community and the
    French overseas departments. -/
def territories : List String := ["Community", "French overseas departments"]

/-- Art. 1: two territories are concerned. -/
theorem territory_count : territories.length = 2 := rfl

/-- Art. 1: the export rules apply to a territory of the list. -/
def applies (territory : String) : Bool := decide (territory ∈ territories)

/-- Art. 1: the French overseas departments are covered. -/
theorem dom_covered : applies "French overseas departments" = true := by decide

/-- Art. 1: a third territory is not covered by this list. -/
theorem third_territory_not_covered : applies "third territory" = false := by decide

/-- Art. 1: the extension is to the same rules as the Community. -/
def sameRules (territory1 territory2 : String) : Bool :=
  applies territory1 == applies territory2

/-- Art. 1: the departments and the Community share the same regime. -/
theorem same_regime : sameRules "Community" "French overseas departments" = true := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on 31 December 1969, a fixed date. -/
def entryDate : Date := ⟨1969, 12, 31⟩

/-- Art. 2: the publication date of the OJ issue. -/
def publicationDate : Date := ⟨1969, 12, 27⟩

/-- Art. 2: the entry comes after the publication. -/
theorem entry_after_publication : publicationDate.toDays < entryDate.toDays := by decide

/-- Art. 2: four days separate the two. -/
theorem four_days : entryDate.toDays - publicationDate.toDays = 4 := by decide

/-- Art. 2: the date of adoption, 20 December 1969, precedes the entry. -/
theorem adopted_before_entry : (⟨1969, 12, 20⟩ : Date).toDays < entryDate.toDays := by decide

/-- Art. 2: a date before the entry (30 December 1969) is not yet in the regime. -/
def inForce (d : Date) : Bool := decide (entryDate.toDays ≤ d.toDays)

/-- Art. 2: on the entry day the rules are in force. -/
theorem in_force_on_entry : inForce ⟨1969, 12, 31⟩ = true := by decide

/-- Art. 2: the day before they are not. -/
theorem not_in_force_before : inForce ⟨1969, 12, 30⟩ = false := by decide

end EuLaw.Trade.ExportRulesOverseasDepartments
