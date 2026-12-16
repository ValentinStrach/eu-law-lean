import EuLawLean.Health.VetPackaging

/-!
# Tests: Regulation (EU) 2022/839 on the packaging of veterinary medicinal products

Concrete cases for the definitions (Art. 1), the transitional marketing rule (Art. 2) and the
application dates (Art. 3).
-/

namespace EuLaw.Health.VetPackaging

open EuLaw.Time

/-! ## Arts. 1 and 2: definitions and transitional rule -/

#guard definedTerms.length == 4
#guard mayMarket true false == true
#guard mayMarket false true == false
#guard applicableFrom.toDays < marketingEnd.toDays

/-! ## Art. 3: entry into force and retroactive application -/

#guard applicableFrom.toDays < published.toDays

end EuLaw.Health.VetPackaging
