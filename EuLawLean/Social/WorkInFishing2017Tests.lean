import EuLawLean.Social.WorkInFishing2017

/-!
# Directive (EU) 2017/159: tests

Worked cases for `WorkInFishing2017.lean`.
-/

namespace EuLaw.Social.WorkInFishing2017Tests

open EuLaw.Time EuLaw.Social.WorkInFishing2017

#guard socialPartners.length == 3
#guard socialPartners.eraseDups.length == 3
#guard agreementDate < publication
#guard allowedLevel 100 100
#guard !allowedLevel 99 100
#guard !noReduction 120 110
#guard transpositionDeadline.addMonths 36 == reportDeadline

end EuLaw.Social.WorkInFishing2017Tests
