import EuLawLean.Trade.WesternBalkans

/-!
# Tests: Regulation (EU) 2024/823 on Western Balkans trade preferences

Concrete cases for the beneficiaries and products (Art. 1), the conditions and their
procedures (Art. 2), the committees (Art. 8), the suspension (Art. 10) and entry into force
(Art. 12).
-/

namespace EuLaw.Trade.WesternBalkans

open EuLaw.Time

#guard beneficiaries.length == 6
#guard admitted .serbia 7 == true
#guard admitted .other 8 == false
#guard admitted .serbia 9 == false
#guard entitled true true true false == false
#guard suspensionProcedure 4 == 0
#guard suspensionProcedure 1 == 1
#guard committeeFor 3 == 1
#guard suspensionGround true false == true
#guard inForce.toDays == (⟨2024, 3, 26⟩ : Date).toDays
#guard inForce.toDays < appliesUntil.toDays

end EuLaw.Trade.WesternBalkans
