import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Comoros Protocol: Regulation (EU) No 1212/2010

Source: Council Regulation (EU) No 1212/2010 of 29 November 2010 concerning the allocation
of the fishing opportunities under the Partnership Agreement in the fisheries sector between
the European Community and the Union of the Comoros, OJ L 335, 18.12.2010, p. 19, CELEX
32010R1212, ELI <https://eur-lex.europa.eu/eli/reg/2010/1212/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32010R1212).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 22, France 22, Italy 1, total 45; surface longliners, Spain 12,
  France 8, Portugal 5, total 25; 70 vessels in all.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply, and the deadline of Art. 10(1) of Regulation 1006/2008 is set at 10 working days,
  modelled as two full working weeks, from a Monday proved to span fourteen calendar days.
* Art. 2: entry into force on 19 December 2010, the day after the 18 December 2010
  publication, and application from 1 January 2011, thirteen days after entry.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories (Spain is).
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.ComorosAllocation2010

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

/-- Art. 1: the six allocation lines.
    -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 22⟩,
    ⟨"Italy", .tunaSeiners, 1⟩, ⟨"Spain", .surfaceLongliners, 12⟩,
    ⟨"France", .surfaceLongliners, 8⟩, ⟨"Portugal", .surfaceLongliners, 5⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total the stated 45 (22 + 22 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 45 := by decide

/-- Art. 1(b): the surface longliner lines total the stated 25 (12 + 8 + 5).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 25 := by decide

/-- Art. 1: 70 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 70 := by decide

/-- Art. 1: the tuna seiner opportunities exceed the longliner ones.
    -/
theorem seiners_exceed_longliners :
    totalFor .surfaceLongliners < totalFor .tunaSeiners := by decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is allocated in both categories.
    -/
theorem spain_in_both :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" := by
  decide

/-- Art. 1: France is allocated in both categories.
    -/
theorem france_in_both :
    (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .surfaceLongliners).contains "France" := by
  decide

/-- Art. 1: Italy only among the tuna seiners.
    -/
theorem italy_only_seiners :
    (memberStatesFor .tunaSeiners).contains "Italy" ∧
      (memberStatesFor .surfaceLongliners).contains "Italy" = false := by
  decide

/-- Art. 1: Portugal only among the surface longliners.
    -/
theorem portugal_only_longliners :
    (memberStatesFor .surfaceLongliners).contains "Portugal" ∧
      (memberStatesFor .tunaSeiners).contains "Portugal" = false := by
  decide

/-! ## Art. 1(3): the deadline for other Member States -/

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

/-- Publication in the Official Journal (OJ L 335, 18.12.2010, p. 19).
    -/
def published : Date := ⟨2010, 12, 18⟩

/-- Art. 2: entry into force the first day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 19 December 2010.
    -/
theorem entered : entryOn published = ⟨2010, 12, 19⟩ := by decide

/-- Art. 2: the date of application, 1 January 2011.
    -/
def appliesFrom : Date := ⟨2011, 1, 1⟩

/-- Art. 2: application starts after entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 2: thirteen days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 13 := by decide

end EuLaw.Fisheries.ComorosAllocation2010
