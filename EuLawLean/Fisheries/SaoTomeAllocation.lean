import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the São Tomé and Príncipe Protocol: Regulation (EU) 2025/2257

Source: Council Regulation (EU) 2025/2257 of 29 September 2025 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership Agreement
between the Democratic Republic of São Tomé and Príncipe and the European Community
(2025-2029), OJ L, 2025/2257, 6.11.2025, CELEX 32025R2257, ELI
<https://eur-lex.europa.eu/eli/reg/2025/2257/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R2257).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated: (a) 26 tuna seiners, Spain 15 and
  France 11; (b) 9 surface longliners, Spain 7 and Portugal 2.
* Art. 2: entry into force on the day following publication (OJ of 6 November 2025, so
  7 November 2025) and application from 6 October 2025, the date of signature of the
  Protocol, which applies provisionally from then.

Assumptions:
* Vessels are whole numbers, Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.SaoTomeAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1. -/
inductive Category where
  | tunaSeiners
  | surfaceLongliners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the four allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 15⟩, ⟨"France", .tunaSeiners, 11⟩,
    ⟨"Spain", .surfaceLongliners, 7⟩, ⟨"Portugal", .surfaceLongliners, 2⟩]

/-- Art. 1: four lines. -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): 26 tuna seiners (15 + 11). -/
theorem seiners_total : totalFor .tunaSeiners = 26 := rfl

/-- Art. 1(b): 9 surface longliners (7 + 2). -/
theorem longliners_total : totalFor .surfaceLongliners = 9 := rfl

/-- Art. 1: 35 vessels in total. -/
theorem grand_total : totalFor .tunaSeiners + totalFor .surfaceLongliners = 35 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: two Member States for the seiners. -/
theorem seiners_states : (memberStatesFor .tunaSeiners).length = 2 := rfl

/-- Art. 1: Spain is in both categories. -/
theorem spain_in_both :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" := by
  decide

/-- Art. 1: Portugal only in the longliners. -/
theorem portugal_only_longliners :
    (memberStatesFor .tunaSeiners).contains "Portugal" = false := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2025/2257, 6.11.2025). -/
def published : Date := ⟨2025, 11, 6⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 7 November 2025. -/
theorem inForce_day : inForce.toDays = (⟨2025, 11, 7⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 6 October 2025. -/
def appliesFrom : Date := ⟨2025, 10, 6⟩

/-- Art. 2: application precedes entry into force (retroactive application). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.SaoTomeAllocation
