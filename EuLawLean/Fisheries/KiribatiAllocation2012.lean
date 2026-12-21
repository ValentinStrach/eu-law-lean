import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Kiribati Protocol: Regulation (EU) No 998/2012

Source: Council Regulation (EU) No 998/2012 of 9 October 2012 on the allocation of fishing
opportunities under the Protocol setting out the fishing opportunities and financial
contribution provided for in the Fisheries Partnership Agreement between the European
Community, on the one hand, and the Republic of Kiribati, on the other, OJ L 300,
30.10.2012, p. 35, CELEX 32012R0998, ELI <https://eur-lex.europa.eu/eli/reg/2012/998/oj>,
retrieved from CELLAR on 20 December 2026 (never consolidated; the CELEX text carries
version 32012R0998).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol, provisionally applied from 16 September 2012,
  are allocated among the Member States: purse seine vessels, Spain 3, France 1, total 4;
  long-line vessels, Spain 3, Portugal 3, total 6, proved split equally. Per Member State:
  Spain 6, France 1, Portugal 3, 10 vessels in all.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline of Art. 10(1) is set at 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 31 October 2012, the day after the 30 October 2012
  publication, with application from 16 September 2012, proved to precede both the
  publication and the entry into force by 45 days (retroactive application).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.KiribatiAllocation2012

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1(1). -/
inductive Category where
  | purseSeiners
  | longLiners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the four allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .purseSeiners, 3⟩, ⟨"France", .purseSeiners, 1⟩,
    ⟨"Spain", .longLiners, 3⟩, ⟨"Portugal", .longLiners, 3⟩]

/-- Art. 1: four lines.
    -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the purse seiner lines total 4 (3 + 1).
    -/
theorem seiners_total : totalFor .purseSeiners = 4 := by decide

/-- Art. 1(b): the long-line lines total 6 (3 + 3).
    -/
theorem longLiners_total : totalFor .longLiners = 6 := by decide

/-- Art. 1: 10 vessels in total.
    -/
theorem grand_total :
    totalFor .purseSeiners + totalFor .longLiners = 10 := by decide

/-- The allocation of one Member State in one category. -/
def allocated (cat : Category) (ms : String) : Nat :=
  ((allocations.filter (fun a => a.category == cat && a.memberState == ms))
    |>.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(b): Spain and Portugal receive the same long-line share.
    -/
theorem longLiners_equal :
    allocated .longLiners "Spain" = allocated .longLiners "Portugal" := by decide

/-- Art. 1: Spain is allocated in both categories.
    -/
theorem spain_in_both :
    allocated .purseSeiners "Spain" = 3 ∧ allocated .longLiners "Spain" = 3 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 6 vessels (3 + 3).
    -/
theorem spain_total : stateTotal "Spain" = 6 := by decide

/-- Art. 1: France gets 1 vessel.
    -/
theorem france_total : stateTotal "France" = 1 := by decide

/-- Art. 1: Portugal gets 3 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 3 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 10 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 10 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 1(4): the deadline -/

/-- Art. 1(4): the deadline of Art. 10(1) of Regulation 1006/2008, in working days.
    -/
def authorisationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): 10 working days are two full working weeks.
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

/-- Publication in the Official Journal (OJ L 300, 30.10.2012, p. 35).
    -/
def published : Date := ⟨2012, 10, 30⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 31 October 2012.
    -/
theorem entered : entryOn published = ⟨2012, 10, 31⟩ := by decide

/-- Art. 2: the date of application, 16 September 2012 (provisional application).
    -/
def appliesFrom : Date := ⟨2012, 9, 16⟩

/-- Art. 2: application precedes publication: retroactive application.
    -/
theorem retroactive : appliesFrom < published := by decide

/-- Art. 2: forty-five days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 45 := by decide

end EuLaw.Fisheries.KiribatiAllocation2012
