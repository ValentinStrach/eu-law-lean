import EuLawLean.Agriculture.Calves2008

/-!
# Directive 2008/119/EC: tests

Worked cases for `Calves2008.lean`.
-/

namespace EuLaw.Agriculture.Calves2008Tests

open EuLaw.Time EuLaw.Agriculture.Calves2008

-- Arts. 1 and 2: scope, exact age samples and calendar-month boundary.
#guard isCalf 6
#guard !isCalf 7
#guard isCalfOn ⟨2024, 1, 31⟩ ⟨2024, 7, 30⟩
#guard isCalfOn ⟨2024, 1, 31⟩ ⟨2024, 7, 31⟩
#guard !isCalfOn ⟨2024, 1, 31⟩ ⟨2024, 8, 1⟩
#guard !isCalfOn ⟨2024, 1, 31⟩ ⟨2024, 1, 30⟩
#guard isCalfOn ⟨2023, 8, 31⟩ ⟨2024, 2, 29⟩
#guard !isCalfOn ⟨2023, 8, 31⟩ ⟨2024, 3, 1⟩
#guard directiveScopeApplies true true ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩
#guard !directiveScopeApplies false true ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩
#guard !directiveScopeApplies true false ⟨2024, 1, 1⟩ ⟨2024, 2, 1⟩
#guard !directiveScopeApplies true true ⟨2024, 1, 1⟩ ⟨2024, 7, 2⟩

-- Art. 3(1)(a): 8 weeks inclusive, no extra week from flooring age.
#guard individualPenAllowed 8 false
#guard !individualPenAllowed 9 false
#guard individualPenAllowed 9 true
#guard individualPenAllowedDays 55 false
#guard individualPenAllowedDays 56 false
#guard !individualPenAllowedDays 57 false
#guard individualPenAllowedDays 57 true

-- Exact minimum and conservative whole-cm ceiling.
#guard minPenLengthTenthsCm 95 == 1045
#guard minPenLength 0 == 0
#guard minPenLength 1 == 2
#guard minPenLength 90 == 99
#guard minPenLength 91 == 101
#guard minPenLength 95 == 105
#guard minPenLength 99 == 109
#guard minPenLength 100 == 110
#guard (100 : Nat) ≤ minPenLength 100
#guard !penLengthMeetsMinimum 95 104
#guard penLengthMeetsMinimum 95 105
-- A pen of 104.5 cm is exactly compliant for a body length of 95 cm.
#guard !penLengthMeetsMinimum 950 1044
#guard penLengthMeetsMinimum 950 1045
#guard penLengthMeetsMinimum 950 1046
-- Width is a separate minimum (equality sufficient).
#guard !penDimensionsMeetMinimum 950 800 1045 799
#guard penDimensionsMeetMinimum 950 800 1045 800
#guard !penDimensionsMeetMinimum 950 800 1044 801

-- Qualified veterinary exception and sick isolation are distinct.
#guard individualPenWallsAllowed false true true true
#guard !individualPenWallsAllowed false false true true
#guard !individualPenWallsAllowed false true false true
#guard !individualPenWallsAllowed false true true false
#guard individualPenWallsAllowed true false false false
#guard individualPenRequirementsMet 56 950 800 1045 800 false false true true true
#guard !individualPenRequirementsMet 57 950 800 1045 800 false true false false false
#guard individualPenRequirementsMet 57 950 800 1045 800 true true false false false
#guard !individualPenRequirementsMet 57 950 800 1045 800 true false false false false
#guard !individualPenRequirementsMet 57 950 800 1044 800 true true false false false
#guard !individualPenRequirementsMet 57 950 800 1045 799 true true false false false

-- Art. 3(1)(b): all weight boundaries, including sub-kg resolution.
#guard spaceTenths 149 == 15
#guard spaceTenths 150 == 17
#guard spaceTenths 219 == 17
#guard spaceTenths 220 == 18
#guard spaceTenthsFromGrams 149999 == 15
#guard spaceTenthsFromGrams 150000 == 17
#guard spaceTenthsFromGrams 219999 == 17
#guard spaceTenthsFromGrams 220000 == 18
#guard !groupSpaceMeetsMinimum 149999 14999
#guard groupSpaceMeetsMinimum 149999 15000
#guard !groupSpaceMeetsMinimum 150000 16999
#guard groupSpaceMeetsMinimum 150000 17000
#guard groupSpaceMeetsMinimum 219999 17000
#guard !groupSpaceMeetsMinimum 220000 17999
#guard groupSpaceMeetsMinimum 220000 18000

-- Art. 3(1)-(2): applicability shared by both branches.
#guard !spaceRuleApplies 5 false
#guard spaceRuleApplies 6 false
#guard !spaceRuleApplies 100 true
#guard !article3ConditionsApply 5 true
#guard !article3ConditionsApply 6 true
#guard (⟨1998, 1, 1⟩ : Date) < ⟨2006, 12, 31⟩
#guard !article3AppliesOn ⟨1997, 12, 31⟩ true 6 false
#guard article3AppliesOn ⟨1998, 1, 1⟩ true 6 false
#guard !article3AppliesOn ⟨1998, 1, 1⟩ false 6 false
#guard !article3AppliesOn ⟨2006, 12, 30⟩ false 6 false
#guard article3AppliesOn ⟨2006, 12, 30⟩ true 6 false
#guard article3AppliesOn ⟨2006, 12, 31⟩ false 6 false
#guard !article3AppliesOn ⟨2006, 12, 31⟩ false 5 false
#guard !article3AppliesOn ⟨2006, 12, 31⟩ false 6 true
-- A failing age or space requirement is not a failure of Art. 3 when exempt.
#guard article3RequirementMet (article3AppliesOn ⟨2026, 1, 1⟩ false 5 false)
  (individualPenAllowedDays 57 false)
#guard !article3RequirementMet (article3AppliesOn ⟨2026, 1, 1⟩ false 6 false)
  (individualPenAllowedDays 57 false)
#guard article3RequirementMet (article3AppliesOn ⟨2026, 1, 1⟩ false 6 true)
  (groupSpaceMeetsMinimum 220000 17000)
#guard !article3RequirementMet (article3AppliesOn ⟨2026, 1, 1⟩ false 6 false)
  (groupSpaceMeetsMinimum 220000 17000)

-- Arts. 6, 7: deadlines inclusive.
#guard reportDeadline < allHoldingsFrom
#guard inTime reportDeadline ⟨2006, 1, 1⟩
#guard !inTime reportDeadline ⟨2006, 1, 2⟩
#guard inTime (annualReportDeadline 2000) ⟨2000, 8, 30⟩
#guard inTime (annualReportDeadline 2000) ⟨2000, 8, 31⟩
#guard !inTime (annualReportDeadline 2000) ⟨2000, 9, 1⟩

-- Arts. 10-14: preserve the subsequent completion on main.
#guard art5_6PeriodMonths == 3
#guard !stricterNationalRuleAllowed true false
#guard stricterNationalRuleAllowed true true
#guard repealed == "Directive 91/629/EEC"
#guard entersIntoForce == ⟨2009, 2, 4⟩
#guard addressedToMemberStates

end EuLaw.Agriculture.Calves2008Tests
