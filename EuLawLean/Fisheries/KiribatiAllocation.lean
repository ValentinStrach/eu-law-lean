import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Kiribati Protocol: Regulation (EU) 2023/2186

Source: Council Regulation (EU) 2023/2186 of 6 September 2023 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership Agreement
between the European Community, on the one hand, and the Republic of Kiribati, on the other
(2023-2028), OJ L, 2023/2186, 18.10.2023, CELEX 32023R2186, ELI
<https://eur-lex.europa.eu/eli/reg/2023/2186/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R2186).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated: tuna seiners, Spain 3 vessels and
  France 1 vessel.
* Art. 2: entry into force on the day following publication (OJ of 18 October 2023, so
  19 October 2023) and application from 2 October 2023, the signature of the Protocol,
  which applies provisionally from then.

Assumptions:
* Vessels are whole numbers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.KiribatiAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- One allocation line. -/
structure Allocation where
  memberState : String
  vessels : Nat
  deriving Repr

/-- Art. 1: the two allocation lines for tuna seiners. -/
def allocations : List Allocation := [⟨"Spain", 3⟩, ⟨"France", 1⟩]

/-- Art. 1: two lines. -/
theorem allocation_count : allocations.length = 2 := rfl

/-- The total number of vessels. -/
def totalVessels : Nat := (allocations.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: four tuna seiners (3 + 1). -/
theorem total_four : totalVessels = 4 := rfl

/-- Art. 1: Spain receives three. -/
theorem spain_three : (allocations.map (·.vessels)).head? = some 3 := rfl

/-- Art. 1: every allocation is positive. -/
theorem all_positive : allocations.all (fun a => decide (0 < a.vessels)) = true := rfl

/-- Art. 1: Spain is allocated. -/
theorem spain_listed : (allocations.map (·.memberState)).contains "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2023/2186, 18.10.2023). -/
def published : Date := ⟨2023, 10, 18⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 19 October 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 10, 19⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 2 October 2023. -/
def appliesFrom : Date := ⟨2023, 10, 2⟩

/-- Art. 2: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.KiribatiAllocation
