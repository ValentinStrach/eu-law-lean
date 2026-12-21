import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Seychelles Protocol: Regulation (EU) No 11/2014

Source: Council Regulation (EU) No 11/2014 of 16 December 2013 concerning the allocation of
fishing opportunities under the Protocol setting out the fishing opportunities and the
financial contribution provided for by the Fisheries Partnership Agreement between the
European Union and the Republic of Seychelles, OJ L 4, 9.1.2014, p. 38, CELEX 32014R0011,
ELI <https://eur-lex.europa.eu/eli/reg/2014/11/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32014R0011).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seiners, Spain 22, France 16, Italy 2, total 40; surface longliners,
  Spain 2, France 2, Portugal 2, total 6; 46 vessels in all, with Spain 24 and France 18.
  The longliners are split equally, two vessels to each of three Member States.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 10 January 2014, the day after the 9 January 2014 publication,
  with application from 18 January 2014, proved to follow the entry into force by 8 days
  (recital 7: from the provisional application of the new Protocol).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories (Spain and
  France are).
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.SeychellesAllocation2014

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
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 16⟩,
    ⟨"Italy", .tunaSeiners, 2⟩, ⟨"Spain", .surfaceLongliners, 2⟩,
    ⟨"France", .surfaceLongliners, 2⟩, ⟨"Portugal", .surfaceLongliners, 2⟩]

/-- Art. 1: six lines.
    -/
theorem allocation_count : allocations.length = 6 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines total the stated 40 (22 + 16 + 2).
    -/
theorem seiners_total : totalFor .tunaSeiners = 40 := by decide

/-- Art. 1(b): the surface longliner lines total the stated 6 (2 + 2 + 2).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 6 := by decide

/-- Art. 1: 46 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 46 := by decide

/-- Art. 1: the tuna purse seiner opportunities exceed the longliner ones.
    -/
theorem seiners_exceed_longliners :
    totalFor .surfaceLongliners < totalFor .tunaSeiners := by decide

/-- The allocation of one Member State in one category. -/
def allocated (cat : Category) (ms : String) : Nat :=
  ((allocations.filter (fun a => a.category == cat && a.memberState == ms))
    |>.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines are ordered Spain, France, Italy.
    -/
theorem seiners_ordered :
    allocated .tunaSeiners "Italy" < allocated .tunaSeiners "France" ∧
      allocated .tunaSeiners "France" < allocated .tunaSeiners "Spain" := by
  decide

/-- Art. 1(b): the surface longliners are split equally among three Member States.
    -/
theorem longliners_equal :
    allocated .surfaceLongliners "Spain" = allocated .surfaceLongliners "France" ∧
      allocated .surfaceLongliners "France" = allocated .surfaceLongliners "Portugal" ∧
      allocated .surfaceLongliners "Portugal" = 2 := by
  decide

/-- Art. 1(b): three Member States share the longliners.
    -/
theorem longliners_three_states :
    ((allocations.filter (fun a => a.category == .surfaceLongliners)).map
      (·.memberState)).eraseDups.length = 3 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 24 vessels (22 + 2).
    -/
theorem spain_total : stateTotal "Spain" = 24 := by decide

/-- Art. 1: France gets 18 vessels (16 + 2).
    -/
theorem france_total : stateTotal "France" = 18 := by decide

/-- Art. 1: Italy and Portugal get 2 vessels each.
    -/
theorem italy_portugal_total :
    stateTotal "Italy" = 2 ∧ stateTotal "Portugal" = 2 := by decide

/-- Art. 1: the four Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" +
      stateTotal "Portugal" = 46 := by decide

/-! ## Art. 1(4): the confirmation deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): 10 working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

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

/-- Publication in the Official Journal (OJ L 4, 9.1.2014, p. 38).
    -/
def published : Date := ⟨2014, 1, 9⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 10 January 2014.
    -/
theorem entered : entryOn published = ⟨2014, 1, 10⟩ := by decide

/-- Art. 2: the date of application, 18 January 2014.
    -/
def appliesFrom : Date := ⟨2014, 1, 18⟩

/-- Art. 2: application follows entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 2: eight days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 8 := by decide

end EuLaw.Fisheries.SeychellesAllocation2014
