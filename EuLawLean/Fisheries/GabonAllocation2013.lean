import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Gabon Protocol: Regulation (EU) No 897/2013

Source: Council Regulation (EU) No 897/2013 of 22 July 2013 on the allocation of the
fishing opportunities under the Protocol setting out the fishing opportunities and
financial contribution provided for in the Fisheries Partnership Agreement between the
European Union and the Gabonese Republic, OJ L 250, 20.9.2013, p. 24, CELEX 32013R0897,
ELI <https://eur-lex.europa.eu/eli/reg/2013/897/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32013R0897).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  freezer tuna seiners, France 12, Spain 15, total 27; pole-and-line tuna vessels,
  Spain 7, France 1, total 8; 35 vessels in all. Per Member State: Spain 22,
  France 13, adding up to the grand total, with Spain's larger.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 21 September 2013, the day after the 20 September 2013
  publication, with application from the date of signature of the New Protocol (not
  stated in the Regulation, so kept as a parameter).

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in both categories (Spain and
  France are).
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signature date of the New Protocol.
-/

namespace EuLaw.Fisheries.GabonAllocation2013

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- The two vessel categories of Art. 1(1). -/
inductive Category where
  | freezerSeiners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the four allocation lines.
    -/
def allocations : List Allocation :=
  [⟨"France", .freezerSeiners, 12⟩, ⟨"Spain", .freezerSeiners, 15⟩,
    ⟨"Spain", .poleAndLine, 7⟩, ⟨"France", .poleAndLine, 1⟩]

/-- Art. 1: four lines.
    -/
theorem allocation_count : allocations.length = 4 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the freezer tuna seiner lines total 27 (12 + 15).
    -/
theorem seiners_total : totalFor .freezerSeiners = 27 := by decide

/-- Art. 1(b): the pole-and-line lines total 8 (7 + 1).
    -/
theorem pole_and_line_total : totalFor .poleAndLine = 8 := by decide

/-- Art. 1: 35 vessels in total.
    -/
theorem grand_total :
    totalFor .freezerSeiners + totalFor .poleAndLine = 35 := by decide

/-- Art. 1: the freezer seiner opportunities exceed the pole-and-line ones.
    -/
theorem seiners_exceed_pole_and_line :
    totalFor .poleAndLine < totalFor .freezerSeiners := by decide

/-- The Member States of a category. -/
def memberStatesFor (cat : Category) : List String :=
  (allocations.filter (fun a => a.category == cat)).map (·.memberState)

/-- Art. 1: Spain and France are both allocated in both categories.
    -/
theorem spain_france_in_both :
    (memberStatesFor .freezerSeiners).contains "Spain" ∧
      (memberStatesFor .freezerSeiners).contains "France" ∧
      (memberStatesFor .poleAndLine).contains "Spain" ∧
      (memberStatesFor .poleAndLine).contains "France" := by
  decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 22 vessels (15 + 7).
    -/
theorem spain_total : stateTotal "Spain" = 22 := by decide

/-- Art. 1: France gets 13 vessels (12 + 1).
    -/
theorem france_total : stateTotal "France" = 13 := by decide

/-- Art. 1: the two Member States' shares add up to the grand total.
    -/
theorem states_add_up : stateTotal "Spain" + stateTotal "France" = 35 := by decide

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

/-- Publication in the Official Journal (OJ L 250, 20.9.2013, p. 24).
    -/
def published : Date := ⟨2013, 9, 20⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 21 September 2013.
    -/
theorem entered : entryOn published = ⟨2013, 9, 21⟩ := by decide

/-- Art. 2: the date of application is the signature date of the New Protocol, not
    stated in the Regulation. -/
def appliesFrom (signature : Date) : Date := signature

/-- Art. 2: the application date is the signature date itself. -/
theorem appliesFrom_eq (signature : Date) : appliesFrom signature = signature := rfl

/-- Art. 2: a signature before the publication makes the application retroactive. -/
theorem retroactive (signature : Date) (h : signature.toDays < published.toDays) :
    appliesFrom signature < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.GabonAllocation2013
