import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cabo Verde Protocol: Regulation (EU) 2024/2158

Source: Council Regulation (EU) 2024/2158 of 15 July 2024 on the allocation of fishing
opportunities under Protocol (2024-2029) implementing the Fisheries Partnership Agreement
between the European Community and the Republic of Cabo Verde, OJ L, 2024/2158, 23.8.2024,
CELEX 32024R2158, ELI <https://eur-lex.europa.eu/eli/reg/2024/2158/oj>, retrieved from CELLAR
on 16 December 2026 (never consolidated; the CELEX text carries version 32024R2158).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated for its whole period:
  (a) tuna seiners, Spain 14, France 10, total 24; (b) pole-and-line tuna vessels, Spain 6,
  France 3, Portugal 1, total 10; (c) surface longliners, Spain 17, Portugal 5, total 22.
* Art. 2: entry into force on the day following publication (OJ of 23 August 2024, so
  24 August 2024) and application from 23 July 2024, the signature of the Protocol, which
  applies provisionally from then.

Assumptions:
* Vessels are whole numbers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.CaboVerdeAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The three vessel categories of Art. 1. -/
inductive Category where
  | tunaSeiners
  | poleAndLine
  | surfaceLongliners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the seven allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 14⟩, ⟨"France", .tunaSeiners, 10⟩,
    ⟨"Spain", .poleAndLine, 6⟩, ⟨"France", .poleAndLine, 3⟩,
    ⟨"Portugal", .poleAndLine, 1⟩, ⟨"Spain", .surfaceLongliners, 17⟩,
    ⟨"Portugal", .surfaceLongliners, 5⟩]

/-- Art. 1: seven lines. -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): 24 tuna seiners (14 + 10). -/
theorem seiners_total : totalFor .tunaSeiners = 24 := rfl

/-- Art. 1(b): 10 pole-and-line vessels (6 + 3 + 1). -/
theorem pole_total : totalFor .poleAndLine = 10 := rfl

/-- Art. 1(c): 22 surface longliners (17 + 5). -/
theorem longliners_total : totalFor .surfaceLongliners = 22 := rfl

/-- Art. 1: 56 vessels in total. -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .poleAndLine + totalFor .surfaceLongliners = 56 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is allocated in all three categories. -/
theorem spain_in_all :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .poleAndLine).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" := by
  decide

/-- Art. 1: France is allocated in two categories. -/
theorem france_in_two :
    (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .poleAndLine).contains "France" ∧
      (memberStatesFor .surfaceLongliners).contains "France" = false := by
  decide

/-- Art. 1: Portugal is allocated in two categories. -/
theorem portugal_in_two :
    (memberStatesFor .poleAndLine).contains "Portugal" ∧
      (memberStatesFor .surfaceLongliners).contains "Portugal" := by
  decide

/-- Art. 1: Portugal is not among the tuna seiners. -/
theorem portugal_not_seiners :
    (memberStatesFor .tunaSeiners).contains "Portugal" = false := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2024/2158, 23.8.2024). -/
def published : Date := ⟨2024, 8, 23⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 24 August 2024. -/
theorem inForce_day : inForce.toDays = (⟨2024, 8, 24⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 23 July 2024. -/
def appliesFrom : Date := ⟨2024, 7, 23⟩

/-- Art. 2: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.CaboVerdeAllocation
