import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Comoros Protocol: Regulation (EU) No 1390/2013

Source: Council Regulation (EU) No 1390/2013 of 16 December 2013 on the allocation of
fishing opportunities under the Protocol agreed between the European Union and the Union
of the Comoros setting out the fishing opportunities and financial contribution provided
for in the Fisheries Partnership Agreement currently in force between the two parties,
OJ L 349, 21.12.2013, p. 26, CELEX 32013R1390, ELI
<https://eur-lex.europa.eu/eli/reg/2013/1390/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32013R1390).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners (42), Spain 21, France 21, the two shares proved equal and adding up to
  the stated total; surface longliners (20), Spain 8, France 9, Portugal 3, proved to add
  up to the stated total, with France first, Spain second and Portugal third.
  Per Member State: Spain 29, France 30, Portugal 3, 62 vessels in all.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 22 December 2013, the day after the 21 December 2013
  publication, with application from 1 January 2014, proved to follow the entry into force
  by 10 days (the Protocol applies provisionally from that date, recital 6).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Partnership Agreement and the Protocol themselves, Regulation 1006/2008
and the authorisation procedure, Decision 2013/786/EU on the signing.
-/

namespace EuLaw.Fisheries.ComorosAllocation2013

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
  [⟨"Spain", .tunaSeiners, 21⟩, ⟨"France", .tunaSeiners, 21⟩,
    ⟨"Spain", .surfaceLongliners, 8⟩, ⟨"France", .surfaceLongliners, 9⟩,
    ⟨"Portugal", .surfaceLongliners, 3⟩]

/-- Art. 1: five lines.
    -/
theorem allocation_count : allocations.length = 5 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total the stated 42 (21 + 21).
    -/
theorem seiners_total : totalFor .tunaSeiners = 42 := by decide

/-- Art. 1(a): the two seiner shares are equal, 21 each.
    -/
theorem seiners_equal :
    ((allocations.filter (fun a => a.category == .tunaSeiners)).map (·.vessels))
      = [21, 21] := rfl

/-- Art. 1(b): the surface longliner lines total the stated 20 (8 + 9 + 3).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 20 := by decide

/-- Art. 1: 62 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 62 := by decide

/-- The allocation of one Member State in one category. -/
def allocated (cat : Category) (ms : String) : Nat :=
  ((allocations.filter (fun a => a.category == cat && a.memberState == ms))
    |>.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(b): the longliners are ordered France, Spain, Portugal.
    -/
theorem longliners_ordered :
    allocated .surfaceLongliners "Portugal" < allocated .surfaceLongliners "Spain" ∧
      allocated .surfaceLongliners "Spain" < allocated .surfaceLongliners "France" := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 29 vessels (21 + 8).
    -/
theorem spain_total : stateTotal "Spain" = 29 := by decide

/-- Art. 1: France gets 30 vessels (21 + 9).
    -/
theorem france_total : stateTotal "France" = 30 := by decide

/-- Art. 1: Portugal gets 3 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 3 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 62 := by decide

/-- Art. 1: France's total exceeds Spain's by one.
    -/
theorem france_one_ahead : stateTotal "Spain" + 1 = stateTotal "France" := by decide

/-! ## Art. 1(3): the confirmation deadline -/

/-- Art. 1(3): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(3): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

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

/-- Publication in the Official Journal (OJ L 349, 21.12.2013, p. 26).
    -/
def published : Date := ⟨2013, 12, 21⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 22 December 2013.
    -/
theorem entered : entryOn published = ⟨2013, 12, 22⟩ := by decide

/-- Art. 2: the date of application, 1 January 2014.
    -/
def appliesFrom : Date := ⟨2014, 1, 1⟩

/-- Art. 2: application follows entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 2: ten days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 10 := by decide

end EuLaw.Fisheries.ComorosAllocation2013
