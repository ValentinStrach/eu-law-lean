import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Sao Tome Protocol: Regulation (EU) 2019/2219

Source: Council Regulation (EU) 2019/2219 of 24 October 2019 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership
Agreement between the Democratic Republic of Sao Tome and Principe and the European
Community, OJ L 333, 27.12.2019, p. 31, CELEX 32019R2219, ELI
<https://eur-lex.europa.eu/eli/reg/2019/2219/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32019R2219).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 16, France 12, total 28; surface longliners, Spain 5, Portugal 1,
  total 6. Per Member State: Spain 21, France 12, Portugal 1, 34 vessels in all, with
  Spain's share the majority.
* Art. 2: entry into force on 28 December 2019, the day after the 27 December 2019
  publication, with application from 19 December 2019 (the Protocol signature, recital 5),
  proved to precede the entry into force by 9 days (retroactive application).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days.

Not modelled: the Agreement and the Protocol themselves, the authorisation procedure.
-/

namespace EuLaw.Fisheries.SaoTomeAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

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
  [⟨"Spain", .tunaSeiners, 16⟩, ⟨"France", .tunaSeiners, 12⟩,
    ⟨"Spain", .surfaceLongliners, 5⟩, ⟨"Portugal", .surfaceLongliners, 1⟩]

/-- Art. 1: four lines.
    -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the surface longliner lines total 6 (5 + 1).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 6 := by decide

/-- Art. 1: 34 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 34 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 21 vessels (16 + 5).
    -/
theorem spain_total : stateTotal "Spain" = 21 := by decide

/-- Art. 1: France gets 12 vessels.
    -/
theorem france_total : stateTotal "France" = 12 := by decide

/-- Art. 1: Portugal gets 1 vessel.
    -/
theorem portugal_total : stateTotal "Portugal" = 1 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 34 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 34 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 333, 27.12.2019, p. 31).
    -/
def published : Date := ⟨2019, 12, 27⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 28 December 2019.
    -/
theorem entered : entryOn published = ⟨2019, 12, 28⟩ := by decide

/-- Art. 2: the date of application, 19 December 2019 (the signature).
    -/
def appliesFrom : Date := ⟨2019, 12, 19⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: nine days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 9 := by decide

end EuLaw.Fisheries.SaoTomeAllocation2019
