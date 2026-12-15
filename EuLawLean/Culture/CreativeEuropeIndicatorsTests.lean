import EuLawLean.Culture.CreativeEuropeIndicators

/-! Tests for Delegated Regulation (EU) 2019/1974 on Creative Europe indicators. -/

namespace EuLaw.Culture.CreativeEuropeIndicators

open EuLaw.Time

#guard generalIndicators.length == 4
#guard specificIndicators.length == 5
#guard admissionsIndicators.length == 2
#guard allRead.length == 11
#guard kindOf "jobs generated" == .quantitative
#guard kindOf "qualitative evidence of success stories" == .qualitative
#guard womenShareValid 10 10 == true
#guard womenShareValid 11 10 == false
#guard shareBp 5 10 == 5000

end EuLaw.Culture.CreativeEuropeIndicators
