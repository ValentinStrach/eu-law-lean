import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cape Verde Protocol: Regulation (EU) No 1385/2014

Source: Council Regulation (EU) No 1385/2014 of 15 December 2014 on the allocation of
fishing opportunities under the Protocol between the European Union and the Republic of
Cape Verde setting out the fishing opportunities and the financial contribution provided
for in the Fisheries Partnership Agreement between the European Community and the Republic
of Cape Verde, OJ L 369, 24.12.2014, p. 31, CELEX 32014R1385, ELI
<https://eur-lex.europa.eu/eli/reg/2014/1385/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32014R1385).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 16, France 12, total 28; surface longliners, Spain 23, Portugal 7,
  total 30; pole-and-line tuna vessels, Spain 7, France 4, Portugal 2, total 13.
  Per Member State: Spain 46, France 16, Portugal 9, 71 vessels in all, with Spain's share
  proved the majority and allocated in all three categories.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 25 December 2014, the day after the 24 December 2014
  publication, with application from the signature date of the Protocol (not stated in the
  Regulation, so kept as a parameter), proved to make the application retroactive when the
  signature precedes publication.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signature date of the Protocol.
-/

namespace EuLaw.Fisheries.CapeVerdeAllocation2014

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
    ⟨"Spain", .surfaceLongliners, 23⟩, ⟨"Portugal", .surfaceLongliners, 7⟩,
    ⟨"Spain", .poleAndLine, 7⟩, ⟨"France", .poleAndLine, 4⟩,
    ⟨"Portugal", .poleAndLine, 2⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 28 (16 + 12).
    -/
theorem seiners_total : totalFor .tunaSeiners = 28 := by decide

/-- Art. 1(b): the surface longliner lines total 30 (23 + 7).
    -/
theorem longliners_total : totalFor .surfaceLongliners = 30 := by decide

/-- Art. 1(c): the pole-and-line lines total 13 (7 + 4 + 2).
    -/
theorem poleAndLine_total : totalFor .poleAndLine = 13 := by decide

/-- Art. 1: 71 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .surfaceLongliners + totalFor .poleAndLine = 71 := by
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

/-- Art. 1: Spain gets 46 vessels (16 + 23 + 7).
    -/
theorem spain_total : stateTotal "Spain" = 46 := by decide

/-- Art. 1: France gets 16 vessels (12 + 4).
    -/
theorem france_total : stateTotal "France" = 16 := by decide

/-- Art. 1: Portugal gets 9 vessels (7 + 2).
    -/
theorem portugal_total : stateTotal "Portugal" = 9 := by decide

/-- Art. 1: the three Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "Spain" + stateTotal "France" + stateTotal "Portugal" = 71 := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : 71 < 2 * stateTotal "Spain" := by decide

/-! ## Art. 1(4): the confirmation deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): ten working days are two full working weeks.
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

/-- Publication in the Official Journal (OJ L 369, 24.12.2014, p. 31).
    -/
def published : Date := ⟨2014, 12, 24⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 25 December 2014.
    -/
theorem entered : entryOn published = ⟨2014, 12, 25⟩ := by decide

/-- Art. 2: application from the signature date of the Protocol, kept as a parameter.
    -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 2: the application date is the signature date itself.
    -/
theorem appliesFrom_eq (signature : Date) : appliesFrom signature = signature := rfl

/-- Art. 2: a signature before the publication makes the application retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays < published.toDays) :
    appliesFrom signature < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.CapeVerdeAllocation2014
