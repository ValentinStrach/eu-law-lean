import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritius Protocol: Regulation (EU) No 999/2012

Source: Council Regulation (EU) No 999/2012 of 9 October 2012 on the allocation of fishing
opportunities under the Protocol to the Fisheries Partnership Agreement between the
European Union and the Republic of Mauritius, OJ L 300, 30.10.2012, p. 37, CELEX
32012R0999, ELI <https://eur-lex.europa.eu/eli/reg/2012/999/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32012R0999).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna purse seiners, Spain 22, France 16, Italy 2, United Kingdom 1, total 41;
  surface longliners, Spain 12, France 29, Portugal 4, total 45.
  Per Member State: France 45, Spain 34, Portugal 4, Italy 2, United Kingdom 1,
  86 vessels in all, with France's share the largest and the longliner total proved to
  exceed the seiner one.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline of Art. 10(1) is set at 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 31 October 2012, the day after the 30 October 2012
  publication, with application from the entry into force of the Protocol (three years,
  recital 4), kept as a parameter and proved to make the application retroactive when the
  Protocol entered into force before publication.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the Protocol's own duration.
-/

namespace EuLaw.Fisheries.MauritiusAllocation2012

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

/-- Art. 1: the seven allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 22⟩, ⟨"France", .tunaSeiners, 16⟩,
    ⟨"Italy", .tunaSeiners, 2⟩, ⟨"United Kingdom", .tunaSeiners, 1⟩,
    ⟨"Spain", .surfaceLongliners, 12⟩, ⟨"France", .surfaceLongliners, 29⟩,
    ⟨"Portugal", .surfaceLongliners, 4⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna purse seiner lines total the stated 41 (22 + 16 + 2 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 41 := by decide

/-- Art. 1(b): the surface longliner lines total the stated 45 (12 + 29 + 4).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 45 := by decide

/-- Art. 1: 86 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners = 86 := by decide

/-- Art. 1: the longliner opportunities exceed the seiner ones.
    -/
theorem longliners_exceed_seiners :
    totalFor .tunaSeiners < totalFor .surfaceLongliners := by decide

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

/-- Art. 1: the five Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" +
      stateTotal "Italy" + stateTotal "United Kingdom" = 86 := by decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: the United Kingdom is allocated only among the seiners.
    -/
theorem uk_only_seiners :
    (memberStatesFor .tunaSeiners).contains "United Kingdom" ∧
      (memberStatesFor .surfaceLongliners).contains "United Kingdom" = false := by
  decide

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

/-- Publication in the Official Journal (OJ L 300, 30.10.2012, p. 37).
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

/-- Art. 2: application from the entry into force of the Protocol, kept as a parameter.
    -/
def appliesFrom (protocolEntry : Date) : Date := protocolEntry

/-- Art. 2: the application date is the Protocol's entry date itself.
    -/
theorem appliesFrom_eq (protocolEntry : Date) : appliesFrom protocolEntry = protocolEntry := rfl

/-- Art. 2: a Protocol in force before publication makes the application retroactive. -/
theorem retroactive (protocolEntry : Date) (h : protocolEntry.toDays < published.toDays) :
    appliesFrom protocolEntry < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MauritiusAllocation2012
