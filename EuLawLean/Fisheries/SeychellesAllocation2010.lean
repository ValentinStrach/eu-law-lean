import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Seychelles Protocol: Regulation (EU) No 1263/2010

Source: Council Regulation (EU) No 1263/2010 of 20 December 2010 concerning the allocation
of the fishing opportunities under the Protocol setting out the fishing opportunities and
the financial contribution provided for by the Fisheries Partnership Agreement between the
European Community and the Republic of Seychelles, OJ L 345, 30.12.2010, p. 20, CELEX
32010R1263, ELI <https://eur-lex.europa.eu/eli/reg/2010/1263/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32010R1263).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seiners, Spain 22, France 23, Italy 3, total 48; surface longliners,
  Spain 2, France 5, Portugal 5, total 12; 60 vessels in all.
  Per Member State: France 28, Spain 24, Portugal 5, Italy 3, adding up to the 60,
  with France's share the largest.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008, and the deadline of Art. 10(1) is set at
  10 working days, modelled as two full working weeks, from a Monday proved to span
  fourteen calendar days.
* Art. 2: entry into force on 31 December 2010, the day after the 30 December 2010
  publication, with application from 18 January 2011, proved to follow the entry into
  force by 18 days.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2010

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

/-- Art. 1: the five allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 23⟩,
    ⟨"Italy", .tunaSeiners, 3⟩, ⟨"Spain", .surfaceLongliners, 2⟩,
    ⟨"France", .surfaceLongliners, 5⟩, ⟨"Portugal", .surfaceLongliners, 5⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines total 48 (22 + 23 + 3).
    -/
theorem seiners_total : totalFor .tunaSeiners = 48 := by decide

/-- Art. 1(b): the surface longliner lines total 12 (2 + 5 + 5).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 12 := by decide

/-- Art. 1: 60 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 60 := by decide

/-- The allocation of one Member State in one category. -/
def allocated (cat : Category) (ms : String) : Nat :=
  ((allocations.filter (fun a => a.category == cat && a.memberState == ms))
    |>.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines are ordered France, Spain, Italy.
    -/
theorem seiners_ordered :
    allocated .tunaSeiners "Italy" < allocated .tunaSeiners "Spain" ∧
      allocated .tunaSeiners "Spain" < allocated .tunaSeiners "France" := by
  decide

/-- Art. 1(b): France and Portugal receive the same longliner share, above Spain's.
    -/
theorem longliners_shares :
    allocated .surfaceLongliners "Portugal"
        = allocated .surfaceLongliners "France" ∧
      allocated .surfaceLongliners "Spain" < allocated .surfaceLongliners "France" := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: France gets 28 vessels (23 + 5).
    -/
theorem france_total : stateTotal "France" = 28 := by decide

/-- Art. 1: Spain gets 24 vessels (22 + 2).
    -/
theorem spain_total : stateTotal "Spain" = 24 := by decide

/-- Art. 1: France's share exceeds Spain's.
    -/
theorem france_exceeds_spain : stateTotal "Spain" < stateTotal "France" := by decide

/-- Art. 1: the four Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" +
      stateTotal "Italy" = 60 := by decide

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

/-- Publication in the Official Journal (OJ L 345, 30.12.2010, p. 20).
    -/
def published : Date := ⟨2010, 12, 30⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 31 December 2010.
    -/
theorem entered : entryOn published = ⟨2010, 12, 31⟩ := by decide

/-- Art. 2: the date of application, 18 January 2011.
    -/
def appliesFrom : Date := ⟨2011, 1, 18⟩

/-- Art. 2: application follows entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 2: eighteen days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 18 := by decide

end EuLaw.Fisheries.SeychellesAllocation2010
