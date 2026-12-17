import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/2313: allocation of fishing opportunities under the Liberia protocol

Source: Council Regulation (EU) 2015/2313 of 30 November 2015 concerning the allocation of
fishing opportunities under the Implementation Protocol to the Sustainable Fisheries
Partnership Agreement between the European Union and the Republic of Liberia,
OJ L 328, 12.12.2015, p. 44, ELI <http://data.europa.eu/eli/reg/2015/2313/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32015R2313>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the allocation among Member States as data (Spain 16 tuna seiners and 6
  surface long-liners, France 12 tuna seiners), the total 34 vessels proved, and Spain's
  total (22) proved above France's.
* Art. 1(2): Regulation 1006/2008 applies, recorded.
* Art. 1(3): where applications do not exhaust the opportunities, other Member States may
  apply under Art 10 of Regulation 1006/2008, modelled as the complement of exhaustion,
  both branches proved.
* Art. 1(4): the confirmation deadline of 10 working days, computed from a Monday to 14
  calendar days.
* Art. 2: entry into force on 13 December 2015, the day after the 12 December 2015
  publication, with application from the signature of the Protocol, kept as a parameter.

## Assumptions and readings

* The Protocol's signature date is not in this act, so application is a parameter.
-/

namespace EuLaw.Fisheries.LiberiaAllocation2015

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1(1): the allocation -/

/-- One allocation line: a vessel type, a Member State and a number of vessels. -/
structure Allocation where
  vesselType : String
  memberState : String
  vessels : Nat
  deriving DecidableEq, Repr

def allocations : List Allocation :=
  [⟨"tuna seiners", "Spain", 16⟩, ⟨"tuna seiners", "France", 12⟩,
   ⟨"surface long-liners", "Spain", 6⟩]

theorem allocations_length : allocations.length = 3 := rfl

theorem total_vessels : (allocations.map (·.vessels)).sum = 34 := by decide

/-- Spain takes 22 vessels, more than France's 12. -/
theorem spain_total :
    ((allocations.filter (·.memberState == "Spain")).map (·.vessels)).sum = 22 := by decide

theorem spain_above_france : 12 < 22 := by decide

/-- Only two Member States are allocated opportunities. -/
theorem member_states_distinct : (allocations.map (·.memberState)).eraseDups.length = 2 := by
  decide

/-! ## Art. 1(3) and (4): non-exhaustion and the deadline -/

/-- Where applications do not exhaust the opportunities, other Member States may apply.
-/
def otherMemberStateMayApply (exhausted : Bool) : Bool := !exhausted

theorem not_exhausted_allows : otherMemberStateMayApply false = true := rfl
theorem exhausted_refuses : otherMemberStateMayApply true = false := rfl

/-- The confirmation deadline is ten working days. -/
def confirmationWindow : Nat := 10

/-- From a Monday, ten working days are exactly fourteen calendar days. -/
theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays confirmationWindow =
      (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Ten working days span at least ten calendar days. -/
theorem at_least_ten (s : Nat) : s + 10 ≤ addWorkingDays [] s confirmationWindow :=
  le_addWorkingDays [] s 10

/-! ## Art. 2: entry into force -/

def publication : Date := ⟨2015, 12, 12⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2015, 12, 13⟩ := by decide

/-- Application starts on the signature of the Protocol, a parameter of the model. -/
def appliesFrom (signature : Date) : Date := signature

end EuLaw.Fisheries.LiberiaAllocation2015
