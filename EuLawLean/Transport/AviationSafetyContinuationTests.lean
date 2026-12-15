import EuLawLean.Transport.AviationSafetyContinuation

/-! Tests for Regulation (EU) 2019/494 on aviation safety after the United Kingdom withdrawal. -/

namespace EuLaw.Transport.AviationSafetyContinuation

open EuLaw.Time

-- Arts. 3 and 4: certificate validity.
#guard validityMonths == 9
#guard extended true == true
#guard extended false == false
#guard remainsValid 0 == true

-- Arts. 5 and 6: training and rules.
#guard carriedOver "module" == true
#guard auditYears == 3
#guard withdrawn true == false
#guard withdrawn false == true
#guard informed "action" == true

-- Arts. 7 to 9.
#guard competentAuthority "entity" == "the Agency"
#guard feesApply == true
#guard amc "item" == true

-- Art. 10.
#guard applies true == false
#guard applies false == true

end EuLaw.Transport.AviationSafetyContinuation
