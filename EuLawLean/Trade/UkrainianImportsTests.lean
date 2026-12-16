import EuLawLean.Trade.UkrainianImports

/-!
# Tests: Regulation (EU) 2025/1153 on Ukrainian imports

Concrete cases for the suspended articles (Art. 1), the temporary suspension (Art. 2) and the application period (Art. 4).
-/

namespace EuLaw.Trade.UkrainianImports

open EuLaw.Time

/-! ## Art. 1: suspended articles -/

#guard suspendedArticles.length == 17
#guard suspended 2 == true
#guard suspended 3 == false
#guard suspended 18 == false

/-! ## Art. 2: temporary suspension -/

#guard periodOk 12 == true
#guard periodOk 13 == false
#guard maySuspend true true == true
#guard maySuspend false true == false

/-! ## Art. 4: dates -/

#guard inForce.toDays == published.toDays + 1
#guard appliesFrom.toDays < appliesUntil.toDays

end EuLaw.Trade.UkrainianImports
