import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Micronesia Protocol: Regulation (EU) No 156/2011

Source: Council Regulation (EU) No 156/2011 of 13 December 2010 concerning the allocation of
the fishing opportunities under the Protocol to the Partnership Agreement between the
European Community and the Federated States of Micronesia on fishing in the Federated
States of Micronesia, OJ L 52, 25.2.2011, p. 66, CELEX 32011R0156, ELI
<https://eur-lex.europa.eu/eli/reg/2011/156/oj>, retrieved from CELLAR on 20 December 2026
(never consolidated; the CELEX text carries version 32011R0156).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seiners, Spain 5, France 1, total 6; surface longliners, Spain 12, total 12;
  18 vessels in all, with Spain 17 of them.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply, and the deadline of Art. 10(1) of Regulation 1006/2008 is set at 10 working days,
  modelled as two full working weeks, from a Monday proved to span fourteen calendar days.
* Art. 2: entry into force on 26 February 2011, the day after the 25 February 2011
  publication. No date of application is set.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories (Spain is).
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the five-year duration of the Protocol (Art. 13 of the Protocol,
recalled in recital 3).
-/

namespace EuLaw.Fisheries.MicronesiaAllocation2011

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

/-- Art. 1: the three allocation lines.
    -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 5⟩, ⟨"France", .tunaSeiners, 1⟩,
    ⟨"Spain", .surfaceLongliners, 12⟩]

/-- Art. 1: three lines.
    -/
theorem allocation_count : allocations.length = 3 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines total 6 (5 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 6 := by decide

/-- Art. 1(b): the surface longliner lines total 12.
    -/
theorem longliners_total : totalFor .surfaceLongliners = 12 := by decide

/-- Art. 1: 18 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 18 := by decide

/-- Art. 1: the longliner opportunities exceed the seiner ones.
    -/
theorem longliners_exceed_seiners :
    totalFor .tunaSeiners < totalFor .surfaceLongliners := by decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain is allocated in both categories.
    -/
theorem spain_in_both :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" := by
  decide

/-- Art. 1: France only among the tuna purse seiners.
    -/
theorem france_only_seiners :
    (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .surfaceLongliners).contains "France" = false := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 17 vessels (5 + 12).
    -/
theorem spain_total : stateTotal "Spain" = 17 := by decide

/-- Art. 1: France gets 1 vessel.
    -/
theorem france_total : stateTotal "France" = 1 := by decide

/-- Art. 1: the two Member States' shares add up to the grand total.
    -/
theorem states_add_up : stateTotal "Spain" + stateTotal "France" = 18 := by decide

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

/-! ## Art. 2: entry into force -/

/-- Publication in the Official Journal (OJ L 52, 25.2.2011, p. 66).
    -/
def published : Date := ⟨2011, 2, 25⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 26 February 2011.
    -/
theorem entered : entryOn published = ⟨2011, 2, 26⟩ := by decide

end EuLaw.Fisheries.MicronesiaAllocation2011
