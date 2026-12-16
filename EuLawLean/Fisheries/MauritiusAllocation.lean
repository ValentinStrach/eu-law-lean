import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritius Protocol: Regulation (EU) 2022/2584

Source: Council Regulation (EU) 2022/2584 of 8 November 2022 on the allocation of fishing
opportunities under the Protocol implementing the Fisheries Partnership Agreement between the
European Union and the Republic of Mauritius (2022-2026), OJ L 338, 30.12.2022, p. 2, CELEX
32022R2584, ELI <https://eur-lex.europa.eu/eli/reg/2022/2584/oj>, retrieved from CELLAR on
16 December 2026 (never consolidated; the CELEX text carries version 32022R2584).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated:
  (1) 40 purse seiners, Spain 22, France 16, Italy 2;
  (2) 45 surface longliners, Spain 12, France 29, Portugal 4.
* Art. 2: entry into force on the day following publication (OJ of 30 December 2022, so
  31 December 2022) and application from 8 November 2022, the signature of the Protocol,
  which applies provisionally from then.

Assumptions:
* Vessels are whole numbers, the Member States named.
* Dates are calendar days.

Not modelled: the Protocol itself, the financial contribution and the authorisation
conditions.
-/

namespace EuLaw.Fisheries.MauritiusAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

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

/-- Art. 1: the six allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .purseSeiners, 22⟩, ⟨"France", .purseSeiners, 16⟩,
    ⟨"Italy", .purseSeiners, 2⟩, ⟨"Spain", .surfaceLongliners, 12⟩,
    ⟨"France", .surfaceLongliners, 29⟩, ⟨"Portugal", .surfaceLongliners, 4⟩]

/-- Art. 1: six lines. -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: the purse seiner lines sum to the stated 40 (22 + 16 + 2). -/
theorem purse_total : totalFor .purseSeiners = 40 := rfl

/-- Art. 1: the longliner lines sum to the stated 45 (12 + 29 + 4). -/
theorem longliner_total : totalFor .surfaceLongliners = 45 := rfl

/-- Art. 1: the stated totals are the sums of the lines. -/
theorem stated_totals : 22 + 16 + 2 = 40 ∧ 12 + 29 + 4 = 45 := by decide

/-- Art. 1: 85 vessels in total. -/
theorem grand_total : totalFor .purseSeiners + totalFor .surfaceLongliners = 85 := rfl

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain and France are allocated in both categories. -/
theorem spain_france_both :
    (memberStatesFor .purseSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" ∧
      (memberStatesFor .purseSeiners).contains "France" ∧
      (memberStatesFor .surfaceLongliners).contains "France" := by
  decide

/-- Art. 1: Italy only in the purse seiners. -/
theorem italy_only_seiners :
    (memberStatesFor .purseSeiners).contains "Italy" ∧
      (memberStatesFor .surfaceLongliners).contains "Italy" = false := by
  decide

/-- Art. 1: Portugal only in the longliners. -/
theorem portugal_only_longliners :
    (memberStatesFor .surfaceLongliners).contains "Portugal" ∧
      (memberStatesFor .purseSeiners).contains "Portugal" = false := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 338, 30.12.2022, p. 2). -/
def published : Date := ⟨2022, 12, 30⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 31 December 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 12, 31⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 8 November 2022. -/
def appliesFrom : Date := ⟨2022, 11, 8⟩

/-- Art. 2: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: application also precedes publication. -/
theorem before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Provisional application of the Protocol from its signature. -/
def provisionalApplication (signed : Bool) : Bool := signed

end EuLaw.Fisheries.MauritiusAllocation
