import EuLawLean.Fisheries.NorthEastAtlanticDeepSea2016

/-!
# Regulation (EU) 2016/2336: tests

Worked cases for `NorthEastAtlanticDeepSea2016.lean`.
-/

namespace EuLaw.Fisheries.NorthEastAtlanticDeepSea2016Tests

open EuLaw.Time EuLaw.Fisheries.NorthEastAtlanticDeepSea2016

#guard !vmeRulesApply 400
#guard vmeRulesApply 401
#guard !portRuleApplies 100
#guard notificationRequired 100
#guard notificationRequired 100 && !portRuleApplies 100
#guard notificationHours 12 == 1
#guard notificationHours 13 == 4
#guard requiredCoverage true == 20
#guard requiredCoverage false == 10
#guard !coverageSufficient true 19
#guard coverageSufficient true 20
#guard coverageSufficient false 10
#guard entryOn publication == (⟨2017, 1, 12⟩ : Date)
#guard entryOn publication < evaluationDeadline

end EuLaw.Fisheries.NorthEastAtlanticDeepSea2016Tests
