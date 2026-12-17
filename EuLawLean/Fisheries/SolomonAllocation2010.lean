import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 621/2010: allocation of fishing opportunities (Solomon Islands)

Source: Council Regulation (EU) No 621/2010 of 3 June 2010 concerning the allocation of
the fishing opportunities under the Fisheries Partnership Agreement between the European
Union and Solomon Islands, OJ L 190, 22.7.2010, p. 29, ELI
<http://data.europa.eu/eli/reg/2010/621/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32010R0621>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the allocation of the freezer tuna seiner opportunities, Spain 75 % and
  France 25 %, the percentages proved to add up to 100 and Spain's proved three times
  France's, the shares computed on a sample amount and proved to add up to it.
* Art. 1(2): the fallback for other Member States modelled as the complement of coverage,
  both branches proved.
* Art. 1(3): the reference to Regulation 1006/2008 recorded.
* Art. 2: entry into force on 23 July 2010, the day after the 22 July 2010 publication,
  and application from 9 October 2009, proved to precede the entry by 287 days.
-/

namespace EuLaw.Fisheries.SolomonAllocation2010

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the allocation -/

def spainPct : Nat := 75
def francePct : Nat := 25

theorem sum_hundred : spainPct + francePct = 100 := by decide
theorem spain_triple : spainPct = 3 * francePct := by decide
theorem spain_larger : francePct < spainPct := by decide

/-- The share of an amount, in whole units of the amount. -/
def share (amount pct : Nat) : Nat := amount * pct / 100

theorem share_sample_spain : share 100 spainPct = 75 := by decide
theorem share_sample_france : share 100 francePct = 25 := by decide

/-- On a sample amount of 100 the shares add up to the amount.
-/
theorem shares_add_up : share 100 spainPct + share 100 francePct = 100 := by decide

/-- Each share is at most the amount for an amount of 100.
-/
theorem share_le_sample : share 100 spainPct ≤ 100 := by decide

/-- The fallback rule where applications do not cover the opportunities.
-/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

theorem not_covered_allows : otherMemberStateMayApply false = true := rfl
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

def publication : Date := ⟨2010, 7, 22⟩
def entryDate : Date := ⟨2010, 7, 23⟩
def appliesFrom : Date := ⟨2009, 10, 9⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = entryDate := by decide

/-- The application date precedes the entry into force: retroactive application.
-/
theorem retroactive : appliesFrom < entryOn publication := by decide

theorem days_between : entryDate.toDays - appliesFrom.toDays = 287 := by decide

end EuLaw.Fisheries.SolomonAllocation2010
