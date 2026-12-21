import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cote d'Ivoire Protocol: Regulation (EU) 2018/1095

Source: Council Regulation (EU) 2018/1095 of 26 July 2018 on the allocation of fishing
opportunities under the Protocol on the implementation of the Fisheries Partnership
Agreement between the European Union and the Republic of Cote d'Ivoire (2018-2024),
OJ L 197, 3.8.2018, p. 1, CELEX 32018R1095, ELI
<https://eur-lex.europa.eu/eli/reg/2018/1095/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32018R1095).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 16, France 12, total 28; surface longliners, Spain 6,
  Portugal 2, total 8. Per Member State: Spain 22, France 12, Portugal 2,
  36 vessels in all, with Spain's share proved the majority.
* Art. 1(2): Regulation (EU) 2017/2403 on the sustainable management of external fishing
  fleets applies (recorded, not modelled; it repealed Regulation 1006/2008).
* Art. 2: entry into force on 4 August 2018, the day after the 3 August 2018 publication,
  with application from 1 August 2018 (the signature of the Protocol), proved to precede
  the entry into force by 3 days (retroactive application).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days.

Not modelled: the Agreement and the Protocol themselves, Regulation 2017/2403 and the
authorisation procedure, the reallocation of unused opportunities.
-/

namespace EuLaw.Fisheries.CoteDIvoireAllocation2018

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1(1). -/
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
    ⟨"Spain", .surfaceLongliners, 6⟩, ⟨"Portugal", .surfaceLongliners, 2⟩]

/-- Art. 1: four lines.
    -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the surface longliner lines total 8 (6 + 2).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 8 := by decide

/-- Art. 1: 36 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 36 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 22 vessels (16 + 6).
    -/
theorem spain_total : stateTotal "Spain" = 22 := by decide

/-- Art. 1: France gets 12 vessels.
    -/
theorem france_total : stateTotal "France" = 12 := by decide

/-- Art. 1: Portugal gets 2 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 2 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 36 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 36 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 197, 3.8.2018, p. 1).
    -/
def published : Date := ⟨2018, 8, 3⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 4 August 2018.
    -/
theorem entered : entryOn published = ⟨2018, 8, 4⟩ := by decide

/-- Art. 2: the date of application, 1 August 2018 (the signature).
    -/
def appliesFrom : Date := ⟨2018, 8, 1⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: three days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 3 := by decide

end EuLaw.Fisheries.CoteDIvoireAllocation2018
