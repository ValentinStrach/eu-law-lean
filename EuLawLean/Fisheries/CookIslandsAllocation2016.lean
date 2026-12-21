import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Cook Islands Protocol: Regulation (EU) 2016/777

Source: Council Regulation (EU) 2016/777 of 29 April 2016 concerning the allocation of
fishing opportunities under the Implementation Protocol to the Sustainable Fisheries
Partnership Agreement between the European Union and the Government of the Cook Islands,
OJ L 131, 20.5.2016, p. 39, CELEX 32016R0777, ELI
<https://eur-lex.europa.eu/eli/reg/2016/777/oj>, retrieved from CELLAR on 20 December 2026
(never consolidated; the CELEX text carries version 32016R0777).

Checked figures and rules:
* Art. 1: the tuna purse seiner opportunities are allocated Spain 3 vessels, France 1,
  4 vessels in all, with Spain's share proved to be three times France's and the majority.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not exhaust the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is 10 working days from the date the
  Commission requests confirmation, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force ON the day of publication (20 May 2016), not the day after,
  with application from the signature date of the Protocol (kept as a parameter), proved
  to make the application retroactive when the signature precedes publication.

Assumptions:
* Vessels are whole numbers.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the signature date of the Protocol.
-/

namespace EuLaw.Fisheries.CookIslandsAllocation2016

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

/-- One allocation line. -/
structure Allocation where
  memberState : String
  vessels : Nat
  deriving Repr

/-- Art. 1: the two allocation lines.
    -/
def allocations : List Allocation := [⟨"Spain", 3⟩, ⟨"France", 1⟩]

/-- Art. 1: two lines.
    -/
theorem allocation_count : allocations.length = 2 := rfl

/-- Art. 1: the total.
    -/
def total : Nat := (allocations.map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: four vessels in total.
    -/
theorem total_eq : total = 4 := by decide

/-- The allocation of one Member State.
    -/
def allocated (ms : String) : Nat :=
  ((allocations.filter (fun a => a.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets three vessels.
    -/
theorem spain_vessels : allocated "Spain" = 3 := by decide

/-- Art. 1: France gets one vessel.
    -/
theorem france_vessels : allocated "France" = 1 := by decide

/-- Art. 1: Spain's share is three times France's.
    -/
theorem spain_triple : allocated "Spain" = 3 * allocated "France" := by decide

/-- Art. 1: Spain holds the majority of the vessels.
    -/
theorem spain_majority : total < 2 * allocated "Spain" := by decide

/-- Art. 1: the shares add up to the total.
    -/
theorem states_add_up : allocated "Spain" + allocated "France" = 4 := by decide

/-! ## Art. 1(4): the deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's request.
    -/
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

/-- Publication in the Official Journal (OJ L 131, 20.5.2016, p. 39).
    -/
def published : Date := ⟨2016, 5, 20⟩

/-- Art. 2: entry into force on the day of publication (not the day after).
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself.
    -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: the Regulation entered into force on 20 May 2016.
    -/
theorem entered : entryOn published = published := entry_eq published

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
  rw [entry_eq]
  exact h

end EuLaw.Fisheries.CookIslandsAllocation2016
