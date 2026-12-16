import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the EU-Seychelles Protocol: Regulation (EU) 2026/1933

Source: Council Regulation (EU) 2026/1933 of 13 July 2026 on the allocation of the fishing
opportunities provided for in the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Republic of Seychelles (2026-2030),
OJ L, 2026/1933, 11.8.2026, CELEX 32026R1933, ELI
<https://eur-lex.europa.eu/eli/reg/2026/1933/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32026R1933).

Checked figures and rules:
* Art. 1: the fishing opportunities of the Protocol are allocated as follows: (a) tuna purse
  seine vessels: Spain 17, France 12, Italy 1; (b) surface longliners: Spain 2, France 4,
  Portugal 2.
* Art. 2: entry into force on the day following publication (OJ of 11 August 2026, so
  12 August 2026) and application from 27 July 2026, the date of the provisional application
  of the Protocol under its Art. 19.

Assumptions:
* The Member States are identified by their names, the vessel numbers are the figures of
  Art. 1.
* Dates are calendar days.

Not modelled: the Protocol itself and the conditions of the fishing authorisations.
-/

namespace EuLaw.Fisheries.SeychellesAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The vessel categories of Art. 1. -/
inductive VesselCategory where
  | tunaPurseSeine
  | surfaceLongliner
  deriving DecidableEq, Repr

/-- One line of the allocation of Art. 1. -/
structure Allocation where
  memberState : String
  category : VesselCategory
  vessels : Nat
  deriving Repr

/-- Art. 1: the six allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaPurseSeine, 17⟩, ⟨"France", .tunaPurseSeine, 12⟩,
    ⟨"Italy", .tunaPurseSeine, 1⟩, ⟨"Spain", .surfaceLongliner, 2⟩,
    ⟨"France", .surfaceLongliner, 4⟩, ⟨"Portugal", .surfaceLongliner, 2⟩]

/-- Art. 1: six lines. -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total number of vessels allocated in a category. -/
def totalFor (cat : VesselCategory) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): 30 tuna purse seine vessels (17 + 12 + 1). -/
theorem purse_seine_total : totalFor .tunaPurseSeine = 30 := rfl

/-- Art. 1(b): 8 surface longliners (2 + 4 + 2). -/
theorem longliner_total : totalFor .surfaceLongliner = 8 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : VesselCategory) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1(a): the tuna purse seine opportunities are shared among three Member States. -/
theorem purse_seine_states : (memberStatesFor .tunaPurseSeine).length = 3 := rfl

/-- Art. 1(b): so are the longliner ones. -/
theorem longliner_states : (memberStatesFor .surfaceLongliner).length = 3 := rfl

/-- Spain receives a purse seine allocation. -/
theorem spain_purse_seine : (allocations.filter (fun a => a.memberState == "Spain" ∧ a.category == .tunaPurseSeine)).length = 1 := rfl

/-- Every category has a positive total. -/
theorem positive_totals : 0 < totalFor .tunaPurseSeine ∧ 0 < totalFor .surfaceLongliner := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L, 2026/1933, 11.8.2026). -/
def published : Date := ⟨2026, 8, 11⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 12 August 2026. -/
theorem inForce_day : inForce.toDays = (⟨2026, 8, 12⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 27 July 2026. -/
def appliesFrom : Date := ⟨2026, 7, 27⟩

/-- Art. 2: application precedes entry into force, so the Regulation applies retroactively.
    -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes the publication itself. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- The provisional application of the Protocol (its Art. 19) is what allows the early date.
    -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.SeychellesAllocation
