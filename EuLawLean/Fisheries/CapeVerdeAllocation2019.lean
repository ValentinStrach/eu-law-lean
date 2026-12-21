import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cape Verde Protocol: Regulation (EU) 2019/952

Source: Council Regulation (EU) 2019/952 of 17 May 2019 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership
Agreement between the European Community and the Republic of Cape Verde (2019-2024),
OJ L 154, 12.6.2019, p. 31, CELEX 32019R0952, ELI
<https://eur-lex.europa.eu/eli/reg/2019/952/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32019R0952).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 16, France 12, total 28; surface longliners, Spain 21,
  Portugal 6, total 27; pole-and-line tuna vessels, Spain 8, France 4, Portugal 2,
  total 14. Per Member State: Spain 45, France 16, Portugal 8, 69 vessels in all, with
  Spain's share the majority and allocated in all three categories.
* Art. 2: entry into force on 13 June 2019, the day after the 12 June 2019 publication,
  with application from 20 May 2019 (the signature of the Protocol, recital 6), proved to
  precede the entry into force by 24 days (retroactive application).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* Dates are calendar days.

Not modelled: the Agreement and the Protocol themselves, the authorisation procedure.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The three vessel categories of Art. 1. -/
inductive Category where
  | tunaSeiners
  | surfaceLongliners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the seven allocation lines (the OJ text spells the Republic "Capo Verde"
    once in Art. 1; the allocation names the Member States, not the third country). -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 16⟩, ⟨"France", .tunaSeiners, 12⟩,
    ⟨"Spain", .surfaceLongliners, 21⟩, ⟨"Portugal", .surfaceLongliners, 6⟩,
    ⟨"Spain", .poleAndLine, 8⟩, ⟨"France", .poleAndLine, 4⟩,
    ⟨"Portugal", .poleAndLine, 2⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the surface longliner lines total 27 (21 + 6).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 27 := by decide

/-- Art. 1(c): the pole-and-line lines total 14 (8 + 4 + 2).
    -/
theorem poleAndLine_total : totalFor .poleAndLine = 14 := by decide

/-- Art. 1: 69 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine = 69 := by
  decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is allocated in all three categories.
    -/
theorem spain_in_all :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" ∧
      (memberStatesFor .poleAndLine).contains "Spain" := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 45 vessels (16 + 21 + 8).
    -/
theorem spain_total : stateTotal "Spain" = 45 := by decide

/-- Art. 1: France gets 16 vessels (12 + 4).
    -/
theorem france_total : stateTotal "France" = 16 := by decide

/-- Art. 1: Portugal gets 8 vessels (6 + 2).
    -/
theorem portugal_total : stateTotal "Portugal" = 8 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 69 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 69 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 154, 12.6.2019, p. 31).
    -/
def published : Date := ⟨2019, 6, 12⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 13 June 2019.
    -/
theorem entered : entryOn published = ⟨2019, 6, 13⟩ := by decide

/-- Art. 2: the date of application, 20 May 2019 (the Protocol signature).
    -/
def appliesFrom : Date := ⟨2019, 5, 20⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: twenty-four days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 24 := by decide

end EuLaw.Fisheries.CapeVerdeAllocation2019
