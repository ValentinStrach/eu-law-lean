import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Madagascar Protocol: Regulation (EU) 2023/1478

Source: Council Regulation (EU) 2023/1478 of 26 June 2023 on the allocation of the fishing
opportunities under the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Republic of Madagascar (2023-2027),
OJ L 182, 19.7.2023, p. 84, CELEX 32023R1478, ELI
<https://eur-lex.europa.eu/eli/reg/2023/1478/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023R1478).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated:
  (a) tuna seiners, Spain 16, France 15, Italy 1, total 32;
  (b) surface longliners over 100 tonnes, Spain 7, France 4, Portugal 2, total 13;
  (c) surface longliners of 100 tonnes or less, France 20, total 20.
* Art. 2: entry into force on the date of publication in the Official Journal (19 July 2023),
  and application from 30 June 2023 (the signature of the Agreement and Protocol), with the
  Protocol applying provisionally from 1 July 2023 per the recitals.

Assumptions:
* Vessels are whole numbers, the Member States named.
* Tonnage is in tonnes, the boundary at 100 tonnes.
* Dates are calendar days.

Not modelled: the Agreement and Protocol themselves, the financial contribution and the
authorisation conditions.
-/

namespace EuLaw.Fisheries.MadagascarAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The three vessel categories of Art. 1. -/
inductive Category where
  | tunaSeiners
  | longlinersOver100
  | longlinersUpTo100
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the seven allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 16⟩, ⟨"France", .tunaSeiners, 15⟩,
    ⟨"Italy", .tunaSeiners, 1⟩, ⟨"Spain", .longlinersOver100, 7⟩,
    ⟨"France", .longlinersOver100, 4⟩, ⟨"Portugal", .longlinersOver100, 2⟩,
    ⟨"France", .longlinersUpTo100, 20⟩]

/-- Art. 1: seven lines. -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total the stated 32 (16 + 15 + 1). -/
theorem seiners_total : totalFor .tunaSeiners = 32 := rfl

/-- Art. 1(b): the longliner lines over 100 tonnes total the stated 13 (7 + 4 + 2). -/
theorem over100_total : totalFor .longlinersOver100 = 13 := rfl

/-- Art. 1(c): the longliner lines at or below 100 tonnes total the stated 20. -/
theorem upto100_total : totalFor .longlinersUpTo100 = 20 := rfl

/-- Art. 1: 65 vessels in total. -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .longlinersOver100 + totalFor .longlinersUpTo100 = 65 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: France is allocated in all three categories. -/
theorem france_in_all :
    (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .longlinersOver100).contains "France" ∧
      (memberStatesFor .longlinersUpTo100).contains "France" := by
  decide

/-- Art. 1: Spain in the seiners and the large longliners. -/
theorem spain_in_two :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .longlinersOver100).contains "Spain" ∧
      (memberStatesFor .longlinersUpTo100).contains "Spain" = false := by
  decide

/-- Art. 1: Italy only among the seiners. -/
theorem italy_only_seiners :
    (memberStatesFor .tunaSeiners).contains "Italy" ∧
      (memberStatesFor .longlinersOver100).contains "Italy" = false := by
  decide

/-- Art. 1: Portugal only among the large longliners. -/
theorem portugal_only_over100 :
    (memberStatesFor .longlinersOver100).contains "Portugal" ∧
      (memberStatesFor .tunaSeiners).contains "Portugal" = false := by
  decide

/-- Art. 1: the longliners are split at 100 tonnes, the category over 100 requiring more. -/
def over100Tonnes (tonnage : Nat) : Bool := decide (100 < tonnage)

/-- Art. 1: 101 tonnes is over 100. -/
theorem at_101 : over100Tonnes 101 = true := rfl

/-- Art. 1: exactly 100 tonnes is not (the second category is "less than or equal to 100"). -/
theorem at_100 : over100Tonnes 100 = false := rfl

/-- Art. 1: the two longliner categories are complementary. -/
theorem complementary (tonnage : Nat) :
    over100Tonnes tonnage = true ∨ over100Tonnes tonnage = false := by
  cases h : over100Tonnes tonnage
  · exact Or.inr rfl
  · exact Or.inl rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 182, 19.7.2023, p. 84). -/
def published : Date := ⟨2023, 7, 19⟩

/-- Art. 2: entry into force on the date of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: the Regulation entered into force on 19 July 2023. -/
theorem in_force_day : entryOn published = published := entry_eq published

/-- Art. 2: the date of application, 30 June 2023. -/
def appliesFrom : Date := ⟨2023, 6, 30⟩

/-- Art. 2: application precedes publication (retroactive). -/
theorem retroactive : appliesFrom.toDays < published.toDays := by decide

/-- Art. 2: the Protocol's provisional application from 1 July 2023 (recitals). -/
def provisionalStart : Date := ⟨2023, 7, 1⟩

/-- Art. 2: the Regulation applies one day before the provisional application of the Protocol.
    -/
theorem application_before_provisional : appliesFrom.toDays < provisionalStart.toDays := by
  decide

end EuLaw.Fisheries.MadagascarAllocation
