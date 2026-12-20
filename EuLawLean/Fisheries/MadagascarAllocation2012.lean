import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Madagascar Protocol: Regulation (EU) No 1258/2012

Source: Council Regulation (EU) No 1258/2012 of 28 November 2012 on the allocation of the
fishing opportunities under the Protocol agreed between the European Union and the Republic
of Madagascar setting out fishing opportunities and the financial contribution provided for
in the Fisheries Partnership Agreement between the two parties currently in force,
OJ L 361, 31.12.2012, p. 85, CELEX 32012R1258, ELI
<https://eur-lex.europa.eu/eli/reg/2012/1258/oj>, as amended by Council Regulation (EU)
No 1389/2013, consolidated text 02012R1258-20140101 retrieved from CELLAR on
20 December 2026.

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  tuna seiners, Spain 21, France 18, Italy 1, total 40; surface longliners over 100 GT,
  Spain 17, France 9, Portugal 5, United Kingdom 3, total 34; surface longliners of
  100 GT or below, France 22; 96 vessels in all. Per Member State: France 49, Spain 38,
  Portugal 5, United Kingdom 3, Italy 1, adding up to the 96, with France's share the
  largest.
* Art. 1a (inserted by Regulation 1389/2013): the shark tonnage is 200 tonnes per year,
  Spain 166, Portugal 27, France 7, United Kingdom 0, proved to add up to 200, with Spain's
  share proved the majority.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 1 January 2013, the day after the 31 December 2012
  publication, with application from the signature date of the Protocol and at the
  earliest from 1 January 2013, modelled as the later of the two and proved never to
  precede 1 January 2013.

Assumptions:
* Vessels are whole numbers; a Member State can be allocated in several categories.
* The shark tonnage is in tonnes, kept apart from the vessel counts.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signature date of the Protocol.
-/

namespace EuLaw.Fisheries.MadagascarAllocation2012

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

/-- Art. 1: the eight allocation lines.
    -/
def allocations : List Allocation :=
  [⟨"Spain", .tunaSeiners, 21⟩, ⟨"France", .tunaSeiners, 18⟩,
    ⟨"Italy", .tunaSeiners, 1⟩, ⟨"Spain", .over100Longliners, 17⟩,
    ⟨"France", .over100Longliners, 9⟩, ⟨"Portugal", .over100Longliners, 5⟩,
    ⟨"United Kingdom", .over100Longliners, 3⟩, ⟨"France", .upTo100Longliners, 22⟩]

/-- Art. 1: eight lines.
    -/
theorem allocation_count : allocations.length = 8 := rfl

/-- The total for a category. -/
def totalFor (cat : Category) : Nat :=
  ((allocations.filter (fun a => a.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(1): the tuna seiner lines total 40 (21 + 18 + 1).
    -/
theorem seiners_total : totalFor .tunaSeiners = 40 := by decide

/-- Art. 1(1): the longliner lines over 100 GT total 34 (17 + 9 + 5 + 3).
    -/
theorem over100_total : totalFor .over100Longliners = 34 := by decide

/-- Art. 1(1): the longliner lines of 100 GT or below total 22.
    -/
theorem upto100_total : totalFor .upTo100Longliners = 22 := by decide

/-- Art. 1: 96 vessels in total.
    -/
theorem grand_total :
    totalFor .tunaSeiners + totalFor .over100Longliners +
      totalFor .upTo100Longliners = 96 := by decide

/-- The total allocated to one Member State. -/
def stateTotal (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: France gets 49 vessels (18 + 9 + 22).
    -/
theorem france_total : stateTotal "France" = 49 := by decide

/-- Art. 1: Spain gets 38 vessels (21 + 17).
    -/
theorem spain_total : stateTotal "Spain" = 38 := by decide

/-- Art. 1: France's share exceeds Spain's.
    -/
theorem france_exceeds_spain : stateTotal "Spain" < stateTotal "France" := by decide

/-- Art. 1: the five Member States' shares add up to the grand total.
    -/
theorem states_add_up :
    stateTotal "France" + stateTotal "Spain" + stateTotal "Italy" +
      stateTotal "Portugal" + stateTotal "United Kingdom" = 96 := by decide

/-! ## Art. 1a: the shark tonnage -/

/-- The Member States of the shark tonnage table (Art. 1a). -/
inductive SharkState where
  | spain
  | portugal
  | france
  | unitedKingdom
  deriving DecidableEq, Repr

/-- Art. 1a: the shark tonnage in tonnes per Member State.
    -/
def sharkTonnes : SharkState → Nat
  | .spain => 166
  | .portugal => 27
  | .france => 7
  | .unitedKingdom => 0

/-- Art. 1a: the four rows of the table.
    -/
def sharkStates : List SharkState := [.spain, .portugal, .france, .unitedKingdom]

/-- Art. 1a: the tonnage totals the stated 200 tonnes.
    -/
theorem shark_total : (sharkStates.map sharkTonnes).foldl (· + ·) 0 = 200 := by decide

/-- Art. 1a: the United Kingdom is allocated no shark tonnage.
    -/
theorem uk_no_shark : sharkTonnes .unitedKingdom = 0 := rfl

/-- Art. 1a: Spain's share is the majority of the tonnage.
    -/
theorem spain_shark_majority : 200 < 2 * sharkTonnes .spain := by decide

/-- Art. 1a: Spain and Portugal take all but France's share.
    -/
theorem shark_spain_portugal_france :
    sharkTonnes .spain + sharkTonnes .portugal + sharkTonnes .france = 200 := by decide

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

/-- Publication in the Official Journal (OJ L 361, 31.12.2012, p. 85).
    -/
def published : Date := ⟨2012, 12, 31⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 1 January 2013.
    -/
theorem entered : entryOn published = ⟨2013, 1, 1⟩ := by decide

/-- Art. 2: the earliest application date, 1 January 2013.
    -/
def earliest : Date := ⟨2013, 1, 1⟩

/-- Art. 2: application from the Protocol signature date, at the earliest 1 January 2013.
    -/
def appliesFrom (signature : Date) : Date :=
  if signature.toDays < earliest.toDays then earliest else signature

/-- Art. 2: a signature before 1 January 2013 gives application from 1 January 2013.
    -/
theorem appliesFrom_early :
    appliesFrom ⟨2012, 12, 1⟩ = earliest := by decide

/-- Art. 2: a signature after 1 January 2013 gives application from the signature date.
    -/
theorem appliesFrom_late :
    appliesFrom ⟨2013, 2, 1⟩ = ⟨2013, 2, 1⟩ := by decide

/-- Art. 2: application never precedes 1 January 2013.
    -/
theorem appliesFrom_ge (signature : Date) : earliest ≤ appliesFrom signature := by
  unfold appliesFrom
  by_cases h : signature.toDays < earliest.toDays
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.le_of_not_lt h

end EuLaw.Fisheries.MadagascarAllocation2012
