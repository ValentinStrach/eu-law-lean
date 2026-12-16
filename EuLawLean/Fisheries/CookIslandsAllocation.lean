import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the EU-Cook Islands Protocol: Regulation (EU) 2025/2627

Source: Council Regulation (EU) 2025/2627 of 17 November 2025 on the allocation of the fishing
opportunities provided for in the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Government of the Cook Islands
(2025-2032), OJ L, 2025/2627, 23.12.2025, CELEX 32025R2627, ELI
<https://eur-lex.europa.eu/eli/reg/2025/2627/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R2627).

Checked figures and rules:
* Art. 1: the tuna purse seiner opportunities of the Protocol are allocated: Spain 3 vessels,
  France 1 vessel.
* Art. 2: entry into force on the day following publication (OJ of 23 December 2025, so
  24 December 2025) and application from 9 December 2025, the date of signature of the
  Protocol, which Art. 13 of the Protocol allows to apply provisionally from signature.

Assumptions:
* The vessels are whole numbers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the fishing authorisation
conditions.
-/

namespace EuLaw.Fisheries.CookIslandsAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- One line of the allocation of Art. 1. -/
structure Allocation where
  memberState : String
  vessels : Nat
  deriving Repr

/-- Art. 1: the two allocation lines for tuna purse seiners. -/
def allocations : List Allocation := [⟨"Spain", 3⟩, ⟨"France", 1⟩]

/-- Art. 1: two Member States. -/
theorem allocation_count : allocations.length = 2 := rfl

/-- The total number of vessels. -/
def totalVessels : Nat := (allocations.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: four vessels in total (3 + 1). -/
theorem total_four : totalVessels = 4 := rfl

/-- Art. 1: Spain receives three. -/
theorem spain_three : (allocations.map (·.vessels)).head? = some 3 := rfl

/-- Art. 1: every allocation is positive. -/
theorem all_positive : allocations.all (fun a => decide (0 < a.vessels)) = true := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2025/2627, 23.12.2025). -/
def published : Date := ⟨2025, 12, 23⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 24 December 2025. -/
theorem inForce_day : inForce.toDays = (⟨2025, 12, 24⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, the signature of the Protocol. -/
def appliesFrom : Date := ⟨2025, 12, 9⟩

/-- Art. 2: application precedes entry into force, so the Regulation applies retroactively.
    -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes the publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- The provisional application of the Protocol (its Art. 13) from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.CookIslandsAllocation
