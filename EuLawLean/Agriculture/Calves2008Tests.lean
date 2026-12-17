import EuLawLean.Agriculture.Calves2008

/-!
# Directive 2008/119/EC: tests

Worked cases for `Calves2008.lean`.
-/

namespace EuLaw.Agriculture.Calves2008Tests

open EuLaw.Time EuLaw.Agriculture.Calves2008

#guard isCalf 6
#guard !isCalf 7
#guard individualPenAllowed 8 false
#guard !individualPenAllowed 9 false
#guard individualPenAllowed 9 true
#guard minPenLength 100 == 110
#guard (100 : Nat) ≤ minPenLength 100
#guard spaceTenths 149 == 15
#guard spaceTenths 150 == 17
#guard spaceTenths 220 == 18
#guard !spaceRuleApplies 5 false
#guard spaceRuleApplies 6 false
#guard !spaceRuleApplies 100 true
#guard (⟨1998, 1, 1⟩ : Date) < ⟨2006, 12, 31⟩
#guard reportDeadline < allHoldingsFrom
#guard inTime (annualReportDeadline 2000) ⟨2000, 8, 31⟩
#guard !inTime (annualReportDeadline 2000) ⟨2000, 9, 1⟩

end EuLaw.Agriculture.Calves2008Tests
