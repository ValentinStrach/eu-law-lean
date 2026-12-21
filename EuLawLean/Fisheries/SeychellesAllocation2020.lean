import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Seychelles Protocol: Regulation (EU) 2020/271

Source: Council Regulation (EU) 2020/271 of 20 February 2020 on the allocation of the
fishing opportunities under the Protocol on the implementation of the Sustainable
Fisheries Partnership Agreement between the European Union and the Republic of Seychelles
(2020-2026), OJ L 60, 28.2.2020, p. 1, CELEX 32020R0271, ELI
<https://eur-lex.europa.eu/eli/reg/2020/271/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32020R0271).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seine vessels, Spain 22, France 16, Italy 2, total 40; surface longliners,
  Spain 2, France 4, Portugal 2, total 8. Per Member State: Spain 24, France 20, Italy 2,
  Portugal 2, 48 vessels in all, with France's share among the seiners the largest.
* Art. 2: entry into force on 29 February 2020, the day after the 28 February 2020
  publication - a leap day, which the kernel proves - with application from 24 February
  2020 (the signature, recital 8), proved to precede the entry into force by 5 days
  (retroactive application).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days.

Not modelled: the Partnership Agreement and the Protocol themselves, the authorisation
procedure.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2020

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1. -/
inductive Category where
  | purseSeiners
  | surfaceLongliners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the five allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .purseSeiners, 22⟩, ⟨"France", .purseSeiners, 16⟩,
    ⟨"Italy", .purseSeiners, 2⟩, ⟨"Spain", .surfaceLongliners, 2⟩,
    ⟨"France", .surfaceLongliners, 4⟩, ⟨"Portugal", .surfaceLongliners, 2⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the purse seiner lines total 40 (22 + 16 + 2).
    -/
theorem seiners_total : totalFor .purseSeiners = 40 := by decide

/-- Art. 1(b): the surface longliner lines total 8 (2 + 4 + 2).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 8 := by decide

/-- Art. 1: 48 vessels in total.
    -/
theorem grand_total :
    totalFor .purseSeiners + totalFor .surfaceLongliners = 48 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 24 vessels (22 + 2).
    -/
theorem spain_total : stateTotal "Spain" = 24 := by decide

/-- Art. 1: France gets 20 vessels (16 + 4).
    -/
theorem france_total : stateTotal "France" = 20 := by decide

/-- Art. 1: Italy and Portugal get 2 vessels each.
    -/
theorem italy_portugal_total :
    stateTotal "Italy" = 2 ∧ stateTotal "Portugal" = 2 := by decide

/-- Art. 1: the four Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" +
      stateTotal "Portugal" = 48 := by decide

/-- Art. 1: Spain's share exceeds France's overall.
    -/
theorem spain_exceeds_france : stateTotal "France" < stateTotal "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 60, 28.2.2020, p. 1).
    -/
def published : Date := ⟨2020, 2, 28⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 29 February 2020, a leap day.
    -/
theorem entered : entryOn published = ⟨2020, 2, 29⟩ := by decide

/-- Art. 2: the leap day exists in 2020.
    -/
theorem leap_day : (⟨2020, 2, 29⟩ : Date).Valid := by decide

/-- Art. 2: the date of application, 24 February 2020 (the signature).
    -/
def appliesFrom : Date := ⟨2020, 2, 24⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: five days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 5 := by decide

end EuLaw.Fisheries.SeychellesAllocation2020
