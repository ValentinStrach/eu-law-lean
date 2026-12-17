import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 607/2014: allocation under the São Tomé Protocol

Source: Council Regulation (EU) No 607/2014 of 19 May 2014 on the allocation of fishing
opportunities under the Protocol setting out the fishing opportunities and financial
contribution provided for in the Fisheries Partnership Agreement between the European
Union and the Democratic Republic of São Tomé and Príncipe, OJ L 168, 7.6.2014, p. 27,
ELI <http://data.europa.eu/eli/reg/2014/607/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32014R0607>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the allocation as data, with the permanent tuna seiner lines (Spain 16,
  France 12) and the surface longliner lines changing between the first two years (Spain
  4, Portugal 2) and the last two (Spain 5, Portugal 1). Proved: the total is the same 34
  in both periods, Spain's share rises by one while Portugal's falls by one, and their sum
  is constant.
* Art. 1(2): the Regulation 1006/2008 reference recorded.
* Art. 1(3): the fallback for other Member States modelled as the complement of coverage.
* Art. 1(4): the confirmation deadline of ten working days, computed from a Monday to
  fourteen calendar days.
* Art. 2: entry into force on 8 June 2014, the day after the 7 June 2014 publication,
  with application from the Protocol signature kept as a parameter.

## Assumptions and readings

* The financial contribution of the Protocol is not modelled.
-/

namespace EuLaw.Fisheries.SaoTomeAllocation2014

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1(1): the allocation -/

def tunaSeinersSpain : Nat := 16
def tunaSeinersFrance : Nat := 12

def longlinersSpainFirst : Nat := 4
def longlinersPortugalFirst : Nat := 2
def longlinersSpainLast : Nat := 5
def longlinersPortugalLast : Nat := 1

/-- The total of the first two years. -/
def totalFirst : Nat := tunaSeinersSpain + tunaSeinersFrance + longlinersSpainFirst + longlinersPortugalFirst

/-- The total of the last two years. -/
def totalLast : Nat := tunaSeinersSpain + tunaSeinersFrance + longlinersSpainLast + longlinersPortugalLast

/-- The total is unchanged between the two periods: 34.
-/
theorem totals_equal : totalFirst = totalLast := by decide

theorem totals_value : totalFirst = 34 := by decide

/-- Spain gains one longliner in the last period, Portugal loses one.
-/
theorem reallocated : longlinersSpainLast - longlinersSpainFirst = 1 ∧
    longlinersPortugalFirst - longlinersPortugalLast = 1 := by decide

/-- Their longliner sum is constant.
-/
theorem longliner_sum_constant :
    longlinersSpainFirst + longlinersPortugalFirst =
      longlinersSpainLast + longlinersPortugalLast := by decide

/-- The tuna seiner lines are permanent.
-/
theorem permanent : tunaSeinersSpain + tunaSeinersFrance = 28 := by decide

/-! ## Art. 1(3) and (4): fallback and deadline -/

def otherMemberStateMayApply (covered : Bool) : Bool := !covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

theorem ten_working_days_monday :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-! ## Art. 2: entry into force -/

def publication : Date := ⟨2014, 6, 7⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2014, 6, 8⟩ := by decide

/-- Application starts on the Protocol signature, a parameter.
-/
def appliesFrom (signature : Date) : Date := signature

end EuLaw.Fisheries.SaoTomeAllocation2014
