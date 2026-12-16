import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Côte d'Ivoire Protocol: Regulation (EU) 2025/1193

Source: Council Regulation (EU) 2025/1193 of 25 April 2025 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership Agreement
between the Republic of Côte d'Ivoire and the European Community (2025-2029), OJ L,
2025/1193, 2.7.2025, CELEX 32025R1193, ELI
<https://eur-lex.europa.eu/eli/reg/2025/1193/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32025R1193).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated: (a) 25 tuna seiners, Spain 14 and
  France 11; (b) 7 surface longliners, Spain 5 and Portugal 2.
* Art. 2: entry into force on the date of publication in the Official Journal (2 July 2025,
  the publication-day rule, not the usual day following), and application from 6 June 2025,
  the signature of the Protocol, which applies provisionally from then.

Assumptions:
* Vessels are whole numbers, Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.CoteDIvoireAllocation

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
  [⟨"Spain", .tunaSeiners, 14⟩, ⟨"France", .tunaSeiners, 11⟩,
    ⟨"Spain", .surfaceLongliners, 5⟩, ⟨"Portugal", .surfaceLongliners, 2⟩]

/-- Art. 1: four lines. -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): 25 tuna seiners (14 + 11). -/
theorem seiners_total : totalFor .tunaSeiners = 25 := rfl

/-- Art. 1(b): 7 surface longliners (5 + 2). -/
theorem longliners_total : totalFor .surfaceLongliners = 7 := rfl

/-- Art. 1: 32 vessels in total. -/
theorem grand_total : totalFor .tunaSeiners + totalFor .surfaceLongliners = 32 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is in both categories. -/
theorem spain_in_both :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2025/1193, 2.7.2025). -/
def published : Date := ⟨2025, 7, 2⟩

/-- Art. 2: entry into force on the date of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: the entry is on 2 July 2025. -/
theorem in_force_day : entryOn published = published := entry_eq published

/-- Art. 2: the date of application, 6 June 2025. -/
def appliesFrom : Date := ⟨2025, 6, 6⟩

/-- Art. 2: application precedes publication (retroactive application). -/
theorem retroactive : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.CoteDIvoireAllocation
