import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Madagascar Protocol: Regulation (EU) No 1350/2014

Source: Council Regulation (EU) No 1350/2014 of 15 December 2014 concerning the allocation
of the fishing opportunities under the Protocol setting out the fishing opportunities and
the financial contribution provided for by the Fisheries Partnership Agreement between the
Republic of Madagascar and the European Community, OJ L 365, 19.12.2014, p. 44, CELEX
32014R1350, ELI <https://eur-lex.europa.eu/eli/reg/2014/1350/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32014R1350).

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 20, France 19, Italy 1, total 40; surface longliners over 100 GT,
  Spain 18, France 9, Portugal 5, total 32; surface longliners of 100 GT or below,
  France 22. Per Member State: France 50, Spain 38, Portugal 5, Italy 1, 94 vessels in all,
  with France's share the largest.
* Art. 1(2): the shark catching limits are distributed Spain 207 tonnes, France 34,
  Portugal 9, proved to add up to 250 tonnes, with Spain's share proved the majority.
* Art. 1(3): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(4): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(5): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 20 December 2014, the day after the 19 December 2014
  publication, with application from the signature date of the Protocol and at the earliest
  from 1 January 2015 (the provisional application, recital 6), modelled as the later of
  the two and proved never to precede 1 January 2015.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* The shark limits are in tonnes, kept apart from the vessel counts.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signature date of the Protocol.
-/

namespace EuLaw.Fisheries.MadagascarAllocation2014

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the vessel allocation -/

/-- The three vessel categories of Art. 1(1). -/
inductive Category where
  | tunaSeiners
  | over100Longliners
  | upTo100Longliners
  deriving DecidableEq, Repr

/-- One allocation line. -/
structure Allocation where
  memberState : String
  category : Category
  vessels : Nat
  deriving Repr

/-- Art. 1: the eight allocation lines. -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 20⟩, ⟨"France", .tunaSeiners, 19⟩,
    ⟨"Italy", .tunaSeiners, 1⟩, ⟨"Spain", .over100Longliners, 18⟩,
    ⟨"France", .over100Longliners, 9⟩, ⟨"Portugal", .over100Longliners, 5⟩,
    ⟨"France", .upTo100Longliners, 22⟩]

/-- Art. 1: seven lines.
    -/
theorem allocation_count : allocations.length = 7 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(a): the tuna seiner lines total 40 (20 + 19 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 40 := by decide

/-- Art. 1(b): the longliner lines over 100 GT total 32 (18 + 9 + 5).
    -/
theorem over100_total : totalFor .over100Longliners = 32 := by decide

/-- Art. 1(c): the longliner lines of 100 GT or below total 22.
    -/
theorem upto100_total : totalFor .upTo100Longliners = 22 := by decide

/-- Art. 1: 94 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .over100Longliners +
      totalFor .upTo100Longliners = 94 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: France gets 50 vessels (19 + 9 + 22).
    -/
theorem france_total : stateTotal "France" = 50 := by decide

/-- Art. 1: Spain gets 38 vessels (20 + 18).
    -/
theorem spain_total : stateTotal "Spain" = 38 := by decide

/-- Art. 1: France's share exceeds Spain's.
    -/
theorem france_exceeds_spain : stateTotal "Spain" < stateTotal "France" := by decide

/-- Art. 1: the four Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "France" + stateTotal "Spain" + stateTotal "Portugal" +
      stateTotal "Italy" = 94 := by decide

/-! ## Art. 1(2): the shark limits -/

/-- The Member States of the shark limit table (Art. 1(2)). -/
inductive SharkState where
  | spain
  | france
  | portugal
  deriving DecidableEq, Repr

/-- Art. 1(2): the shark catching limit in tonnes per Member State. -/
def sharkTonnes : SharkState → Nat
  | .spain => 207
  | .france => 34
  | .portugal => 9

/-- Art. 1(2): the three rows of the table.
    -/
def sharkStates : List SharkState := [.spain, .france, .portugal]

/-- Art. 1(2): the limits add up to 250 tonnes.
    -/
theorem shark_total : (sharkStates.map sharkTonnes).foldl (· + ·) 0 = 250 := by decide

/-- Art. 1(2): Spain's share is the majority of the shark limit.
    -/
theorem spain_shark_majority : 250 < 2 * sharkTonnes .spain := by decide

/-- Art. 1(2): Spain's limit exceeds France's and Portugal's together.
    -/
theorem spain_exceeds_others :
    sharkTonnes .france + sharkTonnes .portugal < sharkTonnes .spain := by decide

/-! ## Art. 1(5): the confirmation deadline -/

/-- Art. 1(5): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(5): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(5): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(4): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(4): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(4): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 365, 19.12.2014, p. 44).
    -/
def published : Date := ⟨2014, 12, 19⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 20 December 2014.
    -/
theorem entered : entryOn published = ⟨2014, 12, 20⟩ := by decide

/-- Art. 2: the earliest application date, 1 January 2015.
    -/
def earliest : Date := ⟨2015, 1, 1⟩

/-- Art. 2: application from the Protocol signature date, at the earliest 1 January 2015.
    -/
def appliesFrom (signature : Date) : Date :=
  if signature.toDays < earliest.toDays then earliest else signature

/-- Art. 2: a signature before 1 January 2015 gives application from 1 January 2015.
    -/
theorem appliesFrom_early :
    appliesFrom ⟨2014, 12, 1⟩ = earliest := by decide

/-- Art. 2: a signature after 1 January 2015 gives application from the signature date.
    -/
theorem appliesFrom_late :
    appliesFrom ⟨2015, 2, 1⟩ = ⟨2015, 2, 1⟩ := by decide

/-- Art. 2: application never precedes 1 January 2015.
    -/
theorem appliesFrom_ge (signature : Date) : earliest ≤ appliesFrom signature := by
  unfold appliesFrom
  by_cases h : signature.toDays < earliest.toDays
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.le_of_not_lt h

end EuLaw.Fisheries.MadagascarAllocation2014
