import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritius Protocol: Regulation (EU) No 2018/76

Source: Council Regulation (EU) 2018/76 of 23 October 2017 on the allocation of fishing
opportunities under the Protocol setting out the fishing opportunities and the financial
contribution provided for by the Fisheries Partnership Agreement between the European
Union and the Republic of Mauritius, OJ L 14, 19.1.2018, p. 1, CELEX 32018R0076, ELI
<https://eur-lex.europa.eu/eli/reg/2018/76/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32018R0076).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 22, France 16, Italy 2, total 40; surface long-liners, Spain 12,
  France 29, Portugal 4, total 45.
  Per Member State: France 45, Spain 34, Portugal 4, Italy 2, 85 vessels in all, with
  France's share the largest and the long-liner total proved to exceed the seiner one.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not exhaust the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline of Art. 10(1) is set at ten working days from the date the
  Commission submits its request, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on the third day following the 19 January 2018 publication,
  modelled as publication plus three calendar days (Regulation 1182/71 reading) and
  proved to be 22 January 2018, with application from 8 December 2017 (the Protocol
  signature), proved to precede the entry into force by 45 days.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* The third day following publication is read as the third calendar day after it.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.MauritiusAllocation2018

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1(1). -/
inductive Category where
  | tunaSeiners
  | surfaceLongLiners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the six allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 16⟩,
    ⟨"Italy", .tunaSeiners, 2⟩, ⟨"Spain", .surfaceLongLiners, 12⟩,
    ⟨"France", .surfaceLongLiners, 29⟩, ⟨"Portugal", .surfaceLongLiners, 4⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 40 (22 + 16 + 2).
    -/
theorem seiners_total : totalFor .tunaSeiners = 40 := by decide

/-- Art. 1(b): the surface long-liner lines total 45 (12 + 29 + 4).
    -/
theorem longLiners_total : totalFor .surfaceLongLiners = 45 := by decide

/-- Art. 1: 85 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongLiners = 85 := by decide

/-- Art. 1: the long-liner opportunities exceed the seiner ones.
    -/
theorem longLiners_exceed_seiners :
    totalFor .tunaSeiners < totalFor .surfaceLongLiners := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: France gets 45 vessels (16 + 29).
    -/
theorem france_total : stateTotal "France" = 45 := by decide

/-- Art. 1: Spain gets 34 vessels (22 + 12).
    -/
theorem spain_total : stateTotal "Spain" = 34 := by decide

/-- Art. 1: France's share exceeds Spain's.
    -/
theorem france_exceeds_spain : stateTotal "Spain" < stateTotal "France" := by decide

/-- Art. 1: the four Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" +
      stateTotal "Italy" = 85 := by decide

/-! ## Art. 1(4): the deadline -/

/-- Art. 1(4): the deadline of Art. 10(1) of Regulation 1006/2008, in working days.
    -/
def authorisationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : authorisationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(4): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(3): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(3): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(3): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 14, 19.1.2018, p. 1).
    -/
def published : Date := ⟨2018, 1, 19⟩

/-- Art. 2: entry into force on the third day following publication.
    -/
def entryOn (d : Date) : Date := d.addDays 3

/-- Art. 2: three days after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 3 := by
  unfold entryOn
  exact Date.toDays_addDays d 3

/-- Art. 2: the Regulation entered into force on 22 January 2018.
    -/
theorem entered : entryOn published = ⟨2018, 1, 22⟩ := by decide

/-- Art. 2: the date of application, 8 December 2017 (the Protocol signature).
    -/
def appliesFrom : Date := ⟨2017, 12, 8⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: 45 days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 45 := by decide

end EuLaw.Fisheries.MauritiusAllocation2018
