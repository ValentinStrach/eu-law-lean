import EuLawLean.Health.HumanOrgans2010

/-!
# Directive 2010/53/EU: tests

Worked cases for `HumanOrgans2010.lean`.
-/

namespace EuLaw.Health.HumanOrgans2010Tests

open EuLaw.Time EuLaw.Health.HumanOrgans2010

#guard traced true true
#guard !traced false true
#guard !traced true false
#guard retentionYears * 12 == 360
#guard delegationStart.addMonths 60 == ⟨2015, 8, 27⟩
#guard (⟨2015, 2, 27⟩ : Date).addMonths 6 == ⟨2015, 8, 27⟩
#guard objectionMonths + objectionExtensionMonths == 4

end EuLaw.Health.HumanOrgans2010Tests
