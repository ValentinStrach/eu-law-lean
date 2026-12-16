import EuLawLean.Trade.PvaAntiDumping

/-!
# Tests: Regulation (EU) 2020/1336 on the PVA anti-dumping duties

Concrete cases for the product ranges (Art. 1(1)), the rates (Art. 1(2)), the end-use
exemption (Art. 1(4)) and entry into force (Art. 3).
-/

namespace EuLaw.Trade.PvaAntiDumping

open EuLaw.Time

#guard viscosityIn 3 == true
#guard viscosityIn 62 == false
#guard hydrolysisIn 800 == true
#guard hydrolysisIn 1000 == false
#guard isProduct 10 1000 == false
#guard shuangxinRate == residualRate
#guard applicableRate 173 729 true == 173
#guard applicableRate 173 729 false == 729
#guard inForce.toDays == (⟨2020, 9, 30⟩ : Date).toDays

end EuLaw.Trade.PvaAntiDumping
