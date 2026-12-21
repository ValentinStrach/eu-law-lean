import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cape Verde Protocol: Regulation (EU) No 660/2011

Source: Council Regulation (EU) No 660/2011 of 9 June 2011 concerning the allocation of
fishing opportunities under the Protocol agreed between the European Union and the
Republic of Cape Verde setting out the fishing opportunities and the financial
contribution provided for in the Fisheries Partnership Agreement between the two parties
currently in force, OJ L 181, 9.7.2011, p. 20, CELEX 32011R0660, ELI
<https://eur-lex.europa.eu/eli/reg/2011/660/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32011R0660).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 16, France 12, total 28; surface longliners, Spain 26,
  Portugal 9, total 35; pole-and-line tuna vessels, Spain 7, France 4, total 11.
  Per Member State: Spain 49, France 16, Portugal 9, 74 vessels in all, with Spain's
  share proved the majority and allocated in all three categories.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008, and the deadline of Art. 10(1) is set at
  10 working days, modelled as two full working weeks, from a Monday proved to span
  fourteen calendar days.
* Art. 2: entry into force on 10 July 2011, the day after the 9 July 2011 publication,
  with application from 1 September 2011 (the expiry of the previous Protocol being
  31 August 2011, recital 6), proved to follow the entry into force by 53 days.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2011

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The three vessel categories of Art. 1(1). -/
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

/-- Art. 1: the seven allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 16⟩, ⟨"France", .tunaSeiners, 12⟩,
    ⟨"Spain", .surfaceLongliners, 26⟩, ⟨"Portugal", .surfaceLongliners, 9⟩,
    ⟨"Spain", .poleAndLine, 7⟩, ⟨"France", .poleAndLine, 4⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the surface longliner lines total 35 (26 + 9).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 35 := by decide

/-- Art. 1(c): the pole-and-line lines total 11 (7 + 4).
    -/
theorem poleAndLine_total : totalFor .poleAndLine = 11 := by decide

/-- Art. 1: 74 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine = 74 := by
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

/-- Art. 1: Spain gets 49 vessels (16 + 26 + 7).
    -/
theorem spain_total : stateTotal "Spain" = 49 := by decide

/-- Art. 1: France gets 16 vessels (12 + 4).
    -/
theorem france_total : stateTotal "France" = 16 := by decide

/-- Art. 1: Portugal gets 9 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 9 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 74 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 74 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 1(3): the deadline -/

/-- Art. 1(3): the deadline of Art. 10(1) of Regulation 1006/2008, in working days.
    -/
def authorisationDeadlineWorkingDays : Nat := 10

/-- Art. 1(3): 10 working days are two full working weeks.
    -/
theorem deadline_two_weeks : authorisationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(3): the deadline of ten working days, from a Monday: fourteen calendar days.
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

/-- Publication in the Official Journal (OJ L 181, 9.7.2011, p. 20).
    -/
def published : Date := ⟨2011, 7, 9⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 10 July 2011.
    -/
theorem entered : entryOn published = ⟨2011, 7, 10⟩ := by decide

/-- Art. 2: the date of application, 1 September 2011.
    -/
def appliesFrom : Date := ⟨2011, 9, 1⟩

/-- Art. 2: application follows entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 2: fifty-three days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 53 := by decide

end EuLaw.Fisheries.CapeVerdeAllocation2011
