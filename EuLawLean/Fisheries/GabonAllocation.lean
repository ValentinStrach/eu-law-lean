import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Gabon Protocol: Regulation (EU) 2021/1116

Source: Council Regulation (EU) 2021/1116 of 28 June 2021 on the allocation of fishing
opportunities under the Implementing Protocol to the Fisheries Partnership Agreement between
the Gabonese Republic and the European Community (2021-2026), OJ L 242, 8.7.2021, p. 1,
CELEX 32021R1116, ELI <https://eur-lex.europa.eu/eli/reg/2021/1116/oj>, retrieved from CELLAR
on 16 December 2026 (never consolidated; the CELEX text carries version 32021R1116).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated:
  (a) tuna seiners, Spain 15 vessels, France 12;
  (b) pole-and-line tuna vessels, Spain 5, France 1;
  (c) trawlers, Spain 4.
* Art. 2: entry into force on the day following publication (OJ of 8 July 2021, so 9 July
  2021), and application from the date of signature of the Protocol.

Assumptions:
* Vessels are whole numbers, the Member States named.
* The signature date is a parameter of the model, since the Regulation refers to it without
  stating it.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.GabonAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The three vessel categories of Art. 1. -/
inductive Category where
  | tunaSeiners
  | poleAndLine
  | trawlers
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the five allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 15⟩, ⟨"France", .tunaSeiners, 12⟩,
    ⟨"Spain", .poleAndLine, 5⟩, ⟨"France", .poleAndLine, 1⟩,
    ⟨"Spain", .trawlers, 4⟩]

/-- Art. 1: five lines. -/
theorem allocation_count : allocations.length = 5 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): 27 tuna seiners (15 + 12). -/
theorem seiners_total : totalFor .tunaSeiners = 27 := rfl

/-- Art. 1(b): 6 pole-and-line vessels (5 + 1). -/
theorem pole_total : totalFor .poleAndLine = 6 := rfl

/-- Art. 1(c): 4 trawlers. -/
theorem trawler_total : totalFor .trawlers = 4 := rfl

/-- Art. 1: 37 vessels in total. -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .poleAndLine + totalFor .trawlers = 37 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is allocated in all three categories. -/
theorem spain_in_all :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .poleAndLine).contains "Spain" ∧
      (memberStatesFor .trawlers).contains "Spain" := by
  decide

/-- Art. 1: France only among the seiners and pole-and-line vessels. -/
theorem france_in_two :
    (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .poleAndLine).contains "France" ∧
      (memberStatesFor .trawlers).contains "France" = false := by
  decide

/-- Art. 1: Spain is the only Member State for the trawlers. -/
theorem trawlers_spain_only : (memberStatesFor .trawlers).length = 1 := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 242, 8.7.2021, p. 1). -/
def published : Date := ⟨2021, 7, 8⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 9 July 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 7, 9⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application runs from the signature of the Protocol (a parameter). -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 2: with a signature before publication, application is retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays ≤ published.toDays) :
    (appliesFrom signature).toDays ≤ published.toDays := h

/-- The Protocol lasts five years (2021-2026). -/
def protocolYears : Nat := 5

/-- 2026 minus 2021 plus one is six calendar years for a five-year protocol. -/
theorem five_years : protocolYears = 5 := rfl

end EuLaw.Fisheries.GabonAllocation
