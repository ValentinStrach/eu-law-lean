import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mozambique Protocol: Regulation (EU) No 134/2012

Source: Council Regulation (EU) No 134/2012 of 23 January 2012 concerning the allocation of
fishing opportunities under the Protocol to the Fisheries Partnership Agreement between the
European Community and the Republic of Mozambique, OJ L 46, 17.2.2012, p. 1, CELEX
32012R0134, ELI <https://eur-lex.europa.eu/eli/reg/2012/134/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32012R0134).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seiners, Spain 22, France 20, Italy 1, total 43; surface longliners,
  Spain 16, France 8, Portugal 7, United Kingdom 1, total 32; 75 vessels in all.
  Per Member State: Spain 38, France 28, Italy 1, Portugal 7, United Kingdom 1,
  adding up to the grand total.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 18 February 2012, the day after the 17 February 2012
  publication, with application from 1 February 2012, proved to precede it by 17 days
  (the previous Protocol expired on 31 December 2011, recital 6).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories (Spain and
  France are).
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.MozambiqueAllocation2012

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

/-- Art. 1: the seven allocation lines.
    -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 20⟩,
    ⟨"Italy", .tunaSeiners, 1⟩, ⟨"Spain", .surfaceLongliners, 16⟩,
    ⟨"France", .surfaceLongliners, 8⟩, ⟨"Portugal", .surfaceLongliners, 7⟩,
    ⟨"United Kingdom", .surfaceLongliners, 1⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines total the stated 43 (22 + 20 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 43 := by decide

/-- Art. 1(b): the surface longliner lines total the stated 32 (16 + 8 + 7 + 1).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 32 := by decide

/-- Art. 1: 75 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 75 := by decide

/-- Art. 1: the tuna purse seiner opportunities exceed the longliner ones.
    -/
theorem seiners_exceed_longliners :
    totalFor .surfaceLongliners < totalFor .tunaSeiners := by decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain and France are allocated in both categories.
    -/
theorem spain_france_in_both :
    (memberStatesFor .tunaSeiners).contains "Spain" ∧
      (memberStatesFor .surfaceLongliners).contains "Spain" ∧
      (memberStatesFor .tunaSeiners).contains "France" ∧
      (memberStatesFor .surfaceLongliners).contains "France" := by
  decide

/-- Art. 1: Italy only among the tuna purse seiners.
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

/-- Art. 1: the United Kingdom only among the surface longliners.
    -/
theorem uk_only_longliners :
    (memberStatesFor .surfaceLongliners).contains "United Kingdom" ∧
      (memberStatesFor .tunaSeiners).contains "United Kingdom" = false := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 38 vessels (22 + 16).
    -/
theorem spain_total : stateTotal "Spain" = 38 := by decide

/-- Art. 1: France gets 28 vessels (20 + 8).
    -/
theorem france_total : stateTotal "France" = 28 := by decide

/-- Art. 1: Italy gets 1 vessel.
    -/
theorem italy_total : stateTotal "Italy" = 1 := by decide

/-- Art. 1: Portugal gets 7 vessels.
    -/
theorem portugal_total : stateTotal "Portugal" = 7 := by decide

/-- Art. 1: the United Kingdom gets 1 vessel.
    -/
theorem uk_total : stateTotal "United Kingdom" = 1 := by decide

/-- Art. 1: the five Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Italy" +
      stateTotal "Portugal" + stateTotal "United Kingdom" = 75 := by decide

/-- Art. 1: Spain's share exceeds France's.
    -/
theorem spain_exceeds_france : stateTotal "France" < stateTotal "Spain" := by decide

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

/-- Publication in the Official Journal (OJ L 46, 17.2.2012, p. 1).
    -/
def published : Date := ⟨2012, 2, 17⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 18 February 2012.
    -/
theorem entered : entryOn published = ⟨2012, 2, 18⟩ := by decide

/-- Art. 2: the date of application, 1 February 2012.
    -/
def appliesFrom : Date := ⟨2012, 2, 1⟩

/-- Art. 2: application precedes entry into force: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: seventeen days between application and entry into force.
    -/
theorem days_between : (entryOn published).toDays - appliesFrom.toDays = 17 := by decide

end EuLaw.Fisheries.MozambiqueAllocation2012
