import EuLawLean.Statistics.GniVerificationIssues

/-!
# Tests: Regulation (EU) 2020/2147 on the GNI verification issues

Concrete cases for the five issues (Art. 1) and entry into force (Art. 2).
-/

namespace EuLaw.Statistics.GniVerificationIssues

open EuLaw.Time

#guard issues.length == 5
#guard issues.eraseDups.length == 5
#guard cycleCovers 5 5 == true
#guard cycleCovers 4 5 == false
#guard dataQuality true true false == false
#guard inForce.toDays == (⟨2021, 1, 7⟩ : Date).toDays

end EuLaw.Statistics.GniVerificationIssues
