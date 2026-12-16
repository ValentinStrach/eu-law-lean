import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cook Islands Protocol: Regulation (EU) 2021/2317

Source: Council Regulation (EU) 2021/2317 of 11 November 2021 on the allocation of fishing
opportunities under the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Government of the Cook Islands,
OJ L 462, 28.12.2021, p. 10, CELEX 32021R2317, ELI
<https://eur-lex.europa.eu/eli/reg/2021/2317/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32021R2317).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated: tuna seiners, Spain 3 vessels,
  France 1 vessel.
* Art. 2: entry into force on the day following publication (OJ of 28 December 2021, so
  29 December 2021) and application from 17 December 2021, the signature of the Protocol,
  which applies provisionally from then; the previous Protocol expired on 13 November 2021.

Assumptions:
* Vessels are whole numbers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.CookIslands2021

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- One allocation line. -/
structure Allocation where
  memberState : String
  vessels : Nat
  deriving Repr

/-- Art. 1: the two allocation lines. -/
def allocations : List Allocation := [⟨"Spain", 3⟩, ⟨"France", 1⟩]

/-- Art. 1: two lines. -/
theorem allocation_count : allocations.length = 2 := rfl

/-- The total number of vessels. -/
def totalVessels : Nat := (allocations.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: four vessels (3 + 1). -/
theorem total_four : totalVessels = 4 := rfl

/-- Art. 1: Spain receives three. -/
theorem spain_three : (allocations.map (·.vessels)).head? = some 3 := rfl

/-- Art. 1: every allocation is positive. -/
theorem all_positive : allocations.all (fun a => decide (0 < a.vessels)) = true := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 462, 28.12.2021, p. 10). -/
def published : Date := ⟨2021, 12, 28⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 29 December 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 12, 29⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 17 December 2021. -/
def appliesFrom : Date := ⟨2021, 12, 17⟩

/-- Art. 2: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- The expiry of the previous Protocol (13 November 2021). -/
def previousProtocolEnd : Date := ⟨2021, 11, 13⟩

/-- The new application comes after the expiry of the previous Protocol. -/
theorem after_previous_end : previousProtocolEnd.toDays < appliesFrom.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.CookIslands2021
