import EuLawLean.Regional.ENIProgrammes

/-!
# Tests: Regulation (EU) 2022/2192 on the ENI cooperation programmes

Concrete cases for the programmes (Art. 1), the disruption (Art. 2), co-financing (Art. 3),
the 30 % threshold (Art. 4), repayment (Art. 8), recoveries (Art. 14) and entry into force
(Art. 16).
-/

namespace EuLaw.Regional.ENIProgrammes

open EuLaw.Time

#guard crossBorderProgrammes + transnationalProgrammes == 15
#guard disrupted true false == true
#guard disrupted false false == false
#guard coFinancingRequired 2022 == false
#guard coFinancingRequired 2024 == true
#guard nonSubstantial 3000 == true
#guard nonSubstantial 3001 == false
#guard repaymentRequired true false == false
#guard commissionTakeoverMandatory true == true
#guard derogationCount == 8
#guard inForce.toDays == (⟨2022, 11, 12⟩ : Date).toDays

end EuLaw.Regional.ENIProgrammes
